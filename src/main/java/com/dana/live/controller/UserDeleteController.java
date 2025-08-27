package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/account/inner/user")
public class UserDeleteController {

    @Autowired
    private UserService userService;

    /**
     * 删除账号
     */
    @GetMapping("/delete")
    public Result<Boolean> deleteUser(@RequestParam String userId) {
        Boolean success = userService.deleteUser(userId);
        return Result.success(success);
    }
}
