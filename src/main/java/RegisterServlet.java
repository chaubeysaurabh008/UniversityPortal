import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")

public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

	protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name =
                request.getParameter("name");

        String email =
                request.getParameter("email");

        String mobile =
                request.getParameter("mobile");
        System.out.println("Servlet Called");

        System.out.println(name);
        System.out.println(email);
        System.out.println(mobile);
        System.out.println("Servlet Called");
        

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                            "insert into student(name,email,mobile) values(?,?,?)");

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, mobile);

            ps.executeUpdate();
            System.out.println("Inserted Successfully");

            response.sendRedirect(
                    "success.jsp");

        } catch (Exception e) {

            e.printStackTrace();

        }
    }
}