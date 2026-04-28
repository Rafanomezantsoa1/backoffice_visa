package com.visa.visa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.Demande;

@Repository
public interface DemandeRepository extends JpaRepository<Demande, Integer> {
}
