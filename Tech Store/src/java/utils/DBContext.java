package utils;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * DBContext - utility class to get database connection
 * Change DB_NAME, DB_USER_NAME, DB_PASSWORD to match your SQL Server setup
 */
public class DBContext {

    private static final String DB_NAME = "TechStoreDB";
    private static final String DB_USER_NAME = "sa";
    private static final String DB_PASSWORD = "12345";

    /**
     * Get a connection to SQL Server database
     */
    public static Connection getConnection() throws Exception {
        Connection conn = null;
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String url = "jdbc:sqlserver://localhost:1433;databaseName=" + DB_NAME
                   + ";sendStringParametersAsUnicode=true";
        conn = DriverManager.getConnection(url, DB_USER_NAME, DB_PASSWORD);
        return conn;
    }
}
