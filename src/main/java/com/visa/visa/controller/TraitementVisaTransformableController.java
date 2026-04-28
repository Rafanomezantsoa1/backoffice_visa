package com.visa.visa.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

@Controller
public class TraitementVisaTransformableController {

//     @Autowired
//     private TraitementVisaTransfomableService service;    @PostMapping("/saveVisaTransformable")
//     public String traiterDemande(HttpServletRequest request) {

//         // ================= PERSONNE =================
//         String nom = request.getParameter("nom");
//         String prenom = request.getParameter("prenom");
//         String sexe = request.getParameter("sexe");
//         String telephone = request.getParameter("telephone");
//         String email = request.getParameter("email");
//         String adresseMada = request.getParameter("adresse_mada");

//         // Date naissance
//         Date dateNaissance = null;
//         String dateNaissanceStr = request.getParameter("date_naissance");
//         if (dateNaissanceStr != null && !dateNaissanceStr.isEmpty()) {
//             dateNaissance = Date.valueOf(dateNaissanceStr);
//         }

//         // ================= NATIONALITES (MULTIPLE) =================
//         String[] nationalitesStr = request.getParameterValues("nationalites");
//         List<Integer> nationalites = new ArrayList<>();

//         if (nationalitesStr != null) {
//             for (String nat : nationalitesStr) {
//                 nationalites.add(Integer.parseInt(nat));
//             }
//         }

//         // ================= PASSEPORT =================
//         String numeroPasseport = request.getParameter("numero_passeport");

//         Date datePass = null;
//         String datePassStr = request.getParameter("date_pass");
//         if (datePassStr != null && !datePassStr.isEmpty()) {
//             datePass = Date.valueOf(datePassStr);
//         }

//         // ================= SITUATION FAMILIALE =================
//         int situationFamiliale = Integer.parseInt(request.getParameter("situation_familiale"));

//         // ================= CATEGORIE VISA =================
//         int categorieVisa = Integer.parseInt(request.getParameter("categorie_visa"));

//         // ================= DATE DEMANDE =================
//         Date dateDemande = null;
//         String dateDemandeStr = request.getParameter("date_demande");
//         if (dateDemandeStr != null && !dateDemandeStr.isEmpty()) {
//             dateDemande = Date.valueOf(dateDemandeStr);
//         }

//         // ================= DOCUMENTS (MULTIPLE) =================
//         String[] documentsStr = request.getParameterValues("documents");
//         List<Integer> documents = new ArrayList<>();

//         if (documentsStr != null) {
//             for (String doc : documentsStr) {
//                 documents.add(Integer.parseInt(doc));
//             }
//         }

//         // ================= APPEL SERVICE =================
//         // Le service fixe automatiquement typeVisa = 1 (Transformable)
//         service.saveDemande(
//             nom,
//             prenom,
//             dateNaissance,
//             sexe,
//             telephone,
//             email,
//             adresseMada,
//             nationalites,
//             numeroPasseport,
//             datePass,
//             situationFamiliale,
//             categorieVisa,
//             dateDemande,
//             documents
//         );        return "redirect:/accueil?success=true";
//     }    @GetMapping("/")
//     public String afficherFormulaire(Model model) {
//         // Charger les listes déroulantes
//         model.addAttribute("nationalites", nationaliteRepository.findAll());
//         model.addAttribute("situationsFamiliales", situationFamilialeRepository.findAll());
//         model.addAttribute("categories", categorieVisaRepository.findAll());
        
//         // Charger les documents du type Transformable (tous, obligatoires et non-obligatoires)
//         model.addAttribute("documents", service.getDocumentsTransformable());
//         return "accueil";
//     }    // ================= REPOSITORIES =================
//     @Autowired
//     private NationaliteRepository nationaliteRepository;

//     @Autowired
//     private SituationFamilialeRepository situationFamilialeRepository;

//     @Autowired
//     private CategorieVisaRepository categorieVisaRepository;
}