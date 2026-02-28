<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

    <!DOCTYPE html>
    <html xmlns="http://www.w3.org/1999/xhtml">

    <head runat="server">
        <meta charset="utf-8" />
        <title>Student Registration System</title>
        <style>
            /* ===== Global Reset & Font ===== */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: flex-start;
                padding: 40px 20px;
                color: #e0e0e0;
            }

            /* ===== Main Container ===== */
            .container {
                width: 720px;
                max-width: 100%;
            }

            /* ===== Header ===== */
            .header {
                text-align: center;
                margin-bottom: 30px;
            }

            .header h1 {
                font-size: 32px;
                font-weight: 700;
                background: linear-gradient(90deg, #a78bfa, #60a5fa);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                margin-bottom: 6px;
            }

            .header p {
                font-size: 14px;
                color: #94a3b8;
            }

            /* ===== Glass Card ===== */
            .card {
                background: rgba(255, 255, 255, 0.06);
                backdrop-filter: blur(16px);
                -webkit-backdrop-filter: blur(16px);
                border: 1px solid rgba(255, 255, 255, 0.12);
                border-radius: 16px;
                padding: 32px;
                margin-bottom: 28px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.35);
            }

            .card h2 {
                font-size: 20px;
                font-weight: 600;
                color: #c4b5fd;
                margin-bottom: 22px;
                padding-bottom: 10px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }

            /* ===== Form Fields ===== */
            .form-group {
                margin-bottom: 18px;
            }

            .form-group label {
                display: block;
                font-size: 13px;
                font-weight: 600;
                color: #a5b4fc;
                margin-bottom: 6px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .form-group input[type="text"] {
                width: 100%;
                padding: 12px 16px;
                font-size: 15px;
                color: #f1f5f9;
                background: rgba(255, 255, 255, 0.07);
                border: 1px solid rgba(255, 255, 255, 0.15);
                border-radius: 10px;
                outline: none;
                transition: border-color 0.3s ease, box-shadow 0.3s ease;
            }

            .form-group input[type="text"]:focus {
                border-color: #818cf8;
                box-shadow: 0 0 0 3px rgba(129, 140, 248, 0.25);
            }

            .form-group input[type="text"]::placeholder {
                color: #64748b;
            }

            /* ===== Save Button ===== */
            .btn-save {
                display: inline-block;
                padding: 12px 36px;
                font-size: 15px;
                font-weight: 600;
                color: #fff;
                background: linear-gradient(135deg, #7c3aed, #6366f1);
                border: none;
                border-radius: 10px;
                cursor: pointer;
                transition: transform 0.2s ease, box-shadow 0.2s ease;
                margin-top: 6px;
            }

            .btn-save:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(99, 102, 241, 0.45);
            }

            .btn-save:active {
                transform: translateY(0);
            }

            /* ===== Status Label ===== */
            .status-label {
                display: inline-block;
                margin-left: 16px;
                font-size: 14px;
                font-weight: 500;
                vertical-align: middle;
            }

            .status-success {
                color: #34d399;
            }

            .status-error {
                color: #f87171;
            }

            /* ===== GridView Styling ===== */
            .grid-wrapper {
                overflow-x: auto;
            }

            .student-grid {
                width: 100%;
                border-collapse: collapse;
                font-size: 14px;
            }

            .student-grid th {
                background: rgba(99, 102, 241, 0.3);
                color: #c4b5fd;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                padding: 14px 18px;
                text-align: left;
                border-bottom: 2px solid rgba(255, 255, 255, 0.1);
            }

            .student-grid td {
                padding: 12px 18px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.06);
                color: #cbd5e1;
            }

            .student-grid tr:hover td {
                background: rgba(255, 255, 255, 0.04);
            }

            .student-grid tr:last-child td {
                border-bottom: none;
            }

            /* ===== Empty Data Message ===== */
            .empty-msg {
                text-align: center;
                padding: 28px;
                color: #64748b;
                font-style: italic;
                font-size: 14px;
            }

            /* ===== Responsive ===== */
            @media (max-width: 600px) {
                .container {
                    width: 100%;
                }

                .card {
                    padding: 20px;
                }

                .header h1 {
                    font-size: 24px;
                }
            }
        </style>
    </head>

    <body>
        <form id="form1" runat="server">
            <div class="container">

                <!-- Header -->
                <div class="header">
                    <h1>Student Registration System</h1>
                    <p>Register students and manage records effortlessly</p>
                </div>

                <!-- Registration Form Card -->
                <div class="card">
                    <h2>Register New Student</h2>

                    <div class="form-group">
                        <label for="txtName">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-input"
                            placeholder="Enter student name" />
                    </div>

                    <div class="form-group">
                        <label for="txtEmail">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input"
                            placeholder="Enter email address" />
                    </div>

                    <asp:Button ID="btnSave" runat="server" Text="Save Student" CssClass="btn-save"
                        OnClick="btnSave_Click" />

                    <asp:Label ID="lblStatus" runat="server" CssClass="status-label" />
                </div>

                <!-- Student Records Card -->
                <div class="card">
                    <h2>Student Records</h2>

                    <div class="grid-wrapper">
                        <asp:GridView ID="GridView1" runat="server" CssClass="student-grid" AutoGenerateColumns="False"
                            GridLines="None" EmptyDataText="No students registered yet.">
                            <Columns>
                                <asp:BoundField DataField="Id" HeaderText="ID" />
                                <asp:BoundField DataField="Name" HeaderText="Name" />
                                <asp:BoundField DataField="Email" HeaderText="Email" />
                            </Columns>
                            <EmptyDataRowStyle CssClass="empty-msg" />
                        </asp:GridView>
                    </div>
                </div>

            </div>
        </form>
    </body>

    </html>