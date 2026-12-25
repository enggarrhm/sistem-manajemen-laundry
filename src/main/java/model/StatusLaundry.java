package model;

public enum StatusLaundry {
    DITERIMA("diterima"),
    PROSES("proses"),
    SELESAI("selesai"),
    DIAMBIL("diambil");

    private final String label;

    StatusLaundry(String label) { this.label = label; }
    public String getLabel() { return label; }

    public static StatusLaundry fromString(String s) {
        for (StatusLaundry st : values())
            if (st.label.equalsIgnoreCase(s)) return st;
        return DITERIMA;
    }
}