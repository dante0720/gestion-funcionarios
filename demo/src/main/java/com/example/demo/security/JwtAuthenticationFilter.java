package com.example.demo.security;

import com.example.demo.auth.JwtService;
import com.example.demo.model.Funcionario;
import com.example.demo.repository.FuncionarioRepository;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.Collections;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtService jwtService;
    private final FuncionarioRepository repository;

    public JwtAuthenticationFilter(JwtService jwtService, FuncionarioRepository repository) {
        this.jwtService = jwtService;
        this.repository = repository;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {

        SecurityContextHolder.clearContext();

        String header = request.getHeader("Authorization");

        if (header == null || !header.startsWith("Bearer ")) {
            filterChain.doFilter(request, response);
            return;
        }

        String token = header.substring(7);

        try {
            String correo = jwtService.extractCorreo(token);

            if (correo != null && SecurityContextHolder.getContext().getAuthentication() == null) {

                Funcionario funcionario = repository
                        .findByCorreoInstitucional(correo)
                        .orElse(null);

                if (funcionario != null && jwtService.isTokenValid(token, funcionario)) {

                    UsernamePasswordAuthenticationToken authToken =
                            new UsernamePasswordAuthenticationToken(
                                    funcionario,
                                    null,
                                    Collections.emptyList()
                            );

                    SecurityContextHolder.getContext().setAuthentication(authToken);
                }
            }

        } catch (Exception e) {
            System.out.println("Token inválido: " + e.getMessage()); // opcional debug
        }

        filterChain.doFilter(request, response);
    }
}