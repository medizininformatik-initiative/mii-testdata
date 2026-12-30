// ============================================================================
// MII Person Module - AllergieUnvertraeglichkeit
// Covers: https://www.medizininformatik-initiative.de/fhir/modul-person/StructureDefinition/AllergieUnvertraeglichkeit
// ============================================================================

Instance: mii-exa-test-data-patient-1-allergie-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-person/StructureDefinition/AllergieUnvertraeglichkeit
Usage: #example
Description: "AllergyIntolerance: Penicillin-Allergie (Urtikaria, moderat) fuer Patient 1"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#inactive "Inactive"
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed "Confirmed"
// Abatement-Extension: Allergie seit 2023 nicht mehr nachweisbar (inaktiv)
* extension[abatement].valueDateTime = "2023-11-01"
* type = #allergy
* category = #medication
* criticality = #high
* code = $sct#91936005 "Allergy to penicillin (finding)"
* patient = Reference(mii-exa-test-data-patient-1)
* encounter = Reference(mii-exa-test-data-patient-1-encounter-1)
* onsetDateTime = "2018-06-12"
* recordedDate = "2024-02-23T12:30:00+01:00"
* reaction.manifestation = $sct#126485001 "Urticaria (disorder)"
* reaction.severity = #moderate
* reaction.exposureRoute = $sct#26643006 "Oral route (qualifier value)"

// Variante: Beginn (onsetRange) und Ende (abatement als Range) mit Lebensphase
Instance: mii-exa-test-data-patient-1-allergie-2
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-person/StructureDefinition/AllergieUnvertraeglichkeit
Usage: #example
Description: "AllergyIntolerance: Penicillin-Allergie fuer Patient 1, Beginn und Ende als Altersbereich mit Lebensphase"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#inactive "Inactive"
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed "Confirmed"
* type = #allergy
* category = #medication
* criticality = #high
* code = $sct#91936005 "Allergy to penicillin (finding)"
* patient = Reference(mii-exa-test-data-patient-1)
* encounter = Reference(mii-exa-test-data-patient-1-encounter-1)
* recordedDate = "2024-02-23T12:30:00+01:00"
* reaction.manifestation = $sct#126485001 "Urticaria (disorder)"
* reaction.severity = #moderate
* reaction.exposureRoute = $sct#26643006 "Oral route (qualifier value)"
* onsetRange.low = 30 'a' "Jahre"
* onsetRange.high = 35 'a' "Jahre"
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept = $sct#41847000 "Adulthood (qualifier value)"
* extension[abatement].valueRange.low = 40 'a' "Jahre"
* extension[abatement].valueRange.high = 45 'a' "Jahre"
* extension[abatement].valueRange.extension[Lebensphase-Ende].valueCodeableConcept = $sct#41847000 "Adulthood (qualifier value)"
