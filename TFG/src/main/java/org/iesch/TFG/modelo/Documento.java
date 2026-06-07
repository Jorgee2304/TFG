package org.iesch.TFG.modelo;

import jakarta.persistence.*;
import org.iesch.TFG.modelo.enums.Tipo;

import java.time.LocalDateTime;

@Entity
@Table(name = "documentos")
public class Documento {

    /**
     * Entidad JPA que representa la tabla Documentos en la base de datos.
     * Mapea la tabla 'documentos' y establece una relación de pertenencia
     * mediante la clave foránea 'obra_id'
     * */

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nombre;

    @Enumerated(EnumType.STRING)
    private Tipo tipo;

    private String url;
    private LocalDateTime fechaSubida;

    @ManyToOne
    @JoinColumn(name = "obra_id")
    private Obra obra;

    public Documento() {
    }

    public Documento(Long id, String nombre, Tipo tipo, String url, LocalDateTime fechaSubida, Obra obra) {
        this.id = id;
        this.nombre = nombre;
        this.tipo = tipo;
        this.url = url;
        this.fechaSubida = fechaSubida;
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

    public Tipo getTipo() {
        return tipo;
    }

    public void setTipo(Tipo tipo) {
        this.tipo = tipo;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public LocalDateTime getFechaSubida() {
        return fechaSubida;
    }

    public void setFechaSubida(LocalDateTime fechaSubida) {
        this.fechaSubida = fechaSubida;
    }

    public Obra getObra() {
        return obra;
    }

    public void setObra(Obra obra) {
        this.obra = obra;
    }

    @Override
    public String toString() {
        return "Documento{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", tipo=" + tipo +
                ", url='" + url + '\'' +
                ", fechaSubida=" + fechaSubida +
                ", obra=" + obra +
                '}';
    }
}
