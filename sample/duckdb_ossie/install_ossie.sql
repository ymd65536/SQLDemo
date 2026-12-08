INSTALL ossie FROM community;
LOAD ossie;
CALL ossie_load('sales_model.yaml', validate_sources => true);

SELECT * FROM ossie_query(
    ['revenue'],
    ['customers.country']
);
SELECT * FROM ossie_query(
    ['revenue', 'avg_completed_order_amount'],
    ['customers.country']
)
ORDER BY "customers.country";
