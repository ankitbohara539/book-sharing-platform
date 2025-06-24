<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.Master" AutoEventWireup="true" CodeBehind="verify_public_file.aspx.cs" Inherits="BNES.Admin.verify_public_file" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .container-fluid {
            min-height: 100vh;
            padding-top: 110px;
            padding-bottom: 30px;
            background-color: #f5f7fa;
        }


        .tasks-container {
            background-color: #ffffff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

            .tasks-container:hover {
                transform: translateY(-5px);
            }


        .header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .home-link {
            font-size: 1.25rem;
            font-weight: 600;
            color: #1e2754;
            text-decoration: none;
            transition: color 0.3s ease;
        }

            .home-link:hover {
                color: #007bff;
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

            .form-group select {
                width: 100%;
                padding: 12px 15px;
                border-radius: 8px;
                border: none;
                font-size: 1rem;
                background-color: #f8f9fa;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
                transition: all 0.3s ease;
            }

                .form-group select:focus {
                    outline: none;
                    box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
                    background-color: #fff;
                }


        .table-wrapper {
            overflow-x: auto;
        }

        .table {
            background-color: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 0;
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

        .btn-success, .btn-info, .btn-danger {
            padding: 8px 20px;
            font-size: 0.9rem;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

            .btn-success:hover {
                transform: scale(1.05);
                background-color: #218838;
            }

            .btn-info:hover {
                transform: scale(1.05);
                background-color: #007bff;
            }

            .btn-danger:hover {
                transform: scale(1.05);
            }


        @media (max-width: 767.98px) {
            .tasks-container {
                padding: 20px;
            }

            .header-row {
                flex-direction: column;
                align-items: flex-start;
            }

            .home-link {
                font-size: 1.1rem;
                margin-bottom: 15px;
            }

            .form-group label {
                font-size: 1rem;
            }

            .form-group select {
                font-size: 0.9rem;
                padding: 10px 12px;
            }

            .table th, .table td {
                font-size: 0.85rem;
                padding: 10px;
            }

            .btn-success, .btn-info, .btn-danger {
                padding: 6px 15px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 576px) {
            .table th, .table td {
                font-size: 0.75rem;
                padding: 8px;
            }

            .btn-success, .btn-info, .btn-danger {
                padding: 5px 10px;
                font-size: 0.75rem;
            }
        }
    </style>

    <div class="container-fluid">
        <div class="container">
            <div class="tasks-container">
                <div class="row">
                    <div class="col-md-12">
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
                                    <asp:BoundField DataField="fullname" HeaderText="Full name" SortExpression="fullname" />
                                    <asp:BoundField DataField="title" HeaderText="Title" />
                                    <asp:BoundField DataField="status" HeaderText="status" />
                                    <asp:TemplateField HeaderText="View">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnView" runat="server"
                                                CommandName="View"
                                                CommandArgument='<%# Eval("fileid") %>'
                                                CssClass="btn btn-info">
                                             View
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
    </div>

</asp:Content>
