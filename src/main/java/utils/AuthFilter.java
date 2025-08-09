package utils;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import entities.User;

/**
 * Servlet Filter implementation class AuthFilter
 */
@WebFilter("/*")
public class AuthFilter extends HttpFilter implements Filter {

	/**
	 * @see HttpFilter#HttpFilter()
	 */
	public AuthFilter() {
		super();
	}

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {
		// TODO Auto-generated method stub
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {
		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;
		HttpSession session = req.getSession(false);

		String requestedUri = req.getRequestURI();

		boolean isLoginPage = requestedUri.endsWith("/login");

		if (session == null || session.getAttribute("user") == null) {
			if (!isLoginPage) {
				res.sendRedirect(req.getContextPath() + "/login");
				return;
			}
		} else {
			if (isLoginPage) {
				res.sendRedirect("admin/courses");
				return;
			}
		}

		boolean isAdminRequest = req.getRequestURI().contains("/admin/");

		if (isAdminRequest) {
			User user = (User) session.getAttribute("user");
			if (!user.isBoss()) {
				if (req.getMethod().equalsIgnoreCase("POST") || req.getMethod().equalsIgnoreCase("DELETE")) {
					res.getWriter().write("NOT ALLOW!");
					return;

				} else {
					res.sendRedirect("/StudentManagement/student/grades");
					return;
				}

			}

		}

		chain.doFilter(request, response);
	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {
		// TODO Auto-generated method stub
	}

}
