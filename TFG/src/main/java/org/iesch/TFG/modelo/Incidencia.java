package org.iesch.TFG.modelo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import org.iesch.TFG.modelo.enums.EstadoIncidencia;

import java.time.LocalDateTime;

@Entity
public class Incidencia {

    /**
     * Entidad JPA que representa una incidencia detectada en obra.
     * Mapea la tabla 'incidencia' y permite el seguimiento del estado de los problemas
     * reportados, estableciendo una relación Many-to-One con la entidad 'Obra'.
     */

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String titulo;
    private String descripcion;
    private LocalDateTime fechaCreacion;

    @Enumerated(EnumType.STRING)
    private EstadoIncidencia estado;

    @ManyToOne
    @JoinColumn(name = "obra_id")
    @JsonIgnoreProperties({"fases", "cliente", "presupuesto", "latitud", "longitud", "direccion", "fechaInicio", "fechaFin"})
    private Obra obra;

    public Incidencia() {
    }

    public Incidencia(Long id, String titulo, String descripcion, LocalDateTime fechaCreacion, EstadoIncidencia estado, Obra obra) {
        this.id = id;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaCreacion = fechaCreacion;
        this.estado = estado;
        this.obra = obra;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public LocalDateTime getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDateTime fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public EstadoIncidencia getEstado() {
        return estado;
    }

    public void setEstado(EstadoIncidencia estado) {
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
        return "Incidencia{" +
                "id=" + id +
                ", titulo='" + titulo + '\'' +
                ", descripcion='" + descripcion + '\'' +
                ", fechaCreacion=" + fechaCreacion +
                ", estado=" + estado +
                ", obra=" + obra +
                '}';
    }
}