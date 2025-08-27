package com.dana.live.service.impl;

import cn.hutool.json.JSONObject;
import com.aliyun.auth.credentials.Credential;
import com.aliyun.auth.credentials.provider.StaticCredentialProvider;
import com.aliyun.sdk.service.sts20150401.AsyncClient;
import com.aliyun.sdk.service.sts20150401.models.AssumeRoleRequest;
import com.aliyun.sdk.service.sts20150401.models.AssumeRoleResponse;
import com.dana.live.service.OssService;
import darabonba.core.client.ClientOverrideConfiguration;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ExecutionException;

@Service
public class OssServiceImpl implements OssService {
    @Value("${aliyun.oss.endpoint}")
    private String endpoint;

    @Value("${aliyun.oss.accessKeyId}")
    private String accessKeyId;

    @Value("${aliyun.oss.accessKeySecret}")
    private String accessKeySecret;

    @Value("${aliyun.oss.regionId}")
    private String regionId;

    @Value("${aliyun.oss.roleArn}")
    private String roleArn;

    @Value("${aliyun.oss.roleSessionName}")
    private String roleSessionName;

    @Value("${aliyun.oss.bucketName}")
    private String bucketName;

    @Value("${aliyun.oss.expire}")
    private long expire;

    @Override
    public Map<String, Object> uploadAliyunOSS() {
        StaticCredentialProvider provider = StaticCredentialProvider.create(Credential.builder()
                .accessKeyId(accessKeyId)
                .accessKeySecret(accessKeySecret)
                .build());
        AsyncClient client = AsyncClient.builder()
                .region(regionId)
                .credentialsProvider(provider)
                .overrideConfiguration(
                        ClientOverrideConfiguration.create()
                                .setEndpointOverride(endpoint)
                )
                .build();
        AssumeRoleRequest assumeRoleRequest = AssumeRoleRequest.builder()
                .roleArn(roleArn)
                .roleSessionName(roleSessionName)
                .policy("{\"Statement\": [{\"Action\": \"oss:*\",\"Effect\": \"Allow\",\"Resource\": \"acs:oss:*:*:" + bucketName + "/*\"}],\"Version\": \"1\"}")
                .durationSeconds(expire)
                .build();
        CompletableFuture<AssumeRoleResponse> response = client.assumeRole(assumeRoleRequest);
        AssumeRoleResponse resp;
        try {
            resp = response.get();
        } catch (InterruptedException | ExecutionException e) {
            throw new RuntimeException(e);
        }
        JSONObject object = new JSONObject(resp);
        JSONObject body = object.getJSONObject("body");
        JSONObject credentials = body.getJSONObject("credentials");
        client.close();
        Map<String, Object> map = new HashMap<>();
        map.put("accessKeyId", credentials.getStr("accessKeyId"));
        map.put("accessKeySecret", credentials.getStr("accessKeySecret"));
        map.put("securityToken", credentials.getStr("securityToken"));
        map.put("expiration", credentials.getStr("expiration"));
        map.put("bucketName", bucketName);
        map.put("endpoint", "oss-ap-southeast-1.aliyuncs.com");
        map.put("durationSeconds", expire);
        return map;
    }
}
