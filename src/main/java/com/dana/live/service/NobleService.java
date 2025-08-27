package com.dana.live.service;

import com.dana.live.dto.BuyNobleRequestDTO;
import com.dana.live.dto.NobleConfigDTO;
import com.dana.live.dto.NobleDetailDTO;

import java.util.List;

public interface NobleService {
    NobleDetailDTO getUserNobleDetail(String userId);

    List<NobleConfigDTO> getNobleConfigs();

    NobleDetailDTO buyNobleLevel(BuyNobleRequestDTO request);
}
