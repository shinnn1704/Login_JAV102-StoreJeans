package com.example;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class UserStore {
    private static final Map<String, String> USERS = new ConcurrentHashMap<>();

    static {
        USERS.put("admin", "123456");
    }

    public static boolean check(String username, String password) {
        return username != null && password != null && password.equals(USERS.get(username));
    }

    // trả về false nếu tài khoản đã tồn tại
    public static boolean register(String username, String password) {
        return USERS.putIfAbsent(username, password) == null;
    }
}