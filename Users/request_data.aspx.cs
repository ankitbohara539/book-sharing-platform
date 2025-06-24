using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Users
{
	public partial class request_data : System.Web.UI.Page
	{
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["id"] == null)
            {
                Response.Redirect("../login.aspx");
            }
            if (!IsPostBack)
            {
                Bindfiles();
                Bindrequested();
            }
        }

        private void Bindrequested()
        {
            string sender = Session["id"].ToString();

            string query = @"
                    SELECT d.*, r.fullname, r.id  FROM request d
                    INNER JOIN register r ON r.id = d.receiver Where d.sender = @sender AND d.status <> 'Accepted' ";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@sender", sender);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                GridView2.DataSource = dataTable;
                GridView2.DataBind();
            }
        }

        private void Bindfiles()
        {
            string currentUserId = Session["id"].ToString();

            string query = @"
                SELECT * FROM register
                WHERE status <> 'admin' 
                AND id <> @CurrentUserId
                AND id NOT IN (
                SELECT receiver FROM request WHERE sender = @CurrentUserId
                UNION
                SELECT sender FROM request WHERE receiver = @CurrentUserId )";


            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@CurrentUserId", currentUserId);

                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                GridView1.DataSource = dataTable;
                GridView1.DataBind();
            }
        }        
        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Request")
            {
                string receiverId = e.CommandArgument.ToString(); 
                string senderId = Session["id"].ToString();   

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string insertQuery = "INSERT INTO request (sender, receiver) VALUES (@sender, @receiver)";
                    using (SqlCommand cmd = new SqlCommand(insertQuery, connection))
                    {
                        cmd.Parameters.AddWithValue("@sender", senderId);
                        cmd.Parameters.AddWithValue("@receiver", receiverId);
                        connection.Open();
                        cmd.ExecuteNonQuery();
                        Response.Redirect("request_data.aspx");
                    }
                }                
            }
        }

        protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int requestid = Convert.ToInt32(GridView2.DataKeys[e.RowIndex].Value);
                string query = "DELETE FROM request WHERE requestid = @requestid";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@requestid", requestid);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                Bindrequested();
                Bindfiles();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "ErrorAlert",
                    "alert('Please delete Tasks and Tickets Assigned to this users');", true);
            }
        }
    }
}