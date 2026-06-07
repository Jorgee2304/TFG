package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Long> {

    /**
     * Repositorio para la persistencia de la entidad Usuario.
     * Proporciona operaciones CRUD base mediante JpaRepository.
     */

    //Muestra un usuario por su email
    Optional<Usuario> findByEmail(String email);
}
