-- CREACION DE TABLAS
CREATE DATABASE proyecto_facultad;
USE proyecto_facultad;

CREATE TABLE rendimiento_academico (
    id_alumno INT PRIMARY KEY,
    turno VARCHAR(50),
    comision VARCHAR(50),
    nota_parcial INT NULL,
    nota_recuperatorio INT NULL
);

ALTER TABLE rendimiento_academico MODIFY COLUMN nota_parcial VARCHAR(10) NULL;
ALTER TABLE rendimiento_academico MODIFY COLUMN nota_recuperatorio VARCHAR(10) NULL;

-- QUERY
SELECT 
    turno,
    COUNT(*) AS total_inscriptos,
    
    -- 1. ÉXITO EN PRIMERA INSTANCIA
    SUM(CASE WHEN nota_parcial >= 4 THEN 1 ELSE 0 END) AS aprobaron_primera_instancia,
    ROUND(AVG(CASE WHEN nota_parcial >= 4 THEN 1.0 ELSE 0.0 END) * 100, 2) AS porc_exito_directo,

    -- 2. DESERCIÓN TEMPRANA (No se presentaron a nada)
    SUM(CASE WHEN (nota_parcial = '' OR nota_parcial IS NULL) AND (nota_recuperatorio = '' OR nota_recuperatorio IS NULL) THEN 1 ELSE 0 END) AS abandono_sin_intentar,
    ROUND(AVG(CASE WHEN (nota_parcial = '' OR nota_parcial IS NULL) AND (nota_recuperatorio = '' OR nota_recuperatorio IS NULL) THEN 1.0 ELSE 0.0 END) * 100, 2) AS porc_abandono_temprano,

    -- 3. DESERCIÓN POST-PARCIAL (La que faltaba: rindió el 1ro, desaprobó y no fue al recu)
    SUM(CASE WHEN (nota_parcial < 4 AND nota_parcial <> '' AND nota_parcial IS NOT NULL) AND (nota_recuperatorio = '' OR nota_recuperatorio IS NULL) THEN 1 ELSE 0 END) AS abandono_por_frustracion,
    ROUND(AVG(CASE WHEN (nota_parcial < 4 AND nota_parcial <> '' AND nota_parcial IS NOT NULL) AND (nota_recuperatorio = '' OR nota_recuperatorio IS NULL) THEN 1.0 ELSE 0.0 END) * 100, 2) AS porc_abandono_post_parcial,

    -- 4. QUEDARSE AFUERA EN LA CANCHA (Tu Pregunta 3: Desaprobó ambos OR Ausente en 1ro y desaprobó en 2do)
    SUM(CASE WHEN 
        ((nota_parcial < 4 AND nota_parcial <> '' AND nota_parcial IS NOT NULL) AND (nota_recuperatorio < 4 AND nota_recuperatorio <> '' AND nota_recuperatorio IS NOT NULL)) -- Desaprobó ambos
        OR 
        ((nota_parcial = '' OR nota_parcial IS NULL) AND (nota_recuperatorio < 4 AND nota_recuperatorio <> '' AND nota_recuperatorio IS NOT NULL)) -- Ausente primero, desaprobó recu
    THEN 1 ELSE 0 END) AS se_quedaron_afuera_peleando,
    
    ROUND(AVG(CASE WHEN 
        ((nota_parcial < 4 AND nota_parcial <> '' AND nota_parcial IS NOT NULL) AND (nota_recuperatorio < 4 AND nota_recuperatorio <> '' AND nota_recuperatorio IS NOT NULL))
        OR 
        ((nota_parcial = '' OR nota_parcial IS NULL) AND (nota_recuperatorio < 4 AND nota_recuperatorio <> '' AND nota_recuperatorio IS NOT NULL))
    THEN 1.0 ELSE 0.0 END) * 100, 2) AS porc_afuera_peleando

FROM rendimiento_academico
GROUP BY turno;