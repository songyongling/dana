package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserWallet;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface UserWalletMapper extends BaseMapper<UserWallet> {
    /**
     * 根据用户ID查询钱包
     */
    @Select("select * from user_wallet where user_id = #{userId}")
    UserWallet selectByUserId(Long userId);
}
