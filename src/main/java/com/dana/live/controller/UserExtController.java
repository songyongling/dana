package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.UserExtService;
import com.dana.live.vo.ExtUserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/account/ext")
public class UserExtController {

    @Autowired
    private UserExtService userExtService;

    /**
     * 更新用户额外信息
     * 对应 RequestApi.extUpdateUser
     */
    @PostMapping("/updateUserExt")
    public Result<Boolean> updateUserExt(@RequestParam("key") String key,
                                         @RequestParam("value") String value) {
        boolean success = userExtService.updateUserExt(key, value);
        return Result.success(success);
    }

    /**
     * 获取用户所有额外信息
     * 对应 RequestApi.extGetAll
     */
    @GetMapping("/getAll")
    public Result<List<ExtUserVO>> getAllUserExt(@RequestParam("uid") String uid) {
        List<ExtUserVO> extUserList = userExtService.getAllUserExt(uid);
        return Result.success(extUserList);
    }

    /**
     * 检查禁止关注
     * 对应 RequestApi.checkForbidFollow
     */
    @GetMapping("/checkForbidFollow")
    public Result<Boolean> checkForbidFollow(@RequestParam("uid") String uid) {
        boolean isForbidden = userExtService.checkForbidFollow(uid);
        return Result.success(isForbidden);
    }
}