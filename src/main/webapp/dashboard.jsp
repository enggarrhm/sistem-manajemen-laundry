<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<c:set var="title" value="Dashboard Laundry" />
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Dashboard - Sistem Laundry</title>
</head>
<body>
<div class="d-flex min-vh-100 bg-light">
    <%@ include file="/WEB-INF/fragments/sidebar.jspf" %>

    <div class="flex-grow-1 d-flex flex-column" style="min-width:0;">
        <%@ include file="/WEB-INF/fragments/topbar.jspf" %>

        <main class="p-4 flex-grow-1">

            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                <div>
                    <h3 class="text-muted small mb-0">Selamat datang, ${sessionScope.kasir.username}! Berikut status operasional saat ini.</h3>
                </div>
            </div>

            <c:set var="totalDiterima" value="0"/>
            <c:set var="totalProses" value="0"/>
            <c:set var="totalSiapAmbil" value="0"/>
            <c:set var="totalBelumBayar" value="0"/>
            <c:forEach var="o" items="${list}">
                <c:if test="${o.statusLaundry.label == 'diterima'}"><c:set var="totalDiterima" value="${totalDiterima + 1}"/></c:if>
                <c:if test="${o.statusLaundry.label == 'proses'}"><c:set var="totalProses" value="${totalProses + 1}"/></c:if>
                <c:if test="${o.siapDiambil}"><c:set var="totalSiapAmbil" value="${totalSiapAmbil + 1}"/></c:if>
                <c:if test="${!o.lunas}"><c:set var="totalBelumBayar" value="${totalBelumBayar + 1}"/></c:if>
            </c:forEach>

            <div class="row g-3 mb-4">
                <div class="col-6 col-lg-3">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex align-items-center gap-3">
                            <div class="rounded-3 bg-primary bg-opacity-10 p-3 text-primary fs-4"><i class="bi bi-inbox-fill"></i></div>
                            <div>
                                <div class="text-muted small fw-semibold">Baru Diterima</div>
                                <div class="h4 fw-bold mb-0">${totalDiterima}</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex align-items-center gap-3">
                            <div class="rounded-3 bg-warning bg-opacity-10 p-3 text-warning fs-4"><i class="bi bi-arrow-repeat"></i></div>
                            <div>
                                <div class="text-muted small fw-semibold">Sedang Diproses</div>
                                <div class="h4 fw-bold mb-0">${totalProses}</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex align-items-center gap-3">
                            <div class="rounded-3 bg-success bg-opacity-10 p-3 text-success fs-4"><i class="bi bi-check-circle-fill"></i></div>
                            <div>
                                <div class="text-muted small fw-semibold">Siap Diambil</div>
                                <div class="h4 fw-bold mb-0">${totalSiapAmbil}</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex align-items-center gap-3">
                            <div class="rounded-3 bg-danger bg-opacity-10 p-3 text-danger fs-4"><i class="bi bi-exclamation-circle-fill"></i></div>
                            <div>
                                <div class="text-muted small fw-semibold">Belum Dibayar</div>
                                <div class="h4 fw-bold mb-0">${totalBelumBayar}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm mb-4">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="card-title mb-0 fw-bold"><i class="bi bi-box-seam-fill me-1"></i> Siap Diambil Pelanggan</h5>
                        <a href="pembayaran" class="btn btn-sm btn-outline-primary">Lihat Semua</a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>No. Invoice</th><th>Pelanggan</th><th>Estimasi</th><th>Total</th><th>Pembayaran</th><th>Aksi</th></tr>
                            </thead>
                            <tbody>
                                <c:set var="adaSiap" value="false"/>
                                <c:forEach var="o" items="${list}">
                                    <c:if test="${o.siapDiambil}">
                                        <c:set var="adaSiap" value="true"/>
                                        <fmt:parseDate value="${o.estimasiSelesai}" pattern="yyyy-MM-dd" var="tglEstimasi" />
                                        <tr>
                                            <td class="fw-bold">${o.idPesanan}</td>
                                            <td>${o.namaPelangganDisplay}</td>
                                            <td><fmt:formatDate value="${tglEstimasi}" pattern="dd-MM-yyyy" /></td>
                                            <td class="fw-bold">Rp <fmt:formatNumber value="${o.totalBiaya}" pattern="#,##0" /></td>
                                            <td>
                                                <span class="badge ${o.lunas ? 'bg-success' : 'bg-danger'}">
                                                    ${o.lunas ? 'Lunas' : 'Belum Lunas'}
                                                </span>
                                            </td>
                                            <td>
                                                <a href="pembayaran?id=${o.idPesanan}" class="btn btn-sm btn-primary">
                                                    <i class="bi bi-cash-coin"></i> Bayar
                                                </a>
                                            </td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${!adaSiap}">
                                    <tr><td colspan="6" class="text-center text-muted py-4">Tidak ada laundry yang siap diambil.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="card-title mb-0 fw-bold"><i class="bi bi-basket2-fill me-1"></i> Laundry Masuk &amp; Diproses</h5>
                        <a href="pesanan" class="btn btn-sm btn-outline-primary">Lihat Semua</a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr><th>No. Invoice</th><th>Pelanggan</th><th>Tanggal Masuk</th><th>Status</th><th>Aksi</th></tr>
                            </thead>
                            <tbody>
                                <c:set var="adaProses" value="false"/>
                                <c:forEach var="o" items="${list}">
                                    <c:if test="${o.masihProses}">
                                        <c:set var="adaProses" value="true"/>
                                        <fmt:parseDate value="${o.tanggalMasuk}" pattern="yyyy-MM-dd" var="tglMasuk" />
                                        <tr>
                                            <td class="fw-bold">${o.idPesanan}</td>
                                            <td>${o.namaPelangganDisplay}</td>
                                            <td><fmt:formatDate value="${tglMasuk}" pattern="dd-MM-yyyy" /></td>
                                            <td>
                                                <span class="badge ${o.statusLaundry.label == 'diterima' ? 'bg-primary' : 'bg-warning text-dark'}">
                                                    ${o.statusLaundry.label}
                                                </span>
                                            </td>
                                            <td>
                                                <c:if test="${o.statusLaundry.label == 'diterima'}">
                                                    <a href="pesanan?aksi=status&id=${o.idPesanan}&status=proses" class="btn btn-sm btn-primary">Mulai Proses</a>
                                                </c:if>
                                                <c:if test="${o.statusLaundry.label == 'proses'}">
                                                    <a href="pesanan?aksi=status&id=${o.idPesanan}&status=selesai" class="btn btn-sm btn-primary">Tandai Selesai</a>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${!adaProses}">
                                    <tr><td colspan="5" class="text-center text-muted py-4">Tidak ada laundry yang sedang diproses.</td></tr>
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