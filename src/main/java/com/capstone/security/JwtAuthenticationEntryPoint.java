package com.capstone.security;

import org.springframework.security.web.AuthenticationEntryPoint;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

public class JwtAuthenticationEntryPoint implements AuthenticationEntryPoint {
	@Override
	public void commence(HttpServletRequest req, HttpServletResponse res,
			org.springframework.security.core.AuthenticationException ex) throws IOException, ServletException {
		res.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Unauthorized");
	}
}
