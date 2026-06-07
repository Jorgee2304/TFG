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

    /**
     * Controlador REST para la gestión de Fases.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private IncidenciaService incidenciaService;


    //Listar todas las Incidencias
    @GetMapping
    public ResponseEntity<List<Incidencia>> listarTodas(){
        return ResponseEntity.ok(incidenciaService.listarTodas());
    }

    /**
     * Metodo creado para listar las incidencias Pendientes
     */
    @GetMapping("/obra/{id}/pendientes")
    public ResponseEntity<List<Incidencia>> ListarPorObraPendiente(@PathVariable Long id){
        return ResponseEntity.ok(incidenciaService.listarPorObraPendiente(id));
    }

    /**
     * Metodo creado para listar las incidencias Resueltas
     */
    @GetMapping("/obra/{id}/resueltas")
    public ResponseEntity<List<Incidencia>> ListarPorObraResueltas(@PathVariable Long id){
        return ResponseEntity.ok(incidenciaService.listarPorObraResueltas(id));
    }

    /**
     * Metodo creado para crear una incidencia de una obra
     */
    @PostMapping("/obra/{obraId}")
    public ResponseEntity<Incidencia> crear(@RequestBody Incidencia incidencia, @PathVariable Long obraId) {
        return ResponseEntity.ok(incidenciaService.crear(incidencia, obraId));
    }

    /**
     * Metodo creado para cambiar el estado de una Incidencia
     */
    @PatchMapping("/{id}/estado")
    public ResponseEntity<Incidencia> actualizarEstado(@PathVariable Long id) {
        Incidencia actualizada = incidenciaService.cambiarEstado(id);
        return (actualizada != null) ? ResponseEntity.ok(actualizada) : ResponseEntity.notFound().build();
    }
}
