package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.SmsCode;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.Optional;

@Mapper
public interface SmsCodeMapper extends BaseMapper<SmsCode> {
    @Select("SELECT * FROM sms_code WHERE phone = #{phone}")
    Optional<SmsCode> findByPhone(@Param("phone") String phone);

    @Delete("DELETE FROM sms_code WHERE phone = #{phone}")
    int deleteByPhone(@Param("phone") String phone);
}