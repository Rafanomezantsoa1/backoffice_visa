# 📊 Diagrammes & Schémas - Système de Validations Duplicata

## 🔄 Diagramme de Flux - Création de Duplicata

```
START
  │
  ▼
┌─────────────────────────────────────┐
│ POST /duplicatas/creer              │
│ (numeroPasseport, cause)            │
└────────────┬────────────────────────┘
             │
             ▼
      ┌──────────────────┐
      │ Champ vide?      │
      └──┬──────────┬────┘
      OUI│          │NON
         ▼          └─────────────────────┐
    ┌────────────┐                       │
    │ ERREUR:    │                       ▼
    │ "Requis"   │                ┌──────────────────────┐
    │            │                │ DuplicataService     │
    │ Retour     │                │ creerDuplicata()     │
    │ Formulaire │                └─────────┬────────────┘
    └────────────┘                         │
         ▲                                 ▼
         │                        ┌──────────────────────┐
         │                        │ V1: Passeport existe │
         │                        │ findByNumero(num)    │
         │                        └──┬──────────┬────────┘
         │                        OUI│          │NON
         └────────────────────────┐  │          │
                                  │  │          ▼
                                  │  │   ┌──────────────────┐
                                  │  │   │ Code Error:      │
                                  │  │   │ PASSEPORT_       │
                                  │  │   │ NOT_FOUND        │
                                  │  │   └────────┬─────────┘
                                  │  │            │
                                  │  └────────────┼───┐
                                  │               │   │
                                  │               ▼   │
                                  │        ┌──────────────────┐
                                  │        │ V2: Visa existe  │
                                  │        │ findByDemande()  │
                                  │        └──┬──────────┬────┘
                                  │        OUI│          │NON
                                  │           │          ▼
                                  │           │   ┌──────────────────┐
                                  │           │   │ Code Error:      │
                                  │           │   │ VISA_NOT_FOUND   │
                                  │           │   └────────┬─────────┘
                                  │           │            │
                                  │           └────────────┼───┐
                                  │                        │   │
                                  │                        ▼   │
                                  │                 ┌──────────────────┐
                                  │                 │ V3: DateVisa ?   │
                                  │                 │ findByDemande()  │
                                  │                 └──┬──────────┬────┘
                                  │                 OUI│          │NON
                                  │                    │          ▼
                                  │                    │   ┌──────────────────┐
                                  │                    │   │ Code Error:      │
                                  │                    │   │ VISA_DATE_       │
                                  │                    │   │ MISSING          │
                                  │                    │   └────────┬─────────┘
                                  │                    │            │
                                  │                    └────────────┼───┐
                                  │                                 │   │
                                  │                                 ▼   │
                                  │                          ┌──────────────────┐
                                  │                          │ V4: DateExp != ? │
                                  │                          │ getDateExp()     │
                                  │                          └──┬──────────┬────┘
                                  │                          OUI│          │NON
                                  │                             │          ▼
                                  │                             │   ┌──────────────────┐
                                  │                             │   │ Code Error:      │
                                  │                             │   │ VISA_EXPIRATION_ │
                                  │                             │   │ DATE_MISSING     │
                                  │                             │   └────────┬─────────┘
                                  │                             │            │
                                  │                             └────────────┼───┐
                                  │                                          │   │
                                  │                                          ▼   │
                                  │                                   ┌──────────────────┐
                                  │                                   │ V5: DateExp >    │
                                  │                                   │ aujourd'hui ?    │
                                  │                                   └──┬──────────┬────┘
                                  │                                   OUI│          │NON
                                  │                                      │          ▼
                                  │                                      │   ┌──────────────────┐
                                  │                                      │   │ Code Error:      │
                                  │                                      │   │ VISA_EXPIRED     │
                                  │                                      │   └────────┬─────────┘
                                  │                                      │            │
                                  │                                      └────────────┼───┐
                                  │                                                   │   │
                                  │                                                   ▼   │
                                  │                                            ┌──────────────────┐
                                  │                                            │ INSERT Duplicata │
                                  │                                            │ save()           │
                                  │                                            └────────┬─────────┘
                                  │                                                     │
                                  │                                                     ▼
                                  │                                              ┌──────────────────┐
                                  │                                              │ return SUCCESS   │
                                  │                                              └────────┬─────────┘
                                  │                                                       │
                                  └───────────────────────────────────────────────────┬───┘
                                                                                       │
                                                                                       ▼
                                                                                ┌──────────────────┐
                                                                                │ getErrorMessage()│
                                                                                │ Localize message │
                                                                                └────────┬─────────┘
                                                                                         │
                                                                                         ▼
                                                                                  ┌──────────────────┐
                                                                                  │ SUCCESS?         │
                                                                                  └──┬──────────┬────┘
                                                                                  OUI│          │NON
                                                                                     ▼          │
                                                                              ┌──────────────┐ │
                                                                              │ Redirect:    │ │
                                                                              │ /lista?succ= │ │
                                                                              │ created      │ │
                                                                              └──────────────┘ │
                                                                                               │
                                                                                               ▼
                                                                                      ┌──────────────────┐
                                                                                      │ Return:          │
                                                                                      │ creer-duplicata  │
                                                                                      │ + error message  │
                                                                                      └────────┬─────────┘
                                                                                               │
                                                                                               ▼
                                                                                          DISPLAY
```

