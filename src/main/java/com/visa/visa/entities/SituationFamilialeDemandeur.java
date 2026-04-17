package com.visa.visa.entities;

import java.time.LocalDate;

import jakarta.persistence.Column;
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
@Table(name = "situation_familiale_demandeur")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class SituationFamilialeDemandeur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_situation", referencedColumnName = "id")
    private SituationFamiliale situationFamiliale;
    
    @Column
    private LocalDate dateSituation;
    
    @ManyToOne
    @JoinColumn(name = "id_demandeur", referencedColumnName = "id")
    private Demandeur demandeur;
}
