package com.athletikos.controller;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.athletikos.model.Comentario;
import com.athletikos.model.FeedItem;
import com.athletikos.model.Usuario;
import com.athletikos.repository.ComentarioRepository;
import com.athletikos.repository.FeedItemRepository;
import com.athletikos.repository.UsuarioRepository;

@CrossOrigin(origins = "http://localhost:4200")
@RestController
@RequestMapping("/feed")
public class FeedItemController {

    @Autowired
    private FeedItemRepository feedItemRepository;

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Autowired
    private ComentarioRepository comentarioRepository;

    // Obtener todos los feed items
    @GetMapping
    public List<FeedItem> getAll() {
        return feedItemRepository.findAll();
    }

    // Crear un feed item (solo usuario con rol "creador")
    @PostMapping("/create")
    public ResponseEntity<?> createFeedItem(@RequestBody FeedItem feedItem, @RequestParam Long usuarioId) {
        Optional<Usuario> optUsuario = usuarioRepository.findById(usuarioId);
        if (optUsuario.isEmpty()) {
            return ResponseEntity.badRequest().body("Usuario no encontrado");
        }

        Usuario usuario = optUsuario.get();
        if (!"creador".equalsIgnoreCase(usuario.getRole())) {
            return ResponseEntity.status(403).body("Solo los usuarios con rol 'creador' pueden crear contenido");
        }

        feedItemRepository.save(feedItem);
        return ResponseEntity.ok(feedItem);
    }

    // Actualizar un feed item
    @PutMapping("/update/{id}")
    public ResponseEntity<?> updateFeedItem(@PathVariable Long id, @RequestBody FeedItem feedItemDetails) {
        Optional<FeedItem> optFeedItem = feedItemRepository.findById(id);
        if (optFeedItem.isEmpty()) {
            return ResponseEntity.notFound().build();
        }

        FeedItem feedItem = optFeedItem.get();
        feedItem.setTipo(feedItemDetails.getTipo());
        feedItem.setUrl(feedItemDetails.getUrl());
        feedItem.setDescripcion(feedItemDetails.getDescripcion());

        feedItemRepository.save(feedItem);
        return ResponseEntity.ok(feedItem);
    }

    // Eliminar un feed item
    @DeleteMapping("/delete/{id}")
    public ResponseEntity<?> deleteFeedItem(@PathVariable Long id) {
        if (!feedItemRepository.existsById(id)) {
            return ResponseEntity.notFound().build();
        }

        feedItemRepository.deleteById(id);
        return ResponseEntity.ok("Feed item eliminado correctamente");
    }

    @PostMapping("/{feedId}/comment")
    public ResponseEntity<?> addComment(@PathVariable Long feedId, @RequestParam Long usuarioId, @RequestBody Map<String, String> body) {
        Optional<FeedItem> optFeed = feedItemRepository.findById(feedId);
        Optional<Usuario> optUsuario = usuarioRepository.findById(usuarioId);
        
        if (optFeed.isEmpty() || optUsuario.isEmpty()) return ResponseEntity.badRequest().body("Feed o Usuario no encontrado");
        
        Comentario comentario = new Comentario();
        comentario.setTexto(body.get("texto"));
        comentario.setUsuario(optUsuario.get());
        comentario.setFeedItem(optFeed.get());
        
        comentarioRepository.save(comentario);
        
        return ResponseEntity.ok(comentario);
    }

}
