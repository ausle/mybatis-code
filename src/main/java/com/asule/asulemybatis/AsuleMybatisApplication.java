package com.asule.asulemybatis;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan(value = "com.asule.asulemybatis.mapper")
public class AsuleMybatisApplication {

    public static void main(String[] args) {
        SpringApplication.run(AsuleMybatisApplication.class, args);
    }

}
