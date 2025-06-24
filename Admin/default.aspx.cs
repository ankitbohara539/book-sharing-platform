using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BNES.Admin
{
    public partial class _default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    // 1) Verify connection string exists
                    var connectionString = ConfigurationManager
                        .ConnectionStrings["MyDBConnection"]?.ConnectionString;
                    if (string.IsNullOrEmpty(connectionString))
                        throw new ConfigurationErrorsException("Database connection string is missing");

                    // 2) Get and display simple counts
                    litUserCount.Text = GetCount("SELECT COUNT(*) FROM register").ToString("N0");
                    litFileCount.Text = GetCount("SELECT COUNT(*) FROM fileupload").ToString("N0");

                    // 3) Get grouped data for the two charts
                    var usersByStatus = GetGroupedData(
                        "SELECT COALESCE(status, 'Unknown') AS Status, COUNT(*) AS Count " +
                        "FROM register GROUP BY COALESCE(status, 'Unknown')"
                    );
                    var filesByCategory = GetGroupedData(
                        "SELECT COALESCE(category, 'Uncategorized') AS Category, COUNT(*) AS Count " +
                        "FROM fileupload GROUP BY COALESCE(category, 'Uncategorized')"
                    );

                    // 4) Serialize into hidden fields
                    SerializeData(usersByStatus, filesByCategory);
                }
                catch (Exception ex)
                {
                    LogError(ex);
                    DisplaySafeErrorMessage();
                }
            }
        }

        private int GetCount(string query)
        {
            using (var conn = new SqlConnection(
                       ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString))
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.CommandTimeout = 30;
                conn.Open();
                var result = cmd.ExecuteScalar();
                return (result == null || result == DBNull.Value)
                    ? 0
                    : Convert.ToInt32(result);
            }
        }

        // ✅ Now truly generic: reads first column as key, second as value
        private Dictionary<string, int> GetGroupedData(string query)
        {
            var data = new Dictionary<string, int>();
            using (var conn = new SqlConnection(
                       ConfigurationManager.ConnectionStrings["MyDBConnection"].ConnectionString))
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.CommandTimeout = 30;
                conn.Open();
                using (var rdr = cmd.ExecuteReader())
                {
                    while (rdr.Read())
                    {
                        var key = rdr.GetValue(0)?.ToString() ?? "Unknown";
                        var value = rdr.IsDBNull(1) ? 0 : rdr.GetInt32(1);
                        data[key] = value;
                    }
                }
            }
            return data;
        }

        private void SerializeData(params Dictionary<string, int>[] datasets)
        {
            var serializer = new JavaScriptSerializer();
            if (datasets.Length > 0)
                hfUsersByStatus.Value = serializer.Serialize(datasets[0]);
            if (datasets.Length > 1)
                hfFilesByCategory.Value = serializer.Serialize(datasets[1]);
        }

        private void LogError(Exception ex)
        {
            // TODO: Hook into your real logging here
            System.Diagnostics.Trace.TraceError(
                $"Admin Dashboard Error: {ex.Message}\n{ex.StackTrace}"
            );
        }

        private void DisplaySafeErrorMessage()
        {
            const string safeMessage = "Error loading dashboard data. Please try again later.";
            litUserCount.Text = "N/A";
            litFileCount.Text = "N/A";
            ErrorMessageLabel.CssClass = "alert alert-danger";
            ErrorMessageLabel.Text = safeMessage;
            ErrorMessageLabel.Visible = true;
        }
    }
}