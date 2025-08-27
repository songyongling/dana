package com.dana.live.service.impl;

import com.dana.live.service.UserGiftWallService;
import com.dana.live.vo.GiftWallListVO;
import com.dana.live.vo.GiftWallVO;
import com.dana.live.vo.LightListElementVO;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class UserGiftWallServiceImpl implements UserGiftWallService {


    @Override
    public GiftWallListVO getProfileGiftWall(String uid) {
        // TODO: 实现获取礼物图鉴逻辑
        // 1. 查询用户已点亮和未点亮的礼物列表
        // 2. 转换为VO返回

        GiftWallListVO result = new GiftWallListVO();

        // 示例数据 - 已点亮礼物
        List<LightListElementVO> lightList = new ArrayList<>();
        LightListElementVO light1 = new LightListElementVO();
        light1.setGiftId("1");
        light1.setTitle("小星星");
        light1.setPrice("10");
        light1.setSpic("https://example.com/gift1.png");
        light1.setNum("5");
        lightList.add(light1);

        // 示例数据 - 未点亮礼物
        List<LightListElementVO> notLightList = new ArrayList<>();
        LightListElementVO notLight1 = new LightListElementVO();
        notLight1.setGiftId("2");
        notLight1.setTitle("爱心");
        notLight1.setPrice("20");
        notLight1.setSpic("https://example.com/gift2.png");
        notLight1.setNum("0");
        notLightList.add(notLight1);

        result.setLightList(lightList);
        result.setNotIlluminatedList(notLightList);
        result.setLightListCount("1");
        result.setNotLightListCount("1");

        return result;
    }

    @Override
    public GiftWallVO getUserGiftWall(String userId, Integer page, Integer size, String sortType) {
        // TODO: 实现获取用户礼物墙逻辑
        // 1. 查询用户收到的礼物列表
        // 2. 根据排序类型进行排序
        // 3. 分页处理
        // 4. 转换为VO返回

        GiftWallVO result = new GiftWallVO();

        // 示例数据
        List<GiftWallVO.GiftWallItemVO> list = new ArrayList<>();
        GiftWallVO.GiftWallItemVO element = new GiftWallVO.GiftWallItemVO();
        element.setGiftId(1L);
        element.setTitle("小星星");
        element.setPrice(10);
        element.setSpic("https://example.com/gift1.png");
        element.setLight(1);
        element.setNum(5);
        list.add(element);

        result.setList(list);
        result.setTotal(String.valueOf(1));
        result.setLight(String.valueOf(1));

        return result;
    }
}
