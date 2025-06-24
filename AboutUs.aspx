<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="BNES.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        :root {
            --primary: #1d4ed8;
            --secondary: #1e40af;
            --text-dark: #111827;
            --text-muted: #6b7280;
            --card-bg: #374151;
            --card-border: #374151;
            --section-bg: #f8fafc;
        }


        .section-container {
            background: var(--section-bg);
            border-radius: 12px;
            padding: 3rem;
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 2.55rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 1rem;
        }

        .section-subtitle {
            font-size: 1.125rem;
            font-weight: 550;
            margin: 0 auto;
        }



        .feature-card {
            background: linear-gradient(135deg, #2A4D6E 0%, #3A6D8C 100%);
            border: 1px solid var(--card-border);
            border-radius: 12px;
            transition: all 0.3s ease;
            height: 100%;
        }

            .feature-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
                border-color: var(--primary);
            }

            .feature-card .card-body {
                padding: 1.5rem;
                color: white;
            }

        .step-card {
            background: linear-gradient(135deg, #2A4D6E 0%, #3A6D8C 100%);
            border: 1px solid var(--card-border);
            border-radius: 12px;
            transition: all 0.3s ease;
        }

            .step-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
                border-color: var(--primary);
            }

        .step-number {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 1.25rem;
            color: white;
            margin: 0 auto 1rem;
        }

        .about-img {
            border-radius: 12px;
            object-fit: cover;
            width: 100%;
            height: 250px;
        }

        @media (max-width: 768px) {
            .section-title {
                font-size: 1.75rem;
            }

            .section-container {
                padding: 2rem 1.5rem;
            }

            .about-img {
                height: 200px;
            }
        }
    </style>

    <!-- Hero Section -->
    <div class="container my-3">
        <div class="section-container text-center">
            <h1 class="section-title" style="background: linear-gradient(to right, blue, green); -webkit-background-clip: text; background-clip: text; color: transparent;">Open Book & P2P File Sharing</h1>
            <p class="section-subtitle">We're here to help you learn and explore</p>
            <p class="section-subtitle mt-2">If you're a learner passionate about exploring and sharing documents, you're in the right place! Welcome to BNES!</p>
            <div class="mt-4">
                <a href="login.aspx" class="btn btn-outline-primary">Get Started</a>
            </div>

            <!-- Features -->
            <div class="row g-4 mt-5">
                <div class="col-md-4">
                    <div class="card feature-card shadow-sm">
                        <div class="card-body">
                            <h3 class="card-title fs-5 fw-bold mb-3">1. Study Guides</h3>
                            <p class="card-text opacity-75">Access comprehensive study materials and guides to enhance your learning experience.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card shadow-sm">
                        <div class="card-body">
                            <h3 class="card-title fs-5 fw-bold mb-3">2. Open Books</h3>
                            <p class="card-text opacity-75">Explore a vast collection of open-access books available for free.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card shadow-sm">
                        <div class="card-body">
                            <h3 class="card-title fs-5 fw-bold mb-3">3. Become a Notetaker</h3>
                            <p class="card-text opacity-75">Contribute notes and earn rewards to boost your ranking on the platform.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- About Section -->
    <div class="container my-5">
        <div class="section-container">
            <div class="row align-items-center">
                <div class="col-lg-7 mb-4 mb-lg-0">
                    <h2 class="section-title">About Our Project</h2>
                    <p class="section-subtitle" style="line-height: 1.7;">
                        We are a dedicated team of educators and technologists committed to empowering students to achieve academic excellence. Our platform connects learners with essential resources like study guides, textbooks, and open books. Founded in 2025, we're continuously improving to serve you better.
             
                
                    </p>
                </div>
                <div class="col-lg-5">
                    <img src="images/aboutimg.jpg" alt="Company Image" class="about-img">
                </div>
            </div>
        </div>
    </div>

    <!-- How It Works Section -->
    <div class="container my-5">
        <div class="section-container">
            <div class="text-center mb-5">
                <h2 class="section-title">How It Works</h2>
                <p class="section-subtitle">Getting started with BNES is simple and straightforward. Boost your learning in just a few steps.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card step-card shadow-sm">
                        <div class="card-body text-center">
                            <div class="step-number" style="background-color: #3b82f6;">1</div>
                            <h3 class="card-title fs-5 fw-bold mb-3 text-white">Sign Up</h3>
                            <p class="card-text text-white">Create your free account in less than a minute using your email.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card step-card shadow-sm">
                        <div class="card-body text-center">
                            <div class="step-number" style="background-color: #3b82f6;">2</div>
                            <h3 class="card-title fs-5 fw-bold mb-3 text-white">Share Files</h3>
                            <p class="card-text text-white">Access free open books and share files securely using P2P technology.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card step-card shadow-sm">
                        <div class="card-body text-center">
                            <div class="step-number" style="background-color: #3b82f6;">3</div>
                            <h3 class="card-title fs-5 fw-bold mb-3 text-white">Start Exploring</h3>
                            <p class="card-text text-white">Upload books publicly or privately and discover more features.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
