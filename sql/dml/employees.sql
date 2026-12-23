MERGE INTO EMPLOYEES AS target
USING (
    SELECT
        COLUMN1 AS EMP_ID,
        COLUMN2 AS EMP_NAME,
        COLUMN3 AS DEPARTMENT,
        COLUMN4 AS SALARY
    FROM VALUES
        (101, 'Nachiket', 'Cloud DevOps Engineer', 120000.00),
        (102, 'John', 'Data Engineer', 110000.00),
        (103, 'Manikandan', 'DevOps Engineer', 105000.00),
        (104, 'Varun Datta', 'Platform Engineer', 115000.00)
) AS source
ON target.EMP_ID = source.EMP_ID

WHEN MATCHED THEN 
    UPDATE SET
        target.EMP_NAME = source.EMP_NAME,
        target.DEPARTMENT = source.DEPARTMENT,
        target.SALARY = source.SALARY

WHEN NOT MATCHED THEN
    INSERT (EMP_ID, EMP_NAME, DEPARTMENT, SALARY)
    VALUES (source.EMP_ID, source.EMP_NAME, source.DEPARTMENT, source.SALARY);
