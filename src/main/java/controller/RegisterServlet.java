package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import model.User;
import dao.UserDAO;

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        try {
            User u = new User();

            u.name = req.getParameter("name");
            u.email = req.getParameter("email");
            u.password = req.getParameter("password");

            new UserDAO().register(u);

            System.out.println("User Registered!");

            res.sendRedirect("login.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}