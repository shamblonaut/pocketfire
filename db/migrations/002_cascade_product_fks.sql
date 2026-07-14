ALTER TABLE products
DROP CONSTRAINT fk_category,
ADD CONSTRAINT fk_category
    FOREIGN KEY(category_id)
    REFERENCES categories(id)
    ON DELETE CASCADE;

ALTER TABLE products
DROP CONSTRAINT fk_manufacturer,
ADD CONSTRAINT fk_manufacturer
    FOREIGN KEY(manufacturer_id)
    REFERENCES manufacturers(id)
    ON DELETE CASCADE;
