package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Usuario;
import org.iesch.TFG.modelo.dto.Login;
import org.iesch.TFG.modelo.enums.Rol;
import org.iesch.TFG.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UsuarioService {

    /**
     * Servicio que centraliza la lógica de negocio de los Usuarios.
     * Garantiza la integridad de datos mediante transacciones.
     */

    @Autowired
    private UsuarioRepository usuarioRepository;

    /**
     * Obtinene los datos del usuario para
     * comprobar si el login es correcto
     */
    public Usuario autenticar(Login loginRequest) {
        // 1. Buscamos al usuario por su email
        Usuario usuario = usuarioRepository.findByEmail(loginRequest.getEmail()).orElse(null);

        //2. Comprobamos que la contraseña es correcta
        if (usuario != null && usuario.getPassword().equals(loginRequest.getPassword())){
            return usuario;
        }
        return null;
    }

    /**
     * Guarda los datos de un usuario de google
     */
    public Usuario autenticarOcrear(String email, String nombre) {
        return usuarioRepository.findByEmail(email)
                .orElseGet(() -> {
                    Usuario nuevo = new Usuario();
                    nuevo.setEmail(email);
                    nuevo.setNombre(nombre);
                    nuevo.setRol(Rol.USER);
                    return usuarioRepository.save(nuevo);
                });
    }
}