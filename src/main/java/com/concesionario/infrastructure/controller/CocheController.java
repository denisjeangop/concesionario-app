package com.concesionario.infrastructure.controller;

import com.concesionario.application.port.in.GetCarUseCase;
import com.concesionario.domain.model.Coche;
import com.concesionario.infrastructure.controller.dto.CocheResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/coches")
public class CocheController {

    @Autowired
    GetCarUseCase getCarUseCase;

    @GetMapping(value = "/{id}")
    public CocheResponse getCocheById(@PathVariable Long id){
        Coche coche = getCarUseCase.getCarById(id);
        if (coche == null){
            return null;
        }
        return new CocheResponse(coche.getMarca(), coche.getModelo(), coche.getAnioFabricacion());
    }

    @GetMapping
    public List<CocheResponse> getAllCoches(){
        List<Coche> coches = getCarUseCase.getAllCars();
        if(coches == null){
            return null;
        }
        
        return coches.stream()
            .map(coche -> new CocheResponse(coche.getMarca(), coche.getModelo(), coche.getAnioFabricacion()))
            .collect(Collectors.toList());
    }


}
