package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.dto.CountryDTO;
import com.dana.live.entity.Country;
import com.dana.live.mapper.CountryMapper;
import com.dana.live.service.CountryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class CountryServiceImpl implements CountryService {

    @Autowired
    private CountryMapper countryMapper;

    @Override
    public List<CountryDTO> getAllCountries() {
        // 查询所有国家（按名称排序）
        List<Country> countries = countryMapper.selectList(
                new QueryWrapper<Country>().orderByAsc("name")
        );

        // 转换为DTO
        return countries.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    private CountryDTO convertToDTO(Country country) {
        CountryDTO dto = new CountryDTO();
        dto.setId(country.getId());
        dto.setCode(country.getCode());
        dto.setName(country.getName());
        dto.setRegionCode(country.getPhoneCode());
        dto.setIcon(country.getFlag()); // 国旗图标URL
        return dto;
    }
}
