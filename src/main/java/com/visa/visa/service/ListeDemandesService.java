package com.visa.visa.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.visa.visa.entities.CarteResident;
import com.visa.visa.entities.DateVisa;
import com.visa.visa.entities.Demande;
import com.visa.visa.entities.DemandeDuplicata;
import com.visa.visa.entities.Document;
import com.visa.visa.entities.VisaDocument;
import com.visa.visa.repository.CarteResidentRepository;
import com.visa.visa.repository.CategorieVisaRepository;
import com.visa.visa.repository.ContrainteDocumentTypeVisaRepository;
import com.visa.visa.repository.DateVisaRepository;
import com.visa.visa.repository.DemandeDuplicataRepository;
import com.visa.visa.repository.DemandeRepository;
import com.visa.visa.repository.DocumentRepository;
import com.visa.visa.repository.NationaliteRepository;
import com.visa.visa.repository.SituationFamilialeRepository;
import com.visa.visa.repository.StatutRepository;
import com.visa.visa.repository.VisaDocumentRepository;
import com.visa.visa.repository.VisaRepository;

@Service
public class ListeDemandesService {    private static final Logger logger = Logger.getLogger(ListeDemandesService.class.getName());

    @Autowired
    private DemandeRepository demandeRepository;

    @Autowired
    private NationaliteRepository nationaliteRepository;

    @Autowired
    private SituationFamilialeRepository situationFamilialeRepository;

    @Autowired
    private CategorieVisaRepository categorieVisaRepository;

    @Autowired
    private DocumentRepository documentRepository;@Autowired
    private VisaDocumentRepository visaDocumentRepository;    @Autowired
    private ContrainteDocumentTypeVisaRepository contrainteDocumentTypeVisaRepository;

    @Autowired
    private StatutRepository statutRepository;    @Autowired
    private VisaRepository visaRepository;

    @Autowired
    private DateVisaRepository dateVisaRepository;

    @Autowired
    private DemandeDuplicataRepository demandeDuplicataRepository;    @Autowired
    private DemandeDuplicataService demandeDuplicataService;

    @Autowired
    private CarteResidentRepository carteResidentRepository;

    /**
     * Récupère toutes les demandes avec un statut spécifique
     * @param statutId l'ID du statut (1 = Dossier créé)
     * @return liste des demandes
     */
    public List<Demande> getDemandesParStatut(int statutId) {
        return demandeRepository.findAll().stream()
                .filter(d -> d.getStatut() != null && d.getStatut().getId() == statutId)
                .collect(Collectors.toList());
    }

    /**
     * Récupère toutes les demandes
     */
    public List<Demande> getAllDemandes() {
        return demandeRepository.findAll();
    }

    /**
     * Compte le nombre de demandes par statut
     */
    public long countByStatut(int statutId) {
        return demandeRepository.findAll().stream()
                .filter(d -> d.getStatut() != null && d.getStatut().getId() == statutId)
                .count();
    }    /**
     * Récupère une demande par son ID
     */
    public Demande getDemandeById(int id) {
        return demandeRepository.findById(id).orElse(null);
    }

    /**
     * Récupère tous les documents disponibles
     */
    public List<Document> getAllDocuments() {
        return documentRepository.findAll();
    }    /**
     * Récupère les documents fournis pour une demande
     */
    public List<Integer> getDocumentsFournisByDemande(int demandeId) {
        return visaDocumentRepository.findAll().stream()
                .filter(vd -> vd.getDemande() != null && vd.getDemande().getId() == demandeId && vd.getFourni())
                .map(vd -> vd.getDocument().getId())
                .collect(Collectors.toList());
    }

    /**
     * Récupère les documents fournis avec leurs détails pour une demande
     */
    public List<Document> getDocumentsFournisDetailsByDemande(int demandeId) {
        return visaDocumentRepository.findAll().stream()
                .filter(vd -> vd.getDemande() != null && vd.getDemande().getId() == demandeId && vd.getFourni())
                .map(vd -> vd.getDocument())
                .collect(Collectors.toList());
    }

