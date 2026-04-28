package com.visa.visa.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.DuplicataSansDonnee;

@Repository
public interface DuplicataSansDonneeRepository extends JpaRepository<DuplicataSansDonnee, Integer> {
    Optional<DuplicataSansDonnee> findByDuplicataId(Integer duplicataId);
    Optional<DuplicataSansDonnee> findByDemandeId(Integer demandeId);
}
