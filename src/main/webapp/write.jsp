<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시글 작성</title>
</head>
<body>
	<form action ="/mvc_task/write-ok.post" method = "get">
		<div><span>제목 작성<input name = "postTitle" /></span></div>
		<div><span>내용 작성<input name = "postContent" /></span></div>
		<button>등록 완료</button>
	</form>
</body>
</html>