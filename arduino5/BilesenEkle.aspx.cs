using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace arduino5
{
    public partial class Bilesenler : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                KategorileriGetir();
            }
        }
        private void KategorileriGetir()
        {
            string baglanti = ConfigurationManager
                .ConnectionStrings["ArduinoDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "SELECT kategori_id, kategori_adi FROM kategoriler";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlKategori.DataSource = dt;
                ddlKategori.DataTextField = "kategori_adi";
                ddlKategori.DataValueField = "kategori_id";
                ddlKategori.DataBind();

                ddlKategori.Items.Insert(0, new ListItem("Kategori Seçiniz", "0"));
            }
        }

        protected void Btnkaydet1_Click(object sender, EventArgs e)
        {
           
            string ad = TextBilesenAdi.Text.Trim();
            string gerilim = TextBoxGerilim.Text.Trim();
            string kullanimNotu = TextBoxDetay.Text.Trim();

            
            int kategoriID = Convert.ToInt32(ddlKategori.SelectedValue);

           
            if (string.IsNullOrWhiteSpace(ad))
            {
                Response.Write("<script>alert('Bileşen adı boş bırakılamaz!');</script>");
                return;
            }

            if (kategoriID == 0)
            {
                Response.Write("<script>alert('Lütfen kategori seçiniz!');</script>");
                return;
            }

            if (string.IsNullOrWhiteSpace(kullanimNotu))
            {
                Response.Write("<script>alert('Kullanım notu boş bırakılamaz!');</script>");
                return;
            }

           
            string baglanti = ConfigurationManager
                .ConnectionStrings["ArduinoDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"INSERT INTO Bilesenler
                    (bilesen_adi, kategori_id, gerilim, kullanim_notu)
                    VALUES
                    (@ad, @kategoriID, @gerilim, @kullanimNotu)";

                using (SqlCommand cmd = new SqlCommand(sorgu, con))
                {
                    cmd.Parameters.AddWithValue("@ad", ad);
                    cmd.Parameters.AddWithValue("@kategoriID", kategoriID);
                    cmd.Parameters.AddWithValue("@gerilim", gerilim);
                    cmd.Parameters.AddWithValue("@kullanimNotu", kullanimNotu);

                    con.Open();

                    cmd.ExecuteNonQuery();
                }
            }

           
            Response.Write("<script>alert('Bileşen başarıyla kaydedildi!');</script>");

            
            TextBilesenAdi.Text = "";
            TextBoxGerilim.Text = "";
            TextBoxDetay.Text = "";

            ddlKategori.SelectedIndex = 0;




        }

       
    }
}