<%@ page import="java.sql.*" %>
<html>
    <head>
    <title>Student Details</title>
    <style>
body{
    background:#dcdcdc;
    font-family:Arial;
}

h1,h2{
    text-align:center;
}

.info{
    width:800px;
    margin:auto;
    border:2px solid black;
    padding:15px;
    background:white;
    box-shadow:5px 5px 10px gray;
    border-radius:10px;
}

p{
    display:inline-block;
    width:350px;
    font-size:20px;
    margin:10px 0;
}

table{
    width:830px;
    margin:auto;
    margin-top:20px;
    border-collapse:collapse;
    background:white;
    box-shadow:5px 5px 10px gray;
}

th{
    background:black;
    color:white;
    padding:12px;
}

td{
    text-align:center;
    padding:10px;
    font-size:18px;
}

tr:hover{
    background:#f2f2f2;
}  
</style>
    </head>
    <body>
        <%!
String getGrade(int marks){

    if(marks >= 91)
        return "EX";
    else if(marks >=81 )
        return "A";
    else if(marks >= 71)
        return "B";
    else if(marks >= 61)
        return "C";
    else if(marks >= 51)
        return "D";  
    else if(marks >= 35)
        return "E";  
    else
        return "Fail";
}
%>
<%       
int id=Integer.parseInt(request.getParameter("id"));
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/WT_DB","sharanya","Sharanya123");
        PreparedStatement ps=conn.prepareStatement("select * from students where id=?");
        ps.setInt(1,id);
        ResultSet rs=ps.executeQuery();
        if(rs.next()){
        %>
        <h1>Student Information</h1>
        <section class="info">
            <p><b>ID: </b><%=rs.getInt("ID")%></p>
            <p><b>Name: </b><%=rs.getString("Name")%></p>
            <p><b>Mother Name:</b><%=rs.getString("MName")%></p>
            <p><b>Father Name: </b><%=rs.getString("FName")%></p>
            <p><b>Date of Birth</b><%=rs.getString("Date")%></p>
        </section>
        <section class="det">
            <p><b></b></p>
        </section>
        <section>
            <h2>Marks Sheet</h2>
            <table border="2px">
                <tr>
                    <th>S.No</th>
                    <th>Subject Name</th>
                    <th>Passing Marks</th>
                    <th>Marks Obatained</th>
                    <th>Grade</th>
                </tr>
                <tr>
                    <td>1</td>
                    <td>Telugu</td>
                    <td>100/35</td>
                    <td><%=rs.getString("Telugu")%></td>
                     <td><%= getGrade(rs.getInt("Telugu")) %></td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>Hindi</td>
                    <td>100/35</td>
                    <td><%=rs.getString("Hindi")%></td>
                    <td><%= getGrade(rs.getInt("Hindi")) %></td>
                </tr>
                 <tr>
                    <td>3</td>
                    <td>English</td>
                    <td>100/35</td>
                    <td><%=rs.getString("English")%></td> 
                    <td><%= getGrade(rs.getInt("English")) %></td>
                </tr>
                 <tr>
                    <td>4</td>
                    <td>Maths</td>
                    <td>100/35</td>
                    <td><%=rs.getString("Maths")%></td>
                     <td><%= getGrade(rs.getInt("Maths")) %></td>
                </tr>
                 <tr>
                    <td>5</td>
                    <td>science</td>
                    <td>100/35</td>
                    <td><%=rs.getString("science")%></td>
                     <td><%= getGrade(rs.getInt("science")) %></td>
                </tr>
                 <tr>
                    <td>6</td>
                    <td>social</td>
                    <td>100/35</td>
                    <td><%=rs.getString("social")%></td>
                     <td><%= getGrade(rs.getInt("social")) %></td>
                </tr>
                <tr>
                    <td colspan="4">Total Marks</td>
                    <td><%=rs.getFloat("TotalMarks")%></td>
                </tr>
                <tr>
                    <td colspan="4">Percentage</td>
                    <td><%=rs.getFloat("Percentage")%>%</td>
                </tr>
                <tr>
                    <td colspan="4"> Total Grade</td>
                    <td><%=rs.getString("Grade")%></td>
                </tr>
            </table>
        </section>
       <%}
       else{
        out.println("No Data Found with id= "+ id);
       }
       %>
    </body>
</html>