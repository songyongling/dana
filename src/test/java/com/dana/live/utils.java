// package com.dana.live;

// import io.jsonwebtoken.SignatureAlgorithm;
// import io.jsonwebtoken.io.Encoders;
// import io.jsonwebtoken.security.Keys;
// import org.junit.jupiter.api.Test;

// import javax.crypto.SecretKey;

// public class utils {

//     @Test
//     public void test() {
//         // 生成符合HS512要求的安全密钥
//         SecretKey secretKey = Keys.secretKeyFor(SignatureAlgorithm.HS512);
// // 将密钥转换为Base64字符串以便存储
//         String base64Key = Encoders.BASE64.encode(secretKey.getEncoded());
//         System.out.println("生成的安全密钥: " + base64Key);
//     }
// }
