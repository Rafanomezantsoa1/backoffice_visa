package com.visa.visa.repository;

import com.visa.visa.entities.PasseportDemandeur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PasseportDemandeurRepository extends JpaRepository<PasseportDemandeur, Integer> {
}
