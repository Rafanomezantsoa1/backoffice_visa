package com.visa.visa.repository;

import com.visa.visa.entities.CategorieVisa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CategorieVisaRepository extends JpaRepository<CategorieVisa, Integer> {
}
