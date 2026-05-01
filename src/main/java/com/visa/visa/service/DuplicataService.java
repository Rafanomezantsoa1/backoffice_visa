package com.visa.visa.service;

import java.time.LocalDate;
import java.util.List;
import java.util.logging.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.visa.visa.entities.DateVisa;
import com.visa.visa.entities.Duplicata;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.entities.Visa;
import com.visa.visa.repository.DateVisaRepository;
import com.visa.visa.repository.DuplicataRepository;
import com.visa.visa.repository.PasseportDemandeurRepository;
import com.visa.visa.repository.VisaRepository;

@Service
public class DuplicataService {

    private static final Logger logger = Logger.getLogger(DuplicataService.class.getName());

    @Autowired
    private DuplicataRepository duplicataRepository;

    @Autowired
    private PasseportDemandeurRepository passeportRepository;

    @Autowired
    private VisaRepository visaRepository;

    @Autowired
    private DateVisaRepository dateVisaRepository;

    /**
     * Récupère tous les duplicatas
     */
    public List<Duplicata> getAllDuplicatas() {
        return duplicataRepository.findAll();
    }

    /**
     * Récupère un duplicata par ID
     */
    public Duplicata getDuplicataById(int id) {
        return duplicataRepository.findById(id).orElse(null);
    }    /**
     * Crée un nouveau duplicata à partir du numéro de passeport et de la cause
     * Validations :
     * 1. Le passeport doit exister
     * 2. Le passeport doit avoir un visa en cours (dateExpiration > aujourd'hui)
     * 
     * @return "SUCCESS" si le duplicata a été créé avec succès
     *         "PASSEPORT_NOT_FOUND" si le passeport n'existe pas
     *         "VISA_NOT_FOUND" si aucun visa n'est associé au passeport
     *         "VISA_DATE_MISSING" si les informations de date du visa manquent
     *         "VISA_EXPIRED" si le visa a expiré
     *         "ERROR" en cas d'erreur système
     */
    public String creerDuplicata(String numeroPasseport, String cause) {
        try {
            logger.info(String.format("=== Début création duplicata pour passeport: %s ===", numeroPasseport));
            
            // VALIDATION 1: Vérifier que le passeport existe
            // PasseportDemandeur passeport = passeportRepository.findByNumeroPasseport(numeroPasseport)
            //         .orElse(null);
            List<PasseportDemandeur> passeports = passeportRepository.findByNumeroPasseport(numeroPasseport);

            if (passeports.isEmpty()) {
                return "PASSEPORT_NOT_FOUND";
            }

            PasseportDemandeur passeport = passeports.get(0);

            if (passeport == null) {
                logger.warning(String.format("Passeport non trouvé avec le numéro: %s", numeroPasseport));
                return "PASSEPORT_NOT_FOUND";
            }
              logger.info(String.format("✓ Passeport trouvé: ID=%d", passeport.getId()));

            // VALIDATION 2: Trouver le visa associé à ce passeport
            Visa visa = visaRepository.findByNumeroPasseport(numeroPasseport)
                    .orElse(null);

            if (visa == null) {
                logger.warning(String.format("Aucun visa trouvé pour le passeport: %s", numeroPasseport));
                return "VISA_NOT_FOUND";
            }
            
            logger.info(String.format("✓ Visa trouvé: ID=%d pour la demande: ID=%d", visa.getId(), visa.getDemande().getId()));            // VALIDATION 3: Vérifier que le visa est en cours (date expiration > aujourd'hui)
            DateVisa dateVisa = null;
            
            try {
                dateVisa = dateVisaRepository.findByDemandeId(visa.getDemande().getId()).orElse(null);
            } catch (Exception e) {
                logger.severe(String.format("Erreur lors de la recherche de DateVisa: %s", e.getMessage()));
                e.printStackTrace();
                return "VISA_DATE_MISSING";
            }

            if (dateVisa == null) {
                logger.warning(String.format("Informations de date du visa manquantes pour le passeport: %s", numeroPasseport));
                return "VISA_DATE_MISSING";
            }
            
            logger.info(String.format("✓ DateVisa trouvée: ID=%d", dateVisa.getId()));

            LocalDate dateExpiration = dateVisa.getDateExpiration();
            LocalDate today = LocalDate.now();

            if (dateExpiration == null) {
                logger.warning(String.format("Date d'expiration du visa manquante pour le passeport: %s", numeroPasseport));
                return "VISA_EXPIRATION_DATE_MISSING";
            }

            logger.info(String.format("Date d'expiration: %s, Aujourd'hui: %s", dateExpiration, today));

            if (dateExpiration.isBefore(today) || dateExpiration.isEqual(today)) {
                logger.warning(String.format("Le visa est expiré pour le passeport: %s. Date d'expiration: %s", numeroPasseport, dateExpiration));
                return "VISA_EXPIRED";
            }

            // Créer le duplicata
            Duplicata duplicata = new Duplicata(null, passeport, visa, cause);
            duplicataRepository.save(duplicata);
            
            logger.info(String.format("✓✓✓ Duplicata créé avec succès pour le passeport: %s, ID duplicata: %d", numeroPasseport, duplicata.getId()));
            return "SUCCESS";
            
        } catch (Exception e) {
            logger.severe(String.format("=== ERREUR CRITIQUE lors de la création du duplicata: %s - %s ===", 
                    e.getMessage(), e.getClass().getSimpleName()));
            e.printStackTrace();
            return "ERROR";
        }
    }

    /**
     * Récupère les duplicatas par numéro de passeport
     */
    public List<Duplicata> getDuplicatasByNumeroPasseport(String numeroPasseport) {
        return duplicataRepository.findByNumeroPasseport(numeroPasseport);
    }
}
