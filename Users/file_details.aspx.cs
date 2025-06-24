using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

namespace BNES.Users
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
                    Response.Write("<h3>Error: No ID provided</h3>");
                }
            }
        }

        private void BindDetails(string fileid)
        {
            using (SqlConnection con = new SqlConnection(connectionString))

            {
                string query = "SELECT * FROM fileupload WHERE fileid = @fileid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@fileid", fileid);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        txtTitle.Text = reader["title"].ToString();
                        txtDescription.Text = reader["description"].ToString();
                        Category.SelectedValue = reader["category"].ToString();
                        Filetype.SelectedValue = reader["filetype"].ToString();
                        // Set hyperlink to show existing file
                        string filePath = reader["files"].ToString();
                        lnkExistingFile.Text = "View";
                        lnkExistingFile.NavigateUrl = filePath;
                    }
                    else
                    {
                        Response.Redirect("fileupload.aspx");
                    }
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string fileid = Request.QueryString["fileid"];
            string fileUrl = null;

            // Check if user uploaded a new file
            if (fileSampleFile.HasFile)
            {
                fileUrl = SaveUploadedFile(fileSampleFile.PostedFile);
            }
            else
            {
                // Get existing file URL from DB if no new file uploaded
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string selectQuery = "SELECT files FROM fileupload WHERE fileid = @fileid";
                    using (SqlCommand selectCmd = new SqlCommand(selectQuery, con))
                    {
                        selectCmd.Parameters.AddWithValue("@fileid", fileid);
                        con.Open();
                        SqlDataReader reader = selectCmd.ExecuteReader();
                        if (reader.Read())
                        {
                            fileUrl = reader["files"].ToString();
                        }
                        con.Close();
                    }
                }
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE fileupload SET title = @title, description = @description, files = @files, category = @category, filetype = @filetype WHERE fileid = @fileid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@fileid", fileid);
                    cmd.Parameters.AddWithValue("@title", txtTitle.Text);
                    cmd.Parameters.AddWithValue("@description", txtDescription.Text);
                    cmd.Parameters.AddWithValue("@files", fileUrl);
                    cmd.Parameters.AddWithValue("@category", Category.SelectedValue);
                    cmd.Parameters.AddWithValue("@filetype", Filetype.SelectedValue);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    Response.Redirect("fileupload.aspx");
                }
            }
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
    }
}