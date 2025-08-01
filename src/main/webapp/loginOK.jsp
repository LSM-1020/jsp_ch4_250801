<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인 확인</title>
</head>
<body>
	<% //request로 로그인정보 해체분석
		
		//private로 설정되어서 getter/setter로 가져와야함 따라서 (get)사용
		String MEMBERID = request.getParameter("LOGINID");
		//parameter-> getParameter로 정보를 가져올수있다 
		//parameter안에는 문자열만 입력 여기서는 name값인 id pw를 넣음
		//클라이언트가 입력한 ID값 가져오는법
		
		String MEMBERPW = request.getParameter("LOGINPW");
		//클라이언트가 입력한 pw값 가져오는법
	%>
	<h2>로그인하신 아이디는 <%=MEMBERID%>이고, 비밀번호는 <%=MEMBERPW%>입니다.</h2>
</body>
</html>