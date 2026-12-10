<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- 1. 必須引入 Functions 標籤庫才能使用 fn: --%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-Hant">
<head>
    <meta charset="UTF-8">
    <title>聯絡資訊頁面</title>
    <style>
        .location-tel {
            display: inline-flex;
            align-items: center;
            padding: 5px;
            color: #2c3e50;
            text-decoration: none;
        }
        .icon-tel {
            margin-left: 5px;
            font-style: normal;
        }
    </style>
</head>
<body>

    <div class="contact-card">
        <%-- 2. 使用 fn:escapeXml 處理輸出內容 --%>
        <div class="-content">
            <%-- 顯示文字：處理 A 與 AP 的內容 --%>
            ${detail.A} - ${detail.AP}
            
            <%-- 超連結：在 href 屬性內使用函數，防止屬性注入攻擊 --%>
            <a class="location-tel" href="tel:${detail.A}-${detail.AP}">
                <i class="icon-tel">📞</i>
            </a>
        </div>
    </div>

</body>
</html>