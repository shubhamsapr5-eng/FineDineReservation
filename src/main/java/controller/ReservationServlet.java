package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import model.Reservation;
import dao.ReservationDAO;

public class ReservationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        try {
        	HttpSession session = req.getSession();

        	Reservation r = new Reservation();

        	r.userId = (int) session.getAttribute("userId");
        	r.tableId = Integer.parseInt(req.getParameter("table"));
        	r.date = req.getParameter("date");
        	r.timeSlot = req.getParameter("slot");
        	r.menuType = req.getParameter("menu");
        	r.foodType = req.getParameter("food");
        	r.allergyNotes = req.getParameter("allergy");
        	String price = req.getParameter("price");

        	// ✅ STORE IN SESSION
        	session.setAttribute("table", r.tableId);
        	session.setAttribute("date", r.date);
        	session.setAttribute("slot", r.timeSlot);
        	session.setAttribute("menu", r.menuType);
        	session.setAttribute("food", r.foodType);
        	session.setAttribute("allergy", r.allergyNotes);
        	session.setAttribute("price", price);

        	new ReservationDAO().book(r);

        	res.sendRedirect("confirmation.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}