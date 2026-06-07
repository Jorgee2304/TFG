package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Documento;

import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.dto.DocumentoDTO;
import org.iesch.TFG.modelo.enums.Tipo;
import org.iesch.TFG.repository.DocumentoRepository;
import org.iesch.TFG.repository.ObraRepository;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class DocumentoService {

    /**
     * Servicio que centraliza la lógica de negocio de los Documentos.
     * Garantiza la integridad de datos mediante transacciones.
     */

    @Autowired
    private DocumentoRepository documentoRepository;

    @Autowired
    private ObraRepository obraRepository;

    /**
     * Muestra una lista de los documentos de una obra
     */
    public List<Documento> listarDocumentosPorObras(Long id) {
        return documentoRepository.findByObra_Id(id);
    }

    /**
     * Elimina un documento por su ID
     */
    public void borrarDocumento(Long id) {
        Optional<Documento> docOpt = documentoRepository.findById(id);
        documentoRepository.deleteById(id);
    }

    /**
     * Crear un nuevo docuemnto
     */
    public Object guardarDoc(DocumentoDTO dto) {
        Obra obra = obraRepository.findById(dto.getObraId())
                .orElseThrow(() -> new RuntimeException("Error: La obra con ID " + dto.getObraId() + " no existe en la BD."));

        Documento documento = new Documento();
        documento.setNombre(dto.getNombre());
        Tipo tipoEnum = switch (dto.getTipo().toUpperCase()) {
            case "PLANO" -> Tipo.PLANO;
            case "LICENCIA" -> Tipo.LICENCIA;
            case "CONTRATO" -> Tipo.CONTRATO;
            case "PRESUPUESTO" -> Tipo.PRESUPUESTO;
            default -> Tipo.OTRO;
        };
        documento.setTipo(tipoEnum);
        documento.setUrl(dto.getUrl());
        documento.setFechaSubida(LocalDateTime.now());
        documento.setObra(obra);
        return documentoRepository.save(documento);

    }
}
