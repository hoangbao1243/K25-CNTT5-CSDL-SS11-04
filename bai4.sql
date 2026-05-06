CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(12,2),
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_count INT;

    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Thiếu thông tin tra cứu';
    ELSE
        IF p_patient_id IS NOT NULL THEN
            SELECT COUNT(*), IFNULL(SUM(debt),0)
            INTO v_count, p_total_debt
            FROM Patients
            WHERE patient_id = p_patient_id;
        ELSE
            SELECT COUNT(*), IFNULL(SUM(debt),0)
            INTO v_count, p_total_debt
            FROM Patients
            WHERE phone = p_phone;
        END IF;

        IF v_count = 0 THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_message = 'Tra cứu thành công';
        END IF;
    END IF;
END //

DELIMITER ;