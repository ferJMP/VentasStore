-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: sql212.infinityfree.com
-- Tiempo de generación: 30-10-2026 a las 20:27:28
-- Versión del servidor: 11.4.13-MariaDB
-- Versión de PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `if0_43114487_storetienda`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `idcliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`idcliente`, `nombre`, `telefono`, `direccion`, `status`) VALUES
(1, 'Cliente A', '999999999', 'Santa Rosa', 1),
(2, 'Cliente B', '989898989', 'Santa Rosa', 1),
(3, 'Cliente C', '799797979', 'Santa Rosa', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `fecha` date NOT NULL,
  `id_proveedor` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `estado` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `configuracion`
--

CREATE TABLE `configuracion` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `direccion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

--
-- Volcado de datos para la tabla `configuracion`
--

INSERT INTO `configuracion` (`id`, `nombre`, `telefono`, `email`, `direccion`) VALUES
(1, 'Tienda ', '910851753', 'fernando@gmail.com', 'Lima');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_compras`
--

CREATE TABLE `detalle_compras` (
  `id` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cantidad` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `id_compra` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_permisos`
--

CREATE TABLE `detalle_permisos` (
  `id` int(11) NOT NULL,
  `id_permiso` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_permisos`
--

INSERT INTO `detalle_permisos` (`id`, `id_permiso`, `id_usuario`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 4, 1),
(5, 5, 1),
(6, 6, 1),
(7, 7, 1),
(8, 8, 1),
(9, 9, 1),
(10, 1, 3),
(11, 2, 3),
(12, 3, 3),
(13, 4, 3),
(14, 5, 3),
(15, 6, 3),
(16, 7, 3),
(17, 8, 3),
(18, 9, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas`
--

CREATE TABLE `detalle_ventas` (
  `id` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id`, `nombre`) VALUES
