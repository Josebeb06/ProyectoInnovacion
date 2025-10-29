package com.athletikos.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.athletikos.model.Comentario;

public interface ComentarioRepository extends JpaRepository<Comentario, Long> {
    List<Comentario> findByFeedItemId(Long feedItemId);
}
