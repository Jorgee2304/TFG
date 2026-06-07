package org.iesch.TFG.modelo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import org.iesch.TFG.modelo.enums.Estado;

@Entity
@Table(name = "fases")
public class Fase {

    /**
     * Entidad JPA que representa una fase específica dentro de una obra.
     * Mapea la tabla 'fases' y define el estado de avance y porcentaje de ejecución.
     * Establece una relación Many-to-One con la entidad 'Obra' para el control
     * de la secuencia constructiva.
     */

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nombre;
    private Integer porcentaje;

    @Enumerated(EnumType.STRING)
    private Estado estado;

    @ManyToOne
    @JoinColumn(name = "obra_id")
    @JsonIgnoreProperties({"fases", "cliente", "presupuesto", "latitud", "longitud", "direccion", "fechaInicio", "fechaFin"})
    private Obra obra;

    public Fase() {
    }

    public Fase(Long id, String nombre, Integer porcentaje, Estado estado, Obra obra) {
        this.id = id;
        this.nombre = nombre;
        this.porcentaje = porcentaje;
        this.estado = estado;
        this.obra = obra;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Integer getPorcentaje() {
        return porcentaje;
    }

    public void setPorcentaje(Integer porcentaje) {
        this.porcentaje = porcentaje;
    }

    public Estado getEstado() {
        return estado;
    }

    public void setEstado(Estado estado) {
        this.estado = estado;
    }

    public Obra getObra() {
        return obra;
    }

    public void setObra(Obra obra) {
        this.obra = obra;
    }

    @Override
    public String toString() {
        return "Fase{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", porcentaje=" + porcentaje +
                ", estado=" + estado +
                ", obra=" + obra +
                '}';
    }
}
