<?php
require_once 'includes/header.php';
require_once 'includes/navbar.php';

$error = '';
$success = '';

if (!isset($_SESSION['reset_verified']) || !isset($_SESSION['reset_user_id'])) {
    redirect('login.php');
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $password = $_POST['password'];
    $confirm = $_POST['confirm_password'];

    if (strlen($password) < 6 || !preg_match('/[A-Z]/', $password) || 
        !preg_match('/[a-z]/', $password) || !preg_match('/[0-9]/', $password) || 
        !preg_match('/[^a-zA-Z0-9]/', $password)) {
        $error = 'Password must be at least 6 characters and include uppercase, lowercase, number, and symbol.';
    } elseif ($password !== $confirm) {
        $error = 'Passwords do not match.';
    } else {
        $hashed = password_hash($password, PASSWORD_DEFAULT);
        $stmt = $conn->prepare("UPDATE users SET password = ?, otp = NULL, otp_expiry = NULL WHERE id = ?");
        $stmt->bind_param("si", $hashed, $_SESSION['reset_user_id']);
        if ($stmt->execute()) {
            unset($_SESSION['reset_user_id'], $_SESSION['reset_verified']);
            $_SESSION['success_message'] = 'Password reset successful. Please login.';
            redirect('login.php');
        } else {
            $error = 'Failed to reset password. Try again.';
        }
    }
}
?>

<!-- Form -->
<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center">Reset Password</h2>
            <?php if (!empty($error)) echo display_error($error); ?>
            <form method="POST">
                <div class="mb-3">
                    <label>New Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label>Confirm Password</label>
                    <input type="password" name="confirm_password" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Reset Password</button>
            </form>
        </div>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
