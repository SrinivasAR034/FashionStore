package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.UserDAO;
import model.User;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Please login to view profile");
            return;
        }

        // Just forward to profile.jsp, user info is in session
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        
        String action = request.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            
            user.setFullName(fullName);
            user.setPhone(phone);
            user.setAddress(address);
            
            boolean success = userDAO.updateUser(user);
            
            if (success) {
                session.setAttribute("user", user);
                request.setAttribute("successMessage", "Profile updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update profile.");
            }
        } else if ("changePassword".equals(action)) {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");
            
            if (user.getPassword().equals(currentPassword)) {
                if (newPassword.equals(confirmPassword)) {
                    user.setPassword(newPassword);
                    boolean success = userDAO.updateUser(user);
                    if (success) {
                        request.setAttribute("successMessage", "Password changed successfully!");
                    } else {
                        request.setAttribute("errorMessage", "Failed to change password.");
                    }
                } else {
                    request.setAttribute("errorMessage", "New passwords do not match.");
                }
            } else {
                request.setAttribute("errorMessage", "Incorrect current password.");
            }
        }
        
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}
