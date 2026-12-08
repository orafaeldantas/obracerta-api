package br.com.obracerta;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@SpringBootTest
@Import(TestcontainersConfiguration.class)
class ObracertaApiApplicationIT {

	@Test
	void contextLoads() {
	}

}
