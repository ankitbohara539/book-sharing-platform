<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="fileupload.aspx.cs" Inherits="BNES.Users.fileupload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        /* General Styles */
        .container-fluid {
            padding-top: 30px;
            min-height: 100vh;
            background-color: #f5f7fa;
        }

        /* Form Card */
        .form-card {
            background-color: #ffffff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(0, 0, 0, 0.1);
        }

            .form-card h2 {
                text-align: center;
                font-size: 1.5rem;
                color: #1e2754;
                font-weight: 600;
                margin-bottom: 20px;
            }

        .form-group {
            margin-bottom: 20px;
        }

            .form-group label {
                font-size: 1.1rem;
                font-weight: 500;
                color: #333;
                margin-bottom: 8px;
                display: block;
            }

            .form-group input,
            .form-group textarea {
                width: 100%;
                padding: 12px 15px;
                border-radius: 8px;
                border: none;
                font-size: 1rem;
                background-color: #f8f9fa;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
                transition: all 0.3s ease;
            }

            .form-group textarea {
                height: 100px;
                resize: vertical;
            }

            .form-group input[type="file"] {
                padding: 8px 15px;
            }

            .form-group input:focus,
            .form-group textarea:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
                background-color: #fff;
            }

            .form-group input::placeholder,
            .form-group textarea::placeholder {
                color: #aaa;
            }

        .btn-submit {
            width: 100%;
            padding: 12px;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            background-color: #28a745;
            border: none;
            transition: all 0.3s ease;
        }

            .btn-submit:hover {
                background-color: #218838;
            }

        /* Documents List */
        .documents-list h2 {
            text-align: center;
            font-size: 1.75rem;
            color: #1e2754;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .table-wrapper {
            max-height: 80vh;
            overflow-x: auto;
            overflow-y: auto;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .table {
            margin-bottom: 0;
            border-radius: 10px;
            overflow: hidden;
        }

            .table th {
                background-color: #1e2754;
                color: white;
                font-weight: 600;
                padding: 15px;
                text-align: center;
            }

            .table td {
                vertical-align: middle;
                padding: 12px;
                text-align: center;
            }

        .btn-info, .btn-danger {
            padding: 8px 20px;
            font-size: 0.9rem;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

            .btn-info:hover {
                background-color: #007bff;
            }

            .btn-danger:hover {
                background-color: #c82333;
            }

        /* Responsive Design */
        @media (max-width: 767.98px) {
            .form-card {
                padding: 20px;
                margin-bottom: 20px;
            }

                .form-card h2 {
                    font-size: 1.25rem;
                }

            .form-group label {
                font-size: 1rem;
            }

            .form-group input,
            .form-group textarea {
                font-size: 0.9rem;
                padding: 10px 12px;
            }

            .form-group textarea {
                height: 80px;
            }

            .btn-submit {
                font-size: 1rem;
                padding: 10px;
            }

            .documents-list h2 {
                font-size: 1.5rem;
            }

            .table th, .table td {
                font-size: 0.85rem;
                padding: 10px;
            }

            .btn-info, .btn-danger {
                padding: 6px 15px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 576px) {
            .table th, .table td {
                font-size: 0.75rem;
                padding: 8px;
            }

            .btn-info, .btn-danger {
                padding: 5px 10px;
                font-size: 0.75rem;
            }
        }
    </style>

    <div class="container-fluid">
        <div class="container">
            <div class="row">
                <!-- Upload Document Form -->
                <div class="col-md-4">
                    <div class="form-card">
                        <h2>Upload Document</h2>
                        <div class="form-group">
                            <label>Title</label>
                            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Enter Title"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter Description"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="image">Cover image</label>
                            <asp:FileUpload ID="image" runat="server" CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>File (pdf, zip, doc, txt, etc.)</label>
                            <asp:FileUpload ID="fileSampleFile" runat="server" CssClass="form-control" />
                        </div>
                        <div style="display: flex;">
                            <div style="width:45%">
                                <label style="margin: 10px 0px;"><b>Category</b></label><br />
                                <asp:DropDownList ID="Category" runat="server" CssClass="form-control" Style="width: 100%; border-radius: 5px; padding: 5px 10px; margin: 10px 0px; outline: none; border: none; font-size: 18px; box-shadow: 0 0 3px rgba(0,0,0,0.2);">
                                    <asp:ListItem Text="Select..." Value="" />
                                    <asp:ListItem Text="Books" Value="Books" />
                                    <asp:ListItem Text="Notes" Value="Notes" />
                                </asp:DropDownList>
                            </div>
                            <div style="padding-left: 20px; width:50%">
                                <label style="margin: 10px 0px;"><b>File Type</b></label><br />
                                <asp:DropDownList ID="Filetype" runat="server" CssClass="form-control" Style="width: 100%; border-radius: 5px; padding: 5px 10px; margin: 10px 0px; outline: none; border: none; font-size: 18px; box-shadow: 0 0 3px rgba(0,0,0,0.2);">
                                    <asp:ListItem Text="Select..." Value="" />
                                    <asp:ListItem Text="Public" Value="Public" />
                                    <asp:ListItem Text="Private" Value="Private" />
                                </asp:DropDownList>
                            </div>
                           
                        </div>
                        <div>
                            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-submit text-white" Text="Submit" OnClick="btnSubmit_Click" />
                        </div>
                    </div>
                </div>

                <!-- Documents List -->
                <div class="col-md-8 documents-list">
                    <h2>All Documents</h2>
                    <div class="table-wrapper">
                        <asp:GridView ID="GridView1" runat="server"
                            DataKeyNames="fileid"
                            OnRowCommand="GridView1_RowCommand"
                            CssClass="table table-striped"
                            AutoGenerateColumns="False">
                            <Columns>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <img src='<%# ResolveUrl(Eval("coverimg").ToString()) %>' alt="Image" style="width: 50px; height: 50px; object-fit: cover;" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="title" HeaderText="Title" />
                                <asp:BoundField DataField="category" HeaderText="category" />
                                <asp:BoundField DataField="filetype" HeaderText="filetype" />
                                <asp:BoundField DataField="status" HeaderText="status" />
                                <asp:TemplateField HeaderText="View">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnView" runat="server"
                                            CommandName="View"
                                            CommandArgument='<%# Eval("fileid") %>'
                                            CssClass="btn btn-info">
                                            View & Update
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
