package com.visa.visa.repository;

import com.visa.visa.entities.DateVisa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DateVisaRepository extends JpaRepository<DateVisa, Integer> {
}
