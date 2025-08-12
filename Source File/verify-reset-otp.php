<?php
require_once 'includes/header.php';
require_once 'includes/navbar.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $otp = trim($_POST['otp']);

    if (isset($_SESSION['reset_user_id'])) {
        $userId = $_SESSION['reset_user_id'];

        $stmt = $conn->prepare("SELECT * FROM users WHERE id = ?");
        $stmt->bind_param("i", $userId);
        $stmt->execute();
        $result = $stmt->get_result();
        $user = $result->fetch_assoc();

        if ($user && $user['otp'] == $otp && strtotime($user['otp_expiry']) >= time()) {
            // Valid OTP
            $_SESSION['reset_verified'] = true;
            redirect('reset-password.php');
        } else {
            $error = 'Invalid or expired OTP.';
        }
    } else {
        $error = 'Session expired. Please start over.';
    }
}
?>

<!-- Form -->
<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center">Verify OTP</h2>
            <?php if (!empty($error)) echo display_error($error); ?>
            <form method="POST">
                <div class="mb-3">
                    <label>Enter OTP</label>
                    <input type="text" name="otp" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-success w-100">Verify</button>
            </form>
        </div>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
