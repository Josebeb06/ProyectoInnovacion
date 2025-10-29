package com.athletikos.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.athletikos.model.Curso;
import com.athletikos.repository.CursoRepository;

@CrossOrigin(origins = "http://localhost:4200")
@RestController
@RequestMapping("/cursos")  
public class CursoController {

    @Autowired
    private CursoRepository cursoRepository;

    @GetMapping("/creador/{usuarioId}")
    public List<Curso> obtenerCursosPorCreador(@PathVariable Long usuarioId) {
        return cursoRepository.findByUsuarioId(usuarioId);
    }

    @GetMapping
    public List<Curso> obtenerTodos() {
        return cursoRepository.findAll();
    }
}
