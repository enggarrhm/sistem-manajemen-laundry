package exception;

public class PembayaranTidakValidException extends RuntimeException {
    public PembayaranTidakValidException(String msg) {
        super(msg);
    }

    @Override
    public String getMessage() {
        return "Pembayaran tidak valid: " + super.getMessage();
    }
}
