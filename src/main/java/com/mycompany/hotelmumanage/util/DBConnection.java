package com.mycompany.hotelmumanage.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {

    private static final String FILE_CAU_HINH = "db.properties";
    private static final Properties PROPS = new Properties();
    private static final String LOI_CAU_HINH;
    private static final IOException LOI_DOC_FILE;

    static {
        String loi = null;
        IOException loiDoc = null;
        try (InputStream in = DBConnection.class.getClassLoader().getResourceAsStream(FILE_CAU_HINH)) {
            if (in == null) {
                loi = "Khong tim thay file cau hinh " + FILE_CAU_HINH;
            } else {
                PROPS.load(in);
            }
        } catch (IOException e) {
            loi = "Khong doc duoc file cau hinh " + FILE_CAU_HINH + ": " + e.getMessage();
            loiDoc = e;
        }
        LOI_CAU_HINH = loi;
        LOI_DOC_FILE = loiDoc;
    }

    public static Connection getConnection() throws SQLException {
        if (LOI_CAU_HINH != null) {
            if (LOI_DOC_FILE != null) {
                throw new SQLException(LOI_CAU_HINH, LOI_DOC_FILE);
            }
            throw new SQLException(LOI_CAU_HINH);
        }

        String url = PROPS.getProperty("db.url");
        if (url == null || url.isBlank()) {
            throw new SQLException("Thieu khoa db.url trong file " + FILE_CAU_HINH);
        }
        String user = PROPS.getProperty("db.user");
        if (user == null || user.isBlank()) {
            throw new SQLException("Thieu khoa db.user trong file " + FILE_CAU_HINH);
        }
        String password = PROPS.getProperty("db.password");
        if (password == null) {
            throw new SQLException("Thieu khoa db.password trong file " + FILE_CAU_HINH);
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Khong tim thay driver JDBC com.mysql.cj.jdbc.Driver", e);
        }

        return DriverManager.getConnection(url.trim(), user.trim(), password);
    }

    // Chạy thử kiểm tra kết nối
    public static void main(String[] args) throws SQLException {
        try (Connection c = getConnection()) {
            System.out.println("Kết nối thành công!");
        }
    }
}