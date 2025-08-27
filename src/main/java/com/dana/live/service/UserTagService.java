package com.dana.live.service;

import com.dana.live.dto.TagDTO;
import com.dana.live.dto.UpdateUserTagRequestDTO;

import java.util.List;

public interface UserTagService {
    List<TagDTO> getAllTags();

    List<TagDTO> getUserTags();

    void updateUserTags(UpdateUserTagRequestDTO request);
}
