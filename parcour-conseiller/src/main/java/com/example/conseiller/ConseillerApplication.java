package com.example.conseiller;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication
@EnableDiscoveryClient
public class ConseillerApplication {
    public static void main(String[] args) {
        SpringApplication.run(ConseillerApplication.class, args);
    }
}
