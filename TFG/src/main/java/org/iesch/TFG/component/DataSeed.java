package org.iesch.TFG.component;

import org.iesch.TFG.modelo.*;
import org.iesch.TFG.modelo.enums.EstadoIncidencia;
import org.iesch.TFG.modelo.enums.Rol;
import org.iesch.TFG.modelo.enums.Tipo;
import org.iesch.TFG.repository.*;
import org.iesch.TFG.service.ObraService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Arrays;

//Clase dedicada a la creación de datos para la base de datos
@Component
public class DataSeed implements CommandLineRunner {

    @Autowired
    private UsuarioRepository usuarioRepository;
    @Autowired
    private ObraRepository obraRepository;
    @Autowired
    private ObraService obraService;
    @Autowired
    private FaseRepository faseRepository;
    @Autowired
    private IncidenciasRepository incidenciaRepository;
    @Autowired
    private DocumentoRepository documentoRepository;
    @Autowired
    private EmpresaRepository empresaRepository;
    @Autowired
    private EmpleadoRepository empleadoRepository;

    @Override
    public void run(String... args) throws Exception {
        if (usuarioRepository.count() == 0) {

            //CREAR USUARIOS (ADMIN y USER)
            Usuario admin = new Usuario(null, "Admin Jefe", "jorge@tfg.com", "1234", Rol.ADMIN, "600111222");
            Usuario user = new Usuario(null, "Juan Pérez", "juan@cliente.com", "1234", Rol.USER, "600333444");
            usuarioRepository.save(admin);
            usuarioRepository.save(user);

            //CREAR EMPRESAS
            Empresa empresa1 = new Empresa(null, "Construcciones Teruel S.L.", "B12345678", "Obra Civil", null, 3, null);
            Empresa empresa2 = new Empresa(null, "Instalaciones Eléctricas Val", "B87654321", "Electricidad", null, 2, null);
            empresaRepository.saveAll(Arrays.asList(empresa1, empresa2));

            //CREAR OBRAS
            Obra obra1 = new Obra(null, "Residencial Teruel", "Avenida Sagunto 123", "Teruel", 40.34, -1.10, LocalDate.now().minusMonths(2), null, new BigDecimal("250000.00"), admin, null);
            Obra obra2 = new Obra(null, "Chalet Sierra", "Calle vieja1", "Paris", 40.35, -1.11, LocalDate.now().minusMonths(1), null, new BigDecimal("150000.00"), user, null);
            obraRepository.save(obra1);
            obraRepository.save(obra2);

            //CREAMOS EMPLEADOS
            Empleado e1 = new Empleado(null, "Pedro el Capataz", "Jefe de Obra", "666777888", empresa1);
            Empleado e2 = new Empleado(null, "María la Técnica", "Arquitecta", "666999000", empresa1);
            Empleado e3 = new Empleado(null, "Javier el Oficial", "Albañil", "666111222", empresa1);
            Empleado e4 = new Empleado(null, "Carlos Voltio", "Electricista", "666555444", empresa2);
            Empleado e5 = new Empleado(null, "Lucía Chispas", "Técnica MT", "666444333", empresa2);
            empleadoRepository.saveAll(Arrays.asList(e1, e2, e3, e4, e5));

            //ASIGNAMOS EMPLEADOS A LAS EMPRESAS Y A LAS OBRAS
            obra1.setEmpresas(Arrays.asList(empresa1, empresa2)); // La obra grande tiene contratadas a las dos
            obra2.setEmpresas(Arrays.asList(empresa1));            // La obra pequeña solo a una
            obraRepository.saveAll(Arrays.asList(obra1, obra2));
            obraService.crearObraConFases(obra1);
            obraService.crearObraConFases(obra2);

            //CREAR INCIDENCIAS
            incidenciaRepository.save(new Incidencia(null, "Fuga de agua", "Tubería principal bloqueada", LocalDateTime.now(), EstadoIncidencia.PENDIENTE, obra1));
            incidenciaRepository.save(new Incidencia(null, "Falta ladrillos", "Proveedor retrasado", LocalDateTime.now(), EstadoIncidencia.RESUELTA, obra1));

            //CREAR DOCUMENTOS
            documentoRepository.save(new Documento(null, "Planos Generales", Tipo.PLANO, "https://www.orimi.com/pdf-test.pdf", LocalDateTime.now(), obra1));
            documentoRepository.save(new Documento(null, "Licencia Obra Mayor", Tipo.LICENCIA, "https://www.orimi.com/pdf-test.pdf", LocalDateTime.now(), obra1));

            System.out.println("¡Base de datos poblada con éxito para la prueba!");
        }
    }
}