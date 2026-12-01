-- wa_api.sql
-- Paquete PL/SQL que usa la aplicacion APEX "Wheels Alpes" (app 165651) para llamar
-- a la API de resenas y calificaciones (FastAPI + MongoDB).
--
-- IMPORTANTE: este paquete vive en el esquema de la base de datos (WKSP_PROYECTO2FBDGP6),
-- NO va dentro de la exportacion de la aplicacion APEX. Hay que correrlo antes de importar
-- la aplicacion en otro ambiente.
--
-- Orden: ejecutar primero la especificacion y despues el cuerpo (cada uno por separado
-- en SQL Workshop > SQL Commands).

-- ----------------------------------------------------------------------------
-- Especificacion
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE wa_api AS
  c_base CONSTANT VARCHAR2(200) := 'https://fbd-grupo1-proyeccto3.onrender.com';
  g_estado PLS_INTEGER;   -- codigo HTTP de la ultima llamada
  FUNCTION llamar(p_metodo VARCHAR2, p_ruta VARCHAR2, p_cuerpo CLOB DEFAULT NULL) RETURN CLOB;
  PROCEDURE exigir_ok(p_resp CLOB);
  FUNCTION documento RETURN VARCHAR2;
END wa_api;
/

-- ----------------------------------------------------------------------------
-- Cuerpo
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY wa_api AS

  -- Llama a la API (GET, POST, PUT) con JSON y devuelve la respuesta como CLOB.
  FUNCTION llamar(p_metodo VARCHAR2, p_ruta VARCHAR2, p_cuerpo CLOB DEFAULT NULL) RETURN CLOB IS
    v_resp CLOB;
  BEGIN
    apex_web_service.g_request_headers.DELETE;
    apex_web_service.g_request_headers(1).name  := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    v_resp := apex_web_service.make_rest_request(
                p_url              => c_base || p_ruta,
                p_http_method      => p_metodo,
                p_body             => p_cuerpo,
                p_transfer_timeout => 120);   -- la API gratuita de Render puede tardar en despertar
    g_estado := apex_web_service.g_status_code;
    RETURN v_resp;
  END llamar;

  -- Si la API respondio con error (>= 400), lanza un error de aplicacion con el detalle.
  PROCEDURE exigir_ok(p_resp CLOB) IS
    v_detalle VARCHAR2(500);
  BEGIN
    IF g_estado >= 400 THEN
      SELECT JSON_VALUE(p_resp, '$.detail') INTO v_detalle FROM dual;
      raise_application_error(-20001, 'La API respondio ' || g_estado || ': ' || NVL(v_detalle, 'error'));
    END IF;
  END exigir_ok;

  -- Documento del estudiante que inicio sesion (APP_USER puede ser el correo o el documento).
  FUNCTION documento RETURN VARCHAR2 IS
    v_doc VARCHAR2(20);
  BEGIN
    SELECT documento_id INTO v_doc
    FROM estudiantes
    WHERE LOWER(correo_institucional) = LOWER(V('APP_USER')) OR documento_id = V('APP_USER');
    RETURN v_doc;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN NULL;
  END documento;

END wa_api;
/

-- Prueba rapida de conexion con la API:
-- SELECT wa_api.llamar('GET', '/rfc1?desde=2026-01-01&hasta=2026-11-30') FROM dual;
