<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="SCHEMA.KhachHang" %>
<%@page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tạo Đơn hàng</title>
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
            <h2><i class="fas fa-plus"></i> Tạo Đơn hàng</h2>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="card" style="max-width: 600px;">
            <div class="card-body">
                <form method="POST" action="donhang">
                    <input type="hidden" name="action" value="add">

                    <div class="mb-3">
                        <label class="form-label">Mã đơn hàng <span class="text-danger">*</span></label>
                        <input type="text" name="maDonHang" class="form-control" placeholder="VD: HD6979" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Chi nhánh <span class="text-danger">*</span></label>
                        <input type="number" name="maChiNhanh" class="form-control" value="1" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Khách hàng <span class="text-danger">*</span></label>
                        <select name="maKhachHang" class="form-control" required>
                            <option value="">-- Chọn khách hàng --</option>
                            <%
                                ArrayList<KhachHang> listKH = (ArrayList<KhachHang>) request.getAttribute("listKH");
                                if (listKH != null) {
                                    for (KhachHang kh : listKH) {
                            %>
                            <option value="<%= kh.getMaKhachHang() %>"><%= kh.getTenKH() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Nhân viên <span class="text-danger">*</span></label>
                        <input type="number" name="maNhanVien" class="form-control" value="1" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Tổng tiền <span class="text-danger">*</span></label>
                        <input type="number" name="tongTien" class="form-control" placeholder="0" step="0.01" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Tiền giảm</label>
                        <input type="number" name="tienGiam" class="form-control" value="0" step="0.01">
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Lưu</button>
                        <a href="donhang?action=list" class="btn btn-secondary"><i class="fas fa-times"></i> Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>