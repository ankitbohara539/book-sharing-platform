using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Net.Http.Headers;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Web.Configuration;
using System.Data.SqlClient;


namespace BNES
{
    public partial class ipfs_file : System.Web.UI.Page
    {

        private const int MaxUploadsPerDay = 3;
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitSession();
                LoadSharedFiles(); // Load existing IPFS file records
            }
            else if (Session["Uploads"] != null)  // Changed to else if since we only need one binding
            {
                var uploads = Session["Uploads"] as Dictionary<string, string>;
                if (uploads != null && uploads.Count > 0)  // Added null check and count check
                {
                    rptCIDs.DataSource = uploads;
                    rptCIDs.DataBind();
                }
            }
        }

        private void LoadSharedFiles()
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyDBConnection"]?.ConnectionString;
            if (string.IsNullOrEmpty(connStr))
            {
                // Handle missing connection string
                return;
            }

            try
            {
                using (var conn = new SqlConnection(connStr))
                {
                    string query = "SELECT CID, Title FROM IPFSFiles ORDER BY UploadedAt DESC";
                    using (var cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        using (var reader = cmd.ExecuteReader())
                        {
                            var list = new List<KeyValuePair<string, string>>();

                            while (reader.Read())
                            {
                                list.Add(new KeyValuePair<string, string>(
                                    reader["CID"]?.ToString() ?? string.Empty,
                                    reader["Title"]?.ToString() ?? string.Empty));
                            }

                            if (list.Count > 0)  // Only bind if there's data
                            {
                                rptCIDs.DataSource = list;
                                rptCIDs.DataBind();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception
                System.Diagnostics.Trace.WriteLine($"Error loading shared files: {ex.Message}");

                // Optionally display error message to user
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Error loading files: {ex.Message.Replace("'", "\\'")}');", true);
            }
        }

        private void InitSession()
        {
            if (Session["UploadCount"] == null || Session["UploadDate"] == null ||
                ((DateTime)Session["UploadDate"]).Date != DateTime.Now.Date)
            {
                Session["UploadCount"] = 0;
                Session["UploadDate"] = DateTime.Now;
                Session["Uploads"] = new Dictionary<string, string>();
            }

            lblCount.Text = $"Uploads today: {Session["UploadCount"]}/3";
        }




        private async Task<(bool Success, string Cid, string Title, string ErrorMessage)>
            UploadToPinata(byte[] fileBytes, string originalFileName, string title)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    var apiKey = ConfigurationManager.AppSettings["PinataApiKey"];
                    var apiSecret = ConfigurationManager.AppSettings["PinataApiSecret"];
                    var requestUri = "https://api.pinata.cloud/pinning/pinFileToIPFS";

                    client.DefaultRequestHeaders.Add("pinata_api_key", apiKey);
                    client.DefaultRequestHeaders.Add("pinata_secret_api_key", apiSecret);

                    using (var content = new MultipartFormDataContent())
                    using (var stream = new MemoryStream(fileBytes))
                    {
                        var fileContent = new StreamContent(stream);
                        fileContent.Headers.ContentType = MediaTypeHeaderValue.Parse("application/octet-stream");
                        content.Add(fileContent, "file", originalFileName);

                        var metadata = new
                        {
                            name = title,
                            keyvalues = new
                            {
                                originalFilename = originalFileName,
                                uploadedBy = "BNES Application",
                                uploadDate = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss")
                            }
                        };

                        content.Add(new StringContent(
                            Newtonsoft.Json.JsonConvert.SerializeObject(metadata),
                            Encoding.UTF8, "application/json"), "pinataMetadata");

                        var response = await client.PostAsync(requestUri, content);
                        var responseBody = await response.Content.ReadAsStringAsync();

                        // Logging
                        System.Diagnostics.Debug.WriteLine("Pinata API Response: " + responseBody);

                        if (!response.IsSuccessStatusCode)
                        {
                            return (false, null, null, $"{(int)response.StatusCode} {response.ReasonPhrase}: {responseBody}");
                        }

                        // Fixed line: Access IpfsHash safely
                        var json = JObject.Parse(responseBody);
                        string cid = json["IpfsHash"]?.ToString();

                        if (string.IsNullOrEmpty(cid))
                        {
                            return (false, null, null, "CID not found in response.");
                        }

                        return (true, cid, title, null);
                    }
                }
            }
            catch (Exception ex)
            {
                return (false, null, null, $"Exception: {ex.Message}");
            }
        }

        protected async void btnUpload_Click1(object sender, EventArgs e)
        {
            InitSession();
            int count = (int)Session["UploadCount"];

            if (count >= MaxUploadsPerDay)
            {
                lblMessage.Text = "Daily upload limit reached.";
                return;
            }

            if (!FileUpload1.HasFile)
            {
                lblMessage.Text = "No file selected.";
                return;
            }

            string[] allowed = { ".jpg", ".png", ".pdf", ".txt" };
            string ext = Path.GetExtension(FileUpload1.FileName).ToLower();
            if (!Array.Exists(allowed, allowedExt => allowedExt == ext))
            {
                lblMessage.Text = "Invalid file type.";
                return;
            }

            if (FileUpload1.PostedFile.ContentLength > 5 * 1024 * 1024)
            {
                lblMessage.Text = "File size exceeds 5MB.";
                return;
            }

            byte[] fileBytes = FileUpload1.FileBytes;
            string fileName = Path.GetFileNameWithoutExtension(FileUpload1.FileName);

            var result = await UploadToPinata(fileBytes, FileUpload1.FileName, fileName);

            if (result.Success)
            {
                string cid = result.Cid;
                string title = result.Title;

                // Existing session logic
                ((Dictionary<string, string>)Session["Uploads"]).Add(cid, title);
                Session["UploadCount"] = ++count;

                // 🆕 Add this:
                SaveToDatabase(cid, title);

                lblMessage.Text = $"✅ Uploaded '{title}' to Pinata IPFS!";
                lblCount.Text = $"Uploads today: {count}/3";
                Response.Redirect(Request.RawUrl);
            }

        }

        private void SaveToDatabase(string cid, string title)
        {


            using (var conn = new System.Data.SqlClient.SqlConnection(connectionString))
            {
                string query = "INSERT INTO IPFSFiles (CID, Title) VALUES (@CID, @Title)";
                using (var cmd = new System.Data.SqlClient.SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@CID", cid);
                    cmd.Parameters.AddWithValue("@Title", title);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}