package dao;

import java.sql.*;
import model.User;
import util.DBConnection;

public class UserDAO {

    public void register(User u) throws Exception {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(name,email,password) VALUES(?,?,?)"
        );

        ps.setString(1, u.name.trim());
        ps.setString(2, u.email.trim());
        ps.setString(3, u.password.trim());

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    public User login(String email, String password) throws Exception {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE email=? AND password=?"
        );

        ps.setString(1, email.trim());
        ps.setString(2, password.trim());

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            User u = new User();
            u.id = rs.getInt("id");
            u.name = rs.getString("name");
            u.email = rs.getString("email");
            return u;
        }

        rs.close();
        ps.close();
        con.close();
        return null;
    }
}