(1, 'Configuracion'),
(2, 'Usuarios'),
(3, 'Clientes'),
(4, 'Productos'),
(5, 'Ventas'),
(6, 'Nueva venta'),
(7, 'Compras'),
(8, 'Nueva compra'),
(9, 'Proveedores');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `codproducto` int(11) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `existencia` int(11) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`codproducto`, `codigo`, `descripcion`, `precio`, `existencia`, `status`) VALUES
(1, '01-AB', 'Arroz Faraon 1kg', '4.80', 1000, 1),
(2, '02-AB', 'Arroz Campo norte 1kg', '4.80', 1000, 1),
(3, '03-AB', 'Arroz Dona Cleo 1kg', '4.80', 1000, 1),
(4, '04-AB', 'Arroz Chalan 1kg', '4.80', 1000, 1),
(5, '05-AB', 'Arroz Tonderito 1kg', '4.50', 1000, 1),
(6, '06-AB', 'Arroz Pacasmayo 1kg', '4.50', 1000, 1),
(7, '07-AB', 'Arroz Valentina 1kg', '4.50', 100, 1),
(8, '08-AB', 'Arroz El rey 1 kg', '4.50', 1000, 1),
(9, '09-AB', 'Arroz Caserita 1kg', '3.50', 1000, 1),
(10, '10-AB', 'Arroz Jairito 1kg', '3.00', 1000, 1),
(11, '11-AB', 'Arrocillo 1kg', '2.50', 1000, 1),
(12, '12-AB', 'Azucar 1kg', '4.00', 1000, 1),
(13, '13 -AB', 'Arroz Saman 1kg', '4.80', 1000, 1),
(14, '14-AB', 'Huevo 1kg', '7.00', 1000, 1),
(15, '15-AC', 'Harina suelta 1kg', '3.50', 1000, 1),
(16, '16-AC', 'Avena Suelta 1kg', '6.00', 1000, 1),
(17, '17-AB', 'Azucar blanca 1kg', '3.50', 100, 1),
(18, '18-AC', 'Chuno 1 kg', '7.50', 1000, 1),
(19, '19-AC', 'Lenteja normal 1kg', '6.00', 1000, 1),
(20, '20-AC', 'Lentena BB 1kg', '5.00', 1000, 1),
(21, '21-AC', 'Alverjita Partida 1kg', '6.00', 1000, 1),
(22, '22-AC', 'Frejol amarillo 1kg', '8.00', 1000, 1),
(23, '23-AC', 'Frejol castilla 1kg', '6.00', 1000, 1),
(24, '24-AC', 'Frejol panamito 1kg', '7.50', 1000, 1),
(25, '25-AC', 'Garbanzo 1kg', '7.50', 1000, 1),
(26, '26-AC', 'Pallar 1kg', '7.50', 1000, 1),
(27, '27-AC', ' Ojuelas 1kg', '6.00', 1000, 1),
(28, '28-AC', 'Popcorn 1kg', '6.50', 1000, 1),
(29, '29-AC', 'Maiz cancha 1kg', '6.50', 1000, 1),
(30, '30-AC', 'Moron Entero 1kg', '6.00', 1000, 1),
(31, '31-AC', 'Moron partido 1kg', '6.00', 1000, 1),
(32, '32-AC', 'Quinua 1kg', '13.00', 1000, 1),
(33, '33-AC', 'Habas Partida 1kg', '8.50', 1000, 1),
(34, '34-AC', 'Semola 1kg', '6.00', 1000, 1),
(35, '35-AC', 'Ponche Habas 1kg', '8.50', 1000, 1),
(36, '36-AC', 'Siete semillas 1kg', '6.00', 1000, 1),
(37, '37-AC', 'Maca 1kg', '6.00', 1000, 1),
(38, '38-AC', 'Soya molida 1kg', '6.00', 1000, 1),
(39, '39-AC', 'Soya entera 1kg', '7.50', 1000, 1),
(40, '40-AC', 'Linaza 1kg', '18.00', 1000, 1),
(41, '41-AC', 'Papa seca 1kg', '7.50', 1000, 1),
(42, '42-AC', 'Cebada 1kg', '5.00', 1000, 1),
(43, '43-AC', 'Trigo resbalado 1kg', '5.50', 1000, 1),
(44, '44-AC', 'Trigo amarillo 1kg', '5.50', 1000, 1),
(45, '45-AC', 'Mote 1kg', '7.50', 1000, 1),
(46, '46-AC', 'Harina Pescado 1kg', '5.00', 1000, 1),
(47, '47-AC', 'Moron Tostado 1kg', '6.00', 1000, 1),
(48, '48-AC', 'Gelatina 1kg', '8.50', 1000, 1),
(49, '49-AC', 'Crema Alverja 1kg', '6.00', 1000, 1),
(50, '50-AC', 'Canela suelta 1kg', '100.00', 100, 1),
(51, '51-AC', 'CanelaClavo chico', '0.50', 1000, 1),
(52, '52-AC', 'CanelaClavo grande', '1.00', 1000, 1),
(53, '53-AC', 'OreganoSeco chico', '0.50', 1000, 1),
(54, '54-AC', 'OreganoSeco grande', '1.00', 1000, 1),
(55, '55-AC', 'EmolienteChico', '0.50', 1000, 1),
(56, '56-AC', 'EmolienteGrande', '1.00', 1000, 1),
(57, '57-AC', 'HongosLaurel chico', '0.50', 1000, 1),
(58, '58-AC', 'HongosLaurel grande', '1.00', 1000, 1),
(59, '59-AC', 'Pecanas/Pasas', '1.00', 1000, 1),
(60, '60-AC', 'BicarbonatoLevadura', '0.50', 1000, 1),
(61, '61-AC', 'PimientaComino', '1.00', 1000, 1),
(62, '62-AC', 'Anis/CanelaMolida', '0.50', 1000, 1),
(63, '63-AC', 'Pimienta/Estrella', '1.00', 1000, 1),
(64, '64-AC', 'Oregano/clavo suelto', '1.00', 1000, 1),
(65, '65-AC', 'Camaron/Almendra', '1.00', 1000, 1),
(66, '66-AD', 'Maggi gallina/carne', '0.80', 1000, 1),
(67, '67-AD', 'Ajinomen ', '2.00', 1000, 1),
(68, '68-AD', 'Ajinomen vaso', '3.00', 1000, 1),
(69, '69-AD', 'Galleta gourmet', '3.60', 1000, 1),
(70, '70-AD', 'Ajinomix apanador', '2.50', 1000, 1),
(71, '71-AD', 'Maizena duryea', '2.50', 1000, 1),
(72, '72-AD', 'Sillao kiko 85ml', '1.20', 1000, 1),
(73, '73-AD', 'Sillao kiko 160ml', '1.50', 1000, 1),
(74, '74-AD', 'Vinagre blanco/tinto', '1.20', 1000, 1),
(75, '75-AD', 'Vinagre Florida', '3.50', 1000, 1),
(76, '76-AD', 'Ajinosillao', '2.00', 1000, 1),
(77, '77-AD', 'Vainilla unsha', '1.80', 1000, 1),
(78, '78-AD', 'Herbi cajita', '1.50', 1000, 1),
(79, '79-AD', 'Fosforo pack', '2.50', 1000, 1),
(80, '80-AD', 'Fosforo unidad', '0.30', 1000, 1),
(81, '81-AD', 'Mazamorra unsha', '3.00', 1000, 1),
(82, '82-AD', 'Mazamorra Universal', '3.00', 1000, 1),
(83, '83-AD', 'Cafetal 80gr', '5.00', 1000, 1),
(84, '84-AD', 'Mermelada gloria', '2.00', 1000, 1),
(85, '85-AD', 'Sol del Cuzco ', '2.80', 1000, 1),
(86, '86-AD', 'Real Cuzco', '1.80', 1000, 1),
(87, '87-AD', 'Cocoa 10gr', '0.80', 1000, 1),
(88, '88-AD', 'Cocoa 20gr', '1.50', 1000, 1),
(89, '89-AD', 'Cuzco instantaneo', '1.00', 1000, 1),
(90, '90-AD', 'Dona gusta', '0.40', 2000, 1),
(91, '91-AD', 'Dona gusta x3', '1.00', 2000, 1),
(92, '92-AD', 'Mayonesa/Tari 8gr', '0.50', 2000, 1),
(93, '93-AD', 'KÃ©tchup/Mostaza 8gr', '0.30', 2000, 1),
(94, '94-AD', 'Gelatina universal', '4.00', 1000, 1),
(95, '95-AD', 'Panquita ', '1.00', 1000, 1),
(96, '96-AD', 'Sibarita 9.5 gr', '0.50', 2000, 1),
(97, '97-AD', 'Sibarita 32,4 gr', '0.80', 2000, 1),
(98, '98-AD', 'Palillo 9.5 gr', '0.50', 2000, 1),
(99, '99-AD', 'Palillo 32,4 gr', '1.00', 2000, 1),
(100, '100-AD', 'Tuco 8.4 gr', '0.60', 2000, 1),
(101, '101-AD', 'Tuco 32,4 gr', '1.00', 2000, 1),
(102, '102-AD', 'Ablanda/Deliarroz/Chifa', '0.50', 1000, 1),
(103, '103-AD', 'Harina Molitalia', '1.20', 2000, 1),
(104, '104-AD', 'Harina favorita', '1.20', 1000, 1),
(105, '105-AD', 'Flan universal', '4.00', 1000, 1),
(106, '106-AD', 'Babysec G', '1.00', 2000, 1),
(107, '107-AD', 'Babysec XG', '1.20', 1000, 1),
(108, '108-AD', 'Babysec XXG', '1.30', 1000, 1),
(109, '109-AD', 'Kirma 7gr', '1.20', 1000, 1),
(110, '110-AD', 'Nescafe 7gr', '1.50', 1000, 1),
(111, '111-AD', 'Nescafe 14gr', '2.00', 1000, 1),
(112, '112-AD', 'Milo 16gr', '1.20', 1000, 1),
(113, '113-AD', 'Milo 48gr', '3.00', 1000, 1),
(114, '114-AD', 'Eco ', '1.00', 1000, 1),
(115, '115-AD', 'Nesquik ', '1.00', 1000, 1),
(116, '116-AD', 'Altomayo 7gr', '1.50', 1000, 1),
(117, '117-AD', 'Altomayo 14gr', '2.80', 1000, 1),
(118, '118-AD', 'Zuko', '1.20', 1000, 1),
(119, '119-AD', 'Colapiz', '2.50', 1000, 1),
(120, '120-AD', 'Polvo Hornear', '1.50', 1000, 1),
(121, '121-AD', '7 semillas sobre', '2.80', 1000, 1),
(122, '122-AD', 'Harina Habas sobre', '3.50', 1000, 1),
(123, '123-AD', 'Quinua Kids sobre', '3.50', 1000, 1),
(124, '124-AD', '3 Ositos clasico', '1.20', 1000, 1),
(125, '125-AD', 'Kuaker abuelo', '1.20', 1000, 1),
(126, '126-AD', 'Maca Avena', '2.00', 1000, 1),
(127, '127-AD', 'Quinua Avena', '2.00', 1000, 1),
(128, '128-AD', '3 ositos chocolate', '2.50', 1000, 1),
(129, '129-AD', 'Pomarola', '1.60', 1000, 1),
(130, '130-AD', 'Lopesa oregano', '0.50', 2000, 1),
(131, '131-AD', 'Lopesa PimientaComino', '0.50', 2000, 1),
(132, '132-AD', 'Cafetal 9gr', '1.00', 2000, 1),
(133, '133-AD', 'Cafetal gourmet', '2.00', 2000, 1),
(134, '134-AD', 'Ajinomoto 16gr', '0.50', 2000, 1),
(135, '135-AD', 'Ajinomoto 34gr', '1.00', 2000, 1),
(136, '136-AD', 'Ajinomoto 53gr', '1.50', 2000, 1),
(137, '137-AD', 'Mayonesa 50gr', '2.00', 2000, 1),
(138, '138-AD', 'Mayonesa 95gr', '3.50', 2000, 1),
(139, '139-AD', 'Tari 85gr', '3.50', 2000, 1),
(140, '140-AD', 'Uchucuta 85gr', '3.50', 2000, 1),
(141, '141-AD', 'Mostaza 100gr', '3.50', 2000, 1),
(142, '142-AD', 'Ketchup 100gr', '3.50', 2000, 1),
(143, '143-AD', 'Mayonesa 235gr', '7.50', 2000, 1),
(144, '144-AD', 'Mayonesa 475gr', '12.50', 1000, 1),
(145, '145-AD', 'Salsa DonVictorio', '4.00', 1000, 1),
(146, '146-AD', 'Huancaina 85gr', '3.50', 1000, 1),
(147, '147-AD', 'Mermelada fanny', '1.80', 1000, 1),
(148, '148-AD', 'HogDog 3 unidades', '1.50', 2000, 1),
(149, '149-AD', 'HogDog 6 unidades', '3.00', 1000, 1),
(150, '150-AD', 'Jamonada', '1.50', 1000, 1),
(151, '151-AD', 'Semola molitalia', '1.80', 2000, 1),
(152, '152-AE', 'Paracas Black x4', '7.50', 3000, 1),
(153, '153-AE', 'Paracas Celeste x4', '4.00', 1000, 1),
(154, '154-AE', 'Paracas clasico', '1.50', 2000, 1),
(155, '155-AE', 'Paracas unidad', '1.00', 2000, 1),
(156, '156-AE', 'Paracas Rojo x2', '2.00', 2000, 1),
(157, '157-AE', 'Petalo x4 ', '6.00', 2000, 1),
(158, '158-AE', 'Petalo x2 ', '1.50', 2000, 1),
(159, '159-AE', 'Elite XL', '7.50', 2000, 1),
(160, '160-AE', 'Noble Plus x4 ', '5.00', 2000, 1),
(161, '161-AE', 'Noble x2 ', '2.00', 2000, 1),
(162, '162-AE', 'Suave Verde x4', '4.00', 2000, 1),
(163, '163-AE', 'Suave naranja x2', '2.00', 2000, 1),
(164, '164-AE', 'Super x4', '4.00', 2000, 1),
(165, '165.AE', 'Super x2', '2.00', 2000, 1),
(166, '166-AE', 'Nova Toalla', '2.50', 2000, 1),
(167, '167-AE', 'Paracas multiusos ', '7.50', 2000, 1),
(168, '168-AE', 'Paracas toalla ', '2.50', 2000, 1),
(169, '169-AE', 'Papel llanta', '4.00', 2000, 1),
(170, '170-AF', 'Primor Premium ', '10.50', 2000, 1),
(171, '171-AF', 'Cocinero 900ml', '9.00', 2000, 1),
(172, '172-AF', 'Beltran 1LT', '8.50', 2000, 1),
(173, '173-AF', 'Cocina Riko 1LT', '7.50', 2000, 1),
(174, '174-AF', 'Aceite Economico', '6.50', 2000, 1),
(175, '175-AF', 'Aceite 1/2 LT', '4.50', 2000, 1),
(176, '176-AF', 'Aceite chico', '2.00', 2000, 1),
(177, '177-AF', 'Florida Filete atun', '6.00', 3000, 1),
(178, '178-AF', 'Florida Trozos atun', '5.50', 3000, 1),
(179, '179-AF', 'Florida Grated atun', '4.50', 3000, 1),
(180, '180-AF', 'Primor Trozos atun', '5.00', 3000, 1),
(181, '181-AF', 'Inca Mar Trocitos', '4.50', 3000, 1),
(182, '182-AF', 'Inca Mar Lomito caballa', '6.00', 3000, 1),
(183, '183-AF', 'Inca Mar Lomito bonito ', '4.80', 3000, 1),
(184, '184-AF', 'Vega Grated atun', '3.50', 3000, 1),
(185, '185-AF', 'RB filete bonito', '3.50', 3000, 1),
(186, '186-AF', 'Portola ', '6.50', 3000, 1),
(187, '187-AF', 'Tool Grated jurel', '6.50', 3000, 1),
(188, '188-AF', 'Gloria Azul 390gr', '4.00', 2000, 1),
(189, '189-AF', 'Zero lacto 390gr', '4.20', 2000, 1),
(190, '190-AF', 'Gloria Light 390gr', '4.20', 2000, 1),
(191, '191-AF', 'Gloria ninos 390gr', '4.20', 2000, 1),
(192, '192-AF', 'Pura Vida 390gr', '3.20', 2000, 1),
(193, '193-AF', 'Bonle Rosado 390gr', '2.50', 2000, 1),
(194, '194-AF', 'Bonle Azul 390gr', '3.00', 2000, 1),
(195, '195-AF', 'Bonle Caja Azul', '3.80', 2000, 1),
(196, '196-AF', 'Bonle rosado 155gr', '1.20', 2000, 1),
(197, '197-AF', 'Pura Vida 165gr', '1.50', 2000, 1),
(198, '198-AF', 'Gloria azul 170gr', '2.20', 2000, 1),
(199, '199-AF', 'Zero lacto 170gr', '2.50', 2000, 1),
(200, '200-AF', 'Gloria ninos 170gr', '2.50', 2000, 1),
(201, '201-AF', 'Gloria light 170gr', '2.50', 2000, 1),
(202, '202-AF', 'Laive sin lactosa', '4.20', 2000, 1),
(203, '203-AF', 'Ideal Cremosita', '4.00', 2000, 1),
(204, '204-AF', 'Gloria UHT', '4.80', 3000, 1),
(205, '205-AF', 'Gloria light UHT', '5.00', 2000, 1),
(206, '206-AF', 'Zero Lacto UHT', '5.00', 2000, 1),
(207, '207-AF', 'Laive UHT', '5.00', 200, 1),
(208, '208-AF', 'Vigor UHT', '4.50', 2000, 1),
(209, '209-AF', 'Nestle Topping 100gr', '3.00', 2000, 1),
(210, '210-AF', 'Nestle 393gr', '6.50', 2000, 1),
(211, '211-AF', 'Nestle Doypack 180ml', '4.30', 2000, 1),
(212, '212-AF', 'Sello de Oro 45gr', '1.50', 200, 1),
(213, '213-AF', 'Sello de Oro 90gr', '2.50', 200, 1),
(214, '214-AF', 'Manty 90gr', '2.50', 200, 1),
(215, '215-AF', 'Mantequilla Gloria Pote', '12.50', 200, 1),
(216, '216-AF', 'Mantequilla Gloria 50gr', '4.00', 200, 1),
(217, '217-AF', 'Mantequilla Gloria 90gr', '6.00', 200, 1),
(218, '218-AF', 'Inca Mar Trozos Atun', '5.00', 2000, 1),
(219, '219-AF', 'Mani Suelto 1kg', '16.00', 200, 1),
(220, '220-AF', 'Yogurt Gloria 945gr', '6.50', 100, 1),
(221, '221-AF', 'Yogurt Gloria 180gr', '2.00', 200, 1),
(222, '222-AF', 'Yogurt Laive', '6.50', 200, 1),
(223, '223-AF', 'Battimix Gloria', '3.50', 200, 1),
(224, '224-AF', 'Yopi', '3.00', 200, 1),
(225, '225-AG', 'Anita Spaguetti 1kg', '5.00', 3000, 1),
(226, '226-AG', 'Anita Spaguetti 1/2kg', '2.50', 2000, 1),
(227, '227-AG', 'Anita Amarillo 1kg', '4.50', 2000, 1),
(228, '228-AG', 'Anita amarillo 1/2kg', '2.30', 2000, 1),
(229, '229-AG', 'Anita Grueso 1kg', '5.00', 2000, 1),
(230, '230-AG', 'Anita Amarillo Grueso 1kg', '4.50', 2000, 1),
(231, '231-AG', 'DonVictorio 1kg', '6.50', 2000, 1),
(232, '232-AG', 'DonVictorio 1/2kg', '3.30', 2000, 1),
(233, '233-AG', 'DonVictorio Grueso 1kg', '6.50', 2000, 1),
(234, '234-AG', 'DonVictorio Grueso 1/2kg', '3.30', 2000, 1),
(235, '235-AG', 'Cielo Spaghetti 1kg', '4.00', 2000, 1),
(236, '236-AG', 'Cielo Spaghetti 1/2kg', '2.00', 2000, 1),
(237, '237-AG', 'Espiga Oro 1kg', '4.00', 2000, 1),
(238, '238-AG', 'Grano Oro 1kg', '4.50', 2000, 1),
(239, '239-AG', 'Grano Oro 1/2kg', '2.30', 2000, 1),
(240, '240-AG', 'Nicolini 1kg', '5.00', 2000, 1),
(241, '241-AG', 'Molitalia Spaghetti 1kg', '6.50', 2000, 1),
(242, '242-AG', 'Molitalia Spaghetti 1/2kg', '3.30', 2000, 1),
(243, '243-AG', 'Anita amarillo grueso 1/2kg', '2.30', 2000, 1),
(244, '244-AG', 'Cabello A. Amarillo ', '1.20', 2000, 1),
(245, '245-AG', 'Cabello A. Rojo', '1.50', 2000, 1),
(246, '246-AG', 'Cabello A. Molitalia', '1.80', 2000, 1),
(247, '247-AG', 'Cabello A. DonVictorio', '1.80', 2000, 1),
(248, '248-AG', 'Aro Spaghetti 1kg', '4.50', 2000, 1),
(249, '249-AG', 'Anita Rojo Sopa 1/4kg', '1.50', 3000, 1),
(250, '250-AG', 'Anita Amarillo Sopa 1/4kg', '1.20', 3000, 1),
(251, '251-AG', 'Cielo Sopa 1/4kg', '1.00', 4000, 1),
(252, '252-AG', 'DonVictotio Sopa 1/4kg', '1.80', 2000, 1),
(253, '253-AG', 'Molitalia Sopa 1/4kg', '1.80', 2000, 1),
(254, '254-AG', 'Nicoloni Sopa 1/4kg', '1.50', 2000, 1),
(255, '255-AC', 'Sal Marina 1kg', '1.80', 3000, 1),
(256, '256-AC', 'Sal Normal 1kg', '1.20', 2000, 1),
(257, '257-AH', 'Downy 700ml', '9.00', 2000, 1),
(258, '258-AH', 'Downy 360ml', '4.50', 1000, 1),
(259, '259-AH', 'Bolivar Plus 800ml', '8.50', 1000, 1),
(260, '260-AH', 'Limpia Todo 900ml', '3.20', 1000, 1),
(261, '261-AH', 'Poett 880ml', '3.90', 1000, 1),
(262, '262-AH', 'Dkasa 900ml', '3.50', 1000, 1),
(263, '263-AH', 'Suavitel 180ml', '2.50', 1000, 1),
(264, '264-AH', 'Marsella Tropical 730gr ', '7.00', 3000, 1),
(265, '265-AH', 'Marsella Lavanda 430gr', '4.50', 2000, 1),
(266, '266-AH', 'Opal Ultra 730gr', '8.00', 3000, 1),
(267, '267-AH', 'Opal Ultra 430gr', '5.50', 2000, 1),
(268, '268-AH', 'Bolivar Azul 730gr', '9.00', 2000, 1),
(269, '269-AH', 'Bolivar Bebe 730gr', '9.00', 2000, 1),
(270, '270-AH ', 'Ariel 720gr', '9.60', 2000, 1),
(271, '271-AH', 'Ace 700gr', '8.50', 2000, 1),
(272, '272-AH', 'Sapolio 730gr', '6.00', 2000, 1),
(273, '273-AH', 'Sapolio 140gr', '1.40', 2000, 1),
(274, '274-AH', 'Doffi TapaRosca 1kg', '5.50', 2000, 1),
(275, '275-AH', 'Doffi Suelto 1kg', '6.00', 2000, 1),
(276, '276-AH', 'Doffi chico', '1.00', 2000, 1),
(277, '277-AH', 'Orion chico', '1.00', 2000, 1),
(278, '278-AH', 'Satruno chico', '1.00', 2000, 1),
(279, '279-AH', 'Trome detergente 1kg', '5.00', 2000, 1),
(280, '280-AH', 'Lejia Clorox XL', '2.30', 2000, 1),
(281, '281-AH', 'Legia Clorox', '2.10', 2000, 1),
(282, '282-AH', 'Lejia Clorox lavanda', '2.00', 2000, 1),
(283, '283-AH', 'Lejia Clorox Color', '4.30', 2000, 1),
(284, '284-AH', 'Lejia Clorox chico', '1.30', 2000, 1),
(285, '285-AH', 'Lejia Sapolio ', '2.00', 2000, 1),
(286, '286-AH', 'Lejia Sapolio Color ', '3.00', 2000, 1),
(287, '287-AH', 'Lejia Clorox Color chico ', '2.70', 2000, 1),
(288, '288-AH', 'Lejia Liguria ', '1.00', 2000, 1),
(289, '289-AH', 'Ayudin Liquido 900ml', '15.00', 1000, 1),
(290, '290-AH', 'Ayudin Liquido 280ml', '5.50', 2000, 1),
(291, '291-AH', 'Bolivar Suavizante 80ml', '1.00', 1000, 1),
(292, '292-AH', 'Downy Suavizante 70ml', '1.20', 2000, 1),
(293, '293-AH', 'Limpia Todo chico', '2.20', 1000, 1),
(294, '294-AH', 'Suavitel 80ml', '1.20', 2000, 1),
(295, '295-AH', 'Guantes Ropa', '3.50', 100, 1),
(296, '296-AH', 'Carmelita Viruta', '1.50', 100, 1),
(297, '297-AH', 'Carmelita Esponja', '2.00', 1000, 1),
(298, '298-AH', 'Esponja simple', '1.00', 1000, 1),
(299, '299-AH', 'Super Glue', '0.50', 100, 1),
(300, '300-AH', 'Cepillo Dento Ninos', '2.50', 1000, 1),
(301, '301-AH', 'Cepillo Colgate', '2.80', 100, 1),
(302, '302-AH', 'Cepillo Oral B', '3.00', 100, 1),
(303, '303-AH', 'Oral B Indication', '3.80', 100, 1),
(304, '304-AH', 'Cepillo Dento', '2.50', 100, 1),
(305, '305-AH', 'Incienso', '1.00', 100, 1),
(306, '306-AH', 'Sarnican', '2.00', 100, 1),
(307, '307-AH', 'Nosotras Normal', '4.80', 1000, 1),
(308, '308-AH', 'Nosotras Invisible', '5.50', 1000, 1),
(309, '309-AH', 'Nosotras Noche', '7.80', 1000, 1),
(310, '310-AH', 'Ladysoft verde ', '4.00', 1000, 1),
(311, '311-AH', 'Ladysoft morado', '3.50', 1000, 1),
(312, '312-AH', 'Panitos Humedos ', '5.00', 100, 1),
(313, '313-AH', 'Alcohol', '2.00', 100, 1),
(314, '314-AH', 'Hisopos', '2.00', 100, 1),
(315, '315-AH', 'Trapo Amarillo', '1.00', 100, 1),
(316, '316-AH', 'Scotch Brite', '1.50', 100, 1),
(317, '317-AH', 'Nosotras individual ', '0.70', 1000, 1),
(318, '318-AH', 'Nosotras noche unidad', '1.00', 1000, 1),
(319, '319-AH', 'Vanish polvo', '2.00', 100, 1),
(320, '320-AH', 'Colt II', '2.00', 1000, 1),
(321, '321-AH', 'Gillette 3 hojas', '4.00', 1000, 1),
(322, '322-AH', 'Schick 4 hojas', '4.20', 1000, 1),
(323, '323-AH', 'Sal de Soda', '1.00', 1000, 1),
(324, '324-AH', 'Nutribela tratamiento', '1.50', 100, 1),
(325, '325-AH', 'Nutribela shampoo', '1.00', 100, 1),
(326, '326-AH', 'Amaras shampoo', '1.00', 100, 1),
(327, '327-AH', 'HyS rodado/azul', '1.30', 200, 1),
(328, '328-AH', 'HyS azul/rosado', '1.00', 200, 1),
(329, '329-AH', 'Sedal Shampoo', '1.30', 200, 1),
(330, '330-AH', 'Pantene shampoo', '1.00', 200, 1),
(331, '331-AH', 'Pantene tratamiento', '1.50', 100, 1),
(332, '332-AH', 'Herbal tratamiento', '1.50', 100, 1),
(333, '333-AH', 'Herbal de argan', '1.00', 300, 1),
(334, '334-AH', 'Herbal Acondicionador', '1.00', 300, 1),
(335, '335-AH', 'HyS marron', '1.00', 100, 1),
(336, '336-AH', 'HyS verde', '1.00', 100, 1),
(337, '337-AH', 'Pantene crema peinar', '1.00', 100, 1),
(338, '338-AH', 'Herbal de coco', '1.00', 200, 1),
(339, '339-AH', 'Shampoo Johmsons', '1.50', 100, 1),
(340, '340-AH', 'Oral B Familiar', '8.50', 100, 1),
(341, '341-AH', 'Dento Anticaries Familiar', '6.00', 100, 1),
(342, '342-AH ', 'Dento TripleAccion Familiar', '6.50', 100, 1),
(343, '343-AH', 'Colgate Triple Accion ', '7.00', 100, 1),
(344, '344-AH', 'Dento TripleAccion', '3.50', 100, 1),
(345, '345-AH', 'Dento Herbal', '3.30', 100, 1),
(346, '346-AH', 'Dentito Kids', '4.00', 100, 1),
(347, '347-AH', 'Kolynos Frescura', '3.50', 100, 1),
(348, '348-AH', 'Colgate Herbal', '3.50', 100, 1),
(349, '349-AH', 'Jabo Monclear', '5.50', 100, 1),
(350, '350-AH', 'Jabon Protex', '4.00', 100, 1),
(351, '351-AH', 'Jabon Neko', '4.00', 100, 1),
(352, '352-AH', 'Jabon palmolive', '4.00', 100, 1),
(353, '353-AH', 'Jabon Heno Pravia', '5.50', 100, 1),
(354, '354-AH', 'Jabon Johnson ', '4.20', 100, 1),
(355, '355-AH', 'Jabon nivea ', '3.50', 100, 1),
(356, '356-AH', 'Jabon Rexona', '3.50', 100, 1),
(357, '357-AH', 'Jabon Camay', '3.50', 100, 1),
(358, '358-AH', 'Crema nivea', '1.20', 100, 1),
(359, '359-AH', 'LadySpeedStick', '1.20', 100, 1),
(360, '360-AH', 'Crema rexona', '1.20', 100, 1),
(361, '361-AH', 'Medicasp', '2.50', 100, 1),
(362, '362-AH', 'Jabon Bolivar', '3.00', 100, 1),
(363, '363-AH', 'Jabon Bolivar Bebe', '3.20', 100, 1),
(364, '364-AH', 'Jabon Marsella', '2.50', 100, 1),
(365, '365-AH', 'Jabon Orion', '2.80', 100, 1),
(366, '366-AH', 'Jabon trome', '1.80', 100, 1),
(367, '367-AH', 'Jabon paolita', '1.50', 100, 1),
(368, '368-AH', 'HyS frasco duo', '27.20', 10, 1),
(369, '369-AH', 'Lavax 850gr', '7.00', 100, 1),
(370, '370-AH', 'L. V. Patito 1kg', '5.50', 100, 1),
(371, '371-AH', 'L. V. Sapolio 800gr', '6.00', 100, 1),
(372, '372-AH', 'L. V. Sapolio 330gr', '3.00', 100, 1),
(373, '373-AH', 'L. V. Sapolio 200gr', '2.00', 100, 1),
(374, '374-AH', 'L. V. Ayudin 520gr', '6.00', 100, 1),
(375, '375-AH', 'L. V. Lesly 1kg', '6.00', 100, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `idproveedor` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL DEFAULT '',
  `telefono` varchar(15) NOT NULL DEFAULT '',
  `direccion` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`idproveedor`, `nombre`, `telefono`, `direccion`, `status`) VALUES
