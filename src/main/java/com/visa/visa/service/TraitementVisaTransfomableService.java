package com.visa.visa.service;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.visa.visa.entities.ContrainteDocumentTypeVisa;
import com.visa.visa.entities.DateVisa;
import com.visa.visa.entities.Demande;
import com.visa.visa.entities.Demandeur;
import com.visa.visa.entities.Document;
import com.visa.visa.entities.NationaliteDemandeur;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.entities.SituationFamilialeDemandeur;
import com.visa.visa.entities.Visa;
import com.visa.visa.entities.VisaDocument;
import com.visa.visa.repository.CategorieVisaRepository;
import com.visa.visa.repository.ContrainteDocumentFullRepository;
import com.visa.visa.repository.ContrainteDocumentRepository;
import com.visa.visa.repository.ContrainteDocumentTypeVisaRepository;
import com.visa.visa.repository.DateVisaRepository;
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
public class TraitementVisaTransfomableService {

    @Autowired
    private ContrainteDocumentTypeVisaRepository contrainteDocumentTypeVisaRepository;

    @Autowired
    private ContrainteDocumentRepository contrainteDocumentRepository;

    @Autowired
    private DemandeurRepository demandeurRepository;

    @Autowired
    private PasseportDemandeurRepository passeportDemandeurRepository;

    @Autowired
    private NationaliteDemandeurRepository nationaliteDemandeurRepository;

    @Autowired
    private SituationFamilialeDemandeurRepository situationFamilialeDemandeurRepository;

    @Autowired
    private VisaRepository visaRepository;

    @Autowired
    private DateVisaRepository dateVisaRepository;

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
    private DemandeRepository demandeRepository;

    @Autowired
    private CategorieVisaRepository categorieVisaRepository;

    @Autowired
    private StatutRepository statutRepository;

    @Autowired
    private ContrainteDocumentFullRepository contrainteDocumentFullRepository;

    // ============================= GET DOCUMENTS ==============================
    public List<ContrainteDocumentTypeVisa> getDocumentsTransformable() {
        return contrainteDocumentTypeVisaRepository.findAll().stream()
                .filter(c -> c.getTypeVisa() != null && c.getTypeVisa().getId() == 1)
                .collect(Collectors.toList());
    }

    public List<Document> getDocumentsByType(int typeVisaId) {
        return contrainteDocumentTypeVisaRepository
                .findByTypeVisa(typeVisaId)
                .stream()
                .map(c -> c.getDocument())
                .distinct()
                .collect(Collectors.toList());
    }
    public List<ContrainteDocumentTypeVisa> getDocumentsTransformableObligatoires() {
        return contrainteDocumentTypeVisaRepository.findAll().stream()
                .filter(c -> c.getTypeVisa() != null && c.getTypeVisa().getId() == 1 
                        && Boolean.TRUE.equals(c.getObligatoire()))
                .collect(Collectors.toList());
    }

    public List<Document> getDocumentTypesVisaTransfomable() {
        Integer typeVisaId = 1; // Transformable
        List<ContrainteDocumentTypeVisa> contraintes = contrainteDocumentTypeVisaRepository.findAll();        return contraintes.stream()
                .filter(c -> c.getTypeVisa() != null &&
                        c.getTypeVisa().getId().equals(typeVisaId))
                .map(ContrainteDocumentTypeVisa::getDocument)
                .distinct()
                .collect(Collectors.toList());
    }    /**
     * Récupère tous les documents associés à une catégorie de visa
     */
    public List<Document> getDocumentsByCategorieVisa(int categorieVisaId) {
        return contrainteDocumentRepository.findByCategorie(categorieVisaId).stream()
                .map(c -> c.getDocument())
                .distinct()
                .collect(Collectors.toList());
    }

    /**
     * Récupère tous les documents pour affichage (union du type ET de la catégorie)
     * Utilisé pour afficher les documents dynamiquement dans le formulaire
     */
    public List<Document> getDocumentsByTypeAndCategorie(int typeVisaId, int categorieVisaId) {

    List<Document> docsCategorie = contrainteDocumentRepository
            .findByCategorie(categorieVisaId)
            .stream()
            .map(c -> c.getDocument())
            .collect(Collectors.toList());

    List<Document> docsType = contrainteDocumentTypeVisaRepository
            .findByTypeVisa(typeVisaId)
            .stream()
            .map(c -> c.getDocument())
            .collect(Collectors.toList());

    // ✅ UNION propre sans doublons
    List<Document> result = new ArrayList<>();
    result.addAll(docsType);
    result.addAll(docsCategorie);

    return result.stream()
            .distinct()
            .collect(Collectors.toList());
}

