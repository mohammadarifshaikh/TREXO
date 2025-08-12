<?php
require_once 'includes/header.php';
require_once 'includes/navbar.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $enteredOtp = trim($_POST['otp']);

    if (isset($_SESSION['otp_user_id'])) {
        $userId = $_SESSION['otp_user_id'];

        $stmt = $conn->prepare("SELECT * FROM users WHERE id = ?");
        $stmt->bind_param("i", $userId);
        $stmt->execute();
        $result = $stmt->get_result();
        $user = $result->fetch_assoc();

        if (
            $user &&
            $user['otp'] == $enteredOtp &&
            strtotime($user['otp_expiry']) >= time()
        ) {
            // OTP verified - clear from DB
            $clearOtp = $conn->prepare("UPDATE users SET otp = NULL, otp_expiry = NULL WHERE id = ?");
            $clearOtp->bind_param("i", $user['id']);
            $clearOtp->execute();

            unset($_SESSION['otp_user_id']);

            // Check if this is a password reset
            if (isset($_SESSION['reset_password'])) {
                $_SESSION['reset_user_id'] = $user['id'];
                unset($_SESSION['reset_password']); // clear flag
                redirect('reset-password.php');
            }

            // Regular login
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['username'] = $user['username'];
            $_SESSION['user_type'] = $user['user_type'];
            $_SESSION['success_message'] = 'Login successful. Welcome back, ' . $user['username'] . '!';

            redirect($user['user_type'] === 'admin' ? 'admin/index.php' : 'index.php');
        } else {
            $error = 'Incorrect or expired OTP.';
        }
    } else {
        $error = 'Session expired. Please login again.';
    }
}
?>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center mb-4">Verify OTP</h2>

            <?php if (!empty($error)) echo display_error($error); ?>

            <form method="POST">
                <div class="mb-3">
                    <label class="form-label">Enter OTP</label>
                    <input type="text" name="otp" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-success w-100">Verify</button>
            </form>
        </div>
    </div>
</div>

<?php require_once 'includes/footer.php'; ?>
