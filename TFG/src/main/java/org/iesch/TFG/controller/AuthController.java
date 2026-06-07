package org.iesch.TFG.controller;

import org.iesch.TFG.modelo.Usuario;
import org.iesch.TFG.modelo.dto.Login;
import org.iesch.TFG.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;


@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/auth")
public class AuthController {

    /**
     * Controlador REST para la gestión de Autenticación.
     * Expone los endpoints de la API para el consumo desde el cliente móvil.
     */

    @Autowired
    private UsuarioService usuarioService;

    /**
     * Metodo usado para comprobar el login de los usuarios
     **/
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Login loginRequest) {
        Usuario usuario = usuarioService.autenticar(loginRequest);
        if (usuario != null) {
            return ResponseEntity.ok(usuario); // 200 OK con los datos del usuario
        } else {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body("Error: Email o contraseña incorrectos");
        }
    }

    /**
     * Metodo usado para comprobar el login de los usuarios con google
     **/
    @PostMapping("/google")
    public ResponseEntity<Usuario> loginGoogle(@RequestBody Map<String, String> body) {
        String email = body.get("email");
        String nombre = body.get("nombre");
        // Google ya ha verificado al usuario, así que solo buscamos o creamos
        Usuario usuario = usuarioService.autenticarOcrear(email, nombre);
        return ResponseEntity.ok(usuario);
    }
}