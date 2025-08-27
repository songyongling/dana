package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.dto.CountryDTO;
import com.dana.live.service.CountryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/guild/zone/cfg")
public class CountryController {

    @Autowired
    private CountryService countryService;

    /**
     * 获取所有国家/地区列表
     */
    @GetMapping("/getAll")
    public Result<List<CountryDTO>> getAllCountries() {
        List<CountryDTO> countries = countryService.getAllCountries();
        return Result.success(countries);
    }
}
