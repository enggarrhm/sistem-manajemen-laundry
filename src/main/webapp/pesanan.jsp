<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<c:set var="title" value="Transaksi Terima" />
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Transaksi Terima</title>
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
                    <h5 class="card-title fw-bold mb-3">Buat Pesanan Baru</h5>
                    <form method="post" action="pesanan" id="formPesanan">
                        <div class="row g-3 mb-3 align-items-end">
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Pelanggan</label>
                                <select name="idPelanggan" class="form-select form-select-sm" required>
                                    <option value="" disabled selected>-- Pilih Pelanggan --</option>
                                    <c:forEach var="pl" items="${pelangganList}">
                                        <option value="${pl.idPelanggan}">${pl.namaPelanggan}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Estimasi Selesai</label>
                                <input type="date" name="estimasiSelesai" class="form-control form-control-sm" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Total Harga</label>
                                <div class="border rounded px-3 py-2 bg-light d-flex justify-content-between align-items-center">
                                    <span class="small text-muted">Total</span>
                                    <span class="fw-bold fs-5 text-primary" id="totalHarga">Rp 0</span>
                                </div>
                            </div>
                        </div>

                        <label class="form-label fw-semibold small">Daftar Layanan Laundry</label>
                        <div id="daftarItem"></div>

                        <div class="mt-3 d-flex flex-wrap gap-2">
                            <button type="button" class="btn btn-outline-primary btn-sm" onclick="tambahItem()">
                                <i class="bi bi-plus-lg"></i> Tambah Item Layanan
                            </button>

                            <button type="submit" class="btn btn-primary btn-sm">
                                <i class="bi bi-save"></i> Simpan Pesanan
                            </button>

                            <c:choose>
                                <c:when test="${not empty pesananBaru}">
                                    <a href="pesanan?aksi=nota&id=${pesananBaru.idPesanan}" target="_blank" class="btn btn-outline-primary btn-sm">
                                        <i class="bi bi-printer"></i> Cetak Nota
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn btn-outline-primary btn-sm" disabled>
                                        <i class="bi bi-printer"></i> Cetak Nota
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </form>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                        <h5 class="card-title fw-bold mb-0">Daftar Pesanan Masuk &amp; Proses</h5>
                        <form method="get" action="pesanan" class="d-flex align-items-center gap-2">
                            <label class="form-label small fw-semibold mb-0">Filter Status:</label>
                            <select name="status" class="form-select form-select-sm" onchange="this.form.submit()" style="width:auto;">
                                <option value="semua" ${filterStatus == 'semua' ? 'selected' : ''}>Semua</option>
                                <option value="diterima" ${filterStatus == 'diterima' ? 'selected' : ''}>Diterima</option>
                                <option value="proses" ${filterStatus == 'proses' ? 'selected' : ''}>Proses</option>
                                <option value="selesai" ${filterStatus == 'selesai' ? 'selected' : ''}>Selesai</option>
                            </select>
                        </form>
                    </div>
                    <div class="table-responsive table-scroll">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>No. Invoice</th>
                                    <th>Tanggal Masuk</th>
                                    <th>Estimasi Selesai</th>
                                    <th>Pelanggan</th>
                                    <th>Detail Layanan</th>
                                    <th>Total Tagihan</th>
                                    <th>Status Order</th>
                                    <th class="text-end">Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="o" items="${list}">
                                    <tr>
                                        <td class="fw-bold">${o.idPesanan}</td>
                                        <td>
                                            <fmt:parseDate value="${o.tanggalMasuk}" pattern="yyyy-MM-dd" var="tglMasuk" />
                                            <fmt:formatDate value="${tglMasuk}" pattern="dd-MM-yyyy" />
                                        </td>
                                        <td>
                                            <fmt:parseDate value="${o.estimasiSelesai}" pattern="yyyy-MM-dd" var="tglEstimasi" />
                                            <fmt:formatDate value="${tglEstimasi}" pattern="dd-MM-yyyy" />
                                        </td>
                                        <td>${o.namaPelangganDisplay}</td>
                                        <td>
                                            <ul class="list-unstyled mb-0 small">
                                                <c:forEach var="l" items="${o.daftarPaket}">
                                                    <li>• ${l.namaPaket}: ${l.detail}</li>
                                                </c:forEach>
                                            </ul>
                                        </td>
                                        <td class="fw-bold">Rp <fmt:formatNumber value="${o.totalBiaya}" pattern="#,##0" /></td>
                                        <td>
                                            <span class="badge
                                                ${o.statusLaundry.label == 'diterima' ? 'bg-primary' :
                                                  o.statusLaundry.label == 'proses' ? 'bg-warning text-dark' :
                                                  o.statusLaundry.label == 'selesai' ? 'bg-info text-dark' : 'bg-success'}">
                                                ${o.statusLaundry.label}
                                            </span>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <a href="pesanan?aksi=nota&id=${o.idPesanan}" target="_blank" class="btn btn-sm btn-primary" title="Cetak Nota">
                                                <i class="bi bi-receipt"></i>
                                            </a>
                                            <c:if test="${o.statusLaundry.label == 'diterima'}">
                                                <a href="pesanan?aksi=status&id=${o.idPesanan}&status=proses" class="btn btn-sm btn-outline-primary">Proses</a>
                                            </c:if>
                                            <c:if test="${o.statusLaundry.label == 'proses'}">
                                                <a href="pesanan?aksi=status&id=${o.idPesanan}&status=selesai" class="btn btn-sm btn-outline-primary">Selesai</a>
                                            </c:if>
                                            <a href="pesanan?aksi=hapus&id=${o.idPesanan}" class="btn btn-sm btn-danger" onclick="return confirm('Hapus pesanan?')">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty list}">
                                    <tr><td colspan="8" class="text-center text-muted py-4">Belum ada pesanan.</td></tr>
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
const HARGA_KILOAN = 7000;
const HARGA_SATUAN_MAP = {
    'Sprei': 15000,
    'Bed Cover': 25000,
    'Selimut': 20000,
    'Karpet': 30000,
    'Jaket': 18000,
    'Sepatu': 25000
};

