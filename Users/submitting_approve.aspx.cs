using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Users
{
    public partial class submitting_approve : System.Web.UI.Page
    {
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string frid = Request.QueryString["frid"];
                if (!string.IsNullOrEmpty(frid))
                {
                    BindDetails(frid);
                    LoadFile();
                }
                else
                {
                    Response.Redirect("send_file.aspx");
                }
            }
        }

        private void LoadFile()
        {
            string id = Session["id"]?.ToString();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT * from fileupload where fileby = @id AND filetype = 'Private'";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();

                    SqlDataReader reader = cmd.ExecuteReader();
                    files.DataSource = reader;
                    files.DataTextField = "title";
                    files.DataValueField = "fileid";
                    files.DataBind();
                }
            }

            files.Items.Insert(0, new ListItem("-- Select File --", ""));
        }
        private void BindDetails(string frid)
        {
            string query = "SELECT f.*, r.fullname from filerequest f INNER JOIN register r ON r.id = f.frby WHERE frid = @frid";
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@frid", frid);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                DataList1.DataSource = dataTable;
                DataList1.DataBind();
            }
        }

        protected void sendfile_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(files.SelectedValue))
            {
                return;
            }

            string frid = Request.QueryString["frid"];
            string frby = "";
            string status = "Sent";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Step 1: Get fullname from frid
                string getNameQuery = "SELECT frby FROM filerequest WHERE frid = @id";
                using (SqlCommand getNameCmd = new SqlCommand(getNameQuery, conn))
                {
                    getNameCmd.Parameters.AddWithValue("@id", frid);
                    conn.Open();
                    object result = getNameCmd.ExecuteScalar();
                    if (result != null)
                    {
                        frby = result.ToString();
                    }
                    conn.Close();
                }

                // Step 2: Insert into sendfile
                string query = "INSERT INTO sendfile (fileof, sendto) VALUES (@fileof, @sendto)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@fileof", files.SelectedValue);
                    cmd.Parameters.AddWithValue("@sendto", frby);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
                // Step 3: Update filerequest status
                string query1 = "UPDATE filerequest set status = @status where frid = @frid";
                using (SqlCommand cmd = new SqlCommand(query1, conn))
                {
                    cmd.Parameters.AddWithValue("@frid", frid);
                    cmd.Parameters.AddWithValue("@status", status);
                   
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            Response.Redirect("send_file.aspx");
        }

    }
}