    /**
     * Récupère les documents obligatoires pour un type de visa ET une catégorie
     * Union des deux listes de documents obligatoires
     */
    public List<Document> getDocumentsObligatoiresByTypeAndCategorie(int typeVisaId, int categorieVisaId) {
        // Documents obligatoires du type de visa
        List<Document> docsTypeObligatoires = contrainteDocumentTypeVisaRepository.findAll().stream()
                .filter(c -> c.getTypeVisa() != null && c.getTypeVisa().getId() == typeVisaId 
                        && Boolean.TRUE.equals(c.getObligatoire()))
                .map(ContrainteDocumentTypeVisa::getDocument)
                .collect(Collectors.toList());

        // Documents obligatoires de la catégorie
        List<Document> docsCategorieObligatoires = contrainteDocumentRepository.findObligatoiresByCategorie(categorieVisaId).stream()
                .map(c -> c.getDocument())
                .collect(Collectors.toList());

        // Union des deux listes (sans doublons)
        docsTypeObligatoires.addAll(docsCategorieObligatoires);
        return docsTypeObligatoires.stream().distinct().collect(Collectors.toList());
    }    // ============================= SAVE DEMANDE ==============================
    // public DemandeSaveResult saveDemande(
    //         String nom,
    //         String prenom,
    //         Date dateNaissance,
    //         String sexe,
    //         String telephone,
    //         String email,
    //         String adresseMada,
    //         List<Integer> nationalites,
    //         String numeroPasseport,
    //         Date datePass,
    //         int situationFamiliale,
    //         int typeVisa,
    //         int categorieVisa,
    //         Date dateDemande,
    //         List<Integer> documents) {

    //     // 1. VALIDATION DES CHAMPS REQUIS
    //     ValidationResult validation = validateRequiredFields(
    //             nom, dateNaissance, sexe, telephone, email, adresseMada, 
    //             numeroPasseport, datePass, dateDemande, nationalites, documents);

    //     if (!validation.isValid()) {
    //         return new DemandeSaveResult(false, validation.getErrors());
    //     }        // 2. VALIDATION DES DOCUMENTS OBLIGATOIRES (type + catégorie)
    //     DocumentValidationResult docValidation = checkDocumentsObligatoires(documents, typeVisa, categorieVisa);

    //     if (!docValidation.isValid()) {
    //         return new DemandeSaveResult(false, docValidation.getErrors());
    //     }

    //     try {
    //         // 3. CRÉER DEMANDEUR
    //         Demandeur demandeur = new Demandeur();
    //         demandeur.setNom(nom);
    //         demandeur.setPrenom(prenom != null ? prenom : "");
    //         demandeur.setDateNaissance(dateNaissance != null ? dateNaissance.toLocalDate() : null);
    //         demandeur.setSexe(sexe);
    //         demandeur.setTelephone(telephone);
    //         demandeur.setEmail(email);
    //         demandeur.setAdresseMada(adresseMada);
    //         demandeurRepository.save(demandeur);

    //         // 4. CRÉER PASSEPORT
    //         PasseportDemandeur passeport = new PasseportDemandeur();
    //         passeport.setNumeroPasseport(numeroPasseport);
    //         passeport.setDemandeur(demandeur);
    //         passeport.setDatePass(datePass != null ? datePass.toLocalDate() : null);
    //         passeportDemandeurRepository.save(passeport);

    //         // 5. AJOUTER NATIONALITÉS
    //         if (nationalites != null && !nationalites.isEmpty()) {
    //             for (Integer natId : nationalites) {
    //                 NationaliteDemandeur nationaliteDemandeur = new NationaliteDemandeur();
    //                 nationaliteDemandeur.setDemandeur(demandeur);
    //                 nationaliteDemandeur.setNationalite(nationaliteRepository.findById(natId).orElse(null));
    //                 nationaliteDemandeurRepository.save(nationaliteDemandeur);
    //             }
    //         }

    //         // 6. AJOUTER SITUATION FAMILIALE
    //         SituationFamilialeDemandeur situationFamilialeDemandeur = new SituationFamilialeDemandeur();
    //         situationFamilialeDemandeur.setDemandeur(demandeur);
    //         situationFamilialeDemandeur.setSituationFamiliale(
    //                 situationFamilialeRepository.findById(situationFamiliale).orElse(null));
    //         situationFamilialeDemandeur.setDateSituation(dateDemande != null ? dateDemande.toLocalDate() : null);
    //         situationFamilialeDemandeurRepository.save(situationFamilialeDemandeur);

    //         // 7. CRÉER DEMANDE
    //         Demande demande = new Demande();
    //         demande.setPasseportDemandeur(passeport);
    //         demande.setTypeVisa(typeVisaRepository.findById(1).orElse(null)); // Transformable
    //         demande.setCategorieVisa(categorieVisaRepository.findById(categorieVisa).orElse(null));
    //         demandeRepository.save(demande);

