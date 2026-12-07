
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Admin;

public class AdminDAO {

    public Admin validateAdmin(String username, String password) {

        Admin admin = null;

        try {
            Connection con = ConnectionManager.getConnection();

            String sql = "SELECT * FROM admins WHERE username=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                admin = new Admin();

                admin.setAdminId(rs.getInt("admin_id"));
                admin.setAdminName(rs.getString("admin_name"));
                admin.setUsername(rs.getString("username"));
                admin.setPassword(rs.getString("password"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
}