    /**
     * Modifie les informations d'une demande y compris les documents
     */
    public boolean modifierDemande(int demandeId, String nom, String prenom, String telephone, String email, String adresseMada, List<Integer> documents) {
        try {
            Demande demande = demandeRepository.findById(demandeId).orElse(null);
            if (demande == null) {
                return false;
            }

            // Mettre à jour les informations du demandeur
            if (demande.getPasseportDemandeur() != null && demande.getPasseportDemandeur().getDemandeur() != null) {
                var demandeur = demande.getPasseportDemandeur().getDemandeur();
                demandeur.setNom(nom);
                demandeur.setPrenom(prenom);
                demandeur.setTelephone(telephone);
                demandeur.setEmail(email);
                demandeur.setAdresseMada(adresseMada);
                
                // Mettre à jour les documents
                if (documents != null) {
                    // Supprimer tous les documents actuels
                    visaDocumentRepository.findAll().stream()
                            .filter(vd -> vd.getDemande() != null && vd.getDemande().getId() == demandeId)
                            .forEach(visaDocumentRepository::delete);

                    // Ajouter les nouveaux documents
                    for (Integer docId : documents) {
                        documentRepository.findById(docId).ifPresent(doc -> {
                            VisaDocument vd = new VisaDocument();
                            vd.setDemande(demande);
                            vd.setDocument(doc);
                            vd.setFourni(true);
                            visaDocumentRepository.save(vd);
                        });
                    }
                }                demandeRepository.save(demande);
                return true;
            }
            return false;        } catch (Exception e) {
            logger.severe(String.format("Erreur lors de la modification de la demande: %s", e.getMessage()));
            return false;
        }
    }

    /**
     * Récupère toutes les nationalités
     */
    public List<?> getNationalites() {
        return nationaliteRepository.findAll();
    }

