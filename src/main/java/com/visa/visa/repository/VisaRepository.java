package com.visa.visa.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.Visa;

@Repository
public interface VisaRepository extends JpaRepository<Visa, Integer> {    @Query(value = "SELECT v.* FROM visa v " +
                   "JOIN demande d ON v.id_demande = d.id " +
                   "JOIN passeport_demandeur p ON d.id_passeport = p.id " +
                   "WHERE p.numero_passeport = ?1 " +
                   "ORDER BY v.id DESC LIMIT 1", nativeQuery = true)
    Optional<Visa> findByNumeroPasseport(String numeroPasseport);
    
    @Query(value = "SELECT v.* FROM visa v WHERE v.id_demande = ?1 LIMIT 1", nativeQuery = true)
    Optional<Visa> findByDemandeId(Integer demandeId);
    
    @Query("SELECT v FROM Visa v LEFT JOIN FETCH v.demande d LEFT JOIN FETCH d.passeportDemandeur")
    List<Visa> findAllWithDemande();
}
