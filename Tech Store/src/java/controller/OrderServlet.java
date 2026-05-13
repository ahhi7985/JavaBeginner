package controller;

import dao.OrderDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Cart;
import model.Customer;

@WebServlet(name = "OrderServlet", urlPatterns = {"/OrderServlet"})
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            request.setAttribute("errorMessage", "Giỏ hàng trống. Vui lòng thêm sản phẩm trước khi đặt hàng.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        String customerName = request.getParameter("customerName");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String note = request.getParameter("note");

        StringBuilder errors = new StringBuilder();
        if (customerName == null || customerName.trim().isEmpty()) {
            errors.append("Họ tên là bắt buộc. ");
        }
        if (email == null || email.trim().isEmpty()) {
            errors.append("Email là bắt buộc. ");
        }
        if (address == null || address.trim().isEmpty()) {
            errors.append("Địa chỉ là bắt buộc. ");
        }
        if (phone == null || phone.trim().isEmpty()) {
            errors.append("Số điện thoại là bắt buộc. ");
        }

        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString());
            request.getRequestDispatcher("/cart/manageCart.jsp").forward(request, response);
            return;
        }

        Customer customer = new Customer();
        customer.setCustomerName(customerName.trim());
        customer.setEmail(email.trim());
        customer.setAddress(address.trim());
        customer.setPhone(phone.trim());
        customer.setNote(note != null ? note.trim() : "");

        try {
            OrderDAO orderDAO = new OrderDAO();
            long orderId = orderDAO.placeOrder(customer, cart);

            if (orderId > 0) {
                request.setAttribute("customerName", customerName);
                request.setAttribute("orderId", orderId);
                request.setAttribute("totalAmount", cart.getTotalAmount());

                session.removeAttribute("cart");

                request.getRequestDispatcher("cart/orderSuccess.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Đặt hàng thất bại. Vui lòng thử lại.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi xử lý đơn hàng: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("ShoppingCartServlet?action=view");
    }
}
