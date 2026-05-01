package com.visa.visa.service;

import java.time.LocalDate;
import java.util.List;
import java.util.logging.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.visa.visa.entities.Demande;
import com.visa.visa.entities.DemandeDuplicata;
import com.visa.visa.entities.Duplicata;
import com.visa.visa.entities.DuplicataSansDonnee;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.entities.Visa;
import com.visa.visa.repository.DemandeDuplicataRepository;
import com.visa.visa.repository.DuplicataRepository;
import com.visa.visa.repository.DuplicataSansDonneeRepository;
import com.visa.visa.repository.PasseportDemandeurRepository;
import com.visa.visa.repository.VisaRepository;

@Service
public class DemandeDuplicataService {

    private static final Logger logger = Logger.getLogger(DemandeDuplicataService.class.getName());    @Autowired
    private DemandeDuplicataRepository demandeDuplicataRepository;

    @Autowired
    private PasseportDemandeurRepository passeportRepository;

    @Autowired
    private DuplicataRepository duplicataRepository;

    @Autowired
    private VisaRepository visaRepository;

    @Autowired
    private DuplicataSansDonneeRepository duplicataSansDonneeRepository;/**
     * Crée une demande de duplicata (LEGACY - à ne plus utiliser)
     * Le nouveau système utilise TraitementDuplicataService
     * 
     * @return "SUCCESS" si créée, ou code d'erreur
     */
    public String creerDemandeDuplicata(String numeroPasseport, String cause) {
        try {
            logger.info(String.format("=== Création demande duplicata pour passeport: %s ===", numeroPasseport));

            // Vérifier que le passeport existe
            // PasseportDemandeur passeport = passeportRepository.findByNumeroPasseport(numeroPasseport)
            //         .orElse(null);
            List<PasseportDemandeur> passeports = passeportRepository.findByNumeroPasseport(numeroPasseport);

            if (passeports.isEmpty()) {
                return "PASSEPORT_NOT_FOUND";
            }

            PasseportDemandeur passeport = passeports.get(0);

            if (passeport == null) {
                logger.warning(String.format("Passeport non trouvé: %s", numeroPasseport));
                return "PASSEPORT_NOT_FOUND";
            }

            logger.info(String.format("✓ Passeport trouvé: ID=%d", passeport.getId()));

            // Créer la demande de duplicata avec référence à sa demande associée
            DemandeDuplicata demande = new DemandeDuplicata();
            // Note: Dans le nouveau système, demande_duplicata référence une demande existante
            // Pour la compatibilité, on crée juste avec la cause
            demande.setCause(cause);
            demande.setStatut("En attente");
            demande.setDateCreation(LocalDate.now());

            demandeDuplicataRepository.save(demande);

            logger.info(String.format("✓✓✓ Demande duplicata créée: ID=%d", demande.getId()));
            return "SUCCESS";

        } catch (Exception e) {
            logger.severe(String.format("Erreur création demande duplicata: %s", e.getMessage()));
            e.printStackTrace();
            return "ERROR";
        }
    }

    /**
     * Récupère toutes les demandes en attente
     */
    public List<DemandeDuplicata> getDemandesEnAttente() {
        return demandeDuplicataRepository.findByStatut("En attente");
    }

    /**
     * Récupère une demande par ID
     */
    public DemandeDuplicata getDemandeById(int id) {
        return demandeDuplicataRepository.findById(id).orElse(null);
    }    /**
     * Approuve une demande de duplicata et crée le duplicata
     */
    public String appouverDemandeDuplicata(int demandeId) {
        try {
            DemandeDuplicata demande = getDemandeById(demandeId);
            if (demande == null) {
                return "NOT_FOUND";
            }

            // Récupérer le passeport via la demande associée
            PasseportDemandeur passeport = demande.getDemande() != null ? 
                demande.getDemande().getPasseportDemandeur() : null;
            
            if (passeport == null) {
                logger.warning("Passeport non trouvé pour la demande: " + demandeId);
                return "PASSEPORT_NOT_FOUND";
            }

            // Récupérer le visa depuis la demande
            Visa visa = visaRepository.findByDemandeId(demande.getDemande().getId()).orElse(null);

            if (visa == null) {
                logger.warning("Visa non trouvé pour la demande: " + demandeId);
                return "VISA_NOT_FOUND";
            }            // Créer l'entrée dans la table duplicata
            Duplicata duplicata = new Duplicata();
            duplicata.setPasseportDemandeur(passeport);
            duplicata.setVisa(visa);
            duplicata.setCause(demande.getCause());
            duplicataRepository.save(duplicata);

            logger.info(String.format("✓ Duplicata créé: ID=%d", duplicata.getId()));

            // Créer l'entrée dans duplicata_sans_donnee (lien demande → duplicata)
            DuplicataSansDonnee duplicataSansDonnee = new DuplicataSansDonnee();
            duplicataSansDonnee.setDemande(demande.getDemande());
            duplicataSansDonnee.setDuplicata(duplicata);
            duplicataSansDonneeRepository.save(duplicataSansDonnee);

            logger.info(String.format("✓ Entrée duplicata_sans_donnee créée: ID=%d", duplicataSansDonnee.getId()));

            // Mettre à jour le statut de la demande
            demande.setStatut("Approuvée");
            demandeDuplicataRepository.save(demande);

            logger.info(String.format("✓ Demande duplicata approuvée: ID=%d", demandeId));
            return "SUCCESS";

        } catch (Exception e) {
            logger.severe(String.format("Erreur approbation: %s", e.getMessage()));
            e.printStackTrace();
            return "ERROR";
        }
    }

    /**
     * Rejette une demande de duplicata
     */
    public String rejeterDemandeDuplicata(int demandeId, String motif) {
        try {
            DemandeDuplicata demande = getDemandeById(demandeId);
            if (demande == null) {
                return "NOT_FOUND";
            }

            demande.setStatut("Rejetée");
            demande.setMotifRejet(motif);
            demandeDuplicataRepository.save(demande);

            logger.info(String.format("✓ Demande duplicata rejetée: ID=%d", demandeId));
            return "SUCCESS";

        } catch (Exception e) {
            logger.severe(String.format("Erreur rejet: %s", e.getMessage()));
            e.printStackTrace();
            return "ERROR";
        }
    }
}
