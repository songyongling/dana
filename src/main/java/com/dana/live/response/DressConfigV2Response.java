package com.dana.live.response;

import lombok.Data;

import java.util.List;

@Data
public class DressConfigV2Response {
    private List<DressItem> cars;
    private List<DressItem> avatars;
    private List<DressItem> chatBubbles;
    private List<DressItem> effects;
    private List<DressItem> waves;
}
