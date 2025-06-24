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
    public partial class send_file : System.Web.UI.Page
    {
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["id"] == null)
            {
                Response.Redirect("../login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadRequested();
                LoadSent();
            }
        }

        private void LoadSent()
        {
            string query = @"
                SELECT sf.sfid, sf.sendto, sf.status, 
               fu.title, fu.description, fu.files, fu.category, fu.filetype,
               r.fullname
                FROM sendfile sf
                INNER JOIN fileupload fu ON sf.fileof = fu.fileid
                INNER JOIN register r ON sf.sendto = r.id
                WHERE fu.fileby = @SessionId";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@SessionId", Session["id"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView2.DataSource = dt;
                GridView2.DataBind();
            }
        }



        private void LoadRequested()
        {
            string query = "SELECT f.*, r.fullname FROM filerequest f INNER JOIN register r ON r.id = f.frby WHERE f.frto = @SessionId AND f.frby <> @SessionId AND f.status <> 'Sent' ORDER BY frid DESC";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@SessionId", Session["id"]);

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
                string frid = e.CommandArgument.ToString();
                Response.Redirect($"submitting_approve.aspx?frid={frid}");
            }
        }
    }
}