package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Documento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface DocumentoRepository extends JpaRepository<Documento, Long> {

    /**
     * Repositorio para la persistencia de la entidad Usuario.
     * Proporciona operaciones CRUD base mediante JpaRepository.
     */

    //Lista los documentos de una obra
    List<Documento> findByObra_Id(Long id);}
