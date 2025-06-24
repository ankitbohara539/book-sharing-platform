<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BNES._default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .content {
            padding: 40px;
            color: white;
        }

            .content h3 {
                font-size: 2.8rem;
                font-weight: 700;
                line-height: 1.2;
                margin-bottom: 20px;
            }

            .content h4 {
                font-size: 1.8rem;
                font-weight: 500;
                margin-bottom: 30px;
                color: #e0e0e0;
            }

            .content ul {
                list-style: none;
                margin-bottom: 30px;
            }

                .content ul li {
                    font-size: 1.2rem;
                    margin-bottom: 15px;
                    display: flex;
                    align-items: center;
                    gap: 10px;
                }

                    .content ul li::before {
                        content: '⚪';
                        color: white;
                        font-weight: bold;
                    }



        .image-container {
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .image-wrapper {
            max-width: 100%;
            position: relative;
        }

            .image-wrapper img {
                width: 100%;
                height: auto;
                border-radius: 20px;
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
                transition: transform 0.3s ease;
            }

                .image-wrapper img:hover {
                    transform: scale(1.05);
                }


        .success {
            background: linear-gradient(90deg, #0094ff, #1e90ff);
            color: #ffffff;
            border-radius: 10px;
            padding: 0.5rem 0.9rem;
            font-weight: 500;
            font-size: 1rem;
            border: none;
            transition: background 0.3s ease;
        }

            .success:hover {
                background: linear-gradient(90deg, #808080, #1a80e6);
                color: #ffffff;
            }

        .card {
            background: aliceblue;
        }



        @media (max-width: 991px) {
            .row {
                min-height: auto;
                flex-direction: column;
                text-align: center;
            }

            .content {
                padding: 30px;
            }

                .content h3 {
                    font-size: 2.5rem;
                }

                .content h4 {
                    font-size: 1.5rem;
                }

            .image-container {
                padding: 20px;
            }
        }

        @media (max-width: 576px) {
            .content h3 {
                font-size: 2rem;
            }

            .content h4 {
                font-size: 1.3rem;
            }

            .content ul li {
                font-size: 1rem;
            }

            .btn {
                padding: 10px 25px;
                font-size: 1rem;
            }

            .container {
                border-radius: 15px;
            }
        }
    </style>
    <div class="container" style="padding-top: 3vh;">
        <section class="hero">
            <div class="hero-content" style="text-align: center;">
                <h1 style="font-weight: 700; font-size: 40px;">Swap Knowledge, Grow Together</h1>
                <p>When Knowledge is Shared Wisely, Learning Multiplies</p>
            </div>
        </section>
    </div>
    <div class="container" style="width: 99%; background: linear-gradient(135deg, #2A4D6E 0%, #3A6D8C 100%); border-radius: 10px; overflow: hidden; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3); backdrop-filter: blur(5px);">
        <div class="row">
            <div class="content col-md-7">
                <h3>Exchange <span style="background: linear-gradient(to top, #FF7F50, #d4ed91, #9acd32); -webkit-background-clip: text; background-clip: text; color: transparent;">Book</span> & <span style="background: linear-gradient(to top, #FF7F50, #d4ed91, #9acd32); -webkit-background-clip: text; background-clip: text; color: transparent;">Notes</span> </h3>
                <h4>Connect, Collaborate and Share</h4>
                <ul>
                    <li>Books and Notes with Peers</li>
                    <li>Build a Community of Knowledge Seekers</li>
                    <li>Save Money, Share Wisdom, Grow Together</li>
                </ul>
                <a href="login.aspx" class="btn success" style="margin: 50px 0 0 20px;">Start Now</a>
            </div>
            <div class="image-container col-md-5">
                <div class="image-wrapper">
                    <img src="images/mock1.jpg" alt="Books & Notes Illustration">
                </div>
            </div>
        </div>
    </div>
    <div class="container py-5">
        <section class="featured-listings text-center">
            <h2 class="mb-4">Recently Added Books</h2>
            <div class="row">
                <asp:Repeater ID="files" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4 mb-4">
                            <div class="card h-100 shadow-sm">
                                <itemtemplate>
                                    <img src='<%# ResolveUrl(Eval("coverimg").ToString()) %>' alt="Image" style="height: 200px; width: 100%; object-fit: cover;" />
                                </itemtemplate>
                                <div class="card-body">
                                    <h5 class="card-title"><%# Eval("title") %></h5>
                                    <p class="card-text"><%# Eval("description") %></p>
                                    <div class="rating mb-3">★★★★☆</div>
                                    <a href="login.aspx" class="btn btn-info">Request Exchange</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>
    </div>
</asp:Content>