    /**
     * Récupère toutes les situations familiales
     */
    public List<?> getSituationsFamiliales() {
        return situationFamilialeRepository.findAll();
    }    /**
     * Récupère toutes les catégories de visa
     */
    public List<?> getCategories() {
        return categorieVisaRepository.findAll();
    }    /**
     * Récupère les documents pour un type de visa donnée
     */
    public List<Document> getDocumentsByTypeVisa(int typeVisaId) {
        return contrainteDocumentTypeVisaRepository.findByTypeVisa(typeVisaId).stream()
                .map(c -> c.getDocument())
                .collect(Collectors.toList());
    }    /**
     * Valide une demande avec les dates du visa
     * @param demandeId ID de la demande
     * @param dateDelivrance Date de délivrance (format: YYYY-MM-DD)
     * @param dateExpiration Date d'expiration (format: YYYY-MM-DD)
     * @return "SUCCESS" si succès, sinon message d'erreur
     */    public String validerDemande(int demandeId, String dateDelivrance, String dateExpiration) {
        try {
            Demande demande = demandeRepository.findById(demandeId).orElse(null);
            if (demande == null) {
                return "Demande introuvable";
            }

            // ⚠️ VÉRIFIER QUE LE STATUT EST "SCANNÉ" (ID=2) AVANT DE VALIDER
            if (demande.getStatut() == null || demande.getStatut().getId() != 2) {
                logger.warning(String.format("Tentative de validation avec statut incorrect. Demande ID=%d, Statut ID=%s", 
                        demandeId, demande.getStatut() != null ? demande.getStatut().getId() : "NULL"));
                return "❌ La demande doit être scanée avant validation. Statut actuel: " + 
                       (demande.getStatut() != null ? demande.getStatut().getNom() : "Inconnu");
            }

            // Valider et convertir les dates
            LocalDate dateDeliv;
            LocalDate dateExpir;
            try {
                dateDeliv = LocalDate.parse(dateDelivrance);
                dateExpir = LocalDate.parse(dateExpiration);
            } catch (Exception e) {
                return "Format de date invalide. Utilisez YYYY-MM-DD";
            }

            // Valider que l'expiration est après la délivrance
            if (dateExpir.isBefore(dateDeliv) || dateExpir.isEqual(dateDeliv)) {
                return "La date d'expiration doit être après la date de délivrance";
            }

            // Valider que la délivrance n'est pas dans le futur
            if (dateDeliv.isAfter(LocalDate.now())) {
                return "La date de délivrance ne peut pas être dans le futur";
            }

            // Changer le statut à "Délivré" (ID 3)
            demande.setStatut(statutRepository.findById(3).orElse(null));
            demandeRepository.save(demande);

            // Créer un nouveau visa
            com.visa.visa.entities.Visa visa = new com.visa.visa.entities.Visa();
            visa.setDemande(demande);
            visaRepository.save(visa);            // Créer l'entrée dans date_visa
            DateVisa dateVisa = new DateVisa();
            dateVisa.setDateDelivrance(dateDeliv);
            dateVisa.setDateExpiration(dateExpir);
            dateVisa.setDemande(demande);
            dateVisaRepository.save(dateVisa);            // Créer une carte résident automatiquement
            CarteResident carteResident = new CarteResident();
            carteResident.setDemande(demande);
            carteResident.setDateDelivrance(dateDeliv);
            carteResident.setDateExpiration(dateExpir);
            // Générer un numéro unique: CARTE_DEMANDE_ID_TIMESTAMP
            String numeroCarteResident = String.format("CARTE_%d_%d", demandeId, System.currentTimeMillis());
            carteResident.setNumero(numeroCarteResident);
            carteResidentRepository.save(carteResident);
            logger.info(String.format("Carte résident créée: %s (ID: %d)", numeroCarteResident, carteResident.getId()));

            logger.info(String.format("Demande validée avec succès (ID: %d). Visa créé avec dates: %s à %s", 
                    demandeId, dateDeliv, dateExpir));

            // VÉRIFIER SI C'EST UNE DEMANDE DE DUPLICATA
            DemandeDuplicata demandeDuplicata = demandeDuplicataRepository.findByDemandeId(demandeId).orElse(null);
            if (demandeDuplicata != null) {
                // C'est une demande de duplicata ! Appeler le service d'approbation
                String approvalResult = demandeDuplicataService.appouverDemandeDuplicata(demandeDuplicata.getId());
                if ("SUCCESS".equals(approvalResult)) {
                    logger.info(String.format("Demande de duplicata approuvée et duplicata créé (ID demande_duplicata: %d)", 
                            demandeDuplicata.getId()));
                } else {
                    logger.warning(String.format("Erreur lors de l'approbation de la demande de duplicata: %s", approvalResult));
                    return "Erreur lors de la création du duplicata: " + approvalResult;
                }
            }

            return "SUCCESS";

        } catch (Exception e) {
            logger.severe(String.format("Erreur lors de la validation de la demande: %s", e.getMessage()));
            return "Erreur système: " + e.getMessage();
        }
    }

    /**
     * Méthode retrocompatible pour l'ancienne signature
     * @deprecated Utilisez validerDemande(int, String, String) à la place
     */
    @Deprecated
    public boolean validerDemande(int demandeId) {
        String result = validerDemande(demandeId, LocalDate.now().toString(), LocalDate.now().plusYears(1).toString());
        return "SUCCESS".equals(result);
    }    /**
     * Récupère toutes les demandes avec statut "Délivré" (visas valides)
     */
    public List<Demande> getDemandesDelivrees() {
        return demandeRepository.findAll().stream()
                .filter(d -> d.getStatut() != null && d.getStatut().getId() == 3)
                .collect(Collectors.toList());
    }

    /**
     * Récupère les documents requis pour une demande (obligatoires selon type visa)
     */
    public List<Document> getDocumentsRequis(int demandeId) {
        Demande demande = getDemandeById(demandeId);
        if (demande == null) {
            return new ArrayList<>();
        }
        
        // Retourner tous les documents pour l'instant (peut être amélioré avec contraintes)
        return documentRepository.findAll();
    }
}
