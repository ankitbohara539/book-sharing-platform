using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Admin
{
	public partial class admin_detail : System.Web.UI.Page
	{
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    BindDetails(id);
                    Bindsubmit(id);
                    Bindfile(id);
                }
                else
                {
                    Response.Redirect("verification.aspx");
                }
            }
        }

        private void Bindfile(string id)
        {
            string query = "SELECT * from fileupload WHERE fileby = @fileby AND status = 'Block' order by fileid DESC ";
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@fileby", id);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                GridView1.DataSource = dataTable;
                GridView1.DataBind();
            }
        }

        private void Bindsubmit(string id)
        {
            using (SqlConnection con = new SqlConnection(connectionString))

            {
                string query = "SELECT * FROM register WHERE id = @id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        status.SelectedValue = reader["status"].ToString();
                    }
                    else
                    {
                        Response.Redirect("verification.aspx");
                    }
                }
            }
        }

        private void BindDetails(string id)
        {
            string query = "SELECT * from register WHERE id = @id";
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

        protected void AssignButton_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE register SET status = @status WHERE id = @id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.Parameters.AddWithValue("@status", status.SelectedValue);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        Response.Redirect("verification.aspx");
                    }
                    else
                    {
                        Response.Redirect("verification.aspx");
                    }
                }
            }
        }
    }
}