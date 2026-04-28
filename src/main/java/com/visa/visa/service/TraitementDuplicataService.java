package com.visa.visa.service;

import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.visa.visa.entities.CategorieVisa;
import com.visa.visa.entities.Demande;
import com.visa.visa.entities.DemandeDuplicata;
import com.visa.visa.entities.Demandeur;
import com.visa.visa.entities.Document;
import com.visa.visa.entities.Nationalite;
import com.visa.visa.entities.NationaliteDemandeur;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.entities.SituationFamiliale;
import com.visa.visa.entities.SituationFamilialeDemandeur;
import com.visa.visa.entities.Visa;
import com.visa.visa.entities.VisaDocument;
import com.visa.visa.repository.CategorieVisaRepository;
import com.visa.visa.repository.DemandeDuplicataRepository;
import com.visa.visa.repository.DemandeRepository;
import com.visa.visa.repository.DemandeurRepository;
import com.visa.visa.repository.DocumentRepository;
import com.visa.visa.repository.NationaliteDemandeurRepository;
import com.visa.visa.repository.NationaliteRepository;
import com.visa.visa.repository.PasseportDemandeurRepository;
import com.visa.visa.repository.SituationFamilialeDemandeurRepository;
import com.visa.visa.repository.SituationFamilialeRepository;
import com.visa.visa.repository.StatutRepository;
import com.visa.visa.repository.TypeVisaRepository;
import com.visa.visa.repository.VisaDocumentRepository;
import com.visa.visa.repository.VisaRepository;

@Service
public class TraitementDuplicataService {

    private static final Logger logger = Logger.getLogger(TraitementDuplicataService.class.getName());

    // ...existing repositories...
    @Autowired
    private DemandeurRepository demandeurRepository;
    @Autowired
    private PasseportDemandeurRepository passeportDemandeurRepository;
    @Autowired
    private NationaliteDemandeurRepository nationaliteDemandeurRepository;
    @Autowired
    private SituationFamilialeDemandeurRepository situationFamilialeDemandeurRepository;
    @Autowired
    private DemandeRepository demandeRepository;
    @Autowired
    private VisaRepository visaRepository;
    @Autowired
    private VisaDocumentRepository visaDocumentRepository;
    @Autowired
    private NationaliteRepository nationaliteRepository;
    @Autowired
    private SituationFamilialeRepository situationFamilialeRepository;
    @Autowired
    private TypeVisaRepository typeVisaRepository;
    @Autowired
    private DocumentRepository documentRepository;
    @Autowired
    private CategorieVisaRepository categorieVisaRepository;
    @Autowired
    private StatutRepository statutRepository;
    @Autowired
    private DemandeDuplicataRepository demandeDuplicataRepository;

    public static class DemandeSaveResult {
        private boolean success;
        private Object message;

        public DemandeSaveResult(boolean success, Object message) {
            this.success = success;
            this.message = message;
        }

        public boolean isSuccess() {
            return success;
        }

        public String getSuccessMessage() {
            return message instanceof String ? (String) message : "Succès";
        }

        public List<String> getErrors() {
            return message instanceof List ? (List<String>) message : new ArrayList<>();
        }
    }

