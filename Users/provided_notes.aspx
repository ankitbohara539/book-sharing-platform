<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="provided_notes.aspx.cs" Inherits="BNES.Users.provided_notes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <div class="container">
            <h5 style="padding-top: 10px;">Files Provided by the Friends</h5>
            <div class="row">
                <asp:Repeater ID="files" runat="server" OnItemDataBound="rptNotices_ItemDataBound">
                    <ItemTemplate>
                        <div class="card mb-4 border-0 shadow-sm rounded-4">
                            <div style="display:flex;">
                                <div style="align-content:center;">
                                    <itemtemplate>
                                        <img src='<%# ResolveUrl(Eval("coverimg").ToString()) %>' alt="Image" style="width: 80px; height: 80px; object-fit: cover; border-radius:8px;" />
                                    </itemtemplate>
                                </div>
                                <div class="card-body">
                                    <h6 class="card-title fw-bold text-dark mb-2">
                                        <%# Eval("title") %>
        </h6>


                                    <div style="display: flex; justify-content: space-between;">
                                        <p class="card-subtitle text-muted small mb-3">
                                            By: <%# Eval("fullname") %>
                                        </p>
                                        <div>
                                            <asp:HyperLink ID="HyperLink1"
                                                CssClass="btn btn-sm btn-info"
                                                runat="server"
                                                Target="_blank"
                                                NavigateUrl='<%# Eval("files") %>'
                                                Text='<%# "View " %>' />

                                            <asp:HyperLink ID="lnkExistingFile"
                                                CssClass="btn btn-sm btn-secondary"
                                                runat="server"
                                                Target="_blank"
                                                NavigateUrl='<%# Eval("files") %>'
                                                Text='<%# "Download " %>' />
                                        </div>

                                    </div>
                                </div>
                            </div>



                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
