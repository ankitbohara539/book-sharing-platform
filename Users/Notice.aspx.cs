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
    public partial class Notice : System.Web.UI.Page
    {
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["id"] == null)
                {
                    Response.Redirect("../login.aspx");
                    return;
                }

                BindNotices();

            }

        }

        private void BindNotices()
        {
            string id = Session["id"].ToString();
            string query = "SELECT noticeid, title FROM notice WHERE noticeby = @id ORDER BY noticeid DESC;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", id);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvNotices.DataSource = dt;
                gvNotices.DataBind();
            }
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text))
            {

                return;
            }

            string noticeby = Session["id"].ToString();
            string query = "INSERT INTO notice (noticeby, title) VALUES (@noticeby, @title)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@noticeby", noticeby);
                cmd.Parameters.AddWithValue("@title", txtTitle.Text.Trim());

                conn.Open();
                cmd.ExecuteNonQuery();


                txtTitle.Text = "";

                BindNotices();
                Response.Redirect("Notice.aspx");

            }
        }







        protected void gvNotices_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvNotices.EditIndex = e.NewEditIndex;
            BindNotices();
        }

        protected void gvNotices_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int noticeId = Convert.ToInt32(gvNotices.DataKeys[e.RowIndex].Value);
            string userId = Session["id"].ToString();

            TextBox txtTitle = (TextBox)gvNotices.Rows[e.RowIndex].FindControl("txtEditTitle");

            if (VerifyNoticeOwnership(noticeId, userId))
            {
                string query = "UPDATE notice SET title = @title WHERE noticeid = @noticeid";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@noticeid", noticeId);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    gvNotices.EditIndex = -1;
                    BindNotices();


                }
            }
            else
            {

                gvNotices.EditIndex = -1;
                BindNotices();
            }
        }

        protected void gvNotices_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvNotices.EditIndex = -1;
            BindNotices();
        }

        protected void gvNotices_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int noticeId = Convert.ToInt32(gvNotices.DataKeys[e.RowIndex].Value);
            string userId = Session["id"].ToString();

            if (VerifyNoticeOwnership(noticeId, userId))
            {
                string query = "DELETE FROM notice WHERE noticeid = @noticeid";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@noticeid", noticeId);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    BindNotices();

                }
            }
            else
            {

            }
        }
        private bool VerifyNoticeOwnership(int noticeId, string userId)
        {
            string query = "SELECT COUNT(1) FROM notice WHERE noticeid = @noticeid AND noticeby = @noticeby";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@noticeid", noticeId);
                cmd.Parameters.AddWithValue("@noticeby", userId);

                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }
    }
}