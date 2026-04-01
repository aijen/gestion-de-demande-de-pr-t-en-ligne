package com.example.parcourclient;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication
@EnableDiscoveryClient
public class ParcourClientApplication {
    public static void main(String[] args) {
        SpringApplication.run(ParcourClientApplication.class, args);
    }
}
