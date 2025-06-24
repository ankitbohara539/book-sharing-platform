<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="request_file.aspx.cs" Inherits="BNES.Users.request_file" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        /* General Styles */
        .container-fluid {
            min-height: 100vh;
            padding-top: 80px;
            padding-bottom: 100px;
            background-color: #f5f7fa;
            display: flex;
            align-items: center;
        }

        /* Card Styles */
        .task-card, .tasks-list-card {
            background-color: #ffffff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

            .task-card:hover, .tasks-list-card:hover {
                transform: translateY(-5px);
            }

            .task-card h4, .tasks-list-card h4 {
                text-align: center;
                font-size: 1.5rem;
                color: #1e2754;
                font-weight: 600;
                margin-bottom: 25px;
            }

        /* Form Styles */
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

            .form-group select,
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

            .form-group select:focus,
            .form-group input:focus,
            .form-group textarea:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
                background-color: #fff;
            }

            .form-group select::placeholder,
            .form-group input::placeholder,
            .form-group textarea::placeholder {
                color: #aaa;
            }

        .btn-assign {
            width: 100%;
            padding: 12px;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            background-color: #28a745;
            border: none;
            transition: all 0.3s ease;
        }

            .btn-assign:hover {
                transform: scale(1.05);
                background-color: #218838;
            }

        /* Table Styles */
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

        .btn-success, .btn-danger {
            padding: 8px 20px;
            font-size: 0.9rem;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

            .btn-success:hover {
                transform: scale(1.05);
                background-color: #218838;
            }

            .btn-danger:hover {
                transform: scale(1.05);
            }

        /* Responsive Design */
        @media (max-width: 767.98px) {
            .task-card, .tasks-list-card {
                padding: 20px;
                margin-bottom: 20px;
            }

                .task-card h4, .tasks-list-card h4 {
                    font-size: 1.25rem;
                }

            .form-group label {
                font-size: 1rem;
            }

            .form-group select,
            .form-group input,
            .form-group textarea {
                font-size: 0.9rem;
                padding: 10px 12px;
            }

            .form-group textarea {
                height: 80px;
            }

            .btn-assign {
                font-size: 1rem;
                padding: 10px;
            }

            .table th, .table td {
                font-size: 0.85rem;
                padding: 10px;
            }

            .btn-success, .btn-danger {
                padding: 6px 15px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 576px) {
            .table th, .table td {
                font-size: 0.75rem;
                padding: 8px;
            }

            .btn-success, .btn-danger {
                padding: 5px 10px;
                font-size: 0.75rem;
            }
        }
    </style>

    <div class="container-fluid">
        <div class="container">
            <div class="row">
                <!-- Assign Task Form -->
                <div class="col-md-4">
                    <div class="task-card">
                        <h4>Request for Files</h4>
                        <div class="form-group">
                            <asp:DropDownList ID="assigntoo" runat="server" required="true" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label for="title">Title</label>
                            <asp:TextBox ID="titles" runat="server" required="true" CssClass="form-control" placeholder="Enter title"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="description">Description</label>
                            <asp:TextBox ID="descriptions" TextMode="MultiLine" runat="server" required="true" CssClass="form-control" placeholder="Enter description"></asp:TextBox>
                        </div>
                        <div>
                            <asp:Button ID="AssignButton" runat="server" CssClass="btn btn-assign text-white" Text="Request" OnClick="AssignTask" />
                        </div>
                    </div>
                </div>

                <!-- Assigned Tasks Table -->
                <div class="col-md-8">
                    <div class="tasks-list-card">
                        <h4>Requested Files</h4>
                        <div class="table-wrapper">
                            <asp:GridView ID="GridView1" runat="server"
                                DataKeyNames="frid"
                                OnRowCommand="GridView1_RowCommand"
                                CssClass="table table-striped"
                                AutoGenerateColumns="False">
                                <Columns>
                                    <asp:BoundField DataField="fullname" HeaderText="Full Name" />
                                    <asp:BoundField DataField="titles" HeaderText="Title" />
                                    <asp:BoundField DataField="status" HeaderText="Status" />
                                    <asp:TemplateField HeaderText="View">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnView" runat="server"
                                                CommandName="View"
                                                CommandArgument='<%# Eval("frid") %>'
                                                CssClass="btn btn-info">
                                                Update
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
