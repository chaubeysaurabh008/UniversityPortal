

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/login")

public class LoginServlet
extends HttpServlet{

private static final long serialVersionUID = 1L;

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)
throws IOException{

String user=
request.getParameter(
"username");

String pass=
request.getParameter(
"password");

if(user.equals("admin")
&& pass.equals("123")){

response.sendRedirect(
"admin.jsp");

}
else{

response.getWriter();
println("Invalid Login");

}

}

private void println(String string) {
	// TODO Auto-generated method stub
	
}
}