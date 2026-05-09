package com.mypackage.DAO;

import com.mypackage.db.DBConnection;
import com.mypackage.model.Product;
import java.sql.*;
import java.util.*;

public class ProductDAO {

    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products (product_name, product_description, category_id, supplier_id, "
                + "purchase_price, selling_price, stock, product_status, min_stock_threshold) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, product.getProductName());
            ps.setString(2, product.getProductDescription());
            ps.setInt(3, product.getCategoryId());
            ps.setInt(4, product.getSupplierId());
            ps.setDouble(5, product.getPurchasePrice());
            ps.setDouble(6, product.getSellingPrice());
            ps.setInt(7, product.getProductQuantity());
            ps.setString(8, product.getProductStatus());
            ps.setInt(9, product.getMinStockThreshold());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error in addProduct: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.product_id, p.product_name, p.product_description, "
                + "c.category_name, s.supplier_name, "
                + "p.purchase_price, p.selling_price, p.stock, "
                + "p.product_status, p.min_stock_threshold, p.created_at, p.updated_at "
                + "FROM products p "
                + "LEFT JOIN categories c ON p.category_id = c.category_id "
                + "LEFT JOIN suppliers s ON p.supplier_id = s.supplier_id "
                + "WHERE p.is_deleted = FALSE";

        try (Connection conn = DBConnection.getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("product_id"));
                p.setProductName(rs.getString("product_name"));
                p.setProductDescription(rs.getString("product_description"));
                p.setCategoryName(rs.getString("category_name"));
                p.setSupplierName(rs.getString("supplier_name"));
                p.setPurchasePrice(rs.getDouble("purchase_price"));
                p.setSellingPrice(rs.getDouble("selling_price"));
                p.setProductQuantity(rs.getInt("stock"));
                p.setProductStatus(rs.getString("product_status"));
                p.setMinStockThreshold(rs.getInt("min_stock_threshold"));
                p.setCreatedAt(rs.getTimestamp("created_at"));
                p.setUpdatedAt(rs.getTimestamp("updated_at"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteProduct(int id) {
        String sql = "UPDATE products SET is_deleted = TRUE WHERE product_id = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Product getProductById(int id) {
        String sql = "SELECT p.product_id, p.product_name, p.product_description, "
                + "c.category_name, p.supplier_id, "
                + "p.purchase_price, p.selling_price, p.stock, "
                + "p.product_status, p.min_stock_threshold, p.created_at, p.updated_at "
                + "FROM products p "
                + "LEFT JOIN categories c ON p.category_id = c.category_id "
                + "WHERE p.product_id = ? AND p.is_deleted = FALSE";

        Product product = null;
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    product = new Product();
                    product.setProductId(rs.getInt("product_id"));
                    product.setProductName(rs.getString("product_name"));
                    product.setProductDescription(rs.getString("product_description"));
                    product.setCategoryName(rs.getString("category_name"));
                    product.setSupplierId(rs.getInt("supplier_id"));
                    product.setPurchasePrice(rs.getDouble("purchase_price"));
                    product.setSellingPrice(rs.getDouble("selling_price"));
                    product.setProductQuantity(rs.getInt("stock"));
                    product.setProductStatus(rs.getString("product_status"));
                    product.setMinStockThreshold(rs.getInt("min_stock_threshold"));
                    product.setCreatedAt(rs.getTimestamp("created_at"));
                    product.setUpdatedAt(rs.getTimestamp("updated_at"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return product;
    }

    public boolean updateProduct(Product product) {
        String sql = "UPDATE products SET product_name=?, product_description=?, category_id=?, supplier_id=?, "
                + "purchase_price=?, selling_price=?, stock=?, product_status=?, min_stock_threshold=?, "
                + "updated_at=NOW() WHERE product_id=? AND is_deleted=FALSE";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, product.getProductName());
            ps.setString(2, product.getProductDescription());
            ps.setInt(3, product.getCategoryId());
            ps.setInt(4, product.getSupplierId());
            ps.setDouble(5, product.getPurchasePrice());
            ps.setDouble(6, product.getSellingPrice());
            ps.setInt(7, product.getProductQuantity());
            ps.setString(8, product.getProductStatus());
            ps.setInt(9, product.getMinStockThreshold());
            ps.setInt(10, product.getProductId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
