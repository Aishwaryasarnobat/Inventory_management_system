 package com.mypackage.DAO;

import java.sql.*;
import com.mypackage.db.DBConnection;
import com.mypackage.model.Customer;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {

    public boolean addCustomer(Customer customer) {
        String sql = "INSERT INTO customers(first_name, last_name, customer_email, customer_phone, customer_address, customer_city, customer_country) VALUES(?,?,?,?,?,?,?)";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql);) {
            ps.setString(1, customer.getFirstName());
            ps.setString(2, customer.getLastName());
            ps.setString(3, customer.getCustomerEmail());
            ps.setString(4, customer.getCustomerPhone());
            ps.setString(5, customer.getCustomerAddress());
            ps.setString(6, customer.getCustomerCity());
            ps.setString(7, customer.getCustomerCountry());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error in addCustomer: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public List<Customer> getAllCustomers() {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customers";

        try (Connection conn = DBConnection.getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Customer c = new Customer();
                c.setCustomerId(rs.getInt("customer_id"));
                c.setFirstName(rs.getString("first_name"));
                c.setLastName(rs.getString("last_name"));
                c.setCustomerEmail(rs.getString("customer_email"));
                c.setCustomerPhone(rs.getString("customer_phone"));
                c.setCustomerAddress(rs.getString("customer_address"));
                c.setCustomerCity(rs.getString("customer_city"));
                c.setCustomerCountry(rs.getString("customer_country"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                c.setUpdatedAt(rs.getTimestamp("updated_at"));
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteCustomer(int id) {
        String sql = "DELETE FROM customers WHERE customer_id=?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Customer getCustomerById(int id) {
        String sql = "SELECT * FROM customers WHERE customer_id=?";
        Customer customer = null;
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    customer = new Customer();
                    customer.setCustomerId(rs.getInt("customer_id"));
                    customer.setFirstName(rs.getString("first_name"));
                    customer.setLastName(rs.getString("last_name"));
                    customer.setCustomerEmail(rs.getString("customer_email"));
                    customer.setCustomerPhone(rs.getString("customer_phone"));
                    customer.setCustomerAddress(rs.getString("customer_address"));
                    customer.setCustomerCity(rs.getString("customer_city"));
                    customer.setCustomerCountry(rs.getString("customer_country"));
                    customer.setCreatedAt(rs.getTimestamp("created_at"));
                    customer.setUpdatedAt(rs.getTimestamp("updated_at"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return customer;
    }

    public boolean updateCustomer(Customer customer) {
        String sql = "UPDATE customers SET first_name=?, last_name=?, customer_email=?, customer_phone=?, customer_address=?, customer_city=?, customer_country=? WHERE customer_id=?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, customer.getFirstName());
            ps.setString(2, customer.getLastName());
            ps.setString(3, customer.getCustomerEmail());
            ps.setString(4, customer.getCustomerPhone());
            ps.setString(5, customer.getCustomerAddress());
            ps.setString(6, customer.getCustomerCity());
            ps.setString(7, customer.getCustomerCountry());
            ps.setInt(8, customer.getCustomerId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Customer> getCustomerID() {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT customer_id, first_name, last_name FROM customers";

        try (Connection conn = DBConnection.getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Customer c = new Customer();
                c.setCustomerId(rs.getInt("customer_id"));
                c.setFirstName(rs.getString("first_name"));
                c.setLastName(rs.getString("last_name"));
                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
