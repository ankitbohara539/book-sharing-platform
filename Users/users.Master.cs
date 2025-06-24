using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Users
{
	public partial class users : System.Web.UI.MasterPage
	{
        string connectionString = ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {       
            if (!IsPostBack)
            {
                if (Session["id"] != null)
                {
                    BindUsers();                
                }
                else
                {
                    Response.Redirect("../login.aspx");
                }
            }
            if (!IsPostBack)
            {
                ShowNotifications();
            }
        }

        private void ShowNotifications()
        {
            string currentUser = Session["id"]?.ToString();
            if (string.IsNullOrEmpty(currentUser))
                return;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // --- filerequest notifications ---
                SqlCommand cmd = new SqlCommand(@"
                    SELECT f.frid, f.titles, r.fullname 
                    FROM filerequest f 
                    INNER JOIN register r ON r.id = f.frby 
                    WHERE f.frto = @user AND f.isNotified = 0", conn);
                cmd.Parameters.AddWithValue("@user", currentUser);

                SqlDataReader reader = cmd.ExecuteReader();
                List<int> fileRequestIds = new List<int>();

                while (reader.Read())
                {
                    int frid = reader.GetInt32(reader.GetOrdinal("frid"));
                    string fullname = reader.GetString(reader.GetOrdinal("fullname"));
                    string title = reader.GetString(reader.GetOrdinal("titles"));
                    fileRequestIds.Add(frid);

                    string message = $"📩 Files requested by: {fullname}";
                    string safeMessage = HttpUtility.JavaScriptStringEncode(message);
                    string script = $"setTimeout(function(){{ showNotification('{safeMessage}', 'filerequest-notif'); }}, 500);";
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), "notif_file_" + frid, script, true);
                }

                reader.Close();

                if (fileRequestIds.Count > 0)
                {
                    SqlCommand updateCmd = new SqlCommand("UPDATE filerequest SET isNotified = 1 WHERE frid IN (" + string.Join(",", fileRequestIds) + ")", conn);
                    updateCmd.ExecuteNonQuery();
                }

                // --- request table notifications ---
                SqlCommand cmd2 = new SqlCommand(@"
                    SELECT re.requestid, r.fullname 
                    FROM request re 
                    INNER JOIN register r ON r.id = re.sender 
                    WHERE re.receiver = @user AND re.isNotified = 0", conn);
                cmd2.Parameters.AddWithValue("@user", currentUser);

                SqlDataReader reader2 = cmd2.ExecuteReader();
                List<int> requestIds = new List<int>();

                while (reader2.Read())
                {
                    int requestid = reader2.GetInt32(reader2.GetOrdinal("requestid"));
                    string fullname = reader2.GetString(reader2.GetOrdinal("fullname"));
                    requestIds.Add(requestid);

                    string message = $"🤝 Connection request from: {fullname}";
                    string safeMessage = HttpUtility.JavaScriptStringEncode(message);
                    string script = $"setTimeout(function(){{ showNotification('{safeMessage}', 'request-notif'); }}, 500);";
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), "notif_req_" + requestid, script, true);
                }

                reader2.Close();

                if (requestIds.Count > 0)
                {
                    SqlCommand updateCmd2 = new SqlCommand("UPDATE request SET isNotified = 1 WHERE requestid IN (" + string.Join(",", requestIds) + ")", conn);
                    updateCmd2.ExecuteNonQuery();
                }
            }
        }

        private void BindUsers()
        {
            string id = Session["id"]?.ToString();
            string query = "SELECT * FROM register WHERE id = @id";
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@id", id);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                DataList1.DataSource = dataTable;
                DataList1.DataBind();
            }
        }        
    }
}