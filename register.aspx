<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="BNES.register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .form-control:focus {
            box-shadow: 0 0 0 0.15rem rgba(13, 110, 253, 0.25);
        }

        .toggle-password {
            cursor: pointer;
        }

        .form-group i {
            pointer-events: auto;
        }

        .text-custom-primary {
            color: #3A6D8C !important;
        }

        .btn-custom-primary {
            background-color: #3A6D8C;
            color: white;
        }

            .btn-custom-primary:hover {
                background-color: #315c74;
            }
    </style>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-5 col-lg-4">
                <div class="card shadow-lg border-0 rounded-4" style="background: aliceblue;">
                    <div class="card-body p-4">
                        <h2 class="text-center mb-4 fw-bold text-custom-primary">Register</h2>

                        <!-- Full Name -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Fname" runat="server" CssClass="form-control  ps-5" placeholder="Full Name" required="true" />
                        </div>

                        <!-- Contact Number -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Contact" runat="server" TextMode="Number" CssClass="form-control  ps-5" placeholder="Contact Number" required="true" />
                        </div>

                        <!-- Email -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Email" runat="server" TextMode="Email" CssClass="form-control  ps-5" placeholder="Email" required="true" />
                        </div>

                        <!-- Password -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Password" runat="server" TextMode="Password" CssClass="form-control  ps-5 pe-5" placeholder="Password" required="true" />
                        </div>

                        <!-- Register Button -->
                        <div class="d-grid mb-3">
                            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Register" CssClass="btn btn-custom-primary fw-semibold" />
                        </div>

                        <!-- Already Registered -->
                        <div class="text-center">
                            <p class="text-muted small mb-0">
                                Already have an account? 
                               
                                <a href="login.aspx" class="text-custom-primary fw-semibold text-decoration-none">Login</a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