---

## 🧪 Matrice de Décision - Tests

```
┌─────────┬──────────────┬────────────┬──────────────┬─────────────┬─────────────┐
│ Cas     │ Passeport    │ Visa       │ DateVisa     │ DateExp     │ DateExp >   │
│ Numéro  │ Existe?      │ Existe?    │ Existe?      │ Existe?     │ Aujourd'hui?│
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 1  │ ✓ OUI        │ ✓ OUI      │ ✓ OUI        │ ✓ OUI       │ ✓ OUI       │
│ Succès  │              │            │              │             │             │
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 2  │ ✗ NON        │ X          │ X            │ X           │ X           │
│ Pass    │              │            │              │             │             │
│ Invalide│              │            │              │             │             │
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 3  │ ✓ OUI        │ ✗ NON      │ X            │ X           │ X           │
│ Pas visa│              │            │              │             │             │
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 4  │ ✓ OUI        │ ✓ OUI      │ ✗ NON        │ X           │ X           │
│ DateVisa│              │            │              │             │             │
│ manquant│              │            │              │             │             │
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 5  │ ✓ OUI        │ ✓ OUI      │ ✓ OUI        │ ✗ NON       │ X           │
│ Date    │              │            │              │             │             │
│ manquant│              │            │              │             │             │
├─────────┼──────────────┼────────────┼──────────────┼─────────────┼─────────────┤
│ TEST 6  │ ✓ OUI        │ ✓ OUI      │ ✓ OUI        │ ✓ OUI       │ ✗ NON       │
│ Expiré  │              │            │              │             │             │
└─────────┴──────────────┴────────────┴──────────────┴─────────────┴─────────────┘

Légende:
  ✓ OUI  = Condition satisfaite, continue
  ✗ NON  = Condition échouée, retour erreur
  X      = Pas évalué (validation précédente échouée)
```

---

## 🎯 Codes d'Erreur - Arbre de Décision

```
                        creerDuplicata()
                              │
                    ┌─────────┴─────────┐
                    │                   │
                ┌─ V1: Passeport? ──┐  │
                │                   │  │
                ▼ NON              ▼  ▼ OUI
        PASSEPORT_NOT_FOUND    (continue)
              │                   │
              │                   ▼
              │            ┌─ V2: Visa? ──┐
              │            │              │
              │            ▼ NON         ▼ OUI
              │      VISA_NOT_FOUND   (continue)
              │            │              │
              │            │              ▼
              │            │      ┌─ V3: DateVisa? ──┐
              │            │      │                  │
              │            │      ▼ NON             ▼ OUI
              │            │  VISA_DATE_MISSING (continue)
              │            │      │                  │
              │            │      │                  ▼
              │            │      │       ┌─ V4: DateExp? ──┐
              │            │      │       │                 │
              │            │      │       ▼ NON            ▼ OUI
              │            │      │  VISA_EXPIRATION_   (continue)
              │            │      │  DATE_MISSING          │
              │            │      │       │                ▼
              │            │      │       │       ┌─ V5: DateExp > now? ──┐
              │            │      │       │       │                       │
              │            │      │       │       ▼ NON                  ▼ OUI
              │            │      │       │  VISA_EXPIRED           SUCCESS
              │            │      │       │       │
              └────────┬───┴───┬──┴───┬────┴───┬───┴────────┬─────────────┘
                       │       │      │        │            │
                       └───────┴──────┴────────┴────────┬───┘
                                                       │
                                        ┌──────────────┴─────────────┐
                                        │                            │
                                    Réponse                      Utilisateur
                                   (String)                          │
                                        │                            │
                            ┌───────────┴──────────┐                 │
                            │                      │                 │
                      SUCCESS                   ERROR_CODE            │
                            │                      │                 │
                            ▼                      ▼                 │
                    Redirect:/                  Message               │
                    /duplicatas/                d'erreur              │
                    liste                          │                 │
                            │                      ▼                 │
                            │                  getErrorMessage()     │
                            │                  │                     │
                            │                  ├─ PASSEPORT_... →   │
                            │                  │  "Passeport...     │
                            │                  │                     │
                            │                  ├─ VISA_NOT_...  →   │
                            │                  │  "Aucun visa...    │
                            │                  │                     │
                            │                  ├─ VISA_EXPIRED  →   │
                            │                  │  "Visa expiré...   │
                            │                  │                     │
                            │                  └─ ...               │
                            │                                        │
                            └────────────┬─────────────────────────┬─┘
                                         │                         │
                                    ✅ SUCCÈS                  ❌ ERREUR
                                 (Duplicata créé)         (Retour formulaire)
```

