-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Bulan Mei 2023 pada 06.44
-- Versi server: 10.4.25-MariaDB
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cafe_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `order`
--

CREATE TABLE `order` (
  `order_number` int(5) NOT NULL,
  `order_date_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_item`
--

CREATE TABLE `order_item` (
  `order_number` int(5) NOT NULL,
  `order_item_number` int(5) NOT NULL,
  `product_id` int(3) DEFAULT NULL,
  `quantity` int(2) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Struktur dari tabel `product`
--

CREATE TABLE `product` (
  `id` int(3) NOT NULL,
  `product_name` varchar(40) NOT NULL DEFAULT '',
  `description` varchar(200) NOT NULL DEFAULT '',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `product_group` int(2) NOT NULL DEFAULT 1,
  `image_url` varchar(256) DEFAULT 'images/default-image.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `product`
--

INSERT INTO `product` (`id`, `product_name`, `description`, `price`, `product_group`, `image_url`) VALUES
(1, 'Croissant', 'Fresh, buttery and fluffy... Simply delicious!', '1.50', 1, 'images/Croissants.jpg'),
(2, 'Donut', 'We have more than half-a-dozen flavors!', '1.00', 1, 'images/Donuts.jpg'),
(3, 'Chocolate Chip Cookie', 'Made with Swiss chocolate with a touch of Madagascar vanilla', '2.50', 1, 'images/Chocolate-Chip-Cookies.jpg'),
(4, 'Muffin', 'Banana bread, blueberry, cranberry or apple', '3.00', 1, 'images/Muffins.jpg'),
(5, 'Strawberry Blueberry Tart', 'Bursting with the taste and aroma of fresh fruit', '3.50', 1, 'images/Strawberry-Blueberry-Tarts.jpg'),
(6, 'Strawberry Tart', 'Made with fresh ripe strawberries and a delicious whipped cream', '3.50', 1, 'images/Strawberry-Tarts.jpg'),
(7, 'Coffee', 'Freshly-ground black or blended Columbian coffee', '3.00', 2, 'images/Coffee.jpg'),
(8, 'Hot Chocolate', 'Rich and creamy, and made with real chocolate', '3.00', 2, 'images/Cup-of-Hot-Chocolate.jpg'),
(9, 'Latte', 'Offered hot or cold and in various delicious flavors', '3.50', 2, 'images/Latte.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `product_group`
--

CREATE TABLE `product_group` (
  `product_group_number` int(3) NOT NULL,
  `product_group_name` varchar(25) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `product_group`
--

INSERT INTO `product_group` (`product_group_number`, `product_group_name`) VALUES
(1, 'Pastries'),
(2, 'Drinks');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`order_number`);

--
-- Indeks untuk tabel `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`order_number`,`order_item_number`),
  ADD KEY `product_id` (`product_id`);

--
-- Indeks untuk tabel `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_group` (`product_group`);

--
-- Indeks untuk tabel `product_group`
--
ALTER TABLE `product_group`
  ADD PRIMARY KEY (`product_group_number`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `order`
--
ALTER TABLE `order`
  MODIFY `order_number` int(5) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `product`
--
ALTER TABLE `product`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `order_item`
--
ALTER TABLE `order_item`
  ADD CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`order_number`) REFERENCES `order` (`order_number`),
  ADD CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`);

--
-- Ketidakleluasaan untuk tabel `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`product_group`) REFERENCES `product_group` (`product_group_number`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
