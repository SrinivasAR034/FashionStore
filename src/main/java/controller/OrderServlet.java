package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.CartDAO;
import dao.OrderDAO;
import model.Cart;
import model.Order;
import model.OrderItem;
import model.User;

@WebServlet({"/place-order", "/my-orders", "/order-success"})
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CartDAO cartDAO;
    private OrderDAO orderDAO;

    @Override
    public void init() {
        cartDAO = new CartDAO();
        orderDAO = new OrderDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Please login to view orders");
            return;
        }

        User user = (User) session.getAttribute("user");

        if ("/my-orders".equals(path)) {
            List<Order> orders = orderDAO.getOrdersByUserId(user.getUserId());
            
            // Also fetch items for each order
            for (Order order : orders) {
                List<OrderItem> items = orderDAO.getOrderItemsByOrderId(order.getOrderId());
                order.setOrderItems(items);
            }
            
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/my-orders.jsp").forward(request, response);
            
        } else if ("/order-success".equals(path)) {
            request.getRequestDispatcher("/order-success.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if ("/place-order".equals(path)) {
            User user = (User) session.getAttribute("user");
            String deliveryAddress = request.getParameter("deliveryAddress");
            String paymentMethod = request.getParameter("paymentMethod");
            
            List<Cart> cartItems = cartDAO.getCartItemsByUserId(user.getUserId());
            if (cartItems.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }
            
            double totalAmount = 0;
            List<OrderItem> orderItems = new ArrayList<>();
            
            for (Cart item : cartItems) {
                double price = item.getProduct().getDiscountPrice() > 0 ? item.getProduct().getDiscountPrice() : item.getProduct().getPrice();
                totalAmount += price * item.getQuantity();
                
                OrderItem orderItem = new OrderItem();
                orderItem.setProductId(item.getProductId());
                orderItem.setQuantity(item.getQuantity());
                orderItem.setPrice(price);
                orderItems.add(orderItem);
            }
            
            Order order = new Order();
            order.setUserId(user.getUserId());
            order.setTotalAmount(totalAmount);
            order.setPaymentMethod(paymentMethod);
            order.setDeliveryAddress(deliveryAddress);
            
            int orderId = orderDAO.placeOrder(order, orderItems);
            
            if (orderId > 0) {
                cartDAO.clearCart(user.getUserId());
                response.sendRedirect(request.getContextPath() + "/order-success?orderId=" + orderId);
            } else {
                response.sendRedirect(request.getContextPath() + "/checkout?error=Failed to place order");
            }
        }
    }
}
