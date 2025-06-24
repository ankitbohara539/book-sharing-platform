<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.Master" AutoEventWireup="true" CodeBehind="file_details.aspx.cs" Inherits="BNES.Admin.file_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        /* General Styles */
        .container-fluid {
            min-height: 100vh;
            padding-top: 80px;
            padding-bottom: 30px;
            background-color: #f5f7fa;
        }

        /* Back Link */
        .back-link {
            display: flex;
            justify-content: flex-end;
            padding: 20px 0;
        }

            .back-link a {
                font-size: 1.25rem;
                font-weight: 600;
                color: #1e2754;
                text-decoration: none;
                transition: color 0.3s ease;
            }

                .back-link a:hover {
                    color: #007bff;
                }

        /* Document Card */
        .document-card {
            background-color: #ffffff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            transition: transform 0.3s ease;
        }

            .document-card:hover {
                transform: translateY(-5px);
            }

        /* Header Section */
        .document-header {
            text-align: center;
            margin-bottom: 20px;
        }

            .document-header label {
                font-size: 1.1rem;
                color: #555;
            }

                .document-header label strong {
                    color: #1e2754;
                    font-weight: 600;
                }

            .document-header h2 {
                font-size: 1.75rem;
                color: #1e2754;
                font-weight: 600;
                margin: 10px 0 0;
            }

        /* Document Details */
        .document-details label {
            font-size: 1rem;
            color: #555;
            margin-bottom: 5px;
            display: block;
        }

            .document-details label strong {
                color: #1e2754;
                font-weight: 600;
            }

        .document-details a {
            color: #007bff;
            text-decoration: none;
            transition: color 0.3s ease;
        }

            .document-details a:hover {
                color: #0056b3;
                text-decoration: underline;
            }

        .document-details hr {
            border: none;
            border-top: 1px solid #e9ecef;
            margin: 20px 0;
        }

        .document-details img {
            width: 100%;
            height: auto;
            border-radius: 15px;
            object-fit: cover;
            border: 2px solid #e9ecef;
        }

        /* Responsive Design */
        @media (max-width: 767.98px) {
            .document-card {
                padding: 20px;
            }

            .document-header h2 {
                font-size: 1.5rem;
            }

            .document-header label {
                font-size: 1rem;
            }

            .document-details label {
                font-size: 0.9rem;
            }
        }

        @media (max-width: 576px) {
            .document-header h2 {
                font-size: 1.25rem;
            }

            .document-header label {
                font-size: 0.9rem;
            }

            .document-details label {
                font-size: 0.85rem;
            }
        }
    </style>

    <div class="container-fluid">
        <div class="container">
            <div class="row">
                <!-- Back Link -->
                <div class="back-link">
                    <a href="verify_public_file.aspx">Back</a>
                </div>
                <!-- Document Details -->
                <asp:DataList ID="DataList1" runat="server">
                    <ItemTemplate>
                        <div class="document-card">
                            <div class="document-header">
                                <label><strong>File By:</strong></label>
                                <h2><%# Eval("fullname") %></h2>
                            </div>
                            <hr />
                            <div class="document-details">
                                <div class="row">
                                    <div class="col-md-4">
                                        <label><strong>Title:</strong></label>
                                        <label><%# Eval("title") %></label>
                                    </div>
                                    <div class="col-md-4">
                                        <label><strong>Description:</strong></label>
                                        <label><%# Eval("description") %></label>
                                    </div>
                                    <div class="col-md-4">
                                        <label><strong>Status :</strong></label>
                                        <label><%# Eval("status") %></label>
                                    </div>
                                </div>
                                <hr />
                                <div class="row">
                                    <div class="col-md-6">
                                        <label><strong>File:</strong></label>
                                        <asp:HyperLink ID="hlSampleFile" runat="server"
                                            Target="_blank"
                                            NavigateUrl='<%# ResolveUrl(Eval("files").ToString()) %>'
                                            Text="View File">
                                 </asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </div>
        </div>
        <div class="container" style="box-shadow: 0 1px 5px rgba(0,0,0,0.1); padding-top: 20px; padding-bottom: 20px; margin-top: 20px;">
            <div class="row">
                <div class="col-md-3">
                    <label style="margin: 10px 0px;"><b>Status</b></label><br />
                    <asp:DropDownList ID="status" runat="server" CssClass="form-control" Style="width: 100%; border-radius: 5px; padding: 5px 10px; margin: 10px 0px; outline: none; border: none; font-size: 18px; box-shadow: 0 0 3px rgba(0,0,0,0.2);">
                        <asp:ListItem Text="Pending" Value="Pending" />
                        <asp:ListItem Text="Active" Value="Active" />
                        <asp:ListItem Text="Block" Value="Block" />
                    </asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <div style="display: flex; justify-content: center; padding-top: 20px;">
                        <asp:Button ID="Updatestatus" runat="server" CssClass="btn btn-success"
                            Style="width: 80%; font-size: 20px; border-radius: 25px;"
                            Text="update Status" OnClick="Updatestatus_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
