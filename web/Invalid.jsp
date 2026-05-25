<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Invalid Code</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .error-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            text-align: center;
            animation: fadeIn 0.6s ease-in-out;
        }

        .error-icon {
            font-size: 60px;
            color: #dc3545;
        }

        .btn-login {
            background: #667eea;
            color: #fff;
            border-radius: 50px;
            padding: 10px 30px;
            transition: 0.3s;
        }

        .btn-login:hover {
            background: #5643d6;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="error-card">
    <div class="error-icon">
        ?
    </div>
    <h3 class="mt-3 text-danger">Invalid User</h3>
    <p class="text-muted">Your session has expired or the code entered is incorrect.</p>

    <a href="index.html" class="btn btn-login mt-3">
        Login Again
    </a>
</div>

</body>
</html>