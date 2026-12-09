package com.mycompany.hotelmumanage.filter;

import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;

// Filter cấp phát sẵn CSRF token cho toàn bộ ứng dụng
@WebFilter("/*")
public class CsrfFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        // Kiểm tra nếu request là HttpServletRequest
        if (request instanceof HttpServletRequest) {
            // Ép kiểu và tạo sẵn CSRF token trong session để các trang JSP sử dụng
            HttpServletRequest req = (HttpServletRequest) request;
            CsrfUtil.layToken(req.getSession());
        }

        // Cho request đi tiếp qua filter chain
        chain.doFilter(request, response);
    }
}
