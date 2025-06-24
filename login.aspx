<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="BNES.login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .form-control:focus {
            box-shadow: 0 0 0 0.15rem rgb(0, 0, 0);
        }

        .toggle-password {
            cursor: pointer;
        }

        .form-group i {
            pointer-events: auto;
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
                <div class="card shadow-lg border-0 rounded-1" style="background: aliceblue;">
                    <div class="card-body p-4">
                        <h2 class="text-center mb-4 fw-bold" style="color: #3A6D8C;">Login</h2>

                        <!-- Email Field -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Email" runat="server" CssClass="form-control ps-5" placeholder="Email or Contact" required="true" />
                            <i class="fas fa-user position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                        </div>

                        <!-- Password Field with Lock & Eye -->
                        <div class="form-group mb-3 position-relative">
                            <asp:TextBox ID="Password" runat="server" TextMode="Password" CssClass="form-control ps-5 pe-5" placeholder="Password" required="true" />
                            <!-- Lock icon (left) -->
                            <i class="fas fa-lock position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                            <!-- Eye icon (right) -->
                            <i class="fas fa-eye toggle-password position-absolute top-50 end-0 translate-middle-y me-3 text-muted" onclick="togglePassword(this)"></i>
                        </div>

                        <!-- Forgot Password -->
                        <div class="text-end mb-3">
                            <a href="forgetpassword.aspx" class="text-decoration-none text-muted small">Forgot Password?</a>
                        </div>

                        <!-- Login Button -->
                        <div class="d-grid mb-3">
                            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Login" CssClass="btn btn-custom-primary fw-bold" />
                        </div>

                        <!-- Register Prompt -->
                        <div class="text-center">
                            <p class="text-muted small mb-0">
                                Don't have an account? 
                           
                               

                                <a href="register.aspx" class="text-primary fw-semibold text-decoration-none">Register</a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script>
        function togglePassword(icon) {
            var passwordInput = document.getElementById('<%= Password.ClientID %>');
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.classList.replace('fa-eye', 'fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                icon.classList.replace('fa-eye-slash', 'fa-eye');
            }
        }
</script>

    <!-- Font Awesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</asp:Content>
