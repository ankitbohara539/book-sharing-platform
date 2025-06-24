using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Configuration;

namespace BNES.Users
{
	public partial class provided_notes : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if(!IsPostBack)
            {
                if (Session["id"] == null)
                {
                    Response.Redirect("~/Login.aspx");
                }
                else
                {
                    Bindfiles();
                }
            }
        }

        private void Bindfiles()
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

            string query = "select s.*, f.*, r.fullname from sendfile s INNER JOIN fileupload f ON f.fileid = s.fileof INNER JOIN register r ON r.id = f.fileby where s.sendto = @SessionId ORDER BY sfid DESC";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@SessionId", Session["id"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                files.DataSource = dt;
                files.DataBind();
            }
        }

        protected void rptNotices_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item ||
                e.Item.ItemType == ListItemType.AlternatingItem)
            {
                HyperLink lnk = (HyperLink)e.Item.FindControl("lnkExistingFile");
                lnk.Attributes.Add("download", "");
            }
        }
    }
}