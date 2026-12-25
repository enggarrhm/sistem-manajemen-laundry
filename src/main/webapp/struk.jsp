<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="id_ID" />
<html>
<head>
    <meta charset="UTF-8">
    <title>Struk Pembayaran ${pesanan.idPesanan}</title>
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

    <fmt:parseDate value="${pembayaran.tanggalBayar}" pattern="yyyy-MM-dd" var="tglBayar" />

    <table class="info">
        <tr><td>No. Nota</td><td>:</td><td>${pesanan.idPesanan}</td></tr>
        <tr><td>Tanggal Bayar</td><td>:</td><td><fmt:formatDate value="${tglBayar}" pattern="dd-MM-yyyy" /></td></tr>
        <tr><td>Pelanggan</td><td>:</td><td>${pesanan.namaPelangganDisplay}</td></tr>
        <tr><td>Kasir</td><td>:</td><td>${sessionScope.kasir.username}</td></tr>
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
            <td>Total</td>
            <td style="text-align:right;"><fmt:formatNumber value="${pesanan.totalBiaya}" pattern="#,##0" /></td>
        </tr>
        <tr>
            <td>Metode</td>
            <td style="text-align:right;">${pembayaran.metode.namaMetode}</td>
        </tr>
        <tr>
            <td>Bayar</td>
            <td style="text-align:right;"><fmt:formatNumber value="${pembayaran.jumlahBayar}" pattern="#,##0" /></td>
        </tr>
        <tr>
            <td>Kembalian</td>
            <td style="text-align:right;">
                <fmt:formatNumber value="${pembayaran.jumlahBayar - pesanan.totalBiaya}" pattern="#,##0" />
            </td>
        </tr>
    </table>

    <hr>
    <div class="footer">
        <p>*** LUNAS ***</p>
        <p>Terima kasih atas<br>kunjungan Anda!</p>
    </div>
</div>
</body>
</html>
