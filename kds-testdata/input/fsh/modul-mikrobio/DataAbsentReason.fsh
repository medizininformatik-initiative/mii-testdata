// Mikrobiologie - dataAbsentReason-Variante

Instance: mii-exa-test-data-mikrobio-resistenzkategorie-status-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-mikrobio/StructureDefinition/mii-pr-mikrobio-resistenzkategorie-status
Usage: #example
Description: "Mikrobio: Resistenzkategorie-Status — MRSA-Status positiv - kein Wert, nur dataAbsentReason"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/mikrobiologie-lab-system"
* identifier[analyseBefundCode].type.coding[observationInstanceV2] = $v2-0203#OBI
* identifier[analyseBefundCode].system = "https://www.charite.de/fhir/sid/test-lab-results"
* identifier[analyseBefundCode].value = "resistenzkategorie-status-1-dar"
* identifier[analyseBefundCode].assigner.identifier.system = "https://www.medizininformatik-initiative.de/fhir/core/CodeSystem/core-location-identifier"
* identifier[analyseBefundCode].assigner.identifier.value = "DIZ-CHA"
* status = #final
* category[observation-category] = $observation-category#laboratory
* category[mibi-category] = $v2-0074#MB "Microbiology"
* subject = Reference(mii-exa-test-data-mikrobio-patient-1)
* subject.identifier.system = "https://www.charite.de/fhir/sid/patientenidentifikation"
* subject.identifier.value = "MIKROBIO-TEST-001"
* encounter = Reference(mii-exa-test-data-mikrobio-encounter-1)
* encounter.identifier.system = "https://www.charite.de/fhir/sid/encounter-identifier"
* encounter.identifier.value = "MIKROBIO-ENC-001"
* effectiveDateTime = "2026-04-04T10:30:00+02:00"
* effectiveDateTime.extension[+].url = "https://www.medizininformatik-initiative.de/fhir/core/modul-labor/StructureDefinition/QuelleKlinischesBezugsdatum"
* effectiveDateTime.extension[=].valueCoding = $sct#399445004 "Specimen collection date (observable entity)"
* issued = "2026-04-04T11:00:00+02:00"
* specimen = Reference(mii-exa-test-data-mikrobio-specimen-1)
* specimen.identifier.system = "https://www.charite.de/fhir/sid/Probennummer"
* specimen.identifier.value = "BLOOD-CULT-001"
* device = Reference(mii-exa-test-data-mikrobio-device-pcr-1)
* device.identifier.system = "https://www.charite.de/fhir/sid/device-identifier"
* device.identifier.value = "PCR-CYCLER-001"
* extension[+].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Observation.triggeredBy"
* extension[=].extension[+].url = "observation"
* extension[=].extension[=].valueReference = Reference(mii-exa-test-data-mikrobio-spezifische-bestimmung-1)
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #reflex
* code.coding = https://www.medizininformatik-initiative.de/fhir/modul-mikrobio/CodeSystem/mii-cs-mikrobio-resistenzkategorie#mrsa-status "MRSA-Status"
* method.coding = $sct#708068002 "Molecular genetics technique (qualifier value)"
* method.coding.display = "Molecular genetics technique (qualifier value)"
* basedOn = Reference(mii-exa-test-data-mikrobio-servicerequest-1)
* code.coding.version = "2027.0.0-ballot2"
* derivedFrom = Reference(mii-exa-test-data-mikrobio-resistenzmechanismen-1)
* dataAbsentReason = $data-absent-reason#not-performed "Not Performed"
* note.text = "Untersuchung nicht durchgefuehrt."
