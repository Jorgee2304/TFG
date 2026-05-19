package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Documento;
import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.enums.Tipo;
import org.iesch.TFG.repository.DocumentoRepository;
import org.iesch.TFG.repository.ObraRepository;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class DocumentoService {

    @Autowired
    private DocumentoRepository documentoRepository;

    @Autowired
    private ObraRepository obraRepository;

    public Documento subirDocumento(MultipartFile file, Long obraId) throws IOException {
        // 1. Guardar el archivo físico
        String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
        Path path = Paths.get("uploads/" + fileName);
        Files.write(path, file.getBytes());

        // 2. Guardar en la base de datos
        Documento doc = new Documento();
        doc.setFechaSubida(LocalDateTime.now());
        doc.setNombre(file.getOriginalFilename().toLowerCase());
        if (fileName.contains("plano")) {
            doc.setTipo(Tipo.PLANO);
        } else if (fileName.contains("licencia")) {
            doc.setTipo(Tipo.LICENCIA);
        } else if (fileName.contains("contrato")) {
            doc.setTipo(Tipo.CONTRATO);
        } else if (fileName.contains("presupuesto") || fileName.endsWith(".xlsx")) {
            doc.setTipo(Tipo.PRESUPUESTO);
        } else {
            doc.setTipo(Tipo.OTRO);
        }

        // URL para que el móvil lo vea (IP del emulador o de tu PC)
        doc.setUrl("http://10.0.2.2:8080/uploads/" + fileName);

        Obra obra = obraRepository.findById(obraId).get();
        doc.setObra(obra);
        documentoRepository.save(doc);
        return doc;
    }


    public List<Documento> listarDocumentosPorObras(Long id) {
        return documentoRepository.findByObra_Id(id);
    }

    public void borrarDocumento(Long id) {
        Optional<Documento> docOpt = documentoRepository.findById(id);

        if (docOpt.isPresent()) {
            Documento doc = docOpt.get();

            // 1. Borrar el archivo físico del PC
            try {
                // Extraemos el nombre del archivo de la URL
                String fileName = doc.getUrl().substring(doc.getUrl().lastIndexOf("/") + 1);
                Path path = Paths.get("uploads/" + fileName);
                Files.deleteIfExists(path);
            } catch (IOException e) {
                System.out.println("Error al borrar archivo físico: " + e.getMessage());
            }

            // 2. Borrar el registro de la base de datos
            documentoRepository.deleteById(id);
        }
    }
}
