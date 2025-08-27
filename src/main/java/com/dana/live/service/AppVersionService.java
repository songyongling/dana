package com.dana.live.service;

import com.dana.live.dto.AppVersionDTO;
import com.dana.live.entity.AppVersion;

public interface AppVersionService {
    AppVersionDTO getLatestVersion(String version, String channel);

    AppVersion getLatestVersion();
}
