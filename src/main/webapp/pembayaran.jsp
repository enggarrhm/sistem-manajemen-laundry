<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<c:set var="title" value="Transaksi Pembayaran" />
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Transaksi Pembayaran</title>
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

            <c:if test="${not empty success}">
                <div class="alert alert-success d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <span><i class="bi bi-check-circle-fill me-1"></i> ${success}</span>
                    <c:if test="${not empty lastInvoice}">
                        <a href="pembayaran?aksi=struk&id=${lastInvoice}" target="_blank"
                           class="btn btn-sm btn-success">
                            <i class="bi bi-printer"></i> Cetak Struk
                        </a>
                    </c:if>
                </div>
            </c:if>

            <div class="row g-4 mb-4">
                <div class="col-lg-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h5 class="card-title fw-bold mb-3">Detail Pesanan</h5>

                            <fmt:parseDate value="${pesananCari.tanggalMasuk}" pattern="yyyy-MM-dd" var="tglMasukCari" />
                            <fmt:parseDate value="${pesananCari.estimasiSelesai}" pattern="yyyy-MM-dd" var="tglEstimasiCari" />

                            <table class="table table-sm table-borderless mb-3">
                                <tr><td width="150">No. Invoice</td><td>: <b>${empty pesananCari ? '-' : pesananCari.idPesanan}</b></td></tr>
                                <tr><td>Pelanggan</td><td>: ${empty pesananCari ? '-' : pesananCari.namaPelangganDisplay}</td></tr>
                                <tr><td>No. HP</td><td>: ${empty pesananCari ? '-' : (not empty pelangganCari ? pelangganCari.noHP : '-')}</td></tr>
                                <tr><td>Tanggal Masuk</td><td>:
    <c:choose>
        <c:when test="${empty pesananCari}">-</c:when>
        <c:otherwise><fmt:formatDate value="${tglMasukCari}" pattern="dd-MM-yyyy" /></c:otherwise>
    </c:choose>
</td></tr>
<tr><td>Estimasi Selesai</td><td>:
    <c:choose>
        <c:when test="${empty pesananCari}">-</c:when>
        <c:otherwise><fmt:formatDate value="${tglEstimasiCari}" pattern="dd-MM-yyyy" /></c:otherwise>
    </c:choose>
