package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class RoomMicLabel {
    private Con con;
    private List<StyleAry> styleAry;

    @Data
    public static class Con {
        private String msg;
        private String style_id;
        private String status;
    }

    @Data
    public static class StyleAry {
        private String id;
        private String img;
        private String expire;
    }
}
