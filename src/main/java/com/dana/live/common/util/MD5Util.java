package com.dana.live.common.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * MD5加密工具类
 */
public class MD5Util {
    private static final char[] HEX_DIGITS = {
            '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'
    };

    /**
     * 对输入字符串进行MD5加密，并转为大写格式
     * @param input 待加密字符串
     * @return 加密后的十六进制字符串
     */
    public static String md5(String input) {
        if (input == null) {
            return null;
        }

        try {
            // 获取MD5摘要算法实例
            MessageDigest md = MessageDigest.getInstance("MD5");

            // 使用UTF-8编码将字符串转换为字节数组
            byte[] inputBytes = input.getBytes("UTF-8");

            // 计算MD5哈希值
            byte[] digestBytes = md.digest(inputBytes);

            // 将字节数组转换为十六进制字符串
            return bytesToHexString(digestBytes);
        } catch (NoSuchAlgorithmException e) {
            // 理论上不会出现此异常，因为MD5是标准算法
            throw new RuntimeException("MD5算法不可用", e);
        } catch (Exception e) {
            throw new RuntimeException("MD5加密失败", e);
        }
    }

    /**
     * 将字节数组转换为十六进制字符串
     */
    private static String bytesToHexString(byte[] bytes) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);

        for (byte b : bytes) {
            // 取字节的高4位转换为十六进制字符
            sb.append(HEX_DIGITS[(b >> 4) & 0x0F]);

            // 取字节的低4位转换为十六进制字符
            sb.append(HEX_DIGITS[b & 0x0F]);
        }

        return sb.toString();
    }
}