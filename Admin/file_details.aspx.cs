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
	public partial class file_details : System.Web.UI.Page
	{
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string fileid = Request.QueryString["fileid"];
                if (!string.IsNullOrEmpty(fileid))
                {
                    BindDetails(fileid);
                }
                else
                {
                    Response.Redirect("verify_public_file.aspx");
                }
            }
        }

        private void BindDetails(string fileid)
        {
            string query = "SELECT fileupload.*, register.fullname FROM fileupload JOIN register ON register.id = fileupload.fileby WHERE fileupload.fileid = @fileid order by fileupload.fileid DESC;";
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@fileid", fileid);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                DataList1.DataSource = dataTable;
                DataList1.DataBind();
            }
        }

        protected void Updatestatus_Click(object sender, EventArgs e)
        {
            string fileid = Request.QueryString["fileid"];

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE fileupload SET status = @status WHERE fileid = @fileid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@fileid", fileid);
                    cmd.Parameters.AddWithValue("@status", status.SelectedValue);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        Response.Redirect("verify_public_file.aspx");
                    }
                    else
                    {
                        Response.Redirect("verify_public_file.aspx");
                    }
                }
            }
        }
    }
}