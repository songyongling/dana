package com.dana.live.service;

import com.dana.live.vo.GameListModel;

import java.util.List;

public interface PartyVerifyService {
    List<GameListModel> getGameList();

    String getToken();
}
