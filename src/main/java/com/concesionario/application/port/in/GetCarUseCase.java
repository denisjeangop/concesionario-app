package com.concesionario.application.port.in;

import com.concesionario.domain.model.Coche;

import java.util.List;

public interface GetCarUseCase {
    Coche getCarById(Long id);

    List<Coche> getAllCars();

    List<Coche> getCarsByBrand(String brand);


}