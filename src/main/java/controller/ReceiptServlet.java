package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

public class ReceiptServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        HttpSession session = req.getSession();

        String userName = (String) session.getAttribute("userName");
        Integer table = (Integer) session.getAttribute("table");
        String date = (String) session.getAttribute("date");
        String slot = (String) session.getAttribute("slot");
        String menu = (String) session.getAttribute("menu");
        String food = (String) session.getAttribute("food");
        String allergy = (String) session.getAttribute("allergy");
        String price = (String) session.getAttribute("price");

        if(table == null){
            res.getWriter().println("No booking found!");
            return;
        }

        int capacity = 2;
        switch(table){
            case 1: capacity = 2; break;
            case 2: capacity = 4; break;
            case 3: capacity = 6; break;
            case 4: capacity = 8; break;
            case 5: capacity = 10; break;
            case 6: capacity = 12; break;
            case 7: capacity = 2; break;
            case 8: capacity = 4; break;
            case 9: capacity = 6; break;
        }

        res.setContentType("application/pdf");
        res.setHeader("Content-Disposition", "attachment; filename=Receipt.pdf");

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, res.getOutputStream());

            document.open();

            document.add(new Paragraph("FINE DINE RESTAURANT"));
            document.add(new Paragraph("-----------------------------------"));
            document.add(new Paragraph("Customer: " + userName));
            document.add(new Paragraph("Table: " + table + " (Capacity: " + capacity + ")"));
            document.add(new Paragraph("Date: " + date));
            document.add(new Paragraph("Time: " + slot));
            document.add(new Paragraph("Course: " + menu));
            document.add(new Paragraph("Food: " + food));
            document.add(new Paragraph("Allergy: " + allergy));
            document.add(new Paragraph("Price: ₹ " + price));
            document.add(new Paragraph("-----------------------------------"));
            document.add(new Paragraph("Status: CONFIRMED"));
            document.add(new Paragraph("Thank You for Choosing Us!"));
            document.add(new Paragraph("Visit Again!"));
            

            document.close();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}