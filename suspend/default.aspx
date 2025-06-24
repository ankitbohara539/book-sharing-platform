<%@ Page Title="" Language="C#" MasterPageFile="~/suspend/suspend.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BNES.suspend._default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container" style="min-height:80vh; display:flex; justify-content:center; align-items:center;">
        <div class="row">
            <div class="col-md-12" style="text-align:center;">
                <h1 style="text-align:center;">Account Suspended</h1>
                <p>Your account has been suspended. Please contact support for more information.</p>
                <p style="text-align:center; "><b>+977-9800000000</b></p>
                <a href="../logout.aspx" class="btn btn-sm btn-danger" >Log out</a>
            </div>
        </div>
    </div>
</asp:Content>
