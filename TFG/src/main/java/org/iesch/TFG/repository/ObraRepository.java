package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Obra;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ObraRepository extends JpaRepository<Obra, Long> {

    /**
     * Repositorio para la persistencia de la entidad Obra.
     * Proporciona operaciones CRUD base mediante JpaRepository.
     */

    //Lista las obras de un cliente
    List<Obra> findByClienteId(Long id);
}
