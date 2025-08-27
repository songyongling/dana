package com.dana.live.service;

import com.dana.live.dto.*;
import com.dana.live.response.DressConfigV2Response;

import java.util.List;

public interface DressService {
    DressConfigV2Response getDressConfigs();

    List<DressConfigDTO> getDecorationList(Integer type);

    List<UserDressDTO> getMyBackPack(String type);

    WealthLevelDTO getWealthLevelDetail(String userId);

    Integer exchangeDress(String did);

    void updateDressStatus(DressUpdateDTO request);
}
