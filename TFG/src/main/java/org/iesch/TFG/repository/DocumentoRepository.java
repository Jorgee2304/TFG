package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Documento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface DocumentoRepository extends JpaRepository<Documento, Long> {
    // Cambia findbyObra_id por findByObra_Id (la B y la I en mayúsculas)
    List<Documento> findByObra_Id(Long id);}
