<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BilesenEkle.aspx.cs" Inherits="arduino5.Bilesenler" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="XX-Large" Text="Yeni Bileşen Ekle"></asp:Label>
<br />
<asp:Label ID="Label2" runat="server" Text="Rehbere ve rapora eklenecek sensör, motor veya modül bilgilerini girin." Font-Size="Medium"></asp:Label>
<br />
<br />
<asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Bileşen Adı"></asp:Label>
<br />
<asp:TextBox ID="TextBilesenAdi" runat="server" Font-Size="Large" Height="33px" Width="311px"></asp:TextBox>
<br />
<asp:RequiredFieldValidator ID="kontrol1" runat="server" ControlToValidate="TextBilesenAdi" ErrorMessage="Ad alanını boş bırakmayınız." ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Kategori"></asp:Label>
<br />
<asp:DropDownList ID="ddlKategori" runat="server" Height="40px" Width="153px">
</asp:DropDownList>
<br />
<asp:RequiredFieldValidator ID="kontrol2" runat="server" ControlToValidate="ddlKategori" ErrorMessage="Kategori seçiniz." ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<br />
<asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Gerilim"></asp:Label>
<asp:Label ID="Label7" runat="server" Font-Size="Small" Text="(Gerilim yok ise boş bırakılabilir)"></asp:Label>
<br />
<asp:TextBox ID="TextBoxGerilim" runat="server" Height="33px" Width="311px"></asp:TextBox>
<br />
<br />
<br />
<asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Devre Bağlantı ve Kullanım Notu "></asp:Label>
<br />
<asp:TextBox ID="TextBoxDetay" runat="server" Height="64px" TextMode="MultiLine" Width="318px"></asp:TextBox>
<br />
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBoxDetay" ErrorMessage="Açıklama ekleyiniz." ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<br />
<asp:Button ID="Btnkaydet1" runat="server" Text="Kaydet" Width="121px" OnClick="Btnkaydet1_Click" Height="50px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />


</asp:Content>

