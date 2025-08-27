package com.dana.live.service;

import com.dana.live.vo.ExtUserVO;

import java.util.List;

public interface UserExtService {


    /**
     * 更新用户扩展信息
     * @param key 键
     * @param value 值
     * @return 是否成功
     */
    boolean updateUserExt(String key, String value);

    /**
     * 获取用户所有扩展信息
     * @param uid 用户ID
     * @return 扩展信息列表
     */
    List<ExtUserVO> getAllUserExt(String uid);

    /**
     * 检查是否禁止关注
     * @param uid 用户ID
     * @return 是否禁止关注
     */
    boolean checkForbidFollow(String uid);
}
