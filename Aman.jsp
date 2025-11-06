<%-- 
    Document   : Abhishek
    Created on : 8 Dec, 2023, 9:12:08 PM
    Author     : bhosa
--%>

<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student Profile</title>
        <link rel='stylesheet' href='Student_Style.css'>
    </head>
    <style>
        table{
  
    margin-left:700px;
    width: 100%;
    
}

table th{
    background-color:yellow;
}

table td{
    background-color:lightyellow;
   
}
    </style>
    <body>
        <div class='Title'>
        <h1 style="margin-top: 0px;padding-top: 10px"><b>Student Profile</b></h1>
        </div>
        <div class='container'>
            <div class='form-container'>
      
        <table border="1">
            <tr>
                <td>Student ID</td>
                <td>Student Name</td>
                <td>Student Contact Number</td>
                <td>Parants Contact Number</td>
                <td>Address</td>
                <td>DOB</td>
                <td>Gender</td>
                <td>Student Email</td>
                <td>Parants Email</td>
                <td>Blood Group</td>
                <td>Branch</td>
                <td>Year</td>
                <td>Division</td>
                
                
            </tr>
             <tbody>
                <%
      Connection cn=null;
      Statement st=null;
      try
      {
           Class.forName("com.mysql.jdbc.Driver");
           cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/new_smart_attendance","root","root");
           st=cn.createStatement();
           String sql="Select * from Student_Signup where Student_Signup_id='"+request.getParameter("txt_id")+"'";
           java.sql.ResultSet rs=st.executeQuery(sql);
           while(rs.next())
           {
               %>
               <tr>
             <form action="Servlet_Student_Signup" method="post">
                   <td><%=rs.getString("Student_Signup_id")%> </td>
                  <input type="hidden" name="txt_id" value="<%=rs.getString("Student_Signup_id")%> "/>
                   <td> <input type="text" name="txt_Name" value="<%=rs.getString("name")%>"/> </td>
                   
                   
                   <td><input type="text" name="txt_S_Contact" value="<%=rs.getString("Student_Contact_Number")%>"</td>
                   <td><input type="text" name="txt_P_Contact" value="<%=rs.getString("Parants_Contact_Number")%>"</td>
                   <td><input type="text" name="txt_Address" value="<%=rs.getString("Address")%>"/> </td>
                   <td><input type="text" name="txt_DOB" value="<%=rs.getString("DOB")%>"</td>
                   <td><input type="text" name="txt_Gender" value="<%=rs.getString("Gender")%>"</td>
                   <td><input type="text" name="txt_S_Email" value="<%=rs.getString("Student_Email_id")%>"</td>
                   <td><input type="text" name="txt_P_Email" value="<%=rs.getString("Parants_Email_id")%>"</td>
                   <td><input type="text" name="txt_BGroup" value="<%=rs.getString("Blood_Group")%>"</td>
                   <td><input type="text" name="txt_Branch" value="<%=rs.getString("Branch")%>"</td>
                   <td><input type="text" name="txt_Year" value="<%=rs.getString("Year")%>"</td>
                   <td><input type="text" name="txt_Division" value="<%=rs.getString("Division")%>"</td>
                   
              
             </tr>
               
               <%
           }
      }catch(Exception ex)
      {
          out.println(ex.toString());
      }
      
      %>
            </tbody>           
        </table>     
        <input type='submit' class='btn2' name='btn'value='UPDATE'/>
        <input type="button" class='btn2' name='btn'value="Back" onclick="window.window.location.href='Admin_view_Student_Details.jsp'"><br>
       </form> 
            </div>
        </div>
    </body>
</html>
