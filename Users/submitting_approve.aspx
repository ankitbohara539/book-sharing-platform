<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="submitting_approve.aspx.cs" Inherits="BNES.Users.submitting_approve" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid" style="min-height: 100vh; padding-top: 80px; padding-bottom: 30px;">
        <div class="container">
            <div class="row">
                <div style="padding: 20px 0px; width: 100%; display: flex; justify-content: right">
                    <a href="send_file.aspx"><strong style="font-size: 20px;">Back</strong></a>
                </div>
                <asp:DataList ID="DataList1" runat="server">
                    <ItemTemplate>
                        <div class="container" style="box-shadow: 0 1px 5px rgba(0,0,0,0.1); padding-top: 20px; padding-bottom: 20px;">
                            <div class="row">
                                <div class="col-md-3">
                                    <label style="margin: 10px 0px;"><b>Full Name</b></label><br />
                                    <label><%# Eval("fullname") %></label>
                                </div>
                                <div class="col-md-5">
                                    <label style="margin: 10px 0px;"><b>Titles</b></label><br />
                                    <label><%# Eval("titles") %></label>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>

                <div class="container" style="box-shadow: 0 1px 5px rgba(0,0,0,0.1); padding-top: 20px; padding-bottom: 20px; margin-top: 20px;">
                    <div class="row">
                        <div class="col-md-3">
                            <label style="margin: 10px 0px;"><b>Files / Books</b></label><br />
                            <asp:DropDownList ID="files" runat="server" required="true" CssClass="form-control"></asp:DropDownList>

                        </div>
                        <div class="col-md-2">
                            <div style="display: flex; justify-content: center; padding-top: 20px;">
                                <asp:Button ID="sendfile" runat="server" CssClass="btn btn-success"
                                    Style="width: 80%; font-size: 20px; border-radius: 25px;"
                                    Text="Send File" OnClick="sendfile_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
