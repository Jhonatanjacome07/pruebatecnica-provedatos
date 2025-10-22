-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 22-10-2025 a las 23:51:29
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `prueba_tecnica_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `codigo_empleado` varchar(20) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `id_provincia_personal` int(11) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `observaciones_personales` text DEFAULT NULL,
  `fotografia` varchar(255) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `departamento` varchar(100) DEFAULT NULL,
  `id_provincia_laboral` int(11) DEFAULT NULL,
  `sueldo` decimal(10,2) DEFAULT NULL,
  `jornada_parcial` enum('Si','No') DEFAULT 'No',
  `observaciones_laborales` text DEFAULT NULL,
  `status` enum('VIGENTE','RETIRADO') DEFAULT 'VIGENTE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`codigo_empleado`, `nombres`, `apellidos`, `cedula`, `id_provincia_personal`, `fecha_nacimiento`, `email`, `observaciones_personales`, `fotografia`, `fecha_ingreso`, `cargo`, `departamento`, `id_provincia_laboral`, `sueldo`, `jornada_parcial`, `observaciones_laborales`, `status`) VALUES
('1001A', 'ANA LUCIA', 'GOMEZ PEREZ', '1001000001', 19, '1990-05-15', 'ana.gomez@example.com', 'Ingreso recomendado', NULL, '2018-03-01', 'ASISTENTE', 'VENTAS', 19, 650.00, 'No', 'Buen desempeño', 'VIGENTE'),
('1002B', 'BRUNO CESAR', 'MARTINEZ DIAZ', '1002000002', 10, '1985-11-20', 'bruno.martinez@example.com', NULL, NULL, '2015-07-10', 'SUPERVISOR', 'LOGISTICA', 10, 1200.50, 'No', 'Liderazgo notable', 'VIGENTE'),
('1003C', 'CARLA SOFIA', 'RODRIGUEZ LUNA', '1003000003', 17, '1992-01-30', 'carla.rodriguez@example.com', 'Referencia interna', NULL, '2020-01-15', 'ANALISTA', 'FINANZAS', 19, 850.75, 'No', NULL, 'VIGENTE'),
('1004D', 'DANIEL ALEJANDRO', 'SANCHEZ VEGA', '1004000004', 9, '1988-09-05', 'daniel.sanchez@example.com', NULL, NULL, '2019-11-01', 'PROGRAMADOR', 'SISTEMAS', 19, 950.00, 'No', 'Conocimientos sólidos', 'VIGENTE'),
('1004J', 'JUAN PEDRO', 'ACHIG ASIMBAYA', '1004030221', 2, '1999-12-04', 'katherine.acosta@example.com', 'bbbbb', 'uploads/1004J.jpeg', '2019-12-04', 'PASTELERA', 'GASTRONOMIA', 1, 1050.50, 'No', 'aafdafsfdsf', 'VIGENTE'),
('1005E', 'ELENA ISABEL', 'LOPEZ MORA', '1005000005', 1, '1995-07-25', 'elena.lopez@example.com', 'Recién graduada', NULL, '2021-06-01', 'PASANTE', 'MARKETING', 19, 450.00, 'Si', 'Proactiva', 'VIGENTE'),
('1006F', 'FERNANDO JAVIER', 'GONZALEZ RUIZ', '1006000006', 13, '1983-02-18', 'fernando.gonzalez@example.com', NULL, NULL, '2012-09-01', 'GERENTE', 'VENTAS', 19, 2500.00, 'No', NULL, 'VIGENTE'),
('1007G', 'GABRIELA PAOLA', 'HERNANDEZ SILVA', '1007000007', 23, '1991-12-10', 'gabriela.hernandez@example.com', 'Experiencia previa', NULL, '2017-05-20', 'CONTADORA', 'FINANZAS', 19, 1100.00, 'No', NULL, 'VIGENTE'),
('1008H', 'HUGO ANDRES', 'RAMIREZ TORRES', '1008000008', 5, '1980-08-08', 'hugo.ramirez@example.com', NULL, NULL, '2010-02-15', 'JEFE DE BODEGA', 'LOGISTICA', 10, 1500.00, 'No', 'Organizado', 'VIGENTE'),
('1009I', 'INES ADRIANA', 'FLORES VARGAS', '1009000009', 11, '1993-04-03', 'ines.flores@example.com', NULL, NULL, '2022-01-10', 'DISEÑADORA GRAFICA', 'MARKETING', 19, 780.50, 'No', 'Creativa', 'VIGENTE'),
('1010J', 'JAVIER ANTONIO', 'MENDOZA CASTRO', '1010000010', 14, '1987-10-12', 'javier.mendoza@example.com', 'Reingreso', NULL, '2016-11-01', 'VENDEDOR', 'VENTAS', 14, 700.00, 'No', 'Cumple metas', 'RETIRADO'),
('1011K', 'KARLA VANESSA', 'PAREDES ORTIZ', '1011000011', 19, '1996-03-22', 'karla.paredes@example.com', NULL, NULL, '2021-08-01', 'ASISTENTE', 'RECURSOS HUMANOS', 19, 680.00, 'No', NULL, 'VIGENTE'),
('1012L', 'LUIS MIGUEL', 'GUERRERO SALAZAR', '1012000012', 17, '1982-06-14', 'luis.guerrero@example.com', NULL, NULL, '2014-04-01', 'SOPORTE TECNICO', 'SISTEMAS', 19, 900.00, 'No', 'Resolutivo', 'VIGENTE'),
('1013M', 'MARIA FERNANDA', 'SUAREZ BENITEZ', '1013000013', 10, '1994-09-19', 'maria.suarez@example.com', 'Contrato temporal', NULL, '2023-02-01', 'RECEPCIONISTA', 'ADMINISTRACION', 10, 550.00, 'Si', NULL, 'VIGENTE'),
('1014N', 'NICOLAS ESTEBAN', 'CACERES RIOS', '1014000014', 2, '1989-11-07', 'nicolas.caceres@example.com', NULL, NULL, '2017-10-01', 'ANALISTA DE DATOS', 'SISTEMAS', 19, 1050.50, 'No', NULL, 'VIGENTE'),
('1015O', 'OLGA PATRICIA', 'VILLACIS MOLINA', '1015000015', 6, '1984-01-28', 'olga.villacis@example.com', NULL, NULL, '2013-05-15', 'COORDINADORA', 'MARKETING', 19, 1300.00, 'No', 'Buenas ideas', 'VIGENTE'),
('1016P', 'PABLO ANDRES', 'YANEZ ZAMBRANO', '1016000016', 19, '1990-07-02', 'pablo.yanez@example.com', NULL, NULL, '2019-02-01', 'DESARROLLADOR WEB', 'SISTEMAS', 19, 1150.00, 'No', NULL, 'VIGENTE'),
('1017Q', 'QUITERIA JOSEFINA', 'PAZMIÑO NAVARRO', '1017000017', 21, '1981-04-25', 'quiteria.pazmino@example.com', NULL, NULL, '2011-01-10', 'JEFA DE COMPRAS', 'ADMINISTRACION', 19, 1600.00, 'No', NULL, 'VIGENTE'),
('1018R', 'RICARDO DAVID', 'TAPIA GUZMAN', '1018000018', 3, '1997-08-16', 'ricardo.tapia@example.com', NULL, NULL, '2022-03-01', 'ASISTENTE', 'LOGISTICA', 10, 620.00, 'No', NULL, 'VIGENTE'),
('1019S', 'SANDRA MARIBEL', 'CORONEL LEON', '1019000019', 19, '1986-12-01', 'sandra.coronel@example.com', NULL, NULL, '2015-10-01', 'SECRETARIA', 'GERENCIA', 19, 800.00, 'No', NULL, 'RETIRADO'),
('1020T', 'TOMAS EDUARDO', 'ALMEIDA PINEDA', '1020000020', 12, '1998-05-30', 'tomas.almeida@example.com', NULL, NULL, '2023-01-05', 'AUXILIAR CONTABLE', 'FINANZAS', 19, 580.00, 'No', 'Aprendiendo rápido', 'VIGENTE'),
('1021U', 'URSULA BELEN', 'ANDRADE ROMERO', '1021000021', 19, '1991-03-11', 'ursula.andrade@example.com', NULL, NULL, '2018-09-01', 'ESPECIALISTA SEO', 'MARKETING', 19, 1000.00, 'No', NULL, 'VIGENTE'),
('1022V', 'VICTOR MANUEL', 'CABRERA CUEVA', '1022000022', 17, '1979-10-09', 'victor.cabrera@example.com', NULL, NULL, '2009-06-01', 'COORDINADOR', 'LOGISTICA', 10, 1400.00, 'No', NULL, 'VIGENTE'),
('1023W', 'WENDY CAROLINA', 'ESPINOSA LARA', '1023000023', 8, '1995-02-04', 'wendy.espinosa@example.com', NULL, NULL, '2020-07-01', 'COMUNITY MANAGER', 'MARKETING', 19, 750.00, 'No', NULL, 'VIGENTE'),
('1024X', 'XAVIER FERNANDO', 'IZQUIERDO REYES', '1024000024', 19, '1984-06-21', 'xavier.izquierdo@example.com', NULL, NULL, '2013-11-15', 'JEFE DE SISTEMAS', 'SISTEMAS', 19, 1800.00, 'No', NULL, 'VIGENTE'),
('1025Y', 'YOLANDA MARGARITA', 'JARAMILLO CORDERO', '1025000025', 1, '1978-01-17', 'yolanda.jaramillo@example.com', NULL, NULL, '2008-08-01', 'ASISTENTE GERENCIA', 'GERENCIA', 19, 950.00, 'No', NULL, 'VIGENTE'),
('1026Z', 'ZULEMA ALEXANDRA', 'QUIROGA PAREDES', '1026000026', 15, '1992-09-28', 'zulema.quiroga@example.com', NULL, NULL, '2019-05-01', 'ANALISTA RRHH', 'RECURSOS HUMANOS', 19, 880.00, 'No', NULL, 'VIGENTE'),
('1027A', 'ALBERTO LUIS', 'NUÑEZ SOLIS', '1027000027', 10, '1988-07-13', 'alberto.nunez@example.com', NULL, NULL, '2016-02-10', 'BODEGUERO', 'LOGISTICA', 10, 600.00, 'No', NULL, 'VIGENTE'),
('1028B', 'BEATRIZ ELENA', 'CASTILLO VACA', '1028000028', 19, '1993-11-02', 'beatriz.castillo@example.com', NULL, NULL, '2020-03-15', 'ASISTENTE MARKETING', 'MARKETING', 19, 670.00, 'No', NULL, 'VIGENTE'),
('1029C', 'CRISTIAN FABIAN', 'DAVILA OÑA', '1029000029', 23, '1985-05-29', 'cristian.davila@example.com', NULL, NULL, '2014-08-01', 'VENDEDOR SENIOR', 'VENTAS', 23, 750.00, 'No', 'Excelentes resultados', 'VIGENTE'),
('1030D', 'DIANA CAROLINA', 'GARCIA AYALA', '1030000030', 19, '1996-10-18', 'diana.garcia@example.com', NULL, NULL, '2022-06-01', 'AUXILIAR ADMINISTRATIVO', 'ADMINISTRACION', 19, 560.00, 'Si', NULL, 'VIGENTE'),
('1031E', 'ERNESTO RAUL', 'PACHECO LEMA', '1031000031', 17, '1980-12-31', 'ernesto.pacheco@example.com', NULL, NULL, '2010-09-15', 'MENSAJERO', 'ADMINISTRACION', 19, 500.00, 'No', NULL, 'RETIRADO'),
('1032F', 'FABIOLA SOLEDAD', 'SANTOS LUZURIAGA', '1032000032', 12, '1992-02-27', 'fabiola.santos@example.com', NULL, NULL, '2018-11-01', 'CAJERA', 'FINANZAS', 19, 600.00, 'No', NULL, 'VIGENTE'),
('1033G', 'GUSTAVO ALFONSO', 'TERAN SALGADO', '1033000033', 19, '1987-04-10', 'gustavo.teran@example.com', NULL, NULL, '2015-01-20', 'PROGRAMADOR SENIOR', 'SISTEMAS', 19, 1400.00, 'No', 'Experto en PHP', 'VIGENTE'),
('1034H', 'HECTOR FABRICIO', 'URRUTIA PONCE', '1034000034', 10, '1991-08-22', 'hector.urrutia@example.com', NULL, NULL, '2019-07-01', 'ASISTENTE DE BODEGA', 'LOGISTICA', 10, 630.00, 'No', NULL, 'VIGENTE'),
('1035I', 'ISABEL CRISTINA', 'VELASCO MOYA', '1035000035', 19, '1997-01-06', 'isabel.velasco@example.com', NULL, NULL, '2021-02-15', 'ASISTENTE CONTABLE', 'FINANZAS', 19, 690.00, 'No', NULL, 'VIGENTE'),
('1036J', 'JORGE LUIS', 'ZURITA MEDINA', '1036000036', 19, '1983-09-14', 'jorge.zurita@example.com', NULL, NULL, '2012-03-01', 'SUPERVISOR VENTAS', 'VENTAS', 19, 1300.00, 'No', NULL, 'VIGENTE'),
('1037J', 'JUAN PEDRO', 'RODRIGUEZ ISCHA', '1037000036', 3, '1999-12-07', 'katherine.acosta@example.com', 'Persona de 25 años', 'uploads/1037J.jpeg', '2025-09-20', 'GERENTE', 'TI', 8, 750.00, 'No', NULL, 'VIGENTE'),
('1037K', 'KATHERINE LORENA', 'ACOSTA MERCHAN', '1037000037', 1, '1990-12-05', 'katherine.acosta@example.com', NULL, NULL, '2017-06-10', 'ANALISTA MARKETING', 'MARKETING', 19, 920.00, 'No', NULL, 'VIGENTE'),
('1038L', 'LEONARDO RAFAEL', 'BORJA ROSERO', '1038000038', 11, '1986-03-30', 'leonardo.borja@example.com', NULL, NULL, '2014-12-01', 'DISEÑADOR UX/UI', 'SISTEMAS', 19, 1250.00, 'No', NULL, 'VIGENTE'),
('1039M', 'MONICA ALEXANDRA', 'CHAVEZ BRAVO', '1039000039', 19, '1994-07-23', 'monica.chavez@example.com', NULL, NULL, '2020-10-01', 'ASISTENTE RRHH', 'RECURSOS HUMANOS', 19, 700.00, 'No', NULL, 'VIGENTE'),
('1040N', 'NELSON OMAR', 'DIAZ ENRIQUEZ', '1040000040', 4, '1981-10-27', 'nelson.diaz@example.com', NULL, NULL, '2011-05-01', 'COORDINADOR ADMINISTRATIVO', 'ADMINISTRACION', 19, 1450.00, 'No', NULL, 'VIGENTE'),
('1041O', 'OFELIA MARIANA', 'ESTRELLA HIDALGO', '1041000041', 23, '1999-01-11', 'ofelia.estrella@example.com', NULL, NULL, '2023-03-01', 'VENDEDORA JUNIOR', 'VENTAS', 23, 600.00, 'No', 'Entusiasta', 'VIGENTE'),
('1042P', 'PEDRO JOSE', 'FREIRE FRANCO', '1042000042', 19, '1977-06-09', 'pedro.freire@example.com', NULL, NULL, '2007-04-01', 'GERENTE FINANCIERO', 'FINANZAS', 19, 3000.00, 'No', NULL, 'VIGENTE'),
('1043Q', 'QUINTINA CARMEN', 'GARCIA LOPEZ', '1043000043', 10, '1988-02-14', 'quintina.garcia@example.com', NULL, NULL, '2016-08-15', 'ASISTENTE LOGISTICA', 'LOGISTICA', 10, 680.00, 'No', NULL, 'RETIRADO'),
('1044R', 'ROBERTO CARLOS', 'HERRERA MONTENEGRO', '1044000044', 19, '1995-10-03', 'roberto.herrera@example.com', NULL, NULL, '2021-04-01', 'SOPORTE NIVEL 1', 'SISTEMAS', 19, 720.00, 'No', NULL, 'VIGENTE'),
('1045S', 'SILVIA EUGENIA', 'ICAZA JIMENEZ', '1045000045', 10, '1982-12-26', 'silvia.icaza@example.com', NULL, NULL, '2010-01-10', 'JEFA DE MARKETING', 'MARKETING', 19, 1700.00, 'No', NULL, 'VIGENTE'),
('1046T', 'TANIA GABRIELA', 'LUNA MALDONADO', '1046000046', 19, '1996-05-19', 'tania.luna@example.com', NULL, NULL, '2022-09-01', 'RECEPCIONISTA', 'ADMINISTRACION', 19, 570.00, 'No', NULL, 'VIGENTE'),
('1047V', 'VERONICA CECILIA', 'MARTINEZ NARANJO', '1047000047', 17, '1989-08-01', 'veronica.martinez@example.com', NULL, NULL, '2017-01-15', 'ANALISTA FINANCIERO', 'FINANZAS', 19, 1000.00, 'No', NULL, 'VIGENTE'),
('1048W', 'WILSON PATRICIO', 'ORTEGA QUEZADA', '1048000048', 19, '1976-03-24', 'wilson.ortega@example.com', NULL, NULL, '2006-10-01', 'GERENTE GENERAL', 'GERENCIA', 19, 4000.00, 'No', NULL, 'VIGENTE'),
('1049X', 'XIMENA ELIZABETH', 'PERALTA SALINAS', '1049000049', 1, '1993-06-07', 'ximena.peralta@example.com', NULL, NULL, '2019-12-01', 'ASISTENTE DE VENTAS', 'VENTAS', 19, 660.00, 'No', NULL, 'VIGENTE'),
('1050Y', 'YADIRA LILIANA', 'QUINTERO RIVERA', '1050000050', 10, '1987-09-30', 'yadira.quintero@example.com', NULL, NULL, '2015-06-01', 'SUPERVISORA LOGISTICA', 'LOGISTICA', 10, 1350.00, 'No', NULL, 'VIGENTE'),
('1704J', 'JESSICA BELEN', 'JACOME SIMBAñA', '1704030233', 18, '1999-12-07', 'tomas.almeida@example.com', 'Ninguna', NULL, '2019-09-19', 'ASISTENTE', 'TI', 3, 650.50, 'No', 'Hola', 'VIGENTE'),
('1713J', 'JUAN PEDRO', 'ACHIG ASIMBAYA', '1713307071', 2, '1999-12-07', 'jhonatanjacome07@gmail.com', 'bbbbbbbb', 'uploads/1713J.jpeg', '2025-10-22', 'PASTELERA', 'GASTRONOMIA', 1, 850.50, 'No', 'bbb', 'VIGENTE'),
('1722J', 'JUAN PEDRO', 'RODRIGUEZ ISCHA', '1722222222', 2, '1999-12-06', 'juanpRod@hotmail.com', 'bbbbb', 'uploads/1722J.jpeg', '2019-12-06', 'PASTELERA', 'GASTRONOMIA', 3, 1050.50, 'No', 'bbbbb', 'VIGENTE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provincia`
--

