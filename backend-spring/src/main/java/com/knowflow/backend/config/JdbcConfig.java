package com.knowflow.backend.config;

import javax.sql.DataSource;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.jdbc.DataSourceBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class JdbcConfig {

    @Bean
    @ConditionalOnProperty(name = "knowflow.database.enabled", havingValue = "true")
    public DataSource dataSource() {
        return DataSourceBuilder.create()
                .driverClassName("com.mysql.cj.jdbc.Driver")
                .url(System.getenv().getOrDefault(
                        "MYSQL_URL",
                        "jdbc:mysql://localhost:3306/knowflow?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai"
                ))
                .username(System.getenv().getOrDefault("MYSQL_USER", "knowflow"))
                .password(System.getenv().getOrDefault("MYSQL_PASSWORD", "knowflow_dev_password"))
                .build();
    }
}

