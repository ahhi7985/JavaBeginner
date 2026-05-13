package controller;

import dao.ProductDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Cart;
import model.Product;

@WebServlet(name = "ShoppingCartServlet", urlPatterns = {"/ShoppingCartServlet"})
public class ShoppingCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }

        HttpSession session = request.getSession();
        if (session.getAttribute("acc") == null) {
            String queryString = request.getQueryString();
            String redirectUrl = request.getContextPath() + "/ShoppingCartServlet";
            if (queryString != null) {
                redirectUrl += "?" + queryString;
            }
            session.setAttribute("redirectAfterLogin", redirectUrl);
            session.setAttribute("loginMessage", "Bạn cần đăng nhập để thêm sản phẩm vào giỏ hàng!");
            response.sendRedirect(request.getContextPath() + "/LoginServlet");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        try {
            switch (action) {
                case "add":
                    addToCart(request, response, cart, session);
                    break;
                case "remove":
                    removeFromCart(request, response, cart, session);
                    break;
                case "view":
                    request.getRequestDispatcher("/cart/manageCart.jsp").forward(request, response);
                    break;
                default:
                    request.getRequestDispatcher("/cart/manageCart.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi giỏ hàng: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        if ("update".equals(action)) {
            updateCart(request, response, cart, session);
        } else {
            doGet(request, response);
        }
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response,
                           Cart cart, HttpSession session) throws ServletException, IOException {
        String idStr = request.getParameter("productId");
        String buyNow = request.getParameter("buyNow");
        
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                long productId = Long.parseLong(idStr);
                ProductDAO productDAO = new ProductDAO();
                Product product = productDAO.getProductById(productId);
                if (product != null) {
                    cart.addItem(product);
                    session.setAttribute("cart", cart);
                    
                    if ("true".equals(buyNow)) {
                        response.sendRedirect("ShoppingCartServlet?action=view");
                        return;
                    }
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        String referer = request.getHeader("Referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer);
        } else {
            response.sendRedirect("ProductServlet?action=home");
        }
    }

    private void removeFromCart(HttpServletRequest request, HttpServletResponse response,
                                Cart cart, HttpSession session) throws ServletException, IOException {
        String idStr = request.getParameter("productId");
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                long productId = Long.parseLong(idStr);
                cart.removeItem(productId);
                session.setAttribute("cart", cart);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("ShoppingCartServlet?action=view");
    }

    private void updateCart(HttpServletRequest request, HttpServletResponse response,
                            Cart cart, HttpSession session) throws ServletException, IOException {
        String[] productIds = request.getParameterValues("productId");
        if (productIds != null) {
            for (String idStr : productIds) {
                try {
                    long productId = Long.parseLong(idStr);
                    String qtyStr = request.getParameter("quantity_" + productId);
                    if (qtyStr != null && !qtyStr.trim().isEmpty()) {
                        int quantity = Integer.parseInt(qtyStr.trim());
                        if (quantity > 0) {
                            cart.updateQuantity(productId, quantity);
                        }
                    }
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
            session.setAttribute("cart", cart);
        }
        response.sendRedirect("ShoppingCartServlet?action=view");
    }
}
