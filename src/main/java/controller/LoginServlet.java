package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import model.User;
import dao.UserDAO;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            User u = new UserDAO().login(email, password);

            if(u != null){
                HttpSession session = req.getSession();
                session.setAttribute("userId", u.id);
                session.setAttribute("userName", u.name);

                res.sendRedirect("home.jsp");
            } else {
                res.sendRedirect("login.jsp");
            }

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}