package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.dto.RoomUserDetailDTO;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.mapper.UserBlacklistMapper;
import com.dana.live.service.RoomUserDetailService;
import com.dana.live.utils.ConstellationUtils;
import com.dana.live.utils.DateUtils;
import com.dana.live.utils.UserUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class RoomUserDetailServiceImpl implements RoomUserDetailService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private UserExtMapper userExtMapper;

    @Autowired
    private UserRelationshipMapper userRelationshipMapper;

    @Autowired
    private TagMapper tagMapper;

    @Autowired
    private UserWealthLevelMapper userWealthLevelMapper;

    @Autowired
    private WealthLevelConfigMapper wealthLevelConfigMapper;

    @Autowired
    private UserNobleMapper userNobleMapper;

    @Autowired
    private UserPointMapper userPointMapper;

    @Autowired
    private UserWalletMapper userWalletMapper;

    @Autowired
    private VisitorRecordMapper visitorRecordMapper;

    @Autowired
    private UserAlbumMapper userAlbumMapper;

    @Autowired
    private UserTagMapper userTagMapper;

    @Autowired
    private UserMedalMapper userMedalMapper;

    @Autowired
    private MedalConfigMapper medalConfigMapper;

    @Autowired
    private UserTitleMapper userTitleMapper;

    @Autowired
    private TitleConfigMapper titleConfigMapper;

    @Autowired
    private UserDressMapper userDressMapper;

    @Autowired
    private DressConfigMapper dressConfigMapper;

    @Autowired
    private CountryMapper countryMapper;
    @Autowired
    private RoomMapper roomMapper;
    
    @Autowired
    private UserBlacklistMapper userBlacklistMapper;

    @Override
    public RoomUserDetailDTO getRoomUserDetail(String tuid) {
        RoomUserDetailDTO vo = new RoomUserDetailDTO();

        // 1. 用户主信息
        User user = userMapper.selectById(tuid);
        if (user == null) throw new BusinessException(ErrorCode.USER_NOT_FOUND, "用户不存在");
        vo.setUid(user.getId().toString());
        vo.setDanaId(user.getUsername());
        vo.setNickname(user.getUsername()); // 如有nickname字段请替换
        vo.setAvatar(user.getAvatar());
        vo.setStatus(user.getStatus());
        vo.setBirthday(user.getBirthday() != null ? DateUtils.formatDate(user.getBirthday()) : null);
        vo.setSex(user.getSex());
        vo.setUserType(1);
        if (user.getBirthday() != null) {
            vo.setConstellation(ConstellationUtils.getConstellation(user.getBirthday()));
        }

        // 2. 用户扩展信息
        UserExt ext = userExtMapper.selectOne(new QueryWrapper<UserExt>().eq("user_id", tuid));
        if (ext != null) {
            vo.setDesc(ext.getSignature());
            if (ext.getCountry() != null) {
                Country country = countryMapper.selectOne(new QueryWrapper<Country>().eq("code", ext.getCountry()));
                vo.setCountryIcon(country.getFlag());
                vo.setCountryCode(country.getCode());
                vo.setCountry(country.getName());
            }
        }

        // 3. 财富等级
        UserWealthLevel wealth = userWealthLevelMapper.selectOne(new QueryWrapper<UserWealthLevel>().eq("user_id", tuid));
        if (wealth != null) {
            vo.setWealthLevel(wealth.getCurrentLevel());
            vo.setWealthThisLevelNum(wealth.getCurrentWealth().intValue());
            // 其它字段如起始值、下一级等可查 wealth_level_config
            WealthLevelConfig config = wealthLevelConfigMapper.selectById(wealth.getCurrentLevel());
            if (config != null) {
                vo.setWealthThisLevelStartNum(config.getRequiredWealth().intValue());
                // 查询下一级
                WealthLevelConfig nextConfig = wealthLevelConfigMapper.selectById(wealth.getCurrentLevel() + 1);
                vo.setWealthNextLevelNum(nextConfig != null ? nextConfig.getRequiredWealth().intValue() : null);
            }
        }

        // 4. 贵族等级
        UserNoble noble = userNobleMapper.selectOne(new QueryWrapper<UserNoble>().eq("user_id", tuid));
        if (noble != null) {
            vo.setNobleLevel(noble.getCurrentLevel());
            vo.setNobleLevelEndTime(noble.getExpireTime() != null ? noble.getExpireTime().toString() : null);
            vo.setNobleLevelName(noble.getCurrentLevel().toString());
        }

        // 5. 积分
        UserPoint point = userPointMapper.selectOne(new QueryWrapper<UserPoint>().eq("user_id", tuid));
        if (point != null) {
            vo.setIntegral(point.getTotalPoints().intValue());
        }

        // 6. 钱包
        UserWallet wallet = userWalletMapper.selectOne(new QueryWrapper<UserWallet>().eq("user_id", tuid));
        if (wallet != null) {
            vo.setCoin(wallet.getGold().intValue());
            vo.setDiamond(wallet.getDiamond().intValue());
        }

        // 7. 关注、粉丝、访客
        Long fansNum = userRelationshipMapper.selectCount(new QueryWrapper<UserRelationship>().eq("target_user_id", tuid).eq("status", 1));
        Long followNum = userRelationshipMapper.selectCount(new QueryWrapper<UserRelationship>().eq("user_id", tuid).eq("status", 1));
        Long visitorNum = visitorRecordMapper.selectCount(new QueryWrapper<VisitorRecord>().eq("target_user_id", tuid).eq("status", 1));
        vo.setFansNum(fansNum.intValue());
        vo.setFollowNum(followNum.intValue());
        vo.setVisitorNum(visitorNum.intValue());

        // 8. 相册
        List<UserAlbum> albums = userAlbumMapper.selectList(new QueryWrapper<UserAlbum>().eq("user_id", tuid).eq("status", 1));
        List<String> imgs = albums.stream().map(UserAlbum::getImageUrl).collect(Collectors.toList());
        List<String> imgsSmall = albums.stream().map(UserAlbum::getThumbnailUrl).collect(Collectors.toList());
        vo.setImgs(imgs);
        vo.setImgsSmall(imgsSmall);

        // 9. 标签
        List<UserTag> userTags = userTagMapper.selectList(new QueryWrapper<UserTag>().eq("user_id", tuid));
        List<RoomUserDetailDTO.TagVO> tags = userTags.stream().map(ut -> {
            Tag tag = tagMapper.selectById(ut.getTagId());
            return new RoomUserDetailDTO.TagVO(tag.getId(), tag.getName());
        }).collect(Collectors.toList());
        vo.setTags(tags);

        // 10. 勋章
        List<UserMedal> userMedals = userMedalMapper.selectList(new QueryWrapper<UserMedal>().eq("user_id", tuid));
        List<RoomUserDetailDTO.MedalVO> medals = userMedals.stream().map(um -> {
            MedalConfig config = medalConfigMapper.selectById(um.getMedalId());
            return new RoomUserDetailDTO.MedalVO(config.getId(), config.getName());
        }).collect(Collectors.toList());
        vo.setMedals(medals);
        vo.setShowMedals(medals); // 如有展示勋章逻辑可筛选

        // 11. 称号
        List<UserTitle> userTitles = userTitleMapper.selectList(new QueryWrapper<UserTitle>().eq("user_id", tuid));
        List<RoomUserDetailDTO.TitleVO> titles = userTitles.stream().map(ut -> {
            TitleConfig config = titleConfigMapper.selectById(ut.getTitleId());
            return new RoomUserDetailDTO.TitleVO(config.getId(), config.getName());
        }).collect(Collectors.toList());
        vo.setTitles(titles);

        // 12. 装扮（头像框、气泡等）
        UserDress avatarFrame = userDressMapper.selectOne(new QueryWrapper<UserDress>().eq("user_id", tuid).eq("is_using", 1).eq("status", 1));
        if (avatarFrame != null) {
            DressConfig config = dressConfigMapper.selectById(avatarFrame.getDressId());
            vo.setUserUsedAvatarFrame(config.getUrl());
            vo.setUserUsedAvatarFrameMp4(config.getMp4());
            vo.setAvatarFrameDressConfigId(config.getId());
        }
        // 其它装扮同理

        // 13. 其它字段（如 payUrl、constellation、giftWall、relationshipInfo、initRoom、role、userUsedVisitingCardFrame、visitingCardConfigId 等）
        // 这些字段可根据业务和表结构补充
        Room room = roomMapper.getByUserId(Long.valueOf(tuid));
        vo.setInitRoom(room != null);

        // 14. 纯净、认证、黑名单、关注关系等
        vo.setPure(1); // 示例
        
        // 获取当前登录用户ID，用于判断关注和黑名单状态
        Long currentUserId = UserUtils.getCurrentUserId();
        
        // 判断当前用户是否将目标用户加入黑名单
        int isBlack = 0; // 默认未拉黑
        if (currentUserId != null && !currentUserId.toString().equals(tuid)) {
            // 查询黑名单表，判断当前用户是否将目标用户拉黑
            Long blackCount = userBlacklistMapper.selectCount(
                new QueryWrapper<UserBlacklist>()
                    .eq("user_id", currentUserId)
                    .eq("blocked_id", tuid)
                    .eq("status", 1)
            );
            isBlack = blackCount > 0 ? 1 : 0;
        }
        vo.setIsBlack(isBlack);
        
        // 判断当前用户是否关注了该用户
        int isConcern = 0; // 默认未关注
        if (currentUserId != null && !currentUserId.toString().equals(tuid)) {
            // 查询关注关系表，判断当前用户是否关注了目标用户
            Long concernCount = userRelationshipMapper.selectCount(
                new QueryWrapper<UserRelationship>()
                    .eq("user_id", currentUserId)
                    .eq("target_user_id", tuid)
                    .eq("status", 1)
            );
            isConcern = concernCount > 0 ? 1 : 0;
        }
        vo.setIsConcern(isConcern);

        // 15. 其它业务字段
        // ...

        return vo;
    }
}
