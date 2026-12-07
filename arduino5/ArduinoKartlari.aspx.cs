using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace arduino5
{
    public partial class ArduinoKartlari : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BilesenleriGetir();
            }
        }

        
        private void BilesenleriGetir()
        {
            string baglanti = ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"
                    SELECT
                        b.bilesen_id,
                        b.bilesen_adi,
                        k.kategori_adi,
                        b.gerilim,
                        b.kullanim_notu
                    FROM bilesenler b
                    INNER JOIN kategoriler k
                    ON b.kategori_id = k.kategori_id";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
           
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            string baglanti = ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "DELETE FROM bilesenler WHERE bilesen_id = @id";

                using (SqlCommand cmd = new SqlCommand(sorgu, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);

                    con.Open();

                    cmd.ExecuteNonQuery();
                }
            }
            
            BilesenleriGetir();
        }
    }
}