package com.mycompany.hotelmumanage.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

// Lớp tiện ích tạo và kiểm tra CSRF token
public final class CsrfUtil {

    // Tên tham số gửi lên trong request
    public static final String TEN_THAM_SO = "csrfToken";
    // Tên attribute lưu token trong session
    public static final String TEN_SESSION = "csrfToken";

    // Bộ sinh số ngẫu nhiên an toàn dùng chung
    private static final SecureRandom NGAU_NHIEN = new SecureRandom();

    // Constructor private để chặn khởi tạo đối tượng
    private CsrfUtil() {
    }

    // Lấy token trong session hoặc sinh mới nếu chưa có
    public static String layToken(HttpSession session) {
        // Lấy dữ liệu token đang lưu trong session
        Object giaTri = session.getAttribute(TEN_SESSION);
        // Nếu đã có token hợp lệ dạng chuỗi thì trả về luôn
        if (giaTri != null && giaTri instanceof String) {
            return (String) giaTri;
        }

        // Tạo mảng 32 byte để chứa dữ liệu ngẫu nhiên
        byte[] bytes = new byte[32];
        // Sinh ngẫu nhiên 32 byte bằng SecureRandom
        NGAU_NHIEN.nextBytes(bytes);
        // Mã hóa Base64 URL không padding thành chuỗi token
        String token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);

        // Lưu token mới vào session
        session.setAttribute(TEN_SESSION, token);
        // Trả về token vừa tạo
        return token;
    }

    // Kiểm tra CSRF token từ request có khớp với session không
    public static boolean hopLe(HttpServletRequest request) {
        // Lấy session hiện có, không tự tạo mới nếu chưa có
        HttpSession session = request.getSession(false);
        // Nếu chưa có session thì không hợp lệ
        if (session == null) {
            return false;
        }

        // Lấy token trong session dưới dạng Object
        Object objSession = session.getAttribute(TEN_SESSION);
        // Kiểm tra token trong session khác null và là String
        if (objSession == null || !(objSession instanceof String)) {
            return false;
        }
        // Ép kiểu token trong session sang String
        String tokenSession = (String) objSession;

        // Lấy token gửi lên từ tham số request
        String tokenGuiLen = request.getParameter(TEN_THAM_SO);
        // Nếu không có token gửi lên thì không hợp lệ
        if (tokenGuiLen == null) {
            return false;
        }

        // So sánh an toàn hai mảng byte UTF-8 bằng MessageDigest.isEqual
        return MessageDigest.isEqual(
                tokenSession.getBytes(StandardCharsets.UTF_8),
                tokenGuiLen.getBytes(StandardCharsets.UTF_8)
        );
    }
}
