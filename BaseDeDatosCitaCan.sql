-- Limpieza previa (permite volver a ejecutar el script entero)
DROP TABLE IF EXISTS servicio_tamano, horario_peluqueria, cita, perro, servicio, peluqueria, usuario CASCADE;

-- Base de datos de CitaCan --

CREATE TABLE usuario (
  id_usuario UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(20) NOT NULL,
  email VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  telefono VARCHAR(9) NOT NULL,
  rol VARCHAR(10),
  fecha_registro TIMESTAMP DEFAULT now()
);

CREATE TABLE peluqueria (
  id_peluqueria UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(50) NOT NULL,
  direccion VARCHAR(100) NOT NULL,
  ciudad VARCHAR(100) NOT NULL,
  telefono VARCHAR(9) NOT NULL
);

CREATE TABLE servicio (
  id_servicio UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_peluqueria UUID REFERENCES peluqueria(id_peluqueria),
  nombre VARCHAR(50) NOT NULL,
  descripcion VARCHAR(1000) NOT NULL,
  activo BOOLEAN
);

CREATE TABLE servicio_tamano (
  id_servicio UUID REFERENCES servicio(id_servicio),
  tamano VARCHAR(10) NOT NULL,
  duracion_min NUMERIC NOT NULL,
  precio NUMERIC NOT NULL,
  PRIMARY KEY (id_servicio, tamano)
);

CREATE TABLE perro (
  id_perro UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_cliente UUID REFERENCES usuario(id_usuario),
  nombre VARCHAR(50),
  raza VARCHAR(20),
  tamano VARCHAR(100),
  peso_kg NUMERIC,
  altura_cm NUMERIC,
  notas VARCHAR(10000)
);

CREATE TABLE cita (
  id_cita UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_perro UUID REFERENCES perro(id_perro),
  id_peluqueria UUID REFERENCES peluqueria(id_peluqueria),
  id_servicio UUID REFERENCES servicio(id_servicio),
  inicio TIMESTAMP,
  fin TIMESTAMP,
  estado VARCHAR(20)
);

CREATE TABLE horario_peluqueria (
  id_horario UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_peluqueria UUID REFERENCES peluqueria(id_peluqueria),
  dia_semana VARCHAR(9),
  hora_apertura TIME,
  hora_cierre TIME
);