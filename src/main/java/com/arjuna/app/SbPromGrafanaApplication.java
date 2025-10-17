package com.arjuna.app;


import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.*;

@SpringBootApplication
@RestController
public class SbPromGrafanaApplication {

	public static void main(String[] args) {
		SpringApplication.run(SbPromGrafanaApplication.class, args);
	}

	@GetMapping("/hello")
	public String hello() {
		return "Hello, Prometheus!";
	}
}
