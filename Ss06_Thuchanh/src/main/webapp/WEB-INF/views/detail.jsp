
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<h1>Chi tiet sach</h1>

<p>ID: ${book.id}</p>
<p>Tên: ${book.name}</p>
<p>Tác giả: ${book.author}</p>
<p>Giá: ${book.price}</p>

<a href="${pageContext.request.contextPath}/books">
  Quay lại danh sách
</a>