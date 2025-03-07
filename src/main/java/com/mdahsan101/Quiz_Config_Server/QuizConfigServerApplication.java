package com.mdahsan101.Quiz_Config_Server;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.config.server.EnableConfigServer;

@SpringBootApplication
@EnableConfigServer
public class QuizConfigServerApplication {

	public static void main(String[] args) {
		SpringApplication.run(QuizConfigServerApplication.class, args);
	}

}
