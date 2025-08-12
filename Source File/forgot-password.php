<?php
require_once 'includes/header.php';
require_once 'includes/navbar.php';
require_once 'send_otp_mail.php';

$error = '';
$success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email']);

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'Please enter a valid email address.';
    } else {
        $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows === 1) {
            $user = $result->fetch_assoc();
            $otp = rand(100000, 999999);
            $expiry = date('Y-m-d H:i:s', time() + 300);

            $update = $conn->prepare("UPDATE users SET otp = ?, otp_expiry = ? WHERE id = ?");
            $update->bind_param("ssi", $otp, $expiry, $user['id']);
            $update->execute();

            if (sendOtpEmail($email, $otp)) {
                $_SESSION['reset_user_id'] = $user['id'];
                redirect('verify-reset-otp.php');
            } else {
                $error = 'Failed to send OTP. Please try again.';
            }
        } else {
            $error = 'No account found with that email.';
        }
    }
}
?>

<!-- Form -->
<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center">Forgot Password</h2>
            <?php if (!empty($error)) echo display_error($error); ?>
            <form method="POST">
                <div class="mb-3">
                    <label>Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Send OTP</button>
            </form>
        </div>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
