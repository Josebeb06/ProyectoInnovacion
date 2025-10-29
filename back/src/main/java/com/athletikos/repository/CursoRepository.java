package com.athletikos.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.athletikos.model.Curso;

public interface CursoRepository extends JpaRepository<Curso, Long> {
    List<Curso> findByUsuarioId(Long usuarioId);
}
