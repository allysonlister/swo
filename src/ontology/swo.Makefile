## Customize Makefile settings for swo
##
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile

# swo_software.owl is built from ROBOT template TSVs (see swo-odk.yaml).
# Step 1: robot template → OWL/XML (preserves obo: namespace from swo-edit.owl)
# Step 2: robot convert  → OFN     (obo:SWO_ prefix abbreviation applied)
# When ODK update_repo adds a generated rule for this target, remove the
# template step here and keep only the convert step.

SWO_TEMPLATES = \
	../templates/swo_software.tsv \
	../templates/swo_algorithm.tsv \
	../templates/swo_data_format_specification.tsv \
	../templates/swo_data_item.tsv \
	../templates/swo_development_status.tsv \
	../templates/swo_licence.tsv \
	../templates/swo_operating_system.tsv \
	../templates/swo_software_interface.tsv

$(COMPONENTSDIR)/swo_software.owl: $(SWO_TEMPLATES)
	$(ROBOT) template --catalog $(CATALOG) --input $(SRC) \
		--ontology-iri "http://purl.obolibrary.org/obo/swo/components/swo_software.owl" \
		--prefix "OntoDM: http://www.ontodm.com/OntoDM-core/" \
		--prefix "ODME: http://kt.ijs.si/panovp/OntoDM#" \
		--prefix "dcterms: http://purl.org/dc/terms/" \
		--prefix "dc: http://purl.org/dc/elements/1.1/" \
		--prefix "EDAM: http://edamontology.org/" \
		$(foreach t,$(SWO_TEMPLATES),--template $(t)) \
		--output $(TMPDIR)/swo_software_component.owl
	$(ROBOT) convert --format ofn \
		--input $(TMPDIR)/swo_software_component.owl \
		--output $@
