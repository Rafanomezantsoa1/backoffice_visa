package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;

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
    @JsonIgnore
    private List<VisaDocument> visaDocuments;
    
    @OneToMany(mappedBy = "document")
    private List<ContrainteDocument> contraintes;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Document)) return false;
        Document d = (Document) o;
        return id != null && id.equals(d.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
