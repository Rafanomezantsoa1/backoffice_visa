package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "visa_document")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class VisaDocument {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_visa", referencedColumnName = "id")
    private Visa visa;
    
    @ManyToOne
    @JoinColumn(name = "id_document", referencedColumnName = "id")
    private Document document;
    
    @Column
    private Boolean fourni;
}
