<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Records Dashboard</title>
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap');

        /* MATTE DARK THEME VARIABLES */
        :root {
            --bg-color: #0f0f13;       
            --card-bg: #1c1c21;        
            --card-hover: #222228;
            --primary: #6366f1;        
            --primary-hover: #4f46e5;
            --danger: #ef4444;
            --success: #10b981;
            --text-main: #f1f5f9;      
            --text-muted: #94a3b8;      
            --border-color: #2d2d35;   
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
            padding: 30px 20px;
        }

        .dashboard-container {
            max-width: 1150px; 
            margin: 0 auto;
        }

        /* --- Header & Action Bar --- */
        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px; 
        }

        .page-title {
            font-size: 24px; 
            font-weight: 700;
            color: var(--text-main);
            letter-spacing: -0.5px;
        }

        .btn-group {
            display: flex;
            gap: 10px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 8px 16px; 
            border-radius: 8px; 
            font-size: 13px; 
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
            border: none;
            cursor: pointer;
            white-space: nowrap; 
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2); 
        }
        .btn-primary:hover {
            background-color: var(--primary-hover);
        }

        .btn-secondary {
            background-color: #2a2a32; 
            color: var(--text-main);
        }
        .btn-secondary:hover {
            background-color: #33333d;
        }

        /* --- Success/Result Message --- */
        .alert {
            background-color: rgba(16, 185, 129, 0.1); 
            color: #34d399;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            border-left: 4px solid var(--success);
        }

        /* --- Table Styling --- */
        .table-card {
            background: var(--card-bg);
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3); 
            overflow: hidden;
            border: 1px solid var(--border-color);
            margin-bottom: 20px;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        thead {
            background-color: rgba(0,0,0,0.2); 
        }

        th {
            padding: 12px 16px; 
            font-size: 12px; 
            font-weight: 600;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border-color);
        }

        td {
            padding: 12px 16px; 
            font-size: 14px; 
            color: var(--text-main);
            border-bottom: 1px solid var(--border-color);
            vertical-align: middle;
        }

        tbody tr {
            transition: background-color 0.2s ease;
        }

        tbody tr:hover {
            background-color: var(--card-hover);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        /* --- Dark Mode Badges --- */
        .badge {
            background-color: rgba(56, 189, 248, 0.1);
            color: #38bdf8;
            padding: 4px 8px; 
            border-radius: 6px;
            font-weight: 600;
            font-size: 12px;
            border: 1px solid rgba(56, 189, 248, 0.15);
        }
        
        .badge-green {
            background-color: rgba(52, 211, 153, 0.1);
            color: #34d399;
            border-color: rgba(52, 211, 153, 0.15);
        }

        /* --- Action Buttons (Edit/Delete) --- */
        .action-cell {
            display: flex;
            gap: 8px; 
        }

        .icon-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 32px; 
            height: 32px;
            border-radius: 6px;
            text-decoration: none;
            transition: all 0.2s;
            background-color: #2a2a32;
            color: var(--text-muted);
        }

        .icon-btn svg {
            width: 16px;
            height: 16px;
        }

        .icon-btn:hover {
            color: white;
        }

        .icon-edit:hover {
            background-color: var(--primary);
        }

        .icon-delete:hover {
            background-color: var(--danger);
        }

        /* --- Pagination Controls --- */
        .pagination-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px;
            background-color: rgba(0,0,0,0.1);
            border-top: 1px solid var(--border-color);
        }

        .pagination-info {
            font-size: 13px;
            color: var(--text-muted);
        }

        .pagination-nav {
            display: flex;
            gap: 5px;
        }

        .page-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 32px;
            height: 32px;
            padding: 0 8px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            background-color: #2a2a32;
            color: var(--text-main);
            transition: all 0.2s;
            border: 1px solid var(--border-color);
        }

        .page-link:hover:not(.disabled) {
            background-color: #33333d;
            border-color: var(--text-muted);
        }

        .page-link.active {
            background-color: var(--primary);
            color: white;
            border-color: var(--primary);
        }

        .page-link.disabled {
            opacity: 0.4;
            cursor: not-allowed;
            pointer-events: none;
        }

        /* --- Empty State --- */
        .empty-state {
            padding: 50px 20px;
            text-align: center;
        }
        
        .empty-state svg {
            width: 60px;
            height: 60px;
            color: var(--border-color);
            margin-bottom: 12px;
        }

        .empty-state h3 {
            font-size: 18px;
            color: var(--text-main);
            margin-bottom: 6px;
        }

        .empty-state p {
            color: var(--text-muted);
            margin-bottom: 20px;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="dashboard-container">

    <div class="header-actions">
        <h1 class="page-title">Doctor Roster</h1>
        
        <div class="btn-group">
            <a href="./" class="btn btn-secondary">
                <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path></svg>
                Home
            </a>
            <a href="add" class="btn btn-primary">
                <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path></svg>
                Add Doctor
            </a>
        </div>
    </div>

    <c:if test="${not empty resultMsg}">
        <div class="alert">
            <svg width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
            ${resultMsg}
        </div>
    </c:if>

    <div class="table-card">
        <c:choose>
            <c:when test="${pageData.totalElements > 0}">
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Doctor Name</th>
                                <th>Hospital Address</th>
                                <th>Base Fee</th>
                                <th>Discount</th>
                                <th>Total Fee</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Iterates over processed DocModel objects from Java backend -->
                            <c:forEach var="model" items="${pageData.content}">
                                <tr>
                                    <td style="color: var(--text-muted);"><strong>#${model.docId}</strong></td>
                                    <td>${model.docName}</td>
                                    <td>${model.hospAddress}</td>
                                    <td><span class="badge">₹${model.fee}</span></td>
                                    <td>${model.discount}%</td>
                                    <td><span class="badge badge-green">₹${model.netSalary}</span></td>
                                    <td>
                                        <div class="action-cell">
                                            <a href="edit?id=${model.docId}" class="icon-btn icon-edit" title="Edit">
                                                <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path></svg>
                                            </a>
                                            <a href="delete?id=${model.docId}" class="icon-btn icon-delete" title="Delete" onclick="return confirm('Are you sure that u want to Delete?');">
                                                <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- PAGINATION CONTROLS -->
                <div class="pagination-container">
                    <div class="pagination-info">
                        :: ${pageData.number + 1} / ${pageData.totalPages} Pages (${pageData.totalElements} total records)
                    </div>
                    
                    <div class="pagination-nav">
                        <a href="page_report?page=${pageData.number - 1}&size=${pageData.size}" 
                           class="page-link ${pageData.hasPrevious() ? '' : 'disabled'}">
                            &laquo; Prev
                        </a>
                        
                        <c:forEach var="i" begin="1" end="${pageData.totalPages}">
                            <a href="page_report?page=${i - 1}&size=${pageData.size}" 
                               class="page-link ${(pageData.number + 1) == i ? 'active' : ''}">
                                ${i}
                            </a>
                        </c:forEach>
                        
                        <a href="page_report?page=${pageData.number + 1}&size=${pageData.size}" 
                           class="page-link ${pageData.hasNext() ? '' : 'disabled'}">
                            Next &raquo;
                        </a>
                    </div>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="empty-state">
                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                    </svg>
                    <h3>No Doctor Records Found</h3>
                    <p>It looks like there are no doctors in the system right now.</p>
                    <a href="add" class="btn btn-primary">
                        <svg width="18" height="18" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path></svg>
                        Add Your First Doctor
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>

</body>
</html>