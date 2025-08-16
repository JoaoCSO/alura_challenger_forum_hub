package com.alura.forumhub.domain.topico;

import jakarta.validation.constraints.Size;

public record DadosAtualizacaoTopico(
        @Size(min = 5, max = 255, message = "Título deve ter entre 5 e 255 caracteres")
        String titulo,

        @Size(min = 10, message = "Mensagem deve ter no mínimo 10 caracteres")
        String mensagem,

        @Size(min = 2, max = 100, message = "Autor deve ter entre 2 e 100 caracteres")
        String autor,

        @Size(min = 2, max = 100, message = "Curso deve ter entre 2 e 100 caracteres")
        String curso
) {}