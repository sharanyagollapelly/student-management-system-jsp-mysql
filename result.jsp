<%@ page import="java.sql.*" %>
<%
String id=request.getParameter("id");
String name=request.getParameter("name");
String mname=request.getParameter("mname");
String fname=request.getParameter("fname");
String date=request.getParameter("date");
String gender=request.getParameter("gender");

String tel=request.getParameter("tel");
String hin=request.getParameter("hin");
String eng=request.getParameter("eng");
String maths=request.getParameter("maths");
String sci=request.getParameter("sci");
String soc=request.getParameter("soc");
String langs[]=request.getParameterValues("langs");
String result="";
if(langs!=null)
{
    result=String.join(",",langs);
}

int t = Integer.parseInt(tel);
int h = Integer.parseInt(hin);
int e = Integer.parseInt(eng);
int m = Integer.parseInt(maths);
int s = Integer.parseInt(sci);
int so = Integer.parseInt(soc);

int totalMarks = t + h + e + m + s + so;

float percentage = (totalMarks / 600.0f) * 100;

String grade;

if(percentage >= 91)
    grade = "EX";
else if(percentage >= 81)
    grade = "A";
else if(percentage >= 71)
    grade = "B";
else if(percentage >= 61)
    grade = "C";
else if(percentage >= 51)
    grade = "D";
else if(percentage >= 40)
    grade = "E";
else
    grade = "F";

/*out.println("ID = "+id+"<br>");
out.println("NAME = "+name+"<br>");
out.println("MNAME = "+mname+"<br>");
out.println("FNAME = "+fname+"<br>");
out.println("DATE = "+date+"<br>");
out.println("TEL = "+tel+"<br>");
out.println("HIN = "+hin+"<br>");
out.println("ENG = "+eng+"<br>");
out.println("MATHS = "+maths+"<br>");
out.println("SCI = "+sci+"<br>");
out.println("SOC = "+soc+"<br>"); */

try{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/WT_DB","sharanya","Sharanya123");
PreparedStatement ps=con.prepareStatement(
"insert into students(ID,Name,Mname,Fname,Date,gender,Languages,Telugu,Hindi,English,Maths,science,social,TotalMarks,Percentage,Grade) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"
);
ps.setInt(1,Integer.parseInt(id));
ps.setString(2,name);
ps.setString(3,mname);
ps.setString(4,fname);
ps.setString(5,date);
ps.setString(6,gender);
ps.setString(7,result);
ps.setString(8,tel);
ps.setString(9,hin);
ps.setString(10,eng);
ps.setString(11,maths);
ps.setString(12,sci);
ps.setString(13,soc);
ps.setInt(14,totalMarks);
ps.setFloat(15,percentage);
ps.setString(16,grade);

int i=ps.executeUpdate();

if(i>0){
response.sendRedirect("print_result.jsp");
}
else{
out.println("Data Not Inserted!");
}
con.close();
}
catch(Exception ex){
out.println(ex.getMessage());
}
%>

