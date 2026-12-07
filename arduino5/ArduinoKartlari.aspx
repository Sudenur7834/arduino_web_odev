<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ArduinoKartlari.aspx.cs" Inherits="arduino5.ArduinoKartlari" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Italic="False" Font-Size="XX-Large" Text="Arduino Devre ve Bileşen Rehberi" ForeColor="#245B78"></asp:Label>
<br />
<asp:Label ID="Label2" runat="server" Text="Bileşenleri inceleyin, yeni bileşenler ekleyin ve rapor ekranına geçin" Font-Size="Large" ForeColor="Black"></asp:Label>
<br />
<br />
<asp:Button ID="Button1" runat="server" CssClass="btn" Text="+ Yeni bileşen ekle" PostBackUrl="~/BilesenEkle.aspx" Height="48px" Width="255px" BackColor="#198754" Font-Bold="True" Font-Size="Medium" ForeColor="White" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<br />
<br />

<asp:GridView ID="GridView1" runat="server"
    CellPadding="8"
    AutoGenerateColumns="False" 
    DataKeyNames="bilesen_id"
    Height="298px"
    Width="800px"
    OnRowDeleting="GridView1_RowDeleting" BackColor="White" BorderColor="#DDDDDD" BorderStyle="Solid" BorderWidth="1px" Font-Names="Segoe UI" Font-Size="Medium" GridLines="Horizontal">

    <Columns>
        <asp:BoundField DataField="bilesen_id" HeaderText="Sıra" />
        <asp:BoundField DataField="bilesen_adi" HeaderText="Bileşen Adı" />
        <asp:BoundField DataField="kategori_adi" HeaderText="Kategori Adı" />
        <asp:BoundField DataField="gerilim" HeaderText="Gerilim" />
        <asp:BoundField DataField="kullanim_notu" HeaderText="Kullanım Notu" />

        <asp:TemplateField HeaderText="İşlem">
            <ItemTemplate>
                <asp:Button ID="btnSil" runat="server"
                    Text="Sil"
                    CommandName="Delete"
                    CommandArgument='<%# Eval("bilesen_id") %>'
                    OnClientClick="return confirm('Bu bileşeni silmek istediğinize emin misiniz?');"
                    BackColor="#DC3545"
                    ForeColor="White"
                    BorderStyle="None"
                    Height="30px"
                    Width="60px" />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>
</asp:GridView>
    <asp:SqlDataSource ID="localhost" runat="server"></asp:SqlDataSource> 
<br />
<br />
</asp:Content>
