package com.capstone.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.security.web.util.matcher.OrRequestMatcher;
import org.springframework.security.web.util.matcher.RequestMatcher;

import com.capstone.filter.JwtAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {
	
	
	@Bean
	SecurityFilterChain securityFilterChain(HttpSecurity http, JwtAuthenticationFilter jwtAuthenticationFilter) throws Exception {
	    http
	        .csrf().disable()
	        .authorizeHttpRequests()
	            .anyRequest().permitAll()
	        .and()
	        .httpBasic().disable() // Explicitly disable Basic Auth
	        .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);

	    return http.build();
	}
	
	  @Bean
	    public JwtAuthenticationFilter jwtAuthenticationFilter() {
	        JwtAuthenticationFilter filter = new JwtAuthenticationFilter();

	        // configure public URLs to skip JWT filter
	        RequestMatcher publicUrls = new OrRequestMatcher(
	            new AntPathRequestMatcher("/**,/*")
	          
	        );

	        filter.setSkipUrls(publicUrls);
	        return filter;
	    }

}