package com.dana.live.utils;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Date;

public class DateUtils {

    public static String formatDate(Date date) {
        if (date == null) return null;
        LocalDate localDate = date.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        return localDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
    }

    public static Date formatDateTime(String timestampStr) {
        if (timestampStr == null || timestampStr.isEmpty()) {
            return null;
        }
        try {
            long timestamp = Long.parseLong(timestampStr);
            return new java.sql.Date(timestamp);
        } catch (NumberFormatException e) {
            // 日志记录
            return null;
        }
    }

    public static Date convertToDate(String dateStr) throws ParseException {
        // 定义支持的日期格式，先尝试带前导零的格式，再尝试不带前导零的格式
        SimpleDateFormat sdf1 = new SimpleDateFormat("yyyy-MM-dd");
        SimpleDateFormat sdf2 = new SimpleDateFormat("yyyy-M-d");

        try {
            // 先尝试解析"yyyy-MM-dd"格式（如2018-01-01）
            return sdf1.parse(dateStr);
        } catch (ParseException e) {
            // 解析失败则尝试"yyyy-M-d"格式（如2018-1-1）
            return sdf2.parse(dateStr);
        }
    }
}
