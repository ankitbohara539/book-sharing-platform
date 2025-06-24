<%@ Page Title="" Language="C#" MasterPageFile="~/Users/users.Master" AutoEventWireup="true" CodeBehind="Notice.aspx.cs" Inherits="BNES.Users.Notice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container">
        <div class="row">
            <div class="col-md-5">
                <div class="notice-container">
                    <div class="notice-card">
                        <!-- Create Notice Section -->
                        <div class="create-section">
                            <div class="section-header">
                                <svg class="header-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                                </svg>
                                <h1>Create New Notice</h1>
                            </div>
                            <p class="section-description">Share information about files you have. Others can request access to these files.</p>

                            <div class="form-group">
                                <asp:Label CssClass="form-label" runat="server" Text="Notice Title"></asp:Label>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-input" placeholder="Enter a descriptive title"></asp:TextBox>
                            </div>

                            <div class="button-container">
                                <asp:Button ID="btnCreate" runat="server" Text="Create Notice"
                                    OnClick="btnCreate_Click" CssClass="primary-button" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-7">
                <!-- My Notices Section -->
                <div class="notices-section" style="padding-top: 20px;">
                    <div class="section-header">
                        <svg class="header-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                            <polyline points="14 2 14 8 20 8"></polyline>
                            <line x1="16" y1="13" x2="8" y2="13"></line>
                            <line x1="16" y1="17" x2="8" y2="17"></line>
                            <polyline points="10 9 9 9 8 9"></polyline>
                        </svg>
                        <h2>My Notices</h2>
                    </div>



                    <div class="table-container" style="overflow: auto; height: 80vh;">
                        <asp:GridView ID="gvNotices" runat="server" AutoGenerateColumns="False"
                            DataKeyNames="noticeid" OnRowEditing="gvNotices_RowEditing"
                            OnRowUpdating="gvNotices_RowUpdating" OnRowCancelingEdit="gvNotices_RowCancelingEdit"
                            OnRowDeleting="gvNotices_RowDeleting" Width="100%" CellPadding="4"
                            GridLines="None" Style="margin-bottom: 20px;">
                            <Columns>
                                <asp:TemplateField HeaderText="S.No">
                                    <ItemTemplate>
                                        <span class="serial-number"></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="noticeid" HeaderText="ID" ReadOnly="true" Visible="false" />
                                <asp:TemplateField HeaderText="Title">
                                    <ItemTemplate>
                                        <asp:Label ID="lblTitle" runat="server" Text='<%# Eval("title") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditTitle" runat="server" Text='<%# Bind("title") %>' Width="100%"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:CommandField ShowEditButton="true" ButtonType="Button" ControlStyle-CssClass="table-button edit-button"
                                    EditText="Edit" UpdateText="Update" CancelText="Cancel" />
                                <asp:CommandField ShowDeleteButton="true" ButtonType="Button"
                                    DeleteText="Delete" ControlStyle-CssClass="table-button delete-button" />
                            </Columns>
                            <HeaderStyle BackColor="#f8f9fa" Font-Bold="true" />
                            <RowStyle BorderColor="#eee" BorderStyle="Solid" BorderWidth="1px" />
                            <AlternatingRowStyle BackColor="#f9f9f9" />
                        </asp:GridView>
                    </div>
                </div>

            </div>



        </div>
    </div>

    <style>
        .notice-container {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
        }

        .notice-card {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }

        /* Section Headers */
        .section-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

            .section-header h1, .section-header h2 {
                font-size: 28px;
                font-weight: 600;
                color: #2c3e50;
                margin: 0;
            }

            .section-header h2 {
                font-size: 24px;
            }

        .header-icon {
            width: 24px;
            height: 24px;
            margin-right: 10px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
        }

        .section-header svg:first-child {
            color: #4CAF50;
        }

        .section-header svg:last-child {
            color: #6c757d;
        }

        .section-description {
            color: #6c757d;
            margin-bottom: 25px;
            font-size: 15px;
            line-height: 1.5;
        }

        /* Form Elements */
        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            color: #495057;
            font-size: 15px;
        }

        .form-input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 15px;
            transition: border-color 0.3s;
        }

            .form-input:focus {
                border-color: #4CAF50;
                outline: none;
                box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
            }

        /* Buttons */
        .button-container {
            display: flex;
            justify-content: flex-end;
        }

        .primary-button {
            background-color: #4CAF50;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

            .primary-button:hover {
                background-color: #45a049;
                transform: translateY(-1px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            }

        /* Table Styles */
        .table-container {
            overflow-x: auto;
            margin-bottom: 20px;
        }

        .notices-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

            .notices-table th {
                background-color: #f8f9fa;
                font-weight: bold;
                color: #495057;
                height: 50px;
                text-align: left;
                padding: 0 15px;
                border-bottom: 1px solid #e9ecef;
            }

            .notices-table td {
                padding: 15px;
                border-bottom: 1px solid #e9ecef;
                vertical-align: middle;
            }

            .notices-table tr:last-child td {
                border-bottom: none;
            }

            .notices-table tr:nth-child(even) {
                background-color: #f8f9fa;
            }

            .notices-table tr:hover {
                background-color: #f1f1f1;
            }

        .notice-title {
            font-weight: 500;
            color: #2c3e50;
        }

        .edit-input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ced4da;
            border-radius: 4px;
        }

        /* Table Buttons */
        .table-button {
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            margin: 0 3px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s;
            border: 1px solid #dee2e6;
        }

        .edit-button {
            background-color: #f8f9fa;
            color: #495057;
        }

            .edit-button:hover {
                background-color: #e9ecef;
                transform: translateY(-1px);
                box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            }

        .delete-button {
            background-color: #ff6b6b;
            color: white;
            border-color: #ff5252;
        }

            .delete-button:hover {
                background-color: #e85959;
            }

        /* Notice Count */
        .notice-count {
            color: #6c757d;
            font-size: 14px;
            margin-top: 10px;
            text-align: center;
        }

        /* Edit Row Style */
        .notices-table .edit-row {
            background-color: #e9f7ef !important;
        }

        /* Section Dividers */
        .create-section {
            margin-bottom: 40px;
            padding-bottom: 25px;
            border-bottom: 1px solid #e9ecef;
        }
    </style>


    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            var gridView = document.getElementById('<%= gvNotices.ClientID %>');
        if (gridView) {
            var rows = gridView.getElementsByTagName('tr');
            for (var i = 1; i < rows.length; i++) { // Start from 1 to skip header row
                var serialNumberCell = rows[i].cells[0]; // First cell is our serial number
                if (serialNumberCell) {
                    serialNumberCell.textContent = i; // Set the serial number
                }
            }
        }
    });
</script>
</asp:Content>
