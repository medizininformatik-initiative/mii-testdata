// ============================================================================
// MII Lungenfunktion Test Data - Umgebungs- und Koerpermass-Observations
// CO2-Konzentration, Lufttemperatur, Luftfeuchtigkeit (focus = Umgebung).
// Das Profil mii-pr-lungenfunktion-gewicht ist mit Lungenfunktion 2027.0.0
// ersatzlos entfallen; die beiden Gewichts-Instanzen sind deshalb entfernt.
// ============================================================================

// CO2-Konzentration im Messraum
Instance: mii-exa-test-data-lungenfunktion-co2-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-lungenfunktion/StructureDefinition/mii-pr-lungenfunktion-co2-konzentration
Usage: #example
Description: "Lungenfunktion CO2-Konzentration im Messraum: 0.05 %"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/lungenfunktion-messplatz"
* status = #final
* category = $observation-category#social-history
* code.coding[sct] = $sct20260701#250780004 "Carbon dioxide concentration (observable entity)"
* subject = Reference(mii-exa-test-data-lungenfunktion-patient-1)
* focus = Reference(mii-exa-test-data-lungenfunktion-umgebung-1)
* issued = "2025-02-18T12:00:00+01:00"
* valueQuantity = 0.05 '%' "%"
* interpretation = $v3-ObservationInterpretation#N "Normal"

// Lufttemperatur im Messraum
Instance: mii-exa-test-data-lungenfunktion-lufttemperatur-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-lungenfunktion/StructureDefinition/mii-pr-lungenfunktion-lufttemperatur
Usage: #example
Description: "Lungenfunktion Lufttemperatur im Messraum: 21.5 Cel"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/lungenfunktion-messplatz"
* status = #final
* category = $observation-category#social-history
* code.coding[sct] = $sct20260701#250825003 "Ambient temperature (observable entity)"
* subject = Reference(mii-exa-test-data-lungenfunktion-patient-1)
* focus = Reference(mii-exa-test-data-lungenfunktion-umgebung-1)
* issued = "2025-02-18T12:00:00+01:00"
* valueQuantity = 21.5 'Cel' "Cel"
* interpretation = $v3-ObservationInterpretation#N "Normal"

// Luftfeuchtigkeit im Messraum
Instance: mii-exa-test-data-lungenfunktion-luftfeuchtigkeit-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/modul-lungenfunktion/StructureDefinition/mii-pr-lungenfunktion-luftfeuchtigkeit
Usage: #example
Description: "Lungenfunktion Luftfeuchtigkeit im Messraum: 45 %"
* insert TestDataLabel
* meta.source = "https://www.charite.de/fhir/lungenfunktion-messplatz"
* status = #final
* category = $observation-category#social-history
* code.coding[sct] = $sct20260701#3525006 "Humidity (physical force)"
* subject = Reference(mii-exa-test-data-lungenfunktion-patient-1)
* focus = Reference(mii-exa-test-data-lungenfunktion-umgebung-1)
* issued = "2025-02-18T12:00:00+01:00"
* valueQuantity = 45 '%' "%"
* interpretation = $v3-ObservationInterpretation#N "Normal"
