package dao;

import java.sql.*;
import model.Reservation;
import util.DBConnection;

public class ReservationDAO {

    public void book(Reservation r) throws Exception {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "INSERT INTO reservations(user_id,table_id,date,time_slot,menu_type,food_type,allergy_notes,status) VALUES(?,?,?,?,?,?,?,?)"
        );

        ps.setInt(1, r.userId);
        ps.setInt(2, r.tableId);
        ps.setString(3, r.date);
        ps.setString(4, r.timeSlot);
        ps.setString(5, r.menuType);
        ps.setString(6, r.foodType);
        ps.setString(7, r.allergyNotes);
        ps.setString(8, "booked");

        ps.executeUpdate();

        ps.close();
        con.close();
    }
}