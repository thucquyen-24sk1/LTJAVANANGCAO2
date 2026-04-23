<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="SCHEMA.DonHang" %>
<%@page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách Đơn hàng</title>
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
        .badge-warning { background-color: #fff4e5; color: #b76e00; }
        .badge-success { background-color: #e6ffed; color: #22a06b; }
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
        <a href="dichvu?action=list" class="menu-item"><i class="fas fa-box"></i> Dịch vụ</a>
        <a href="donhang?action=list" class="menu-item active"><i class="fas fa-clipboard-list"></i> Đơn hàng</a>
        <a href="logout" class="menu-item" style="margin-top: 20px;"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-clipboard-list"></i> Danh sách Đơn hàng</h2>
            <a href="donhang?action=add" class="btn btn-primary"><i class="fas fa-plus"></i> Tạo đơn hàng</a>
        </div>

        <div class="card">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Mã đơn hàng</th>
                            <th>Ngày đặt</th>
                            <th>Khách hàng</th>
                            <th>Thành tiền</th>
                            <th>Trạng thái thanh toán</th>
                            <th>Trạng thái xử lý</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            ArrayList<DonHang> listDH = (ArrayList<DonHang>) request.getAttribute("listDH");
                            if (listDH != null && !listDH.isEmpty()) {
                                for (DonHang dh : listDH) {
                        %>
                        <tr>
                            <td><strong><%= dh.getMaDonHangHienThi() %></strong></td>
                            <td><%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(dh.getNgayDatHang()) %></td>
                            <td>-</td>
                            <td><strong><%= String.format("%,.0f", dh.getThanhTien()) %> ₫</strong></td>
                            <td>
                                <% if ("Da thanh toan".equals(dh.getTrangThaiThanhToan())) { %>
                                    <span class="badge badge-success">Đã thanh toán</span>
                                <% } else { %>
                                    <span class="badge badge-warning">Chưa thanh toán</span>
                                <% } %>
                            </td>
                            <td><%= dh.getTrangThaiXuLy() %></td>
                            <td>
                                <a href="donhang?action=view&id=<%= dh.getMaDonHang() %>" class="btn btn-sm btn-info"><i class="fas fa-eye"></i></a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="7" class="text-center py-4 text-muted">Chưa có đơn hàng nào</td>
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