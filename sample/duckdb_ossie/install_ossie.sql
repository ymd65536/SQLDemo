INSTALL ossie FROM community;
LOAD ossie;
CALL ossie_load('sales_model.yaml', validate_sources => true);
SELECT * FROM ossie_query(['revenue'], ['customers.country']);
