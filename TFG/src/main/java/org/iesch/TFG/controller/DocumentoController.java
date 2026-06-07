package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Documento;
import org.iesch.TFG.modelo.dto.DocumentoDTO;
import org.iesch.TFG.service.DocumentoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/documentos")
public class DocumentoController {

    /**
     * Controlador REST para la gestión de Documentos.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private DocumentoService documentoService;

    /**
     * Metodo creado para listar los Documentos de una obra
     */
    @GetMapping("/listarPorObra/{id}")
    public ResponseEntity<List<Documento>> listarPorObra(@PathVariable Long id){
        return ResponseEntity.ok(documentoService.listarDocumentosPorObras(id));
    }

    /**
     * Metodo usado para eliminar un documento segun su ID
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        documentoService.borrarDocumento(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Metodo usado para crear un nuevo documento
     */
    @PostMapping("/guardar")
    public ResponseEntity<?> guardarDocumento(@RequestBody DocumentoDTO dto) {
        return ResponseEntity.ok(documentoService.guardarDoc(dto));
    }
}
