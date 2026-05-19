package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Documento;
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

    @Autowired
    private DocumentoService documentoService;

    @PostMapping("/upload")
    public ResponseEntity<Documento> upload(@RequestParam("file") MultipartFile file, @RequestParam("obraId") Long obraId) throws IOException {
        return ResponseEntity.ok(documentoService.subirDocumento(file, obraId));
    }

    @GetMapping("/listarPorObra/{id}")
    public ResponseEntity<List<Documento>> listarPorObra(@PathVariable Long id){
        return ResponseEntity.ok(documentoService.listarDocumentosPorObras(id));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        documentoService.borrarDocumento(id);
        return ResponseEntity.noContent().build();
    }
}
