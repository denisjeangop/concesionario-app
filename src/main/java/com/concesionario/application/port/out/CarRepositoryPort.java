package com.concesionario.application.port.out;

import com.concesionario.domain.model.Coche;

import java.util.List;

public interface CarRepositoryPort {
    Coche getById(Long id);

    List<Coche> getAll();

}
