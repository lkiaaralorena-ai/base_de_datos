-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 17:16:14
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
-- Base de datos: `bd_tiendaa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL,
  `nombre_pro` varchar(50) DEFAULT NULL,
  `categoria_pro` varchar(25) DEFAULT NULL,
  `precio_pro` decimal(20,0) DEFAULT NULL,
  `fecha_de_vecimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provedor`
--

CREATE TABLE `provedor` (
  `id_provedor` int(11) NOT NULL,
  `nombre_prov` varchar(15) DEFAULT NULL,
  `telefono_prov` varchar(25) DEFAULT NULL,
  `correo_prov` varchar(50) DEFAULT NULL,
  `direccion_prov` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_cliente`
--

CREATE TABLE `tb_cliente` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(30) DEFAULT NULL,
  `NO_doc` varchar(20) DEFAULT NULL,
  `direccion` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_cliente`
--

INSERT INTO `tb_cliente` (`id_cliente`, `nombre`, `NO_doc`, `direccion`) VALUES
(0, ' ', '  ', '\r'),
(1, 'Sebastian', '1001001001', 'Calle 10 # 5-20'),
(2, 'Camila', '1001001002', 'Carrera 8 # 10-15'),
(3, 'Andres', '1001001003', 'Calle 12 # 8-30'),
(4, 'Valentina', '1001001004', 'Carrera 9 # 11-20'),
(5, 'Daniel', '1001001005', 'Calle 15 # 6-10'),
(6, 'Laura', '1001001006', 'Carrera 7 # 14-25'),
(7, 'Santiago', '1001001007', 'Calle 18 # 9-12'),
(8, 'Isabella', '1001001008', 'Carrera 10 # 15-30'),
(9, 'Juan', '1001001009', 'Calle 20 # 7-18'),
(10, 'Maria', '1001001010', 'Carrera 12 # 8-22'),
(11, 'David', '1001001011', 'Calle 25 # 10-15'),
(12, 'Gabriela', '1001001012', 'Carrera 6 # 12-20'),
(13, 'Felipe', '1001001013', 'Calle 30 # 9-10'),
(14, 'Natalia', '1001001014', 'Carrera 11 # 16-25'),
(15, 'Mateo', '1001001015', 'Calle 22 # 13-18'),
(16, 'Dani Emanuel Martinez Ruiz', ' 10795445419 ', 'CALLE 10 No. 12-64\r'),
(17, 'Daniel Alejandro Morales Quiño', ' 11318985823 ', 'DIAGONAL 15 No. 14-19\r'),
(18, 'Danna Franchesca Perez Gonzale', ' 11459155648 ', 'AVENIDA 24 No. 2-12\r'),
(19, 'Anderson  Piedrahita Rodriguez', ' 10160725821 ', 'CARRERA 34 No. 9-34\r'),
(20, 'David Augusto Pinto Manrrique', ' 10087569867 ', 'AVENIDA 31 No. 5-63\r'),
(21, 'Alejandro  Polanco Sogamoso', ' 11524043615 ', 'AVENIDA 11 No. 10-63\r'),
(22, 'Matias Santiago Ramirez Guzman', ' 11437544860 ', 'CALLE 6 No. 13-69\r'),
(23, 'Jesus Alfredo Rodriguez Diaz', ' 10235078953 ', 'AVENIDA 22 No. 8-44\r'),
(24, 'Kevin Santiago Rodriguez Paez', ' 10465888231 ', 'CALLE 19 No. 1-13\r'),
(25, 'Johan Sebastian Rojas Mesa', ' 10866063618 ', 'CALLE 31 No. 8-35\r'),
(26, 'Andres Felipe Sanchez Martinez', ' 10833530149 ', 'AVENIDA 14 No. 4-41\r'),
(27, 'Juan Jose Torres Romero', ' 11357028566 ', 'DIAGONAL 25 No. 6-11\r'),
(28, 'Dilan Santiago Torres Vera', ' 10751280699 ', 'AVENIDA 25 No. 7-69\r'),
(29, 'John Jairo Urrego Malagon', ' 10867185538 ', 'AVENIDA 31 No. 15-11\r'),
(30, 'Samuel  Vargas Cabrera', ' 11295771095 ', 'CARRERA 3 No. 8-22\r'),
(31, 'Alan David Aguirre Alfonso', ' 10944566679 ', 'CARRERA 8 No. 13-54\r'),
(32, 'Hector Julian Alejo Niño', ' 11146754105 ', 'CALLE 12 No. 7-29\r'),
(33, 'Wilmer Salvador Alfonso Cubill', ' 10324256696 ', 'AVENIDA 18 No. 14-63\r'),
(34, 'Bairon Arley Amezquita Bravo', ' 10434819631 ', 'CARRERA 23 No. 9-31\r'),
(35, 'David Santiago Avila Torres', ' 10401843865 ', 'CARRERA 32 No. 5-6\r'),
(36, 'Angie Paola Baquero Alfonso', ' 10749232677 ', 'CARRERA 12 No. 14-66\r'),
(37, 'Edgar Dabid Batanero Pira', ' 11110652470 ', 'DIAGONAL 22 No. 10-38\r'),
(38, 'Adrian Alejandro Bejarano Parr', ' 11086719435 ', 'CARRERA 14 No. 3-4\r'),
(39, 'Andres Felipe Cuesta Cangrejo', ' 11388915894 ', 'CALLE 29 No. 7-70\r'),
(40, 'Juan Sebastian Diaz Rojas', ' 10833199103 ', 'CARRERA 17 No. 13-26\r'),
(41, 'Zharit Tatiana Garzon Hernande', ' 10627221647 ', 'CALLE 4 No. 2-8\r'),
(42, 'Miguel Angel Gomez Agudelo', ' 10065052655 ', 'TRANSVERSAL 12 No. 9-31\r'),
(43, 'Joan Sebastian Gutierrez Cardo', ' 10267819670 ', 'CARRERA 2 No. 9-73\r'),
(44, 'Victor Alfonso Gutierrez Velas', ' 11494359170 ', 'CARRERA 3 No. 7-52\r'),
(45, 'Cristian Andres Labrada Hernan', ' 10935992212 ', 'CARRERA 13 No. 6-17\r'),
(46, 'Nicolas Andrey Lasso Gracia', ' 11252217091 ', 'CALLE 30 No. 12-23\r'),
(47, 'Yudy Tatiana Malagon Buitrago', ' 11087413433 ', 'TRANSVERSAL 16 No. 3-79\r'),
(48, 'Breiner Steven Martinez Ramire', ' 10925191902 ', 'TRANSVERSAL 6 No. 14-72\r'),
(49, 'Ebelin Natalia Mendoza Tinoco', ' 11114107405 ', 'TRANSVERSAL 29 No. 6-41\r'),
(50, 'Jose  Moreno Juan', ' 10567940480 ', 'CALLE 34 No. 11-22\r'),
(51, 'Nashley Giovanna Moreno Cipamo', ' 11046714206 ', 'AVENIDA 1 No. 1-9\r'),
(52, 'Nicolas  Muñoz Acevedo', ' 11503798681 ', 'CALLE 11 No. 6-22\r'),
(53, 'Cristian  Rojas Acosta', ' 10524657077 ', 'DIAGONAL 10 No. 4-76\r'),
(54, 'Laura Daniela Romero Espinal', ' 10716270619 ', 'AVENIDA 29 No. 14-50\r'),
(55, 'Juan Pablo Roncancio Garzon', ' 11252121001 ', 'DIAGONAL 20 No. 6-36\r'),
(56, 'Leonardo Andres Sabogal Ocampo', ' 10911782275 ', 'DIAGONAL 28 No. 11-47\r'),
(57, 'Maria Alejandra Sanchez Medina', ' 10424145390 ', 'TRANSVERSAL 9 No. 13-65\r'),
(58, 'Marianna Jose Torres Guerra', ' 10510010178 ', 'DIAGONAL 34 No. 6-79\r'),
(59, 'Sara Sofia Vargas Cruz', ' 10375717073 ', 'CALLE 26 No. 6-30\r'),
(60, 'Miguel Angel Vargas Rodriguez', ' 10921339917 ', 'CALLE 10 No. 6-52\r'),
(61, 'Juan Andres Vera Medina', ' 10832094866 ', 'AVENIDA 4 No. 12-20\r'),
(62, 'Johan Santiago Acosta Sichaca', ' 10452534254 ', 'CARRERA 26 No. 1-76\r'),
(63, 'Breitner Sebastian Alban Perez', ' 10649939474 ', 'CARRERA 15 No. 13-14\r'),
(64, 'Laura Valentina Aviles Certuch', ' 11202815270 ', 'CALLE 26 No. 3-3\r'),
(65, 'Josue  Betancourt Cardozo', ' 11415643105 ', 'CALLE 2 No. 3-37\r'),
(66, 'Sofia  Buitrago Rodriguez', ' 10056436712 ', 'TRANSVERSAL 25 No. 4-3\r'),
(67, 'Weiny Vannesa Bustamante Pimen', ' 11504892909 ', 'TRANSVERSAL 25 No. 15-20\r'),
(68, 'Camilo Andres Bustos Gomez', ' 10699332070 ', 'CALLE 14 No. 4-66\r'),
(69, 'Juan David Campos Silva', ' 11028157019 ', 'TRANSVERSAL 8 No. 8-51\r'),
(70, 'Alejandro  Cardenas Bejarano', ' 10605755652 ', 'DIAGONAL 15 No. 1-13\r'),
(71, 'Luis Hernando Castañeda Bernal', ' 10093968651 ', 'AVENIDA 29 No. 10-34\r'),
(72, 'Karoll Juliana Charry Malagon', ' 11216100864 ', 'CARRERA 31 No. 12-46\r'),
(73, 'Sara  Figueroa Alzate', ' 10255614982 ', 'TRANSVERSAL 8 No. 9-73\r'),
(74, 'Santiago  Garcia Linares', ' 10117052974 ', 'CARRERA 10 No. 15-61\r'),
(75, 'Laura Yurani Leal Castro', ' 10337965056 ', 'TRANSVERSAL 31 No. 13-38\r'),
(76, 'Kevin Fabian Montes Manrique', ' 11129744375 ', 'CALLE 29 No. 8-68\r'),
(77, 'Luis Fernando Muñoz Hernandez', ' 10375167888 ', 'AVENIDA 34 No. 10-26\r'),
(78, 'Miguel Angel Ordoñez Sanchez', ' 10251708854 ', 'CARRERA 1 No. 5-4\r'),
(79, 'Dilan Santiago Quijano Bonilla', ' 10971149906 ', 'TRANSVERSAL 4 No. 11-37\r'),
(80, 'Andres Felipe Quiroga Ospina', ' 11260774873 ', 'CALLE 7 No. 6-52\r'),
(81, 'Deyby Nicolas Ramirez Huerfano', ' 11403110977 ', 'CALLE 7 No. 12-53\r'),
(82, 'Sebastian  Ramirez Valencia', ' 10925418966 ', 'DIAGONAL 33 No. 8-77\r'),
(83, 'Keiner  Rojas Aviles', ' 11052031089 ', 'DIAGONAL 8 No. 3-76\r'),
(84, 'Damaris Constanza Rojas Leal', ' 10200684894 ', 'CARRERA 33 No. 10-40\r'),
(85, 'Luigi Alejandro Serpa Parada', ' 10071660287 ', 'DIAGONAL 7 No. 5-40\r'),
(86, 'Jeshua Barac Sotelo Gamba', ' 10984598356 ', 'DIAGONAL 3 No. 3-42\r'),
(87, 'Juan Pablo Valle Pitre', ' 11486499572 ', 'CARRERA 25 No. 8-60\r'),
(88, 'Hary Stefania Vasquez Cepeda', ' 11238591712 ', 'CARRERA 27 No. 13-77\r'),
(89, 'Alejandro  Villarreal Medina', ' 10709094493 ', 'CARRERA 34 No. 9-39\r'),
(90, 'Andres Felipe Villegas Duran', ' 10830587988 ', 'CALLE 26 No. 7-49\r'),
(91, 'Juan Andres Walteros Tapiero', ' 11175160114 ', 'CALLE 27 No. 8-2\r'),
(92, 'Alex Santiago Bonilla Peña', ' 11353639939 ', 'TRANSVERSAL 1 No. 15-37\r'),
(93, 'Juan Felipe Carrero Peñaloza', ' 11467198164 ', 'CALLE 10 No. 11-64\r'),
(94, 'Lenyn Eduardo Caviedes Rodrigu', ' 10494153369 ', 'CALLE 20 No. 10-49\r'),
(95, 'Cristian Alexander Colorado Pi', ' 10787668838 ', 'CALLE 7 No. 8-8\r'),
(96, 'Johanna Vaneza Gonzalez Ramos', ' 11324637426 ', 'CALLE 27 No. 13-38\r'),
(97, 'Eileen Valentina Gutierrez Ven', ' 10631500100 ', 'CARRERA 14 No. 5-61\r'),
(98, 'Diego Andres Lopez Jimenez', ' 10815654123 ', 'TRANSVERSAL 29 No. 13-69\r'),
(99, 'Kiaara Lorena Lopez Ramos', ' 11320313256 ', 'DIAGONAL 34 No. 11-68\r'),
(100, 'Joel Felipe Mendez Alfonso', ' 10891936189 ', 'TRANSVERSAL 23 No. 2-37\r'),
(101, 'Nicolas David Muñoz Rojas', ' 11081590161 ', 'TRANSVERSAL 27 No. 5-43\r'),
(102, 'Jessica Alejandra Peña Gamba', ' 11342195432 ', 'DIAGONAL 8 No. 14-17\r'),
(103, 'Wilfran Santiago Perez Caceres', ' 11042797362 ', 'CARRERA 19 No. 4-61\r'),
(104, 'Maira Alejandra Poveda Rueda', ' 11035286761 ', 'CARRERA 14 No. 5-62\r'),
(105, 'Valentina  Reinoso Rodriguez', ' 10541203241 ', 'AVENIDA 33 No. 4-48\r'),
(106, 'Kimberlin Jhoana Renteria Mosq', ' 11103416679 ', 'CARRERA 7 No. 3-43\r'),
(107, 'Julian Andres Reyes Hoyos', ' 10944377518 ', 'TRANSVERSAL 27 No. 1-23\r'),
(108, 'Daniela Yuliana Rodriguez Fern', ' 10416496696 ', 'AVENIDA 3 No. 1-78\r'),
(109, 'Dayanna Valentina Sanchez Quev', ' 11044335737 ', 'CALLE 6 No. 12-3\r'),
(110, 'David Santiago Solorzano Molin', ' 10736625191 ', 'CALLE 1 No. 10-49\r'),
(111, 'Whilman Sebastian Tibata Barra', ' 11319050647 ', 'TRANSVERSAL 3 No. 7-28\r'),
(112, 'Juan Sebastian Vargas Vanegas', ' 10027260825 ', 'CALLE 18 No. 4-75\r'),
(113, 'Heiler Damian Vasquez Gomez', ' 10092867042 ', 'CALLE 31 No. 5-17\r'),
(114, 'Nicolas  Vega Velasquez', ' 10599374578 ', 'AVENIDA 17 No. 14-67\r'),
(115, 'Adriana Patricia Zuñiga Meza', ' 10824852358 ', 'DIAGONAL 3 No. 6-41\r'),
(116, '  Amy Liz Sandoval Negrete', ' 10528032886 ', 'CARRERA 1 No. 13-78\r'),
(117, '  Andres Alexander Reinoso Oyo', ' 11397531570 ', 'DIAGONAL 34 No. 5-55\r'),
(118, '  Andres David Mejia Rosales', ' 10418449026 ', 'CALLE 2 No. 2-61\r'),
(119, '  Andres Felipe Castellanos Ro', ' 10333804960 ', 'DIAGONAL 35 No. 5-66\r'),
(120, '  Carlos Mateo Cepeda Blanco', ' 10221486319 ', 'DIAGONAL 4 No. 7-63\r'),
(121, '  Daniel Adrian Rodriguez Vill', ' 10714158149 ', 'DIAGONAL 30 No. 2-68\r'),
(122, '  Daniel Santiago Ordoñez Diaz', ' 10096975952 ', 'TRANSVERSAL 30 No. 3-50\r'),
(123, '  Darwin Rafael Leoncio Herrer', ' 10156924030 ', 'AVENIDA 33 No. 4-17\r'),
(124, '  Diego Alejandro Castro Vivas', ' 10056963242 ', 'DIAGONAL 9 No. 9-53\r'),
(125, '  Diego Alejandro Guzman Jimen', ' 11468006804 ', 'CARRERA 15 No. 10-44\r'),
(126, '  Dilan Leonardo Diaz Osuna', ' 10774156281 ', 'DIAGONAL 30 No. 7-17\r'),
(127, '  Ivan David Torres Labato', ' 11493082522 ', 'CARRERA 10 No. 13-31\r'),
(128, '  Jennifer Tatiana Neuto Parra', ' 10278678343 ', 'CARRERA 25 No. 7-12\r'),
(129, '  Jesus David Buelvas Ricardo', ' 10763583980 ', 'TRANSVERSAL 35 No. 2-55\r'),
(130, '  Juan Carlos Martinez Moreno', ' 11076422546 ', 'CALLE 6 No. 7-2\r'),
(131, '  Juan Sebastian Ramirez Torre', ' 10868669425 ', 'TRANSVERSAL 26 No. 4-27\r'),
(132, '  Julian Steven Aroca Alape', ' 11136366831 ', 'CALLE 5 No. 15-50\r'),
(133, '  Melany Andrea Cantillo Canti', ' 11072083829 ', 'CALLE 17 No. 8-31\r'),
(134, '  Miguel Santiago Rodríguez Cr', ' 11482287863 ', 'CALLE 31 No. 3-37\r'),
(135, '  Over Giovanny Garcia Romero', ' 11310579849 ', 'AVENIDA 33 No. 6-5\r'),
(136, '  Saira Camila Guarnizo Remici', ' 10481759593 ', 'CARRERA 20 No. 10-39\r'),
(137, '  Sebastian Marentes Granados', ' 10568132722 ', 'TRANSVERSAL 5 No. 14-28\r'),
(138, '  Tomas Yusef Ospina Gonzalez', ' 10963768807 ', 'CALLE 7 No. 14-43\r'),
(139, '  Viviana Quibano Vinasco', ' 11152434428 ', 'DIAGONAL 16 No. 9-73\r'),
(140, '  Yizeth Otavo Vargas', ' 10618540628 ', 'TRANSVERSAL 32 No. 12-33\r'),
(141, '  Yuris Yulieth Argumedo Solan', ' 10654616503 ', 'DIAGONAL 17 No. 6-58\r'),
(142, '  Leydy Milena Baquero Vargas ', ' 10963496483 ', 'AVENIDA 25 No. 9-30\r'),
(143, '  Nicoll Gabriela Barrera Mont', ' 10194471447 ', 'AVENIDA 29 No. 12-49\r'),
(144, '  Diana Catalina Becerra Acero', ' 10464160672 ', 'TRANSVERSAL 7 No. 11-55\r'),
(145, '  Lincotn Emerson Borja Martin', ' 10970193037 ', 'DIAGONAL 9 No. 5-46\r'),
(146, '  Giovanni Andres Cabrera Sarm', ' 10135340075 ', 'CARRERA 33 No. 10-9\r'),
(147, '  Evelin Eliana Capador Parra ', ' 11059670654 ', 'AVENIDA 25 No. 1-11\r'),
(148, '  Yorgelis Paola Castro Chirin', ' 11541065819 ', 'AVENIDA 4 No. 1-43\r'),
(149, '  Edilson Cedeño Yate ', ' 10897601459 ', 'CARRERA 14 No. 15-57\r'),
(150, '  Nicoll Lisanyell Cruz Pinzon', ' 11000100764 ', 'CALLE 5 No. 11-34\r'),
(151, '  Maria Alejandra Duque Hernan', ' 11014577479 ', 'CALLE 12 No. 11-46\r'),
(152, '  Yaira Mariana Echavez Vargas', ' 10524265071 ', 'CARRERA 22 No. 4-53\r'),
(153, '  Leydy Valentina Garcia Lopez', ' 11427143685 ', 'DIAGONAL 9 No. 2-5\r'),
(154, '  Angie Estefania Garnica Zamb', ' 10236777943 ', 'CALLE 17 No. 14-10\r'),
(155, '  Andrea Carolina Gonzalez Her', ' 10108022550 ', 'TRANSVERSAL 5 No. 4-8\r'),
(156, '  Luz Andrea Gonzalez Linares ', ' 11535690517 ', 'CARRERA 9 No. 6-54\r'),
(157, '  Danna Carolina Hernandez Qui', ' 11255103933 ', 'CALLE 13 No. 7-55\r'),
(158, '  Lina Maryury Jaraba Florez ', ' 11050333428 ', 'TRANSVERSAL 29 No. 8-76\r'),
(159, '  Yenny Johanna Mape Peña ', ' 10469722812 ', 'CALLE 34 No. 6-52\r'),
(160, '  Marlon Estaban Melo Parra ', ' 10974850570 ', 'DIAGONAL 5 No. 14-53\r'),
(161, '  Linsay Dayana Morocho Palmit', ' 11342383264 ', 'AVENIDA 5 No. 8-60\r'),
(162, '  Daniela Marcela Peña Castro ', ' 10128899311 ', 'AVENIDA 7 No. 3-5\r'),
(163, '  Laura Sofia Quintero Quiroga', ' 11494473737 ', 'CARRERA 13 No. 10-65\r'),
(164, '  Sandra Milena Ramos Riascos ', ' 11039849614 ', 'AVENIDA 3 No. 10-70\r'),
(165, '  Angie Katherine Rodriguez Ne', ' 10562310569 ', 'CARRERA 6 No. 5-72\r'),
(166, '  Yessika Andrea Rodriguez Roj', ' 11252509646 ', 'CALLE 3 No. 13-56\r'),
(167, '  Juan Jose Rojas Leon ', ' 11386034827 ', 'CALLE 25 No. 4-2\r'),
(168, '  Yuly Asbleidi Tique Leyton ', ' 10795459267 ', 'DIAGONAL 33 No. 6-31\r'),
(169, '  Laura Mireya Velandia Rojas ', ' 10062471983 ', 'DIAGONAL 4 No. 2-58\r'),
(170, '  Nicolas Steven Lopez Hernand', ' 11173990968 ', 'CALLE 22 No. 15-12\r'),
(171, '  Jaider Jovanny Santamaria Ga', ' 10680628376 ', 'CALLE 5 No. 8-18\r'),
(172, '  Julio Cesar Bejarano Lemus', ' 11109348008 ', 'AVENIDA 7 No. 5-14\r'),
(173, '  Yeferson David Orozco Ruiz', ' 11253683541 ', 'CALLE 12 No. 6-33\r'),
(174, '  Diego Fernando Rodriguez Del', ' 10748720337 ', 'TRANSVERSAL 3 No. 5-16\r'),
(175, '  Sebastian Peralta Rocha', ' 10205118584 ', 'AVENIDA 28 No. 12-56\r'),
(176, '  Nicolas Agudelo Moncada', ' 11390800375 ', 'DIAGONAL 5 No. 2-1\r'),
(177, '  William Andres Guerrero Cast', ' 10127573694 ', 'CARRERA 8 No. 2-74\r'),
(178, '  Ray Junior Pocaterra Doncel', ' 10819988084 ', 'TRANSVERSAL 22 No. 5-24\r'),
(179, '  Andres Enrique Molano Niño', ' 10259385395 ', 'TRANSVERSAL 31 No. 11-18\r'),
(180, '  Juan Pablo Sierra Villegas', ' 11441845563 ', 'TRANSVERSAL 23 No. 5-15\r'),
(181, '  Linda Alexandra Vega Triana', ' 10854650844 ', 'AVENIDA 17 No. 7-58\r'),
(182, '  Cristian David Gaona Mannsba', ' 10296107001 ', 'CARRERA 20 No. 12-46\r'),
(183, '  Andres Felipe Arango Zambran', ' 10027362564 ', 'CARRERA 30 No. 15-43\r'),
(184, '  John Alexander Anzola Hernan', ' 10034069825 ', 'CALLE 6 No. 8-25\r'),
(185, '  Dair Jose Torres Muñoz', ' 10108689703 ', 'DIAGONAL 13 No. 13-57\r'),
(186, '  Cristhian David Ramirez Eraz', ' 10426840082 ', 'CARRERA 15 No. 8-38\r'),
(187, '  Steven Orlando Vasquez Villa', ' 10693646148 ', 'AVENIDA 19 No. 5-17\r'),
(188, '  Miguel Angel Palencia Londoñ', ' 10563521209 ', 'AVENIDA 29 No. 5-6\r'),
(189, '  Johan Esteban Diaz Montañez', ' 10412279650 ', 'CARRERA 30 No. 7-27\r'),
(190, '  Andres Felipe Cuadrado Boliv', ' 10105791822 ', 'AVENIDA 25 No. 1-7\r'),
(191, '  Sebastian Armando Betancourt', ' 10432469808 ', 'TRANSVERSAL 2 No. 1-27\r'),
(192, '  Juan Pablo Segura Galindo', ' 10653642322 ', 'CALLE 24 No. 1-2\r'),
(193, '  Diego Esteban Tobaria Ricard', ' 11320991816 ', 'AVENIDA 31 No. 6-16\r'),
(194, '  Leiner Quiroga Cabrejo', ' 10559110871 ', 'TRANSVERSAL 26 No. 2-42\r'),
(195, '  Brandon Stiven Garnica Gutie', ' 11515273896 ', 'AVENIDA 1 No. 8-12\r'),
(196, '  Maria Fernanda Velandia Hern', ' 10052020821 ', 'CALLE 29 No. 15-22\r'),
(197, '  Jhoan Stiven Callejas Pachon', ' 10584486288 ', 'DIAGONAL 32 No. 12-17\r'),
(198, '  Stefania Forero Daza', ' 11432152755 ', 'TRANSVERSAL 9 No. 4-54\r'),
(199, '  Brayan David Perdomo Monsalv', ' 11014528975 ', 'DIAGONAL 26 No. 11-66\r'),
(200, '  Brayan Stiven Tinoco Ombita', ' 10258056716 ', 'DIAGONAL 26 No. 7-65\r'),
(201, '  Paola Andrea Muñoz Cardenas', ' 10960446365 ', 'AVENIDA 34 No. 4-1\r'),
(202, '  Jeison Arley Cano Sanchez', ' 11385203229 ', 'AVENIDA 29 No. 10-64\r'),
(203, '  Camila Alexandra Villalba Mo', ' 11204482593 ', 'TRANSVERSAL 22 No. 15-49\r'),
(204, '  Nicolas Santiago Garzon Caro', ' 10827495148 ', 'DIAGONAL 31 No. 8-1\r'),
(205, '  Johan Alejandro Camacho Mart', ' 10651843709 ', 'CALLE 19 No. 10-61\r'),
(206, '  Yeison Arcia Perdomo', ' 10957249877 ', 'CARRERA 4 No. 14-59\r'),
(207, '  Deyman Julian Carrion Murcia', ' 10047824582 ', 'TRANSVERSAL 33 No. 6-52\r'),
(208, '  Jonathan Ferney Perilla Leur', ' 11472929116 ', 'DIAGONAL 25 No. 15-55\r'),
(209, '  Angie Carolina Triana Calvo', ' 11512011935 ', 'CALLE 7 No. 10-68\r'),
(210, '  Brayan Sneyder Ortega Castib', ' 11406054299 ', 'TRANSVERSAL 16 No. 1-38\r'),
(211, '  Holman Felipe Cantor Aguirre', ' 10318019972 ', 'TRANSVERSAL 25 No. 13-25\r'),
(212, '  Angie Kamila Bogadi Zambrano', ' 10671860836 ', 'CARRERA 18 No. 6-42\r'),
(213, '  Andrey Matias Santamaria Aco', ' 10567284138 ', 'CARRERA 6 No. 14-74\r'),
(214, '  Stiven Shneider Palacios Pal', ' 11171086572 ', 'DIAGONAL 28 No. 3-25\r'),
(215, '  Sandra Milena Trujillo Pimen', ' 10873730999 ', 'DIAGONAL 7 No. 9-62\r'),
(216, '  Stefany Natalia Rojas Medina', ' 10316626439 ', 'DIAGONAL 8 No. 7-67\r'),
(217, '  Joseph Alejandro Gonzalez Ro', ' 10109907838 ', 'CALLE 5 No. 14-2\r'),
(218, '  Azumy Alexandra Cardona Garc', ' 11146490044 ', 'DIAGONAL 4 No. 13-22\r'),
(219, '  Erick Daniel Lizarazo Cruz', ' 10129356348 ', 'AVENIDA 22 No. 1-57\r'),
(220, '  Laura Catalina Perilla Leuro', ' 11312327483 ', 'TRANSVERSAL 12 No. 6-75\r'),
(221, '  Ervin Andres Castañeda Angul', ' 11472404083 ', 'CARRERA 12 No. 11-53\r'),
(222, '  Andri Vanessa Yate Rodriguez', ' 10910802186 ', 'TRANSVERSAL 2 No. 8-27\r'),
(223, '  Andres David Suarez Penagos', ' 11374343725 ', 'AVENIDA 20 No. 15-49\r'),
(224, '  Yenni Marcela Aguilera Coca', ' 10193819267 ', 'CALLE 33 No. 9-46\r'),
(225, '  Yira Isabela Penagos Sepulve', ' 11407848284 ', 'DIAGONAL 18 No. 3-19\r'),
(226, '  Samuel Esteban Barragan Lope', ' 10406874533 ', 'TRANSVERSAL 29 No. 7-74\r'),
(227, '  Julian David Gonzalez Botach', ' 10672112832 ', 'AVENIDA 13 No. 6-64\r'),
(228, '  Jhan Piher Serrato Restrepo ', ' 11493933045 ', 'DIAGONAL 25 No. 14-37\r'),
(229, '  Karen Aleyda Guerrero Avila ', ' 10071600311 ', 'CALLE 17 No. 3-77\r'),
(230, '  Elian Steven Cordoba Uran ', ' 10633852328 ', 'CARRERA 16 No. 3-65\r'),
(231, '  Miguel Angel Ramirez Luna ', ' 10182788473 ', 'CARRERA 5 No. 7-29\r'),
(232, '  Eliana Paola Lozano Colina ', ' 10950283617 ', 'TRANSVERSAL 23 No. 5-18\r'),
(233, '  Mauren Fabiana Martinez Cast', ' 11485104829 ', 'CARRERA 25 No. 15-77\r'),
(234, '  Leidy Tatiana Ramirez Sandov', ' 10580133683 ', 'AVENIDA 21 No. 11-3\r'),
(235, '  Karen Viviana Diaz Pardo ', ' 10395418128 ', 'CALLE 20 No. 6-51\r'),
(236, '  Ingrid Julieth Lopez Garzon ', ' 11395305936 ', 'DIAGONAL 25 No. 8-22\r'),
(237, '  Nicol Dayanna Forero Moreno ', ' 10832814758 ', 'CALLE 21 No. 1-53\r'),
(238, '  Vicky Milena Hernández Rodrí', ' 10069508225 ', 'DIAGONAL 10 No. 4-23\r'),
(239, '  Mary Johanna Gallo Cerda ', ' 10249352026 ', 'CALLE 24 No. 8-80\r'),
(240, '  Valerith Sofia Boada Jimenez', ' 10336284851 ', 'DIAGONAL 6 No. 10-52\r'),
(241, '  Yulieth Herrera Castillo ', ' 11216226620 ', 'CALLE 15 No. 14-23\r'),
(242, '  Evelyn Sofia Borray Hernndez', ' 11120205626 ', 'AVENIDA 34 No. 15-46\r'),
(243, '  Santiago Andres Sanchez Cast', ' 10892018970 ', 'CARRERA 27 No. 6-35\r'),
(244, '  Isabella Cedeño Bermudez ', ' 10937815443 ', 'CALLE 30 No. 4-9\r'),
(245, '  Karen Yuliana Landeros Apari', ' 11476748572 ', 'CARRERA 3 No. 2-47\r'),
(246, '  Emily Alejandra Salazar Guti', ' 10759331432 ', 'AVENIDA 21 No. 11-70\r'),
(247, '  Jenifer Camila Pascagaza Mor', ' 11138798708 ', 'DIAGONAL 6 No. 12-55\r'),
(248, '  Laura Alejandra Ayala Sanche', ' 10479217713 ', 'CARRERA 12 No. 1-47\r'),
(249, '  Brandon Sleider Bejarano Cas', ' 11314357193 ', 'CALLE 26 No. 7-18\r'),
(250, '  Derli Lorena Bustos Angarita', ' 10618009509 ', 'TRANSVERSAL 12 No. 5-62\r'),
(251, '  Danna Sofia Calderon Suarez ', ' 10264470140 ', 'TRANSVERSAL 29 No. 8-61\r'),
(252, '  Yiseth Dayana Cardenas Rinco', ' 10181830957 ', 'CALLE 33 No. 2-23\r'),
(253, '  Sara Maria Chaux Rojas ', ' 10641655101 ', 'AVENIDA 9 No. 12-22\r'),
(254, '  Yessica Lorena Contreras Ram', ' 11003876547 ', 'CALLE 20 No. 15-56\r'),
(255, '  Miguel Angel Duarte Diaz ', ' 10029257833 ', 'CALLE 8 No. 2-46\r'),
(256, '  Johanna Valentina Ducuara Ro', ' 10985152435 ', 'AVENIDA 6 No. 7-78\r'),
(257, '  Gabriela Duque Rivera ', ' 10470545183 ', 'TRANSVERSAL 20 No. 12-60\r'),
(258, '  Darwin Ricardo Gallego Sierr', ' 11239855993 ', 'AVENIDA 16 No. 2-34\r'),
(259, '  Sarahy Daniela Gamba Salazar', ' 10273439789 ', 'AVENIDA 21 No. 11-41\r'),
(260, '  Maira Alejandra Gutierrez Pa', ' 10744456861 ', 'CARRERA 16 No. 7-60\r'),
(261, '  Miguel Andres Julio Julio ', ' 11043809028 ', 'TRANSVERSAL 11 No. 12-12\r'),
(262, '  Laura Alejandra Valentina Lo', ' 10491192940 ', 'CALLE 2 No. 15-71\r'),
(263, '  Laura Sofia Martinez Muñoz ', ' 10638992291 ', 'CARRERA 27 No. 7-61\r'),
(264, '  Juan Steban Monjes Mendez ', ' 10853845674 ', 'DIAGONAL 14 No. 15-53\r'),
(265, '  Sofia Mora Aristizabal ', ' 10639401346 ', 'CALLE 2 No. 12-44\r'),
(266, '  Maria Paula Moreno Mosquera ', ' 11551278917 ', 'TRANSVERSAL 22 No. 14-56\r'),
(267, '  Gerly Vannesa Nieto Mendez ', ' 10821294610 ', 'CARRERA 34 No. 7-1\r'),
(268, '  Rosmy Gisella Ocampo Sabogal', ' 10245815331 ', 'CALLE 32 No. 5-68\r'),
(269, '  Michelle Daniela Parra Parra', ' 10572083361 ', 'CALLE 14 No. 14-32\r'),
(270, '  Luisa Fernanda Perez Cantor ', ' 11418746363 ', 'CARRERA 9 No. 12-52\r'),
(271, '  Heydi Taliana Pico Ospina ', ' 10091731919 ', 'TRANSVERSAL 20 No. 15-47\r'),
(272, '  Cody Steven Rave Gutierrez ', ' 10022092817 ', 'CARRERA 13 No. 1-42\r'),
(273, '  Angie Julieth Riascos Valenc', ' 11464665336 ', 'CARRERA 33 No. 11-74\r'),
(274, '  Paula Andrea Rojas Peña ', ' 11254866273 ', 'CARRERA 16 No. 2-28\r'),
(275, '  Alisson Dayan Ruiz Vera ', ' 11263723111 ', 'CARRERA 25 No. 1-36\r'),
(276, '  Julieth Milena Valbuena Caño', ' 10996239065 ', 'AVENIDA 34 No. 10-80\r'),
(277, '  Harold Steep Vasquez Urrea ', ' 11408743884 ', 'AVENIDA 3 No. 7-66\r'),
(278, '  Diana Valentina Moron Carvaj', ' 10233262565 ', 'TRANSVERSAL 6 No. 1-5\r'),
(279, '  Lizeth Tatiana Pimentel Roja', ' 11170682337 ', 'CALLE 8 No. 14-80\r'),
(280, '  Juliana Stefania Benito Sala', ' 11458759201 ', 'CARRERA 35 No. 7-78\r'),
(281, '  Luz Celeste Babativa Leon ', ' 10044672486 ', 'DIAGONAL 21 No. 2-22\r'),
(282, '  Luisa Fernanda Torres Reay ', ' 11099090052 ', 'CALLE 34 No. 5-63\r'),
(283, '  Jhon Alejandro Pineda Mercha', ' 11542375065 ', 'CARRERA 12 No. 3-76\r'),
(284, '  Sandra Milena Segura Cordoba', ' 11346653745 ', 'DIAGONAL 15 No. 4-71\r'),
(285, '  Karen Yulieth Mora Angulo ', ' 10292347330 ', 'TRANSVERSAL 6 No. 5-68\r'),
(286, '  Karen Vanessa Cortes Castañe', ' 10667954664 ', 'DIAGONAL 17 No. 1-19\r'),
(287, '  Javier Felipe Casallas Reyes', ' 10232367771 ', 'TRANSVERSAL 10 No. 7-16\r'),
(288, '  Maily Valentina Peñaloza Ort', ' 11123507204 ', 'CALLE 3 No. 4-59\r'),
(289, '  Laura Nicol Moreno  ', ' 11174837049 ', 'CALLE 34 No. 2-71\r'),
(290, '  Sara Nicoll Castro Hernandez', ' 11417750412 ', 'DIAGONAL 16 No. 2-15\r'),
(291, '  Sophia Muñoz Cortes ', ' 11318189607 ', 'CALLE 30 No. 8-45\r'),
(292, '  Manuel Santiago Rodriguez Ro', ' 10380248083 ', 'AVENIDA 3 No. 9-59\r'),
(293, '  Eglines Roxneis Boscan Velaz', ' 11427093118 ', 'CARRERA 7 No. 7-60\r'),
(294, '  David Santiago  Cruz Zapata ', ' 11107824867 ', 'CARRERA 4 No. 4-31\r'),
(295, '  Sofia Bulla Borray  ', ' 10503220888 ', 'CARRERA 34 No. 14-69\r'),
(296, '  Yoryi Jose  Castillo Fontech', ' 10163959494 ', 'AVENIDA 33 No. 3-39\r'),
(297, '  Sofia Alejandra  Gomez Carde', ' 11528225967 ', 'DIAGONAL 22 No. 12-22\r'),
(298, '  Harrison Arley  Charry Bocan', ' 10860098050 ', 'CALLE 30 No. 9-79\r'),
(299, '  Maria Fernanda  Diaz Reyes ', ' 10466292345 ', 'TRANSVERSAL 19 No. 2-76\r'),
(300, '  Yerlis Paola  Feria De La Cr', ' 11254508984 ', 'DIAGONAL 15 No. 12-14\r'),
(301, '  Monica Johanna Garcia Callej', ' 10063222684 ', 'DIAGONAL 3 No. 6-80\r'),
(302, '  Danna Magdyel  Palacio Arias', ' 10239953636 ', 'AVENIDA 17 No. 3-10\r'),
(303, '  Andres Felipe Garzon Triviño', ' 10532786857 ', 'CARRERA 21 No. 12-21\r'),
(304, '  Daniela Alejandra Gomez Ruid', ' 10431298253 ', 'CALLE 17 No. 13-79\r'),
(305, '  Joghann Alejandro  Gonzalez ', ' 10947954144 ', 'CALLE 11 No. 4-14\r'),
(306, '  Yorlenis  Hernandez Lambraño', ' 11531330609 ', 'CALLE 9 No. 11-2\r'),
(307, '  Angel Daniel Ladino Forero ', ' 10486401088 ', 'DIAGONAL 18 No. 13-71\r'),
(308, '  Daislly Brillyd Laverde Baño', ' 10357379728 ', 'DIAGONAL 28 No. 14-20\r'),
(309, '  Lina Tatiana Lopez Triana ', ' 11349907741 ', 'DIAGONAL 13 No. 3-25\r'),
(310, '  Jesus David  Manosalva Flore', ' 11139002088 ', 'DIAGONAL 5 No. 11-10\r'),
(311, '  Ariana Lizeth Mayorga Castro', ' 10941066285 ', 'CALLE 11 No. 1-8\r'),
(312, '  Laura Valentina  Olivares Ve', ' 10621035325 ', 'CALLE 30 No. 4-16\r'),
(313, '  Oscar Fernando Palomino Ospi', ' 10132181511 ', 'TRANSVERSAL 14 No. 15-7\r'),
(314, '  Heidy Valentina Pulido De La', ' 10520170782 ', 'CARRERA 8 No. 1-46\r'),
(315, '  Melany Sofia Rojas Hernandez', ' 11554854952 ', 'CARRERA 26 No. 1-20\r'),
(316, '  Sandra Mileidy  Ocoro Reyes ', ' 10200142347 ', 'DIAGONAL 24 No. 15-73\r'),
(317, '  Leonila  Santos Cuesta ', ' 10967498954 ', 'AVENIDA 20 No. 4-70\r'),
(318, '  Manuel Santiago  Rodríguez R', ' 10103295013 ', 'DIAGONAL 26 No. 2-34\r'),
(319, '  Paula Andrea Sierra Verbel ', ' 10394599674 ', 'DIAGONAL 12 No. 11-40\r'),
(320, '  Laura Alexandra  Sotelo Lanc', ' 10290632577 ', 'CARRERA 29 No. 6-5\r'),
(321, '  Lina Sofia  Tamayo Buitrago ', ' 10081330132 ', 'CARRERA 25 No. 1-10\r'),
(322, '  Karoll Daniela Tequia Forero', ' 10366010198 ', 'CARRERA 3 No. 12-22\r'),
(323, '  Hans Mateo Valle Pitre ', ' 11165391653 ', 'AVENIDA 29 No. 14-80\r'),
(324, '  Liyen Dayana Beltran Perez ', ' 10686783444 ', 'DIAGONAL 20 No. 6-69\r'),
(325, '  Yuliana Maritza Chala Velasq', ' 10518097038 ', 'CALLE 7 No. 1-16\r'),
(326, '  Karol Dayana Correa Oliveros', ' 10324740110 ', 'DIAGONAL 27 No. 6-19\r'),
(327, '  Luisa Valentina Diaz Acosta ', ' 10382002521 ', 'TRANSVERSAL 19 No. 6-77\r'),
(328, '  Maria Garcia Sanabria ', ' 11551672960 ', 'AVENIDA 5 No. 10-37\r'),
(329, '  Sibel Aliched Leal Rico ', ' 11095148759 ', 'TRANSVERSAL 25 No. 11-67\r'),
(330, '  Sara Gisell Lozada Mejia ', ' 10865162135 ', 'TRANSVERSAL 10 No. 9-77\r'),
(331, '  Katerine Valentina Luquez Or', ' 10849214007 ', 'DIAGONAL 4 No. 15-44\r'),
(332, '  Dana Sorangie Marentes Casta', ' 10038821782 ', 'CALLE 17 No. 3-54\r'),
(333, '  Paula Valentina Martinez Cav', ' 11309482520 ', 'CARRERA 16 No. 2-13\r'),
(334, '  Sharon Leonela Medina Zuñiga', ' 10152268463 ', 'CARRERA 9 No. 12-58\r'),
(335, '  Johan Stiven Mendez Rodrigue', ' 10720814949 ', 'CARRERA 34 No. 10-29\r'),
(336, '  Ana Carolina Mesa Cruz ', ' 11462724123 ', 'TRANSVERSAL 12 No. 2-76\r'),
(337, '  Samuel Esteban Montero Romer', ' 11487672776 ', 'DIAGONAL 1 No. 5-29\r'),
(338, '  Angi Isabella Navarro Soto ', ' 11035633051 ', 'CALLE 8 No. 15-32\r'),
(339, '  Nicol Yuliana Ocampo Guiza ', ' 11516317483 ', 'CALLE 14 No. 5-37\r'),
(340, '  Nathalia Ortiz Cadena ', ' 11140033435 ', 'CALLE 21 No. 6-21\r'),
(341, '  Laura Camila Ortiz Gutierrez', ' 10720446383 ', 'TRANSVERSAL 5 No. 14-74\r'),
(342, '  Laura Vanesa Parra Moreno ', ' 11254551509 ', 'CALLE 4 No. 13-41\r'),
(343, '  Sharitk Daniela Piraquive Mo', ' 10876007027 ', 'DIAGONAL 29 No. 4-40\r'),
(344, '  Sharon Sheley Rairan Pulido ', ' 11217833201 ', 'TRANSVERSAL 29 No. 14-36\r'),
(345, '  Gabriel Felipe Rodriguez Bla', ' 10285440229 ', 'CARRERA 10 No. 7-73\r'),
(346, '  Valery Sofia Rojas Chaparro ', ' 11128614568 ', 'AVENIDA 7 No. 14-80\r'),
(347, '  David Santiago Salazar Calde', ' 10302980913 ', 'CALLE 10 No. 4-72\r'),
(348, '  Sara Camila Sierra Rodriguez', ' 10434825637 ', 'CALLE 3 No. 13-55\r'),
(349, '  Dahilys Torres Jimenez ', ' 10453542881 ', 'CALLE 13 No. 13-53\r'),
(350, '  Luisa Fernanda Tovar Ronchaq', ' 10722322523 ', 'TRANSVERSAL 32 No. 15-66\r'),
(351, '  Jesica Natalia Ubaque Rodrig', ' 11110533279 ', 'CALLE 7 No. 5-25\r'),
(352, '  Sharick Natalia Vargas Peña ', ' 10124453588 ', 'DIAGONAL 1 No. 15-65\r'),
(353, '  Leydy Valentina Garcia Lopez', ' 10617124308 ', 'DIAGONAL 23 No. 5-8\r'),
(354, '  Diana Catalina Becerra Acero', ' 10161619063 ', 'DIAGONAL 1 No. 8-22\r'),
(355, '  Yuris Yulieth Argumedo Solan', ' 10048166276 ', 'CARRERA 13 No. 15-43\r'),
(356, '  Laura Mireya Velandia Rojas ', ' 10883590705 ', 'CARRERA 26 No. 1-29\r'),
(357, '  Andrea Carolina Gonzalez Her', ' 11107456205 ', 'TRANSVERSAL 31 No. 4-23\r'),
(358, '  Leydy Milena Baquero Vargas ', ' 10629724919 ', 'CALLE 26 No. 6-28\r'),
(359, '  Yessika Andrea Rodriguez Roj', ' 10495885555 ', 'CALLE 18 No. 10-79\r'),
(360, '  Nicoll Gabriela Barrera Mont', ' 11460294641 ', 'CALLE 29 No. 6-44\r'),
(361, '  Evelin Eliana Capador Parra ', ' 11295694404 ', 'AVENIDA 20 No. 10-75\r'),
(362, '  Yuly Asbleidi Tique Leyton ', ' 10732284661 ', 'DIAGONAL 12 No. 5-11\r'),
(363, '  Danna Carolina Hernandez Qui', ' 10793622894 ', 'CARRERA 33 No. 12-77\r'),
(364, '  Lina Maryury Jaraba Florez ', ' 10578894606 ', 'DIAGONAL 5 No. 6-31\r'),
(365, '  Daniela Marcela Peña Castro ', ' 10598335019 ', 'DIAGONAL 6 No. 15-23\r'),
(366, '  Angie Estefania Garnica Zamb', ' 10223531773 ', 'CARRERA 35 No. 2-55\r'),
(367, '  Sandra Milena Ramos Riascos ', ' 10310570688 ', 'DIAGONAL 8 No. 1-46\r'),
(368, '  Luz Andrea Gonzalez Linares ', ' 10252691480 ', 'AVENIDA 31 No. 2-10\r'),
(369, '  Yenny Johanna Mape Peña ', ' 11158280761 ', 'DIAGONAL 2 No. 14-74\r'),
(370, '  Edilson Cedeño Yate ', ' 10517103855 ', 'CARRERA 5 No. 8-56\r'),
(371, '  Giovanni Andres Cabrera Sarm', ' 10944214460 ', 'TRANSVERSAL 5 No. 13-9\r'),
(372, '  Yorgelis Paola Castro Chirin', ' 11276201266 ', 'DIAGONAL 5 No. 8-59\r'),
(373, '  Maria Alejandra Duque Hernan', ' 10495912507 ', 'TRANSVERSAL 33 No. 7-34\r'),
(374, '  Yaira Mariana Echavez Vargas', ' 11178520750 ', 'CARRERA 14 No. 3-75\r'),
(375, '  Laura Sofia Quintero Quiroga', ' 10264802493 ', 'CALLE 11 No. 6-51\r'),
(376, '  Nicoll Lisanyell Cruz Pinzon', ' 10160459109 ', 'CALLE 18 No. 1-55\r'),
(377, '  Angie Katherine Rodriguez Ne', ' 11481748009 ', 'DIAGONAL 27 No. 5-54\r'),
(378, '  Lincotn Emerson Borja Martin', ' 11052149153 ', 'AVENIDA 17 No. 8-14\r'),
(379, '  Marlon Estaban Melo Parra ', ' 10061715731 ', 'AVENIDA 1 No. 11-28\r'),
(380, '  Linsay Dayana Morocho Palmit', ' 10969863697 ', 'CALLE 34 No. 4-33\r'),
(381, '  Juan Jose Rojas Leon ', ' 10547827748 ', 'AVENIDA 33 No. 4-10\r'),
(382, '  Martha Alicia Mora Rodriguez', ' 10557705123 ', 'CALLE 25 No. 1-39\r'),
(383, '  Rosalba Molina Arias ', ' 10847454711 ', 'AVENIDA 31 No. 8-24\r'),
(384, '  Yuri Stefania Pardo Lopez ', ' 10239242501 ', 'TRANSVERSAL 4 No. 12-32\r'),
(385, '  Leliant Stefany Amaya Guzman', ' 11053990307 ', 'CALLE 34 No. 15-11\r'),
(386, '  Julian David Segura Bejarano', ' 10834108952 ', 'AVENIDA 5 No. 4-34\r'),
(387, '  Andrea Johana Gutierrez Parr', ' 11250816104 ', 'CALLE 2 No. 5-5\r'),
(388, '  David Fernando Velasquez Rom', ' 11149331668 ', 'DIAGONAL 29 No. 5-73\r'),
(389, '  Sandra Milena Avila Villalob', ' 11354286036 ', 'DIAGONAL 29 No. 11-9\r'),
(390, '  Laura Jimena Sanchez Bobadil', ' 10439571723 ', 'TRANSVERSAL 18 No. 5-17\r'),
(391, '  Leidy Liliana Sierra Avellan', ' 10890501492 ', 'DIAGONAL 13 No. 9-59\r'),
(392, '  Edward Camilo Peña Carmona ', ' 11238457000 ', 'CALLE 29 No. 3-42\r'),
(393, '  Sandy Dayana Huertas Molina ', ' 10675020103 ', 'AVENIDA 19 No. 3-38\r'),
(394, '  Dancy Geraldin Huertas Molin', ' 10534505984 ', 'TRANSVERSAL 7 No. 2-72\r'),
(395, '  Yurleidy Muñeton Molina ', ' 10841888804 ', 'DIAGONAL 18 No. 6-43\r'),
(396, '  Luisa Fernanda Escarraga Bar', ' 10377059074 ', 'CARRERA 25 No. 13-42\r'),
(397, '  Yuli Andrea Molina Forero ', ' 10857802048 ', 'CARRERA 3 No. 5-11\r'),
(398, '  Lizbeth Carolina Linares Mar', ' 10785646609 ', 'DIAGONAL 1 No. 7-15\r'),
(399, '  Eddy Santiago Bustos Sucerqu', ' 10568408763 ', 'AVENIDA 31 No. 11-72\r'),
(400, '  Maria Paula Alza Alape ', ' 10151494504 ', 'TRANSVERSAL 14 No. 12-62\r'),
(401, '  Sofia Wilches Bustos ', ' 10245122814 ', 'AVENIDA 29 No. 4-72\r'),
(402, '  Juliana Barragan Garzon ', ' 10493959075 ', 'CALLE 21 No. 3-6\r'),
(403, '  Valentina Jimenez Peña ', ' 11238719666 ', 'AVENIDA 21 No. 15-52\r'),
(404, '  Katherin Johanna Baez Urette', ' 10394450042 ', 'AVENIDA 15 No. 15-43\r'),
(405, '  Camilo Diaz Fiquitiva ', ' 10612824718 ', 'AVENIDA 15 No. 1-18\r'),
(406, '  Sara Yiceth Rojas Sanchez ', ' 11212105996 ', 'DIAGONAL 29 No. 13-13\r'),
(407, '  Sharon Nicoll Naranjo Garcia', ' 10878509115 ', 'DIAGONAL 28 No. 7-80\r'),
(408, '  Joseph Alexander Moscoso Tri', ' 10509893551 ', 'DIAGONAL 10 No. 1-2\r'),
(409, '  Juan Andres Gil Rodriguez ', ' 10681682459 ', 'TRANSVERSAL 12 No. 10-37\r'),
(410, '  Arlenys Jeniree Barrios Arev', ' 10455054484 ', 'TRANSVERSAL 21 No. 3-4\r'),
(411, '   Cristian Javier Polo Moreno', ' 11268080755 ', 'CALLE 33 No. 8-23\r'),
(412, '  Keilen Susana Morelo Caro ', ' 10737941378 ', 'AVENIDA 24 No. 4-71\r'),
(413, '  Diego Edilson Amaya Hernande', ' 11122704838 ', 'AVENIDA 24 No. 8-38\r'),
(414, '  Jaider Steep Velasquez Forer', ' 11469391373 ', 'CARRERA 4 No. 5-5\r'),
(415, '  Ana Maria Sanabria Uribe ', ' 11044693884 ', 'DIAGONAL 15 No. 5-69\r'),
(416, '  Alisson Brillyth Charry Mesa', ' 10914700910 ', 'DIAGONAL 24 No. 15-73\r'),
(417, '  Tania Alejandra Reyes Moreno', ' 11056257396 ', 'TRANSVERSAL 27 No. 1-23\r'),
(418, '  Estefania Hernandez Abril ', ' 11007143554 ', 'CALLE 21 No. 3-14\r'),
(419, '  Angelica Marcela Lesmes Rodr', ' 10060224690 ', 'CALLE 12 No. 14-64\r'),
(420, '  Heidy Tatiana Diaz Reyes ', ' 10295334187 ', 'DIAGONAL 35 No. 13-55\r'),
(421, '  Eris Maria Leon Marquez ', ' 10564350448 ', 'AVENIDA 6 No. 11-60\r'),
(422, '  Gabriela Esther Lobo Orozco ', ' 10643350980 ', 'TRANSVERSAL 34 No. 4-23\r'),
(423, '  Laura Dayani Escalante Marti', ' 10877357628 ', 'TRANSVERSAL 15 No. 5-59\r'),
(424, '  Luz Andrea Gonzalez Linares ', ' 11043973275 ', 'DIAGONAL 23 No. 3-37\r'),
(425, '  Yenny Johanna Mape Peña ', ' 10175966381 ', 'AVENIDA 6 No. 1-1\r'),
(426, '  Edilson Cedeño Yate ', ' 10208011241 ', 'CARRERA 19 No. 8-46\r'),
(427, '  Giovanni Andres Cabrera Sarm', ' 11007609417 ', 'AVENIDA 25 No. 9-71\r'),
(428, '  Yorgelis Paola Castro Chirin', ' 10566331674 ', 'AVENIDA 29 No. 7-43\r'),
(429, '  Maria Alejandra Duque Hernan', ' 10906405676 ', 'CARRERA 6 No. 5-39\r'),
(430, '  Yaira Mariana Echavez Vargas', ' 10668470610 ', 'AVENIDA 25 No. 4-11\r'),
(431, '  Laura Sofia Quintero Quiroga', ' 11282935471 ', 'CARRERA 18 No. 7-51\r'),
(432, '  Nicoll Lisanyell Cruz Pinzon', ' 10978696220 ', 'CALLE 27 No. 13-29\r'),
(433, '  Angie Katherine Rodriguez Ne', ' 10705716613 ', 'AVENIDA 35 No. 8-34\r'),
(434, '  Lincotn Emerson Borja Martin', ' 10384206820 ', 'DIAGONAL 26 No. 12-22\r'),
(435, '  Marlon Estaban Melo Parra ', ' 11476070522 ', 'DIAGONAL 23 No. 11-4\r'),
(436, '  Linsay Dayana Morocho Palmit', ' 11169134933 ', 'TRANSVERSAL 13 No. 8-54\r');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_detalle_factura`
--

