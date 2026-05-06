package com.visa.visa.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.CrossOrigin;

import com.visa.visa.entities.DateVisa;
import com.visa.visa.entities.Demande;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.repository.DateVisaRepository;
import com.visa.visa.repository.DemandeRepository;
import com.visa.visa.repository.PasseportDemandeurRepository;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/external")
public class ExternalApiController {

    @Autowired
    private DemandeRepository demandeRepository;

    @Autowired
    private PasseportDemandeurRepository passeportRepository;

    @Autowired
    private DateVisaRepository dateVisaRepository;

    @GetMapping("/search")
    public ResponseEntity<List<Map<String, Object>>> search(
            @RequestParam(name = "passport", required = false) String passport,
            @RequestParam(name = "demandeId", required = false) Integer demandeId) {

        List<Demande> demandes = new ArrayList<>();

        if (passport != null && !passport.isBlank()) {
            demandes = demandeRepository.findByPassportOrderByLatestDate(passport);
        } else if (demandeId != null) {
            Optional<Demande> first = demandeRepository.findById(demandeId);
            if (first.isPresent()) {
                Demande d = first.get();
                Integer demandeurId = d.getPasseportDemandeur() != null && d.getPasseportDemandeur().getDemandeur() != null
                        ? d.getPasseportDemandeur().getDemandeur().getId()
                        : null;
                if (demandeurId != null) {
                    demandes = demandeRepository.findByDemandeurOrderWithFirst(demandeurId, demandeId);
                } else {
                    // fallback: just return the single demande
                    demandes.add(d);
                }
            }
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (Demande d : demandes) {
            Map<String, Object> m = new HashMap<>();
            m.put("id", d.getId());
            if (d.getStatut() != null) {
                m.put("statutId", d.getStatut().getId());
                m.put("statutLabel", d.getStatut().getNom() == null ? d.getStatut().getId() : d.getStatut().getNom());
            } else {
                m.put("statutId", null);
                m.put("statutLabel", null);
            }

            if (d.getPasseportDemandeur() != null) {
                PasseportDemandeur p = d.getPasseportDemandeur();
                m.put("numeroPasseport", p.getNumeroPasseport());
                if (p.getDemandeur() != null) {
                    m.put("demandeurId", p.getDemandeur().getId());
                    m.put("nom", p.getDemandeur().getNom());
                    m.put("prenom", p.getDemandeur().getPrenom());
                } else {
                    m.put("nom", null);
                    m.put("prenom", null);
                }
            } else {
                m.put("numeroPasseport", null);
                m.put("demandeurId", null);
                m.put("nom", null);
                m.put("prenom", null);
            }

            // latest date visa if any
            Optional<DateVisa> dv = dateVisaRepository.findByDemandeId(d.getId());
            m.put("dateDelivrance", dv.map(DateVisa::getDateDelivrance).map(Object::toString).orElse(null));

            result.add(m);
        }

        return ResponseEntity.ok(result);
    }
}
