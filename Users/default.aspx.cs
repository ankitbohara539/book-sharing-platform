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
    public partial class _default : System.Web.UI.Page
    {
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        private int PageSize = 5;
        private const int MaxDisplayPages = 3;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ViewState["CurrentPage"] = 1;
                BindData(1, "");
                BindNotices();
            }
        }

        private void BindNotices()
        {
            string query = @"SELECT N.*, R.fullname 
                             FROM notice N 
                             INNER JOIN register R ON N.noticeby = R.id 
                             ORDER BY N.noticeid DESC";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                privatenote.DataSource = dt;
                privatenote.DataBind();
            }
        }

        protected void btnSearch_Click1(object sender, EventArgs e)
        {
            string searchText = TextSearch.Text.Trim();
            ViewState["CurrentPage"] = 1;
            BindData(1, searchText);
        }

        private void BindData(int pageIndex, string searchQuery)
        {
            string filter = "WHERE f.status = 'active'";
            if (!string.IsNullOrEmpty(searchQuery))
            {
                filter += " AND (f.title LIKE @SearchQuery OR r.fullname LIKE @SearchQuery OR f.files LIKE @SearchQuery)";
            }

            string query = $@"
            WITH Results AS 
            (
                SELECT 
                    ROW_NUMBER() OVER (ORDER BY f.fileid DESC) AS RowNum, 
                    f.fileid, 
                    f.title, 
                    f.files AS filepath,
                    f.filetype,
                    r.fullname, 
                    r.id AS regid 
                FROM fileupload f 
                INNER JOIN register r ON f.fileby = r.id 
                {filter}
            )
            SELECT * FROM Results 
            WHERE RowNum > @StartRow AND RowNum <= @EndRow;

            SELECT COUNT(*) 
            FROM fileupload f 
            INNER JOIN register r ON f.fileby = r.id 
            {filter};";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@StartRow", (pageIndex - 1) * PageSize);
                command.Parameters.AddWithValue("@EndRow", pageIndex * PageSize);

                if (!string.IsNullOrEmpty(searchQuery))
                {
                    command.Parameters.AddWithValue("@SearchQuery", "%" + searchQuery + "%");
                }

                connection.Open();
                using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                {
                    DataSet ds = new DataSet();
                    adapter.Fill(ds);

                    rptNotices.DataSource = ds.Tables[0];
                    rptNotices.DataBind();

                    int totalRecords = Convert.ToInt32(ds.Tables[1].Rows[0][0]);
                    BindPagination(pageIndex, totalRecords);
                    lblNoResults.Visible = ds.Tables[0].Rows.Count == 0;
                }
            }
        }

        protected void rptNotices_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                HyperLink lnk = (HyperLink)e.Item.FindControl("lnkExistingFile");
                lnk.Attributes.Add("download", "");

                Label lblLikeCount = (Label)e.Item.FindControl("lblLikeCount");
                HiddenField hiddenFieldId = new HiddenField();
                hiddenFieldId.Value = ((System.Data.DataRowView)e.Item.DataItem)["fileid"].ToString();
                int fileId = int.Parse(hiddenFieldId.Value);

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT ISNULL(SUM(likes), 0) AS TotalLikes, ISNULL(SUM(dislikes), 0) AS TotalDislikes FROM filefeedback WHERE fbto = @fileid", con);
                    cmd.Parameters.AddWithValue("@fileid", fileId);

                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        decimal likes = reader.GetDecimal(0);
                        decimal dislikes = reader.GetDecimal(1);
                        lblLikeCount.Text = $"👍 {likes:0} | 👎 {dislikes:0}";
                    }
                }
            }
        }

        private void BindPagination(int currentPage, int totalRecords)
        {
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);
            ViewState["TotalPages"] = totalPages;

            DataTable dt = new DataTable();
            dt.Columns.Add("PageIndex");
            dt.Columns.Add("IsCurrentPage");

            int startPage = Math.Max(1, currentPage - MaxDisplayPages / 2);
            int endPage = Math.Min(totalPages, startPage + MaxDisplayPages - 1);

            if (endPage - startPage + 1 < MaxDisplayPages)
            {
                startPage = Math.Max(1, endPage - MaxDisplayPages + 1);
            }

            for (int i = startPage; i <= endPage; i++)
            {
                dt.Rows.Add(i, i == currentPage);
            }

            PaginationRepeater.DataSource = dt;
            PaginationRepeater.DataBind();

            lnkPrevious.Enabled = currentPage > 1;
            lnkNext.Enabled = currentPage < totalPages;
        }

        protected void Pagination_Command(object sender, CommandEventArgs e)
        {
            int currentPage = (int)(ViewState["CurrentPage"] ?? 1);
            int totalPages = (int)(ViewState["TotalPages"] ?? 1);
            string searchQuery = TextSearch.Text.Trim();

            switch (e.CommandArgument.ToString())
            {
                case "Next":
                    currentPage = Math.Min(currentPage + 1, totalPages);
                    break;
                case "Prev":
                    currentPage = Math.Max(currentPage - 1, 1);
                    break;
                default:
                    currentPage = Convert.ToInt32(e.CommandArgument);
                    break;
            }

            ViewState["CurrentPage"] = currentPage;
            BindData(currentPage, searchQuery);
        }

        protected void btnLike_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int fileId = int.Parse(btn.CommandArgument.ToString());
            string id = Session["id"]?.ToString();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM filefeedback WHERE fbto = @fileid AND feedbackby = @id";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@fileid", fileId);
                checkCmd.Parameters.AddWithValue("@id", id);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists == 0)
                {
                    string insertQuery = "INSERT INTO filefeedback (fbto, feedbackby, likes, dislikes) VALUES (@fileid, @id, 1, 0)";
                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@fileid", fileId);
                    insertCmd.Parameters.AddWithValue("@id", id);
                    insertCmd.ExecuteNonQuery();
                }
            }

            BindData((int)ViewState["CurrentPage"], TextSearch.Text.Trim());
        }


        protected void btnDislike_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int fileId = int.Parse(btn.CommandArgument.ToString());
            string id = Session["id"]?.ToString();



            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string checkQuery = "SELECT COUNT(*) FROM filefeedback WHERE fbto = @fileid AND feedbackby = @id";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@fileid", fileId);
                checkCmd.Parameters.AddWithValue("@id", id);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists == 0)
                {
                    string insertQuery = "INSERT INTO filefeedback (fbto, feedbackby, likes, dislikes) VALUES (@fileid, @id, 0, 1)";
                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@fileid", fileId);
                    insertCmd.Parameters.AddWithValue("@id", id);
                    insertCmd.ExecuteNonQuery();
                }
            }

            BindData((int)ViewState["CurrentPage"], TextSearch.Text.Trim());
        }
        
    }
}
