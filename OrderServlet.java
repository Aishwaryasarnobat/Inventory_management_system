package com.mypackage.Servlet;

import com.mypackage.DAO.OrderDAO;
import com.mypackage.DAO.OrderItemDAO;
import com.mypackage.model.Order;
import com.mypackage.model.OrderItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addOrder(request, response);
        }
        // you can add update/delete later
    }

    private void addOrder(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        try {
            int customerId = Integer.parseInt(request.getParameter("customerId"));
            String status = request.getParameter("orderStatus");

            // Get arrays from form (name="productId[]", etc.)
            String[] productIds = request.getParameterValues("productId[]");
            String[] quantities = request.getParameterValues("quantity[]");
            String[] prices = request.getParameterValues("price[]");
            String[] lineTotals = request.getParameterValues("lineTotal[]");

            // Step 1: Insert into orders table
            Order order = new Order();
            order.setCustomerId(customerId);
            order.setOrderDate(new Timestamp(System.currentTimeMillis()));
            order.setStatus(status);
            order.setTotalAmount(0.0); // temp, will update later

            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.addOrder(order);

            if (orderId == -1) {
                request.setAttribute("errorMessage", "Failed to create order.");
                request.getRequestDispatcher("manageOrders.jsp").forward(request, response);
                return;
            }

            // Step 2: Insert items into order_items
            OrderItemDAO itemDAO = new OrderItemDAO();
            double grandTotal = 0.0;

            for (int i = 0; i < productIds.length; i++) {
                int productId = Integer.parseInt(productIds[i]);
                int qty = Integer.parseInt(quantities[i]);
                double price = Double.parseDouble(prices[i]);
                double lineTotal = Double.parseDouble(lineTotals[i]);

                OrderItem item = new OrderItem();
                item.setOrderId(orderId);
                item.setProductId(productId);
                item.setQuantity(qty);
                item.setPrice(price);
                item.setLineTotal(lineTotal);

                itemDAO.addOrderItem(item);

                grandTotal += lineTotal;
            }

            // Step 3: Update total_amount in orders table
            orderDAO.updateTotalAmount(orderId, grandTotal);

            request.setAttribute("message", "Order placed successfully!");
            request.getRequestDispatcher("manageOrders.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error while placing order.");
            request.getRequestDispatcher("manageOrders.jsp").forward(request, response);
        }
    }
}
