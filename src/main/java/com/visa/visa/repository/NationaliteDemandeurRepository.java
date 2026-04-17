package com.visa.visa.repository;

import com.visa.visa.entities.NationaliteDemandeur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface NationaliteDemandeurRepository extends JpaRepository<NationaliteDemandeur, Integer> {
}
