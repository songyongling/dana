package com.dana.live.service;

import com.dana.live.dto.CountryDTO;

import java.util.List;

public interface CountryService {
    /**
     * 获取所有国家/地区
     */
    List<CountryDTO> getAllCountries();
}
