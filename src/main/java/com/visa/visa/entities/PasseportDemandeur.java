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
@Table(name = "passeport_demandeur")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PasseportDemandeur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column
    private String numeroPasseport;
    
    @ManyToOne
    @JoinColumn(name = "id_demandeur", referencedColumnName = "id")
    private Demandeur demandeur;
    
    @Column
    private LocalDate datePass;
}
