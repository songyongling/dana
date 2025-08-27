package com.dana.live.service.impl;

import com.dana.live.service.PartyVerifyService;
import com.dana.live.vo.GameListModel;
import org.springframework.stereotype.Service;
import com.dana.live.entity.GameList;
import com.dana.live.mapper.GameListMapper;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;

import java.util.List;
import java.util.UUID;

@Service
public class PartyVerifyServiceImpl implements PartyVerifyService {
    @Autowired
    private GameListMapper gameListMapper;

    @Override
    public List<GameListModel> getGameList() {
        List<GameList> list = gameListMapper.selectList(new QueryWrapper<GameList>().eq("status", 1).orderByAsc("seq"));
        List<GameListModel> result = new java.util.ArrayList<>();
        for (GameList g : list) {
            GameListModel m = new GameListModel();
            BeanUtils.copyProperties(g, m);
            result.add(m);
        }
        return result;
    }

    @Override
    public String getToken() {
        // mock token
        return UUID.randomUUID().toString();
    }
}
