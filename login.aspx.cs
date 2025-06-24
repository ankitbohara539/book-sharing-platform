using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;

namespace BNES
{
    public partial class login : System.Web.UI.Page
    {
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string input = Email.Text;
            string password = Password.Text;
            string hashedPassword = ComputeSha256Hash(password);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM register WHERE (email = @input OR contact = @input) AND password = @Password";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@input", input);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.HasRows)
                    {
                        reader.Read();
                        string status = reader["status"].ToString();
                        string userId = reader["id"].ToString();

                        if (status == "admin")
                        {
                            Session["id"] = userId;
                            Response.Redirect("~/Admin/default.aspx");
                        }
                        else if (status == "users")
                        {
                            Session["id"] = userId;
                            Response.Redirect("~/Users/default.aspx");
                        }
                        else if (status == "suspend")
                        {
                            Session["id"] = userId;
                            Response.Redirect("~/suspend/default.aspx");
                        }
                    }
                    else
                    {
                        string script = "alert('Incorrect username or password');";
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "ErrorMessage", script, true);
                    }
                }
                catch (Exception ex)
                {
                    string script = $"alert('An error occurred: {HttpUtility.JavaScriptStringEncode(ex.Message)}');";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "ServerError", script, true);
                }
            }
        }

        private string ComputeSha256Hash(string rawData)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }
    }
}