function tambahItem() {
    const container = document.getElementById('daftarItem');
    const row = document.createElement('div');
    row.className = 'item-row border rounded p-3 mb-3 bg-white';

    row.innerHTML = `
        <div class="d-flex justify-content-between align-items-center mb-2">
            <span class="fw-semibold small text-muted">Item Layanan</span>
            <button type="button" class="btn btn-sm btn-outline-danger btn-hapus">
                <i class="bi bi-trash"></i> Hapus
            </button>
        </div>
        <div class="row g-2">
            <div class="col-6 col-md-3">
                <label class="form-label small mb-1">Tipe Layanan</label>
                <select name="tipe" class="form-select form-select-sm tipe-select">
                    <option value="kiloan">Kiloan</option>
                    <option value="satuan">Satuan</option>
                </select>
            </div>
            <div class="col-6 col-md-3 field-berat">
                <label class="form-label small mb-1">Berat (kg)</label>
                <input type="number" step="0.1" min="0" name="berat" class="form-control form-control-sm berat-input" placeholder="3.5">
            </div>
            <div class="col-6 col-md-3 d-none field-jenis">
                <label class="form-label small mb-1">Jenis Barang</label>
                <select class="form-select form-select-sm jenis-select">
                    <option value="Sprei">Sprei</option>
                    <option value="Bed Cover">Bed Cover</option>
                    <option value="Selimut">Selimut</option>
                    <option value="Karpet">Karpet</option>
                    <option value="Jaket">Jaket</option>
                    <option value="Sepatu">Sepatu</option>
                    <option value="Lainnya">Lainnya...</option>
                </select>
            </div>
            <div class="col-6 col-md-3 d-none field-jenis-lain">
                <label class="form-label small mb-1">Sebutkan</label>
                <input type="text" class="form-control form-control-sm jenis-lain-input" placeholder="Nama barang">
            </div>
            <div class="col-6 col-md-3 d-none field-jumlah">
                <label class="form-label small mb-1">Jumlah</label>
                <input type="number" min="0" name="jumlah" class="form-control form-control-sm jumlah-input" placeholder="2">
            </div>
            <div class="col-6 col-md-3">
                <label class="form-label small mb-1">Harga Satuan</label>
                <input type="text" class="form-control form-control-sm bg-light harga-display" readonly>
                <input type="number" min="0" class="form-control form-control-sm harga-manual d-none" placeholder="Contoh: 20000">
            </div>
            <div class="col-6 col-md-3">
                <label class="form-label small mb-1">Subtotal</label>
                <input type="text" class="form-control form-control-sm bg-light fw-bold subtotal-display" readonly value="Rp 0">
            </div>
        </div>
        <input type="hidden" name="jenisBarang" class="jenis-hidden" value="">
        <input type="hidden" name="hargaSatuan" class="harga-hidden" value="7000">
    `;

    container.appendChild(row);
    updateRow(row);
}

