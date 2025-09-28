<%@page import="com.app.vo.PostVO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>update</title>
</head>
<body>
	<% 
		PostVO post = (PostVO)request.getAttribute("post");
	%>
	<form action="/mvc_task/update-ok.post" method="get">
		<input name='id' type='hidden' value="<%=post.getId() %>" />
		<div>
			<span>제목</span><input name="postTitle" value="<%=post.getPostTitle() %>" />
		</div>
		<div>
			<span>내용</span><input name="postContent" value="<%=post.getPostContent() %>" />
		</div>
		
		<button>등록 완료</button>
	</form>
</body>
</html>