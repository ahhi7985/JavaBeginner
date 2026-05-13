package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import model.Cart;
import model.Customer;
import model.LineItem;
import utils.DBContext;

public class OrderDAO {

    public long placeOrder(Customer customer, Cart cart) {
        Connection conn = null;
        PreparedStatement psCustomer = null;
        PreparedStatement psOrder = null;
        PreparedStatement psDetail = null;
        ResultSet rsCustomer = null;
        ResultSet rsOrder = null;
        long orderId = -1;

        try {
            conn = DBContext.getConnection();
            conn.setAutoCommit(false);

            String sqlCustomer = "INSERT INTO Customers (customer_name, email, address, phone, note) "
                               + "VALUES (?, ?, ?, ?, ?)";
            psCustomer = conn.prepareStatement(sqlCustomer, Statement.RETURN_GENERATED_KEYS);
            psCustomer.setString(1, customer.getCustomerName());
            psCustomer.setString(2, customer.getEmail());
            psCustomer.setString(3, customer.getAddress());
            psCustomer.setString(4, customer.getPhone());
            psCustomer.setString(5, customer.getNote());
            psCustomer.executeUpdate();

            rsCustomer = psCustomer.getGeneratedKeys();
            long customerId = -1;
            if (rsCustomer.next()) {
                customerId = rsCustomer.getLong(1);
            }

            if (customerId == -1) {
                conn.rollback();
                return -1;
            }

            String sqlOrder = "INSERT INTO Orders (customer_id, order_date, total_amount) "
                            + "VALUES (?, GETDATE(), ?)";
            psOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            psOrder.setLong(1, customerId);
            psOrder.setDouble(2, cart.getTotalAmount());
            psOrder.executeUpdate();

            rsOrder = psOrder.getGeneratedKeys();
            if (rsOrder.next()) {
                orderId = rsOrder.getLong(1);
            }

            if (orderId == -1) {
                conn.rollback();
                return -1;
            }

            String sqlDetail = "INSERT INTO OrderDetails (order_id, product_id, quantity, unit_price, line_total) "
                             + "VALUES (?, ?, ?, ?, ?)";
            psDetail = conn.prepareStatement(sqlDetail);
            for (LineItem item : cart.getItems().values()) {
                psDetail.setLong(1, orderId);
                psDetail.setLong(2, item.getProduct().getProductId());
                psDetail.setInt(3, item.getQuantity());
                psDetail.setDouble(4, item.getProduct().getPrice());
                psDetail.setDouble(5, item.getLineTotal());
                psDetail.addBatch();
            }
            psDetail.executeBatch();

            conn.commit();

        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            orderId = -1;
        } finally {
            try { if (rsCustomer != null) rsCustomer.close(); } catch (Exception e) {}
            try { if (rsOrder != null) rsOrder.close(); } catch (Exception e) {}
            try { if (psCustomer != null) psCustomer.close(); } catch (Exception e) {}
            try { if (psOrder != null) psOrder.close(); } catch (Exception e) {}
            try { if (psDetail != null) psDetail.close(); } catch (Exception e) {}
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        return orderId;
    }
}
