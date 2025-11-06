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
        <link rel="stylesheet" href="bootstrap.css">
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

.back{
    margin-left: 35%;
    height: 500px;
    width: 500px;
    background-color: yellow;
}
.col{
    
}
    </style>
    <body>
        <div class='Title'>
        <h1 style="margin-top: 0px;padding-top: 10px"><b>Student Profile</b></h1>
        </div>
        <div class="back">
          
             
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
               <div class="container">
    <div class="row">
    <div class="col">Student ID</div>
    <div class="col">col</div>
    <div class="w-100"></div>
    <div class="col">Student Name</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">Student Contact Number</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">Parants Contact Number</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">Address</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">  DOB</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">  Gender</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col"> Student Email</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col"> Parants Email</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col"> Blood Group</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col"> Branch</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col">  Year</div>
    <div class="col">Column</div>
    <div class="w-100"></div>
    <div class="col"> Division</div>
    <div class="col">Column</div>
    
  </div>
</div>
             <form action="Servlet_Student_Signup" method="post">
                   
                 <%=rs.getString("Student_Signup_id")%> 
                  
                   <input type="hidden" name="txt_id" value="<%=rs.getString("Student_Signup_id")%> "/><br>
                   <input type="text" name="txt_Name" value="<%=rs.getString("name")%>"/> <br>
                   
                   
                   <input type="text" name="txt_S_Contact" value="<%=rs.getString("Student_Contact_Number")%>"/><br>
                   <input type="text" name="txt_P_Contact" value="<%=rs.getString("Parants_Contact_Number")%>"/><br>
                   <input type="text" name="txt_Address" value="<%=rs.getString("Address")%>"/><br> 
                   <input type="text" name="txt_DOB" value="<%=rs.getString("DOB")%>"/><br>
                   <input type="text" name="txt_Gender" value="<%=rs.getString("Gender")%>"/><br>
                   <input type="text" name="txt_S_Email" value="<%=rs.getString("Student_Email_id")%>"/><br>
                   <input type="text" name="txt_P_Email" value="<%=rs.getString("Parants_Email_id")%>"/><br>
                   <input type="text" name="txt_BGroup" value="<%=rs.getString("Blood_Group")%>"/><br>
                   <input type="text" name="txt_Branch" value="<%=rs.getString("Branch")%>"/><br>
                   <input type="text" name="txt_Year" value="<%=rs.getString("Year")%>"/><br>
                   <input type="text" name="txt_Division" value="<%=rs.getString("Division")%>"/><br>
                   
              
             
               
               <%
           }
      }catch(Exception ex)
      {
          out.println(ex.toString());
      }
      
      %>
            </tbody>           
        </table>     
        </div>
        <input type='submit' class='btn2' name='btn'value='UPDATE'/>
        <input type="button" class='btn2' name='btn'value="Back" onclick="window.window.location.href='Admin_view_Student_Details.jsp'"><br>
       </form> 
            
        
    </body>
</html>
