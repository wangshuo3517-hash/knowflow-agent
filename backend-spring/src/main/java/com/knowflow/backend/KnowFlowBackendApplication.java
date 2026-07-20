package com.knowflow.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;

@SpringBootApplication(exclude = DataSourceAutoConfiguration.class)
public class KnowFlowBackendApplication {

    public static void main(String[] args) {
        SpringApplication.run(KnowFlowBackendApplication.class, args);
    }
}
