<%@ Page Async="true" Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="ipfs_file.aspx.cs" Inherits="BNES.ipfs_file" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid py-4" style="height:60vh;">
        <div class="row g-4">
            <div class="col-lg-4">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h2 class="card-title h4 mb-4">Upload to IPFS</h2>

                        <div class="mb-3">
                            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger small" />
                        </div>

                        <div class="mb-3">
                            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnUpload" runat="server" Text="Upload" OnClick="btnUpload_Click1"
                                CssClass="btn btn-primary btn-lg" />
                        </div>

                        <div class="mt-3">
                            <asp:Label ID="lblCount" runat="server" CssClass="text-muted small" />
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h2 class="card-title h4 mb-4">Download Files (via IPFS)</h2>

                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>File</th>
                                        <th width="120px">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptCIDs" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td class="align-middle">
                                                    <span class="me-2">📄</span>
                                                    <span><%# Eval("Value") %></span>
                                                </td>
                                                <td>
                                                    <button type="button"
                                                        class="btn btn-sm btn-outline-primary"
                                                        onclick='confirmDownload("<%# Eval("Key") %>")'>
                                                        Download
                                                    </button>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>

                        <div id="noFiles" runat="server" class="text-center py-4 text-muted" visible="false">
                            No files available for download
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Custom Script to Handle File Download Confirmation -->
    <script type="text/javascript">
        function confirmDownload(cid) {
            Swal.fire({
                title: 'Security Warning',
                html: 'This file was uploaded anonymously and may contain viruses.<br><strong>Proceed with caution.</strong>',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Download',
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                reverseButtons: true
            }).then((result) => {
                if (result.isConfirmed) {
                    window.open("https://ipfs.io/ipfs/" + cid, "_blank");
                }
            });
        }
    </script>
</asp:Content>
