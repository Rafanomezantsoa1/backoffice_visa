package com.visa.visa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.Duplicata;

@Repository
public interface DuplicataRepository extends JpaRepository<Duplicata, Integer> {
    
    @Query("""
            SELECT d
            FROM Duplicata d
            WHERE d.passeportDemandeur.numeroPasseport = :numeroPasseport
            """)
    List<Duplicata> findByNumeroPasseport(@Param("numeroPasseport") String numeroPasseport);
}
