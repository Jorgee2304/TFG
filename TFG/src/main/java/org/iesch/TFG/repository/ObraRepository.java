package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Obra;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ObraRepository extends JpaRepository<Obra, Long> {

    List<Obra> findByClienteId(Long id);
}
