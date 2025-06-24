using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Users
{
	public partial class request_file_update : System.Web.UI.Page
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
                }
                else
                {
                    Response.Write("<h3>Error: No ID provided</h3>");
                }
            }
        }

        private void BindDetails(string frid)
        {
            using (SqlConnection con = new SqlConnection(connectionString))

            {
                string query = "SELECT * FROM filerequest WHERE frid = @frid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@frid", frid);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        titles.Text = reader["titles"].ToString();
                        descriptions.Text = reader["description"].ToString();

                    }
                    else
                    {
                        Response.Redirect("request_file.aspx");
                    }
                }
            }
        }

        protected void AssignButton_Click(object sender, EventArgs e)
        {
            string frid = Request.QueryString["frid"];

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE filerequest SET titles = @titles, description = @description WHERE frid = @frid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@frid", frid);
                    cmd.Parameters.AddWithValue("@titles", titles.Text);
                    cmd.Parameters.AddWithValue("@description", descriptions.Text);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    Response.Redirect("request_file.aspx");
                }
            }
        }
    }
}