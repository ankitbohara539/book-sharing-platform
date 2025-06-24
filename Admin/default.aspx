<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BNES.Admin._default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.3.0/dist/chart.umd.min.js"></script>
    <style>
        .card {
            border-radius: 12px;
            background: #ffffff;
        }

        canvas {
            max-height: 240px;
        }
    </style>
    <div class="container py-5">
        <!-- Error Message Display -->
        <asp:Label ID="ErrorMessageLabel" runat="server" CssClass="alert alert-danger d-none" Text="" />

        <!-- Hidden Fields -->
        <asp:HiddenField ID="hfUsersByStatus" runat="server" />
        <asp:HiddenField ID="hfFilesByCategory" runat="server" />

        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-6 mb-3">
                <div class="card shadow-sm border-0 text-center py-4">
                    <h6 class="text-muted">Registered Users</h6>
                    <h2 class="fw-bold text-primary">
                        <asp:Literal ID="litUserCount" runat="server" Text="0" />
                    </h2>
                </div>
            </div>
            <div class="col-md-6 mb-3">
                <div class="card shadow-sm border-0 text-center py-4">
                    <h6 class="text-muted">Files Uploaded</h6>
                    <h2 class="fw-bold text-success">
                        <asp:Literal ID="litFileCount" runat="server" Text="0" />
                    </h2>
                </div>
            </div>
        </div>

        <!-- Chart Section -->
        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="card p-3 shadow-sm border-0">
                    <h6 class="mb-3 text-primary">User Status Overview</h6>
                    <canvas id="chartUsersByStatus" height="260"></canvas>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="card p-3 shadow-sm border-0">
                    <h6 class="mb-3 text-success">File Categories</h6>
                    <canvas id="chartFilesByCategory" height="260"></canvas>
                </div>
            </div>
        </div>
    </div>
    <script>
        (function initCharts() {
            const parseChartData = id => {
                const el = document.getElementById(id);
                try {
                    return el?.value ? JSON.parse(el.value) : {};
                } catch (e) {
                    console.error('Error parsing chart data:', e);
                    return {};
                }
            };

            const usersData = parseChartData('<%= hfUsersByStatus.ClientID %>');
            const filesData = parseChartData('<%= hfFilesByCategory.ClientID %>');

            const generateColors = (count) => {
                return [
                    '#007bff', '#28a745', '#ffc107', '#dc3545', '#6f42c1', '#17a2b8'
                ].slice(0, count);
            };

            // Donut Chart for Users
            if (Object.keys(usersData).length) {
                new Chart(document.getElementById('chartUsersByStatus'), {
                    type: 'doughnut',
                    data: {
                        labels: Object.keys(usersData),
                        datasets: [{
                            data: Object.values(usersData),
                            backgroundColor: generateColors(Object.keys(usersData).length),
                            borderWidth: 1
                        }]
                    },
                    options: {
                        plugins: {
                            legend: {
                                position: 'bottom',
                                labels: { color: '#555' }
                            },
                            tooltip: {
                                backgroundColor: "#fff",
                                titleColor: "#000",
                                bodyColor: "#333",
                                borderColor: '#ccc',
                                borderWidth: 1
                            }
                        },
                        cutout: '60%',
                        maintainAspectRatio: false
                    }
                });
            }

            // Horizontal Bar Chart for Files
            if (Object.keys(filesData).length) {
                new Chart(document.getElementById('chartFilesByCategory'), {
                    type: 'bar',
                    data: {
                        labels: Object.keys(filesData),
                        datasets: [{
                            label: 'Files',
                            data: Object.values(filesData),
                            backgroundColor: generateColors(Object.keys(filesData).length)
                        }]
                    },
                    options: {
                        indexAxis: 'y',
                        responsive: true,
                        plugins: {
                            legend: { display: false },
                            tooltip: {
                                backgroundColor: "#fff",
                                titleColor: "#000",
                                bodyColor: "#333",
                                borderColor: '#ccc',
                                borderWidth: 1
                            }
                        },
                        scales: {
                            x: {
                                beginAtZero: true,
                                ticks: { color: '#444' },
                                grid: { display: false }
                            },
                            y: {
                                ticks: { color: '#444' },
                                grid: { display: false }
                            }
                        },
                        maintainAspectRatio: false
                    }
                });
            }
        })();
</script>
</asp:Content>
