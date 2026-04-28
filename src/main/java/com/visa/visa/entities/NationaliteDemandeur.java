package com.visa.visa.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "nationalite_demandeur")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class NationaliteDemandeur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_demandeur", referencedColumnName = "id")
    private Demandeur demandeur;
    
    @ManyToOne
    @JoinColumn(name = "id_nationalite", referencedColumnName = "id")
    private Nationalite nationalite;
}
