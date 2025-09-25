package com.concesionario.application.service;

import com.concesionario.application.port.in.GetCarUseCase;
import com.concesionario.application.port.out.CarRepositoryPort;
import com.concesionario.domain.model.Coche;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CarService implements GetCarUseCase {

    @Autowired
    CarRepositoryPort carRepositoryPort;

    @Override
    public Coche getCarById(Long id) {
        return carRepositoryPort.getById(id);
    }

    @Override
    public List<Coche> getAllCars() {
        return carRepositoryPort.getAll();
    }

    @Override
    public List<Coche> getCarsByBrand(String brand) {
        return List.of();
    }
}