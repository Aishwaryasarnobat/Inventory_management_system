package com.mypackage.DAO;

import com.mypackage.db.DBConnection;
import com.mypackage.model.Order;

import java.sql.*;
import java.util.*;

public class OrderDAO {

    public int addOrder(Order order) {
        String sql = "INSERT INTO orders (customer_id, order_date, order_status, total_amount) VALUES (?, ?, ?, ?)";
        int generatedOrderId = -1;

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, order.getCustomerId());
            ps.setTimestamp(2, order.getOrderDate());
            ps.setString(3, order.getStatus());
            ps.setDouble(4, order.getTotalAmount());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        generatedOrderId = rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return generatedOrderId;
    }

    public boolean updateTotalAmount(int orderId, double totalAmount) {
        String sql = "UPDATE orders SET total_amount = ? WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, totalAmount);
            ps.setInt(2, orderId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.order_id, o.order_date, o.total_amount, o.order_status, "
                + "c.customer_id, c.first_name, c.last_name, "
                + "oi.order_item_id, oi.quantity, oi.price, "
                + "p.product_id, p.product_name "
                + "FROM orders o "
                + "JOIN customers c ON o.customer_id = c.customer_id "
                + "JOIN order_items oi ON o.order_id = oi.order_id "
                + "JOIN products p ON oi.product_id = p.product_id "
                + "ORDER BY o.order_id DESC";

        try (Connection conn = DBConnection.getConnection();PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("order_status"));

                o.setCustomerId(rs.getInt("customer_id"));
                o.setCustomerFirstName(rs.getString("first_name"));
                o.setCustomerLastName(rs.getString("last_name"));

                o.setProductId(rs.getInt("product_id"));
                o.setProductname(rs.getString("product_name"));
                o.setQuantity(rs.getInt("quantity"));
                o.setPrice(rs.getDouble("price"));

                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}
