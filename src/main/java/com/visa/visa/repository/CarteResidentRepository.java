package com.visa.visa.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.CarteResident;

@Repository
public interface CarteResidentRepository extends JpaRepository<CarteResident, Integer> {
    List<CarteResident> findByDemandeId(Integer demandeId);
    Optional<CarteResident> findByNumero(String numero);
}
