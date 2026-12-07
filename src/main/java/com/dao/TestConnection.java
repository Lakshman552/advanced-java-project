
package com.dao;

import java.sql.Connection;

public class TestConnection {

    public static void main(String[] args) {

        Connection con = ConnectionManager.getConnection();

        if (con != null) {
            System.out.println("Course Registration Database Connected!");
        } else {
            System.out.println("Database Connection Failed!");
        }
    }
}
