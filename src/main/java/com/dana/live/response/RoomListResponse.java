package com.dana.live.response;

import com.dana.live.dto.RoomDTO;
import lombok.Data;

import java.util.List;

@Data
public class RoomListResponse {
    public List<RoomDTO> roomList;
    public int page;
    public int totalPage;
}
