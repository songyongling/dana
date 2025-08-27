package com.dana.live.common;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Component;

import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;
import java.util.Date;

/**
 * 邮件发送服务
 */
@Component
public class EmailService {
    private static final Logger logger = LoggerFactory.getLogger(EmailService.class);

    @Autowired
    private JavaMailSender mailSender;

    @Value("${spring.mail.from}")
    private String from;

    public void sendVerificationCode(String to, String code) throws MessagingException {
        MimeMessage message = mailSender.createMimeMessage();
        MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
        helper.setSubject("Dana Live Verification Code");
        String htmlContent = String.format(
                "<html><body>" +
                        "<h2>Dana Live Verification Code</h2>" +
                        "<p>Your verification code is: <strong>%s</strong></p>" +
                        "<p>The code is valid for 5 minutes. Please do not share it with anyone.</p>" +
                        "<p>If this was not your operation, please ignore this email.</p>" +
                        "</body></html>",
                code);
        helper.setText(htmlContent, true); // true 表示 HTML
        helper.setTo(to);
        helper.setFrom(from);
        helper.setSentDate(new Date());
        mailSender.send(message);
        logger.info("验证码邮件已发送至: {}, 验证码: {}", to, code);
    }
}
