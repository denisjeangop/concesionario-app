package com.concesionario.infrastructure.controller.dto;

public class CocheResponse {

    private String marca;
    private String modelo;
    private Integer anioFabricacion;

    // Constructores
    public CocheResponse() {}

    public CocheResponse(String marca, String modelo, Integer anioFabricacion) {
        this.marca = marca;
        this.modelo = modelo;
        this.anioFabricacion = anioFabricacion;
    }

    // Getters y Setters
    public String getMarca() { return marca; }
    public void setMarca(String marca) { this.marca = marca; }

    public String getModelo() { return modelo; }
    public void setModelo(String modelo) { this.modelo = modelo; }

    public Integer getAnioFabricacion() { return anioFabricacion; }
    public void setAnioFabricacion(Integer anioFabricacion) { this.anioFabricacion = anioFabricacion; }
}