    //         // 8. CRÉER VISA
    //         Visa visa = new Visa();
    //         visa.setDemande(demande);
    //         visaRepository.save(visa);

    //         // 9. CRÉER DATE VISA
    //         DateVisa dateVisa = new DateVisa();
    //         dateVisa.setDemande(demande);
    //         dateVisa.setDateDelivrance(dateDemande != null ? dateDemande.toLocalDate() : null);
    //         dateVisaRepository.save(dateVisa);

    //         // 10. AJOUTER DOCUMENTS
    //         if (documents != null && !documents.isEmpty()) {
    //             for (Integer docId : documents) {
    //                 VisaDocument visaDocument = new VisaDocument();
    //                 visaDocument.setDemande(demande);
    //                 visaDocument.setDocument(documentRepository.findById(docId).orElse(null));
    //                 visaDocument.setFourni(true);
    //                 visaDocumentRepository.save(visaDocument);
    //             }
    //         }

    //         return new DemandeSaveResult(true, "Demande créée avec succès pour: " + nom + " " + prenom);

    //     } catch (Exception e) {
    //         List<String> errors = new ArrayList<>();
    //         errors.add("Erreur lors de la sauvegarde: " + e.getMessage());
    //         return new DemandeSaveResult(false, errors);
    //     }
    // }

    // ============================= SAVE DEMANDE ==============================
public DemandeSaveResult saveDemande(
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
        int typeVisa,
        int categorieVisa,
        Date dateDemande,
        List<Integer> documents) {

    // 1. VALIDATION DES CHAMPS
    ValidationResult validation = validateRequiredFields(
            nom, dateNaissance, sexe, telephone, email, adresseMada,
            numeroPasseport, datePass, dateDemande, nationalites, documents);

    if (!validation.isValid()) {
        return new DemandeSaveResult(false, validation.getErrors());
    }

    // 2. VALIDATION DOCUMENTS OBLIGATOIRES
    DocumentValidationResult docValidation =
            checkDocumentsObligatoires(documents, typeVisa, categorieVisa);

    if (!docValidation.isValid()) {
        return new DemandeSaveResult(false, docValidation.getErrors());
    }

    try {

        // ===================== 3. DEMANDEUR =====================
        Demandeur demandeur = new Demandeur();
        demandeur.setNom(nom);
        demandeur.setPrenom(prenom != null ? prenom : "");
        demandeur.setDateNaissance(dateNaissance != null ? dateNaissance.toLocalDate() : null);
        demandeur.setSexe(sexe);
        demandeur.setTelephone(telephone);
        demandeur.setEmail(email);
        demandeur.setAdresseMada(adresseMada);

        demandeurRepository.save(demandeur);

        // ===================== 4. PASSEPORT =====================
        PasseportDemandeur passeport = new PasseportDemandeur();
        passeport.setNumeroPasseport(numeroPasseport);
        passeport.setDemandeur(demandeur);
        passeport.setDatePass(datePass != null ? datePass.toLocalDate() : null);

        passeportDemandeurRepository.save(passeport);

        // ===================== 5. NATIONALITES =====================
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

        // ===================== 6. SITUATION FAMILIALE =====================
        situationFamilialeRepository.findById(situationFamiliale).ifPresent(sf -> {
            SituationFamilialeDemandeur sfd = new SituationFamilialeDemandeur();
            sfd.setDemandeur(demandeur);
            sfd.setSituationFamiliale(sf);
            sfd.setDateSituation(dateDemande != null ? dateDemande.toLocalDate() : null);

            situationFamilialeDemandeurRepository.save(sfd);
        });        // ===================== 7. DEMANDE =====================
        Demande demande = new Demande();
        demande.setPasseportDemandeur(passeport);

        // ⚠️ correction importante : on utilise bien typeVisa reçu
        demande.setTypeVisa(typeVisaRepository.findById(typeVisa).orElse(null));
        demande.setCategorieVisa(categorieVisaRepository.findById(categorieVisa).orElse(null));

        // 🔥 STATUT = 1 (DOSSIER CRÉÉ)
        demande.setStatut(statutRepository.findById(1).orElse(null));

        demandeRepository.save(demande);

        // ===================== 8. VISA =====================
        Visa visa = new Visa();
        visa.setDemande(demande);
        visaRepository.save(visa);        // ===================== 9. DATE VISA =====================
        DateVisa dateVisa = new DateVisa();
        dateVisa.setDemande(demande);
        dateVisa.setDateDelivrance(dateDemande != null ? dateDemande.toLocalDate() : null);
        // ⚠️ date_expiration sera définie lors de la validation (valider-demande.jsp)
        dateVisa.setDateExpiration(null);

        dateVisaRepository.save(dateVisa);

        // ===================== 10. DOCUMENTS =====================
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

        return new DemandeSaveResult(
                true,
                "Dossier créé avec succès pour " + nom + " " + prenom
        );

    } catch (Exception e) {
        return new DemandeSaveResult(
                false,
                List.of("Erreur serveur : " + e.getMessage())
        );
    }
}

