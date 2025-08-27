package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RelationshipApply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface RelationshipApplyMapper extends BaseMapper<RelationshipApply> {

    @Select("select * from relationship_apply where applicant_id = #{applicantId} and target_id = #{targetId} and type = #{type} limit 1")
    RelationshipApply selectByApplicantAndTarget(
            @Param("applicantId") Long applicantId,
            @Param("targetId") Long targetId,
            @Param("type") Integer type);
}