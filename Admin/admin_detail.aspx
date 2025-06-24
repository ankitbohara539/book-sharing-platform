<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.Master" AutoEventWireup="true" CodeBehind="admin_detail.aspx.cs" Inherits="BNES.Admin.admin_detail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid" style="min-height: 100vh; padding-top: 80px; padding-bottom: 30px;">
        <div class="container">
            <div class="row">
                <div style="padding: 20px 0px; width: 100%; display: flex; justify-content: right">
                    <a href="verification.aspx"><strong style="font-size: 20px;">Back</strong></a>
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
                                    <label style="margin: 10px 0px;"><b>Contact</b></label><br />
                                    <label><%# Eval("contact") %></label>
                                </div>
                                <div class="col-md-2">
                                    <label style="margin: 10px 0px;"><b>E-mail</b></label><br />
                                    <asp:Label runat="server" Text='<%# Eval("email") %>'></asp:Label>
                                </div>
                                <div class="col-md-2">
                                    <label style="margin: 10px 0px;"><b>Status</b></label><br />
                                    <asp:Label runat="server" Text='<%# Eval("status") %>'></asp:Label>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>

                <div class="container">
                    <div class="row">
                        <div class="col-md-4" style="box-shadow: 0 1px 5px rgba(0,0,0,0.1); padding-top: 20px; padding-bottom: 20px; margin-top: 20px;">
                            <label style="margin: 10px 0px;"><b>Status</b></label><br />
                            <asp:DropDownList ID="status" runat="server" CssClass="form-control" Style="width: 100%; border-radius: 5px; padding: 5px 10px; margin: 10px 0px; outline: none; border: none; font-size: 18px; box-shadow: 0 0 3px rgba(0,0,0,0.2);">
                                <asp:ListItem Text="users" Value="users" />
                                <asp:ListItem Text="admin" Value="admin" />
                                <asp:ListItem Text="suspend" Value="suspend" />
                            </asp:DropDownList>
                            <br />
                            <div style="display: flex; justify-content: center; padding-top: 20px;">
                                <asp:Button ID="AssignButton" runat="server" CssClass="btn btn-success"
                                    Style="width: 80%; font-size: 20px; border-radius: 25px;"
                                    Text="update Status" OnClick="AssignButton_Click" />
                            </div>
                        </div>
                        <div class="col-md-8">
                            <div class="p-2">
                                <h5>Blocked Files</h5>
                                <asp:GridView ID="GridView1" runat="server"
                                    DataKeyNames="fileid"
                                    CssClass="table table-striped"
                                    AutoGenerateColumns="False">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.N">
                                            <ItemTemplate>
                                                <%# Container.DataItemIndex + 1 %>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="title" HeaderText="Title" />
                                        <asp:BoundField DataField="category" HeaderText="Category" />
                                        <asp:BoundField DataField="status" HeaderText="status" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
