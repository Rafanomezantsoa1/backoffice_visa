package com.visa.visa.entities;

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
@Table(name = "duplicata")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Duplicata {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_passeport", referencedColumnName = "id")
    private PasseportDemandeur passeportDemandeur;
    
    @ManyToOne
    @JoinColumn(name = "id_visa", referencedColumnName = "id")
    private Visa visa;
    
    @Column
    private String cause;
}
