// ============================================================================
// MII Onkologie Test Data - Diagnosis Profiles (oBDS Chapter 5)
// ============================================================================

// Primary Tumor Diagnosis
Instance: mii-exa-test-data-onko-diagnose-1
InstanceOf: MII_PR_Onko_Diagnose_Primaertumor
Usage: #example
Description: "Onkologie Test Diagnose - Ovarialkarzinom"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* extension[Feststellungsdatum].valueDateTime = "2021-06-10"
* clinicalStatus = $condition-clinical#active
* verificationStatus.coding[condition-ver-status] = $condition-ver-status#confirmed
* verificationStatus.coding[primaertumorDiagnosesicherung] = $mii-cs-onko-primaertumor-diagnosesicherung#7 "histologische Untersuchung eines Primärtumors"
* code.coding[icd10-gm] = $ICD10GM|2021#C56 "Bösartige Neubildung des Ovars"
* code.coding[icd10-gm].version = "2021"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* recordedDate = "2021-06-15"
* bodySite.coding[primaertumorSeitenlokalisation] = $mii-cs-onko-seitenlokalisation#L "links"
* bodySite.coding[icd-o-3] = $ICDO3|2019#C56.9 "Ovar"
* bodySite.coding[snomed-ct] = $SCT#15497006 "Ovarian structure (body structure)"
* bodySite.coding[snomed-ct].version = "http://snomed.info/sct/900000000000207008/version/20240201"
* extension[occurredFollowing].valueReference = Reference(mii-exa-test-data-onko-fruehere-tumorerkrankung-1)
* code.coding[icd10-gm].extension[Diagnosesicherheit].valueCoding = $diagnosesicherheit#G "gesicherte Diagnose"
* code.coding[icd10-gm].extension[Seitenlokalisation].valueCoding = $seitenlokalisation#L "links"
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen].valueCoding = $mehrfachcodierungs-kennzeichen#"!"
* identifier.system = "https://www.charite.de/fhir/sid/onko-diagnose"
* identifier.value = "ONKO-DIAG-2021-001"
* evidence.code = $SCT#21522001 "Abdominal pain (finding)"
* evidence.detail = Reference(mii-exa-test-data-onko-liste-evidenz-1)
* extension[morphology-behavior-icdo3].valueCodeableConcept.coding = $ICDO3|2019#8461/3 "Hochgradiges seröses Karzinom"
* extension[morphology-behavior-icdo3].valueCodeableConcept.text = "High-grade seröses Karzinom"
* extension[dueTo].valueCodeableConcept = $SCT#718220008 "Hereditary breast and ovarian cancer syndrome"
* extension[ReferenzPrimaerdiagnose].valueReference = Reference(mii-exa-test-data-onko-diagnose-2)

// Variante: abgeschlossene Diagnose mit onsetRange (inkl. Lebensphase) und abatementDateTime
Instance: mii-exa-test-data-onko-diagnose-2
InstanceOf: MII_PR_Onko_Diagnose_Primaertumor
Usage: #example
Description: "Onkologie Diagnose-Variante - abgeschlossen, onsetRange mit Lebensphase-Beginn und abatementDateTime"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* extension[Feststellungsdatum].valueDateTime = "2015-03-01"
* clinicalStatus = $condition-clinical#resolved
* verificationStatus.coding[condition-ver-status] = $condition-ver-status#confirmed
* verificationStatus.coding[primaertumorDiagnosesicherung] = $mii-cs-onko-primaertumor-diagnosesicherung#7 "histologische Untersuchung eines Primärtumors"
* code.coding[icd10-gm] = $ICD10GM|2015#C50.4 "Bösartige Neubildung: Oberer äußerer Quadrant der Brustdrüse"
* code.coding[icd10-gm].version = "2015"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* recordedDate = "2015-03-01"
// Seit Onkologie 2027.0.0 haengt die Lebensphase am Range-Slice (onsetRange), nicht mehr an onsetAge.
* onsetRange.low = 55 'a' "Jahre"
* onsetRange.high = 59 'a' "Jahre"
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept.coding = $SCT#41847000 "Adulthood (qualifier value)"
* abatementDateTime = "2016-06-30"
// Das invasive Mammakarzinom ist aus dem 2014 diagnostizierten DCIS hervorgegangen
* extension[transformationVon].valueReference = Reference(mii-exa-test-data-onko-diagnose-4)

