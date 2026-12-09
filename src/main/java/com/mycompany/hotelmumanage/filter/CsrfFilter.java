package com.mycompany.hotelmumanage.filter;

import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

// Filter kiểm tra và cấp phát CSRF token cho toàn bộ ứng dụng
@WebFilter("/*")
public class CsrfFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        // Ép kiểu request sang HttpServletRequest để lấy method và session
        HttpServletRequest req = (HttpServletRequest) request;
        // Ép kiểu response sang HttpServletResponse để trả mã lỗi 403 khi cần
        HttpServletResponse resp = (HttpServletResponse) response;

        // Đặt mã hóa UTF-8 nếu chưa được thiết lập để đọc đúng tham số tiếng Việt
        if (req.getCharacterEncoding() == null) {
            req.setCharacterEncoding("UTF-8");
        }

        // Lấy tên phương thức HTTP của request (GET, POST, HEAD, OPTIONS...)
        String method = req.getMethod();

        // Nếu là request POST thì kiểm tra tính hợp lệ của CSRF token
        if ("POST".equalsIgnoreCase(method)) {
            // Gọi CsrfUtil để đối chiếu token gửi lên với token trong session
            if (!CsrfUtil.hopLe(req)) {
                // Trả lỗi 403 Forbidden và kết thúc luôn, không đi tiếp filter chain
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token không hợp lệ");
                return;
            }
        } else if ("GET".equalsIgnoreCase(method)) {
            // Lấy session hiện tại hoặc tạo mới nếu chưa đăng nhập
            HttpSession session = req.getSession(true);
            // Tạo sẵn CSRF token trong session để các trang JSP sử dụng
            CsrfUtil.layToken(session);
        }

        // Cho request đi tiếp (POST hợp lệ, GET hoặc các method khác như HEAD, OPTIONS)
        chain.doFilter(request, response);
    }
}
