using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace arduino5
{
    public partial class iletisim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
           
            
            string ad = txtAd.Text.Trim();
            string soyad = txtSoyad.Text.Trim();
            string eposta = txtEposta.Text.Trim();
            string telefon = txtTelefon.Text.Trim();
            string sorun = txtSorun.Text.Trim();
            

            
            if (!Page.IsValid)
            {
                return;
            }        

            
            string baglanti = ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"INSERT INTO iletisim
        (kisi_adi, kisi_soyadi, kisi_eposta, kisi_telefon, kisi_sorun)
        VALUES
        (@kisi_adi, @kisi_soyadi, @kisi_eposta, @kisi_telefon, @kisi_sorun)";

                using (SqlCommand cmd = new SqlCommand(sorgu, con))
                {
                    cmd.Parameters.AddWithValue("@kisi_adi", ad);
                    cmd.Parameters.AddWithValue("@kisi_soyadi", soyad);
                    cmd.Parameters.AddWithValue("@kisi_eposta", eposta);
                    cmd.Parameters.AddWithValue("@kisi_telefon", telefon);
                    cmd.Parameters.AddWithValue("@kisi_sorun", sorun);
                    

                    con.Open();

                    cmd.ExecuteNonQuery();
                }
            }

           
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "basarili",
                "alert('Mesajınız başarıyla gönderildi!');",
                true
            );

           
            txtAd.Text = "";
            txtSoyad.Text = "";
            txtEposta.Text = "";
            txtTelefon.Text = "";
            txtSorun.Text = "";
         
        
    }

        
    }
}