package com.visa.visa.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.DateVisa;
import java.util.List;

@Repository
public interface DateVisaRepository extends JpaRepository<DateVisa, Integer> {
    
    @Query(value = "SELECT dv.* FROM date_visa dv WHERE dv.id_demande = :demandeId ORDER BY dv.id DESC LIMIT 1", nativeQuery = true)
    Optional<DateVisa> findByDemandeId(Integer demandeId);

}
