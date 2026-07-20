package com.knowflow.backend.service;

import com.knowflow.backend.config.DatabaseProperties;
import com.knowflow.backend.repository.DatabaseHealthRepository;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class DatabaseHealthService {

    private final DatabaseProperties databaseProperties;
    private final Optional<DatabaseHealthRepository> databaseHealthRepository;

    public DatabaseHealthService(
            DatabaseProperties databaseProperties,
            Optional<DatabaseHealthRepository> databaseHealthRepository
    ) {
        this.databaseProperties = databaseProperties;
        this.databaseHealthRepository = databaseHealthRepository;
    }

    public Map<String, Object> getDatabaseStatus() {
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("enabled", databaseProperties.isEnabled());
        data.put("type", databaseProperties.getType());
        data.put("schema", databaseProperties.getSchema());

        if (!databaseProperties.isEnabled()) {
            data.put("status", "DISABLED");
            return data;
        }

        if (!databaseHealthRepository.isPresent()) {
            data.put("status", "NOT_CONFIGURED");
            return data;
        }

        try {
            Integer result = databaseHealthRepository.get().selectOne();
            data.put("status", Integer.valueOf(1).equals(result) ? "UP" : "UNKNOWN");
        } catch (Exception exception) {
            data.put("status", "DOWN");
            data.put("error", exception.getMessage());
        }

        return data;
    }
}

