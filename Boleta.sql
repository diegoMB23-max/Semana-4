-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-09-2025 a las 01:09:44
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
-- Base de datos: `ventas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boleta`
--

CREATE TABLE `boleta` (
  `NUM_BOLETA` char(10) NOT NULL,
  `FECHA_EMI` date NOT NULL,
  `ESTADO_BOLETA` varchar(20) DEFAULT NULL,
  `ID_CLIENTE` char(6) NOT NULL,
  `COD_EMPLEADO` char(6) NOT NULL,
  `IMPORTE` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cargos`
--

CREATE TABLE `cargos` (
  `COD_CARGO` char(6) NOT NULL,
  `NOMBRE_CARGO` varchar(30) DEFAULT NULL,
  `SUELDO_BASICO` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `CODIGO_CATE` char(6) NOT NULL,
  `NOMBRE` varchar(26) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `ID_CLIENTE` char(6) NOT NULL,
  `NOMBRE_CLIE` varchar(30) DEFAULT NULL,
  `APELLIDOS_CLIE` varchar(30) DEFAULT NULL,
  `TELEFONO_CLIE` char(9) DEFAULT NULL,
  `EMAIL_CLIE` varchar(30) DEFAULT NULL,
  `ID_DIRECCION` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_boleta`
--

CREATE TABLE `detalle_boleta` (
  `ID_DETALLE` int(11) NOT NULL,
  `NUM_BOLETA` char(10) NOT NULL,
  `ID_PRODUCTO` int(11) NOT NULL,
  `CANTIDAD` int(11) NOT NULL,
  `TOTAL` decimal(10,2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direccion`
--

CREATE TABLE `direccion` (
  `ID_DIRECCION` char(6) NOT NULL,
  `DEPARTAMENTO` varchar(30) DEFAULT NULL,
  `PROVINCIA` varchar(30) DEFAULT NULL,
  `DETALLE_DIRECCION` varchar(30) DEFAULT NULL,
  `REFERENCIA` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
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
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `ID_PRODUCTO` int(11) NOT NULL,
  `DESCRIPCION` varchar(30) NOT NULL,
  `PRECIO_VENTA` decimal(10,2) NOT NULL,
  `STOCK_MINIMO` int(11) NOT NULL,
  `CODIGO_CATE` char(6) NOT NULL,
  `ID_SEDE` char(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `ID_SEDE` char(10) NOT NULL,
  `NOMBRE_SEDE` varchar(30) NOT NULL,
  `DIRECCION` varchar(30) DEFAULT NULL,
  `TELEFONO` char(9) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `boleta`
--
ALTER TABLE `boleta`
  ADD PRIMARY KEY (`NUM_BOLETA`),
  ADD KEY `fk_boleta_cliente` (`ID_CLIENTE`),
  ADD KEY `fk_boleta_empleado` (`COD_EMPLEADO`);

--
-- Indices de la tabla `cargos`
--
ALTER TABLE `cargos`
  ADD PRIMARY KEY (`COD_CARGO`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`CODIGO_CATE`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`ID_CLIENTE`),
  ADD KEY `fk_cliente_direccion` (`ID_DIRECCION`);

--
-- Indices de la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  ADD PRIMARY KEY (`ID_DETALLE`),
  ADD KEY `fk_detalle_boleta_boleta` (`NUM_BOLETA`),
  ADD KEY `fk_detalle_boleta_producto` (`ID_PRODUCTO`);

--
-- Indices de la tabla `direccion`
--
ALTER TABLE `direccion`
  ADD PRIMARY KEY (`ID_DIRECCION`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`COD_EMPLEADO`),
  ADD UNIQUE KEY `DNI` (`DNI`),
  ADD KEY `fk_empleado_direccion` (`ID_DIRECCION`),
  ADD KEY `fk_empleado_cargo` (`COD_CARGO`),
  ADD KEY `fk_empleado_sede` (`ID_SEDE`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`ID_PRODUCTO`),
  ADD KEY `fk_producto_categoria` (`CODIGO_CATE`),
  ADD KEY `fk_producto_sede` (`ID_SEDE`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`ID_SEDE`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
