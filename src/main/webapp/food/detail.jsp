<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.sist.vo.*,com.sist.dao.*"%>
<%
    // 사용자 요청값을 받는다 
    // detail.jsp?no=2
    String no=request.getParameter("no"); // no=2
    FoodDAO dao=FoodDAO.getInstance();
    FoodVO vo=dao.foodDetailData(Integer.parseInt(no));
    // window / web => 전송되는 모든 데이터가 문자열 
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<style type="text/css">
.container{
  margin-top: 50px;
}
.row {
  margin: 0px auto;
  width: 960px;
}
</style>
</head>
<body>
  <div class="container">
   <div class="row">
     <table class="table">
      <tr>
        <td width=30% class="text-center" rowspan="8">
         <img src="<%=vo.getPoster() %>"
           style="width: 280px;height: 300px">
        </td>
        <td colspan="2">
         <h3><%=vo.getName() %>&nbsp;
         <span style="color:orange"><%=vo.getScore() %></span>
         </h3>
        </td>
      </tr>
      <tr>
        <th width=15% class="text-center">주소</th>
        <td width=55%><%=vo.getAddress() %></td>
      </tr>
      <tr>
        <th width=15% class="text-center">전화</th>
        <td width=55%><%=vo.getPhone() %></td>
      </tr>
      <tr>
        <th width=15% class="text-center">음식종류</th>
        <td width=55%><%=vo.getType() %></td>
      </tr>
      <tr>
        <th width=15% class="text-center">주차</th>
        <td width=55%><%=vo.getParking() %></td>
      </tr>
      <tr>
        <th width=15% class="text-center">가격대</th>
        <td width=55%><%=vo.getPrice() %></td>
      </tr>
      <tr>
        <th width=15% class="text-center">테마</th>
        <td width=55%><%=vo.getTheme() %></td>
      </tr>
      <tr>
        <td colspan="3"><%=vo.getContent() %></td>
      </tr>
      <tr>
        <td colspan="3" class="text-right">
          <a href="javascript:history.back()" class="btn btn-sm btn-success">목록</a>
        </td>
      </tr>
     </table>
   </div>
  </div>
</body>
</html>