</td></tr>
                                <tr><td>Status Laundry</td><td>:
                                    <c:choose>
                                        <c:when test="${empty pesananCari}">-</c:when>
                                        <c:otherwise>
                                            <span class="badge bg-info text-dark">${pesananCari.statusLaundry.label}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td></tr>
                                <tr><td>Status Bayar</td><td>:
                                    <c:choose>
                                        <c:when test="${empty pesananCari}">-</c:when>
                                        <c:otherwise>
                                            <span class="badge ${pesananCari.lunas ? 'bg-success' : 'bg-danger'}">
                                                ${pesananCari.lunas ? 'Lunas' : 'Belum Lunas'}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td></tr>
                            </table>

                            <h6 class="fw-bold mb-2">Daftar Layanan</h6>
                            <table class="table table-sm table-bordered align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>Paket</th>
                                        <th>Detail</th>
                                        <th class="text-end">Harga</th>
                                        <th class="text-end">Subtotal</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty pesananCari}">
                                            <tr><td colspan="4" class="text-center text-muted py-3">-</td></tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="l" items="${pesananCari.daftarPaket}">
                                                <tr>
                                                    <td>${l.namaPaket}</td>
                                                    <td>${l.detail}</td>
                                                    <td class="text-end">
                                                        <fmt:formatNumber value="${l.hargaSatuan}" pattern="#,##0" />
                                                        <c:if test="${l.tipe == 'kiloan'}"> / kg</c:if>
                                                    </td>
                                                    <td class="text-end fw-semibold">
                                                        <fmt:formatNumber value="${l.totalHarga}" pattern="#,##0" />
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                                <tfoot>
                                    <tr class="table-light">
                                        <th colspan="3" class="text-end">Total Tagihan</th>
                                        <th class="text-end">
                                            Rp <c:choose>
                                                <c:when test="${empty pesananCari}">0</c:when>
                                                <c:otherwise><fmt:formatNumber value="${pesananCari.totalBiaya}" pattern="#,##0" /></c:otherwise>
                                            </c:choose>
                                        </th>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h5 class="card-title fw-bold mb-3">Pembayaran</h5>

                            <form method="post" action="pembayaran" id="formBayar">
                                <input type="hidden" name="aksi" value="bayarAmbil">
                                <input type="hidden" name="idPesanan" value="${pesananCari.idPesanan}">
                                <input type="hidden" id="totalTagihan" value="${empty pesananCari ? 0 : pesananCari.totalBiaya}">

                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Total Tagihan</label>
                                    <input type="text" class="form-control bg-light fw-bold"
                                           value="Rp <c:choose><c:when test='${empty pesananCari}'>0</c:when><c:otherwise><fmt:formatNumber value='${pesananCari.totalBiaya}' pattern='#,##0' /></c:otherwise></c:choose>" readonly>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Metode Pembayaran</label>
                                    <select name="metode" class="form-select" ${empty pesananCari ? 'disabled' : ''}>
                                        <option value="tunai">Tunai</option>
                                        <option value="nontunai">Non Tunai</option>
                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Bayar (Rp)</label>
                                    <input type="text" id="jumlahBayarDisplay"
                                           class="form-control form-control-lg text-end fw-bold"
                                           placeholder="0" inputmode="numeric"
                                           ${empty pesananCari ? 'disabled' : 'required'}>
                                    <input type="hidden" name="jumlahBayar" id="jumlahBayar" value="0">
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Kembalian</label>
                                    <input type="text" id="kembalianDisplay"
                                           class="form-control bg-light fw-bold text-end" readonly value="">
                                    <small id="kembalianNote" class="text-muted"></small>
                                </div>

                                <div class="d-grid gap-2">
                                    <button type="submit" class="btn btn-success" ${empty pesananCari ? 'disabled' : ''}>
                                        <i class="bi bi-credit-card"></i> Bayar
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ===== TABEL PESANAN SIAP DIBAYAR + SEARCH DI ATASNYA ===== --%>
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                        <h5 class="card-title fw-bold mb-0">Daftar Pesanan Siap Dibayar</h5>
                        <div class="input-group input-group-sm" style="max-width: 320px;">
                            <span class="input-group-text bg-white"><i class="bi bi-search"></i></span>
                            <input type="text" id="searchInput" class="form-control"
                                   placeholder="Cari invoice / pelanggan / no HP...">
                        </div>
                    </div>
                    <div class="table-responsive table-scroll">
                        <table class="table table-hover align-middle mb-0" id="tabelSiapBayar">
                            <thead class="table-light">
                                <tr>
                                    <th>No. Invoice</th>
                                    <th>Tanggal Masuk</th>
                                    <th>Pelanggan</th>
                                    <th>No HP</th>
                                    <th>Detail Layanan</th>
                                    <th>Total Tagihan</th>
                                    <th>Status Order</th>
                                    <th>Status Bayar</th>
                                    <th class="text-end">Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="o" items="${list}">
                                    <tr class="${not empty pesananCari && pesananCari.idPesanan == o.idPesanan ? 'table-primary' : ''}">
                                        <td class="fw-bold">${o.idPesanan}</td>
                                        <td>
                                            <fmt:parseDate value="${o.tanggalMasuk}" pattern="yyyy-MM-dd" var="tglMasuk" />
                                            <fmt:formatDate value="${tglMasuk}" pattern="dd-MM-yyyy" />
                                        </td>
                                        <td>${o.namaPelangganDisplay}</td>
                                        <td>${o.noHP}</td>
                                        <td>
                                            <ul class="list-unstyled mb-0 small">
                                                <c:forEach var="l" items="${o.daftarPaket}">
                                                    <li>• ${l.namaPaket}: ${l.detail}</li>
                                                </c:forEach>
                                            </ul>
                                        </td>
                                        <td class="fw-bold">Rp <fmt:formatNumber value="${o.totalBiaya}" pattern="#,##0" /></td>
                                        <td><span class="badge bg-info text-dark">${o.statusLaundry.label}</span></td>
                                        <td><span class="badge bg-danger">Belum Lunas</span></td>
                                        <td class="text-end text-nowrap">
                                            <form method="post" action="pembayaran" class="d-inline">
                                                <input type="hidden" name="aksi" value="cariInvoice">
                                                <input type="hidden" name="kodeInvoice" value="${o.idPesanan}">
                                                <button type="submit" class="btn btn-sm btn-primary" title="Pilih untuk Bayar">
                                                    <i class="bi bi-cash-coin"></i> Bayar
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty list}">
                                    <tr><td colspan="9" class="text-center text-muted py-4">Belum ada pesanan yang siap dibayar.</td></tr>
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
<script>

