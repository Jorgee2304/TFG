package org.iesch.TFG.controller;

import jakarta.transaction.Transactional;
import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.dto.ResumenObraDTO;
import org.iesch.TFG.service.ObraService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/obra")
public class ObraController {

    @Autowired
    private ObraService obraService;

    //Listamos todas las obras
    @GetMapping
    public ResponseEntity<List<Obra>> mostrarObras(){
        return ResponseEntity.ok(obraService.listarTodas());
    }

    //Listar obra por ID
    @GetMapping("{id}")
    public ResponseEntity<Obra> mostrarPorId(@PathVariable Long id){
        return ResponseEntity.ok(obraService.listarPorId(id));
    }

    //Listar Obra por Id del cliente
    @GetMapping("/cliente/{id}")
    public ResponseEntity<List<Obra>> mostrarPorIdCLiente(@PathVariable Long id){
        return ResponseEntity.ok(obraService.listarPorIdCliente(id));
    }

    //Crear nueva Obra
    @PostMapping
    public ResponseEntity<?> crearObra(@RequestBody Obra obra){
        return ResponseEntity.ok(obraService.crearObraConFases(obra));
    }

    //Borrar una obra
    @DeleteMapping("{id}")
    @Transactional
    public ResponseEntity<?> borrarObra(@PathVariable Long id){
        obraService.borrarObra(id);
        return ResponseEntity.ok().build();
    }

    //Actualizar datos de Obra
    @PutMapping("{id}")
    public ResponseEntity<Obra> actualizarObra(@PathVariable Long id, @RequestBody Obra obra){
        return ResponseEntity.ok(obraService.actualizarObra(id, obra));
    }

    //Calcular el progreso de la obra
    @GetMapping("/{id}/progreso")
    public ResponseEntity<Double> obtenerProgresoGlobal(@PathVariable Long id) {
        return ResponseEntity.ok(obraService.calcularProgresoGlobal(id));
    }

    @GetMapping("/{id}/resumen")
    public ResponseEntity<ResumenObraDTO> obtenerResumen(@PathVariable Long id) {
        ResumenObraDTO resumen = obraService.obtenerResumen(id);
        return ResponseEntity.ok(resumen);
    }

    @GetMapping("/{id}/personal")
    public ResponseEntity<List<Empresa>> obtenerPersonalDeObra(@PathVariable Long id) {
        return ResponseEntity.ok(obraService.listarEmpresas(id));
    }

    @PostMapping("/{obraId}/asignar-empresa/{empresaId}")
    public Obra asignarEmpresa(@PathVariable Long obraId, @PathVariable Long empresaId) {
        return obraService.asignarEmpresaAObra(obraId, empresaId);
    }

    @PutMapping("/{id}/vincular/{usuarioId}")
    @Transactional
    public ResponseEntity<Obra> vincularObra(@PathVariable Long id, @PathVariable Long usuarioId) {
        return ResponseEntity.ok(obraService.vincularClienteObra(id, usuarioId));
    }
    





}
