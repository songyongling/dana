package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.dto.AlbumAddRequestDTO;
import com.dana.live.dto.AlbumUpdateRequestDTO;
import com.dana.live.entity.UserAlbum;
import com.dana.live.mapper.UserAlbumMapper;
import com.dana.live.response.UserAlbumResponse;
import com.dana.live.service.UserAlbumService;
import com.dana.live.utils.UserUtils;
import com.google.common.collect.Lists;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class UserAlbumServiceImpl implements UserAlbumService {

    @Autowired
    private UserAlbumMapper userAlbumMapper;

    @Override
    public Page<UserAlbum> getAlbumList(String userId, Integer page, Integer size) {
        // 分页查询用户相册（按排序序号升序，创建时间降序）
        Page<UserAlbum> pageParam = new Page<>(page, size);
        LambdaQueryWrapper<UserAlbum> queryWrapper = Wrappers.lambdaQuery(UserAlbum.class)
                .eq(UserAlbum::getUserId, userId)
                .eq(UserAlbum::getStatus, 1) // 只查询正常状态的照片
                .orderByAsc(UserAlbum::getSortOrder)
                .orderByDesc(UserAlbum::getCreateTime);

        return userAlbumMapper.selectPage(pageParam, queryWrapper);
    }

    @Override
    public UserAlbum addAlbum(AlbumAddRequestDTO request) {
        // 创建相册实体
        UserAlbum album = new UserAlbum();
        album.setUserId(Long.valueOf(request.getUserId()));
        album.setImageUrl(request.getImageUrl());
        album.setThumbnailUrl(request.getThumbnailUrl());
        album.setDescription(request.getDescription());

        // 设置排序序号（默认为当前最大序号+1）
        Integer maxSortOrder = userAlbumMapper.selectMaxSortOrder(request.getUserId());
        album.setSortOrder(maxSortOrder != null ? maxSortOrder + 1 : 1);

        album.setStatus(1); // 状态：正常
        album.setCreateTime(new Date());
        album.setUpdateTime(new Date());

        // 保存到数据库
        userAlbumMapper.insert(album);

        return album;
    }

    @Override
    public void deleteAlbum(String id, String userId) {
        // 验证照片是否存在且属于当前用户
        UserAlbum album = userAlbumMapper.selectOne(
                Wrappers.lambdaQuery(UserAlbum.class)
                        .eq(UserAlbum::getId, id)
                        .eq(UserAlbum::getUserId, Long.parseLong(userId))
                        .eq(UserAlbum::getStatus, 1)
        );

        if (album == null) {
            throw new BusinessException(ErrorCode.ALBUM_NOT_FOUND, "照片不存在或已删除");
        }
        userAlbumMapper.deleteById(album);
    }

    @Override
    public void updateAlbumSort(AlbumUpdateRequestDTO request) {
        // 查询照片信息
        UserAlbum album = userAlbumMapper.selectById(request.getId());
        if (album == null || album.getStatus() != 1) {
            throw new BusinessException(ErrorCode.ALBUM_NOT_FOUND, "照片不存在或已删除");
        }

        // 获取用户所有照片
        List<UserAlbum> userAlbums = userAlbumMapper.selectList(
                Wrappers.lambdaQuery(UserAlbum.class)
                        .eq(UserAlbum::getUserId, album.getUserId())
                        .eq(UserAlbum::getStatus, 1)
        );

        // 调整排序（保持唯一性）
        Integer newSort = request.getSortOrder();
        for (UserAlbum userAlbum : userAlbums) {
            if (!userAlbum.getId().equals(request.getId()) && userAlbum.getSortOrder().equals(newSort)) {
                // 如果新排序序号已被占用，将原照片序号+1
                userAlbum.setSortOrder(userAlbum.getSortOrder() + 1);
                userAlbumMapper.updateById(userAlbum);
            }
        }

        // 更新当前照片排序
        album.setSortOrder(newSort);
        album.setUpdateTime(new Date());
        userAlbumMapper.updateById(album);
    }

    @Override
    public List<UserAlbumResponse> getAlbum() {
        Long userId = UserUtils.getCurrentUserId();
        List<UserAlbum> albumList = userAlbumMapper.selectList(new QueryWrapper<UserAlbum>().eq("user_id", userId));

        List<UserAlbumResponse> responseList = Lists.newArrayList();
        if (albumList.isEmpty()) {
            return responseList;
        }

        albumList.forEach(album -> {
            UserAlbumResponse response = new UserAlbumResponse();
            response.setCreatedAt(album.getCreateTime());
            response.setUpdatedAt(album.getUpdateTime());
            response.setUid(String.valueOf(userId));
            response.setImgUrl(album.getImageUrl());
            response.setId(album.getId());
            responseList.add(response);
        });


        return responseList;
    }
}
