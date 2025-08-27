package com.dana.live.vo;

import com.dana.live.dto.UserPropDTO;
import lombok.Data;

@Data
public class SoundUserVO {
    private String rid;
    private String uid;
    private String avatar;
    private String nickname;
    private String sex;
    private String volume;
    private String seat;
    private String rank;
    private UserPropDTO.Body avatarFrame;
    private Object soundWaveId;
    private String wheatMsg;
    private String wheatImg;
}
