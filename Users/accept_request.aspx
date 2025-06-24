<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="accept_request.aspx.cs" Inherits="BNES.Users.accept_request" %>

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

        .btn-info, .btn-danger, .btn-success {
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

            .btn-info, .btn-danger, .btn-success {
                padding: 6px 15px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 576px) {
            .table th, .table td {
                font-size: 0.75rem;
                padding: 8px;
            }

            .btn-info, .btn-danger, .btn-success {
                padding: 5px 10px;
                font-size: 0.75rem;
            }
        }
    </style>

    <div class="container-fluid">
        <div class="container">
            <div style="display: flex; justify-content: space-around;">
                <a href="accept_request.aspx" class="btn  btn-primary btn-sm">Accept Request</a>
                <a href="request_data.aspx" class="btn btn-sm btn-outline-primary">Request</a>
                <a href="friends.aspx" class="btn btn-sm btn-outline-primary">Friends</a>
            </div>
            <br />
            <br />
            <div class="row">
                <!-- Documents List -->
                <div class="col-md-6 documents-list">
                    <div class="table-wrapper">
                        <asp:GridView ID="GridView2" runat="server"
                            DataKeyNames="requestid"
                            CssClass="table table-striped"
                            AutoGenerateColumns="False"
                            OnRowCommand="GridView2_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="fullname" HeaderText="Full Name" />
                                <asp:BoundField DataField="status" HeaderText="Status" />
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:Button runat="server" CommandName="Accept" CommandArgument='<%# Container.DataItemIndex %>' Text="Accept" CssClass="btn btn-success btn-sm" />
                                        <asp:Button runat="server" CommandName="Decline" CommandArgument='<%# Container.DataItemIndex %>' Text="Decline" CssClass="btn btn-danger btn-sm" />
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
