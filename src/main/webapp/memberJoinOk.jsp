
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 확인</title>
</head>
<body>
<% //request객체의 parameter를 get을써서 사용자 마음대로 불러옴

	request.setCharacterEncoding("UTF-8"); //한글 입출력 깨짐 방지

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
	String[] memhobby = request.getParameterValues("hobby"); // 체크박스로 되어있는 것들 values라는 배열로 받아줌 초기화도 배열로 , 취미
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
				if(memhobby !=null){ //체크박스 선택이 안되어있으면 처리하는 방법
					for(int i=0;i<memhobby.length;i++){ //배열 범위 i<로 같으면 안되니까
					out.println(memhobby[i]); // System.out을 쓰면 consol창에 값이 출력됨, 서버에 출력되려면 System을 빼야함\
					} 
					}else{	
						out.print("취미없음");
					}
				
				
		//향상된 for문
		//for(String hobby1:memhobby){
		//out.println(hobby1);
		//}
			%>
		</li>
		<li>자기소개 : <%= member9 %></li>
	</ul>
</body>
</html>
