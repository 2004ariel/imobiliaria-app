package com.example.demo.dtos;

// cadastro público: não tem perfil, quem se cadastra é sempre USER (admin promove pela gestão de usuários)
public record RegisterDTO(String nome, String email, String password) {
}
