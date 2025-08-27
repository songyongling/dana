package com.dana.live.service.impl;

import com.dana.live.entity.PointRecord;
import com.dana.live.entity.UserPoint;
import com.dana.live.mapper.PointRecordMapper;
import com.dana.live.mapper.UserPointMapper;
import com.dana.live.service.PointService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
@Slf4j
public class PointServiceImpl implements PointService {

    @Autowired
    private UserPointMapper userPointMapper;

    @Autowired
    private PointRecordMapper pointRecordMapper;

    /**
     * 扣减用户积分（事务保证原子性）
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean deductPoints(String userId, Long amount) {
        // 1. 参数校验
        if (userId == null || amount == null || amount <= 0) {
            log.error("扣减积分参数无效：userId={}, amount={}", userId, amount);
            return false;
        }

        // 2. 查询用户当前积分（加行锁，防止并发扣减）
        UserPoint userPoint = userPointMapper.selectForUpdate(userId); // 悲观锁：SELECT ... FOR UPDATE
        if (userPoint == null) {
            // 用户积分记录不存在，初始化积分（默认为0）
            userPoint = new UserPoint();
            userPoint.setUserId(Long.valueOf(userId));
            userPoint.setTotalPoints(0L);
            userPoint.setFreezePoints(0L);
            userPointMapper.insert(userPoint);
        }

        // 3. 校验积分是否充足（可用积分 = 总积分 - 冻结积分）
        Long availablePoints = userPoint.getTotalPoints() - userPoint.getFreezePoints();
        if (availablePoints < amount) {
            log.warn("用户积分不足：userId={}, 所需={}, 可用={}", userId, amount, availablePoints);
            return false;
        }

        // 4. 扣减积分（更新用户总积分）
        userPoint.setTotalPoints(userPoint.getTotalPoints() - amount);
        userPoint.setUpdateTime(new Date());
        int updateRows = userPointMapper.updateById(userPoint);
        if (updateRows != 1) {
            log.error("积分扣减失败：userId={}, 受影响行数={}", userId, updateRows);
            throw new RuntimeException("积分扣减失败，更新行数异常"); // 触发事务回滚
        }

        // 5. 记录积分变动日志（用于对账和用户查询）
        PointRecord record = new PointRecord();
        record.setUserId(Long.valueOf(userId));
        record.setAmount(-amount); // 负数表示扣减
        record.setType("NOBLE_BUY"); // 积分变动类型：购买贵族
        record.setRemark("购买贵族等级扣减积分：" + amount);
        record.setBeforePoints(userPoint.getTotalPoints() + amount); // 扣减前的积分
        record.setAfterPoints(userPoint.getTotalPoints()); // 扣减后的积分
        record.setCreateTime(new Date());
        pointRecordMapper.insert(record);

        log.info("积分扣减成功：userId={}, 扣减={}, 剩余={}", userId, amount, userPoint.getTotalPoints());
        return true;
    }
}
