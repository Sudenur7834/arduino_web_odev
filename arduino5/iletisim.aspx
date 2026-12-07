<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="iletisim.aspx.cs" Inherits="arduino5.iletisim" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="XX-Large" Text="Bizimle İletişime Geç Sorun Bildir"></asp:Label>
<br />
<asp:Label ID="Label2" runat="server" Text="Arduino Rehberi hakkında görüşlerinizi, önerilerinizi veya sorularınızı aşağıdaki formu kullanarak bize iletebilirsiniz. " Font-Size="Medium"></asp:Label>
<br />
<br />
<asp:Label ID="Label3" runat="server" Text="Ad" Font-Bold="True" Font-Size="X-Large"></asp:Label>
<br />
<asp:TextBox ID="txtAd" runat="server" Height="35px" Width="260px"></asp:TextBox>
<br />
    <asp:RequiredFieldValidator ID="error1" runat="server" ControlToValidate="txtAd" ErrorMessage="Ad alanı boş bırakılmaz" ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="Label4" runat="server" Font-Bold="True" Text="Soyad" Font-Size="X-Large"></asp:Label>
<br />
<asp:TextBox ID="txtSoyad" runat="server" Height="35px" Width="260px"></asp:TextBox>
<br />
    <asp:RequiredFieldValidator ID="error2" runat="server" ControlToValidate="txtSoyad" ErrorMessage="Soyad alanı boş bırakılmaz" ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="Label5" runat="server" Font-Bold="True" Text="E-Posta" Font-Size="X-Large"></asp:Label>
<br />
<asp:TextBox ID="txtEposta" runat="server" Height="35px" Width="260px"></asp:TextBox>
    <br />
    <asp:RegularExpressionValidator ID="kontrolPosta" runat="server" ControlToValidate="txtEposta" ErrorMessage="Geçerli bir E-Posta giriniz!" ForeColor="Red" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" Font-Size="Large"></asp:RegularExpressionValidator>
<br />
    <asp:RequiredFieldValidator ID="error3" runat="server" ControlToValidate="txtEposta" ErrorMessage="E-Posta alanı boş bırakılmaz" ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="Label6" runat="server" Font-Bold="True" Text="Telefon" Font-Size="X-Large"></asp:Label>
<br />
<asp:TextBox ID="txtTelefon" runat="server" Height="35px" Width="260px"></asp:TextBox>
    <br />
    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtTelefon" ErrorMessage="Geçerli değer giriniz" ForeColor="Red" ValidationExpression="^[0-9]{11}$"></asp:RegularExpressionValidator>
<br />
    <asp:RequiredFieldValidator ID="error4" runat="server" ControlToValidate="txtTelefon" ErrorMessage="Telefon alanı boş bırakılmaz" ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="Label7" runat="server" Font-Bold="True" Text="Bildirmek İstediğiniz Sorunu Yazınız" Font-Size="X-Large"></asp:Label>
<br />
<asp:TextBox ID="txtSorun" runat="server" Height="100px" TextMode="MultiLine" Width="260px"></asp:TextBox>
    <br />
    <asp:RequiredFieldValidator ID="error5" runat="server" ControlToValidate="txtSorun" ErrorMessage="Sorun alanı boş bırakılmaz" ForeColor="Red" Font-Size="Large"></asp:RequiredFieldValidator>
<br />
<br />
<asp:Button ID="Button1" runat="server" Text="Gönder" OnClick="Button1_Click" Height="50px" Width="121px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />

</asp:Content>
