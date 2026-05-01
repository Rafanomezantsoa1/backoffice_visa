package com.visa.visa.service;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.visa.visa.entities.Demande;
import com.visa.visa.entities.DemandeDuplicata;
import com.visa.visa.entities.Document;
import com.visa.visa.entities.Scan;
import com.visa.visa.entities.Statut;
import com.visa.visa.repository.DemandeRepository;
import com.visa.visa.repository.DemandeDuplicataRepository;
import com.visa.visa.repository.DocumentRepository;
import com.visa.visa.repository.ScanRepository;
import com.visa.visa.repository.StatutRepository;

@Service
public class ScanService {
    
    private static final Logger logger = Logger.getLogger(ScanService.class.getName());
    private static final String UPLOAD_DIR = "documents";
    
    @Autowired
    private ScanRepository scanRepository;
    
    @Autowired
    private DemandeRepository demandeRepository;
    
    @Autowired
    private DemandeDuplicataRepository demandeDuplicataRepository;
    
    @Autowired
    private DocumentRepository documentRepository;
    
    @Autowired
    private StatutRepository statutRepository;
      /**
     * Upload les fichiers scannés pour une demande
     */    public String uploadScans(int demandeId, List<MultipartFile> files, List<Integer> documentIds) {
        try {
            logger.info(String.format("📋 DÉBUT UPLOAD - Demande ID=%d, Fichiers=%d", demandeId, files != null ? files.size() : 0));
            
            Demande demande = demandeRepository.findById(demandeId).orElse(null);
            if (demande == null) {
                logger.warning("❌ Demande non trouvée: " + demandeId);
                return "Demande non trouvée";
            }
            logger.info(String.format("✓ Demande trouvée - Statut actuel: %d", demande.getStatut() != null ? demande.getStatut().getId() : null));
            
            // Créer le dossier documents s'il n'existe pas
            File uploadDir = new File(UPLOAD_DIR);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
                logger.info("Dossier créé: " + UPLOAD_DIR);
            }
            
            int uploadCount = 0;
            
            // Traiter chaque fichier
            if (files != null && !files.isEmpty()) {
                for (int i = 0; i < files.size(); i++) {
                    MultipartFile file = files.get(i);
                    
                    // Vérifier que le fichier n'est pas vide
                    if (file != null && !file.isEmpty()) {
                        Integer documentId = (documentIds != null && i < documentIds.size()) ? documentIds.get(i) : null;
                        
                        // Sauvegarder le fichier
                        String filename = "demande_" + demandeId + "_doc_" + (documentId != null ? documentId : i) + "_" + System.currentTimeMillis() + ".pdf";
                        Path filepath = Paths.get(UPLOAD_DIR, filename);
                        
                        try {
                            Files.write(filepath, file.getBytes());
                            logger.info(String.format("✓ Fichier uploadé: %s", filepath.toString()));
                            
                            // Créer l'entrée Scan
                            Scan scan = new Scan();
                            scan.setPathFichier(filepath.toString());
                            scan.setDemande(demande);
                            
                            // Associer le document si disponible
                            if (documentId != null) {
                                Document doc = documentRepository.findById(documentId).orElse(null);
                                if (doc != null) {
                                    scan.setDocument(doc);
                                    logger.info(String.format("  → Document: %s", doc.getNom()));
                                }
                            }
                            
                            scan.setDateScan(LocalDate.now());
                            
                            // Sauvegarder le scan
                            Scan savedScan = scanRepository.save(scan);
                            logger.info(String.format("✓✓ Scan enregistré en BD: ID=%d", savedScan.getId()));
                            
                            uploadCount++;
                        } catch (IOException e) {
                            logger.severe(String.format("Erreur lors du write du fichier: %s", e.getMessage()));
                            return "Erreur lors du save du fichier: " + e.getMessage();
                        } catch (Exception e) {
                            logger.severe(String.format("Erreur lors de l'enregistrement du scan: %s", e.getMessage()));
                            e.printStackTrace();
                            return "Erreur lors de l'enregistrement: " + e.getMessage();
                        }
                    }
                }
            }
              if (uploadCount > 0) {
                // Changer le statut à "Scanné (en attente)" (ID 2)
                logger.info(String.format("🔄 Changement de statut: 1 → 2"));
                Statut scanneStatut = statutRepository.findById(2).orElse(null);
                if (scanneStatut == null) {
                    logger.severe("❌ Statut 2 non trouvé en BD!");
                    return "Statut 'Scanné' non trouvé";
                }
                demande.setStatut(scanneStatut);
                Demande demandeUpdated = demandeRepository.save(demande);
                logger.info(String.format("✓✓✓ Demande mise à jour - Nouveau statut: %d", demandeUpdated.getStatut().getId()));
                logger.info(String.format("✓✓✓ %d fichiers scannés pour demande ID=%d. Statut changé à 'Scanné'", uploadCount, demandeId));
                return "SUCCESS";
            } else {
                logger.warning("⚠️ Aucun fichier valide n'a été uploadé");
                return "Aucun fichier n'a été uploadé";
            }
            
        } catch (Exception e) {
            logger.severe(String.format("Erreur système lors du scan: %s", e.getMessage()));
            e.printStackTrace();
            return "Erreur système: " + e.getMessage();
        }
    }
    
    /**
     * Récupère tous les scans d'une demande
     */
    public List<Scan> getScansByDemandeId(int demandeId) {
        return scanRepository.findByDemandeId(demandeId);
    }
    
    /**
     * Récupère tous les scans d'une demande de duplicata
     */
    public List<Scan> getScansByDemandeDuplicataId(int demandeDuplicataId) {
        return scanRepository.findByDemandeDuplicataId(demandeDuplicataId);
    }
    
    /**
     * Vérifie si tous les documents obligatoires ont été scannés
     */
    public boolean tousDocumentsScannés(int demandeId) {
        List<Scan> scans = getScansByDemandeId(demandeId);
        return scans != null && !scans.isEmpty();
    }
}
