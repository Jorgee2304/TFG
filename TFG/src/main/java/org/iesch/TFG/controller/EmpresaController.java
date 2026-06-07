package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Empleado;
import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.service.EmpleadoService;
import org.iesch.TFG.service.EmpresaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/empresa")
public class EmpresaController {

    /**
     * Controlador REST para la gestión de Empresas.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private EmpresaService empresaService;

    @Autowired
    private EmpleadoService empleadoService;

    //Listamos todas las empresas
    @GetMapping
    public ResponseEntity<List<Empresa>> listar() {
        return ResponseEntity.ok(empresaService.obtenerTodas());
    }

    //Listar empresa por ID
    @GetMapping("/{id}")
    public ResponseEntity<Empresa> buscar(@PathVariable Long id) {
        return empresaService.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    //Crear nueva empresa
    @PostMapping
    public ResponseEntity<Empresa> crear(@RequestBody Empresa empresa) {
        return ResponseEntity.status(HttpStatus.CREATED).body(empresaService.guardar(empresa));
    }

    //Modificar una empresa
    @PutMapping("/{id}")
    public ResponseEntity<Empresa> editar(@PathVariable Long id, @RequestBody Empresa empresa) {
        try {
            return ResponseEntity.ok(empresaService.actualizar(id, empresa));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    //Eliminar una empresa
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> borrar(@PathVariable Long id) {
        empresaService.eliminar(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Metodo usado para listar los empleados de una empresa
     */
    @GetMapping("/{id}/empleados")
    public ResponseEntity<List<Empleado>> listarEmpleadosDeEmpresa(@PathVariable Long id) {
        // Primero comprobamos si la empresa existe (opcional pero profesional)
        if (!empresaService.obtenerPorId(id).isPresent()) {
            return ResponseEntity.notFound().build();
        }

        List<Empleado> empleados = empleadoService.listarPorEmpresa(id);
        return ResponseEntity.ok(empleados);
    }
}
