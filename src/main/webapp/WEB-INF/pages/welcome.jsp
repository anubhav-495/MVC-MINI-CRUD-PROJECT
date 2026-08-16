<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1 style="color: red;" align="center">SPRING BOOT MVC MINI
		PROJECT</h1>
	<h1 style="text-align: center;">
		<a href="report"> SHOW DOCTOR REPORT <img src="image/report.png" />
		</a>
	</h1>
</body>
</html> --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Report Management</title>
    
    <style>
        /* Import a clean, modern font */
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap');

        /* MATTE DARK THEME VARIABLES */
        :root {
            --bg-color: #0f0f13;       /* Deepest matte background */
            --card-bg: #1c1c21;        /* Soft charcoal for cards */
            --primary: #6366f1;        /* Muted Indigo */
            --primary-hover: #4f46e5;
            --text-main: #f1f5f9;      /* Off-white for crisp reading */
            --text-muted: #94a3b8;      /* Dimmed text */
            --border-color: #2d2d35;   /* Barely visible borders */
            --accent-glow: rgba(99, 102, 241, 0.05); /* Very faint background glow */
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background-color: var(--bg-color);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            overflow: hidden;
            color: var(--text-main);
        }

        .container {
            position: relative;
            padding: 20px;
        }

        /* Ambient Matte Glows (replaces the bright glass rings) */
        .ring {
            position: absolute;
            border-radius: 50%;
            z-index: -1;
            filter: blur(60px);
        }
        .ring-1 { 
            width: 400px; height: 400px; 
            top: -100px; left: -100px; 
            background: var(--primary);
            opacity: 0.07;
        }
        .ring-2 { 
            width: 500px; height: 500px; 
            bottom: -150px; right: -150px; 
            background: #8b5cf6; /* Muted purple */
            opacity: 0.05;
        }

        /* Flat Matte Card */
        .card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            width: 100%;
            max-width: 480px;
            border-radius: 24px;
            padding: 50px 40px;
            text-align: center;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4); /* Deep, soft shadow instead of light shadow */
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        /* Stylized Matte Icon Box */
        .icon-wrapper {
            width: 80px;
            height: 80px;
            margin: 0 auto 24px;
            background: #2a2a32; /* Flat dark gray */
            border: 1px solid var(--border-color);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            transform: rotate(-10deg);
        }

        .icon-wrapper svg {
            width: 40px;
            height: 40px;
            transform: rotate(10deg); /* Counter-rotate */
        }

        /* Flat Tech Badge */
        .badge {
            display: inline-block;
            background: rgba(99, 102, 241, 0.1); /* Transparent primary */
            color: var(--primary);
            border: 1px solid rgba(99, 102, 241, 0.2);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 6px 16px;
            border-radius: 20px;
            margin-bottom: 20px;
        }

        h1 {
            color: var(--text-main);
            font-size: 32px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        p {
            color: var(--text-muted);
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 35px;
        }

        /* Solid Matte Button */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            background: var(--primary);
            color: white;
            text-decoration: none;
            padding: 18px 40px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 12px;
            transition: all 0.2s ease;
            width: 100%;
            border: none;
        }

        /* Removed the glossy shine effect for a true matte finish */
        .btn:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        .btn svg {
            width: 20px;
            height: 20px;
            transition: transform 0.3s ease;
        }

        .btn:hover svg {
            transform: translateX(5px);
        }

        .footer {
            margin-top: 32px;
            color: #52525b;
            font-size: 13px;
            font-weight: 600;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Extremely subtle, dark ambient glows -->
    <div class="ring ring-1"></div>
    <div class="ring ring-2"></div>

    <div class="card">
        
        <div class="icon-wrapper">
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
            </svg>
        </div>

        <div class="badge">Spring Boot MVC</div>

        <h1>Doctor Report<br>Management</h1>
        
        <p>Access, review, and manage patient clinical records and diagnostics securely.</p>

        <a href="page_report" class="btn">
            View Reports
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14 5l7 7m0 0l-7 7m7-7H3"></path>
            </svg>
        </a>

        <div class="footer">
            v1.0 &bull; Enterprise Healthcare System
        </div>

    </div>
</div>

</body>
</html>