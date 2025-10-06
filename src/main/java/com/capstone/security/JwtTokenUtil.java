package com.capstone.security;


import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.stereotype.Component;
import java.util.Date;
import java.security.Key;

@Component
public class JwtTokenUtil {
    // IMPORTANT: Move key to environment/config in production
    private final Key key = Keys.hmacShaKeyFor("Replace_With_A_32+_Byte_Secret_Key_At_Least".getBytes());
    private final long jwtExpirationMs = 1000L * 60 * 60 * 6; // 6 hours

    public String generateToken(String username, String role){
        long now = System.currentTimeMillis();
        return Jwts.builder()
                .setSubject(username)
                .claim("role", role)
                .setIssuedAt(new Date(now))
                .setExpiration(new Date(now + jwtExpirationMs))
                .signWith(key, SignatureAlgorithm.HS256)
                .compact();
    }

    public String getUsernameFromToken(String token){
        return getClaims(token).getSubject();
    }

    public String getRoleFromToken(String token){
        Object r = getClaims(token).get("role");
        return r != null ? r.toString() : null;
    }

    public boolean validate(String token){
        try {
            getClaims(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }

    private Claims getClaims(String token){
        return Jwts.parserBuilder().setSigningKey(key).build().parseClaimsJws(token).getBody();
    }
}
