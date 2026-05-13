package controller;

import dao.UserDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/auth/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String re_pass = request.getParameter("repass");
        String email = request.getParameter("email");

        if (!pass.equals(re_pass)) {
            request.setAttribute("error", "Mật khẩu không khớp!");
            request.getRequestDispatcher("/auth/register.jsp").forward(request, response);
        } else {
            UserDAO dao = new UserDAO();
            boolean exists = dao.checkUserExist(user);
            if (exists) {
                request.setAttribute("error", "Tên đăng nhập đã tồn tại!");
                request.getRequestDispatcher("/auth/register.jsp").forward(request, response);
            } else {
                User u = new User();
                u.setUsername(user);
                u.setPassword(pass);
                u.setEmail(email);
                u.setRole("USER");
                dao.register(u);
                response.sendRedirect("LoginServlet");
            }
        }
    }
}
