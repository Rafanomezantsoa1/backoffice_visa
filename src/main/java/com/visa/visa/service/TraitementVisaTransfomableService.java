package com.visa.visa.service;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.visa.visa.entities.CategorieVisa;
import com.visa.visa.entities.DateVisa;
import com.visa.visa.entities.Demandeur;
import com.visa.visa.entities.Document;
import com.visa.visa.entities.Nationalite;
import com.visa.visa.entities.NationaliteDemandeur;
import com.visa.visa.entities.PasseportDemandeur;
import com.visa.visa.entities.SituationFamiliale;
import com.visa.visa.entities.SituationFamilialeDemandeur;
import com.visa.visa.entities.TypeVisa;
import com.visa.visa.entities.Visa;
import com.visa.visa.entities.VisaDocument;
import com.visa.visa.repository.CategorieVisaRepository;
import com.visa.visa.repository.DateVisaRepository;
import com.visa.visa.repository.DemandeurRepository;
import com.visa.visa.repository.DocumentRepository;
import com.visa.visa.repository.NationaliteDemandeurRepository;
import com.visa.visa.repository.NationaliteRepository;
import com.visa.visa.repository.PasseportDemandeurRepository;
import com.visa.visa.repository.SituationFamilialeDemandeurRepository;
import com.visa.visa.repository.SituationFamilialeRepository;
import com.visa.visa.repository.TypeVisaRepository;
import com.visa.visa.repository.VisaDocumentRepository;
import com.visa.visa.repository.VisaRepository;

@Service
@Transactional
public class TraitementVisaTransfomableService {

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
    private CategorieVisaRepository categorieVisaRepository;    @Autowired
    private DocumentRepository documentRepository;

    @Transactional
    public void saveDemande(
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

        // 1. Créer et sauvegarder le Demandeur
        Demandeur demandeur = new Demandeur();
        demandeur.setNom(nom);
        demandeur.setPrenom(prenom);
        demandeur.setDateNaissance(dateNaissance != null ? dateNaissance.toLocalDate() : null);
        demandeur.setSexe(sexe);
        demandeur.setTelephone(telephone);
        demandeur.setEmail(email);
        demandeur.setAdresseMada(adresseMada);
        demandeurRepository.save(demandeur);

        // 2. Créer et sauvegarder le Passeport
        PasseportDemandeur passeport = new PasseportDemandeur();
        passeport.setNumeroPasseport(numeroPasseport);
        passeport.setDemandeur(demandeur);
        passeport.setDatePass(datePass != null ? datePass.toLocalDate() : null);
        passeportDemandeurRepository.save(passeport);

        // 3. Ajouter les Nationalités (multiple)
        if (nationalites != null && !nationalites.isEmpty()) {
            for (Integer natId : nationalites) {
                NationaliteDemandeur nationaliteDemandeur = new NationaliteDemandeur();
                nationaliteDemandeur.setDemandeur(demandeur);
                Nationalite nationalite = nationaliteRepository.findById(natId).orElse(null);
                nationaliteDemandeur.setNationalite(nationalite);
                nationaliteDemandeurRepository.save(nationaliteDemandeur);
            }
        }

        // 4. Ajouter la Situation Familiale
        SituationFamilialeDemandeur situationFamilialeDemandeur = new SituationFamilialeDemandeur();
        situationFamilialeDemandeur.setDemandeur(demandeur);
        SituationFamiliale situation = situationFamilialeRepository.findById(situationFamiliale).orElse(null);
        situationFamilialeDemandeur.setSituationFamiliale(situation);
        situationFamilialeDemandeur.setDateSituation(dateDemande != null ? dateDemande.toLocalDate() : null);
        situationFamilialeDemandeurRepository.save(situationFamilialeDemandeur);

        // 5. Créer le Visa
        Visa visa = new Visa();
        visa.setPasseportDemandeur(passeport);
        TypeVisa type = typeVisaRepository.findById(typeVisa).orElse(null);
        visa.setTypeVisa(type);
        CategorieVisa categorie = categorieVisaRepository.findById(categorieVisa).orElse(null);
        visa.setCategorieVisa(categorie);
        visaRepository.save(visa);

        // 6. Créer la Date Visa
        DateVisa dateVisa = new DateVisa();
        dateVisa.setVisa(visa);
        dateVisa.setDateDelivrance(dateDemande != null ? dateDemande.toLocalDate() : null);
        dateVisaRepository.save(dateVisa);

        // 7. Ajouter les Documents (multiple)
        if (documents != null && !documents.isEmpty()) {
            for (Integer docId : documents) {
                VisaDocument visaDocument = new VisaDocument();
                visaDocument.setVisa(visa);
                Document doc = documentRepository.findById(docId).orElse(null);
                visaDocument.setDocument(doc);
                visaDocument.setFourni(false); // Par défaut, le document n'est pas encore fourni
                visaDocumentRepository.save(visaDocument);
            }
        }

        System.out.println("✅ Demande de visa créée avec succès pour : " + nom + " " + prenom);
    }
}
