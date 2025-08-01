<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 가입</title>
</head>
<body>
	<h2>회원가입 양식</h2>
	<hr>
	<form action="memberJoinOk.jsp" method = "post">
		아이디: <input type="text" name= "memberid" required ="required"><br><br>
		비밀번호: <input type="password" name= "memberpw"><br><br>
		이름: <input type="text" name= "membername" maxlength="3"><br><br>
		나이: <input type="text" name= "memberage" readonly="readonly"><br><br>
		성별: <input type="radio" name= "gender" value="male" checked="checked">남자 
		<input type ="radio" name= "gender" value="female">여자 <br><br>
		<%--성별은 gender라는 값 하나로 남자여자 판별하여 둘다 써줌, value값도 써줘야함--%>
		이메일: <input type= "text" name="memberemail1"> @ 
		<select name="memberemail2">
			<option value ="naver.com">naver.com</option>
			<option value ="daum.net">daum.net</option>
			<option value ="gmail.com">gmail.com</option>
			<%--이메일도 id와 도메인쪽 값을 총 두개 받아야 하기때문에 name을 각각 설정해줌 value값도 각각 설정 value로 판단 --%>
		</select>
		<br><br>
		취미:
		<input type= "checkbox" name="hobby" value="game">게임
		<input type= "checkbox" name="hobby" value="sports">운동
		<input type= "checkbox" name="hobby" value="book">독서
		<input type= "checkbox" name="hobby" value="movie">영화
		<br><br>
		자기소개: <br>
		<textarea rows="5" cols="50" name="intro"></textarea>
		<br><br>
		<input type="submit" value="회원가입">
		<input type="reset" value="다시작성">
		
		</form>
		</body>
		
		
		