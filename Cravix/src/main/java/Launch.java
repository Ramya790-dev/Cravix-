

import java.sql.Connection;
import com.tap.util.DBConnection;

public class Launch {

    public static void main(String[] args) {

        Connection con = DBConnection.getConnection();

        if (con == null) {
            System.out.println("Connection Failed");
        } else {
            System.out.println("Connection Successful");
        }
    }
}