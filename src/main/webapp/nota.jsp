<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<html>
<head>
    <meta charset="UTF-8">
    <title>Nota Terima ${pesanan.idPesanan}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body onload="window.print()">
<div class="nota">
    <h2>RETVELVET LAUNDRY</h2>
    <p class="subjudul">
        Jl. Grendeng No. 10, Purwokerto<br>
        Telp. 021789365924<br>
        email: retvelvetlaundry@gmail.com
    </p>
    <hr>

    <fmt:parseDate value="${pesanan.tanggalMasuk}" pattern="yyyy-MM-dd" var="tglMasuk" />
    <fmt:parseDate value="${pesanan.estimasiSelesai}" pattern="yyyy-MM-dd" var="tglEstimasi" />

    <table class="info">
        <tr><td>No. Nota</td><td>:</td><td>${pesanan.idPesanan}</td></tr>
        <tr><td>Tanggal Masuk</td><td>:</td><td><fmt:formatDate value="${tglMasuk}" pattern="dd-MM-yyyy" /></td></tr>
        <tr><td>Pelanggan</td><td>:</td><td>${pesanan.namaPelangganDisplay}</td></tr>
        <tr><td>No. HP</td><td>:</td><td>${not empty pelanggan ? pelanggan.noHP : '-'}</td></tr>
        <tr><td>Estimasi Selesai</td><td>:</td><td><fmt:formatDate value="${tglEstimasi}" pattern="dd-MM-yyyy" /></td></tr>
    </table>

    <hr>

    <c:forEach var="l" items="${pesanan.daftarPaket}">
        <div class="item-row">
            <div class="item-name">
                <c:choose>
                    <c:when test="${l.tipe == 'kiloan'}">Kiloan ${l.detail}</c:when>
                    <c:otherwise>${l.jenisBarang} (${l.jumlah}x)</c:otherwise>
                </c:choose>
            </div>
            <div class="item-price">
                <fmt:formatNumber value="${l.totalHarga}" pattern="#,##0" />
            </div>
        </div>
    </c:forEach>

    <hr>

    <table class="total">
        <tr>
            <td><b>TOTAL</b></td>
            <td style="text-align:right;"><b><fmt:formatNumber value="${pesanan.totalBiaya}" pattern="#,##0" /></b></td>
        </tr>
        <tr>
            <td>Status</td>
            <td style="text-align:right;">
                ${pesanan.lunas ? 'LUNAS' : 'BELUM BAYAR'}
            </td>
        </tr>
    </table>

    <hr>
    <div class="footer">
        <p>Simpan nota ini sebagai bukti pengambilan.</p>
        <p>Pembayaran dilakukan saat pengambilan.</p>
    </div>
</div>
</body>
</html>