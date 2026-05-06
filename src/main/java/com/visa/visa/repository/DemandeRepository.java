package com.visa.visa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.Demande;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;

@Repository
public interface DemandeRepository extends JpaRepository<Demande, Integer> {

	@Query(value = "SELECT d.* FROM demande d LEFT JOIN passeport_demandeur p ON d.id_passeport = p.id LEFT JOIN date_visa dv ON dv.id_demande = d.id WHERE p.numero_passeport = :numeroPasseport GROUP BY d.id ORDER BY MAX(dv.date_delivrance) DESC, d.id DESC", nativeQuery = true)
	List<Demande> findByPassportOrderByLatestDate(@Param("numeroPasseport") String numeroPasseport);

	@Query("SELECT d FROM Demande d WHERE d.passeportDemandeur.demandeur.id = :demandeurId ORDER BY CASE WHEN d.id = :firstId THEN 0 ELSE 1 END, d.id DESC")
	List<Demande> findByDemandeurOrderWithFirst(@Param("demandeurId") Integer demandeurId, @Param("firstId") Integer firstId);
}
