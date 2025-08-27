package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.common.*;
import com.dana.live.common.constants.RedisKeyConstants;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.response.OpenAppResponse;
import com.dana.live.security.jwt.JwtUtils;
import com.dana.live.security.services.UserDetailsImpl;
import com.dana.live.service.AccountSessionService;
import com.dana.live.service.ImService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.*;
import java.util.concurrent.TimeUnit;

@Service
public class AccountSessionServiceImpl implements AccountSessionService {
    private static final Logger logger = LoggerFactory.getLogger(AccountSessionServiceImpl.class);

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private ImUserMapper imUserMapper;

    @Autowired
    private ImService imService;

    @Autowired
    private SmsCodeMapper smsCodeMapper;

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private RoomUserMapper roomUserMapper;

    @Autowired
    private AliyunSmsClient aliyunSmsClient;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JwtUtils jwtUtils;

    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    @Autowired
    private SnowflakeIdGenerator idGenerator;

    @Value("${app.sms.code.expire-minutes:5}")
    private int smsCodeExpireMinutes;

    @Value("${app.jwt.expirationMs}")
    private int jwtExpirationMs;

    @Value("${env}")
    private String env;

    @Override
    public Result<String> sendSmsCaptcha(String phone, String type, String deviceId) {
        if (!StringUtils.hasText(phone)) {
            return Result.error(ErrorCode.PARAM_ERROR, "Phone number cannot be empty");
        }

        if (!StringUtils.hasText(type)) {
            return Result.error(ErrorCode.PARAM_ERROR, "Type cannot be empty");
        }

        // 检查用户是否存在
        Optional<User> userOptional = userMapper.findByPhone(phone);
        boolean userExists = userOptional.isPresent();
        User user = userExists ? userOptional.get() : null;

        String hasPassword = "0";

        // 1: login, 2: forgot password
        if ("1".equals(type)) {
            // 登录验证码：如果用户未注册，自动转为注册验证码
            if (!userExists) {
                logger.info("User not registered for phone: {}, sending registration verification code", phone);
                // 继续执行发送验证码逻辑，不返回错误
            } else {
                // 用户已注册，检查密码是否设置
                if (!StringUtils.hasText(user.getPassword())) {
                    hasPassword = "1";
                }
                // 检查账户状态
                if (user.getStatus() != null && user.getStatus() == 0) {
                    return Result.error(ErrorCode.OPERATION_DENIED, "Account is disabled");
                }
            }
        } else if ("2".equals(type)) {
            // 忘记密码：必须已注册
            if (!userExists) {
                return Result.error(ErrorCode.USER_NOT_FOUND, "User not registered");
            }
            if (user.getStatus() != null && user.getStatus() == 0) {
                return Result.error(ErrorCode.OPERATION_DENIED, "Account is disabled");
            }
        }

        // Generate 6-digit random code
        String code = "123456";
        if ("prod".equals(env)) {
            code = generateRandomCode(6);
        }

        // Set expiration time
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.MINUTE, smsCodeExpireMinutes);
        Date expireTime = calendar.getTime();

