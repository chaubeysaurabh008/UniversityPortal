

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
/**
 * Servlet implementation class DeleteServlet
 */
@WebServlet("/delete")

public class DeleteServlet
extends HttpServlet{

private static final long serialVersionUID = 1L;

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)
throws IOException{

int id=
Integer.parseInt(
request.getParameter("id"));

Connection con = null;
try {
	con = DBConnection.getConnection();
} catch (Exception e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}

PreparedStatement ps = null;
try {
	ps = con.prepareStatement(
	"delete from student where id=?");
} catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}

try {
	ps.setInt(1,id);
} catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}

try {
	ps.executeUpdate();
} catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}

response.sendRedirect(
"view.jsp");

}
}