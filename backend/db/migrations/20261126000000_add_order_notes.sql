-- migrate:up
-- Free-text notes for admins, e.g. a refund, an item swapped at collection or
-- an order marked paid by hand. Never shown to buyers.
ALTER TABLE orders ADD COLUMN admin_notes TEXT NOT NULL DEFAULT '';

-- migrate:down
ALTER TABLE orders DROP COLUMN admin_notes;
