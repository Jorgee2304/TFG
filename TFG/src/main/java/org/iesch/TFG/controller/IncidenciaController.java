package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Incidencia;
import org.iesch.TFG.modelo.enums.EstadoIncidencia;
import org.iesch.TFG.repository.IncidenciasRepository;
import org.iesch.TFG.service.IncidenciaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/incidencias")
public class IncidenciaController {

    @Autowired
    private IncidenciaService incidenciaService;


    //Listar todas las Incidencias
    @GetMapping
    public ResponseEntity<List<Incidencia>> listarTodas(){
        return ResponseEntity.ok(incidenciaService.listarTodas());
    }

    @GetMapping("/obra/{id}")
    public ResponseEntity<List<Incidencia>> ListarPorObra(@PathVariable Long id){
        return ResponseEntity.ok(incidenciaService.listarPorObra(id));
    }

    @PostMapping
    public ResponseEntity<Incidencia> crear(@RequestBody Incidencia incidencia) {
        return ResponseEntity.ok(incidenciaService.crear(incidencia));
    }

    @PatchMapping("/{id}/estado")
    public ResponseEntity<Incidencia> actualizarEstado(@PathVariable Long id, @RequestParam EstadoIncidencia estado) {
        Incidencia actualizada = incidenciaService.cambiarEstado(id, estado);
        return (actualizada != null) ? ResponseEntity.ok(actualizada) : ResponseEntity.notFound().build();
    }
}
