-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: sql313.byetcluster.com
-- Tiempo de generación: 18-09-2025 a las 13:50:02
-- Versión del servidor: 11.4.7-MariaDB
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
-- Base de datos: `if0_39865593_tecnomundo`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `BOLETA`
--

CREATE TABLE `BOLETA` (
  `NUM_BOLETA` char(10) NOT NULL,
  `FECHA_EMI` date NOT NULL,
  `ESTADO_BOLETA` varchar(20) DEFAULT NULL,
  `ID_CLIENTE` char(6) NOT NULL,
  `COD_EMPLEADO` char(6) NOT NULL,
  `IMPORTE` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CARGOS`
--

CREATE TABLE `CARGOS` (
  `COD_CARGO` char(6) NOT NULL,
  `NOMBRE_CARGO` varchar(30) DEFAULT NULL,
  `SUELDO_BASICO` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CATEGORIAS`
--

CREATE TABLE `CATEGORIAS` (
  `CODIGO_CATE` char(6) NOT NULL,
  `NOMBRE` varchar(26) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CLIENTE`
--

CREATE TABLE `CLIENTE` (
  `ID_CLIENTE` char(6) NOT NULL,
  `NOMBRE_CLIE` varchar(30) DEFAULT NULL,
  `APELLIDOS_CLIE` varchar(30) DEFAULT NULL,
  `TELEFONO_CLIE` char(9) DEFAULT NULL,
  `EMAIL_CLIE` varchar(30) DEFAULT NULL,
  `ID_DIRECCION` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `DETALLE_BOLETA`
--

CREATE TABLE `DETALLE_BOLETA` (
  `ID_DETALLE` int(11) NOT NULL,
  `NUM_BOLETA` char(10) NOT NULL,
  `ID_PRODUCTO` int(11) NOT NULL,
  `CANTIDAD` int(11) NOT NULL,
  `TOTAL` decimal(10,2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `DIRECCION`
--

CREATE TABLE `DIRECCION` (
  `ID_DIRECCION` char(6) NOT NULL,
  `DEPARTAMENTO` varchar(30) DEFAULT NULL,
  `PROVINCIA` varchar(30) DEFAULT NULL,
  `DETALLE_DIRECCION` varchar(30) DEFAULT NULL,
  `REFERENCIA` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `EMPLEADO`
--

CREATE TABLE `EMPLEADO` (
  `COD_EMPLEADO` char(6) NOT NULL,
  `NOMBRE` varchar(30) DEFAULT NULL,
  `APELLIDOS` varchar(30) DEFAULT NULL,
  `DNI` char(8) DEFAULT NULL,
  `ESTADO_CIVIL` varchar(20) DEFAULT NULL,
  `NIVEL_EDUCACION` varchar(30) DEFAULT NULL,
  `TELEFONO` char(9) DEFAULT NULL,
  `EMAIL` varchar(30) DEFAULT NULL,
  `FECHA_INGRESO` date DEFAULT NULL,
  `ID_DIRECCION` char(6) DEFAULT NULL,
  `COD_CARGO` char(6) DEFAULT NULL,
  `ID_SEDE` char(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PRODUCTO`
--

CREATE TABLE `PRODUCTO` (
  `ID_PRODUCTO` int(11) NOT NULL,
  `DESCRIPCION` varchar(30) NOT NULL,
  `PRECIO_VENTA` decimal(10,2) NOT NULL,
  `STOCK_MINIMO` int(11) NOT NULL,
  `CODIGO_CATE` char(6) NOT NULL,
  `ID_SEDE` char(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `SEDE`
--

CREATE TABLE `SEDE` (
  `ID_SEDE` char(10) NOT NULL,
  `NOMBRE_SEDE` varchar(30) NOT NULL,
  `DIRECCION` varchar(30) DEFAULT NULL,
  `TELEFONO` char(9) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `BOLETA`
--
ALTER TABLE `BOLETA`
  ADD PRIMARY KEY (`NUM_BOLETA`),
  ADD KEY `fk_boleta_cliente` (`ID_CLIENTE`),
  ADD KEY `fk_boleta_empleado` (`COD_EMPLEADO`);

--
-- Indices de la tabla `CARGOS`
--
ALTER TABLE `CARGOS`
  ADD PRIMARY KEY (`COD_CARGO`);

--
-- Indices de la tabla `CATEGORIAS`
--
ALTER TABLE `CATEGORIAS`
  ADD PRIMARY KEY (`CODIGO_CATE`);

--
-- Indices de la tabla `CLIENTE`
--
ALTER TABLE `CLIENTE`
  ADD PRIMARY KEY (`ID_CLIENTE`),
  ADD KEY `fk_cliente_direccion` (`ID_DIRECCION`);

--
-- Indices de la tabla `DETALLE_BOLETA`
--
ALTER TABLE `DETALLE_BOLETA`
  ADD PRIMARY KEY (`ID_DETALLE`),
  ADD KEY `fk_detalle_boleta_boleta` (`NUM_BOLETA`),
  ADD KEY `fk_detalle_boleta_producto` (`ID_PRODUCTO`);

--
-- Indices de la tabla `DIRECCION`
--
ALTER TABLE `DIRECCION`
  ADD PRIMARY KEY (`ID_DIRECCION`);

--
-- Indices de la tabla `EMPLEADO`
--
ALTER TABLE `EMPLEADO`
  ADD PRIMARY KEY (`COD_EMPLEADO`),
  ADD UNIQUE KEY `DNI` (`DNI`),
  ADD KEY `fk_empleado_direccion` (`ID_DIRECCION`),
  ADD KEY `fk_empleado_cargo` (`COD_CARGO`),
  ADD KEY `fk_empleado_sede` (`ID_SEDE`);

--
-- Indices de la tabla `PRODUCTO`
--
ALTER TABLE `PRODUCTO`
  ADD PRIMARY KEY (`ID_PRODUCTO`),
  ADD KEY `fk_producto_categoria` (`CODIGO_CATE`),
  ADD KEY `fk_producto_sede` (`ID_SEDE`);

--
-- Indices de la tabla `SEDE`
--
ALTER TABLE `SEDE`
  ADD PRIMARY KEY (`ID_SEDE`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
