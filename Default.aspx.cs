using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Default : Page
{
    // Read the connection string from Web.config
    private readonly string connStr =
        ConfigurationManager.ConnectionStrings["StudentDBConn"].ConnectionString;

    // ───────────────────────────────────────────────
    //  Page Load – bind the GridView on first load
    // ───────────────────────────────────────────────
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Show success message if redirected after save
            if (Request.QueryString["msg"] == "success")
            {
                lblStatus.Text     = "Student registered successfully!";
                lblStatus.CssClass = "status-label status-success";
            }

            BindGrid();
        }
    }

    // ───────────────────────────────────────────────
    //  Save Button Click – insert a new student
    // ───────────────────────────────────────────────
    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Basic validation
        string name  = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();

        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email))
        {
            lblStatus.Text     = "Please enter both Name and Email.";
            lblStatus.CssClass = "status-label status-error";
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Students (Name, Email) VALUES (@Name, @Email)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    // Parameterized query to prevent SQL injection
                    cmd.Parameters.AddWithValue("@Name",  name);
                    cmd.Parameters.AddWithValue("@Email", email);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Redirect to prevent duplicate insert on page refresh (PRG pattern)
            Response.Redirect("Default.aspx?msg=success");
        }
        catch (Exception ex)
        {
            lblStatus.Text     = "Error: " + ex.Message;
            lblStatus.CssClass = "status-label status-error";
        }
    }

    // ───────────────────────────────────────────────
    //  Bind GridView – fetch all students from DB
    // ───────────────────────────────────────────────
    private void BindGrid()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT Id, Name, Email FROM Students ORDER BY Id DESC";

            using (SqlDataAdapter da = new SqlDataAdapter(query, con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}


