DELIMITER //
CREATE TRIGGER Increase_Inventory_After_Purchase
	AFTER INSERT ON PurchaseItems
    FOR EACH ROW
BEGIN
	UPDATE Products 
    SET quantity= quantity + NEW.quantity
    WHERE pid = NEW.pid;
END//

CREATE TRIGGER Decrease_Inventory_After_Sale
	AFTER INSERT ON SalesItems
    FOR EACH ROW
BEGIN
	UPDATE Products 
    SET quantity = quantity - NEW.quantity
    WHERE pid = NEW.pid;
END//