    /**
     * Crée une demande de duplicata (processus identique à demande de visa)
     */
    public DemandeSaveResult saveDemandeDuplicata(
            String nom,
            String prenom,
            Date dateNaissance,
            String sexe,
            String telephone,
            String email,
            String adresseMada,
            List<Integer> nationalites,
            String numeroPasseport,
            Date datePass,
            int situationFamiliale,
            Date dateDemande,
            List<Integer> documents,
            String causeDuplicata) {

        try {
            logger.info("=== Création demande duplicata ===");

            // ===================== 1. DEMANDEUR =====================
            Demandeur demandeur = new Demandeur();
            demandeur.setNom(nom);
            demandeur.setPrenom(prenom != null ? prenom : "");
            demandeur.setDateNaissance(dateNaissance != null ? dateNaissance.toLocalDate() : null);
            demandeur.setSexe(sexe);
            demandeur.setTelephone(telephone);
            demandeur.setEmail(email);
            demandeur.setAdresseMada(adresseMada);
            demandeurRepository.save(demandeur);

            // ===================== 2. PASSEPORT =====================
            PasseportDemandeur passeport = new PasseportDemandeur();
            passeport.setNumeroPasseport(numeroPasseport);
            passeport.setDemandeur(demandeur);
            passeport.setDatePass(datePass != null ? datePass.toLocalDate() : null);
            passeportDemandeurRepository.save(passeport);

            // ===================== 3. NATIONALITES =====================
            if (nationalites != null) {
                for (Integer natId : nationalites) {
                    nationaliteRepository.findById(natId).ifPresent(nat -> {
                        NationaliteDemandeur nd = new NationaliteDemandeur();
                        nd.setDemandeur(demandeur);
                        nd.setNationalite(nat);
                        nationaliteDemandeurRepository.save(nd);
                    });
                }
            }

            // ===================== 4. SITUATION FAMILIALE =====================
            situationFamilialeRepository.findById(situationFamiliale).ifPresent(sf -> {
                SituationFamilialeDemandeur sfd = new SituationFamilialeDemandeur();
                sfd.setDemandeur(demandeur);
                sfd.setSituationFamiliale(sf);
                sfd.setDateSituation(dateDemande != null ? dateDemande.toLocalDate() : null);
                situationFamilialeDemandeurRepository.save(sfd);
            });

            // ===================== 5. DEMANDE (Type visa = 2 = Non Transformable pour duplicata) =====================
            Demande demande = new Demande();
            demande.setPasseportDemandeur(passeport);
            demande.setTypeVisa(typeVisaRepository.findById(2).orElse(null)); // Non transformable
            demande.setCategorieVisa(categorieVisaRepository.findById(1).orElse(null));
            demande.setStatut(statutRepository.findById(1).orElse(null)); // "Dossier créé"
            demandeRepository.save(demande);

            // ===================== 6. VISA (auto-créé) =====================
            Visa visa = new Visa();
            visa.setDemande(demande);
            visaRepository.save(visa);

            // ===================== 7. DOCUMENTS =====================
            if (documents != null) {
                for (Integer docId : documents) {
                    documentRepository.findById(docId).ifPresent(doc -> {
                        VisaDocument vd = new VisaDocument();
                        vd.setDemande(demande);
                        vd.setDocument(doc);
                        vd.setFourni(true);
                        visaDocumentRepository.save(vd);
                    });
                }
            }

            // ===================== 8. DEMANDE DUPLICATA (Track la demande) =====================
            DemandeDuplicata demandeDuplicata = new DemandeDuplicata();
            demandeDuplicata.setDemande(demande);
            demandeDuplicata.setCause(causeDuplicata);
            demandeDuplicata.setStatut("En attente");
            demandeDuplicata.setDateCreation(LocalDate.now());
            demandeDuplicataRepository.save(demandeDuplicata);

            logger.info(String.format("✓✓✓ Demande duplicata créée: ID=%d", demande.getId()));
            return new DemandeSaveResult(true, "Demande de duplicata créée avec succès!");

        } catch (Exception e) {
            logger.severe(String.format("Erreur: %s", e.getMessage()));
            e.printStackTrace();
            List<String> errors = new ArrayList<>();
            errors.add("Erreur lors de la création: " + e.getMessage());
            return new DemandeSaveResult(false, errors);
        }
    }

    public List<Nationalite> getNationalites() {
        return nationaliteRepository.findAll();
    }

    public List<SituationFamiliale> getSituationsFamiliales() {
        return situationFamilialeRepository.findAll();
    }

    public List<CategorieVisa> getCategories() {
        return categorieVisaRepository.findAll();
    }

    public List<Document> getDocuments() {
        return documentRepository.findAll();
    }
}
