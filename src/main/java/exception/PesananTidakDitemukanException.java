package exception;

public class PesananTidakDitemukanException extends RuntimeException {
    public PesananTidakDitemukanException(String idPesanan) {
        super(idPesanan);
    }

    @Override
    public String getMessage() {
        return "Pesanan tidak ditemukan: " + super.getMessage();
    }
}
