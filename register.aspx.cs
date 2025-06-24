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
	public partial class register : System.Web.UI.Page
	{
        string connectionString = WebConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button1_Click(object sender, EventArgs e)
        {
            string fullname = Fname.Text;
            string contact = Contact.Text;
            string email = Email.Text;
            string password = Password.Text;
            if (IsUserRegistered(contact, email))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('User already registered with the provided contact or email.');", true);
            }
            else
            {
                SaveFormData(fullname, contact, email, password);
            }
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('An unexpected error occurred. Please try again later.');", true);
        }
        private bool IsUserRegistered(string contact, string email)
        {
            string query = "SELECT COUNT(*) FROM register WHERE contact = @contact OR email = @email";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@contact", contact);
                cmd.Parameters.AddWithValue("@email", email);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }
        private void SaveFormData(string fullname, string contact, string email, string password)
        {
            string hashedPassword = ComputeSha256Hash(password);
            string query = "INSERT INTO register (fullname, contact, email, password) " +
                           "VALUES (@fullname, @contact, @email, @password)";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@fullname", fullname);
                cmd.Parameters.AddWithValue("@contact", contact);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@password", hashedPassword);
                conn.Open();
                cmd.ExecuteNonQuery();
                Response.Redirect("login.aspx");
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