package com.dana.live.mapper;

import com.dana.live.entity.QuickMessage;

import java.util.List;
import java.util.StringJoiner;

public class QuickMessageSqlProvider {
    public String batchInsert(List<QuickMessage> messageList) {
        if (messageList == null || messageList.isEmpty()) {
            throw new IllegalArgumentException("messageList不能为空");
        }
        StringBuilder sb = new StringBuilder();
        sb.append("INSERT INTO quick_message (id, user_id, content, sort, status, create_time) VALUES ");
        StringJoiner joiner = new StringJoiner(", ");
        for (int i = 0; i < messageList.size(); i++) {
            joiner.add("("
                    + "#{messageList[" + i + "].id}, "
                    + "#{messageList[" + i + "].userId}, "
                    + "#{messageList[" + i + "].content}, "
                    + "#{messageList[" + i + "].sort}, "
                    + "#{messageList[" + i + "].status}, "
                    + "#{messageList[" + i + "].createTime}"
                    + ")");
        }
        sb.append(joiner);
        return sb.toString();
    }
}
