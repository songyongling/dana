package com.dana.live.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.dto.AlbumAddRequestDTO;
import com.dana.live.dto.AlbumUpdateRequestDTO;
import com.dana.live.entity.UserAlbum;
import com.dana.live.response.UserAlbumResponse;

import java.util.List;

public interface UserAlbumService {
    Page<UserAlbum> getAlbumList(String userId, Integer page, Integer size);

    UserAlbum addAlbum(AlbumAddRequestDTO request);

    void deleteAlbum(String id, String userId);

    void updateAlbumSort(AlbumUpdateRequestDTO request);

    List<UserAlbumResponse> getAlbum();
}
