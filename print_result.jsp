<%@ page import="java.sql.*" %>
<html>
<head>
<title> Display </title>
<style>
table{
border-collapse:collapse;
width: 60%;
}
th,td{
    border:2px solid black;
    padding:8px;
}
th{
    background-color: #f2f2f2;
}
</style>
</head>
<body>
    <h2>Student List</h2>
    <table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Mother Name</th>
        <th>Father Name</th>
        <th>Date OF Birth</th>
        <th>Gender</th>
        <th>Languages</th>
        <th>Telugu</th>
        <th>Hindi</th>
        <th>English</th>
        <th>Maths</th>
        <th>Science</th>
        <th>Social</th>
        <th>Total Marks</th>
         <th>Percentage</th>
        <th>Grade</th>
    </tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/WT_DB","sharanya","Sharanya123");
    Statement stmt=conn.createStatement();
    ResultSet rs=stmt.executeQuery("select * from students");
    while(rs.next()){
%>
<tr>
<td><%=rs.getInt("ID")%></td>
<td><%=rs.getString("Name")%></td>
<td><%=rs.getString("Mname")%></td>
<td><%=rs.getString("Fname")%></td>
<td><%=rs.getString("Date")%></td>
<td><%=rs.getString("gender")%></td>
<td><%=rs.getString("Languages")%></td>
<td><%=rs.getString("Telugu")%></td>
<td><%=rs.getString("Hindi")%></td>
<td><%=rs.getString("English")%></td>
<td><%=rs.getString("Maths")%></td>
<td><%=rs.getString("science")%></td>
<td><%=rs.getString("social")%></td>
<td><%=rs.getInt("TotalMarks")%></td>
<td><%=rs.getFloat("Percentage")%></td>
<td><%=rs.getString("Grade")%></td>
</tr>
<%
    }
} 
    catch(Exception e){
      out.println(e);
    }
%>
</table>
<br>
<form action="search.jsp" method="post">

    Search Student ID:
    <input type="number" name="id"><br>

    <input type="submit" value="Search">

</form>
</body>
</html>

