package com.visa.visa.repository;

import com.visa.visa.entities.SituationFamilialeDemandeur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SituationFamilialeDemandeurRepository extends JpaRepository<SituationFamilialeDemandeur, Integer> {
}
