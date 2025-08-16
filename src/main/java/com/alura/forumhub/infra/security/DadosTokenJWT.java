package com.alura.forumhub.infra.security;

public record DadosTokenJWT(
        String token,
        String tipo,
        Long expiraEm
) {
    public DadosTokenJWT(String token) {
        this(token, "Bearer", 7200L); // 2 horas em segundos
    }
}