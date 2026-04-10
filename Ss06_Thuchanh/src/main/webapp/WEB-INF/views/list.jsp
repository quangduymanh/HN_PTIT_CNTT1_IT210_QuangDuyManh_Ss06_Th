<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<h1>Danh sach sach</h1>

<table border="1" cellpadding="10">
  <tr>
    <th>ID</th>
    <th>Tên sách</th>
    <th>Tên sách</th>
    <th>Tác giả</th>
    <th>Giá</th>
  </tr>

  <c:forEach var="book" items="${books}">
    <tr <c:if test="${book.price >= 300000}">style="background:yellow;font-weight:bold"</c:if>>
      <td>${book.id}</td>
      <td>${book.name}</td>
      <td>${book.author}</td>
      <td>${book.price}</td>
      <td>
        <a href="${pageContext.request.contextPath}/books/${book.id}">
          Chi tiết
        </a>
      </td>
    </tr>
  </c:forEach>
</table>