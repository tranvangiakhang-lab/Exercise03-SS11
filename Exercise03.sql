CREATE DATABASE HospitalBillingDB;
USE HospitalBillingDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    insurance_type VARCHAR(20) NOT NULL
);

INSERT INTO Patients (patient_name, insurance_type)
VALUES
('Nguyen Van A', 'BHYT'),
('Tran Thi B', 'VIP'),
('Le Van C', 'THUONG');

DROP PROCEDURE IF EXISTS CalculateDischargeCost;

DELIMITER //

CREATE PROCEDURE CalculateDischargeCost(
    IN p_patient_id INT,
    IN p_total_cost DECIMAL(10,2),
    OUT p_final_cost DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_insurance_type VARCHAR(20);

    IF p_total_cost < 0 THEN
        SET p_final_cost = 0;
        SET p_message = 'Loi: Chi phi khong hop le!';
        
    ELSE
    
        SELECT insurance_type
        INTO v_insurance_type
        FROM Patients
        WHERE patient_id = p_patient_id;

        IF v_insurance_type = 'BHYT' THEN
            SET p_final_cost = p_total_cost * 0.2;

        ELSEIF v_insurance_type = 'VIP' THEN
            SET p_final_cost = p_total_cost * 0.9;

        ELSE
            SET p_final_cost = p_total_cost;
        END IF;

        SET p_message = 'Da tinh toan xong';
        
    END IF;
END //

DELIMITER ;

CALL CalculateDischargeCost(1, 500000, @final_cost, @message);

SELECT @final_cost AS final_cost, @message AS message;