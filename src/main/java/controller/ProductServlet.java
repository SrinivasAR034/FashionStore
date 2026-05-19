package controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.CategoryDAO;
import dao.ProductDAO;
import model.Category;
import model.Product;

@WebServlet({"/home", "/products", "/product-details", "/search"})
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        
        // Always load categories for navbar
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);

        if ("/home".equals(path)) {
            List<Product> products = productDAO.getAllProducts();
            // In a real app, maybe only show featured/new arrivals
            request.setAttribute("products", products);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            
        } else if ("/products".equals(path)) {
            String categoryIdParam = request.getParameter("category");
            List<Product> products;
            
            if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
                int categoryId = Integer.parseInt(categoryIdParam);
                products = productDAO.getProductsByCategory(categoryId);
            } else {
                products = productDAO.getAllProducts();
            }
            
            request.setAttribute("products", products);
            request.getRequestDispatcher("/products.jsp").forward(request, response);
            
        } else if ("/product-details".equals(path)) {
            String productIdParam = request.getParameter("id");
            if (productIdParam != null && !productIdParam.isEmpty()) {
                int productId = Integer.parseInt(productIdParam);
                Product product = productDAO.getProductById(productId);
                
                if (product != null) {
                    request.setAttribute("product", product);
                    // Fetch related products (same category)
                    List<Product> relatedProducts = productDAO.getProductsByCategory(product.getCategoryId());
                    request.setAttribute("relatedProducts", relatedProducts);
                    request.getRequestDispatcher("/product-details.jsp").forward(request, response);
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/products");
            
        } else if ("/search".equals(path)) {
            String query = request.getParameter("q");
            List<Product> products = productDAO.searchProducts(query);
            request.setAttribute("products", products);
            request.setAttribute("searchQuery", query);
            request.getRequestDispatcher("/products.jsp").forward(request, response);
        }
    }
}
