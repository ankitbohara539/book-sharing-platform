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
	public partial class accept_request : System.Web.UI.Page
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
                    SELECT d.*, r.fullname, r.id  FROM request d
                    INNER JOIN register r ON r.id = d.sender Where d.receiver = @sender AND d.status <> 'Accepted' ";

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

        protected void GridView2_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Accept" || e.CommandName == "Decline")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView2.Rows[index];
                string requestId = GridView2.DataKeys[index].Value.ToString();
                string newStatus = e.CommandName == "Accept" ? "Accepted" : "Declined";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE request SET status = @status WHERE requestid = @requestid", conn);
                    cmd.Parameters.AddWithValue("@status", newStatus);
                    cmd.Parameters.AddWithValue("@requestid", requestId);
                    cmd.ExecuteNonQuery();
                }
                Bindrequested();
            }
        }
    }
}