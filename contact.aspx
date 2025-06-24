<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="BNES.contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container" style="padding: 5vh 0;">
        <div class="row">
            <div class="col-md-6">
                <div class="contact-info" style="background-color: aliceblue; color: #1a3c5e; padding: 40px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);">
                    <h3 style="font-size: 1.8rem; color: #1a3c5e;">Contact Information</h3>
                    <p style="font-size: 1.1rem; margin-bottom: 20px;"><i class="bi bi-envelope" style="color: #00aaff; margin-right: 10px;"></i>Email: support@bookshare.com</p>
                    <p style="font-size: 1.1rem; margin-bottom: 20px;"><i class="bi bi-telephone" style="color: #00aaff; margin-right: 10px;"></i>Phone: +977-9812660909</p>
                    <p style="font-size: 1.1rem; margin-bottom: 20px;"><i class="bi bi-geo-alt" style="color: #00aaff; margin-right: 10px;"></i>Address: Kathmandu, Nepal</p>
                    <p style="font-size: 1.1rem;">We're here to help you connect, share, and grow. Reach out anytime!</p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="contact-section" style="background-color: #1a3c5e; color: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);">
                    <h2 style="font-size: 2.5rem; background: linear-gradient(90deg, #00aaff, #ff6f61); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Get in Touch</h2>
                    <p style="font-size: 1.1rem; opacity: 0.9;">Have questions or want to collaborate? Drop us a message!</p>
                    <div>
                        <div class="mb-3">
                            <input type="text" class="form-control" placeholder="Your Name" style="border-radius: 10px; border: 1px solid #ced4da; padding: 10px;" required>
                        </div>
                        <div class="mb-3">
                            <input type="email" class="form-control" placeholder="Your Email" style="border-radius: 10px; border: 1px solid #ced4da; padding: 10px;" required>
                        </div>
                        <div class="mb-3">
                            <textarea class="form-control" rows="5" placeholder="Your Message" style="border-radius: 10px; border: 1px solid #ced4da; padding: 10px;" required></textarea>
                        </div>
                        <button class="btn btn-primary" style="background-color: #00aaff; border: none; border-radius: 10px; padding: 10px 20px; font-weight: bold;">Send Message</button>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
