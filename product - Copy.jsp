<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
try
		{
			 //For Class Driver 
			Class.forName("com.mysql.jdbc.Driver");
	
			//For Connection 
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdata","root","");	
out.println("<table>");
			//For Statement Class
			Statement st = cn.createStatement();
            ResultSet rs=st.executeQuery("select * from prod");
			while(rs.next())
            {
                String im=rs.getString(6);
                out.println("<tr><td>"+rs.getString(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td><img src='image/"+im+"' height=150 width=150></td></tr>");
            }
		}
		catch(Exception e){
			out.println(e);
		}
	%>
	
