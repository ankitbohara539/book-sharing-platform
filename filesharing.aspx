<%@ Page Title="" Language="C#" MasterPageFile="~/BNES.Master" AutoEventWireup="true" CodeBehind="filesharing.aspx.cs" Inherits="BNES.filesharing" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .container { max-width: 600px; margin: 20px auto; }
        .status { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .ready { background: #d4edda; color: #155724; }
        .connecting { background: #fff3cd; color: #856404; }
        .connected { background: #d1ecf1; color: #0c5460; }
        .error { background: #f8d7da; color: #721c24; }
    </style>


    
        <div class="container">
            <h2>P2P File Sharing</h2>
            
            <!-- Connection Status -->
            <div id="connectionStatus" class="status">Initializing...</div>
            
            <!-- Your Peer ID -->
            <div class="form-group">
                <label>Your Peer ID:</label>
                <input type="text" id="yourPeerId" class="form-control" readonly />
            </div>
            
            <!-- Connect to Peer -->
            <div class="form-group">
                <label>Connect to Peer:</label>
                <input type="text" id="remotePeerId" class="form-control" placeholder="Enter peer ID" />
                <button type="button" id="connectBtn" class="btn btn-primary mt-2">Connect</button>
            </div>
            
            <!-- File Sharing -->
            <div class="form-group">
                <label>Select File to Share:</label>
                <input type="file" id="fileInput" class="form-control" />
                <button type="button" id="sendBtn" class="btn btn-success mt-2" disabled>Send File</button>
            </div>
            
            <!-- Received Files -->
            <div id="receivedFiles" class="mt-3">
                <h4>Received Files</h4>
                <div id="fileList"></div>
            </div>
        </div>


    <!-- PeerJS Library -->
    <script src="https://unpkg.com/peerjs@1.4.7/dist/peerjs.min.js"></script>
    
    <!-- P2P Logic -->
    <script>
        // Global variables
        let peer;
        let conn;
        let currentFile = null;

        // Initialize when page loads
        document.addEventListener('DOMContentLoaded', function () {
            initializePeer();

            // Set up button event handlers
            document.getElementById('connectBtn').addEventListener('click', connectToPeer);
            document.getElementById('sendBtn').addEventListener('click', sendFile);
        });

        function initializePeer() {
            updateStatus('Initializing P2P connection...', 'connecting');

            // Create peer with random ID
            peer = new Peer({
                config: {
                    iceServers: [
                        { urls: 'stun:stun.l.google.com:19302' }
                    ]
                }
            });

            peer.on('open', function (id) {
                document.getElementById('yourPeerId').value = id;
                updateStatus('Ready to connect', 'ready');
            });

            peer.on('connection', function (connection) {
                conn = connection;
                setupConnectionHandlers();
                updateStatus('Connected to ' + conn.peer, 'connected');
                document.getElementById('sendBtn').disabled = false;
            });

            peer.on('error', function (err) {
                console.error('Peer error:', err);
                updateStatus('Error: ' + err.message, 'error');
            });
        }

        function connectToPeer() {
            const remoteId = document.getElementById('remotePeerId').value.trim();
            if (!remoteId) {
                alert('Please enter a peer ID');
                return;
            }

            updateStatus('Connecting to ' + remoteId + '...', 'connecting');

            conn = peer.connect(remoteId, {
                reliable: true
            });

            setupConnectionHandlers();
        }

        function setupConnectionHandlers() {
            conn.on('open', function () {
                updateStatus('Connected to ' + conn.peer, 'connected');
                document.getElementById('sendBtn').disabled = false;
            });

            conn.on('data', function (data) {
                if (data.fileName && data.fileData) {
                    receiveFile(data.fileName, data.fileData);
                }
            });

            conn.on('close', function () {
                updateStatus('Connection closed', 'ready');
                document.getElementById('sendBtn').disabled = true;
            });

            conn.on('error', function (err) {
                console.error('Connection error:', err);
                updateStatus('Error: ' + err.message, 'error');
            });
        }

        function sendFile() {
            const fileInput = document.getElementById('fileInput');
            if (!fileInput.files.length) {
                alert('Please select a file first');
                return;
            }

            if (!conn || !conn.open) {
                alert('Not connected to any peer');
                return;
            }

            const file = fileInput.files[0];
            const reader = new FileReader();

            reader.onload = function (event) {
                conn.send({
                    fileName: file.name,
                    fileData: event.target.result
                });
                updateStatus('File sent: ' + file.name, 'connected');
            };

            reader.readAsDataURL(file);
        }

        function receiveFile(fileName, fileData) {
            const fileList = document.getElementById('fileList');
            const link = document.createElement('a');

            link.href = fileData;
            link.download = fileName;
            link.textContent = 'Download ' + fileName;
            link.className = 'd-block mb-2';

            fileList.appendChild(link);
            updateStatus('Received file: ' + fileName, 'connected');
        }

        function updateStatus(message, statusClass) {
            const statusElement = document.getElementById('connectionStatus');
            statusElement.textContent = message;
            statusElement.className = 'status ' + statusClass;
        }
    </script>
</asp:Content>
