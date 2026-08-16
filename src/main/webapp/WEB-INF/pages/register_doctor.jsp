<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1 style="color: red;text-align: center;">DOCTOR REGISTRATION PAGE </h1>

	<frm:form modelAttribute="doc">
		<table  border="1" bgcolor="cyan" align="center">
			<tr>
				<td>DOCTOR NAME::</td>
				<td><frm:input path="docName" /></td>
			</tr>

			<tr>
				<td>HOSPITAL ADDRESS::</td>
				<td><frm:input path="hospAddress" /></td>
			</tr>
			<tr>
				<td>DOCTOR FEE::</td>
				<td><frm:input path="fee" /></td>
			</tr>
			<tr>
				<td><input type="submit"  value="REGISTER"></td>
				<td><input type="reset" value="cancel"></td>
			</tr>



		</table>


	</frm:form>
</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Registration</title>
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap');

        /* MATTE DARK THEME VARIABLES */
        :root {
            --bg-color: #0f0f13;       /* Deepest matte background */
            --card-bg: #1c1c21;        /* Soft charcoal for cards */
            --primary: #6366f1;        /* Muted Indigo */
            --primary-hover: #4f46e5;
            --text-main: #f1f5f9;      /* Off-white for crisp reading */
            --text-muted: #94a3b8;      /* Dimmed text for labels */
            --border-color: #2d2d35;   /* Barely visible borders */
            --input-bg: #141418;       /* Darker inset for input fields */
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-main);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        /* --- Main Form Card --- */
        .form-container {
            background: var(--card-bg);
            width: 100%;
            max-width: 500px;
            border-radius: 16px; /* Matte-style rounded corners */
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.4); /* Deep, soft dark shadow */
            border: 1px solid var(--border-color);
            overflow: hidden;
        }

        /* --- Header Section --- */
        .form-header {
            background-color: rgba(0, 0, 0, 0.15); /* Slightly darker header area */
            padding: 30px 40px;
            text-align: center;
            border-bottom: 1px solid var(--border-color);
        }

        .icon-wrapper {
            background-color: #2a2a32; /* Flat dark gray */
            color: var(--primary);
            width: 60px;
            height: 60px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            border: 1px solid var(--border-color);
        }

        .form-header h2 {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .form-header p {
            color: var(--text-muted);
            font-size: 14px;
        }

        /* --- Form Body --- */
        .form-body {
            padding: 40px;
        }

        .input-group {
            margin-bottom: 24px;
        }

        .input-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Matte Input Styling */
        .form-control {
            width: 100%;
            padding: 14px 16px;
            font-size: 15px;
            color: var(--text-main);
            background-color: var(--input-bg);
            border: 1px solid var(--border-color);
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.15); /* Subtle glowing focus ring */
        }

        .form-control::placeholder {
            color: #52525b; /* Darker placeholder for dark mode */
        }

        /* --- Button Layout --- */
        .form-actions {
            display: flex;
            gap: 16px;
            margin-top: 32px;
        }

        .btn {
            flex: 1;
            padding: 14px 20px;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            border: none;
            transition: all 0.2s ease;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
            transform: translateY(-2px);
        }

        .btn-secondary {
            background-color: #2a2a32; /* Matte dark button */
            color: var(--text-main);
            border: 1px solid var(--border-color);
        }

        .btn-secondary:hover {
            background-color: #33333d;
        }
        
        .back-link {
            display: block;
            text-align: center;
            margin-top: 24px;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.2s;
        }
        
        .back-link:hover {
            color: var(--text-main); /* Brightens on hover */
        }
    </style>
</head>
<body>

<div class="form-container">
    
    <div class="form-header">
        <div class="icon-wrapper">
            <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z"></path>
            </svg>
        </div>
        <h2>Doctor Registration</h2>
        <p>Onboard a new physician to the hospital roster.</p>
    </div>

    <div class="form-body">
        <frm:form modelAttribute="doc">
            
            <div class="input-group">
                <label for="docName">Doctor Full Name</label>
                <frm:input path="docName" id="docName" cssClass="form-control" placeholder="e.g., Dr. Jane Doe" required="true" />
            </div>

            <div class="input-group">
                <label for="hospAddress">Hospital Address</label>
                <frm:input path="hospAddress" id="hospAddress" cssClass="form-control" placeholder="e.g., City General Hospital" required="true" />
            </div>

            <div class="input-group">
                <label for="fee">Consultation Fee (₹)</label>
                <frm:input path="fee" id="fee" type="number" cssClass="form-control" placeholder="e.g., 500" required="true" />
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Register Doctor</button>
                <button type="reset" class="btn btn-secondary">Clear Fields</button>
            </div>

        </frm:form>
        
        <a href="report" class="back-link">&larr; Back to Dashboard</a>
    </div>

</div>

</body>
</html>