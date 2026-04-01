<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
String name=request.getParamgter("name");
String em=request.getParameter("em");
String password=request.getParameter("password");
String pname=request.getParameter("pname");
String cate=request.getParameter("cate");
String pprice=request.getParameter("pprice");

try
		{
			 //For Class Driver 
			Class.forName("com.mysql.jdbc.Driver");
	
			//For Connection 
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");	

			//For Statement Class
			Statement st = cn.createStatement();
			int i=st.executeUpdate("insert into cart(pname,pdesc,cate,pprice,pimg,Name,email,password) values('"+t1+"','"+t2+"','"+t3+"','"+t4+"','"+t5+"')");
		}
		catch(Exception e)
		{
			out.println(e);
		}
	%>	