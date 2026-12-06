
<?php
require_once __DIR__ . '/auth.php';

$role = $_GET['role'] ?? 'mahasiswa';

$roles = [
    'mahasiswa' => 'Mahasiswa',
    'aslab' => 'Asisten Laboratorium',
    'se' => 'Student Employment'
];

if (!array_key_exists($role, $roles)) {
    $role = 'mahasiswa';
}

$roleName = $roles[$role];
$flash = take_flash();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | IndLab+</title>
    <link rel="stylesheet" href="login.css">
    <link rel="stylesheet" href="dashboard.css">
</head>

<body>

<div class="page-container">

    <!-- Dekorasi background -->
    <div class="orange-circle"></div>
    <div class="yellow-circle"></div>

    <!-- Header -->
    <header class="header">

        <div class="header-logos">
            <img src="assets/logo-industri.png" alt="Logo Teknik Industri">
            <img src="assets/logo-uny.png" alt="Logo UNY">
        </div>

        <div class="header-text">
            <p>Industrial Engineering Laboratory</p>
            <strong>Universitas Negeri Yogyakarta</strong>
        </div>

    </header>

    <main class="main-content">

        <!-- Bagian kiri -->
        <section class="left-section">

            <div class="brand">
                <h1>IndLab<span>+</span></h1>

                <p>
                    Little Tools,<br>
                    Big Ideas
                </p>
            </div>

            <!-- Ilustrasi wajah -->
            <div class="face">

                <div class="eye eye-left">
                    <div class="pupil"></div>
                </div>

                <div class="eye eye-right">
                    <div class="pupil"></div>
                </div>

                <div class="mouth"></div>

            </div>

        </section>

        <!-- Bagian kanan -->
        <section class="right-section">

            <img
                src="assets/maskot-header.png"
                alt="Maskot IndLab"
                class="top-mascot"
            >

            <div class="login-card">

                <div class="card-content">

                    <h2>Welcome Back!</h2>

                    <p class="description">
                        Please enter your details to sign in to your account
                    </p>

                    <?php if ($flash): ?>
                        <div class="notice notice-<?= e($flash['type']) ?>"><?= e($flash['message']) ?></div>
                    <?php endif; ?>

                    <form action="proses_login.php" method="POST">
                        <?= csrf_input() ?>

                        <input
                            type="hidden"
                            name="role"
                            value="<?php echo htmlspecialchars($role); ?>"
                        >

                        <div class="form-group">
                            <label for="email">Email</label>

                            <input
                                type="email"
                                id="email"
                                name="email"
                                placeholder="Enter your email"
                                required
                            >
                        </div>

                        <div class="form-group">
                            <label for="password">Password</label>

                            <input
                                type="password"
                                id="password"
                                name="password"
                                placeholder="Enter your password"
                                required
                            >
                        </div>

                        <button type="submit" class="login-button">
                            Login
                        </button>

                    </form>

                    <?php if ($role === 'mahasiswa'): ?>
                        <div class="signup-text">
                            <span>Belum punya akun Mahasiswa?</span>
                            <a href="register.php">Daftar</a>
                        </div>
                    <?php else: ?>
                        <div class="signup-text">
                            <span>Akun staf dibuat oleh Student Employment.</span>
                            <a href="index.html">Ganti role</a>
                        </div>
                    <?php endif; ?>

                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