// Vorstufe zu Diagnose-2: DCIS, Ausgangspunkt der Transformation
Instance: mii-exa-test-data-onko-diagnose-4
InstanceOf: MII_PR_Onko_Diagnose_Primaertumor
Usage: #example
Description: "Onkologie Diagnose - DCIS (Vorstufe, Ziel der transformationVon-Extension von Diagnose-2)"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* extension[Feststellungsdatum].valueDateTime = "2014-11-20"
* clinicalStatus = $condition-clinical#resolved
* verificationStatus.coding[condition-ver-status] = $condition-ver-status#confirmed
* verificationStatus.coding[primaertumorDiagnosesicherung] = $mii-cs-onko-primaertumor-diagnosesicherung#7 "histologische Untersuchung eines Primärtumors"
* code.coding[icd10-gm] = $ICD10GM|2014#D05.1 "Carcinoma in situ der Milchgänge"
* code.coding[icd10-gm].version = "2014"
* code.text = "Duktales Carcinoma in situ (DCIS), oberer äußerer Quadrant links"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* recordedDate = "2014-11-20"
// Age-Variante ohne Lebensphase (die ist nur an Range zulaessig)
* onsetAge = 58 'a' "Jahre"
* abatementAge = 58 'a' "Jahre"
* bodySite.coding[icd-o-3] = $ICDO3|2019#C50.4 "Oberer äußerer Quadrant der Brust"

// Variante: abgeschlossene Diagnose mit abatementRange (inkl. Lebensphase)
Instance: mii-exa-test-data-onko-diagnose-3
InstanceOf: MII_PR_Onko_Diagnose_Primaertumor
Usage: #example
Description: "Onkologie Diagnose-Variante - abgeschlossen mit abatementRange und Lebensphase-Ende"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* extension[Feststellungsdatum].valueDateTime = "2010-05-01"
* clinicalStatus = $condition-clinical#resolved
* verificationStatus.coding[condition-ver-status] = $condition-ver-status#confirmed
* verificationStatus.coding[primaertumorDiagnosesicherung] = $mii-cs-onko-primaertumor-diagnosesicherung#7 "histologische Untersuchung eines Primärtumors"
* code.coding[icd10-gm] = $ICD10GM|2010#C44.3 "Sonstige bösartige Neubildungen: Haut sonstiger und nicht näher bezeichneter Teile des Gesichtes"
* code.coding[icd10-gm].version = "2010"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* recordedDate = "2010-05-01"
* abatementRange.low = 50 'a' "Jahre"
* abatementRange.high = 54 'a' "Jahre"
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept.coding = $SCT#41847000 "Adulthood (qualifier value)"

// Previous Tumor Disease
Instance: mii-exa-test-data-onko-fruehere-tumorerkrankung-1
InstanceOf: MII_PR_Onko_Fruehere_Tumorerkrankung
Usage: #example
Description: "Onkologie Test - Frühere Tumorerkrankung"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* extension[assertedDate].valueDateTime = "2015-03-01"
* clinicalStatus = $condition-clinical#remission
* verificationStatus = $condition-ver-status#confirmed
* category = http://terminology.hl7.org/CodeSystem/condition-category#encounter-diagnosis
* code.coding[icd10-gm] = $ICD10GM|2015#C50.4 "Bösartige Neubildung: Oberer äußerer Quadrant der Brustdrüse"
* code.coding[icd10-gm].version = "2015"
* code.text = "Mammakarzinom 2015, in Remission"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* recordedDate = "2015-03-15"
* bodySite.coding[icd-o-3] = $ICDO3|2019#C50.4 "Oberer äußerer Quadrant der Brust"
// Morphologie der frueheren Tumorerkrankung (ICD-O-3), passend zu C50.4.
// Gleiches Muster wie mii-exa-test-data-onko-diagnose-1 ($ICDO3#8461/3) und
// MTB ($ICDO3#8140/3); der frueher hier dokumentierte
// Terminology_TX_NoValid_1_CC betrifft die Expansion des filterbasierten
// ValueSets mii-vs-onko-icdo3-morphologie insgesamt, nicht diesen Kode.
* extension[morphology-behavior-icdo3].valueCodeableConcept.coding = $ICDO3|2019#8500/3 "Invasives duktales Karzinom o.n.A."
* extension[morphology-behavior-icdo3].valueCodeableConcept.text = "Invasiv-duktales Mammakarzinom"
* note.text = "Zustand nach brusterhaltender OP und adjuvanter Therapie 2015"

// Evidence List for Initial Diagnosis
Instance: mii-exa-test-data-onko-liste-evidenz-1
InstanceOf: MII_PR_Onko_Liste_Evidenz_Erstdiagnose
Usage: #example
Description: "Onkologie Test - Liste Evidenz Erstdiagnose"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/kds-testdata"
* status = #current
* mode = #snapshot
* title = "Liste der Evidenz zum Erstdiagnosezeitpunkt"
* subject = Reference(mii-exa-test-data-onko-patient-1)
* encounter = Reference(mii-exa-test-data-onko-encounter-1)
* entry[0].flag = $SCT#363679005 "Imaging (procedure)"
* entry[0].item = Reference(mii-exa-test-data-onko-befund-1)
