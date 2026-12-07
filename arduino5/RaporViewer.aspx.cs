using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace arduino5
{
    public partial class RaporViewer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
                KategoriRaporunuGetir();
                BilesenRaporunuGetir();
                IletisimRaporunuGetir();
            }
        }

        private void BilesenRaporunuGetir()
        {
            string baglanti = System.Configuration.ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"
                  SELECT
                  b.bilesen_id,
                  b.bilesen_adi,
                  CAST(ISNULL(k.kategori_adi, 'Kategori bulunamadı') AS NVARCHAR(100)) AS kategori_id,
                  b.gerilim,
                  b.kullanim_notu
                  FROM bilesenler b
                  LEFT JOIN kategoriler k
                  ON b.kategori_id = k.kategori_id";
                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                ReportViewer1.LocalReport.ReportPath =
                Server.MapPath("~/RaporDosyalari/BilesenlerRaporu.rdlc");

                ReportViewer1.LocalReport.DataSources.Clear();

                ReportDataSource kaynak =
                    new ReportDataSource("dsBilesenler", dt);

                ReportViewer1.LocalReport.DataSources.Add(kaynak);

                ReportViewer1.LocalReport.Refresh();
            }
        }

        private void KategoriRaporunuGetir()
        {
            string baglanti = System.Configuration.ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"
            SELECT kategori_id, kategori_adi
            FROM kategoriler";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                ReportViewer2.LocalReport.ReportPath =
                    Server.MapPath("~/RaporDosyalari/KategoriRaporu.rdlc");

                ReportViewer2.LocalReport.DataSources.Clear();

                ReportDataSource kaynak =
                    new ReportDataSource("dsKategoriler", dt);

                ReportViewer2.LocalReport.DataSources.Add(kaynak);

                ReportViewer2.LocalReport.Refresh();
            }
        }

        private void IletisimRaporunuGetir()
        {
            string baglanti = System.Configuration.ConfigurationManager
                .ConnectionStrings["ArduinoDb"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = @"
            SELECT
                kisi_id,
                kisi_adi,
                kisi_soyadi,
                kisi_eposta,
                kisi_telefon,
                kisi_sorun
            FROM iletisim";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                ReportViewer3.LocalReport.ReportPath =
                    Server.MapPath("~/RaporDosyalari/IletisimRaporu.rdlc");

                ReportViewer3.LocalReport.DataSources.Clear();

                ReportDataSource kaynak =
                    new ReportDataSource("dsIletisim", dt);

                ReportViewer3.LocalReport.DataSources.Add(kaynak);

                ReportViewer3.LocalReport.Refresh();
            }
        }
    }
}