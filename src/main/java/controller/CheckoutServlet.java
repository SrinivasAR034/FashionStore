package controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.CartDAO;
import model.Cart;
import model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Please login to checkout");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<Cart> cartItems = cartDAO.getCartItemsByUserId(user.getUserId());
        
        if (cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart?message=Your cart is empty");
            return;
        }

        double subtotal = 0;
        for (Cart item : cartItems) {
            double price = item.getProduct().getDiscountPrice() > 0 ? item.getProduct().getDiscountPrice() : item.getProduct().getPrice();
            subtotal += price * item.getQuantity();
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("totalAmount", subtotal);
        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
    }
}
