package org.iesch.TFG.modelo.dto;


public class DocumentoDTO {

    /**
     * Modelo para enviar los datos del documento
     * */

    private Long obraId;
    private String nombre;
    private String tipo;
    private String url;

    public DocumentoDTO() {
    }

    public DocumentoDTO(Long obraId, String nombre, String tipo, String url) {
        this.obraId = obraId;
        this.nombre = nombre;
        this.tipo = tipo;
        this.url = url;
    }

    public Long getObraId() {
        return obraId;
    }

    public void setObraId(Long obraId) {
        this.obraId = obraId;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    @Override
    public String toString() {
        return "DocumentoDTO{" +
                "obraId=" + obraId +
                ", nombre='" + nombre + '\'' +
                ", tipo='" + tipo + '\'' +
                ", url='" + url + '\'' +
                '}';
    }
}