        try {
            // Send code
            if ("prod".equals(env)) {
                aliyunSmsClient.sendVerificationCode(phone, code);
            } else {
                logger.info("Test environment, SMS not sent");
            }

            // Save code to database
            SmsCode smsCode = new SmsCode();
            smsCode.setPhone(phone);
            smsCode.setCode(code);
            smsCode.setExpireTime(expireTime);

            Optional<SmsCode> existingCode = smsCodeMapper.findByPhone(phone);
            if (existingCode.isPresent()) {
                smsCode.setId(existingCode.get().getId());
                smsCodeMapper.updateById(smsCode);
            } else {
                smsCode.setId(idGenerator.nextId());
                smsCodeMapper.insert(smsCode);
            }

            return Result.success(hasPassword);
        } catch (Exception e) {
            logger.error("Failed to send verification code: {}", e.getMessage(), e);
            return Result.error(ErrorCode.SYSTEM_ERROR, "Failed to send verification code, please try again later");
        }
    }

    @Override
    public String loginByPassword(String phone, String password, String deviceId) {
        if (!StringUtils.hasText(phone) || !StringUtils.hasText(password)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Phone number or password cannot be empty");
        }

        Optional<User> userOptional = userMapper.findByPhone(phone);
        if (!userOptional.isPresent()) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "User does not exist");
        }

        User user = userOptional.get();

        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);

        // Generate JWT token
        String jwt = jwtUtils.generateJwtToken(authentication);

        // Cache device info
        if (StringUtils.hasText(deviceId)) {
            redisTemplate.opsForValue().set(
                    RedisKeyConstants.USER_WALLET + user.getId() + ":" + deviceId,
                    deviceId,
                    jwtExpirationMs, TimeUnit.MILLISECONDS);
        }

        return jwt;
    }

    /**
     * Generate a random number verification code of a specified length
     *
     * @param length Verification code length
     * @return Random verification code
     */
    private String generateRandomCode(int length) {
        Random random = new Random();
        StringBuilder builder = new StringBuilder();
        for (int i = 0; i < length; i++) {
            builder.append(random.nextInt(10));
        }
        return builder.toString();
    }

    @Override
    public Map<String, String> smsLogin(String phone, String code, String deviceId) {
        if (!StringUtils.hasText(phone) || !StringUtils.hasText(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Phone number or verification code cannot be empty");
        }

        // Check code
        Optional<SmsCode> smsCodeOptional = smsCodeMapper.findByPhone(phone);
        if (!smsCodeOptional.isPresent()) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Verification code does not exist");
        }

        SmsCode smsCode = smsCodeOptional.get();
        if (new Date().after(smsCode.getExpireTime())) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Verification code has expired");
        }

        if (!smsCode.getCode().equals(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Verification code is incorrect");
        }

        User user;
        Optional<User> userOptional = userMapper.findByPhone(phone);

        if (!userOptional.isPresent()) {
            // Not registered, auto register
            user = new User();
            user.setId(idGenerator.nextId());
            user.setPhone(phone);
            user.setUsername("user" + phone.substring(Math.max(0, phone.length() - 4)));
            user.setStatus(1);
            user.setIsPrivate(0);
            user.setFollowCount(0);
            user.setFollowerCount(0);
            user.setCreateTime(new Date());
            user.setFirstLoginTime(new Date());

            userMapper.insert(user);
        } else {
            user = userOptional.get();
            if (user.getPassword() != null) {
                throw new BusinessException(ErrorCode.PARAM_ERROR, "Password already set, please login with password");
            }
            userMapper.updateById(user);
        }

        insertImUser(user, user.getUsername());
        insertRoomAndUserRoom(user.getId(), user.getUsername());
        // Delete code after login
        smsCodeMapper.deleteByPhone(phone);

        // Authenticate
        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);

        // Generate JWT
        String jwt = jwtUtils.generateJwtToken(authentication);

        // Cache device info
        if (StringUtils.hasText(deviceId)) {
            redisTemplate.opsForValue().set(
                    RedisKeyConstants.USER_WALLET + user.getId() + ":" + deviceId,
                    deviceId,
                    jwtExpirationMs, TimeUnit.MILLISECONDS);
        }

        Map<String, String> result = new HashMap<>();
        result.put("loginToken", jwt);

        return result;
    }

    @Override
    public Result<String> pwdUpdateLogin(String phone, String changePasswordToken, String password, String deviceId) {
        if (!StringUtils.hasText(phone) || !StringUtils.hasText(changePasswordToken) || !StringUtils.hasText(password)) {
            return Result.error("Parameters cannot be empty");
        }

        // Validate token validity
        String tokenKey = "pwd_update_token:" + phone;
        String savedToken = (String) redisTemplate.opsForValue().get(tokenKey);

        if (savedToken == null || !savedToken.equals(changePasswordToken)) {
            return Result.error("Reset password token is invalid or expired");
        }

        // Find user
        Optional<User> userOptional = userMapper.findByPhone(phone);
        if (!userOptional.isPresent()) {
            return Result.error("User does not exist");
        }

        User user = userOptional.get();

        // Update password
        user.setPassword(passwordEncoder.encode(password));
        user.setUpdateTime(new Date());
        userMapper.updateById(user);

        // Delete token
        redisTemplate.delete(tokenKey);

        // Generate login token
        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);

        String jwt = jwtUtils.generateJwtToken(authentication);

        return Result.success(jwt);
    }

    @Override
    public Result<String> pwdUpdate(String phone, String code, String password, String deviceId) {
        if (!StringUtils.hasText(phone) || !StringUtils.hasText(code) || !StringUtils.hasText(password)) {
            return Result.error("Parameters cannot be empty");
        }

        // Check code
        Optional<SmsCode> smsCodeOptional = smsCodeMapper.findByPhone(phone);
        if (!smsCodeOptional.isPresent()) {
            return Result.error("Verification code does not exist");
        }

        SmsCode smsCode = smsCodeOptional.get();
        if (new Date().after(smsCode.getExpireTime())) {
            return Result.error("Verification code has expired");
        }

        if (!smsCode.getCode().equals(code)) {
            return Result.error("Verification code is incorrect");
        }

        // Find user
        Optional<User> userOptional = userMapper.findByPhone(phone);
        if (!userOptional.isPresent()) {
            return Result.error("User does not exist");
        }

        User user = userOptional.get();

        // Update password
        user.setPassword(passwordEncoder.encode(password));
        user.setUpdateTime(new Date());
        userMapper.updateById(user);

        // Delete code
        smsCodeMapper.deleteByPhone(phone);

        // Create reset password token
        String changePasswordToken = UUID.randomUUID().toString();
        redisTemplate.opsForValue().set(
                "pwd_update_token:" + phone,
                changePasswordToken,
                15, TimeUnit.MINUTES);

        return Result.success(changePasswordToken);
    }

    @Autowired
    private EmailService emailService;

    @Override
    public Result<Boolean> sendEmailCaptcha(String email) {
        if (!StringUtils.hasText(email)) {
            return Result.error("Email address cannot be empty");
        }

        // Generate 6-digit random code
        String code = generateRandomCode(6);

        try {
            // Send email verification code
            emailService.sendVerificationCode(email, code);

            // Save code to Redis, set 5-minute expiration
            String key = "email_code:" + email;
            redisTemplate.opsForValue().set(key, code, smsCodeExpireMinutes, TimeUnit.MINUTES);

            return Result.success(true);
        } catch (Exception e) {
            logger.error("Failed to send email verification code: {}", e.getMessage(), e);
            return Result.error("Failed to send email verification code, please try again later");
        }
    }

    @Override
    public String loginByEmail(String email, String code) {
        if (!StringUtils.hasText(email) || !StringUtils.hasText(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Email or verification code cannot be empty");
        }

        // Get verification code from Redis
        String key = "email_code:" + email;
        String savedCode = (String) redisTemplate.opsForValue().get(key);

        if (savedCode == null || !savedCode.equals(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Verification code is incorrect or expired");
        }

        User user;
        Optional<User> userOptional = userMapper.findByEmail(email);

        if (!userOptional.isPresent()) {
            // Email not registered, auto register new user
            user = new User();
            user.setId(idGenerator.nextId());
            user.setEmail(email);
            String username = "user" + UUID.randomUUID().toString().substring(0, 8);
            user.setUsername(username);
            user.setStatus(1);
            user.setIsPrivate(0);
            user.setFollowCount(0);
            user.setFollowerCount(0);
            user.setCreateTime(new Date());
            user.setFirstLoginTime(new Date());

            userMapper.insert(user);
        } else {
            user = userOptional.get();
            userMapper.updateById(user);
        }

        insertImUser(user, "email_" + user.getUsername());
        insertRoomAndUserRoom(user.getId(), user.getUsername());

        // Delete code after login
        redisTemplate.delete(key);

        // Generate JWT token
        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);

        return jwtUtils.generateJwtToken(authentication);
    }

    @Autowired
    private GoogleOAuthService googleOAuthService;

    @Override
    public String googleAppRequest(String state) {
        // Use GoogleOAuthService to generate OAuth authentication URL
        return googleOAuthService.createAuthorizationUrl(state);
    }

    @Override
    public String googleAppLogin(String accessToken, String randomCode) {
        if (!StringUtils.hasText(accessToken)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "accessToken cannot be empty");
        }
        try {
            if (!StringUtils.hasText(accessToken)) {
                throw new BusinessException(ErrorCode.PARAM_ERROR, "access_token cannot be empty");
            }
            // Get Google user info using access_token
            Map<String, String> userInfo = googleOAuthService.getUserInfoByAccessToken(accessToken);
            String googleId = userInfo.get("userId");
            String email = userInfo.get("email");
            String name = userInfo.get("name");
            User user;
            Optional<User> userOptional = userMapper.findByGoogleId(googleId);
            if (!userOptional.isPresent()) {
                user = new User();
                user.setId(idGenerator.nextId());
                user.setGoogleId(googleId);
                user.setEmail(email);
                String username = StringUtils.hasText(name) ? name : "google_" + UUID.randomUUID().toString().substring(0, 8);
                user.setUsername(username);
                user.setStatus(1);
                user.setIsPrivate(0);
                user.setFollowCount(0);
                user.setFollowerCount(0);
                user.setCreateTime(new Date());
                user.setFirstLoginTime(new Date());
                userMapper.insert(user);
            } else {
                user = userOptional.get();
                userMapper.updateById(user);
            }
            insertImUser(user, user.getUsername());
            insertRoomAndUserRoom(user.getId(), user.getUsername());
            UserDetailsImpl userDetails = UserDetailsImpl.build(user);
            Authentication authentication = new UsernamePasswordAuthenticationToken(
                    userDetails, null, Collections.emptyList());

            SecurityContextHolder.getContext().setAuthentication(authentication);

            return jwtUtils.generateJwtToken(authentication);
        } catch (Exception e) {
            logger.error("Google login failed: {}", e.getMessage(), e);
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Google login failed");
        }
    }

    @Override
    public String googleWebLogin(String json, String code) {
        // Similar to googleAppLogin, but handles web login
        // Implement logic similar to googleAppLogin, but may have some parameter or process differences
        return googleAppLogin(json, code);
    }

    @Autowired
    private AppleSignInService appleSignInService;

    @Override
    public String appleAppRequest(String state) {
        // Use AppleSignInService to generate authentication URL
        return appleSignInService.createAuthorizationUrl(state);
    }

    @Override
    public String appleAppLogin(String state, String code) {
        if (!StringUtils.hasText(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Apple authorization code cannot be empty");
        }

        try {
            // Get user info via AppleSignInService
            Map<String, String> userInfo = appleSignInService.getUserInfoByCode(code);

            // Get Apple user unique identifier
            String appleId = userInfo.get("sub");
            String email = userInfo.get("email");

            User user;
            Optional<User> userOptional = userMapper.findByUsername("apple_" + appleId);

            if (!userOptional.isPresent()) {
                // Apple account first login, create new user
                user = new User();
                user.setId(idGenerator.nextId());
                user.setUsername("apple_" + appleId);
                if (StringUtils.hasText(email)) {
                    user.setEmail(email);
                }
                user.setStatus(1);
                user.setIsPrivate(0);
                user.setFollowCount(0);
                user.setFollowerCount(0);
                user.setCreateTime(new Date());
                user.setFirstLoginTime(new Date());

                userMapper.insert(user);
            } else {
                user = userOptional.get();
                userMapper.updateById(user);
            }

            insertImUser(user, user.getUsername());
            insertRoomAndUserRoom(user.getId(), user.getUsername());

            // Generate JWT token
            UserDetailsImpl userDetails = UserDetailsImpl.build(user);
            Authentication authentication = new UsernamePasswordAuthenticationToken(
                    userDetails, null, Collections.emptyList());

            SecurityContextHolder.getContext().setAuthentication(authentication);

            return jwtUtils.generateJwtToken(authentication);
        } catch (Exception e) {
            logger.error("Apple login failed: {}", e.getMessage(), e);
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Apple login failed");
        }
    }

    @Autowired
    private SnapchatAuthService snapchatAuthService;

    @Override
    public String snapchatRequest(String state) {
        // Use SnapchatAuthService to generate authentication URL
        return snapchatAuthService.createAuthorizationUrl(state);
    }

    @Override
    public String snapchatLogin(String state, String code) {
        if (!StringUtils.hasText(code)) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Snapchat authorization code cannot be empty");
        }

        try {
            // Get user info via SnapchatAuthService
            Map<String, String> userInfo = snapchatAuthService.getUserInfoByCode(code);

            // Get Snapchat user unique identifier and display name
            String snapchatId = userInfo.get("id");
            String displayName = userInfo.get("displayName");

            User user;
            Optional<User> userOptional = userMapper.findByUsername("snap_" + snapchatId);

            if (!userOptional.isPresent()) {
                // Snapchat account first login, create new user
                user = new User();
                user.setId(idGenerator.nextId());
                // Use display name (if available) or generate random username
                String username = StringUtils.hasText(displayName) ?
                        displayName : "snap_" + snapchatId.substring(0, Math.min(snapchatId.length(), 8));
                user.setUsername(username);
                user.setStatus(1);
                user.setIsPrivate(0);
                user.setFollowCount(0);
                user.setFollowerCount(0);
                user.setCreateTime(new Date());
                user.setFirstLoginTime(new Date());

                userMapper.insert(user);
            } else {
                user = userOptional.get();
                userMapper.updateById(user);
            }

            insertImUser(user, user.getUsername());
            insertRoomAndUserRoom(user.getId(), user.getUsername());

            // Generate JWT token
            UserDetailsImpl userDetails = UserDetailsImpl.build(user);
            Authentication authentication = new UsernamePasswordAuthenticationToken(
                    userDetails, null, Collections.emptyList());

            SecurityContextHolder.getContext().setAuthentication(authentication);

            return jwtUtils.generateJwtToken(authentication);
        } catch (Exception e) {
            logger.error("Snapchat login failed: {}", e.getMessage(), e);
            throw new BusinessException(ErrorCode.PARAM_ERROR, "Snapchat login failed");
        }
    }

    private void insertImUser(User user, String username) {
        imService.initImUser(user.getId(), username, "", 0);
    }

    private void insertRoomAndUserRoom(Long userId, String userName) {
        String roomId = UUID.randomUUID().toString().replace("-", "");
        imService.initRoom(roomId, userId, "Public", roomId);
    }

    @Override
    public void logout() {
        SecurityContextHolder.getContext().setAuthentication(null);
    }

    @Override
    public OpenAppResponse openApp() {
        OpenAppResponse response = new OpenAppResponse();

        // Get current authenticated user
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.getPrincipal() instanceof UserDetailsImpl) {
            UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();

            response.setUserId(String.valueOf(userDetails.getId()));
            response.setUserName(userDetails.getUsername());

            // Generate new token
            String token = jwtUtils.generateJwtToken(authentication);
            response.setToken(token);

            // Set token expiration time
            Date expiration = new Date(System.currentTimeMillis() + jwtExpirationMs);
            response.setExpireTime(expiration.toString());
        }

        return response;
    }
}
