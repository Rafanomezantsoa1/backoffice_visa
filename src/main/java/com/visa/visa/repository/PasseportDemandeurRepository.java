package com.visa.visa.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.PasseportDemandeur;
import java.util.List;

@Repository
public interface PasseportDemandeurRepository extends JpaRepository<PasseportDemandeur, Integer> {
    // Optional<PasseportDemandeur> findByNumeroPasseport(String numeroPasseport);
    List<PasseportDemandeur> findByNumeroPasseport(String numeroPasseport);
}
