<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="SCHEMA.DichVu" %>
<%@page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách Dịch vụ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f8; }
        .sidebar { width: 240px; background-color: #1a2238; position: fixed; height: 100vh; overflow-y: auto; }
        .main-content { margin-left: 240px; padding: 20px; }
        .menu-item { padding: 12px 20px; color: #a1b0cb; text-decoration: none; display: block; }
        .menu-item:hover { color: white; background-color: #2b3652; }
        .menu-item.active { background-color: #0b5fb4; color: white; }
        .card { border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div style="padding: 15px 20px; border-bottom: 1px solid #2b3652; color: white; font-weight: bold;">
            <i class="fas fa-cube"></i> CleanHub
        </div>
        <a href="index.jsp" class="menu-item"><i class="fas fa-home"></i> Tổng quan</a>
        <a href="khachhang?action=list" class="menu-item"><i class="fas fa-users"></i> Khách hàng</a>
        <a href="dichvu?action=list" class="menu-item active"><i class="fas fa-box"></i> Dịch vụ</a>
        <a href="donhang?action=list" class="menu-item"><i class="fas fa-clipboard-list"></i> Đơn hàng</a>
        <a href="logout" class="menu-item" style="margin-top: 20px;"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-box"></i> Danh sách Dịch vụ</h2>
            <a href="add-dichvu.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Thêm dịch vụ</a>
        </div>

        <div class="card">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>STT</th>
                            <th>Mã dịch vụ</th>
                            <th>Tên dịch vụ</th>
                            <th>Đơn vị tính</th>
                            <th>Giá tiền</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            ArrayList<DichVu> listDV = (ArrayList<DichVu>) request.getAttribute("listDV");
                            if (listDV != null && !listDV.isEmpty()) {
                                int stt = 1;
                                for (DichVu dv : listDV) {
                        %>
                        <tr>
                            <td><%= stt++ %></td>
                            <td><strong><%= dv.getMaDV() %></strong></td>
                            <td><%= dv.getTenDV() %></td>
                            <td><%= dv.getDonViTinh() %></td>
                            <td><strong><%= String.format("%,.0f", dv.getGiaTien()) %> ₫</strong></td>
                            <td>
                                <a href="dichvu?action=edit&id=<%= dv.getMaDV() %>" class="btn btn-sm btn-warning"><i class="fas fa-edit"></i></a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="6" class="text-center py-4 text-muted">Chưa có dịch vụ nào</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>