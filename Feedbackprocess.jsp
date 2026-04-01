<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
String nm=request.getParameter("nm");
String email=request.getParameter("email");
String mob=request.getParameter("mob");
String sugg=request.getParameter("sugg");

try
		{
			 //For Class Driver 
			Class.forName("com.mysql.jdbc.Driver");
	
			//For Connection 
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");	

			//For Statement Class
			Statement st = cn.createStatement();

			//For Preparing Resultset 
			int i=st.executeUpdate("insert into feedback(name,email,mobile,sugg) values('"+nm+"','"+email+"','"+mob+"','"+sugg+"')");
		}
		catch(Exception e)
		{
			out.println(e);
		}
	%>
	<script>
		window.location="index.jsp";
	</script>	