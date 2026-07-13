<?php
require_once '../includes/auth.php';
require_once '../config/database.php';

$error = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = $_POST['email'];
    $password = $_POST['password'];

    $stmt = $pdo->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user'] = [
            'id' => $user['id'],
            'name' => $user['name'],
            'email' => $user['email'],
            'role' => $user['role']
        ];

        header('Location: ../index.php');
        exit;
    } else {
        $error = "Email ou mot de passe incorrect.";
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - CARTHA CARS</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Space+Mono:wght@400;700&family=Rajdhani:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --bg: #08080b;
            --panel: #0e0e12;
            --line: rgba(255,255,255,.10);
            --muted: rgba(255,255,255,.48);
            --accent: #ff4b2b;
            --accent2: #ff6b35;
        }

        body {
            min-height: 100vh;
            background:
                linear-gradient(to right, rgba(8,8,11,.92), rgba(8,8,11,.72)),
                url("../assets/images/carthacars.jpg") center/cover no-repeat;
            color: #fff;
            font-family: 'Rajdhani', sans-serif;
            display: grid;
            place-items: center;
            padding: 28px;
        }

        .auth-shell {
            width: min(100%, 460px);
            background: rgba(14,14,18,.94);
            border: 1px solid var(--line);
            border-top: 2px solid var(--accent);
            padding: 38px 34px 32px;
            box-shadow: 0 24px 80px rgba(0,0,0,.5);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 30px;
            text-decoration: none;
            color: #fff;
        }

        .brand img {
            width: 42px;
            height: 42px;
            object-fit: cover;
            border: 1px solid var(--line);
        }

        .brand span {
            font-family: 'Bebas Neue', cursive;
            font-size: 24px;
            letter-spacing: .16em;
        }

        .eyebrow {
            font-family: 'Space Mono', monospace;
            font-size: 9px;
            letter-spacing: .32em;
            text-transform: uppercase;
            color: var(--accent2);
            margin-bottom: 8px;
        }

        h1 {
            font-family: 'Bebas Neue', cursive;
            font-size: clamp(42px, 8vw, 58px);
            letter-spacing: .06em;
            line-height: .9;
            margin-bottom: 8px;
        }

        .sub {
            color: var(--muted);
            font-size: 16px;
            margin-bottom: 28px;
        }

        .error {
            border: 1px solid rgba(255,75,43,.45);
            background: rgba(255,75,43,.08);
            color: #ffb3a8;
            padding: 12px 14px;
            margin-bottom: 18px;
            font-size: 15px;
        }

        .field { margin-bottom: 18px; }

        label {
            display: block;
            font-family: 'Space Mono', monospace;
            font-size: 8px;
            letter-spacing: .28em;
            text-transform: uppercase;
            color: rgba(255,255,255,.38);
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            height: 48px;
            background: rgba(255,255,255,.045);
            border: 1px solid rgba(255,255,255,.13);
            color: #fff;
            padding: 0 14px;
            font-family: 'Rajdhani', sans-serif;
            font-size: 18px;
            outline: none;
            transition: border-color .25s, background .25s;
        }

        input:focus {
            border-color: var(--accent2);
            background: rgba(255,107,53,.06);
        }

        .submit {
            width: 100%;
            margin-top: 8px;
            border: none;
            background: var(--accent);
            color: #fff;
            padding: 15px 18px;
            font-family: 'Space Mono', monospace;
            font-size: 10px;
            letter-spacing: .22em;
            text-transform: uppercase;
            cursor: pointer;
            transition: filter .2s, transform .2s;
            clip-path: polygon(0 0, calc(100% - 9px) 0, 100% 9px, 100% 100%, 9px 100%, 0 calc(100% - 9px));
        }

        .submit:hover {
            filter: brightness(1.15);
            transform: translateY(-1px);
        }

        .footer-link {
            margin-top: 22px;
            color: var(--muted);
            font-size: 16px;
        }

        .footer-link a,
        .back-link {
            color: var(--accent2);
            text-decoration: none;
            font-family: 'Space Mono', monospace;
            font-size: 11px;
            letter-spacing: .08em;
            text-transform: uppercase;
        }

        .back-link {
            display: inline-block;
            margin-top: 24px;
            color: rgba(255,255,255,.45);
        }

        .back-link:hover,
        .footer-link a:hover { color: #fff; }

        @media (max-width: 520px) {
            body { padding: 18px; }
            .auth-shell { padding: 30px 22px 26px; }
        }
    </style>
</head>
<body>
    <main class="auth-shell">
        <a class="brand" href="../index.php">
            <img src="../assets/images/carthacars.jpg" alt="CARTHA CARS">
            <span>CARTHA CARS</span>
        </a>

        <div class="eyebrow">Espace client</div>
        <h1>Connexion</h1>
        <p class="sub">Accédez à votre compte pour gérer vos réservations et achats.</p>

        <?php if ($error): ?>
            <p class="error"><?= htmlspecialchars($error) ?></p>
        <?php endif; ?>

        <form method="POST">
            <div class="field">
                <label for="email">Email</label>
                <input id="email" type="email" name="email" required autocomplete="email">
            </div>

            <div class="field">
                <label for="password">Mot de passe</label>
                <input id="password" type="password" name="password" required autocomplete="current-password">
            </div>

            <button class="submit" type="submit">Se connecter</button>
        </form>

        <p class="footer-link">Pas encore de compte ? <a href="register.php">S'inscrire</a></p>
        <a class="back-link" href="../index.php">← Retour au site</a>
    </main>
</body>
</html>
