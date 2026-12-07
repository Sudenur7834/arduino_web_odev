<%@ Page Title="Raporlar" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RaporViewer.aspx.cs" Inherits="arduino5.RaporViewer" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding:20px;">

        <h2>Arduino Raporları</h2>

        <h3>Bileşenler Raporu</h3>

        <rsweb:ReportViewer
            ID="ReportViewer1"
            runat="server"
            Width="100%"
            Height="350px"
            ProcessingMode="Local">
        </rsweb:ReportViewer>

        <hr />

        <h3>Kategoriler Raporu</h3>

        <rsweb:ReportViewer
            ID="ReportViewer2"
            runat="server"
            Width="100%"
            Height="350px"
            ProcessingMode="Local">
        </rsweb:ReportViewer>

        <hr />

        <h3>İletişim Raporu</h3>

        <rsweb:ReportViewer
            ID="ReportViewer3"
            runat="server"
            Width="100%"
            Height="350px"
            ProcessingMode="Local">
        </rsweb:ReportViewer>

    </div>

</asp:Content>