CREATE TABLE `provincia` (
  `id_provincia` int(11) NOT NULL,
  `nombre_provincia` varchar(100) NOT NULL,
  `capital_provincia` varchar(100) DEFAULT NULL,
  `descripcion_provincia` text DEFAULT NULL,
  `poblacion_provincia` varchar(50) DEFAULT NULL,
  `superficie_provincia` varchar(50) DEFAULT NULL,
  `latitud_provincia` varchar(50) DEFAULT NULL,
  `longitud_provincia` varchar(50) DEFAULT NULL,
  `id_region` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `provincia`
--

INSERT INTO `provincia` (`id_provincia`, `nombre_provincia`, `capital_provincia`, `descripcion_provincia`, `poblacion_provincia`, `superficie_provincia`, `latitud_provincia`, `longitud_provincia`, `id_region`) VALUES
(1, 'Azuay', 'Cuenca', 'Es\r\nllamada la Atenas del Ecuador por su arquitectura, su diversidad cultural, su aporte a\r\nlas artes, ciencias y letras ecuatorianas y por ser el lugar de nacimiento de muchos\r\npersonajes ilustres de la sociedad ecuatoriana', '569.42', '122.00', '-2.902222', '-\r\n79.005261', 1),
(2, 'Bolivar', 'Guaranda', 'Bolívar es una provincia del centro de Ecuador, en la cordillera\r\noccidental de los Andes. Su capital es la ciudad de Guaranda. La Provincia de Bolívar se\r\nllama así en honor al Libertador Simón Bolívar.', '183 641', '3254.00', '-1.6', '-\r\n79', 1),
(3, 'Cañar', 'Azoguez', 'La\r\nprovincia destaca como uno de los sitios turísticos más importantes del país,\r\ndestacándose entre otros la Fortaleza de Ingapirca, la Laguna de Culebrillas y la ciudad\r\nde Azogues.', '33848.00', '3908.00', '-2.733333', '-78.833333', 1),
(4, 'Carchi', 'Tulcán', 'Carchi es una provincia ecuatoriana situada al norte del Ecuador en\r\nla frontera con Colombia. Su capital es la ciudad de Tulcán. Forma parte de la región\r\n1', '82734.00', '3783.00', '0.811667', ' -77.718611', 1),
(5, 'Chimborazo', 'Riobamba', 'En esta provincia se encuentran varias de las cumbres más\r\nelevadas del país, como el Carihuairazo, el Altar, Igualata, Sangay, entre otros, que en\r\nalgunos casos comparte con otras provincias.', '223586.00', '6487.00', '-1.666667', '-\r\n78.65', 1),
(6, 'Cotopaxi', 'Latacunga', 'La provincia toma el nombre del volcán más grande e importante\r\nde su territorio, el volcán Cotopaxi. Cotopaxi se encuentra dividida políticamente en 7\r\ncantones. Según el último ordenamiento territorial, la provincia de Cotopaxi pertenece a\r\nla región centro 3', '409 205', '6569.00', '-0.933333', ' -78.616667', 1),
(7, 'El\r\nOro', 'Machala', 'La capital de la provincia de El Oro es la ciudad de Machala, quinta\r\nciudad del país, considerada como la capital bananera del mundo\r\n.', '260528.00', '6188.00', '-3.266669', ' -79.9667', 2),
(8, 'Esmeraldas', 'Esmeraldas', 'Provincia del Ecuador situada en su costa noroccidental,\r\nconocida popularmente como la provincia verde. Sucapital homónima es uno de los puertos\r\nprincipales del Ecuador y terminal del oleoducto transandino. Posee un aeropuerto para\r\nvuelos nacionales e internacionales', '189504.00', '15 954', '-0.966667', ' -\r\n79.65', 2),
(9, 'Galápagos', 'P.\r\nBaquerizo Moreno', 'Es el mayor centro turístico del Ecuador, así como también una de las\r\nreservas ecológicas más grandes e importantes del planeta. Con sus 26.640 habitantes,\r\nGalápagos es la provincia menos poblada del país, debido principalmente al afán de\r\nconservar al máximo la flora y fauna de la región.', '5600.00', '8010.00', '-0.666667', ' -\r\n90.55', 3),
(10, 'Guayas', 'Guayaquil', 'Es el mayor centro comercial e industrial del Ecuador. Con sus\r\n3,8 millones de habitantes, Guayas es la provincia más poblada del país, constituyéndose\r\ncon el 24,5% de la población de la República.', '2526927.00', '17139.00', '-2.2', ' -\r\n79.9667', 2),
(11, 'Imbabura', 'Ibarra', 'La provincia también es conocida por sus contrastes poblacionales\r\nes así que la población está marcada por diferentes factores demográficos, además desde\r\nsiempre ha sido núcleo de artesanías y cultura.', '181722.00', '4599.00', '0.35', '-\r\n78.133333', 1),
(12, 'Loja', 'Loja', 'Loja\r\nes una ciudad del Ecuador, capital de la provincia y cantón Loja, tiene una rica\r\ntradición en las artes, y por esta razón es conocida como la capital musical y cultural\r\ndel Ecuador.', '206.83', '57.00', '-3.833', '-80.067', 1),
(13, 'Los\r\nRios', 'Babahoyo', 'Los Ríos, oficialmente Provincia de Los Ríos, es una de las 24\r\nprovincias de la República del Ecuador, localizada en la Región Costa del país.\r\nSu capital es la ciudad de Babahoyo y su localidad más poblada es la ciudad de Quevedo.\r\nEs uno de los más importantes centros agrícolas del Ecuador.\r\nSu territorio está ubicado en\r\nla parte central del litoral del país y limita con las provincias de Guayas, Santo\r\nDomingo de los Tsáchilas, Manabí, Cotopaxi y Bolívar.\r\nSegún el último ordenamiento\r\nterritorial, la provincia de Los Ríos pertenece a la región comprendida también por las\r\nprovincias de Bolívar, Guayas y Santa Elena.', '778115.00', '6254.00', '-1.766669', '-\r\n79.45', 2),
(14, 'Manabí', 'Portoviejo', 'Manabí es una provincia ecuatoriana localizada en el\r\nemplazamiento centro-noroeste del Ecuador continental, cuya unidad juridica se ubica en\r\nla región geográfica del litoral, que a su vez se encuentra dividida por el cruce de la\r\nlínea equinoccial. Su capital es Portoviejo. Limita al oeste con el Océano Pacífico, al\r\nnorte con la provincia de Esmeraldas, al este con la provincia deSanto Domingo de los\r\nTsáchilas y Los Ríos, al sur con la provincia de Santa Elena y al sur y este con la\r\nprovincia de Guayas. Con una población de 1,395.249 habitantes, es la tercera provincia\r\nmás poblada de Ecuador.', '1369780.00', '18400.00', '-1.052219', '-80.4506', 2),
(15, 'Morona\r\nSantiago', 'Macas', 'Morona Santiago (nombre oficial Provincia de Morona Santiago) es una\r\nde las 24 provincias que conforman la República del Ecuador. Es una provincia de la\r\nAmazonía ecuatoriana. Su capital es la ciudad de Macas, la cual además, es su urbe más\r\npoblada.\r\nSu territorio limita al norte con Pastaza, al sur con Zamora Chinchipe, al este\r\ncon Perú, y al oeste con Tungurahua, Azuay, Chimborazo y Cañar.\r\nOcupa una superficie de\r\n25.690 km², un área similar a la de Cerdeña.', '147940.00', '25690.00', '-2.366667', '\r\n-78.133333', 4),
(16, 'Napo', 'Tena', 'La\r\nprovincia de Napo es una de las provincias de la Región Centro Norte (Ecuador), de la\r\nRepública del Ecuador, situada en la región amazónica ecuatoriana e incluyendo parte de\r\nlas laderas de los Andes, hasta las llanuras amazónicas. Toma su nombre del río Napo. Su\r\ncapital es la ciudad de Tena. Limita al norte con Sucumbíos, al sur con Pastaza, al\r\noeste con Pichincha, Cotopaxi y Tungurahua y al este con la Provincia de\r\nOrellana.', '103697.00', '13271.00', '0.989', '-77.8159', 4),
(17, 'Orellana', 'Francisco\r\nde Orellana', 'Orellana, provincia de la Región Centro Norte (Ecuador), Ecuador, La\r\ncapital de la provincia es El Coca más conocida como «Coca . Al norte limita con\r\nSucumbíos, al sur con la provincia de Pastaza, al este con Perú y al oeste con Napo.\r\nTiene una superficie de 20.733 km², que en términos de extensión es similar a la de El\r\nSalvador. Es una de las provincias más nuevas del país, provincia 22, pues fue creada en\r\n1998 al ser separada de Napo. Inicialmente su\r\nnombre iba a ser provincia de Amazonaspero\r\nante un potencial reclamo de Perú se decidió denominarla Orellana. La población es de\r\n136.396 habitantes; sus habitantes nativos pertenecen principalmente a las\r\nnacionalidades waorani, schuar y kichwa.', '136396.00', '20773.00', '-0.933333', '-\r\n75.666667', 4),
(18, 'Pastaza', 'Puyo', 'Pastaza, oficialmente Provincia de Pastaza, es una de las 24\r\nprovincias que conforman la República del Ecuador, situada en laRegión Amazónica del\r\nEcuador. Recibe su nombre del río Pastaza, que la separa al sur de la provincia de\r\nMorona Santiago. Su capital es la ciudad de Puyo.', '83933.00', '29520.00', '-1.066667', '-\r\n78.001111', 4),
(19, 'Pichincha', 'Quito', 'La Provincia de Pichincha es una de las 24 provincias que\r\nconforman la República del Ecuador. Se encuentra ubicada al norte del país, en la zona\r\ngeográfica conocida como sierra. Su capital administrativa es la ciudad de Quito, la\r\ncual además es su urbe más poblada y la capital del país. Es también el principal centro\r\ncomercial del pais.', '2576287.00', '9612.00', '-0.25', '-78.583333', 1),
(20, 'Santa Elena', 'Santa\r\nElena', 'Santa Elena es una provincia de la costa de Ecuador creada el 7 de noviembre de\r\n2007, la más reciente de las 24 actuales, con territorios que anterior a esa fecha\r\nformaban parte de la provincia del Guayas, al oeste de ésta.', '308693.00', '3763.00', '-\r\n2.2267', ' -80.8583', 2),
(21, 'Santo Domingo de los\r\nTsáchilas', 'Santo Domingo', 'La Provincia de Santo Domingo de los Tsáchilas es una de las\r\nprovincias de la República del Ecuador y forma parte de laRegión Costa, históricamente\r\nconocida como Provincia de Yumbos. Su territorio está en zona de trópico húmedo. La\r\nprovincia toma su nombre de los Tsáchilas, etnia ancestral de la\r\nzona.', '410937.00', '4180.00', '-0.333333', '-79.25', 2),
(22, 'Sucumbios', 'Nueva\r\nLoja', 'Sucumbíos es una provincia del nor-oriente del Ecuador. Su capital es Nueva Loja.\r\nEs una de las principales provincias que proveen al Estado ecuatoriano del petróleo que\r\nnecesita para las exportaciones. Se caracteriza por sus bellos paisajes amazónicos,\r\nentre ellos el río Aguarico.', '176472.00', '18612.00', '-0.083333', '-\r\n76.883333', 4),
(23, 'Tungurahua', 'Ambato', 'Tungurahua, oficialmente Provincia de Tungurahua, es una de las\r\n24 provincias que conforman la República del Ecuador. Se encuentra al centro del país,\r\nen la región geográfica conocida como sierra. La ciudad de Ambato es su capital\r\nadministrativa; se divide en 9 cantones. Forma parte de la región comprendida también\r\npor las provincias de Cotopaxi, Chimborazo y Pastaza.', '504583.00', '3334.00', '-\r\n1.233333', '-78.616667', 1),
(24, 'Zamora\r\nChimchipe', 'Zamora', 'Zamora Chinchipe es una provincia de Ecuador ubicada en el sur-\r\noriente de la Amazonía ecuatoriana, que limita con la provincia de Morona Santiago al\r\nnorte; con la provincia de Loja al oeste; y con Perú al sur y este. Según el último\r\nordenamiento territorial del Ecuador, Zamora Chinchipe pertenece a la Región Sur\r\ncomprendida también por las provincias de Loja y El Oro. Tiene una superficie de 10.556\r\nkm², la cual comprende una orografía montañosa única que la distingue del resto de\r\nprovincias amazónicas.', '91376.00', '10556.00', '-2.883333', '-79', 4);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`codigo_empleado`),
  ADD UNIQUE KEY `cedula` (`cedula`),
  ADD KEY `id_provincia_personal` (`id_provincia_personal`),
  ADD KEY `id_provincia_laboral` (`id_provincia_laboral`);

--
-- Indices de la tabla `provincia`
--
ALTER TABLE `provincia`
  ADD PRIMARY KEY (`id_provincia`),
  ADD KEY `nombre_provincia` (`nombre_provincia`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `provincia`
--
ALTER TABLE `provincia`
  MODIFY `id_provincia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`id_provincia_personal`) REFERENCES `provincia` (`id_provincia`),
  ADD CONSTRAINT `empleado_ibfk_2` FOREIGN KEY (`id_provincia_laboral`) REFERENCES `provincia` (`id_provincia`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
