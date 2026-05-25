<%
    session.invalidate();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Logged Out</title>
    
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        body {
            background: linear-gradient(135deg, #0d6efd, #6610f2);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .logout-card {
            max-width: 450px;
            width: 100%;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            animation: fadeIn 0.8s ease-in-out;
        }

        .logout-icon {
            font-size: 60px;
            color: #0d6efd;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .btn-custom {
            border-radius: 50px;
            padding: 8px 25px;
        }
    </style>
</head>

<body>

<div class="card logout-card text-center p-4 bg-white">
    
    <div class="card-body">
        
        <div class="logout-icon mb-3">
            ?
        </div>
        
        <h3 class="fw-bold mb-2">You Have Been Logged Out</h3>
        
        <p class="text-muted mb-4">
            Thank You For using Skyline CRM 
        </p>
        
        <a href="index.html" class="btn btn-primary btn-custom me-2">
            Login Again
        </a>
        
 
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>