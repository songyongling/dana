package com.dana.live.utils;

import java.util.Date;
import java.util.Calendar;

public class ConstellationUtils {
    private static final String[] CONSTELLATIONS = {
            "摩羯座", "水瓶座", "双鱼座", "白羊座", "金牛座", "双子座",
            "巨蟹座", "狮子座", "处女座", "天秤座", "天蝎座", "射手座", "摩羯座"
    };
    private static final int[] EDGE_DAYS = {
            20, 19, 21, 21, 21, 22, 23, 23, 23, 24, 23, 22
    };

    public static String getConstellation(Date birthday) {
        Calendar cal = Calendar.getInstance();
        cal.setTime(birthday);
        int month = cal.get(Calendar.MONTH);
        int day = cal.get(Calendar.DAY_OF_MONTH);
        if (day < EDGE_DAYS[month]) {
            month = month - 1;
        }
        if (month >= 0) {
            return CONSTELLATIONS[month];
        }
        // 12月22日-12月31日
        return CONSTELLATIONS[12];
    }
}
