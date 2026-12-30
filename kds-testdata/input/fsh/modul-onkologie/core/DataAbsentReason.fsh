// Onkologie - dataAbsentReason-Varianten (Observation- und Komponentenebene)

Instance: mii-exa-test-data-onko-ecog-dar-1
InstanceOf: MII_PR_Onko_Allgemeiner_Leistungszustand_ECOG
Usage: #example
Description: "Onkologie Test ECOG - 1 - kein Wert, nur dataAbsentReason"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* status = #final
* code.coding[snomed] = $SCT#423740007 "ECOG performance status"
* code.coding[loinc] = $LNC#89262-0 "Physical performance [ECOG]"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* effectiveDateTime = "2021-06-15"
* focus = Reference(mii-exa-test-data-onko-diagnose-1)
* dataAbsentReason = $data-absent-reason#unknown "Unknown"
* note.text = "Wert nicht dokumentiert."

Instance: mii-exa-test-data-onko-karnofsky-dar-1
InstanceOf: MII_PR_Onko_Allgemeiner_Leistungszustand_Karnofsky
Usage: #example
Description: "Onkologie Test Karnofsky - 80% - kein Wert, nur dataAbsentReason"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* status = #final
* code.coding[snomed] = $SCT#761869008 "KPS (Karnofsky Performance Status) score"
* code.coding[loinc] = $LNC#89243-0 "Karnofsky Performance Status score"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* effectiveDateTime = "2021-06-15"
* focus = Reference(mii-exa-test-data-onko-diagnose-1)
* dataAbsentReason = $data-absent-reason#unknown "Unknown"
* note.text = "Wert nicht dokumentiert."

Instance: mii-exa-test-data-onko-tnm-t-kategorie-dar-1
InstanceOf: MII_PR_Onko_TNM_T_Kategorie
Usage: #example
Description: "Onkologie Test TNM T-Kategorie klinisch - ycT2(m), nach neoadjuvanter Therapie, multiple Tumoren - Komponenten mit dataAbsentReason"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* status = #final
* modifierExtension[yPraefix].valueCodeableConcept = $UICC#y "y"
* code.extension[cpPraefix].valueCodeableConcept = $UICC#c "c"
* code.coding = $SCT#399504009 "cT category (observable entity)"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* effectiveDateTime = "2021-08-17"
* method = $mii-cs-onko-tnm-version#8 "8. Auflage"
* valueCodeableConcept.coding[uicc] = $UICC#T2
* focus = Reference(mii-exa-test-data-onko-diagnose-1)
* component[anzahlTumoren].dataAbsentReason = $data-absent-reason#unknown "Unknown"
* note.text = "Wert nicht dokumentiert."
