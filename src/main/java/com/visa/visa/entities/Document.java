package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Entity
@Table(name = "document")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Document {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column(nullable = false)
    private String nom;
    
    @OneToMany(mappedBy = "document")
    private List<VisaDocument> visaDocuments;
    
    @OneToMany(mappedBy = "document")
    private List<ContrainteDocument> contraintes;
}
