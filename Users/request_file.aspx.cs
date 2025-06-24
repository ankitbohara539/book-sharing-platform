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
    public partial class request_file : System.Web.UI.Page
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
                LoadUsers();
                LoadRequested();
            }
        }

        private void LoadRequested()
        {
            string query = "SELECT f.*, r.fullname FROM filerequest f INNER JOIN register r ON r.id = f.frto WHERE f.frby = @SessionId AND f.frto <> @SessionId AND f.status <> 'Sent' order by frid DESC";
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

        private void LoadUsers()
        {
            string id = Session["id"]?.ToString();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT d.*, 
                        CASE 
                            WHEN d.sender = @id THEN r2.fullname
                            ELSE r1.fullname
                        END AS fullname,
                        CASE 
                            WHEN d.sender = @id THEN r2.id
                            ELSE r1.id
                        END AS alt_id
                    FROM request d
                    INNER JOIN register r1 ON r1.id = d.sender
                    INNER JOIN register r2 ON r2.id = d.receiver
                    WHERE (d.sender = @id OR d.receiver = @id)
                    AND d.status = 'Accepted'";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();

                    SqlDataReader reader = cmd.ExecuteReader();
                    assigntoo.DataSource = reader;
                    assigntoo.DataTextField = "fullname";
                    assigntoo.DataValueField = "alt_id";
                    assigntoo.DataBind();
                }
            }

            assigntoo.Items.Insert(0, new ListItem("-- Select User --", ""));
        }

        protected void AssignTask(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(assigntoo.SelectedValue) ||
                string.IsNullOrWhiteSpace(titles.Text) ||
                string.IsNullOrWhiteSpace(descriptions.Text))
            {
                return;
            }

            string assignedById = Session["id"]?.ToString();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO filerequest (frto, titles, description, frby) VALUES (@frto, @titles, @description, @frby)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@frto", assigntoo.SelectedValue);
                    cmd.Parameters.AddWithValue("@titles", titles.Text);
                    cmd.Parameters.AddWithValue("@description", descriptions.Text);
                    cmd.Parameters.AddWithValue("@frby", assignedById);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            Response.Redirect(Request.RawUrl);
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                string frid = e.CommandArgument.ToString();
                Response.Redirect($"request_file_update.aspx?frid={frid}");
            }
        }
    }
}
