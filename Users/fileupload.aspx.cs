using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.WebRequestMethods;
using System.Web.Security;

namespace BNES.Users
{
    public partial class fileupload : System.Web.UI.Page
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
                Bindfiles();
            }
        }

        private void Bindfiles()
        {
            string fileby = Session["id"]?.ToString();
            string query = "select * from fileupload WHERE fileby = @fileby AND status <> 'active' order by fileid desc";
                                       
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@fileby", fileby);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dataTable = new DataTable();
                adapter.Fill(dataTable);
                GridView1.DataSource = dataTable;
                GridView1.DataBind();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string description = txtDescription.Text.Trim();
            string category = Category.SelectedValue.Trim();
            string filetype = Filetype.SelectedValue.Trim();
            string status = "Pending";

            string fileUrl = SaveUploadedFile(fileSampleFile.PostedFile);  
            string coverimg = SaveImage(image.PostedFile);  
            SaveFormDatas(title, description, category, filetype, status, fileUrl, coverimg);
            Response.Redirect(Request.Url.AbsoluteUri);
        }
        private string SaveImage(HttpPostedFile file)
        {
            string folderPath = Server.MapPath("~/images/");

            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }
            string fileName = Guid.NewGuid().ToString() + Path.GetExtension(file.FileName);
            string filePath = Path.Combine(folderPath, fileName);
            file.SaveAs(filePath);
            return "~/images/" + fileName;
        }
        private string SaveUploadedFile(HttpPostedFile file)
        {
            string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif", ".zip", ".pdf", ".doc", ".docx" };
            string extension = Path.GetExtension(file.FileName).ToLower();

            if (!allowedExtensions.Contains(extension))
            {
                throw new Exception("File type not allowed.");
            }
            if (file.ContentLength > 1073741824)
            {
                throw new Exception("File size exceeds the 1GB limit.");
            }

            string folderPath = Server.MapPath("~/uploads/");
            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            string fileName = Guid.NewGuid().ToString() + extension;
            string filePath = Path.Combine(folderPath, fileName);
            file.SaveAs(filePath);

            return "~/uploads/" + fileName;
        }

        private void SaveFormDatas(string title, string description, string category, string filetype, string status, string fileUrl, string coverimg)
        {
            string fileby = Session["id"].ToString();
            string query = "INSERT INTO fileupload(fileby, title, description, category, filetype, status, files, coverimg) VALUES(@fileby, @title, @description, @category, @filetype, @status, @files, @coverimg)";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@fileby", fileby);
                cmd.Parameters.AddWithValue("@title", title);
                cmd.Parameters.AddWithValue("@description", description);
                cmd.Parameters.AddWithValue("@category", category);
                cmd.Parameters.AddWithValue("@filetype", filetype);
                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@files", fileUrl);
                cmd.Parameters.AddWithValue("@coverimg", coverimg);
                conn.Open();
                cmd.ExecuteNonQuery();
                Response.Redirect("fileupload.aspx");
            }
        }

        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                string fileid = e.CommandArgument.ToString();
                Response.Redirect($"file_details.aspx?fileid={fileid}");
            }
        }

    }
}
