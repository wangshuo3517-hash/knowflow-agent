package com.knowflow.backend.controller;

import com.knowflow.backend.common.api.ApiResponse;
import com.knowflow.backend.service.DatabaseHealthService;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class DatabaseHealthController {

    private final DatabaseHealthService databaseHealthService;

    public DatabaseHealthController(DatabaseHealthService databaseHealthService) {
        this.databaseHealthService = databaseHealthService;
    }

    @GetMapping("/db/health")
    public ApiResponse<Map<String, Object>> health() {
        return ApiResponse.success(databaseHealthService.getDatabaseStatus());
    }
}