---

## 🔐 Validations - Matrice de Sécurité

```
┌──────────────────┬─────────────┬──────────────┬──────────────────┐
│ Type Validation  │ Menace      │ Protection   │ Code             │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ V1: Passeport    │ SQL Inject  │ JPA Param    │ findByNumero()   │
│ Lookup           │ Enum Attack │ Messages Gen │ PASSEPORT_...    │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ V2: Visa Lookup  │ NULL ptr    │ Optional     │ findByDemande()  │
│                  │ Logic Bomb  │ Null checks  │ VISA_NOT_FOUND   │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ V3: DateVisa     │ NULL ptr    │ Optional     │ findByDemande()  │
│ Lookup           │ Data Access │ Try-catch    │ VISA_DATE_...    │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ V4: DateExp      │ NULL ptr    │ != null      │ getDateExp()     │
│ Check            │ Logic error │ Check        │ VISA_EXPIRATION_ │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ V5: DateExp >    │ Logic Bomb  │ LocalDate    │ isBefore()       │
│ today            │ Time Attack │ Comparison   │ VISA_EXPIRED     │
├──────────────────┼─────────────┼──────────────┼──────────────────┤
│ Global           │ XSS         │ JSP Encoding │ JSP + Spring     │
│                  │ CSRF        │ Spring Token │ StandardTag      │
└──────────────────┴─────────────┴──────────────┴──────────────────┘
```

---

## 📈 Diagramme de Cascade - Erreurs

```
Niveau 1: INPUT VALIDATION (Controller)
  - Champ vide? → "Requis"
  
Niveau 2: BUSINESS LOGIC (Service)
  │
  ├─ V1: Entity Lookup
  │   └─ Pas trouvé? → Code Error Spécifique
  │
  ├─ V2: Relationship Check
  │   └─ Pas associé? → Code Error Spécifique
  │
  ├─ V3: Data Integrity
  │   └─ Manquant? → Code Error Spécifique
  │
  └─ V4: Business Rule
      └─ Violé? → Code Error Spécifique

Niveau 3: ERROR TRANSLATION (Controller)
  - String Code → Message français
  - Model + Message → Formulaire
  
Niveau 4: PRESENTATION (JSP)
  - Message affiché à l'utilisateur
```

---

## 🎁 Résumé des Codes

| Niveau | Code | Message | Action |
|--------|------|---------|--------|
| **Input** | N/A | "Requis" | HTML5 |
| **L1** | PASSEPORT_NOT_FOUND | "Passeport inexistant" | Vérifier numéro |
| **L2** | VISA_NOT_FOUND | "Pas de visa" | Créer visa |
| **L3a** | VISA_DATE_MISSING | "Données manquantes" | Support |
| **L3b** | VISA_EXPIRATION_... | "Date manquante" | Support |
| **L4** | VISA_EXPIRED | "Visa expiré" | Renouveler |
| **System** | ERROR | "Erreur système" | Réessayer |

---

## 🚀 Performance - Timeline

```
User Input
    │
    ├─ 10ms: HTML5 Validation
    │
    ├─ 50ms: HTTP Request
    │
    ├─ 10ms: Controller Validation
    │    │
    │    └─ 100ms: V1 Query
    │    │    └─ 50ms: DB Lookup (indexed)
    │    │    └─ 50ms: Result processing
    │    │
    │    └─ 100ms: V2 Query
    │    │    └─ 50ms: DB Lookup
    │    │    └─ 50ms: Filter
    │    │
    │    └─ 50ms: V3 Query
    │    │    └─ 50ms: DB Lookup (indexed)
    │    │
    │    └─ 50ms: V4-V5 Validation
    │    │    └─ 50ms: Date comparison
    │    │
    │    └─ 100ms: Insert (si succès)
    │         └─ 100ms: DB Insert
    │
    ├─ 50ms: Response Creation
    │
    └─ 50ms: HTTP Response

TOTAL TEMPS: ~500ms (succès)
TOTAL TEMPS: ~200ms (erreur early)
```

---

## 📊 Requête SQL - Complexité

```
V1: SELECT passeport
    WHERE numero = ?
    Time: O(1) [Index]
    
V2: SELECT visa
    FROM visa
    JOIN demande
    WHERE demande.passeport_id = ?
    Time: O(n) → O(1) [Filter]
    
V3: SELECT date_visa
    WHERE demande_id = ?
    Time: O(1) [Index]
    
V4-V5: Comparaison en mémoire
    Time: O(1)
    
INSERT: INSERT INTO duplicata
    Time: O(1)

TOTAL: O(n) → O(1) si optimisé
```

