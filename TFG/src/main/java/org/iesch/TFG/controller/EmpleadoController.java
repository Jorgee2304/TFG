package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Empleado;
import org.iesch.TFG.service.EmpleadoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/Empleado")

public class EmpleadoController {

    /**
     * Controlador REST para la gestión de Empleados.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private EmpleadoService empleadoService;

    //Listar todos los Empleados
    @GetMapping
    public ResponseEntity<List<Empleado>> listarEmpleado(){
        return ResponseEntity.ok(empleadoService.listarTodos());
    }

    //Asignar trabajador a Empresa
    @PostMapping("/{emId}/asignar/{trId}")
    public Empleado asignar(@PathVariable Long trId, @PathVariable Long emId) {
        return empleadoService.asignarEmpresa(trId, emId);
    }

    //Buscar empleado por ID
    @GetMapping("{id}")
    public ResponseEntity<Empleado> mostrarEmpleadoPorId(@PathVariable Long id){
        return ResponseEntity.ok(empleadoService.listarPorId(id));
    }

    //Crear Empleado
    @PostMapping
    public ResponseEntity<Empleado> crear(@RequestBody Empleado p) {
        return ResponseEntity.ok(empleadoService.guardar(p));
    }

    //Borrar Empleado
    @DeleteMapping("{id}")
    public ResponseEntity<?> borrar(@PathVariable Long id){
        empleadoService.eliminar(id);
        return ResponseEntity.ok().build();
    }

}
