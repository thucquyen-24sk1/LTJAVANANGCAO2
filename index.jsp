<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="SCHEMA.NhanVien" %>
<%@page import="SCHEMA.DichVu" %>
<%@page import="ProcessData.DichVus" %>
<%@page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Quản lý Giặt Sấy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f8; }
        .sidebar { width: 240px; background-color: #1a2238; position: fixed; height: 100vh; overflow-y: auto; }
        .main-content { margin-left: 240px; padding: 20px; }
        .menu-item { padding: 12px 20px; color: #a1b0cb; text-decoration: none; display: block; transition: 0.2s; }
        .menu-item:hover { color: white; background-color: #2b3652; }
        .menu-item.active { background-color: #0b5fb4; color: white; }
        .card { border: none; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        .stat-box { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .stat-box h3 { font-size: 14px; opacity: 0.9; }
        .stat-box p { font-size: 28px; font-weight: bold; margin: 0; }
    </style>
</head>
<body>
    <%
        // Kiểm tra xem đã đăng nhập chưa
        NhanVien nv = (NhanVien) session.getAttribute("nhanVien");
        if (nv == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>

    <!-- Sidebar -->
    <div class="sidebar">
        <div style="padding: 15px 20px; border-bottom: 1px solid #2b3652; color: white; font-weight: bold;">
            <i class="fas fa-cube"></i> CleanHub
        </div>
        <div style="padding: 10px 20px; color: #a1b0cb; font-size: 12px; border-bottom: 1px solid #2b3652;">
            Xin chào, <strong><%= nv.getHoTen() %></strong>
        </div>
        <a href="index.jsp" class="menu-item active"><i class="fas fa-home"></i> Tổng quan</a>
        <a href="khachhang?action=list" class="menu-item"><i class="fas fa-users"></i> Khách hàng</a>
        <a href="dichvu?action=list" class="menu-item"><i class="fas fa-box"></i> Dịch vụ</a>
        <a href="donhang?action=list" class="menu-item"><i class="fas fa-clipboard-list"></i> Đơn hàng</a>
        <a href="logout" class="menu-item" style="margin-top: 20px;"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h2 style="margin-bottom: 30px;"><i class="fas fa-chart-line"></i> Tổng quan</h2>

        <!-- Thống kê -->
        <div class="row">
            <div class="col-md-3">
                <div class="stat-box">
                    <h3><i class="fas fa-users"></i> Khách hàng</h3>
                    <p>0</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <h3><i class="fas fa-box"></i> Dịch vụ</h3>
                    <p>
                        <%
                            DichVus dvDAO = new DichVus();
                            ArrayList<DichVu> listDV = dvDAO.getAllDichVu();
                            out.print(listDV.size());
                        %>
                    </p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <h3><i class="fas fa-clipboard-list"></i> Đơn hàng</h3>
                    <p>0</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-box">
                    <h3><i class="fas fa-money-bill"></i> Doanh thu</h3>
                    <p>0 ₫</p>
                </div>
            </div>
        </div>

        <!-- Menu nhanh -->
        <div class="row mt-5">
            <div class="col-md-4">
                <div class="card text-center p-4" style="cursor: pointer;" onclick="window.location.href='khachhang?action=list'">
                    <i class="fas fa-users" style="font-size: 48px; color: #0088ff;"></i>
                    <h5 class="mt-3">Quản lý Khách hàng</h5>
                    <p class="text-muted">Xem, thêm, sửa khách hàng</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center p-4" style="cursor: pointer;" onclick="window.location.href='dichvu?action=list'">
                    <i class="fas fa-box" style="font-size: 48px; color: #0088ff;"></i>
                    <h5 class="mt-3">Quản lý Dịch vụ</h5>
                    <p class="text-muted">Xem, thêm, sửa dịch vụ</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center p-4" style="cursor: pointer;" onclick="window.location.href='donhang?action=list'">
                    <i class="fas fa-clipboard-list" style="font-size: 48px; color: #0088ff;"></i>
                    <h5 class="mt-3">Quản lý Đơn hàng</h5>
                    <p class="text-muted">Xem, tạo, cập nhật đơn hàng</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>