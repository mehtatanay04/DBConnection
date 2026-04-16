package test_SecE;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionCall {

    static Connection connection;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_1?useSSL=false&serverTimezone=UTC",
                "root",
                "tanay@04"
            );

        } catch (Exception e) {
            System.out.println(e);
        }
        return connection;
    }
}