(1, 'Alicorp', '111111111', 'Lima', 1),
(2, 'Cerdena', '222222222', 'Lima', 1),
(3, 'Gloria', '333333333', 'Lima', 1),
(4, 'Vega ', '444444444', 'Lima', 1),
(5, 'Nestle', '555555555', 'Lima', 1),
(6, 'San Fernando', '666666666', 'Lima', 1),
(7, 'San Jorge', '777777777', 'Lima', 1),
(8, 'Laive', '888888888', 'Lima', 1),
(9, 'Girusa', '999999999', 'Lima', 1),
(10, 'Molisac', '101010101', 'Lima', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `temp_compras`
--

CREATE TABLE `temp_compras` (
  `id` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cantidad` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `temp_ventas`
--

CREATE TABLE `temp_ventas` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `descuento` decimal(10,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `idusuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `clave` varchar(150) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`idusuario`, `nombre`, `correo`, `clave`, `status`) VALUES
(1, 'Fernando Medina', 'fernando@gmail.com', '$2y$10$vS5ajG877UWuW1dFDbA2ZehRJk0MKD8G/5gnlfauELXVYOQ6pk5y6', 1),
(2, 'Claudia', 'claudia@gmail.com', '$2y$10$KqXvy1kiVGnu5CeL0UfuHe9cxf.QpH3AC5grBqqx4NijaLw2bV8N.', 1),
(3, 'FerJMP', 'medina@gmail.com', '$2y$12$qWAFwavN9gIRIuuDVSNOgemEYfdy23xzc7p.94AE9BsiQ12Q/wIb6', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `metodo` varchar(80) NOT NULL DEFAULT '',
  `id_usuario` int(11) NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`idcliente`);

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_proveedor` (`id_proveedor`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `configuracion`
--
ALTER TABLE `configuracion`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle_compras`
--
ALTER TABLE `detalle_compras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_compra` (`id_compra`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `detalle_permisos`
--
ALTER TABLE `detalle_permisos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_permiso` (`id_permiso`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `id_venta` (`id_venta`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`codproducto`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`idproveedor`);

--
-- Indices de la tabla `temp_compras`
--
ALTER TABLE `temp_compras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_temp_compras_producto` (`id_producto`),
  ADD KEY `FK_temp_compras_usuario` (`id_usuario`);

--
-- Indices de la tabla `temp_ventas`
--
ALTER TABLE `temp_ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idusuario`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `idcliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `configuracion`
--
ALTER TABLE `configuracion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `detalle_compras`
--
ALTER TABLE `detalle_compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_permisos`
--
ALTER TABLE `detalle_permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `codproducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=376;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `idproveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `temp_compras`
--
ALTER TABLE `temp_compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `temp_ventas`
--
ALTER TABLE `temp_ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`idproveedor`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `compras_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_compras`
--
ALTER TABLE `detalle_compras`
  ADD CONSTRAINT `detalle_compras_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_compras_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`codproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_permisos`
--
ALTER TABLE `detalle_permisos`
  ADD CONSTRAINT `detalle_permisos_ibfk_1` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_permisos_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD CONSTRAINT `detalle_ventas_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`codproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `temp_compras`
--
ALTER TABLE `temp_compras`
  ADD CONSTRAINT `temp_compras_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `temp_compras_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`codproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `temp_ventas`
--
ALTER TABLE `temp_ventas`
  ADD CONSTRAINT `temp_ventas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `temp_ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`codproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`idcliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
