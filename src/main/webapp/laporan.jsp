<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<c:set var="title" value="Rekap Pendapatan" />
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Rekapitulasi Pendapatan</title>
</head>
<body>
<div class="d-flex min-vh-100 bg-light">
    <%@ include file="/WEB-INF/fragments/sidebar.jspf" %>

    <div class="flex-grow-1 d-flex flex-column" style="min-width:0;">
        <%@ include file="/WEB-INF/fragments/topbar.jspf" %>

        <main class="p-4 flex-grow-1">

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <div class="card border-0 shadow-sm mb-4">
                <div class="card-body">
                    <form method="get" action="laporan">
                        <div class="row g-3 align-items-end">
                            <div class="col-md-3">
                                <label class="form-label fw-semibold small">Tanggal Mulai</label>
                                <input type="date" name="mulai" class="form-control" value="${mulai}">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold small">Tanggal Akhir</label>
                                <input type="date" name="akhir" class="form-control" value="${akhir}">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold small">Metode Pembayaran</label>
                                <select name="metode" class="form-select">
                                    <option value="semua" ${metode == 'semua' ? 'selected' : ''}>Semua</option>
                                    <option value="tunai" ${metode == 'tunai' ? 'selected' : ''}>Tunai</option>
                                    <option value="nontunai" ${metode == 'nontunai' ? 'selected' : ''}>Non Tunai</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="bi bi-funnel"></i> Terapkan Filter
                                </button>
                            </div>
                        </div>
                        <div class="mt-2 d-flex gap-2 flex-wrap">
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="setPeriode('today')">Hari Ini</button>
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="setPeriode('month')">Bulan Ini</button>
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="setPeriode('year')">Tahun Ini</button>
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="resetPeriode()">Reset</button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-12">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <div class="text-muted small fw-semibold">
                                Total Pendapatan
                                <c:if test="${metode == 'tunai'}">(Tunai)</c:if>
                                <c:if test="${metode == 'nontunai'}">(Non Tunai)</c:if>
                            </div>
                            <div class="h3 fw-bold mb-0 text-success">
                                Rp <fmt:formatNumber value="${laporan.totalPendapatan}" pattern="#,##0" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex justify-content-between align-items-center">
                            <div>
                                <div class="text-muted small fw-semibold">Tunai (${countTunai} transaksi)</div>
                                <div class="h5 fw-bold mb-0 text-primary">
                                    Rp <fmt:formatNumber value="${totalTunai}" pattern="#,##0" />
                                </div>
                            </div>
                            <i class="bi bi-cash-stack fs-3 text-primary"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body d-flex justify-content-between align-items-center">
                            <div>
                                <div class="text-muted small fw-semibold">Non Tunai (${countNonTunai} transaksi)</div>
                                <div class="h5 fw-bold mb-0 text-info">
                                    Rp <fmt:formatNumber value="${totalNonTunai}" pattern="#,##0" />
                                </div>
                            </div>
                            <i class="bi bi-credit-card fs-3 text-info"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                        <h5 class="card-title fw-bold mb-0">
                            Tanggal: ${laporan.periode}
                            <c:if test="${metode == 'tunai'}"> &middot; Tunai</c:if>
                            <c:if test="${metode == 'nontunai'}"> &middot; Non Tunai</c:if>
                        </h5>
                        <a href="laporan?mulai=${mulai}&akhir=${akhir}&metode=${metode}&export=xls"
                           class="btn btn-sm btn-outline-success">
                            <i class="bi bi-file-earmark-excel"></i> Export Excel
                        </a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>ID Pembayaran</th>
                                    <th>Invoice</th>
                                    <th>Tanggal Bayar</th>
                                    <th>Pelanggan</th>
                                    <th>No HP</th>
                                    <th>Detail Layanan</th>
                                    <th>Metode</th>
                                    <th class="text-end">Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="pb" items="${pembayaranList}">
                                    <tr>
                                        <td class="fw-semibold">${pb.idPembayaran}</td>
                                        <td>${pb.idPesanan}</td>
                                        <fmt:parseDate value="${pb.tanggalBayar}" pattern="yyyy-MM-dd" var="tglBayar" />
                                        <td><fmt:formatDate value="${tglBayar}" pattern="dd-MM-yyyy" /></td>
                                        <td>${empty pb.namaPelanggan ? '-' : pb.namaPelanggan}</td>
                                        <td>${empty pb.noHP ? '-' : pb.noHP}</td>
                                        <td class="small">${empty pb.detailLayanan ? '-' : pb.detailLayanan}</td>
                                        <td><span class="badge bg-primary">${pb.metode.namaMetode}</span></td>
                                        <td class="fw-bold text-end">Rp <fmt:formatNumber value="${pb.jumlahBayar}" pattern="#,##0" /></td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty pembayaranList}">
                                    <tr><td colspan="8" class="text-center text-muted py-4">Tidak ada transaksi pada periode ini.</td></tr>
                                </c:if>
                            </tbody>
                            <c:if test="${not empty pembayaranList}">
                                <tfoot>
                                    <tr class="table-light">
                                        <th colspan="7" class="text-end">Grand Total</th>
                                        <th class="text-end fw-bold">Rp <fmt:formatNumber value="${laporan.totalPendapatan}" pattern="#,##0" /></th>
                                    </tr>
                                </tfoot>
                            </c:if>
                        </table>
                    </div>
                </div>
            </div>

        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
function setPeriode(mode) {
    const today = new Date();
    const fmt = d => d.toISOString().slice(0, 10);
    let mulai, akhir;
    if (mode === 'today') {
        mulai = akhir = fmt(today);
    } else if (mode === 'month') {
        mulai = fmt(new Date(today.getFullYear(), today.getMonth(), 1));
        akhir = fmt(new Date(today.getFullYear(), today.getMonth() + 1, 0));
    } else if (mode === 'year') {
        mulai = fmt(new Date(today.getFullYear(), 0, 1));
        akhir = fmt(new Date(today.getFullYear(), 11, 31));
    }
    document.querySelector('input[name="mulai"]').value = mulai;
    document.querySelector('input[name="akhir"]').value = akhir;
}
function resetPeriode() {
    document.querySelector('input[name="mulai"]').value = '';
    document.querySelector('input[name="akhir"]').value = '';
    document.querySelector('select[name="metode"]').value = 'semua';
    document.forms[0].submit();
}
</script>
</body>
</html>
