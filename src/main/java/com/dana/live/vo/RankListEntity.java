package com.dana.live.vo;

import lombok.Data;

import java.util.List;

@Data
public class RankListEntity {
    private ListClass list;

    // getter/setter
    public ListClass getList() {
        return list;
    }

    public void setList(ListClass list) {
        this.list = list;
    }

    @Data
    public static class ListClass {
        private List<Day> day;
        private List<Day> week;
        private List<Day> month;
    }

    @Data
    public static class Day {
        private String uid;
        private String avatar;
        private String nickname;
        private String sex;
        private String rank;
        private String coinrank;
        private String gap;
        private String nobleLevel;
    }
}