CREATE TABLE `tb_detalle_factura` (
  `id_detalle` int(11) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `id_venta` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_detalle_factura`
--

INSERT INTO `tb_detalle_factura` (`id_detalle`, `cantidad`, `subtotal`, `id_venta`, `id_producto`) VALUES
(1, 2, 5000.00, 1, 1),
(2, 3, 7000.00, 2, 2),
(3, 2, 6000.00, 3, 3),
(4, 4, 10000.00, 4, 4),
(5, 1, 5000.00, 5, 5),
(6, 3, 9000.00, 6, 6),
(7, 2, 8000.00, 7, 7),
(8, 5, 12000.00, 8, 8),
(9, 2, 7000.00, 9, 9),
(10, 3, 8500.00, 10, 10),
(11, 4, 9000.00, 11, 11),
(12, 2, 11000.00, 12, 12),
(13, 1, 6000.00, 13, 13),
(14, 3, 9500.00, 14, 14),
(15, 2, 7500.00, 15, 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_factura`
--

CREATE TABLE `tb_factura` (
  `id_venta` int(11) NOT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_tienda` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_factura`
--

INSERT INTO `tb_factura` (`id_venta`, `total`, `fecha_venta`, `id_cliente`, `id_tienda`) VALUES
(1, 15000.00, '2026-11-01', 1, 1),
(2, 22000.00, '2026-11-02', 2, 2),
(3, 18500.00, '2026-11-03', 3, 3),
(4, 30000.00, '2026-11-04', 4, 4),
(5, 12500.00, '2026-11-05', 5, 5),
(6, 27000.00, '2026-11-06', 6, 6),
(7, 19500.00, '2026-11-07', 7, 7),
(8, 35000.00, '2026-11-08', 8, 8),
(9, 16000.00, '2026-11-09', 9, 9),
(10, 24500.00, '2026-11-10', 10, 10),
(11, 18000.00, '2026-11-11', 11, 11),
(12, 32000.00, '2026-11-12', 12, 12),
(13, 14000.00, '2026-11-13', 13, 13),
(14, 28000.00, '2026-11-14', 14, 14),
(15, 21000.00, '2026-11-15', 15, 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_producto`
--

CREATE TABLE `tb_producto` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(30) DEFAULT NULL,
  `categoria` varchar(30) DEFAULT NULL,
  `cantidad_producto` int(11) DEFAULT NULL,
  `id_tienda` int(11) DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_producto`
--

INSERT INTO `tb_producto` (`id_producto`, `nombre`, `categoria`, `cantidad_producto`, `id_tienda`, `id_proveedor`) VALUES
(1, 'Leche', 'Lacteos', 50, 1, 1),
(2, 'Yogur', 'Lacteos', 40, 2, 2),
(3, 'Gaseosa', 'Bebidas', 60, 3, 3),
(4, 'Agua', 'Bebidas', 80, 4, 4),
(5, 'Pasta', 'Granos', 45, 5, 5),
(6, 'Chocolate', 'Dulces', 35, 6, 6),
(7, 'Papel higienico', 'Aseo', 70, 7, 7),
(8, 'Pan tajado', 'Panaderia', 30, 8, 8),
(9, 'Papas fritas', 'Snacks', 55, 9, 9),
(10, 'Ponque', 'Panaderia', 25, 10, 10),
(11, 'Arroz', 'Granos', 90, 11, 11),
(12, 'Salsa tomate', 'Salsas', 40, 12, 12),
(13, 'Huevos', 'Alimentos', 100, 13, 13),
(14, 'Mayonesa', 'Salsas', 30, 14, 14),
(15, 'Azucar', 'Granos', 65, 15, 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_proveedor`
--

CREATE TABLE `tb_proveedor` (
  `id_proveedor` int(11) NOT NULL,
  `nombre` varchar(30) DEFAULT NULL,
  `direccion` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_proveedor`
--

INSERT INTO `tb_proveedor` (`id_proveedor`, `nombre`, `direccion`) VALUES
(1, 'Alpina', 'Bogota'),
(2, 'Colanta', 'Medellin'),
(3, 'Postobon', 'Bogota'),
(4, 'Coca Cola', 'Bogota'),
(5, 'Doria', 'Mosquera'),
(6, 'Nestle', 'Bogota'),
(7, 'Familia', 'Medellin'),
(8, 'Bimbo', 'Bogota'),
(9, 'Frito Lay', 'Funza'),
(10, 'Ramo', 'Bogota'),
(11, 'Arroz Diana', 'Espinal'),
(12, 'Fruco', 'Bogota'),
(13, 'Acondesa', 'Barranquilla'),
(14, 'La Constancia', 'Bogota'),
(15, 'Incauca', 'Cali');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_tienda`
--

CREATE TABLE `tb_tienda` (
  `id_tienda` int(11) NOT NULL,
  `nombre` varchar(30) DEFAULT NULL,
  `direccion` varchar(50) DEFAULT NULL,
  `horario` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_tienda`
--

INSERT INTO `tb_tienda` (`id_tienda`, `nombre`, `direccion`, `horario`) VALUES
(1, 'Tienda El Ahorro', 'Calle 10 # 15-20', '7AM-9PM'),
(2, 'La Esquina', 'Carrera 5 # 20-10', '6AM-10PM'),
(3, 'Super Central', 'Calle 15 # 8-30', '8AM-8PM'),
(4, 'San Jose', 'Carrera 10 # 12-15', '7AM-9PM'),
(5, 'Buen Precio', 'Calle 20 # 10-25', '6AM-9PM'),
(6, 'Tienda Familiar', 'Carrera 8 # 14-18', '7AM-10PM'),
(7, 'Abarrotes Maria', 'Calle 12 # 9-40', '6AM-8PM'),
(8, 'La Canasta', 'Carrera 15 # 18-20', '7AM-9PM'),
(9, 'Tienda El Sol', 'Calle 18 # 11-30', '8AM-9PM'),
(10, 'Mercado Express', 'Carrera 7 # 16-22', '6AM-10PM'),
(11, 'Tienda Popular', 'Calle 25 # 13-10', '7AM-8PM'),
(12, 'El Descuento', 'Carrera 12 # 19-15', '6AM-9PM'),
(13, 'Abarrotes Luna', 'Calle 30 # 5-20', '7AM-10PM'),
(14, 'Tienda Primavera', 'Carrera 9 # 21-14', '8AM-9PM'),
(15, 'El Granero', 'Calle 22 # 17-12', '6AM-8PM');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `id_venta` int(11) NOT NULL,
  `fecha_ven` date DEFAULT NULL,
  `total_ven` decimal(50,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `provedor`
--
ALTER TABLE `provedor`
  ADD PRIMARY KEY (`id_provedor`);

--
-- Indices de la tabla `tb_cliente`
--
ALTER TABLE `tb_cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `tb_detalle_factura`
--
ALTER TABLE `tb_detalle_factura`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `fk_factura_detalle` (`id_venta`),
  ADD KEY `fk_producto_detalle` (`id_producto`);

--
-- Indices de la tabla `tb_factura`
--
ALTER TABLE `tb_factura`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `fk_cliente_factura` (`id_cliente`),
  ADD KEY `fk_tienda_factura` (`id_tienda`);

--
-- Indices de la tabla `tb_producto`
--
ALTER TABLE `tb_producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `fk_tienda_producto` (`id_tienda`),
  ADD KEY `fk_proveedor_producto` (`id_proveedor`);

--
-- Indices de la tabla `tb_proveedor`
--
ALTER TABLE `tb_proveedor`
  ADD PRIMARY KEY (`id_proveedor`);

--
-- Indices de la tabla `tb_tienda`
--
ALTER TABLE `tb_tienda`
  ADD PRIMARY KEY (`id_tienda`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`id_venta`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `tb_detalle_factura`
--
ALTER TABLE `tb_detalle_factura`
  ADD CONSTRAINT `fk_factura_detalle` FOREIGN KEY (`id_venta`) REFERENCES `tb_factura` (`id_venta`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_producto_detalle` FOREIGN KEY (`id_producto`) REFERENCES `tb_producto` (`id_producto`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `tb_factura`
--
ALTER TABLE `tb_factura`
  ADD CONSTRAINT `fk_cliente_factura` FOREIGN KEY (`id_cliente`) REFERENCES `tb_cliente` (`id_cliente`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tienda_factura` FOREIGN KEY (`id_tienda`) REFERENCES `tb_tienda` (`id_tienda`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `tb_producto`
--
ALTER TABLE `tb_producto`
  ADD CONSTRAINT `fk_proveedor_producto` FOREIGN KEY (`id_proveedor`) REFERENCES `tb_proveedor` (`id_proveedor`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tienda_producto` FOREIGN KEY (`id_tienda`) REFERENCES `tb_tienda` (`id_tienda`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
