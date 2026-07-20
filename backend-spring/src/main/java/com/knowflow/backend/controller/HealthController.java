package com.knowflow.backend.controller;

import com.knowflow.backend.common.api.ApiResponse;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class HealthController {

    @GetMapping("/health")
    public ApiResponse<Map<String, Object>> health() {
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("service", "backend-spring");
        data.put("status", "UP");
        data.put("time", LocalDateTime.now().toString());
        return ApiResponse.success(data);
    }
}

