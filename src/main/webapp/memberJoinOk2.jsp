
<%@page import="java.util.Enumeration"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 확인</title>
</head>
<body>
<%
	String member1 = request.getParameter("memberid"); //아이디
	String member2 = request.getParameter("memberpw"); //비밀번호
	String member3 = request.getParameter("membername"); //이름
	String member4 = request.getParameter("memberage"); //나이
	String member5 = request.getParameter("gender"); //성별
	// if(member5.equals("male")){
	//	member5 = "남성";
	//  else { 
	//	member5 = "여성";
	String mememail1 = request.getParameter("memberemail1"); //이메일 이름
	String mememail2 = request.getParameter("memberemail2"); //이메일 도메인
	//String[] memhobby = request.getParameterValues("hobby"); // 체크박스로 되어있는 것들 values라는 배열로 받아줌 초기화도 배열로 , 취미
	
	//취미 체크박스를 Map 자료구조로 받기
	Map<String, String[]> hobbyMap = request.getParameterMap();
	
	//취미 체크박스를 열거형으로 받기,모든 파라미터의 이름만
	Enumeration<String> hobbyEnum = request.getParameterNames();
	
	String member9 = request.getParameter("intro");//자기소개


%>
	<h2>회원가입 정보</h2>
	<hr>
	<ul>
		<li>아이디 : <%= member1 %></li>
		<li>비밀번호 : <%= member2 %></li>
		<li>이름 : <%= member3 %></li>
		<li>나이 : <%= member4 %></li>
		<li>성별 : <%= member5 %></li> <%--성별도 남자or여자 문자열이 오기때문에 하나만 써도됨 --%>
		<li>이메일 : <%= mememail1 %>@<%= "mememail2" %></li>
		<li>취미 : 
			<%
				if(hobbyMap.get("hobby") == null)	{
					out.println("취미없음");
				} else {
					for(String hobby : hobbyMap.get("hobby")) {// hobbyMap의 key값만 가져오기
						
						out.println(hobby);		
					}			
				}
			%>
			<li>취미 (Enumeration)
			<%
				String[] hobbies = null;
				if(!hobbyEnum.hasMoreElements()){ //비어있지 확인
					out.println("취미없음");
				} else {
					while(hobbyEnum.hasMoreElements()) {
						String hobby = hobbyEnum.nextElement();
						if(hobby.equals("hobby")){
							hobbies = request.getParameterValues(hobby);
						}
					}	
					if(hobbyMap.get("hobby") != null)
					for(String hobby : hobbies) {
						out.print(hobby+"/");
					}
				}
			
			
			
			%>
		</li>
		<li>자기소개 : <%= member9 %></li>
	</ul>
</body>
</html>
