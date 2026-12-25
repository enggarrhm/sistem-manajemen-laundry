package model;

public class Kasir {
    private String idKasir;
    private String username;
    private String password;

    public Kasir() {}

    public Kasir(String idKasir, String username, String password) {
        this.idKasir = idKasir;
        this.username = username;
        this.password = password;
    }

    public boolean login(String u, String p) {
        return username != null && password != null && username.equals(u) && password.equals(p);
    }

    public String getInitial() {
        if (username == null || username.isEmpty()) return "?";
        return username.substring(0, 1).toUpperCase();
    }

    public String getIdKasir() { return idKasir; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public void setPassword(String password) { this.password = password; }
}
