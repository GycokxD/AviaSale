<#macro layout title="" active="">
    <#import "/spring.ftl" as spring>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} - AviaSale</title>
    <meta name="_csrf" content="${_csrf.token}">
    <meta name="_csrf_header" content="${_csrf.headerName}">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        .form-input {
            display: block;
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ced4da;
            border-radius: 0.25rem;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }
        .form-input:focus {
            border-color: #86b7fe;
            outline: 0;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
        .nav-link {
            text-decoration: none;
        }
        .nav-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<header class="bg-primary text-white p-4 shadow">
    <div class="container d-flex justify-content-between align-items-center">
        <a href="/" class="text-white text-decoration-none fs-3 fw-bold">AviaSale</a>
        <nav class="d-flex gap-4">
            <a href="/" class="nav-link text-white">Home</a>
            <#if SPRING_SECURITY_CONTEX??>
                <a href="/company" class="nav-link text-white">Company</a>
            </#if>
            <#if SPRING_SECURITY_CONTEXT??>
                <a href="/profile" class="nav-link text-white">Profile</a>
                <a href="/logout" class="nav-link text-white">Logout</a>
            <#else>
                <a href="/login" class="nav-link text-white">Login</a>
                <a href="/register" class="nav-link text-white">Register</a>
            </#if>
        </nav>
    </div>
</header>

<main class="container py-5 flex-grow-1">
    <#nested>
</main>

<footer class="bg-dark text-white p-4">
    <div class="container text-center">
        <p>&copy; 2025 AviaSale. All rights reserved.</p>
        <p class="mt-2">
            <a href="#" class="text-white nav-link">About</a>
            <a href="#" class="text-white nav-link">Contact</a>
            <a href="#" class="text-white nav-link">Terms of Service</a>
        </p>
    </div>
</footer>
</body>
</html>
</#macro>