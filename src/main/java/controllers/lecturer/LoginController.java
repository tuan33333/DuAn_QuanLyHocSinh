package controllers.lecturer;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import daos.UserDAO;
import entities.User;

@WebServlet("/login")
public class LoginController extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		req.getRequestDispatcher("pages/login.jsp").forward(req, res);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		UserDAO dao = new UserDAO();
		User user = dao.selectByEmail(email);

		if (user == null || !user.getPassword().equals(password)) {
			req.setAttribute("message", "Tên đăng nhập hoặc mật khẩu không đúng");
			req.getRequestDispatcher("pages/login.jsp").forward(req, res);
		} else {
			HttpSession session = req.getSession();
			session.setAttribute("user", user);
			res.sendRedirect("admin/users");
		}
	}

}
