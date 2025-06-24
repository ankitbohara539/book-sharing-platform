<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BNES.Users._default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .pagination {
            margin: 0;
            gap: 0.5rem;
        }

        .page-item.active .page-link {
            background-color: #0d6efd;
            border-color: #0d6efd;
            color: white;
        }

        .page-link {
            color: #0d6efd;
            border-radius: 0.5rem;
            padding: 0.5rem 1rem;
        }

        .logo {
            font-weight: 600;
            font-size: 1.8rem;
            color: #1f2a44;
            padding: 1rem 0;
        }

        .search-box {
            background: white;
            padding: 1rem;
            border-radius: 0.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-bottom: 10px;
        }

        .note-card {
            background: white;
            border-radius: 0.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-bottom: 1rem;
            padding: 0.5rem;
        }

        .vote-buttons {
            display: flex;
            justify-content: end;
            gap: 1rem;
            align-items: center;
        }

        .vote-btn {
            padding: 0.25rem 0.5rem;
            border: 1px solid #dee2e6;
            border-radius: 0.25rem;
            background: white;
            cursor: pointer;
            transition: all 0.2s;
        }

            .vote-btn:hover {
                background: #f8f9fa;
            }

        .private-feed {
            background: #f8f9fa;
            border-radius: 0.5rem;
            padding: 1rem;
            max-height: 90vh;
            overflow-y: auto;
        }

        .private-card {
            background: white;
            border-radius: 0.25rem;
            padding: 1.5rem;
            margin-bottom: 1rem;
            box-shadow: 0 1px 2px rgba(0,0,0,0.05);
        }
    </style>

    <div class="container py-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="logo">📚 BookShare</div>
            </div>

            <div class="col-md-8">
                <div class="search-box">
                    <div class="d-flex gap-2">
                        <asp:TextBox ID="TextSearch" runat="server"
                            CssClass="form-control"
                            placeholder="Search books..."></asp:TextBox>
                        <asp:Button ID="btnSearch" runat="server"
                            Text="Search"
                            CssClass="btn btn-primary"
                            OnClick="btnSearch_Click1" />
                    </div>
                </div>

                <asp:Label ID="lblNoResults" runat="server"
                    CssClass="alert alert-warning mt-3"
                    Visible="false"
                    Text="No results found"></asp:Label>

                <asp:Repeater ID="rptNotices" runat="server" OnItemDataBound="rptNotices_ItemDataBound">
                    <ItemTemplate>
                        <div class="note-card">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <h5 class="fw-bold mb-0"><%# Eval("title") %></h5>
                                <div class="d-flex gap-2">
                                    <asp:HyperLink ID="HyperLink1" runat="server"
                                        CssClass="btn btn-sm btn-outline-primary"
                                        Target="_blank"
                                        NavigateUrl='<%# Eval("filepath") %>'
                                        Text="View" />

                                    <asp:HyperLink ID="lnkExistingFile" runat="server"
                                        CssClass="btn btn-sm btn-outline-success"
                                        Target="_blank"
                                        NavigateUrl='<%# Eval("filepath") %>'
                                        Text="Download" />
                                </div>
                            </div>

                            <p class="text-muted small mb-3">By: <%# Eval("fullname") %></p>

                            <div class="vote-buttons">
                                <asp:Button ID="btnLike" runat="server"
                                    Text="Like"
                                    CssClass="vote-btn"
                                    CommandArgument='<%# Eval("fileid") %>'
                                    OnClick="btnLike_Click" />

                                <asp:Button ID="btnDislike" runat="server"
                                    Text="Dislike"
                                    CssClass="vote-btn"
                                    CommandArgument='<%# Eval("fileid") %>'
                                    OnClick="btnDislike_Click" />

                                <asp:Label ID="lblLikeCount" runat="server"
                                    CssClass="text-muted small">
                         </asp:Label>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <nav aria-label="Page navigation" class="mt-4">
                    <ul class="pagination justify-content-center">
                        <li class="page-item">
                            <asp:LinkButton runat="server" ID="lnkPrevious"
                                CssClass="page-link"
                                CommandName="Page" CommandArgument="Prev"
                                OnCommand="Pagination_Command" Text="« Previous" />
                        </li>

                        <asp:Repeater ID="PaginationRepeater" runat="server">
                            <ItemTemplate>
                                <li class='page-item <%# Convert.ToBoolean(Eval("IsCurrentPage")) ? "active" : "" %>'>
                                    <asp:LinkButton runat="server" CssClass="page-link"
                                        Text='<%# Eval("PageIndex") %>'
                                        CommandArgument='<%# Eval("PageIndex") %>'
                                        OnCommand="Pagination_Command" />
                                </li>
                            </ItemTemplate>
                        </asp:Repeater>

                        <li class="page-item">
                            <asp:LinkButton runat="server" ID="lnkNext"
                                CssClass="page-link"
                                CommandName="Page" CommandArgument="Next"
                                OnCommand="Pagination_Command" Text="Next »" />
                        </li>
                    </ul>
                </nav>
            </div>

            <div class="col-md-4">
                <div class="private-feed">
                    <h5 class="mb-3">Private Notes</h5>

                    <asp:Repeater ID="privatenote" runat="server">
                        <ItemTemplate>
                            <div class="private-card">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1"><%# Eval("title") %></h6>
                                        <p class="text-muted small mb-0">By: <%# Eval("fullname") %></p>
                                    </div>
                                    <a href="request_file.aspx" class="btn btn-sm btn-primary">Request</a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
