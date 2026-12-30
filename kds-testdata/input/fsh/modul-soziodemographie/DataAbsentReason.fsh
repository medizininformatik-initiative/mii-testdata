// ============================================================================
// Soziodemographie - dataAbsentReason-Varianten
// Belegt das Must-Support-Element Observation.dataAbsentReason. obs-6 schliesst
// value[x] und dataAbsentReason gegenseitig aus, daher tragen diese Instanzen
// keinen Wert. Seit Soziodemographie 2027.0.0 ist value[x] in allen Profilen
// 0..1, die Variante ist also ueberall moeglich.
// ============================================================================

Instance: mii-exa-test-data-soziodemographie-betreuungssituation-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/ext/modul-soziodemographie/StructureDefinition/mii-pr-sdd-betreuungssituation
Usage: #example
Description: "Soziodemographie: Betreuung auf Anfrage (Hausnotruf) - kein Wert, nur dataAbsentReason"
* insert SddObservationBase
* code.coding = $sct#224475003
* code.text = "Betreuungssituation"
* dataAbsentReason = $data-absent-reason#asked-declined "Asked But Declined"
* note.text = "Frage gestellt, Angabe abgelehnt."

Instance: mii-exa-test-data-soziodemographie-geburtsland-mutter-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/ext/modul-soziodemographie/StructureDefinition/mii-pr-sdd-geburtsland-mutter
Usage: #example
Description: "Soziodemographie: Geburtsland der Mutter (Polen) - kein Wert, nur dataAbsentReason"
* insert SddObservationBase
* code.coding = $loinc#63515-1
* code.text = "Geburtsland der Mutter"
* dataAbsentReason = $data-absent-reason#asked-declined "Asked But Declined"
* note.text = "Frage gestellt, Angabe abgelehnt."

Instance: mii-exa-test-data-soziodemographie-geburtsland-vater-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/ext/modul-soziodemographie/StructureDefinition/mii-pr-sdd-geburtsland-vater
Usage: #example
Description: "Soziodemographie: Geburtsland des Vaters (Deutschland) - kein Wert, nur dataAbsentReason"
* insert SddObservationBase
* code.coding = $loinc#63492-3
* code.text = "Geburtsland des Vaters"
* dataAbsentReason = $data-absent-reason#asked-declined "Asked But Declined"
* note.text = "Frage gestellt, Angabe abgelehnt."

Instance: mii-exa-test-data-soziodemographie-soziooekonom-faktoren-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/ext/modul-soziodemographie/StructureDefinition/mii-pr-sdd-soziooekonomische-faktoren
Usage: #example
Description: "Soziodemographie: Soziooekonomischer Faktor (generisch) - kein Wert, nur dataAbsentReason"
* insert SddObservationBase
* code.coding = $sct#302147001 "Demographic history detail"
* code.text = "Soziooekonomischer Faktor"
* dataAbsentReason = $data-absent-reason#asked-declined "Asked But Declined"
* note.text = "Frage gestellt, Angabe abgelehnt."

Instance: mii-exa-test-data-soziodemographie-vertrauensperson-dar-1
InstanceOf: https://www.medizininformatik-initiative.de/fhir/ext/modul-soziodemographie/StructureDefinition/mii-pr-sdd-vertrauensperson
Usage: #example
Description: "Soziodemographie: Vertrauensperson vorhanden - kein Wert, nur dataAbsentReason"
* insert SddObservationBase
* code.coding = $sct#405076007
* code.text = "Vertrauensperson vorhanden"
* dataAbsentReason = $data-absent-reason#asked-declined "Asked But Declined"
* note.text = "Frage gestellt, Angabe abgelehnt."
