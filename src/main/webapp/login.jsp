<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <%@ include file="/WEB-INF/fragments/head.jspf" %>
    <title>Login - RETVELVET LAUNDRY</title>
</head>
<body class="login-page">
    <div class="login-card">
        <div class="login-title">RETVELVET LAUNDRY</div>
        <p class="login-subtitle">Silakan masukkan username dan password Anda.</p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger py-2 small">
                <i class="bi bi-exclamation-circle me-1"></i> <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form method="post" action="login">
            <div class="mb-3">
                <label class="form-label fw-semibold small">Username</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person"></i></span>
                    <input type="text" name="username" class="form-control with-icon" placeholder="Masukkan username" required autocomplete="off">
                </div>
            </div>
            <div class="mb-4">
                <label class="form-label fw-semibold small">Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" name="password" id="password" class="form-control with-icon" placeholder="Masukkan password" required>
                    <button type="button" class="btn btn-outline-secondary" onclick="togglePassword()">
                        <i class="bi bi-eye" id="pwIcon"></i>
                    </button>
                </div>
            </div>
            <button type="submit" class="btn btn-primary btn-login w-100">
                <i class="bi bi-box-arrow-in-right me-1"></i> Log In
            </button>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function togglePassword() {
            var f = document.getElementById('password');
            var i = document.getElementById('pwIcon');
            if (f.type === 'password') { f.type = 'text'; i.className = 'bi bi-eye-slash'; }
            else { f.type = 'password'; i.className = 'bi bi-eye'; }
        }
    </script>
</body>
</html>