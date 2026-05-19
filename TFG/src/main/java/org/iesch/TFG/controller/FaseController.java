package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Fase;
import org.iesch.TFG.service.FaseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/fase")
public class FaseController {

    @Autowired
    private FaseService faseService;

    @GetMapping("/obra/{id}")
    public ResponseEntity<List<Fase>> obtenerFasesObra(@PathVariable Long id) {
        return ResponseEntity.ok(faseService.listarPorObra(id));
    }

    @PatchMapping("/{id}/progreso")
    public ResponseEntity<Fase> cambiarProgreso(@PathVariable Long id, @RequestParam Integer porcentaje) {
        Fase actualizada = faseService.actualizarProgreso(id, porcentaje);
        return (actualizada != null) ? ResponseEntity.ok(actualizada) : ResponseEntity.notFound().build();
    }

    @PatchMapping("/{id}/completar")
    public ResponseEntity<Fase> marcarComoCompletada(@PathVariable Long id, @RequestParam boolean estado) {
        Fase actualizada = faseService.completarFase(id, estado);
        return (actualizada != null) ? ResponseEntity.ok(actualizada) : ResponseEntity.notFound().build();
    }
}
