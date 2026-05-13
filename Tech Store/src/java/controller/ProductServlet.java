package controller;

import dao.ProductDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Product;
import model.User;

@WebServlet(name = "ProductServlet", urlPatterns = {"/ProductServlet"})
public class ProductServlet extends HttpServlet {

    private final ProductDAO dao = new ProductDAO();
    private static final int PAGE_SIZE = 6;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "home";
        }

        try {
            switch (action) {
                case "home":
                    showHome(request, response);
                    break;
                case "search":
                    searchProducts(request, response);
                    break;
                case "category":
                    filterByCategory(request, response);
                    break;
                case "details":
                    showDetails(request, response);
                    break;
                case "setup":
                    if (isAdmin(request)) {
                        request.getRequestDispatcher("/product/productSetup.jsp").forward(request, response);
                    } else {
                        request.setAttribute("errorMessage", "Bạn không có quyền truy cập chức năng này. Chỉ Admin mới được thêm sản phẩm.");
                        request.getRequestDispatcher("/error.jsp").forward(request, response);
                    }
                    break;
                default:
                    showHome(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Đã xảy ra lỗi: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("insert".equals(action)) {
            if (isAdmin(request)) {
                insertProduct(request, response);
            } else {
                request.setAttribute("errorMessage", "Bạn không có quyền thực hiện chức năng này. Chỉ Admin mới được thêm sản phẩm.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }
        } else {
            doGet(request, response);
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("acc");
            if (user != null && "ADMIN".equalsIgnoreCase(user.getRole())) {
                return true;
            }
        }
        return false;
    }

    private void showHome(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pageStr = request.getParameter("page");
        int page = 1;
        if (pageStr != null) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        List<Product> list = dao.getProductsPaginated(page, PAGE_SIZE);
        int totalProducts = dao.getTotalProducts();
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        
        List<String> categories = dao.getAllCategories();
        request.setAttribute("productList", list);
        request.setAttribute("categories", categories);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("pageTitle", "Sản phẩm nổi bật");
        request.getRequestDispatcher("/product/home.jsp").forward(request, response);
    }

    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        
        String pageStr = request.getParameter("page");
        int page = 1;
        if (pageStr != null) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        List<Product> list = dao.searchProductsPaginated(keyword.trim(), page, PAGE_SIZE);
        int totalProducts = dao.getTotalSearchResults(keyword.trim());
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        
        List<String> categories = dao.getAllCategories();
        request.setAttribute("productList", list);
        request.setAttribute("categories", categories);
        request.setAttribute("keyword", keyword);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("pageTitle", "Kết quả tìm kiếm cho: " + keyword);
        request.getRequestDispatcher("/product/home.jsp").forward(request, response);
    }

    private void filterByCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String category = request.getParameter("type");
        if (category == null || category.trim().isEmpty()) {
            showHome(request, response);
            return;
        }
        
        String pageStr = request.getParameter("page");
        int page = 1;
        if (pageStr != null) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        List<Product> list = dao.getProductsByCategoryPaginated(category.trim(), page, PAGE_SIZE);
        int totalProducts = dao.getTotalProductsByCategory(category.trim());
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        
        List<String> categories = dao.getAllCategories();
        request.setAttribute("productList", list);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategory", category);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("pageTitle", "Danh mục: " + category);
        request.getRequestDispatcher("/product/home.jsp").forward(request, response);
    }

    private void showDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("productId");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect("ProductServlet?action=home");
            return;
        }
        try {
            long productId = Long.parseLong(idStr.trim());
            Product product = dao.getProductById(productId);
            if (product != null) {
                List<Product> relatedProducts = dao.getRelatedProducts(productId, product.getProductType(), 4);
                request.setAttribute("product", product);
                request.setAttribute("relatedProducts", relatedProducts);
                request.getRequestDispatcher("/product/productDetails.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Không tìm thấy sản phẩm.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("ProductServlet?action=home");
        }
    }

    private void insertProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("productId");
        String name = request.getParameter("productName");
        String description = request.getParameter("description");
        String type = request.getParameter("productType");
        String priceStr = request.getParameter("price");
        String imageUrl = request.getParameter("imageUrl");

        StringBuilder errors = new StringBuilder();
        if (idStr == null || idStr.trim().isEmpty()) {
            errors.append("Mã sản phẩm là bắt buộc. ");
        }
        if (name == null || name.trim().isEmpty()) {
            errors.append("Tên sản phẩm là bắt buộc. ");
        }
        if (priceStr == null || priceStr.trim().isEmpty()) {
            errors.append("Giá là bắt buộc. ");
        }

        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString());
            request.getRequestDispatcher("/product/productSetup.jsp").forward(request, response);
            return;
        }

        try {
            Product product = new Product();
            product.setProductId(Long.parseLong(idStr.trim()));
            product.setProductName(name.trim());
            product.setDescription(description != null ? description.trim() : "");
            product.setProductType(type != null ? type.trim() : "");
            product.setPrice(Double.parseDouble(priceStr.trim()));
            product.setImageUrl(imageUrl != null ? imageUrl.trim() : "");

            boolean success = dao.insertProduct(product);

            if (success) {
                List<Product> list = dao.getAllProducts();
                request.setAttribute("productList", list);
                request.setAttribute("pageTitle", "Sản phẩm nổi bật");
                request.setAttribute("successMessage", "Thêm sản phẩm thành công!");
                request.getRequestDispatcher("/product/home.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Thêm sản phẩm thất bại. Mã sản phẩm có thể đã tồn tại.");
                request.getRequestDispatcher("/product/productSetup.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Mã sản phẩm hoặc giá không hợp lệ.");
            request.getRequestDispatcher("/product/productSetup.jsp").forward(request, response);
        }
    }
}
