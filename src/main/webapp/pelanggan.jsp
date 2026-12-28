<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="title" value="Data Pelanggan" />
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Data Pelanggan</title>
</head>
<body>
<div class="d-flex min-vh-100 bg-light">
    <%@ include file="/WEB-INF/fragments/sidebar.jspf" %>

    <div class="flex-grow-1 d-flex flex-column" style="min-width:0;">
        <%@ include file="/WEB-INF/fragments/topbar.jspf" %>

        <main class="p-4 flex-grow-1">

            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <div class="card border-0 shadow-sm mb-4">
                <div class="card-body">
                    <h5 class="card-title fw-bold mb-3">${empty edit ? 'Tambah Pelanggan' : 'Edit Pelanggan'}</h5>
                    <form method="post" action="pelanggan">
                        <input type="hidden" name="aksi" value="${empty edit ? 'insert' : 'update'}">
                        <c:if test="${not empty edit}">
                            <input type="hidden" name="idPelanggan" value="${edit.idPelanggan}">
                        </c:if>

                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Nama</label>
                                <input type="text" name="namaPelanggan" class="form-control" value="${edit.namaPelanggan}" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">No HP</label>
                                <input type="text" name="noHP" class="form-control" value="${edit.noHP}">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Alamat</label>
                                <input type="text" name="alamat" class="form-control" value="${edit.alamat}">
                            </div>
                        </div>

                        <div class="mt-3 d-flex gap-2">
                            <button type="submit" class="btn btn-primary btn-sm">
                                <i class="bi bi-save"></i> Simpan
                            </button>
                            <c:if test="${not empty edit}">
                                <a href="pelanggan" class="btn btn-outline-secondary btn-sm">Batal</a>
                            </c:if>
                        </div>
                    </form>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title fw-bold mb-3">Daftar Pelanggan</h5>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>ID</th><th>Nama</th><th>No HP</th><th>Alamat</th><th class="text-end">Aksi</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${list}">
                                    <tr>
                                        <td class="fw-semibold">${p.idPelanggan}</td>
                                        <td>${p.namaPelanggan}</td>
                                        <td>${p.noHP}</td>
                                        <td>${p.alamat}</td>
                                        <td class="text-end text-nowrap">
                                            <a href="pelanggan?aksi=edit&id=${p.idPelanggan}" class="btn btn-sm btn-primary">
                                                <i class="bi bi-pencil-square"></i>
                                            </a>
                                            <a href="pelanggan?aksi=hapus&id=${p.idPelanggan}" class="btn btn-sm btn-danger" onclick="return confirm('Hapus member ini?')">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty list}">
                                    <tr><td colspan="5" class="text-center text-muted py-4">Belum ada data pelanggan.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
