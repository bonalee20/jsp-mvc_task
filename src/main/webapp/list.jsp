<%@page import="com.app.vo.PostVO"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시판 목록</title>
</head>
<body>
<%
	List<PostVO> posts = (List<PostVO>)request.getAttribute("posts");
%>
	<table>
		<tr>
			<th>제목</th>
			<th>내용</th>
		</tr>
	<%
	for(PostVO post: posts){
	%>	
	<tr>
		<td><%=post.getId() %></td>
		<td>
				<a href="/mvc_task/read.post?id=<%=post.getId() %>"><%=post.getPostTitle() %></a>
		</td>
		<td><%=post.getPostContent() %></td>
	</tr>
	<%
	}
	%>
	</table>
	<div>
		<a href = "/mvc_task/write.post">상품 등록</a>
	</div>
	
</body>
</html>