const searchInput = document.getElementById('searchInput');
if (searchInput) {
    searchInput.addEventListener('input', function () {
        const q = this.value.toLowerCase().trim();
        document.querySelectorAll('#tabelSiapBayar tbody tr').forEach(tr => {
            if (tr.querySelector('td[colspan]')) return;
            tr.style.display = tr.textContent.toLowerCase().includes(q) ? '' : 'none';
        });
    });
}

const totalTagihan = parseFloat(document.getElementById('totalTagihan')?.value) || 0;
const display = document.getElementById('jumlahBayarDisplay');
const hidden = document.getElementById('jumlahBayar');
const kembalianDisplay = document.getElementById('kembalianDisplay');
const kembalianNote = document.getElementById('kembalianNote');
const metodeSelect = document.querySelector('select[name="metode"]');

function formatRupiah(angka) {
    return angka.toLocaleString('id-ID');
}

function syncBayar() {
    if (!display || display.disabled) return;
    const raw = display.value.replace(/[^0-9]/g, '');
    const bayar = parseInt(raw) || 0;
    hidden.value = bayar;
    display.value = bayar ? formatRupiah(bayar) : '';

    if (bayar === 0) {
        kembalianDisplay.value = '';
        kembalianNote.textContent = '';
        kembalianNote.className = 'text-muted';
        return;
    }

    const kembalian = bayar - totalTagihan;
    if (kembalian >= 0) {
        kembalianDisplay.value = 'Rp ' + formatRupiah(kembalian);
        kembalianNote.textContent = '';
        kembalianNote.className = 'text-muted';
    } else {
        kembalianDisplay.value = 'Kurang Rp ' + formatRupiah(Math.abs(kembalian));
        kembalianNote.textContent = 'Uang bayar kurang dari total tagihan!';
        kembalianNote.className = 'text-danger fw-semibold';
    }
}

function syncMetode() {
    if (!metodeSelect) return;
    const isNonTunai = metodeSelect.value === 'nontunai';
    if (isNonTunai) {
        hidden.value = totalTagihan;
        display.value = formatRupiah(totalTagihan);
        display.disabled = true;
        kembalianDisplay.value = 'Rp 0';
        kembalianNote.textContent = '';
        kembalianNote.className = 'text-muted';
    } else {
        display.disabled = false;
        display.value = '';
        hidden.value = 0;
        kembalianDisplay.value = '';
        kembalianNote.textContent = '';
        syncBayar();
    }
}

if (display) {
    display.addEventListener('input', syncBayar);
    if (!display.disabled) syncBayar();
}

if (metodeSelect) {
    metodeSelect.addEventListener('change', syncMetode);
    if (!metodeSelect.disabled) syncMetode();
}
</script>
</body>
</html>