package org.iesch.TFG.component;

import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.Usuario;
import org.iesch.TFG.modelo.enums.Rol;
import org.iesch.TFG.repository.ObraRepository;
import org.iesch.TFG.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

@Component
public class DataSeed implements CommandLineRunner {

    @Autowired
    private UsuarioRepository usuarioRepository;
    @Autowired
    private ObraRepository obraRepository;

    @Override
    public void run(String... args) throws Exception {
        if (usuarioRepository.count() == 0) {
            // 1. Crear un Cliente
            Usuario cliente = new Usuario();
            cliente.setNombre("Juan Pérez");
            cliente.setEmail("juan@cliente.com");
            cliente.setPassword("1234"); // En el futuro usa BCrypt
            cliente.setRol(Rol.USER);
            usuarioRepository.save(cliente);

            // 2. Crear una Obra para ese cliente
            Obra obra = new Obra();
            obra.setNombre("Chalet Sierra");
            obra.setDireccion("Calle Falsa 123");
            obra.setPresupuesto(new BigDecimal("250000.00"));
            obra.setCliente(cliente);
            obraRepository.save(obra);

            System.out.println("¡Datos de prueba cargados con éxito!");

            System.out.println("\n \n"+ usuarioRepository.findAll());
            System.out.println("\n \n"+ obraRepository.findAll());


        }
    }
}