<?php
require_once 'includes/header.php';
require_once 'includes/navbar.php';
require_once 'send_otp_mail.php';

if (is_logged_in()) {
    redirect('index.php');
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email']);
    $password = $_POST['password'];

    if (empty($email) || empty($password)) {
        $error = 'Please enter both email and password.';
    } else {
        $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows === 1) {
            $user = $result->fetch_assoc();

            if (password_verify($password, $user['password'])) {
                $otp = rand(100000, 999999);
                $expiry = date('Y-m-d H:i:s', time() + 300); // 5 min expiry

                // Update OTP and expiry in database
                $update = $conn->prepare("UPDATE users SET otp = ?, otp_expiry = ? WHERE id = ?");
                $update->bind_param("ssi", $otp, $expiry, $user['id']);
                $update->execute();

                // Send OTP via email
                if (sendOtpEmail($user['email'], $otp)) {
                    $_SESSION['otp_user_id'] = $user['id']; // Store user ID for OTP verification
                    redirect('verify-otp.php');
                } else {
                    $error = 'Failed to send OTP. Please try again later.';
                }
            } else {
                $error = 'Invalid password.';
            }
        } else {
            $error = 'Email not found.';
        }
    }
}
?>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center mb-4">Login</h2>
            <?php if (!empty($error)) echo display_error($error); ?>
            <?php if (isset($_SESSION['success_message'])): ?>
                <div class="alert alert-success">
                    <?= $_SESSION['success_message']; unset($_SESSION['success_message']); ?>
                </div>
            <?php endif; ?>
            <form method="POST">
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-control" name="email" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" name="password" required>
                </div>
                <div class="mb-3 text-end">
                    <a href="forgot-password.php">Forgot Password?</a>
                </div>
                <button type="submit" class="btn btn-primary w-100">Login</button>
            </form>
        </div>
    </div>
</div>

<?php require_once 'includes/footer.php'; ?>
