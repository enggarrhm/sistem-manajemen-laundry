package exception;

public class InputTidakValidException extends RuntimeException {
    public InputTidakValidException(String msg) { super(msg); }
    @Override public String getMessage() { return "Input tidak valid: " + super.getMessage(); }
}