function updateRow(row) {
    const tipe = row.querySelector('.tipe-select').value;
    const isKiloan = tipe === 'kiloan';
    const jenisSelect = row.querySelector('.jenis-select');
    const jenisLainField = row.querySelector('.field-jenis-lain');
    const inputLain = row.querySelector('.jenis-lain-input');
    const hargaDisplay = row.querySelector('.harga-display');
    const hargaManual = row.querySelector('.harga-manual');
    const jenisHidden = row.querySelector('.jenis-hidden');

    row.querySelector('.field-berat').classList.toggle('d-none', !isKiloan);
    row.querySelector('.field-jenis').classList.toggle('d-none', isKiloan);
    row.querySelector('.field-jumlah').classList.toggle('d-none', isKiloan);

    let hargaSatuan = 0;
    if (isKiloan) {
        jenisLainField.classList.add('d-none');
        hargaDisplay.classList.remove('d-none');
        hargaManual.classList.add('d-none');
        hargaSatuan = HARGA_KILOAN;
        hargaDisplay.value = 'Rp 7.000 / kg';
        jenisHidden.value = '';
    } else {
        const jenis = jenisSelect.value;
        if (jenis === 'Lainnya') {
            jenisLainField.classList.remove('d-none');
            hargaDisplay.classList.add('d-none');
            hargaManual.classList.remove('d-none');
            hargaSatuan = parseFloat(hargaManual.value) || 0;
            jenisHidden.value = inputLain.value || '';
        } else {
            jenisLainField.classList.add('d-none');
            hargaDisplay.classList.remove('d-none');
            hargaManual.classList.add('d-none');
            hargaSatuan = HARGA_SATUAN_MAP[jenis] || 0;
            hargaDisplay.value = 'Rp ' + hargaSatuan.toLocaleString('id-ID') + ' / item';
            jenisHidden.value = jenis;
        }
    }

    row.querySelector('.harga-hidden').value = hargaSatuan;

    let qty = 0;
    if (isKiloan) {
        qty = parseFloat(row.querySelector('.berat-input').value) || 0;
    } else {
        qty = parseInt(row.querySelector('.jumlah-input').value) || 0;
    }
    const subtotal = qty * hargaSatuan;
    row.querySelector('.subtotal-display').value = 'Rp ' + subtotal.toLocaleString('id-ID');

    hitungTotal();
}

function hitungTotal() {
    let total = 0;
    document.querySelectorAll('.item-row').forEach(row => {
        const tipe = row.querySelector('.tipe-select').value;
        let hargaSatuan = parseFloat(row.querySelector('.harga-hidden').value) || 0;
        let qty = 0;
        if (tipe === 'kiloan') {
            qty = parseFloat(row.querySelector('.berat-input').value) || 0;
        } else {
            qty = parseInt(row.querySelector('.jumlah-input').value) || 0;
        }
        total += qty * hargaSatuan;
    });
    document.getElementById('totalHarga').textContent = 'Rp ' + total.toLocaleString('id-ID');
}

document.getElementById('daftarItem').addEventListener('input', function (e) {
    const row = e.target.closest('.item-row');
    if (!row) return;
    if (e.target.matches('.berat-input, .jumlah-input, .harga-manual, .jenis-lain-input')) {
        updateRow(row);
    }
});

document.getElementById('daftarItem').addEventListener('change', function (e) {
    const row = e.target.closest('.item-row');
    if (!row) return;
    if (e.target.matches('.tipe-select, .jenis-select')) {
        updateRow(row);
    }
});

document.getElementById('daftarItem').addEventListener('click', function (e) {
    const btn = e.target.closest('.btn-hapus');
    if (btn) {
        btn.closest('.item-row').remove();
        hitungTotal();
    }
});

document.addEventListener('DOMContentLoaded', tambahItem);
</script>
</body>
</html>