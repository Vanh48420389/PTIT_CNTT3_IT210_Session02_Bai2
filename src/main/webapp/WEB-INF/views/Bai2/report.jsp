<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Khai báo thư viện JSTL Core --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Báo Cáo Điểm Sinh Viên</title>
</head>
<body>


<h2>Kết quả tìm kiếm cho:
    <c:out value="${param.search}" default="Tất cả sinh viên"/>
</h2>

<table border="1">
    <thead>
    <tr>
        <th>Mã SV</th>
        <th>Họ Tên</th>
        <th>Điểm số</th>
        <th>Xếp loại</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="student" items="${studentList}">
        <tr>
            <td>${student.id}</td>
            <td>${student.name}</td>
            <td>${student.score}</td>
            <td>
                <c:choose>
                    <c:when test="${student.score >= 8.5}">Giỏi</c:when>
                    <c:when test="${student.score >= 7.0}">Khá</c:when>
                    <c:when test="${student.score >= 5.0}">Trung bình</c:when>
                    <c:otherwise>Yếu</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<p>
    <c:if test="${empty studentList}">
        <span style="color: red;">Không tìm thấy dữ liệu sinh viên nào</span>
    </c:if>
</p>

</body>
</html>