    // ============================= VALIDATIONS ==============================
    private ValidationResult validateRequiredFields(
            String nom,
            Date dateNaissance,
            String sexe,
            String telephone,
            String email,
            String adresseMada,
            String numeroPasseport,
            Date datePass,
            Date dateDemande,
            List<Integer> nationalites,
            List<Integer> documents) {

        List<String> errors = new ArrayList<>();

        if (nom == null || nom.trim().isEmpty()) {
            errors.add("Le nom est obligatoire");
        }

        if (dateNaissance == null) {
            errors.add("La date de naissance est obligatoire");
        }

        if (sexe == null || sexe.trim().isEmpty()) {
            errors.add("Le sexe est obligatoire");
        }

        if (telephone == null || telephone.trim().isEmpty()) {
            errors.add("Le téléphone est obligatoire");
        }

        if (email == null || email.trim().isEmpty()) {
            errors.add("L'email est obligatoire");
        }

        if (adresseMada == null || adresseMada.trim().isEmpty()) {
            errors.add("L'adresse Madagascar est obligatoire");
        }

        if (numeroPasseport == null || numeroPasseport.trim().isEmpty()) {
            errors.add("Le numéro de passeport est obligatoire");
        }

        if (datePass == null) {
            errors.add("La date de délivrance du passeport est obligatoire");
        }

        if (dateDemande == null) {
            errors.add("La date de la demande est obligatoire");
        }

        if (nationalites == null || nationalites.isEmpty()) {
            errors.add("Au moins une nationalité doit être sélectionnée");
        }

        if (documents == null || documents.isEmpty()) {
            errors.add("Au moins un document doit être fourni");
        }

        return new ValidationResult(errors.isEmpty(), errors);
    }    private DocumentValidationResult checkDocumentsObligatoires(List<Integer> documentsProvidedIds, int typeVisaId, int categorieVisaId) {
        List<String> errors = new ArrayList<>();

        // Récupérer les documents obligatoires pour le type ET la catégorie
        List<Document> docsObligatoires = getDocumentsObligatoiresByTypeAndCategorie(typeVisaId, categorieVisaId);

        List<Document> manquants = new ArrayList<>();

        for (Document doc : docsObligatoires) {
            Integer docId = doc.getId();
            if (documentsProvidedIds == null || !documentsProvidedIds.contains(docId)) {
                manquants.add(doc);
            }
        }

        if (!manquants.isEmpty()) {
            String docNames = manquants.stream()
                    .map(Document::getNom)
                    .collect(Collectors.joining(", "));
            errors.add("Documents obligatoires manquants: " + docNames);
        }

        return new DocumentValidationResult(errors.isEmpty(), errors);
    }

    // ============================= HELPER METHODS ==============================
    public List<?> getNationalites() {
        return nationaliteRepository.findAll();
    }

    public List<?> getSituationsFamiliales() {
        return situationFamilialeRepository.findAll();
    }

    public List<?> getCategories() {
        return categorieVisaRepository.findAll();
    }

    // ============================= RESULT CLASSES ==============================
    public static class DemandeSaveResult {
        private boolean success;
        private Object message; // peut être String ou List<String>

        public DemandeSaveResult(boolean success, String message) {
            this.success = success;
            this.message = message;
        }

        public DemandeSaveResult(boolean success, List<String> errors) {
            this.success = success;
            this.message = errors;
        }

        public boolean isSuccess() {
            return success;
        }

        public Object getMessage() {
            return message;
        }

        public List<String> getErrors() {
            if (message instanceof List) {
                return (List<String>) message;
            }
            return new ArrayList<>();
        }

        public String getSuccessMessage() {
            if (message instanceof String) {
                return (String) message;
            }
            return "";
        }
    }

    public static class ValidationResult {
        private boolean valid;
        private List<String> errors;

        public ValidationResult(boolean valid, List<String> errors) {
            this.valid = valid;
            this.errors = errors;
        }

        public boolean isValid() {
            return valid;
        }

        public List<String> getErrors() {
            return errors;
        }
    }

    public static class DocumentValidationResult {
        private boolean valid;
        private List<String> errors;

        public DocumentValidationResult(boolean valid, List<String> errors) {
            this.valid = valid;
            this.errors = errors;
        }

        public boolean isValid() {
            return valid;
        }

        public List<String> getErrors() {
            return errors;
        }
    }
}