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
	public partial class friends : System.Web.UI.Page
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
                Bindrequested();
            }
        }

        private void Bindrequested()
        {
            string sender = Session["id"].ToString();

            string query = @"
    SELECT d.*, 
           CASE 
               WHEN d.sender = @sender THEN r2.fullname
               ELSE r1.fullname
           END AS fullname,
           CASE 
               WHEN d.sender = @sender THEN r2.id
               ELSE r1.id
           END AS alt_id
    FROM request d
    INNER JOIN register r1 ON r1.id = d.sender
    INNER JOIN register r2 ON r2.id = d.receiver
    WHERE (d.sender = @sender OR d.receiver = @sender)
      AND d.status = 'Accepted'";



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
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "ErrorAlert",
                    "alert('Please delete Tasks and Tickets Assigned to this users');", true);
            }
        }
    }
}