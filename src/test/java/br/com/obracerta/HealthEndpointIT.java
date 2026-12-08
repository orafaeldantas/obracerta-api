package br.com.obracerta;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.health.registry.HealthContributorRegistry;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.context.annotation.Import;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
@Import(TestcontainersConfiguration.class)
class HealthEndpointIT {

	@Autowired
	private MockMvc mockMvc;

	@Autowired
	private HealthContributorRegistry healthContributorRegistry;

	@Test
	void shouldReportApplicationUp() throws Exception {
		mockMvc.perform(get("/actuator/health"))
			.andExpect(status().isOk())
			.andExpect(jsonPath("$.status").value("UP"));
	}

	@Test
	void shouldIncludeDatabaseInHealthCheck() {
		assertThat(healthContributorRegistry.getContributor("db")).isNotNull();
	}

	@Test
	void shouldNotExposeHealthComponentDetails() throws Exception {
		mockMvc.perform(get("/actuator/health"))
			.andExpect(jsonPath("$.components").doesNotExist());
	}

	@Test
	void shouldNotExposeOtherActuatorEndpoints() throws Exception {
		mockMvc.perform(get("/actuator/env"))
			.andExpect(status().isNotFound());
	}

}
