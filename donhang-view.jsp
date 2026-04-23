<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="SCHEMA.DonHang" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết Đơn hàng</title>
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
        <a href="dichvu?action=list" class="menu-item"><i class="fas fa-box"></i> Dịch vụ</a>
        <a href="donhang?action=list" class="menu-item active"><i class="fas fa-clipboard-list"></i> Đơn hàng</a>
        <a href="logout" class="menu-item" style="margin-top: 20px;"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-eye"></i> Chi tiết Đơn hàng</h2>
            <a href="donhang?action=list" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Quay lại</a>
        </div>

        <%
            DonHang dh = (DonHang) request.getAttribute("dh");
            if (dh != null) {
        %>

        <% if (request.getParameter("msg") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= request.getParameter("msg") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="card">
            <div class="card-body">
                <div class="row mb-3">
                    <div class="col-md-6">
                        <p><strong>Mã đơn hàng:</strong> <%= dh.getMaDonHangHienThi() %></p>
                        <p><strong>Ngày đặt:</strong> <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(dh.getNgayDatHang()) %></p>
                        <p><strong>Mã khách hàng:</strong> <%= dh.getMaKhachHang() %></p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Trạng thái thanh toán:</strong> 
                            <% if ("Da thanh toan".equals(dh.getTrangThaiThanhToan())) { %>
                                <span class="badge bg-success">Đã thanh toán</span>
                            <% } else { %>
                                <span class="badge bg-warning">Chưa thanh toán</span>
                            <% } %>
                        </p>
                        <p><strong>Trạng thái xử lý:</strong> <%= dh.getTrangThaiXuLy() %></p>
                    </div>
                </div>

                <hr>

                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Tổng tiền:</strong> <span class="text-danger"><%= String.format("%,.0f", dh.getTongTienHang()) %> ₫</span></p>
                        <p><strong>Tiền giảm:</strong> <%= String.format("%,.0f", dh.getTienGiam()) %> ₫</p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Thành tiền:</strong> <span class="text-primary"><%= String.format("%,.0f", dh.getThanhTien()) %> ₫</span></p>
                    </div>
                </div>

                <hr>

                <form method="POST" action="donhang" class="row g-3">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="maDH" value="<%= dh.getMaDonHang() %>">

                    <div class="col-md-6">
                        <label class="form-label">Trạng thái thanh toán</label>
                        <select name="trangThaiTT" class="form-control">
                            <option value="Chua thanh toan" <%= "Chua thanh toan".equals(dh.getTrangThaiThanhToan()) ? "selected" : "" %>>Chưa thanh toán</option>
                            <option value="Da thanh toan" <%= "Da thanh toan".equals(dh.getTrangThaiThanhToan()) ? "selected" : "" %>>Đã thanh toán</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Trạng thái xử lý</label>
                        <select name="trangThaiXL" class="form-control">
                            <option value="Chua xu ly" <%= "Chua xu ly".equals(dh.getTrangThaiXuLy()) ? "selected" : "" %>>Chưa xử lý</option>
                            <option value="Dang xu ly" <%= "Dang xu ly".equals(dh.getTrangThaiXuLy()) ? "selected" : "" %>>Đang xử lý</option>
                            <option value="Hoan thanh" <%= "Hoan thanh".equals(dh.getTrangThaiXuLy()) ? "selected" : "" %>>Hoàn thành</option>
                        </select>
                    </div>

                    <div class="col-12">
                        <label class="form-label">Ghi chú</label>
                        <textarea name="ghiChu" class="form-control" rows="3"><%= dh.getGhiChu() != null ? dh.getGhiChu() : "" %></textarea>
                    </div>

                    <div class="col-12">
                        <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>

        <% } else { %>
            <div class="alert alert-danger">Đơn hàng không tồn tại!</div>
        <% } %>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>