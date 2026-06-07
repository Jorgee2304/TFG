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

    /**
     * Controlador REST para la gestión de Fases.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private FaseService faseService;

    /**
     * Metodo usado para Listar todas las fases de una obra
     */
    @GetMapping("/obra/{id}")
    public ResponseEntity<List<Fase>> obtenerFasesObra(@PathVariable Long id) {
        return ResponseEntity.ok(faseService.listarPorObra(id));
    }

    /**
     * Metodo usado para actualizar el estado de una fase
     */
    @PutMapping("/{id}/estado")
    public ResponseEntity<Fase> cambiarEstado(@PathVariable Long id, @RequestParam int porcentaje){
        return ResponseEntity.ok(faseService.cambiarEstado(id, porcentaje));
    }
}
