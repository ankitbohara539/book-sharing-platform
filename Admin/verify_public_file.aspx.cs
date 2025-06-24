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
	public partial class verify_public_file : System.Web.UI.Page
	{
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRegister();
            }
        }
        private void BindRegister()
        {
            string query = @"
                    SELECT f.*, r.fullname 
                    FROM fileupload f
                    JOIN register r ON f.fileby = r.id
                    WHERE f.filetype = 'Public' order by f.fileid desc";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                string fileid = e.CommandArgument.ToString();
                Response.Redirect($"file_details.aspx?fileid={fileid}");
            }
        }
    }
}