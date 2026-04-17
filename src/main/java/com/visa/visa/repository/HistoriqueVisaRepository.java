package com.visa.visa.repository;

import com.visa.visa.entities.HistoriqueVisa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface HistoriqueVisaRepository extends JpaRepository<HistoriqueVisa, Integer> {
}
