-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 06, 2024 at 07:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `flyhigh`
--

-- --------------------------------------------------------

--
-- Table structure for table `app_accommodation`
--

CREATE TABLE `app_accommodation` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `address` longtext NOT NULL,
  `phone_number` varchar(10) NOT NULL,
  `type` varchar(200) NOT NULL,
  `room_type` varchar(200) NOT NULL,
  `facilities` longtext NOT NULL,
  `room_description` longtext NOT NULL,
  `rate` varchar(150) NOT NULL,
  `nearby_attractions` varchar(200) NOT NULL,
  `photos` varchar(100) NOT NULL,
  `country_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_accommodation`
--

INSERT INTO `app_accommodation` (`id`, `name`, `address`, `phone_number`, `type`, `room_type`, `facilities`, `room_description`, `rate`, `nearby_attractions`, `photos`, `country_id`) VALUES
(1, 'Maple Lodge', '123 Maple Street, Toronto, ON, Canada', '4161234567', 'Student Residence', 'Single', 'WiFi, Laundry, Gym', 'A cozy single room with all amenities for students.', '$500/month', 'University of Toronto, Eaton Centre', 'accommodation/room.jpeg', 1),
(2, 'Pine Hall', '456 Pine Avenue, Vancouver, BC, Canada', '6047654321', 'Dormitory', 'Double', 'WiFi, Common Room, Kitchen', 'A spacious double room perfect for students.', '$450/month', 'Stanley Park, Vancouver Aquarium', 'accommodation/room_s7Dbx7W.jpeg', 1),
(3, 'London Hotel', '123 London Street, London', '1234567890', 'Hotel', 'Double', 'Free WiFi, Parking, Restaurant', 'Spacious double room with city view', '$150 per night', 'Big Ben, Buckingham Palace', 'accommodation/room_X4SF9nd.jpeg', 2),
(4, 'Oxford Dormitory', '456 Oxford Street, Oxford', '9876543210', 'Student Dormitory', 'Single', 'Shared kitchen, Laundry facilities', 'Cozy single room with study desk', '$80 per night', 'Oxford University, Bodleian Library', 'accommodation/room_cJ2OW2K.jpeg', 2),
(5, 'Sydney Beach Resort', '123 Ocean View Rd, Sydney NSW 200', '0298765432', 'Resort', 'Standard Double', 'Swimming pool, Spa, Restaurant', 'Comfortable double room with ocean view', '$200 per night', 'Bondi Beach, Sydney Opera House', 'accommodation/room_GKodijP.jpeg', 3),
(6, 'Melbourne City Apartments', '456 Downtown St, Melbourne VIC 3000', '0398765432', 'Apartment', 'Studio Apartment', 'Gym, Rooftop terrace, WiFi', 'Modern studio apartment in the heart of Melbourne', '$150 per night', 'Federation Square, Queen Victoria Market', 'accommodation/room_N7hi6m2.jpeg', 3),
(7, 'Kiwi Lodge', '123 Queen Street, Auckland', '0211234567', 'Hostel', 'Dormitory', 'Free Wi-Fi, Laundry, Kitchen', 'Shared dormitory rooms with bunk beds', '$25 per night', 'Sky Tower, Auckland Museum', 'accommodation/room_kpikwng.jpeg', 4),
(8, 'Oceanview Apartments', '45 Marine Parade, Wellington', '0279876543', 'Apartment', 'Studio', 'Private balcony, Parking', 'Studio apartments with ocean views.', '$150 per night', 'Te Papa Museum, Botanic Garde', 'accommodation/room_W086inO.jpeg', 4),
(9, 'Stockholm Central Hostel', '123 Central St, Stockholm, Sweden', '0123456789', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry', 'Affordable shared dormitory in the heart of Stockholm.', '€25 per night', 'Stockholm Palace, Gamla Stan', 'accommodation/room_tB6576h.jpeg', 6),
(10, 'City Center Apartments', '456 Downtown Street, Kavieng, New Ireland', '0987654321', 'Apartment', 'Single Bedroom Apartment', 'Single Bedroom Apartment', 'Modern single-bedroom apartment located in the heart of the city, perfect for students seeking convenience.', '$50 per night', 'City Mall, Central Park, Historical Museum', 'accommodation/room_8AjmQdF.jpeg', 5),
(11, 'Göteborg Riverside Hotel', '456 River Rd, Göteborg, Sweden', '0987654321', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant', 'Comfortable double room with river views.', '€100 per night', 'Liseberg Amusement Park, Universeum', 'accommodation/room_D5pwDnA.jpeg', 6),
(12, 'Berlin City Hostel', '123 Alexanderplatz, Berlin, Germany', '0301234567', 'Hotel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in central Berlin.', '€20 per night', 'Brandenburg Gate, Museum Island', 'accommodation/room_SxNBM9C.jpeg', 7),
(13, 'Munich Comfort Hotel', '456 Marienplatz, Munich, Germany', '0897654321', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', '\"Comfortable double room with modern amenities.', '€100 per night', 'Marienplatz, English Garden', 'accommodation/room_g8EMrRT.jpeg', 7),
(14, 'Zurich City Hostel', '123 Bahnhofstrasse, Zurich, Switzerland', '0441234567', 'Hotel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Zurich.', 'CHF 25 per night', 'Lake Zurich, Bahnhofstrasse', 'accommodation/room_1rttFYQ.jpeg', 8),
(15, 'Geneva Comfort Hotel', '456 Rue du Rhône, Geneva, Switzerland', '0227654321', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with modern amenities.', 'CHF 120 per night', 'Jet d\'Eau, Old Town', 'accommodation/room_9vBMelr.jpeg', 8),
(16, 'New York City Hostel', '123 Broadway, New York, NY, USA', '2123456789', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of New York City', '$30 per night', 'Times Square, Central Park', 'accommodation/room_yxjajGb.jpeg', 9),
(17, 'Los Angeles Comfort Hotel', '456 Hollywood Blvd, Los Angeles, CA, USA', '3109876543', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Pool, Restaurant', 'Comfortable double room with modern amenities.', '$120 per night', 'Hollywood Walk of Fame, Griffith Observator', 'accommodation/room_khYX9E3.jpeg', 9),
(18, 'Rome Student Hostel', '123 Via Nazionale, Rome, Italy', '0612345678', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in central Rome.', '€25 per night', 'Colosseum, Roman Forum', 'accommodation/room_8q9z9Dj.jpeg', 10),
(19, 'Florence Historic Hotel', '456 Piazza della Signoria, Florence, Italy', '0557654321', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with modern amenities in a historic building.', '€120 per night', 'Uffizi Gallery, Florence Cathedral', 'accommodation/room_ClVwciO.jpeg', 10),
(20, 'Copenhagen Central Hostel', '123 Main St, Copenhagen, Denmark', '0312345678', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Copenhagen.', '€25 per night\"', 'Tivoli Gardens, Nyhavn', 'accommodation/room_q9XQ9DJ.jpeg', 11),
(21, '\"Aarhus Comfort Hotel', '456 City Square, Aarhus, Denmark', '0898765432', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with modern amenities.', '€95 per night', 'ARoS Aarhus Art Museum, Den Gamle By', 'accommodation/room_5EjHy4b.jpeg', 11),
(22, 'Seoul City Hostel', '123 Myeongdong St, Seoul, South Korea', '0101234567', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Seoul.', '₩25,000 per night', 'Myeongdong Shopping Street, N Seoul Tower', 'accommodation/room_VbZtIaX.jpeg', 12),
(23, 'Busan Beachfront Hotel', '456 Haeundae Beach Rd, Busan, South Korea', '0517654321', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant', 'Comfortable double room with a view of Haeundae Beach.', '₩100,000 per night', 'Haeundae Beach, Busan Aquarium', 'accommodation/room_KKRvq4q.jpeg', 12),
(24, 'Sofia City Hostel', '123 Vitosha Blvd, Sofia, Bulgaria', '029876543', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Common Room', 'Affordable shared dormitory in the heart of Sofia.', '€15 per nigh', 'Alexander Nevsky Cathedral, Vitosha Boulevard', 'accommodation/room_t673aDe.jpeg', 13),
(25, 'Plovdiv Riverside Hotel', '456 Maritsa Blvd, Plovdiv, Bulgaria', '032123456', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with river views.', '€70 per night', 'Old Town Plovdiv, Ancient Theatre', 'accommodation/room_Gol9XdU.jpeg', 13),
(26, 'Paris Student Hostel', '12 Rue de Rivoli, Paris, France', '0145678901', 'Hotel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Paris.', '€25 per night', 'Louvre Museum, Notre-Dame Cathedral', 'accommodation/room_Z7DfMXa.jpeg', 14),
(27, 'Lyon Comfort Hotel', '34 Place Bellecour, Lyon, France', '0478123456', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with modern amenities.', '€90 per night', 'Basilica of Notre-Dame de Fourvière, Parc de la Tête d\'Or', 'accommodation/room_h1o9Fn3.jpeg', 14),
(28, 'Kuala Lumpur City Hostel', '123 Jalan Bukit Bintang, Kuala Lumpur, Malaysia', '0312345678', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Kuala Lumpur.', 'RM 60 per night', 'Petronas Towers, KLCC Park', 'accommodation/room_UoZDV1X.jpeg', 15),
(29, 'Penang Beachside Hotel', '456 Batu Ferringhi, George Town, Penang, Malaysia', '0423456789', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant, Bar', 'Comfortable double room with beach views and modern amenities.', 'RM 250 per night', 'Penang Hill, George Town Heritage Area', 'accommodation/room_hMSoWOg.jpeg', 15),
(30, 'Amsterdam Central Hostel', '123 Damrak, Amsterdam, Netherlands', '0201234567', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Bicycle Rental', 'Affordable shared dormitory in the heart of Amsterdam.', '€25 per night', 'Anne Frank House, Rijksmuseum', 'accommodation/room_OefEbbe.jpeg', 16),
(31, 'Rotterdam Riverside Hotel', '456 Maas Blvd, Rotterdam, Netherlands', '0107654321', 'Hotel', 'Double Room', 'Wi-Fi, Gym, Restaurant, Bar', 'Comfortable double room with river views and modern amenities.', '€110 per night\"', 'Erasmus Bridge, Markthal', 'accommodation/room_da3aixi.jpeg', 16),
(32, 'Moscow City Hostel', '123 Red Square, Moscow, Russia', '0123456789', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in the heart of Moscow.', '€15 per night', 'Kremlin, St. Basil\'s Cathedral', 'accommodation/room_bVrTQj1.jpeg', 17),
(33, 'Saint Petersburg Grand Hotel', '456 Nevsky Prospekt, Saint Petersburg, Russia', '0987654321', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant, Bar', 'Luxurious double room with modern amenities.', '€120 per night', 'Hermitage Museum, Church of the Savior on Spilled Blood', 'accommodation/room_NQXhlso.jpeg', 17),
(34, 'Dubai Central Hostel', '123 Sheikh Zayed Rd, Dubai, UAE', '0456789012', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry, Lounge', 'Affordable shared dormitory in central Dubai.', 'AED 100 per night', 'Burj Khalifa, Dubai Mall', 'accommodation/room_TzUjE82.jpeg', 18),
(35, 'Abu Dhabi Comfort Hotel', '456 Corniche Rd, Abu Dhabi, UAE', '0267890123', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant', 'Comfortable double room with modern amenities.', 'AED 400 per night', 'Sheikh Zayed Grand Mosque, Emirates Palace', 'accommodation/room_Yn6NW9m.jpeg', 18),
(36, 'Marina Bay Sands Hotel', '10 Bayfront Avenue, Singapore', '+65 6688 8', 'Hotel', 'Deluxe Room', 'Infinity Pool, Casino, Restaurants, Spa', 'Luxurious deluxe room with stunning city views.', 'SGD 500 per night', 'Marina Bay Sands Skypark, Gardens by the Bay', 'accommodation/room_SbUuFql.jpeg', 19),
(37, 'Clarke Quay Hostel', '20 Merchant Road, Singapore', '+65 6337 3', 'Hostel', 'Shared Dormitory', 'Wi-Fi, Shared Kitchen, Laundry', 'Affordable shared dormitory near Clarke Quay.', 'SGD 30 per night', 'Clarke Quay, Boat Quay', 'accommodation/room_VJWQLcQ.jpeg', 19),
(38, 'Manila Downtown Hotel', '123 Makati Ave, Makati City, Metro Manila, Philippines', '0287654321', 'Hotel', 'Double Room', 'Wi-Fi, Pool, Gym, Restaurant', 'Comfortable double room in the heart of Manila.', '₱2500 per night', 'Ayala Museum, Greenbelt Park', 'accommodation/room_HzscbBp.jpeg', 20),
(39, 'Cebu Beach Resort', '456 Beach Rd, Cebu City, Cebu, Philippines', '0321234567', 'Resort', 'Suite', 'Wi-Fi, Spa, Beachfront Dining', 'Luxurious suite with a view of the ocean.', '₱3500 per night', 'Magellan\'s Cross, Taoist Temple', 'accommodation/room_kCudBt9.jpeg', 20);

-- --------------------------------------------------------

--
-- Table structure for table `app_bankloan`
--

CREATE TABLE `app_bankloan` (
  `id` bigint(20) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `eligible_courses` varchar(200) NOT NULL,
  `interest_rate` decimal(5,2) NOT NULL,
  `loan_amount` decimal(10,2) NOT NULL,
  `loan_term_years` int(11) NOT NULL,
  `loan_type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_bankloan`
--

INSERT INTO `app_bankloan` (`id`, `bank_name`, `eligible_courses`, `interest_rate`, `loan_amount`, `loan_term_years`, `loan_type`) VALUES
(1, 'Global Education Bank', 'Engineering, Medicine, Business', 3.50, 50000.00, 10, 'unsecured'),
(2, 'International Student Loans', 'Arts, Science, IT', 4.00, 30000.00, 8, 'secured'),
(3, 'EduFinance', 'Law, Architecture, Design', 3.80, 45000.00, 12, 'unsecured'),
(4, 'Global Scholar Bank', 'Medicine, Engineering, Business', 3.20, 60000.00, 15, 'secured'),
(5, 'Student Support Loans', 'Education, Nursing, IT', 4.50, 25000.00, 7, 'unsecured'),
(6, 'Bank A', 'Computer Science, Engineering', 5.50, 20000.00, 5, 'unsecured'),
(7, 'Bank B', 'Business, Economics', 6.00, 30000.00, 7, 'unsecured'),
(8, 'Bank C', 'Arts, Humanities', 5.75, 25000.00, 6, 'secured');

-- --------------------------------------------------------

--
-- Table structure for table `app_batch`
--

CREATE TABLE `app_batch` (
  `id` bigint(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `start_date` date NOT NULL,
  `start_time` time(6) NOT NULL,
  `end_time` time(6) NOT NULL,
  `duration` varchar(100) NOT NULL,
  `online` tinyint(1) NOT NULL,
  `location` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_batch`
--

INSERT INTO `app_batch` (`id`, `title`, `start_date`, `start_time`, `end_time`, `duration`, `online`, `location`, `image`) VALUES
(1, 'OET', '2024-06-13', '06:30:00.000000', '08:30:00.000000', '1 Month', 0, 'Kottayam', 'test/OET.png'),
(2, 'IELTS', '2024-08-22', '09:00:00.000000', '13:00:00.000000', '1 Month', 0, 'Perinthalmana', 'test/ielts.png'),
(3, 'OET', '2024-07-16', '18:30:00.000000', '20:30:00.000000', '1 Month', 1, '', 'test/OET_3tKPMMI.png'),
(4, 'IELTS', '2024-10-08', '09:00:00.000000', '13:00:00.000000', '1 Month', 0, 'Cochin', 'test/ielts_orF0qhz.png'),
(5, 'TOEFL', '2024-07-15', '15:00:00.000000', '20:00:00.000000', '1 Month', 1, '', 'test/toefl.jpg'),
(6, 'German Language', '2024-07-26', '14:00:00.000000', '15:00:00.000000', '45 days', 0, 'Perinthalmana', 'test/German_I1xB4kV.jpg'),
(7, 'TOEFL', '2024-08-20', '09:00:00.000000', '11:00:00.000000', '1 Month', 0, 'Kannur', 'test/toefl_y595Sa9.jpg'),
(8, 'PTE', '2024-06-18', '09:00:00.000000', '13:00:00.000000', '1 Month', 0, 'Perinthalmana', 'test/pte_YGeOLUL.jpg'),
(9, 'German Language', '2024-06-11', '11:00:00.000000', '13:00:00.000000', '45 days', 1, 'Cochin', 'test/German.jpg'),
(10, 'PTE', '2024-06-24', '09:00:00.000000', '13:00:00.000000', '1 Month', 1, '', 'test/pte_dlEYpqX.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `app_batchreg`
--

CREATE TABLE `app_batchreg` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `location` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `batch_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_batchreg`
--

INSERT INTO `app_batchreg` (`id`, `name`, `email`, `phone`, `location`, `message`, `batch_id`) VALUES
(1, 'Prajil P', 'prajilprabhan924@gmail.com', '0790221055', 'Kayamkulam', 'haii all', 2),
(2, 'abhiram', 'abhiram123@gmail.com', '9875434566', 'Kayamkulam', 'hello mwnee', 9),
(3, 'Prajil P', 'prajilprabhan924@gmail.com', '0790221055', 'pullikanakku', 'haii all', 1),
(6, 'vaishnav', 'vaishnavkurup2@gmail.com', '8281962173', 'kattanam', 'hi', 9);

-- --------------------------------------------------------

--
-- Table structure for table `app_comment`
--

CREATE TABLE `app_comment` (
  `id` bigint(20) NOT NULL,
  `body` longtext NOT NULL,
  `date` datetime(6) NOT NULL,
  `name_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_comment`
--

INSERT INTO `app_comment` (`id`, `body`, `date`, `name_id`) VALUES
(4, 'I had an amazing experience studying in Paris! The culture and the food were incredible. Highly recommend it to anyone looking to study abroad.', '2024-06-28 00:00:00.000000', 12),
(5, 'Studying in Tokyo was a life-changing experience. The city\'s blend of tradition and modernity is fascinating. Make sure to learn some basic Japanese before you go!\r\n', '2024-06-28 00:00:00.000000', 12),
(6, 'WHITE BOX TESTING SUCCESSFULLY COMPLETED!???', '2024-06-29 00:00:00.000000', 1);

-- --------------------------------------------------------

--
-- Table structure for table `app_country`
--

CREATE TABLE `app_country` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `image` varchar(100) NOT NULL,
  `short_description` longtext NOT NULL,
  `overview` longtext NOT NULL,
  `quick_facts` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_country`
--

INSERT INTO `app_country` (`id`, `name`, `image`, `short_description`, `overview`, `quick_facts`) VALUES
(1, 'CANADA', 'country/canada.jpg', 'Immigration friendly country, job focused courses & post study work permit', 'Canada is a hugely popular choice as an overseas study destination for a host of reasons. From secure environment to first-rate education system, abundant opportunities to buzzing city life and picturesque locations, Canada offers everything you could possibly want from life.', 'Canada is a Federation of ten provinces (Alberta, British Columbia, Manitoba, New Brunswick, Newfoundland and Labrador, Nova Scotia, Ontario, Prince Edward Island, Quebec, and Saskatchewan) and three territories (Northwest Territories, Yukon, and Nunavut). Capital–Ottawa Number of universities- 98 Temperature: subarctic in south and arctic in north. Official Languages: English, French Currency CAD$'),
(2, 'UK', 'country/uk.jpg', 'Qualifications recognized worldwide, scholarships & fee waivers', 'Looking to study in UK? indeed a wise decision to make. The UK is home to some of the world’s oldest, revered and internationally acclaimed Universities that consistently rank among the best in the world, offering courses across domains ranging from engineering, science, business management law, finance art, design to name a few.\r\n\r\nThe UK has remained as one of the most sought after study destinations for students from India and across the globe that offers that perfect avenue to mingle and study with some of the mercurial minds from across the world and to be taught and groomed by world’s leading academicians. With some of the best scholarship schemes in the world, students can be rest assured of the most needed funding to complete their studies in UK , though this comes with a caveat that one will have to meet the necessary eligibility criteria set for securing these scholarships. The ample part time work opportunities which apart from helping one meet some part of their expenses it also gives them precious work experience to facilitate their entry into the UK job market. Associating with the best study in UK consultants can help in building a rewarding career in UK.', 'Capital – London\r\nPopulation: 63.23 million\r\nGDP: $2.435 trillion\r\nNumber of universities: 109\r\nForeign Student Enrolment 2018/2019: 485,646\r\nCurrency: Pound Sterling (GBP)\r\nOfficial Languages: English'),
(3, 'AUSTRALIA', 'country/australia.jpg', 'Qualifications recognized worldwide, scholarships & fee waivers', 'Australia is a young, vibrant and friendly country, offering quality education and an exciting lifestyle. If you are looking for an irresistible combination of outstanding academics and a life with liveliness and endless opportunities for career growth Australia is the place to be.', 'Official name-Commonwealth of Australia\r\nPopulation- 22.68 million\r\nGDP-$1.521 trillion\r\nSydney – largest city of Australia.\r\nCapital of Australia – Canberra\r\nNo of universities- 39\r\nAustralian Currency-Australian Dollar AU$\r\nLiteracy- 100%\r\n\r\nConsulting with the top study in Australia consultants can provide complete guidance to make your study abroad plans successful.'),
(4, 'NEW ZEALAND', 'country/new_zealand.jpg', 'Low tuition fees and cost of living, full work right options for spouse', 'New Zealand enjoys a global reputation as one of the friendliest and most happening countries of the world, offering world class quality education at affordable costs. The cosmopolitan character of its city life and the clean, green picturesque landscapes of its country side is sure to enchant one and all.', 'Population: 4,428,312*\r\nClimate- cool temperate to warm temperate with a strong maritime influence.\r\nCapital City: Wellington\r\nLargest City: Auckland\r\nGovernment: Constitutional Monarchy with a Parliamentary Democracy\r\nOfficial Language: English\r\nNo of universities -8\r\nOther Official Languages: Maori, New Zealand Sign Language (NZSL)\r\nCurrency: New Zealand Dollar ($)'),
(5, 'IRELAND', 'country/ireland.jpg', 'Home of leading MNC\'s, supportive learning environment & innovative culture.', 'Ireland offers an enriching learning experience without parallels. Highly rated for its first rate education and rigorous evaluation process, Irish education lay stress on skill development and flexibility. Though a modernized country, Ireland retains its old charm, tradition and hospitality. As a student you are sure to be mesmerized by this land of ‘’saints and scholars’’.', 'Language- English, Irish\r\nIreland is the third largest island in Europe and the 28th in the world.\r\nCapital of Ireland: Dublin\r\nMain cities- Dublin, Belfast, cork, Derry, Limerick, Galway, Craigavon\r\nPopulation index: 63,78,000\r\nLiteracy rate: 99%\r\nIreland Currency Euro (€)'),
(6, 'SWEDEN', 'country/sweaden.jpg', '2nd best for overall quality education. Home to largest number of MNC\'s.', 'Sweden as a country is known for its inventions and universities with academic excellence that help students build a great career. There is more that Sweden can offer be it the scenic outdoor locations, cultural rezenduous or lip smacking delicacies. So come on, check out what Sweden has in store for you.', 'Capital: Stockholm Population – 1.02 C(2019) GDP- per capita 56000.00 USD(to reach by 2020 end) Universities- There are two type of universities 1) Public Universities 2) Public University College (a högskola(college) has limitations in awarding doctoral degrees (PhD)) Currency: Swedish krona (SEK) Official Languages: Swedish'),
(7, 'GERMANY', 'country/germany.jpg', 'Forefront of Technology & Innovation, No tuition fees for higher studies.', 'Known for some of the best intellectual and creative minds in history, Germany offers an affordable first rate education landscape set in the heart of Europe with endless possibilities for career growth, travel and cultural exploration.', 'Name: Germany Federal Republic of Germany, Capital City: Berlin (3,440,441 pop.) (4,429,847 metro) Germany Population: 81,147,265 (2013 est Ethnicity: German 91.5%, Turkish 2.4%, other 6.1% (made up largely of Greek, Italian, Polish, Russian, Serbo-Croatian, Spanish) GDP per capita: $39,100 (2012 EST.) Language: German Religion: Protestants 34%, Roman Catholic 34%, Muslim 3.7%, unaffiliated or other 28.3%'),
(8, 'SWITZERLAND', 'country/Switzerland.jpg', 'Excellent learning facilities. High quality education system & stable economy.', 'Switzerland is a mountainous nation renowned for its outstanding universities, research institutions and high quality of life with plenty of opportunities to explore natural beauty and ofcourse, enjoy some of the best chocolates and fondue in the world.', 'Population 7.3 million (July 2003 EST.) Official languages -German, French, Italian, and Romansh. Capital: Bern Major cities Zurich, Basle, Geneva, Berne and Lausanne Zurich: Largest city, financial and industrial center Telephone country prefix- 41 Switzerland Currency – Swiss Franc'),
(9, 'UNITED STATES', 'country/us.jpg', 'Merit based scholarships and assistance & numerous study choices', 'America is a Premier destination for international students owing to its strong economy, vibrant campus life and the variety, flexibility and quality academic options it offers. From fabulous cities to beautiful natural parks, you are sure to have a spell bound life in the US.', 'United states is the world’s third-largest country consisting of 50 states, a federal district, five major unincorporated territories, 326 Indian reservations, and nine minor outlying islands. Capital–Washington, D.C. Number of universities- 3,216 Temperature: cold semi-arid climate in the interior upper western states and warm to the hot desert and semi-arid climates in the southwestern U.S. Official Languages: None at the federal level Currency: USD $'),
(10, 'ITALY', 'country/Italy.jpg', 'Best universities in world ranking\'s & highly job centric courses with stay back.', 'Italy is in the league of world’s most sought-after study abroad destinations, thanks to the stellar reputation of its educational institutions. Italy is counted among the eight most industrialized countries in the world with a strong manufacturing industry and robust network of scientific parks, offering ample scope for cutting edge research and job opportunities in diverse fields. Its world heritage sites, varied land and seascapes, easy going people, fashion and fabulous food makes Italy truly irresistible for international students.', 'Name : Repubblica Italiana (Italian Republic) Climate : Temperate climate with regional variations Population : 61.3 million (2013) Capital : Rome Government : Democracy, Republic GDP : 2071.31 billion US dollars (2013) Language : Italian as well as German, French and Latin in some regions in Northern Italy Currency : Euro Number of universities : 89'),
(11, 'DENMARK', 'country/Denmark.jpg', 'The happiest country on planet earth, offers a truly world class learning experience.', 'Denmark, the happiest country on planet earth, offers a truly world class learning experience that blends academic excellence with an innovative culture for both teaching and research, minus the high pressure environment one would generally associate with higher studies abroad. With over a thousand years of history and culture and vast picturesque Scandinavian landscape to explore, each and every second of your stint as an international student in Denmark is sure to be real fun and worth cherishing for a lifetime.', 'Geographic region- Scandinavia Capital- Copenhagen 1,280,371 (2016) Area- 43,560 square kilometers Population- 5,707,251 (2016) Climate – Temperate climate, characterized by mild winters and cool summers Official Languages – Danish, Faroese, Greenlandic, Germa Form of Government –Constitutional monarchy Other major cities- Aarhus 264.716, Odense 175.245 & Aalborg 112.194 (2016) Currency- Danish Kroner Country calling code +45 Gross domestic product- DKK 1,944 billion (2014) Key industries – machinery and instruments, meat and dairy products pharmaceuticals, furniture and design, windmill Major companies – Møller- Maersk, Novo Nordisk, Carlsberg, TDC, Coloplast Memberships – UN, OECD, EU, Nato, Schengen, OSCE, IMF, WTO and others.'),
(12, 'SOUTH KOREA', 'country/South_korea.jpg', 'Highly competent education system. Excellent part-time study opportunities & stay back.', 'South Korea has earned a name for itself as the “Asian power house” not only for its fastest growing economy but also for its pioneering role in offering world class education. It is home to some of the most highly rated universities of the world, known for their international perspective and research offerings that churn out the best of professionals in diverse domains. If you think there is nothing beyond studies in South Koreas, you are in for a big surprise, as apart from the charm of its hi-tech cities; South Korea has its share of rugged ranges, deep valleys, pristine coastline and picturesque country sides that is sure to captivate you beyond any measure.', 'Capital: Seoul Area: 99,250 square kilometers Language: Korean, English Dialing code- + 82 Currency :South Korean won GDP per Capita: U.S. $19,600 Industry: Electronics, automobile production, chemicals, shipbuilding, steel, textiles'),
(13, 'BULGARIA', 'country/Bulgaria.jpg', 'Less tuition fees, excellent quality of teaching, sample internships & job opportunities.', 'Study in Bulgaria and experience the excellent quality of education and build a career on strong educational fundamentals that Bulgaria offers all at affordable fees that one would not normally associate with a European nation. If you are an avid travel buff there are limitless opportunities to explore beautiful landscapes, beaches and natural springs along the length and breadth of Bulgaria.', 'Capital: Sofia Area: 110,994 square kilometres (42,855 square miles) Language: Bulgarian Religion: Bulgarian Orthodox, Muslim Currency: Lev GDP per Capita: U.S. $6,500 Literacy Percent: 92'),
(14, 'FRANCE', 'country/France.jpg', 'Less tuition fees, excellent quality of teaching, sample internships & job opportunities.', 'France has a lot to offer to an international student be it in terms of its matchless world class education which is in tune with global job requirements , intellectual and artistic heritage or mesmerizing scenery. France has in store for you rich culture, fabulous food , priceless architecture and endless number of cafes, museums, galleries and cinemas offering an unparalleled experience all while you earn that priceless French qualification.', 'Name : French Republic Capital : Paris Largest City : Paris Population : 65,350,000 (2012) GDP : 2734.95 billion US dollars Currency : Euro Major Languages : French Climate : Mild temperate climate throughout the year with seasonal variations Number of universities : 87'),
(15, 'MALAYSIA', 'country/Malaysia.jpg', 'European degree/masters at economical cost & relatively low cost of living.', 'Malaysia is a country of contrasts, both in terms of culture and geography. It is a powerhouse of business and trade in Southeast Asia. Malaysia has carved a niche for itself as the centre of academic excellence in the region. Excellent quality of living, affordable study costs and multiculturalism makes Malaysia one of the most irresistible study options for international students.', 'Malaysia comprises of Peninsular Malaysia, and the states of Sabah and Sarawak on the island of Borneo. Area 329,758 square km Population 29.95 million Capital city- Kuala Lumpur Currency The currency is Ringgit Malaysia and is written as RM or MYR. GDP per capita: $17,500 (2013 EST.) Weather – Tropical weather year-round. Temperatures range from 21ºC (70ºF) to 32ºC (90ºF).'),
(16, 'NETHERLAND', 'country/Netherland.jpg', 'Globally recognized qualifications, scholarships & bursaries', 'Study in Holland, one of the wealthiest nations of the world which is home to many global brands. Holland has a highly respected higher education system known for its scientific and engineering programs offered in English that churns out highly employable individuals. It is not that Holland is all work and no play. For the ardent traveller in you, Holland is gifted with picturesque country sides and vibrant cities lined with strings of cafes, art galleries and historic monuments one can cover on a bicycle. To boot, excellent transport links to other European countries makes it affordable to visit popular destinations such as Germany and France during your time of stay there.', 'Name: Netherlands Capital City: Amsterdam (780,152 pop.) surface area: 41,528 km² (18.41% water) Type of government: Constitutional monarchy – parliamentary democracy Population: 16,805,037 (2013 EST.) Largest Cities: Amsterdam, Rotterdam, The Hague, Utrecht, Eindhoven, Tilburg, Groningen, Breda, Apeldoorn, Nijmegen Currency: Euro GDP per capita: $42,300 (2012 EST.) Language: Dutch (official), Frisian (official) Industry: food processing, petroleum refining, manufacture of chemicals, electrical machinery, metal products, and electronics.'),
(17, 'RUSSIA', 'country/Russia.jpg', 'Great campuses and state of the art facilities. Cost effective tuition fees.', 'Russia is a hospitable and inviting country. Geographically the biggest country on the planet, Russia has in store something for everyone. Beyond Bears, vodka, ballet, and Easter eggs, this erstwhile part of the now-defunct Soviet Union is a mighty power in the international political order. Russia, as a top-notch education provider has heavily invested in research and universities and continues to do so with greater emphasis on English-taught courses. So whatever program you might choose to study in Russia it would be a solid investment for your future.', 'Country name- Russian Federation Capital- Moscow Nature of Government- Federation and semi-presidential republic Main cities- Moscow, Saint Petersburg, Yekaterinburg, Novosibirsk Official Language- Russian Currency- Russian ruble Population- 142,470,272 (July 2014 EST.) Total area -17,075,400 square kilometres or 6,601,668 square miles. Telephone code- + 7 Climate-Highly continental Economy- Upper-middle income mixed economy with state ownership in strategic areas of the economy Key industries- Oil and gas, mining, aircraft building, aerospace production, weapons and military machinery manufacture, electric engineering, automotive transport, road and agriculture machinery production etc'),
(18, 'UAE', 'country/UAE.jpg', 'Presence of top International and local institutions. Cost effective International programs.', 'With the world’s most prestigious universities, setting up their state of the art campuses, UAE is fast turning into an attractive study destination for students from all over the world, looking for international qualifications, ranging from Diplomas to Undergraduate and Post Graduate degrees at relatively economical fees. UAE with its promising economy, excellent career avenues are open in diverse sectors for successful pass outs.', 'Official name- United Arab Emirates Capital: Abu Dhabi Area: 77,700 square kilometers GDP per Capita: U.S. $22,100 UAE Currency: Dirham. Arab Emirate Dirham (Dhs. or AED) Official language: Arabic, English, Hindi, Farsi Core Industries –Petroleum & Natural gas, fishing, petrochemicals and construction materials'),
(19, 'SINGAPORE', 'country/Singapore.jpg', 'Business hub of Asia high ranked universities in the world. Institutions with industrial link.', 'Singapore is the premier education hub of Asia where tradition and modernity tastefully unite offering students a truly global educational experience.Singapore education is based on a broad base curriculum and global perspective that equips them to excel in the competitive job market.', 'Full name: Republic of Singapore Climate generally hot and humid. location: South eastern Asia, islands between Malaysia and Indonesia Language official languages Mandarin, Malay, Tamil and English Capital of Singapore: Singapore Currency: SGD (Singapore Dollar)'),
(20, 'PHILIPPINES', 'country/Philippines.jpg', 'Education gateway to countries like USA, Canada etc. High quality education with less fees.', 'The Philippines, officially known as the Republic of the Philippines, is an archipelago in Southeast Asia consisting of 7,641 islands. It is known for its rich history, diverse culture, and vibrant natural landscapes. The Philippines offers a unique study abroad experience with its blend of traditional and modern influences, making it an attractive destination for international students.', 'No Entrance Test. No Donation. High-quality education at economical fees. The medium of instruction is English. Follows the American curriculum (MD-American System). Modern teaching facilities. Eligible for USMLE (the United States Medical Licensing Examination) Part 1 after 2nd year of MD & Part 2\r\nafter the 4th year of MD. M.D degree is similar to MBBS degree and is recognized by the Medical Council of India after passing as\r\nscreening test. An MD holder from the Philippines apart from practicing in India has the opportunity to continue his/her\r\nhigher education and medical practice in USA/India. 1 out of every 10 graduates practicing in America is a medical graduate from the Philippines Education gateway to countries like USA /Canada etc. Tropical Climate Similar to that of India and hence similar disease conditions. Visa Processing time 3 months. Tuition Fee INR 2.5 lakhs per year. South Indian food is available. Rs.15,000/- to 18,000/- Per month inclusive of food & accommodation Total Expense of Studies – 15,66,000/- (excluding food & accommodation) Ac twin sharing on-campus accommodation. Intake – November.');

-- --------------------------------------------------------

--
-- Table structure for table `app_course`
--

CREATE TABLE `app_course` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `fees` longtext NOT NULL,
  `institute_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_course`
--

INSERT INTO `app_course` (`id`, `name`, `fees`, `institute_id`) VALUES
(1, 'Civil Engineering', 'CAD 15000 per year', 1),
(2, 'Business Administration', 'CAD 20000 per year', 2),
(3, 'Biomedical Science', 'CAD 18000 per year', 3),
(4, 'Graphic Design', 'CAD 14000 per year', 4),
(5, 'Physics', 'CAD 16000 per year', 5),
(6, 'Environmental Management', 'CAD 17000 per year', 6),
(7, 'Mechanical Engineering', 'CAD 15500 per year', 1),
(8, 'Finance', 'CAD 19000 per year', 2),
(9, 'Public Health', 'CAD 18500 per year', 3),
(10, 'Interior Design', 'CAD 14500 per year', 4),
(11, 'Computer Science', '£11,000 per year', 7),
(12, 'Artificial Intelligence', '£13,000 per year', 7),
(13, 'Physics', '£10,000 per year', 8),
(14, 'Quantum Mechanics', '£12,000 per year', 8),
(15, 'Mechanical Engineering', '£14,000 per year', 9),
(16, 'Electrical Engineering', '£15,000 per year', 9),
(17, 'Bachelor of Business Administration', 'Bachelor of Business Administration', 10),
(18, 'Bachelor of Business Administration\'', '$25,000 per year', 11),
(19, 'Bachelor of Laws (LLB)', '$27,000 per year', 12),
(21, 'Bachelor of Engineering (Software)', 'AUD 32,000 per year', 14),
(22, 'Bachelor of Business Administration', 'AUD 30,000 per year', 15),
(23, 'Master of Business Analytics', 'AUD 35,000 per year', 16),
(24, 'Master of Engineering (Civil)', 'AUD 33,000 per year', 17),
(25, 'Bachelor of Business Administration', 'NZD 20,000 per year', 18),
(26, 'Bachelor of Arts (Hons) in English', 'NZD 18,000 per year', 19),
(27, 'Bachelor of Medicine and Surgery', 'NZD 25,000 per year', 20),
(28, 'Computer Science', 'NZD 20,000 per year', 21),
(29, 'Engineering', 'NZD 22,000 per year', 21),
(30, 'Art and Design', 'NZD 19,000 per year', 22),
(31, 'Business Administration', 'EUR 10,000 per year', 23),
(32, 'Art Histor', 'EUR 9,000 per year', 24),
(33, 'Civil Engineering', 'EUR 10,500 per year', 25),
(34, 'Medicine', 'EUR 15,000 per year', 26),
(35, 'Computer Science', 'EUR 11,000 per year', 25),
(36, 'Environmental Studies', 'EUR 10,500 per year', 24),
(37, 'Computer Science', '10000 SEK per semester', 27),
(38, 'Economics', '12000 SEK per semester', 28),
(39, 'Mechanical Engineering', '11000 SEK per semester', 27),
(40, 'Business Administration', '13000 SEK per semester', 28),
(41, 'Art History', '9000 SEK per semester', 27),
(42, 'Political Science', '9500 SEK per semester', 28),
(43, 'Computer Science\'', '5000 EUR', 29),
(44, 'Electrical Engineering', '5500 EUR', 29),
(45, 'Medicine', '7000 EUR', 31),
(46, 'Physics', '4800 EUR', 32),
(47, 'Mechanical Engineering', '6000 EUR', 33),
(48, 'Law', '6500 EUR', 34),
(49, 'Computer Science', 'CHF 10,000 per semester', 35),
(50, 'Medicine', 'CHF 10,000 per semester', 36),
(51, 'Data Science', 'CHF 12,000 per semester', 37),
(52, 'Electrical Engineering', 'CHF 11,000 per semester', 38),
(53, 'Law', 'CHF 14,000 per semester', 39),
(54, 'Business Administration', 'CHF 13,000 per semester', 40),
(55, 'MBA Program', '$150,000 per year', 41),
(56, 'Master of Science in Management', '$130,000 per year', 42),
(57, 'Bachelor of Science in Computer Science', '$55,000 per year', 43),
(58, 'Master of Engineering', '$60,000 per year', 44),
(59, 'Ph.D. in Engineering\'', '$50,000 per year', 45),
(60, 'Executive MBA Program', '$175,000 total program cost', 46),
(61, 'Art History', '5000 EUR', 47),
(62, 'Painting Techniques', '5500 EUR', 47),
(63, 'Mechanical Engineering', '6000 EUR', 48),
(64, 'Civil Engineering', '6200 EUR', 48),
(65, 'Computer Science', '5800 EUR', 48),
(66, 'Italian Literature', '5200 EUR', 47),
(67, 'Computer Science', '5000 EUR', 49),
(68, 'Literature Studies', '4500 EUR', 50),
(69, 'International Business', '5500 EUR', 51),
(70, 'Medicine', '6000 EUR', 52),
(71, 'Power Systems Engineering', '5200 EUR', 53),
(72, 'Structural Engineering', '5100 EUR', 54),
(73, 'Korean Language Program', '1000 USD per semester', 55),
(74, 'Global Business Program', '1500 USD per semester', 56),
(75, 'International Studies', '1200 USD per semester', 57),
(76, 'East Asian Studies', '1700 USD per semester', 57),
(77, 'Computer Science', '15000 EUR per year', 58),
(78, 'Business Administration', '5000 EUR per year', 59),
(79, 'Mechanical Engineering', '14000 EUR per year', 60),
(80, 'International Law\'', '25000 EUR per year', 61),
(81, 'Fine Arts', '5000 EUR per year', 62),
(82, 'Medicine', '25000 EUR per year', 63),
(83, 'Physics', '2000 EUR/year', 64),
(84, 'Chemistry', '2200 EUR/year', 64),
(85, 'History of Art', '1800 EUR/year', 65),
(86, 'Music', '2100 EUR/year', 65),
(87, 'Computer Science', '2500 EUR/year', 66),
(88, 'Mechanical Engineering', '2400 EUR/year', 66),
(89, 'Philosophy', '1900 EUR/year', 67),
(90, 'Literature', '2000 EUR/year', 67),
(91, 'Business Administration', '3000 EUR/year', 68),
(92, 'Economics', '2800 EUR/year', 68),
(93, 'Medicine', '3500 EUR/year', 69),
(94, 'Nursing', '3200 EUR/year', 69),
(95, 'Bachelor of Computer Science', '5000 USD/year', 70),
(96, 'Master of Data Science', '7000 USD/year', 70),
(97, 'Bachelor of Mechanical Engineering', '6000 USD/year', 71),
(98, 'Master of Civil Engineering', '8000 USD/year', 71),
(99, 'Bachelor of Business Administration', '5500 USD/year', 72),
(100, 'Master of Finance', '7500 USD/year', 72),
(101, 'Bachelor of Arts in English Literature', '4500 USD/year', 73),
(102, 'Master of Fine Arts', '6500 USD/year', 73),
(103, 'Physics', '€10,000 per year', 74),
(104, 'Chemistry', '€11,000 per year', 74),
(105, 'History', '€9,500 per year', 75),
(106, 'Philosophy', '€8,000 per year', 75),
(107, 'Civil Engineering', '€12,000 per year', 77),
(108, 'Mechanical Engineering', '€13,000 per year', 76),
(109, 'Quantum Mechanics', '5000 USD', 78),
(110, 'Thermodynamics', '4500 USD', 78),
(111, 'Organic Chemistry', '4800 USD', 79),
(112, 'Inorganic Chemistry', '4800 USD', 79),
(113, 'Microeconomics', '5200 USD', 80),
(114, 'Macroeconomics', '5100 USD', 80),
(115, 'General Medicine', '5500 USD', 81),
(116, 'Surgery', '6000 USD', 81),
(117, 'Business Managemen', 'AED 50,000 per year', 82),
(118, 'Marketing', 'AED 45,000 per year', 82),
(119, 'Computer Science', 'AED 55,000 per year', 83),
(120, 'Software Engineering', 'AED 60,000 per year', 83),
(121, 'Mechanical Engineering', 'AED 65,000 per year', 84),
(122, 'Civil Engineering', 'AED 70,000 per year', 84),
(123, 'Medicine', 'AED 100,000 per year', 85),
(124, 'Nursing', 'AED 40,000 per year', 85),
(125, 'Bachelor of Computing in Computer Science', 'SGD 37,850 per year', 86),
(126, 'Bachelor of Computing in Information Systems', 'SGD 37,850 per year', 86),
(127, 'Bachelor of Arts in Economics', 'SGD 28,800 per year', 87),
(128, 'Bachelor of Engineering in Mechanical Engineering\'', 'SGD 36,830 per year', 88),
(129, 'Bachelor of Engineering in Electrical and Electronic Engineering', 'SGD 36,830 per year', 88),
(130, 'Bachelor of Science in Biological Sciences', 'SGD 36,830 per year', 89),
(131, 'Bachelor of Science in Computer Science', 'PHP 50,000 per semester', 90),
(132, 'Bachelor of Science in Civil Engineering', 'PHP 45,000 per semester', 90),
(133, 'Bachelor of Arts in Communication Arts', 'PHP 40,000 per semester', 91),
(134, 'Bachelor of Arts in Psychology', 'PHP 42,000 per semester', 91),
(135, 'Bachelor of Science in Management', 'PHP 55,000 per semester', 93),
(136, 'Bachelor of Arts in Economics', 'PHP 48,000 per semester', 92),
(137, 'Bachelor of Science in Information Technology', 'PHP 52,000 per semester', 94),
(138, 'Bachelor of Science in Business Administration', 'PHP 50,000 per semester', 95);

-- --------------------------------------------------------

--
-- Table structure for table `app_coursematerial`
--

CREATE TABLE `app_coursematerial` (
  `id` bigint(20) NOT NULL,
  `description` longtext NOT NULL,
  `textbooks` varchar(100) NOT NULL,
  `video_tutorial` varchar(100) NOT NULL,
  `date_created` datetime(6) NOT NULL,
  `name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_coursematerial`
--

INSERT INTO `app_coursematerial` (`id`, `description`, `textbooks`, `video_tutorial`, `date_created`, `name`) VALUES
(1, 'German, known as Deutsch in its native form, is a West Germanic language predominantly spoken in Germany, Austria, Switzerland, Liechtenstein, and parts of Italy, Belgium, and Luxembourg. It belongs to the Indo-European language family and is closely related to English, Dutch, and the Scandinavian languages. Here are some key aspects of the German language:', 'textbooks/ielts1.pdf', 'course_videos/germanlanguage.mp4', '2024-06-17 17:18:26.309108', 'German Language'),
(2, 'The Test of English as a Foreign Language (TOEFL) is a standardized test designed to measure the English language proficiency of non-native speakers. It is widely accepted by universities, colleges, and institutions in English-speaking countries, primarily in the United States, Canada, Australia, and the United Kingdom, as part of their admissions process. Here are key details about the TOEFL', 'textbooks/ielts1_UiQwgFn.pdf', 'course_videos/TOEFL_Exam.mp4', '2024-06-17 17:33:40.203845', 'TOEFL'),
(3, 'The Pearson Test of English (PTE) is an English language proficiency test designed for non-native English speakers who wish to study, work, or migrate to English-speaking countries. Administered by Pearson, the test assesses the four main language skills: listening, reading, speaking, and writing. Here’s a detailed description of the PTE exam', 'textbooks/ielts1_lh0j1h5.pdf', 'course_videos/PTE_Exam.mp4', '2024-06-17 17:33:41.504439', 'PTE'),
(4, 'The Occupational English Test (OET) is an English language proficiency examination tailored specifically for healthcare professionals who seek to register and practice in English-speaking countries. It is recognized by regulatory healthcare bodies and universities in countries such as the UK, Australia, New Zealand, Singapore, and Dubai.', 'textbooks/ielts1_jTjoaNS.pdf', 'course_videos/OET_Exam.mp4', '2024-06-17 17:33:42.914166', 'OET'),
(5, 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking. Here’s an overview of the typical materials included in an IELTS preparation course:', 'textbooks/ielts1_aoHcUBv.pdf', 'course_videos/IELTS.mp4', '2024-06-17 17:34:01.021851', 'IELTS');

-- --------------------------------------------------------

--
-- Table structure for table `app_examregistration`
--

CREATE TABLE `app_examregistration` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `candidate_id` varchar(50) DEFAULT NULL,
  `contact_number` varchar(15) NOT NULL,
  `email` varchar(254) NOT NULL,
  `dob` date NOT NULL,
  `mother_tongue` varchar(50) NOT NULL,
  `education` varchar(100) NOT NULL,
  `passport_number` varchar(50) NOT NULL,
  `passport_expiry` date NOT NULL,
  `country_preferred` varchar(50) NOT NULL,
  `study_plan` varchar(100) NOT NULL,
  `nationality` varchar(50) NOT NULL,
  `exam_type` varchar(10) NOT NULL,
  `test_location` varchar(100) NOT NULL,
  `test_date` date NOT NULL,
  `time_slot` varchar(20) NOT NULL,
  `pte_id` varchar(50) DEFAULT NULL,
  `ielts_id` varchar(50) DEFAULT NULL,
  `passport_upload` varchar(100) NOT NULL,
  `address` longtext NOT NULL,
  `comments` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_examregistration`
--

INSERT INTO `app_examregistration` (`id`, `name`, `candidate_id`, `contact_number`, `email`, `dob`, `mother_tongue`, `education`, `passport_number`, `passport_expiry`, `country_preferred`, `study_plan`, `nationality`, `exam_type`, `test_location`, `test_date`, `time_slot`, `pte_id`, `ielts_id`, `passport_upload`, `address`, `comments`) VALUES
(1, 'Prajil', NULL, '7902210559', 'prajilprabhan924@gmail.com', '2003-06-26', 'Malayalam', 'PG', '12345678987654', '2034-06-07', 'CANADA', 'nothing', 'INDIA', 'IELTS', 'kayamkulam', '2024-06-19', '8:00 AM', NULL, NULL, 'djando.pdf', 'nothing', 'nothing'),
(2, 'Prajil', NULL, '7902210559', 'prajilprabhan924@gmail.com', '2003-06-26', 'Malayalam', 'PG', '12345678987654', '2034-06-07', 'CANADA', 'nothing', 'INDIA', 'IELTS', 'kayamkulam', '2024-06-19', '8:00 AM', NULL, NULL, 'djando.pdf', 'nothing', 'nothing');

-- --------------------------------------------------------

--
-- Table structure for table `app_experience`
--

CREATE TABLE `app_experience` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `address` varchar(200) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `message` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_experience`
--

INSERT INTO `app_experience` (`id`, `name`, `email`, `address`, `phone`, `message`) VALUES
(1, 'Prajil P', 'prajilprabhan924@gmail.com', 'null', '07902210559', 'nice experience with flyhigh thank you flyhigh'),
(2, 'Prajil P', 'prajilprabhan924@gmail.com', 'null', '07902210559', 'nice experience with flyhigh thank you flyhigh'),
(3, 'Prajil P', 'prajilprabhan924@gmail.com', '', '', 'oiwqhfoiqwht'),
(5, 'Prajil P', 'prajilprabhan924@gmail.com', 'kayamkulam', '07902210559', 'proper guidence '),
(6, 'krishnan', 'k@123', '', '', 'i am here');

-- --------------------------------------------------------

--
-- Table structure for table `app_institute`
--

CREATE TABLE `app_institute` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `university_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_institute`
--

INSERT INTO `app_institute` (`id`, `name`, `university_id`) VALUES
(1, 'Faculty of Engineering', 1),
(2, 'Sauder School of Business', 1),
(3, 'Faculty of Medicine', 2),
(4, 'School of Art and Design', 2),
(5, 'Faculty of Science', 3),
(6, 'School of Environmental Studies', 3),
(7, 'Institute of Computer Science', 4),
(8, 'Institute of Physics', 5),
(9, 'Institute of Engineering', 6),
(10, 'Business School', 7),
(11, 'Business School', 8),
(12, 'Law School', 9),
(14, 'ANU College of Engineering and Computer Science', 9),
(15, 'ANU College of Business and Economics', 9),
(16, 'Melbourne Business School', 11),
(17, 'Melbourne School of Engineering', 11),
(18, 'School of Business', 12),
(19, 'Faculty of Arts', 12),
(20, '\"School of Medicine', 13),
(21, 'Auckland Institute of Technology', 12),
(22, 'Otago Polytechnic', 13),
(23, 'School of Business', 14),
(24, 'Faculty of Arts', 14),
(25, 'College of Engineering', 15),
(26, 'School of Medicine', 15),
(27, 'Stockholm Institute of Technology', 16),
(28, 'Uppsala School of Economics', 17),
(29, 'School of Electrical Engineering and Computer Science', 18),
(30, 'School of Architecture', 18),
(31, 'Faculty of Medicine', 19),
(32, 'Department of Physics', 20),
(33, 'Faculty of Mechanical Engineering', 21),
(34, 'Faculty of Law', 22),
(35, 'Faculty of Science', 23),
(36, 'Faculty of Medicine', 23),
(37, 'Computer Science Department', 24),
(38, 'Electrical Engineering Department', 24),
(39, 'Faculty of Law', 25),
(40, 'Faculty of Economics', 25),
(41, 'Harvard Business School', 26),
(42, 'Stanford Graduate School of Business', 27),
(43, 'MIT School of Engineering', 28),
(44, 'UC Berkeley College of Engineering', 29),
(45, 'Caltech Division of Engineering and Applied Science', 30),
(46, 'University of Chicago Booth School of Business', 31),
(47, 'School of Arts', 32),
(48, 'Engineering School', 32),
(49, 'Faculty of Science', 33),
(50, 'Faculty of Humanities', 33),
(51, 'School of Business and Social Sciences', 34),
(52, 'Faculty of Health Sciences', 34),
(53, 'Department of Electrical Engineering', 35),
(54, 'Department of Civil Engineering', 35),
(55, 'Language Education Institute', 36),
(56, 'International Summer Institute', 37),
(57, 'Yonsei International Campus', 38),
(58, 'Faculty of Mathematics and Informatics', 42),
(59, 'Faculty of Economics', 43),
(60, 'Faculty of Engineering', 44),
(61, 'Faculty of Law', 45),
(62, 'Faculty of Arts', 46),
(63, 'Faculty of Medicine', 47),
(64, 'Institute of Science', 48),
(65, 'Institute of Arts', 48),
(66, 'Institute of Technology', 49),
(67, 'Institute of Humanities', 49),
(68, 'Institute of Business', 50),
(69, 'Institute of Medicine', 50),
(70, 'Faculty of Computer Science', 51),
(71, 'Faculty of Engineering', 51),
(72, 'Faculty of Business', 52),
(73, 'Faculty of Arts', 52),
(74, 'Faculty of Science', 53),
(75, 'Faculty of Humanities', 53),
(76, 'Faculty of Engineering', 54),
(77, 'Faculty of Architecture', 54),
(78, 'Institute of Physics', 55),
(79, 'Institute of Chemistry', 55),
(80, 'Institute of Economic', 56),
(81, 'Institute of Medicine', 56),
(82, 'Institute of Business Administration', 57),
(83, 'Institute of Computer Science', 57),
(84, 'Institute of Engineering', 58),
(85, 'Institute of Medicine', 58),
(86, 'School of Computing', 59),
(87, 'Faculty of Arts and Social Sciences', 59),
(88, 'College of Engineering', 60),
(89, 'School of Biological Sciences', 60),
(90, 'College of Engineering', 61),
(91, 'College of Arts and Sciences', 61),
(92, 'School of Social Sciences', 62),
(93, 'School of Management', 62),
(94, 'College of Computer Studies', 63),
(95, 'College of Business', 63);

-- --------------------------------------------------------

--
-- Table structure for table `app_jobvacancy`
--

CREATE TABLE `app_jobvacancy` (
  `id` bigint(20) NOT NULL,
  `job_title` varchar(200) NOT NULL,
  `company_name` varchar(200) NOT NULL,
  `job_type` varchar(200) NOT NULL,
  `job_description` longtext NOT NULL,
  `salary_range` varchar(200) NOT NULL,
  `application_deadline` date NOT NULL,
  `contact_info` varchar(200) NOT NULL,
  `country_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_jobvacancy`
--

INSERT INTO `app_jobvacancy` (`id`, `job_title`, `company_name`, `job_type`, `job_description`, `salary_range`, `application_deadline`, `contact_info`, `country_id`) VALUES
(1, 'Part-Time Barista', 'Coffee House Co.', 'Part-Time', 'Looking for a friendly and efficient barista to join our team. Responsibilities include preparing coffee drinks, serving customers, and maintaining cleanliness.', '£8-£10 per hour', '2024-10-16', 'hr@coffeehouse.co.uk', 2),
(2, 'Library Assistant', 'City Library', 'Part-Time', 'Seeking a reliable library assistant to help with shelving books, assisting patrons, and managing checkouts. Prior library experience is a plus.', '£9-£11 per hour', '2024-08-09', 'jobs@citylibrary.uk', 2),
(3, 'Retail Associate', 'Fashion Outlet', 'Part-Time', 'Hiring a retail associate to provide excellent customer service, manage inventory, and handle sales transactions. Flexible hours available', '£10-£12 per hour', '2024-07-25', 'careers@fashionoutlet.uk', 2),
(4, 'Waiter/Waitress', 'Gourmet Bistro', 'Part-Time', 'Join our team as a waiter/waitress to provide top-notch service to our guests. Responsibilities include taking orders, serving food, and ensuring a pleasant dining experience.', '£8-£10 per hour plus tips', '2024-08-09', 'apply@gourmetbistro.co.uk', 2),
(5, 'Teaching Assistant', 'Local Tutoring Center', 'Part-Time', 'We are looking for a teaching assistant to help support our tutors and students. Duties include preparing materials, assisting with lessons, and providing individual support to students.', '£10-£13 per hour', '2024-09-26', 'recruitment@tutoringcenter.uk', 2),
(6, 'Part-Time Barista', 'Maple Cafe', 'Part-Time', 'Prepare and serve coffee and other beverages, maintain cleanliness of the cafe, and assist customers with their orders.', 'CAD 15-18 per hour', '2024-08-15', 'jobs@maplecafe.ca', 1),
(7, 'Retail Sales Associate', 'Urban Outfitters', 'Part-Time', 'Assist customers with purchases, restock shelves, and maintain store cleanliness.', 'CAD 14-16 per hour', '2024-09-19', 'careers@urbanoutfitters.ca', 1),
(8, 'Library Assistant', 'Downtown Public Library', 'Part-Time', 'Assist with shelving books, helping patrons, and managing the front desk during evening hours.', 'CAD 14-17/hour', '2024-08-15', 'apply@downtownlibrary.ca', 1),
(9, 'Retail Sales Associate', 'Maple Leaf Clothing', 'Part-Time', 'Provide customer service, handle transactions, and assist with inventory management in a busy retail environment.\",\r\n    salary_range=\"CAD 16-20/hour\",', 'CAD 16-20/hour', '2024-09-16', 'careers@mapleleafclothing.ca', 1),
(10, 'Wait Staff', 'Sunset Bistro\"', 'Part-Time', 'Serve food and beverages to customers, take orders, and ensure a pleasant dining experience. Evening and weekend shifts available.', 'CAD 15-18/hour + tips', '2024-08-20', 'jobs@sunsetbistro.ca', 1),
(11, 'Event Coordinator Assistant', 'Aussie Events', 'Part-Time', 'Assist in the planning and execution of various events and parties. Responsibilities include setup, coordination, and teardown.', 'AUD 20-25 per hour', '2024-07-17', 'contact@aussieevents.com', 3),
(12, 'Party Host', 'Party Pros', 'Part-Time', 'Host and manage parties for clients, ensuring a fun and safe environment. Duties include entertaining guests and managing event flow.', 'AUD 22-27 per hour\"', '2024-06-22', 'jobs@partypros.com.au', 3),
(13, 'Catering Assistant', 'Sydney Catering Co.', 'Part-Time', 'Assist with the preparation and serving of food at events and parties. Responsibilities include food setup, service, and cleanup.', 'AUD 18-23 per hour', '2024-09-18', 'hr@sydneycateringco.com', 3),
(14, 'DJ Assistant', 'Part-time', 'Part-Time', 'Assist the DJ with setup, operation, and teardown of sound equipment at parties and events. Help manage playlists and interact with the crowd.', 'AUD 20-30 per hour', '2024-06-29', 'info@melbournebeats.com', 3),
(15, 'Photobooth Operator', 'Fun Snaps', 'Part-Time', 'Set up and operate a photobooth at events and parties. Engage with guests, ensure smooth operation, and manage photo prints and digital files.', 'AUD 19-24 per hour', '2024-08-15', 'apply@funsnaps.com.au', 3),
(16, 'Part-Time Barista', 'Kiwi Coffee House', 'Part-Time', 'Looking for a friendly and reliable barista to join our team. Must have previous experience.', 'NZD 20-25/hour', '2024-08-20', 'jobs@kiwicoffeehouse.nz', 4),
(17, 'Retail Assistant', 'Auckland Fashion Store', 'Part-Time', 'We are seeking a part-time retail assistant with excellent customer service skills. Weekend availability required.', 'NZD 18-22/hour', '2024-06-27', 'careers@aklfashion.nz', 4),
(18, 'Tutor for High School Students', 'Learn & Grow Tutoring', 'Part-Time', 'Join our team of tutors helping high school students in subjects like Math and Science. Flexible hours.', 'NZD 25-30/hour', '2024-10-17', 'tutors@learnandgrow.nz', 4),
(19, 'Waitstaff', 'Ocean View Restaurant', 'Part-Time', 'We are looking for part-time waitstaff to provide excellent service to our customers. Prior experience is a plus.', 'NZD 20-23/hour', '2024-06-26', 'hr@oceanviewrestaurant.nz', 4),
(20, 'Library Assistant', 'Wellington City Library', 'Part-Time', 'Seeking a part-time library assistant to help with shelving books and assisting patrons. Must be detail-oriented.', 'NZD 18-21/hour', '2024-10-11', 'libraryjobs@wcl.nz', 4),
(21, 'Part-Time Barista', 'Dublin Coffee House', 'Part-Time', 'Looking for an enthusiastic barista to join our team. Experience preferred but not required.\"', '€10-€12 per hour', '2024-08-19', 'jobs@dublincoffee.ie', 5),
(22, 'Retail Assistant', 'Galway Retail Store', 'Part-Time', 'Seeking a friendly and reliable retail assistant to help with sales and customer service.', '€9-€11 per hour', '2024-08-10', 'careers@galwayretail.ie', 5),
(23, 'Part-Time Tutor', 'Cork Tutoring Services', 'Part-Time', 'Part-time tutor needed for primary and secondary school subjects. Flexible hours.', '€15-€20 per hour', '2024-08-29', 'tutoring@corktutors.ie', 5),
(24, 'Library Assistant', '\"Limerick Public Library', 'Part-Time', 'Assist with library operations, including shelving books and helping patrons.', '€12-€14 per hour', '2024-09-26', 'hr@limericklibrary.ie', 5),
(25, 'Event Staff', 'Dublin Event Management', 'Part-Time\"', 'Join our team for various events across Dublin. Duties include setup, ticketing, and customer service.', '€10-€13 per hour', '2024-06-25', 'events@dublinem.ie', 5),
(26, 'Part-Time Research Assistant', 'Stockholm University', 'Part-Time', 'Assist with research projects and data analysis for the Department of Economics.', 'SEK 150 - SEK 200 per hour', '2024-12-18', 'jobs@stockholmuniversity.se', 6),
(27, 'Customer Service Representative', 'IKEA', 'Part-Time', 'Provide customer support and assistance in the store and online.', 'SEK 120 - SEK 180 per hour', '2024-09-12', 'careers@ikea.se', 6),
(28, 'Barista', 'Espresso House', 'Part-Time', 'Prepare and serve coffee beverages, maintain a clean and organized workspace.', 'SEK 110 - SEK 160 per hour', '2024-09-19', 'hr@espressohouse.se', 6),
(29, 'Library Assistant', 'Lund University', 'Part-Time', 'Assist with organizing books, helping students find resources, and maintaining library records.', 'SEK 140 - SEK 190 per hour', '2024-10-23', 'library.jobs@lu.se', 6),
(30, 'English Tutor', 'Private Language School', 'Part-Time', 'Teach English to non-native speakers, prepare lesson plans, and evaluate student progress', 'SEK 130 - SEK 180 per hour', '2024-09-25', '\"tutors@languageschool.se', 6),
(31, 'Library Assistant', 'Berlin City Library', 'Part-Time', 'Assist with shelving books, managing records, and helping patrons.', '€12 - €15 per hour', '2024-08-28', 'jobs@berlincitylibrary.de', 7),
(32, 'Retail Sales Associate', 'Munich Fashion Outlet', 'Part-Time', 'Assist customers, manage inventory, and handle sales transactions.', '€10 - €14 per hour', '2024-10-01', 'careers@munichfashion.de', 7),
(33, 'Barista', 'Frankfurt Coffee House', 'Part-Time', 'Prepare and serve coffee, handle customer orders, and maintain cleanliness', '€11 - €13 per hour', '2024-09-30', 'apply@frankfurtcoffeehouse.de', 7),
(34, 'English Tutor', 'Hamburg Language Center', 'Part-Time', 'Teach English to students of various ages and proficiency levels', '€15 - €20 per hour', '2024-09-18', 'hr@hamburglanguagecenter.de', 7),
(35, 'Event Staff', 'Cologne Events Agency', 'Part-Time', 'Assist with setting up and managing events, handle guest inquiries, and provide support.', '€12 - €16 per hour', '2024-11-20', 'jobs@cologneevents.de', 7),
(36, 'Part-time Barista', 'wiss Coffee House', 'Part-Time\"', 'Looking for a friendly and reliable barista to work weekends and evenings', 'CHF 20-25 per hour', '2024-06-20', 'jobs@swisscoffeehouse.ch', 8),
(37, 'Library Assistant', 'Zurich Central Library', 'Part-Time', 'Assist with organizing books, helping visitors, and maintaining records.', 'CHF 18-22 per hour', '2024-10-22', 'library.jobs@zurichlibrary.ch', 8),
(38, 'Retail Sales Associate', 'Geneva Fashion Boutique', 'Part-Time\"', 'Provide customer service, manage inventory, and assist with sales.', 'CHF 22-28 per hour', '2024-10-16', 'careers@genevafashion.ch', 8),
(39, 'Event Staff', 'Swiss Event Planners', 'Part-Time', 'Help set up and manage events, coordinate with vendors, and assist guests.', 'CHF 25-30 per hour', '2024-11-13', 'hr@swissevents.ch', 8),
(40, 'Tour Guide', 'Bern City Tours', 'Part-Time', 'Conduct city tours for tourists, provide information on local history and attractions.', 'CHF 20-25 per hour', '2024-09-26', 'jobs@berntours.ch', 8),
(41, 'Library Assistant', 'City University Library', 'Part-Time', 's, providing customer service, and maintaining library records.', '$15 - $20 per hour', '2024-06-13', 'library.jobs@cityuniversity.edu', 9),
(42, 'Barista', 'Campus Coffee Shop', 'Part-Time', 'Prepare and serve coffee and other beverages, maintain a clean workspace, and provide excellent customer service.', '$12 - $18 per hour', '2024-10-23', 'jobs@campuscoffee.com', 9),
(43, 'Research Assistant', 'Department of Biology, State University', 'Part-Time', 'Assist with laboratory research, data collection, and analysis under the supervision of senior researchers.', '$18 - $25 per hour', '2024-09-25', 'research.jobs@stateuniversity.edu', 9),
(44, 'Tutor', 'Learning Center', 'Part-Time', 'Provide tutoring services in various subjects to help students improve their academic performance.', '$20 - $30 per hour', '2024-12-23', 'jobs@learningcenter.org', 9),
(45, 'Event Staff', 'University Events', 'Part-Time', 'Assist with setting up, managing, and cleaning up after university events such as lectures, conferences, and social gatherings.', '$15 - $22 per hour', '2024-10-22', 'events.jobs@university.edu', 9),
(46, 'Part-Time Barista', 'Café Roma', 'Part-Time', 'Looking for a friendly and enthusiastic barista to join our team. Responsibilities include making coffee, serving customers, and maintaining cleanliness.', 'Looking for a friendly and enthusiastic barista to join our team. Responsibilities include making coffee, serving customers, and maintaining cleanliness.', '2024-09-16', 'careers@caferoma.it', 10),
(47, 'Retail Assistant', 'Florence Fashion Boutique', 'Part-Time', 'Seeking a retail assistant to help with sales, customer service, and inventory management. Prior experience in retail is preferred.', '€9-€11 per hour', '2024-09-16', 'jobs@florencefashion.it', 10),
(48, 'English Tutor', 'Milan Language School', 'Part-Time', 'Hiring a part-time English tutor to teach students of various ages. Must be fluent in English and have teaching experience.', '€15-€20 per hour', '2024-07-17', 'apply@milanlanguageschool.it', 10),
(49, 'Tour Guide', 'Rome Historical Tours\"', 'Part-Time', 'Looking for a knowledgeable tour guide to lead groups through historical sites in Rome. Must have excellent communication skills and a passion for history.', '€12-€15 per hour', '2024-09-01', 'info@rometours.it', 10),
(50, 'Kitchen Assistant', '\"Venice Bistro', 'Part-Time', 'Seeking a kitchen assistant to help with food preparation and maintaining a clean kitchen. Previous kitchen experience is a plus.', '€8-€10 per hour', '2024-11-12', 'kitchenjobs@venicebistro.it', 10),
(51, 'Student Assistant - Marketing', 'Nordic Tech Solutions', 'Part-Time', 'Assist in developing marketing campaigns and social media strategies.', 'DKK 120-150 per hour', '2024-09-01', 'obs@nordictech.dk', 11),
(52, '\"Customer Service Representative', 'Copenhagen Coffee House', 'Part-Time', 'Handle customer inquiries, process orders, and provide excellent service.', 'DKK 130-160 per hour', '2024-11-26', 'hr@copenhagencoffee.dk', 11),
(53, 'Research Assistant - Biotechnology', 'BioDenmark Research Institute\"', 'Part-Time', 'Assist in conducting experiments and data analysis in biotechnology research.', 'DKK 140-170 per hour', '2024-10-01', 'info@biodenmarkresearch.dk', 11),
(54, 'English Tutor', 'StudyAbroad Language School', 'Part-Time', 'Teach English to international students in one-on-one or small group settings.', 'DKK 110-140 per hour', '2024-10-01', 'tutors@studyabroad.dk', 11),
(55, 'Administrative Assistant', 'ScanDan Business Solutions', 'Part-Time', 'Provide administrative support such as scheduling, filing, and office organization.', 'DKK 125-155 per hour', '2024-07-31', 'dmin@scandan.biz', 11),
(56, 'English Tutor\"', 'Global Education Center', 'Part-Time', 'Provide English language tutoring to elementary school students.', 'KRW 20,000 - KRW 25,000 per hour', '2024-09-01', '\"tutoring.center@email.com', 12),
(57, '\"Customer Service Assistant', 'Tech Solutions Co.', 'Part-Time', 'Assist customers with inquiries and provide support.', 'KRW 18,000 - KRW 22,000 per hour', '2024-09-25', 'customer.service@techsolutions.com', 12),
(58, 'Restaurant Server', 'Seoul Delights', 'Part-Time', 'Serve customers, take orders, and maintain cleanliness.', 'KRW 15,000 - KRW 20,000 per hour + tips', '2024-09-01', 'hr@seouldelights.restaurant', 12),
(59, 'Marketing Intern', 'Seoul Marketing Agency', 'Part-Time', 'Assist in digital marketing campaigns and content creation', 'KRW 1,000,000 - KRW 1,500,000 per month (based on experience)', '2024-09-20', 'internship@seoulmarketing.agency', 12),
(60, 'IT Support Specialist', 'Tech Innovations Ltd.', 'Part-Time', 'Provide technical support and troubleshooting for IT issues.', 'KRW 25,000 - KRW 30,000 per hour', '2024-08-27', 'it.support@techinnovations.co.kr', 12),
(61, 'English Tutor', 'Learn English BG', 'Part-Time', 'Provide one-on-one English tutoring sessions for local students.', 'BGN 20-30 per hour', '2024-10-24', 'tutoring@learnenglish.bg', 13),
(62, 'Tour Guide Assistant', 'Explore Bulgaria Tours', 'Part-Time', 'Assist tour guides with group management and customer service.', 'BGN 800-1000 per month', '2024-09-01', 'info@explorebulgariatours.com', 13),
(63, 'Social Media Coordinator', 'Bulgarian Adventures', 'Part-Time', 'Manage social media accounts, create content, and engage with followers.', 'BGN 1200-1500 per month', '2024-08-08', 'social@bulgarianadventures.com', 13),
(64, 'Restaurant Server', 'Balkan Bites', 'Part-Time', 'Serve customers, take orders, and assist with food preparation.', 'BGN 25-35 per hour + tips', '2024-06-27', 'hr@balkanbites.bg', 13),
(65, 'Web Developer Intern', '\"TechSavvy Ltd.', 'Part-Time', 'Assist in front-end and back-end development tasks under supervision.', 'BGN 1500-1800 per month', '2024-08-21', 'internships@techsavvy.bg', 13),
(66, 'Tour Guide Assistant', 'Paris Tours & Co.', 'Part-Time', 'Assist tour guides in organizing and leading tours around Paris.', 'EUR 12-15 per hour', '2024-09-19', 'tourguide@paristours.com', 14),
(67, 'Café Waiter/Waitress', 'Le Petit Café', 'Part-Time', 'Serve customers, take orders, and maintain cafe cleanliness.', 'EUR 10-12 per hour + tips', '2024-09-17', 'jobs@lepetitcafe.fr', 14),
(68, 'Language Tutor', 'Speak French Academy', 'Part-Time', 'Provide language tutoring sessions for international students.', 'EUR 15-20 per hour', '2024-09-26', 'tutoring@speakfrench.com', 14),
(69, 'Art Gallery Assistant', 'Louvre Museum', 'Part-Time', 'Assist with visitor inquiries, ticket sales, and exhibit monitoring.', 'EUR 11-13 per hou', '2024-09-12', 'galleryjobs@louvre.fr', 14),
(70, 'English Language Editor', 'French Publishing House', 'Part-Time', 'Edit English manuscripts for grammar, style, and clarity.', 'EUR 14-17 per hour\"', '2024-09-24', 'editorial@frenchpublishing.com', 14),
(71, 'English Tutor', 'Language Learning Center', 'Part-Time', 'Teach English to students, focusing on conversation skills.', 'MYR 20-25 per hour', '2024-09-18', 'tutoring@languagecenter.com', 15),
(72, 'Marketing Intern', '\"Digital Marketing Agency', 'Part-Time', 'Assist in creating content for social media platforms and campaigns.', 'MYR 1500-2000 per month', '2024-10-17', 'internship@digitalagency.com', 15),
(73, 'Customer Service Representative', 'Online Retailer', 'Handle customer inquiries and complaints via chat and email.', 'MYR 12-15 per hour', 'MYR 12-15 per hour', '2024-10-01', 'customerservice@onlineretailer.com', 15),
(74, 'Event Coordinator Assistant', 'Event Management Company', 'Part-Time', 'Support the planning and execution of events', 'MYR 1800-2200 per month', '2024-10-14', 'events@eventmanagement.com', 15),
(75, 'Graphic Design Intern', 'Creative Studio', 'Part-Time', '\"Assist in designing marketing mate', 'MYR 1000-1500 per month', '2024-10-01', 'designintern@creativestudio.com', 15),
(76, 'Student Assistant', 'University of Amsterdam', 'Part-Time', 'Assist professors in research projects and administrative tasks.', 'EUR 10-12 per hour', '2024-10-23', 'assistant.jobs@uva.nl', 16),
(77, 'Customer Service Representative', 'Tech Startup B.V.', 'Part-Time', 'Handle customer inquiries and provide support via email and phone.', 'EUR 12-15 per hour', '2024-08-13', 'careers@techstartup.com', 16),
(78, 'Marketing Intern', 'Global Marketing Agency', 'Part-Time', 'Assist in social media marketing campaigns and content creation.', 'EUR 8-10 per hour', '2024-09-25', 'internship@globalmarketing.com', 16),
(79, 'Sales Representative', 'Fashion Retail B.V.', 'Part-Time', 'Promote and sell fashion products in a retail environment.', 'EUR 11-13 per hour plus commission', '2024-10-16', 'sales@fashionretail.nl', 16),
(80, 'English Tutor', 'Language Academy', 'Part-Time', 'Provide English language tutoring to international students.', 'EUR 15-18 per hour', '2024-06-28', 'tutoring@languageacademy.nl', 16),
(81, 'English Tutor', 'Language Academy Moscow', 'Part-Time', 'Conduct English language sessions for students aged 10-18.', 'RUB 800 - 1,200 per hour', '2024-10-23', 'tutors@languageacademy.ru', 17),
(82, 'Tour Guide', 'Explore Russia Tours', 'Part-Time', 'Lead tours in English for international tourists around Moscow.', '\"RUB 1,500 - 2,000 per tour', '2024-09-24', 'guides@explorerussiatours.com', 17),
(83, 'Social Media Intern', 'Tech Startups Moscow', 'Part-Time', 'Assist in managing social media accounts and content creation.', 'RUB 500 - 800 per hour', '2024-09-01', 'internships@techstartups.ru', 17),
(84, 'Retail Sales Associate', 'Fashion Boutique St. Petersburg', 'Part-Time', 'Provide customer service and maintain store cleanliness.', 'RUB 900 - 1,100 per hour', '2024-09-17', 'sales@fashionboutique.spb', 17),
(85, 'Barista', 'Coffee House Novosibirsk', 'Part-Time', 'Prepare and serve beverages according to company recipes.', 'RUB 600 - 900 per hour', '2024-10-01', 'hr@coffeehousensk.ru', 17),
(86, 'Marketing Assistant', 'Tech Solutions LLC', 'Part-Time', 'Assist in creating marketing campaigns and managing social media platforms.', 'AED 3,000 - AED 4,000 per month', '2024-09-25', 'marketing@techsolutions.com', 18),
(87, 'Sales Associate\"', 'Fashion Trends Ltd', 'Part-Time', 'Provide customer service and assist with sales operations in a retail environment.', '\"AED 2,500 - AED 3,500 per month', '2024-09-25', 'hr@fashiontrends.com', 18),
(88, 'Content Writer', 'Digital Media Services', 'Part-Time', 'Create engaging content for blogs, websites, and social media channels.', 'AED 3,500 - AED 4,500 per month', '2024-10-22', 'content@digitalmediaservices.com', 18),
(89, 'IT Support Intern\"', 'Global IT Solutions', 'Part-Time', 'Provide technical support and assistance to end-users.', 'AED 2,000 - AED 2,500 per month', '2024-09-16', 'itintern@globalsolutions.ae', 18),
(90, 'Event Coordinator', 'Event Management Group', 'Part-Time', 'Assist in planning and organizing corporate events and social gatherings.', 'AED 3,000 - AED 4,000 per month', '2024-07-29', 'events@eventmanagementgroup.ae', 18),
(91, 'Marketing Intern', 'ABC Marketing Solutions', 'Part-Time', 'Assist in digital marketing campaigns and content creation.', 'SGD 800 - SGD 1,000 per month', '2024-10-21', 'internships@abcmarketingsolutions.com', 19),
(92, 'Customer Service Associate', '\"XYZ Retail Pte Ltd', 'Part-Time', 'Handle customer inquiries and assist with purchases', 'SGD 12 - SGD 15 per hour', '2024-09-19', 'careers@xyzretail.com.sg', 19),
(93, 'Social Media Assistant', 'Social Buzz Agency', 'Part-Time', 'Manage social media platforms and engage with followers.', 'SGD 1,200 - SGD 1,500 per month', '2024-08-13', 'hr@socialbuzz.sg\"', 19),
(94, '\"Event Crew Member', '\"Event Masters Asia', 'Part-Time', 'Assist in setting up and managing events.', 'SGD 15 - SGD 20 per hour', '2024-09-17', 'events@eventmastersasia.com', 19),
(95, 'Tutor (Mathematics)', 'Education First Tutors', 'Part-Time', 'Provide tutoring sessions for high school students in mathematics', 'SGD 25 - SGD 30 per hour', '2024-10-15', 'tutoring@educationfirst.sg', 19),
(96, 'English Tutor', 'Language Learning Center', 'Part-Time', 'Teach English to foreign students. Flexible hours.', 'PHP 250 - PHP 350 per hour', '2024-08-14', 'tutoring.center@email.com', 20),
(97, 'Social Media Coordinator', 'Digital Marketing Agency', 'Part-Time', 'Manage social media accounts. Work remotely.', 'PHP 15,000 - PHP 20,000 per month', '2024-10-14', 'social.media@agency.com', 20),
(98, 'Customer Service Representative', 'E-commerce Startup', 'Part-Time', 'Handle customer inquiries via email and chat support.', 'PHP 300 - PHP 400 per hour', '2024-09-16', 'customerservice@startup.com', 20),
(99, 'Graphic Designer', 'Design Studio', 'Part-Time', 'Create graphics for marketing campaigns and events.', 'PHP 20,000 - PHP 25,000 per month', '2024-08-12', 'esign.studio@email.com', 20),
(100, '\"Research Assistant', 'University Research Center', 'Part-Time', 'Assist in research projects and data analysis.', 'PHP 12,000 - PHP 15,000 per month', '2024-09-01', 'research.center@university.edu.ph', 20);

-- --------------------------------------------------------

--
-- Table structure for table `app_profile`
--

CREATE TABLE `app_profile` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(10) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_profile`
--

INSERT INTO `app_profile` (`id`, `name`, `date_of_birth`, `gender`, `user_id`) VALUES
(4, 'Prajil P', '2024-06-19', 'Male', 12),
(6, 'John', '2002-06-10', 'Male', 14),
(8, 'Tessa', '2007-06-05', 'Female', 16),
(9, 'Vaishnav', '2003-06-05', 'Male', 17);

-- --------------------------------------------------------

--
-- Table structure for table `app_reply`
--

CREATE TABLE `app_reply` (
  `id` bigint(20) NOT NULL,
  `body` longtext NOT NULL,
  `date` datetime(6) NOT NULL,
  `comment_id` bigint(20) NOT NULL,
  `name_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_reply`
--

INSERT INTO `app_reply` (`id`, `body`, `date`, `comment_id`, `name_id`) VALUES
(5, 'I\'m heading to Paris next semester! Any tips on finding affordable housing?', '2024-06-28 00:00:00.000000', 4, 14),
(6, 'I totally agree! Tokyo was amazing. I found that using a translation app helped a lot when I first arrived.', '2024-06-28 00:00:00.000000', 5, 12),
(7, 'white box testing succesfully completed', '2024-06-29 00:00:00.000000', 5, 1),
(8, 'testingg', '2024-06-30 00:00:00.000000', 6, 1),
(9, 'haiiii', '2024-06-30 00:00:00.000000', 5, 1),
(10, 'jjj', '2024-07-21 06:51:39.169743', 4, 1),
(11, 'okokk\r\n', '2024-07-21 06:54:52.367744', 4, 1),
(12, 'replys...', '2024-09-30 15:57:00.470646', 4, 17),
(13, 'comments!!', '2024-10-02 09:23:35.788684', 5, 16);

-- --------------------------------------------------------

--
-- Table structure for table `app_scholarship`
--

CREATE TABLE `app_scholarship` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `purpose` varchar(200) NOT NULL,
  `eligibility_criteria` varchar(200) NOT NULL,
  `application_deadline` date NOT NULL,
  `award_amount` varchar(200) NOT NULL,
  `contact_info` varchar(200) NOT NULL,
  `country_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_scholarship`
--

INSERT INTO `app_scholarship` (`id`, `name`, `purpose`, `eligibility_criteria`, `application_deadline`, `award_amount`, `contact_info`, `country_id`) VALUES
(1, 'Study Abroad Scholarship in Canada1', 'For undergraduate studies', 'High GPA', '2024-12-31', '5000 CAD', 'contact1@example.com', 1),
(2, 'Study abroad scholarship in Canada2', '\"For postgraduate studies', 'High GPA', '2024-10-17', '7000 CAD', 'contact2@example.com', 1),
(3, 'Study Abroad Scholarship Canada3', 'For undergraduate studies', 'High GPA', '2024-11-28', '6000 CAD', 'contact3@example.com', 1),
(4, 'Chevening Scholarship', 'Support for outstanding students from all over the world', 'Must have a bachelor\'s degree and meet the English language requirements', '2024-11-01', 'Full tuition fees, monthly stipend, travel costs', 'chevening@uk.scholarships.org', 2),
(5, 'Rhodes Scholarship', 'Support for international students to study at the University of Oxford', 'Must be between 18-24 years old, excellent academic record', '2024-09-30', 'Full tuition fees, annual stipend', 'rhodes@ox.ac.uk', 2),
(6, 'Commonwealth Scholarship', 'Support for students from Commonwealth countrie', 'Must be a citizen of a Commonwealth country, have a first degree of at least upper second class', '2024-12-16', 'Full tuition fees, airfare, living allowance', 'commonwealth@uk.scholarships.org', 2),
(7, 'Gates Cambridge Scholarship', 'Support for international students to pursue a full-time postgraduate degree at the University of Cambridge', 'Must apply for admission to the University of Cambridge, demonstrate leadership potential', '2024-10-11', 'Full tuition fees, maintenance allowance, travel costs', 'info@gatescambridge.org', 2),
(8, 'Marshall Scholarship', 'Support for US students to study at any university in the UK', 'Must be a US citizen, hold a bachelor\'s degree with at least a 3.7 GPA', '2024-10-01', 'Full tuition fees, living expenses, travel costs', 'marshall@uk.scholarships.org', 2),
(9, 'Australian Excellence Scholarship', 'To support outstanding international students', 'Must have a minimum GPA of 3.5 and be enrolled in an Australian university', '2024-11-29', 'AUD 10,000 per year', 'excellence@aus-scholarships.org', 3),
(10, 'Down Under Study Grant', 'To promote cultural exchange and support international education', 'Open to all undergraduate students with a focus on humanities', '2024-08-15', 'AUD 5,000\"', 'info@downunderstudy.org', 3),
(11, 'Sydney International Student Scholarship', 'To attract high-achieving students to Sydney\'s universities', 'Must be a first-year international student with an offer from a Sydney university', '2024-12-03', 'AUD 15,000', 'sydney-scholarship@university.edu.au', 3),
(12, 'Melbourne Graduate Scholarship', 'To support international graduate students pursuing research', 'Must be enrolled in a graduate research program in Melbourne', '2024-09-30', 'AUD 20,000', 'grad-scholarship@melbourneuni.edu.au', 3),
(13, 'Australia-Asia Undergraduate Scholarship', 'To foster educational ties between Australia and Asia', 'Must be an undergraduate student from an Asian country', '2024-10-15', 'AUD 7,500', 'aus-asia@scholarships.org', 3),
(14, 'Brisbane International Scholarship', 'To support international students studying in Brisbane', 'Must be a full-time international student at a Brisbane university', '2024-11-01', 'AUD 8,000', 'brisbane-scholarships@edu.au', 3),
(15, 'New Zealand Excellence Awards', 'To attract high-caliber international students to study in New Zealand.', 'Open to students from all countries applying for undergraduate or postgraduate programs in New Zealand.', '2024-07-31', 'NZD 10,000 for tuition fees', 'scholarships@studyabroadnz.com', 4),
(16, 'University of Auckland International Student Scholarships', 'To support high-achieving international students to pursue their studies at the University of Auckland.', 'International students who have received an offer to study at the University of Auckland.', '2024-09-15', 'NZD 20,000 towards tuition fees', 'ua.scholarships@studyabroadnz.com', 4),
(17, 'Victoria University of Wellington Doctoral Scholarships', 'To encourage doctoral study and research at Victoria University of Wellington.', 'Open to all international students applying for a doctoral program at Victoria University of Wellington.', '2024-10-01', 'NZD 27,500 stipend annually plus tuition fees', 'vuw.scholarships@studyabroadnz.com', 4),
(18, 'Lincoln University International Undergraduate Scholarships', 'To support international students enrolling in undergraduate programs at Lincoln University.', 'International students with excellent academic records and who have received an offer to study at Lincoln University.', '2024-08-31', 'NZD 5,000 towards tuition fees', 'lu.scholarships@studyabroadnz.com', 4),
(19, 'AUT International Excellence Scholarships', 'To attract high-achieving international students to study at Auckland University of Technology (AUT).', 'International students applying for undergraduate or postgraduate programs at AUT.', '2024-11-01', 'NZD 7,500 towards tuition fees', 'aut.scholarships@studyabroadnz.com', 4),
(20, 'New Ireland Excellence Scholarship', 'To support outstanding students pursuing higher education in New Ireland.', 'Open to international students with a GPA of 3.5 and above', '2024-07-31', '€10,000 per year', 'scholarships@newireland.edu', 5),
(21, 'New Ireland Research Fellowship', 'To encourage advanced research in various fields at New Ireland universities.', 'Available for postgraduate students with research proposals.', '2024-08-15', '€15,000 per year', 'fellowships@newireland.edu', 5),
(22, 'New Ireland Undergraduate Scholarship', 'To help international students pursue undergraduate degrees in New Ireland.', 'High school graduates with excellent academic records.', '2024-07-31', '€8,000 per year', 'undergrad@newireland.edu', 5),
(23, 'New Ireland Women\'s STEM Scholarship', 'To support women pursuing degrees in Science, Technology, Engineering, and Mathematics.', 'Female students with a background in STEM fields.', '2024-09-25', '€12,000 per year', 'stem@newireland.edu', 5),
(24, 'New Ireland Arts and Humanities Scholarship', 'To promote studies in Arts and Humanities at New Ireland institutions', 'Students with a strong portfolio in Arts or Humanities.', '2024-09-17', '€7,500 per year', 'arts@newireland.edu', 5),
(25, 'Sweden Global Excellence Scholarship', 'To support outstanding international students', 'Must be a full-time international student with excellent academic record', '2024-07-31', 'Full tuition fee waiver and a monthly stipend of $1,000', 'globalexcellence@swedenuniversity.se', 6),
(26, 'Sweden Innovation and Entrepreneurship Scholarship', 'To foster innovation and entrepreneurship among international students', 'Must have a startup idea or project and demonstrate leadership qualities', '2024-08-15', 'Partial tuition fee waiver and a grant of $5,000 for the project', 'innovation@swedenuniversity.se', 6),
(28, 'Sweden Cultural Exchange Scholarship', 'To promote cultural exchange and diversity', 'Must be involved in cultural activities and community service', '2024-09-03', 'Full tuition fee waiver and accommodation support', 'culturalexchange@swedenuniversity.se', 6),
(29, 'Sweden Research Fellowship', 'To support research scholars in various fields', 'Must be enrolled in a research program and have a strong research proposal', '2024-07-17', 'Research grant of $10,000 and a monthly stipend of $1,500', 'researchfellowship@swedenuniversity.se', 6),
(30, 'Sweden Environmental Sustainability Scholarship', 'To encourage studies in environmental sustainability', 'Must be pursuing studies related to environmental sciences or sustainability', '2024-08-30', 'Full tuition fee waiver and a project grant of $3,000', 'sustainability@swedenuniversity.se', 6),
(31, 'International Excellence Scholarship', 'To support outstanding international students pursuing undergraduate or postgraduate studies in Germany.', 'Must be an international student with a minimum GPA of 3.5.', '2024-08-15', '€10,000 per academic yea', 'excellence.scholarship@university.de', 7),
(32, 'Germany Innovators Award', 'To encourage innovative research and projects among international graduate students in Germany.', 'Must be enrolled in a graduate program in Germany and have a project proposal.', '2024-09-01', '€15,000 for project funding', 'innovators.award@researchinstitute.de', 7),
(33, 'Future Leaders Scholarship', 'To nurture the next generation of global leaders through education in Germany.', 'Open to international students with proven leadership experience.', '2024-07-31', '€12,000 towards tuition fees', 'future.leaders@education.de', 7),
(34, 'German Cultural Exchange Grant', 'To promote cultural exchange and understanding by supporting international students in Germany.', 'Must be an international student involved in cultural exchange activities.', '2024-10-10', '€8,000 for living expenses', 'cultural.exchange@culturalboard.de', 7),
(35, 'STEM Scholarship for Women', 'To encourage women to pursue STEM degrees in Germany.', 'Must be a female student enrolled in a STEM program in Germany.', '2024-09-15', '€9,000 per academic year', 'stem.women@scholarships.de', 7),
(38, 'Swiss Excellence Scholarship', 'To support outstanding international students in their academic pursuits in Switzerland.', 'Must be an international student with a high academic standing.', '2024-11-30', 'CHF 20,000 per year', 'swiss.excellence@scholarships.ch', 8),
(39, 'Swiss Government Excellence Scholarships', 'To promote international exchange and research cooperation between Switzerland and over 180 countries.', 'Postgraduate researchers in any discipline (completed master\'s degree).', '2024-12-01', 'CHF 25,000 per year', 'gov.excellence@scholarships.ch', 8),
(40, 'ETH Zurich International Master\'s Scholarship', 'To attract excellent students from worldwide to study a master’s program at ETH Zurich.', 'Outstanding students from all nationalities with an excellent academic record.', '2024-12-15', 'CHF 30,000 per yea', 'eth.intl.master@ethz.ch', 8),
(41, 'University of Geneva Excellence Masters Fellowships', 'To provide support for motivated and outstanding students who wish to pursue a master’s degree in Switzerland.', 'International students with an excellent academic record.', '2024-11-15', 'CHF 10,000 per year', 'geneva.fellowships@unige.ch', 8),
(42, 'IMD MBA Scholarships for International Students', 'To encourage high potential international students to pursue an MBA at IMD in Switzerland.', 'International students with leadership potential and academic excellence.', '2024-10-01', 'CHF 50,000 per year', 'mba.scholarships@imd.org', 8),
(43, 'Global Scholars Program', 'To support international students pursuing higher education in the US', 'Open to all international students with a GPA of 3.0 or higher', '2024-07-31', '$5,000 per year', 'contact@globalscholars.org', 9),
(44, 'American Dream Scholarship', 'To help students from underrepresented backgrounds study in the US', 'Must demonstrate financial need and have a GPA of 2.5 or higher', '2024-08-15', '$10,000 for tuition and fees', 'apply@americandreamscholarship.com', 9),
(45, 'STEM Excellence Award', 'To encourage international students to pursue STEM degrees in the US', 'Must be enrolled in a STEM program with a GPA of 3.5 or higher', '2024-09-01', '$7,500 for research and educational expenses', 'info@stemexcellence.org', 9),
(46, 'Cultural Exchange Scholarship', 'To promote cultural exchange and understanding through education', 'Open to students who can demonstrate cultural contributions', '2024-10-01', '$3,000 for cultural activities and education', 'support@culturalexchange.org', 9),
(47, 'Future Leaders Fellowship', 'To develop the next generation of global leaders through US educatio', 'Must have leadership experience and a GPA of 3.2 or higher', '2024-11-01', '$15,000 for tuition, housing, and leadership training', 'futureleaders@fellowship.org', 9),
(48, 'Italian Government Scholarship', 'Support international students for studies in Italy', 'Undergraduate and postgraduate students', '2024-07-01', '€5000 per year', 'scholarships@italiangov.it', 10),
(49, 'University of Bologna Study Grants', 'Encourage international students to enroll at University of Bologna', 'Non-EU students', '2024-09-17', '€11000 per year', 'grants@unibo.it', 10),
(50, 'Politecnico di Milano Merit-Based Scholarships', 'Support outstanding international students', 'Merit-based selection', '2024-08-12', 'Tuition fee waiver + €5000', 'scholarships@polimi.it', 10),
(51, 'Sant\'Anna School of Advanced Studies Scholarships', 'Encourage excellence in studies and research', 'Undergraduate and graduate students', '2024-09-25', 'Full tuition + accommodation', 'info@sssup.it', 10),
(52, 'Bocconi University International Awards', 'Support international students in financial need', 'Financial need and academic merit', '2024-10-23', 'Full tuition', 'financial.aid@unibocconi.it', 10),
(53, 'Denmark Excellence Scholarship', 'Support international students studying in Denmark', 'Undergraduate or Master\\\'s degree students from any country', '2024-08-31', 'DKK 10,000\'', 'scholarship@university.dk', 11),
(54, 'Copenhagen Business School Scholarship', 'Financial support for talented students at CBS', 'Postgraduate students with outstanding academic record', '2024-07-15', 'DKK 15,000', 'cbs.scholarships@cbs.dk', 11),
(55, 'South Korea Scholarship 1', 'Supporting international students', 'Undergraduate students', '2024-06-28', '5000 USD', 'scholarship@email.com', 12),
(56, 'South Korea Scholarship 2', 'Encouraging research', 'Graduate students', '2024-08-14', '7000 USD', 'scholarship2@email.com', 12),
(57, 'South Korea Scholarship 3', 'Promoting cultural exchange', 'All students', '2024-06-28', '6000 USD', 'scholarship3@email.com', 12),
(58, 'South Korea Scholarship 4', 'Supporting postgraduate studies', 'Postgraduate students\'', '2024-07-19', '8000 USD\'', 'cholarship4@email.com', 12),
(59, 'South Korea Scholarship 5', 'Encouraging sports excellence', 'Sports enthusiasts', '2024-09-26', '5500 USD', 'scholarship5@email.com', 12),
(60, 'Global Scholars Program', 'To support students pursuing international studies', 'Must be a citizen of South Bulgaria with a GPA of 3.0 or higher', '2024-08-01', '€5,000', 'globalscholars@university.bg', 13),
(61, 'International Excellence Award', 'To recognize outstanding academic achievement', 'Open to South Bulgarian students with demonstrated academic excellence', '2024-09-15', '€3,500\"', 'excellence@studyabroad.bg', 13),
(62, 'South Bulgaria Study Abroad Grant', 'To provide financial aid for study abroad programs', 'Applicants must be enrolled in a university in South Bulgaria', '2024-07-30', '€4,000', 'grants@studybg.org', 13),
(63, 'Future Leaders Scholarship', 'To support future leaders in their academic pursuits', 'Must be a South Bulgarian national with leadership experienc', '2024-10-01', '€6,000', 'leaders@scholarships.bg', 13),
(64, 'Cultural Exchange Scholarship', 'To promote cultural exchange and understanding', 'Open to South Bulgarian students participating in cultural exchange programs', '2024-11-20', '€2,500', 'culturalexchange@studybg.org', 13),
(65, 'Provence Excellence Scholarship', 'Support outstanding international students\"', 'Minimum GPA of 3.5, enrolled in a full-time program', '2024-08-01', '€5,000 per year', 'contact@provenceexcellence.edu', 14),
(66, 'Côte d\'Azur Merit Award', 'Encourage academic excellence and cultural exchange', 'High academic achievement, demonstrated leadership skills', '2024-07-15', '€3,000 per semester', 'info@cotedazurawards.org', 14),
(67, 'Languedoc Study Grant', 'Assist international students with financial needs', 'Proof of financial need, enrolled in an accredited institution', '2024-09-10', '€2,500 per academic year', 'support@languedocgrant.fr', 14),
(68, 'Marseille Global Scholarship', 'Promote global education and diversity', 'International students, minimum GPA of 3.0', '2024-06-30', '€4,000 per year', 'global@marseillescholarship.com', 14),
(69, 'Occitanie Cultural Scholarship', 'Foster cultural understanding and academic achievemen', 'Participation in cultural exchange programs, strong academic record', '2024-05-20', '€1,500 per semester', 'apply@occitaniescholarship.fr', 14),
(70, 'South Malaysia Excellence Scholarship', 'To support outstanding students pursuing higher education in South Malaysia', 'Must be a resident of South Malaysia and have a minimum GPA of 3.5.', '2024-08-02', 'RM 10,000', 'scholarships@smexcellence.edu', 15),
(71, 'South Malaysia Merit Scholarship', 'To reward academically excellent students in South Malaysia.', 'Open to students with a minimum GPA of 3.7.', '2024-07-16', 'RM 15,000', 'info@smmeritscholar.edu', 15),
(72, 'South Malaysia Community Service Scholarship', 'To support students who have demonstrated exceptional community service.', 'Applicants must have completed at least 100 hours of community service.', '2024-09-26', 'RM 12,000', 'apply@smcommunityscholar.edu', 15),
(73, 'South Malaysia Arts and Culture Scholarship', 'To encourage students pursuing studies in arts and culture.', 'Must be enrolled in an arts-related program with a portfolio submission.', '2024-10-01', 'RM 8,000', '\"contact@smarts.edu', 15),
(74, 'South Malaysia STEM Scholarship', 'To support students pursuing degrees in STEM fields.', 'Must be enrolled in a STEM program with a GPA of 3.6 or higher.', '2024-11-15', 'RM 20,000', 'stem@smstemedu.edu', 15),
(75, 'Amsterdam Merit Scholarship', 'To support outstanding students from outside the EU/EEA', 'Non-EU/EEA students, outstanding academic records', '2024-03-01', '€25,000', 'ams@uva.nl', 16),
(76, 'Holland Scholarship', 'To promote study in the Netherlands for non-EU/EEA students', 'First-year students, excellent academic records, non-EU/EEA nationality', '2024-05-01', '€5,000', 'holland_scholarship@nuffic.nl', 16),
(77, 'Erasmus University Holland Scholarship', 'To encourage international students to study at Erasmus University', 'Non-EU/EEA students, enrolled in a full-time program at Erasmus University', '2024-04-15', '€6,000', 'erasmus_holland@eur.nl', 16),
(78, 'TU Delft Excellence Scholarship', 'To attract excellent international students to TU Delft', 'Non-EU/EEA students, excellent academic background, admission to a TU Delft program', '2024-01-15', '€30,000 per year', 'scholarships@tudelft.nl', 16),
(79, 'Leiden University Excellence Scholarship (LExS)', 'To provide financial support to outstanding international students', 'Non-EU/EEA students, top 10% of their previous academic program', '2024-02-01', '€15,000 per year', 'lexs@leidenuniv.nl', 16),
(80, 'Russian Government Scholarship', 'To support international students in pursuing higher education in Russia', 'Must be an international student with a minimum GPA of 3.0.', '2024-09-25', 'Full tuition coverage and a monthly stipend of $500.', 'info@russiangovscholarship.org', 17),
(81, 'Moscow State University Scholarship', 'To attract talented international students to study at MSU.', 'Open to all international applicants with excellent academic records.', '2024-12-26', '10,000 per year for tuition and living expenses.', 'admissions@msu.ru\"', 17),
(82, 'St. Petersburg Academic Excellence Scholarship', 'To promote academic excellence among international students at St. Petersburg University.', 'Applicants must have a record of academic excellence and leadership.', '2024-08-21', '50% tuition waiver and $300 monthly allowance.', 'scholarships@spbu.ru', 17),
(83, 'Russia Science and Technology Scholarship', 'To encourage international students to pursue STEM programs in Russia.', 'Must be pursuing a degree in a STEM field with a minimum GPA of 3.5.', '2024-07-31', '$15,000 annually for tuition, research, and living costs.', 'apply@russiascholarships.ru', 17),
(84, '\"Russian Cultural Exchange Scholarship', 'To foster cultural exchange and mutual understanding through education.', 'Open to international students interested in Russian culture and language.', '2024-11-27', 'Full coverage of tuition fees and a $400 monthly stipend.', 'culturalexchange@russiaedu.ru', 17),
(85, 'UAE National Academic Scholarship', 'To support UAE nationals in pursuing higher education abroad.', 'UAE national with excellent academic record.', '2024-08-15', '50,000 AED per year', 'scholarships@uaeacademicsupport.ae', 18),
(86, 'Emirates Foundation Study Abroad Grant', 'To provide financial assistance to UAE students studying abroad.', 'UAE citizens enrolled in an undergraduate program abroad.', '2024-08-14', '75,000 AED', 'info@emiratesfoundation.ae', 18),
(87, 'Sheikh Zayed Overseas Scholarship', 'To honor the legacy of Sheikh Zayed by supporting UAE students overseas.', 'UAE national with a minimum GPA of 3.5.', '2024-09-26', '60,000 AED annually', 'contact@zayedfoundation.ae', 18),
(88, 'Khalifa International Scholarshi', 'To encourage UAE students to gain international experience.', 'UAE citizens in good academic standing.', '2024-09-24', '100,000 AED', 'support@khalifascholarships.ae', 18),
(89, 'Dubai Future Leaders Scholarship', 'To prepare UAE students for leadership roles by studying abroad.', 'UAE nationals with leadership potential and academic excellence.', '2024-09-18', '80,000 AED', 'futureleaders@dubai.ae', 18),
(90, 'Singapore Global Scholarship', 'Support international students in their studies in Singapore', 'Undergraduate students with a minimum GPA of 3.5', '2024-09-01', 'SGD 10,000 per year', 'scholarship1@sgstudyabroad.com', 19),
(91, 'Singapore Excellence Scholarship', 'Reward academic excellence among international students', 'Graduate students with research experience', '2024-10-15', 'SGD 15,000 per year', 'scholarship2@sgstudyabroad.com', 19),
(92, 'ASEAN Undergraduate Scholarship', 'Foster regional educational cooperation', 'ASEAN nationals with a high school diploma', '2024-11-30', 'Full tuition fee waiver', 'scholarship3@sgstudyabroad.com', 19),
(93, 'Singapore Tech Innovators Scholarship', 'Encourage innovation and technology studies', 'Undergraduate or graduate students in tech fields', '2025-01-20', 'SGD 12,000 per year', 'scholarship4@sgstudyabroad.com', 19),
(94, 'Singapore Arts and Culture Scholarshi', 'Promote arts and cultural studies', 'Students with a portfolio in arts or culture', '2024-12-15', 'SGD 8,000 per year', 'scholarship5@sgstudyabroad.com', 19),
(95, 'Global Excellence Scholarship', 'To support outstanding students studying abroad', 'Must have a GPA of 3.5 or higher', '2024-09-24', '\"PHP 100,000', 'global.excellence@scholarships.com', 20),
(96, 'Philippines International Study Grant', 'To provide financial aid for international students', 'Open to all Filipino students with financial need', '2024-09-30', 'PHP 150,000', 'study.grant@philippines.org', 20),
(97, 'ASEAN Academic Scholarship', 'To promote higher education in ASEAN countries', 'Must be a resident of an ASEAN country', '2024-09-01', 'PHP 200,000', 'asean.academic@scholarships.com', 20),
(98, 'Future Leaders Scholarship', 'To develop future leaders through international education', 'Must demonstrate leadership potential', '2024-10-10', 'PHP 250,000\"', 'leaders.scholarship@future.org', 20);

-- --------------------------------------------------------

--
-- Table structure for table `app_testcenter`
--

CREATE TABLE `app_testcenter` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact_email` varchar(254) NOT NULL,
  `contact_phone` varchar(20) NOT NULL,
  `country` varchar(100) NOT NULL,
  `location` varchar(255) NOT NULL,
  `operating_hours` longtext NOT NULL,
  `website` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_testcenter`
--

INSERT INTO `app_testcenter` (`id`, `name`, `contact_email`, `contact_phone`, `country`, `location`, `operating_hours`, `website`) VALUES
(1, 'Study Overseas Center', 'info@studyoverseascenter.com', '+1-123-456-7890', 'United States', 'International House, City Center', 'Monday-Friday, 9:00 AM - 5:00 PM', 'https://studyoverseascenter.com'),
(2, 'Global Education Hub', 'contact@globaleducationhub.co.uk', '+44-20-1234-5678', 'United Kingdom', 'Central Plaza, Downtown', 'Monday-Friday, 10:00 AM - 6:00 PM', 'http://contact@globaleducationhub.co.uk'),
(3, 'Study Abroad Institute', 'info@studyabroadinstitute.com.au', '+61-2-9876-5432', 'Australia', 'Education Street, City Campus', 'Monday-Friday, 8:30 AM - 4:30 PM', 'https://studyabroadinstitute.com.au'),
(4, 'IELTS Center London', 'info@ieltslondon.co.uk', '+1 212 987 6543', 'United Kingdom', 'London, UK', 'Mon-Sat, 8:30 AM - 6 PM', 'https://www.ieltslondon.co.uk'),
(5, 'TOEFL Testing Center New York', 'contact@toeflnewyork.com', '+1 212 987 6543', 'United States', 'New York City, NY', ': Mon-Sat, 8:30 AM - 6 PM', 'https://www.toeflnewyork.com'),
(6, 'PTE Academic Center Sydney', 'info@ptesydney.com.au', '+61 2 8765 4321', 'Australia', 'Sydney, NSW', 'Mon-Fri, 9 AM - 5 PM', 'https://www.ptesydney.com.au'),
(7, 'Goethe-Zentrum Berlin', 'info@goethezentrumberlin.de', '+49 30 2109 8765', 'Germany', 'Berlin', 'Mon-Fri, 10 AM - 4 PM', 'https://www.goethezentrumberlin.de'),
(8, 'OET Testing Center Melbourne', 'contact@oetmelbourne.com.au', '+61 3 9012 3456', 'Australia', 'Melbourne, VIC', 'Mon-Sat, 8:30 AM - 5 PM', 'https://www.oetmelbourne.com.au');

-- --------------------------------------------------------

--
-- Table structure for table `app_testdata`
--

CREATE TABLE `app_testdata` (
  `id` bigint(20) NOT NULL,
  `exam_name` varchar(200) NOT NULL,
  `exam_type` varchar(200) NOT NULL,
  `purpose` varchar(200) NOT NULL,
  `eligibility_criteria` varchar(200) NOT NULL,
  `format` varchar(200) NOT NULL,
  `validity_period` varchar(200) NOT NULL,
  `exam_date` date NOT NULL,
  `resources_id` bigint(20) NOT NULL,
  `test_center_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_testdata`
--

INSERT INTO `app_testdata` (`id`, `exam_name`, `exam_type`, `purpose`, `eligibility_criteria`, `format`, `validity_period`, `exam_date`, `resources_id`, `test_center_id`) VALUES
(1, 'TOEFL', 'English Proficiency Test', 'Admission to universities abroad', 'None', 'Online', '2 years', '2024-07-15', 2, 1),
(2, 'English Proficiency Test', 'Visa applications and university admissions', 'None', 'Paper-based', 'Global Education Hub', '2 years', '2024-08-10', 2, 2),
(3, 'GRE', 'Graduate Admission Test', 'Admission to graduate programs', 'None', 'Computer-based', '5 years', '2024-09-10', 2, 3),
(4, 'IELTS', 'Academic', 'Study Abroad', 'None', ': Listening, Reading, Writing, Speaking', '2 years', '2024-09-20', 5, 4),
(5, 'IELTS', 'Academic', 'Study Abroad', 'None', 'Listening, Reading, Writing, Speaking', '2 years', '2024-09-18', 5, 4),
(6, 'TOEFL', 'iBT', 'Study Abroad', 'None', 'Reading, Listening, Speaking, Writing', '2 years', '2024-09-25', 2, 5),
(7, 'PTE', 'Academic', 'Study Abroad', 'None', 'Speaking & Writing, Reading, Listening', '2 years', '2024-07-17', 3, 6),
(8, 'German Language test', 'Language Proficiency', 'Study or Work in Germany', 'A1 Level Required', 'Listening, Reading, Writing, Speaking', 'No Expiry', '2024-09-24', 1, 7),
(9, 'OET (Occupational English Test)', 'Healthcare Professionals', 'Professional Registration', 'Healthcare Background Required', 'Listening, Reading, Writing, Speaking', '2 years', '2024-09-17', 4, 8);

-- --------------------------------------------------------

--
-- Table structure for table `app_university`
--

CREATE TABLE `app_university` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `country_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_university`
--

INSERT INTO `app_university` (`id`, `name`, `country_id`) VALUES
(1, 'University of Toronto', 1),
(2, 'University of British Columbia', 1),
(3, 'McGill University', 1),
(4, 'University of Oxford', 2),
(5, 'University of Cambridge', 2),
(6, 'Imperial College London', 2),
(7, 'University of Sydney', 3),
(8, 'University of Melbourne', 3),
(9, 'Australian National University', 3),
(11, 'University of Melbourne', 3),
(12, 'University of Auckland', 4),
(13, 'University of Otago', 4),
(14, 'University of Dublin', 5),
(15, 'National University of Ireland, Galway', 5),
(16, 'University of Stockholm', 6),
(17, 'Uppsala University', 6),
(18, 'Technical University of Munich\'', 7),
(19, 'Heidelberg University', 7),
(20, 'Freie Universität Berlin', 7),
(21, 'RWTH Aachen University', 7),
(22, 'University of Hamburg', 7),
(23, 'University of Zurich', 8),
(24, 'ETH Zurich', 8),
(25, 'University of Geneva', 8),
(26, 'Harvard University', 9),
(27, 'Stanford University', 9),
(28, 'Massachusetts Institute of Technology (MIT)', 9),
(29, 'University of California, Berkeley', 9),
(30, 'California Institute of Technology (Caltech)', 9),
(31, 'University of Chicago', 9),
(32, 'University of Rome', 10),
(33, 'University of Copenhagen', 11),
(34, 'Aarhus University', 11),
(35, 'Technical University of Denmark', 11),
(36, 'Seoul National University', 12),
(37, 'Korea University', 12),
(38, 'Yonsei University', 12),
(42, 'Sofia University', 13),
(43, 'Plovdiv University', 13),
(44, 'Varna University', 13),
(45, 'Burgas University', 13),
(46, 'Veliko Tarnovo University', 13),
(47, 'Ruse University', 13),
(48, 'University of Paris', 14),
(49, 'University of Lyon', 14),
(50, 'University of Bordeaux', 14),
(51, 'University of Malaya', 15),
(52, 'Universiti Kebangsaan Malaysia', 15),
(53, 'University of Amsterdam', 16),
(54, 'Delft University of Technology', 16),
(55, 'Moscow State University', 17),
(56, 'Saint Petersburg State University', 17),
(57, 'University of Dubai', 18),
(58, 'Khalifa University', 18),
(59, 'National University of Singapore', 19),
(60, 'Nanyang Technological University', 19),
(61, 'University of the Philippines', 20),
(62, 'Ateneo de Manila University', 20),
(63, 'De La Salle University', 20);

-- --------------------------------------------------------

--
-- Table structure for table `app_visa`
--

CREATE TABLE `app_visa` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `address` longtext NOT NULL,
  `passport_number` varchar(200) NOT NULL,
  `contact_info` int(11) NOT NULL,
  `nationality` varchar(200) NOT NULL,
  `date_of_birth` date NOT NULL,
  `visa_type` varchar(100) NOT NULL,
  `passport_copy` varchar(100) NOT NULL,
  `financial_status` varchar(100) NOT NULL,
  `letter_of_acceptance` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_visa`
--

INSERT INTO `app_visa` (`id`, `name`, `address`, `passport_number`, `contact_info`, `nationality`, `date_of_birth`, `visa_type`, `passport_copy`, `financial_status`, `letter_of_acceptance`) VALUES
(2, 'qqq', 'null', '12333', 1233, 'qq', '2024-06-10', 'studeny', 'visa/passport/hh_V62sMMh.jpeg', 'visa/financial_status/hh_ZDCjPj3.jpeg', 'visa/letter/hh_WUEaF9f.jpeg'),
(3, 'qqq', 'null', '12333', 1233, 'qq', '2024-06-10', 'studeny', 'visa/passport/hh_CJqzZ2D.jpeg', 'visa/financial_status/hh_Do0H7CL.jpeg', 'visa/letter/hh_73q17iS.jpeg'),
(4, '123333', '22', 'wwwwwwww', 222, 'ww', '2024-06-11', '222', 'visa/passport/hh_lq1uK3k.jpeg', 'visa/financial_status/hh_b3QPVA7.jpeg', 'visa/letter/hh_KwUhQ7U.jpeg'),
(5, 'Prajil P', 'prabhalayam,pullikannakku,p/o kayamkulam', '082346509234', 2147483647, 'india', '2003-06-26', 'student', 'visa/passport/pte.jpg', 'visa/financial_status/pte.jpg', 'visa/letter/pte.jpg'),
(6, 'Prajil P', 'prabhalayam,pullikannakku,p/o kayamkulam', '082346509234', 2147483647, 'india', '2003-06-26', 'student', 'visa/passport/pte_363puKx.jpg', 'visa/financial_status/pte_yKbcG4o.jpg', 'visa/letter/pte_5sQJuoM.jpg'),
(7, 'Prajil P', 'prabhalayam,pullikannakku,p/o kayamkulam', '082346509234', 2147483647, 'india', '2003-06-26', 'student', 'visa/passport/pte_xXCCp6J.jpg', 'visa/financial_status/pte_dywj2A9.jpg', 'visa/letter/pte_Wtv5aIj.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(2, 'tutor');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_group_permissions`
--

INSERT INTO `auth_group_permissions` (`id`, `group_id`, `permission_id`) VALUES
(5, 2, 25),
(6, 2, 26),
(7, 2, 27),
(8, 2, 28),
(9, 2, 32),
(10, 2, 33),
(11, 2, 34),
(12, 2, 35),
(13, 2, 36),
(14, 2, 37),
(15, 2, 38),
(16, 2, 39),
(17, 2, 40),
(18, 2, 41),
(19, 2, 42),
(20, 2, 43),
(21, 2, 44),
(22, 2, 48),
(23, 2, 49),
(24, 2, 50),
(25, 2, 51),
(26, 2, 52),
(27, 2, 53),
(28, 2, 54),
(29, 2, 55),
(30, 2, 56),
(31, 2, 57),
(32, 2, 58),
(33, 2, 59),
(34, 2, 60),
(35, 2, 61),
(36, 2, 62),
(37, 2, 63),
(38, 2, 64),
(39, 2, 65),
(40, 2, 66),
(41, 2, 67),
(42, 2, 68),
(43, 2, 69),
(44, 2, 70),
(45, 2, 71),
(46, 2, 72),
(47, 2, 73),
(48, 2, 74),
(49, 2, 75),
(50, 2, 76),
(51, 2, 80),
(52, 2, 81),
(53, 2, 82),
(54, 2, 83),
(55, 2, 84),
(56, 2, 85),
(57, 2, 86),
(58, 2, 87),
(59, 2, 88),
(60, 2, 89),
(61, 2, 90),
(62, 2, 91),
(63, 2, 92),
(64, 2, 93),
(65, 2, 94),
(66, 2, 95),
(67, 2, 96),
(68, 2, 97),
(69, 2, 98),
(70, 2, 99),
(71, 2, 100),
(72, 2, 101),
(73, 2, 102),
(74, 2, 103),
(75, 2, 104),
(76, 2, 105),
(77, 2, 106),
(78, 2, 107),
(79, 2, 108);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add bank loan', 7, 'add_bankloan'),
(26, 'Can change bank loan', 7, 'change_bankloan'),
(27, 'Can delete bank loan', 7, 'delete_bankloan'),
(28, 'Can view bank loan', 7, 'view_bankloan'),
(29, 'Can add visa', 8, 'add_visa'),
(30, 'Can change visa', 8, 'change_visa'),
(31, 'Can delete visa', 8, 'delete_visa'),
(32, 'Can view visa', 8, 'view_visa'),
(33, 'Can add test data', 9, 'add_testdata'),
(34, 'Can change test data', 9, 'change_testdata'),
(35, 'Can delete test data', 9, 'delete_testdata'),
(36, 'Can view test data', 9, 'view_testdata'),
(37, 'Can add course material', 10, 'add_coursematerial'),
(38, 'Can change course material', 10, 'change_coursematerial'),
(39, 'Can delete course material', 10, 'delete_coursematerial'),
(40, 'Can view course material', 10, 'view_coursematerial'),
(41, 'Can add test center', 11, 'add_testcenter'),
(42, 'Can change test center', 11, 'change_testcenter'),
(43, 'Can delete test center', 11, 'delete_testcenter'),
(44, 'Can view test center', 11, 'view_testcenter'),
(45, 'Can add country', 12, 'add_country'),
(46, 'Can change country', 12, 'change_country'),
(47, 'Can delete country', 12, 'delete_country'),
(48, 'Can view country', 12, 'view_country'),
(49, 'Can add accommodation', 13, 'add_accommodation'),
(50, 'Can change accommodation', 13, 'change_accommodation'),
(51, 'Can delete accommodation', 13, 'delete_accommodation'),
(52, 'Can view accommodation', 13, 'view_accommodation'),
(53, 'Can add job vacancy', 14, 'add_jobvacancy'),
(54, 'Can change job vacancy', 14, 'change_jobvacancy'),
(55, 'Can delete job vacancy', 14, 'delete_jobvacancy'),
(56, 'Can view job vacancy', 14, 'view_jobvacancy'),
(57, 'Can add institute', 15, 'add_institute'),
(58, 'Can change institute', 15, 'change_institute'),
(59, 'Can delete institute', 15, 'delete_institute'),
(60, 'Can view institute', 15, 'view_institute'),
(61, 'Can add university', 16, 'add_university'),
(62, 'Can change university', 16, 'change_university'),
(63, 'Can delete university', 16, 'delete_university'),
(64, 'Can view university', 16, 'view_university'),
(65, 'Can add scholarship', 17, 'add_scholarship'),
(66, 'Can change scholarship', 17, 'change_scholarship'),
(67, 'Can delete scholarship', 17, 'delete_scholarship'),
(68, 'Can view scholarship', 17, 'view_scholarship'),
(69, 'Can add course', 18, 'add_course'),
(70, 'Can change course', 18, 'change_course'),
(71, 'Can delete course', 18, 'delete_course'),
(72, 'Can view course', 18, 'view_course'),
(73, 'Can add batch', 19, 'add_batch'),
(74, 'Can change batch', 19, 'change_batch'),
(75, 'Can delete batch', 19, 'delete_batch'),
(76, 'Can view batch', 19, 'view_batch'),
(77, 'Can add exam registration', 20, 'add_examregistration'),
(78, 'Can change exam registration', 20, 'change_examregistration'),
(79, 'Can delete exam registration', 20, 'delete_examregistration'),
(80, 'Can view exam registration', 20, 'view_examregistration'),
(81, 'Can add batch reg', 21, 'add_batchreg'),
(82, 'Can change batch reg', 21, 'change_batchreg'),
(83, 'Can delete batch reg', 21, 'delete_batchreg'),
(84, 'Can view batch reg', 21, 'view_batchreg'),
(85, 'Can add experience', 22, 'add_experience'),
(86, 'Can change experience', 22, 'change_experience'),
(87, 'Can delete experience', 22, 'delete_experience'),
(88, 'Can view experience', 22, 'view_experience'),
(89, 'Can add comment', 23, 'add_comment'),
(90, 'Can change comment', 23, 'change_comment'),
(91, 'Can delete comment', 23, 'delete_comment'),
(92, 'Can view comment', 23, 'view_comment'),
(93, 'Can add reply', 24, 'add_reply'),
(94, 'Can change reply', 24, 'change_reply'),
(95, 'Can delete reply', 24, 'delete_reply'),
(96, 'Can view reply', 24, 'view_reply'),
(97, 'Can add student', 25, 'add_student'),
(98, 'Can change student', 25, 'change_student'),
(99, 'Can delete student', 25, 'delete_student'),
(100, 'Can view student', 25, 'view_student'),
(101, 'Can add custom user', 26, 'add_customuser'),
(102, 'Can change custom user', 26, 'change_customuser'),
(103, 'Can delete custom user', 26, 'delete_customuser'),
(104, 'Can view custom user', 26, 'view_customuser'),
(105, 'Can add profile', 27, 'add_profile'),
(106, 'Can change profile', 27, 'change_profile'),
(107, 'Can delete profile', 27, 'delete_profile'),
(108, 'Can view profile', 27, 'view_profile'),
(109, 'Can add comments', 28, 'add_comments'),
(110, 'Can change comments', 28, 'change_comments'),
(111, 'Can delete comments', 28, 'delete_comments'),
(112, 'Can view comments', 28, 'view_comments'),
(113, 'Can add replys', 29, 'add_replys'),
(114, 'Can change replys', 29, 'change_replys'),
(115, 'Can delete replys', 29, 'delete_replys'),
(116, 'Can view replys', 29, 'view_replys');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$vh8uI4tQTk2L6GKrlWNa30$YxOkXh22G7lImip3oC/58Y1VTrqSCrSHWOmfubzhlsM=', '2024-10-02 09:41:47.275516', 1, 'flyhigh', '', '', 'flyhigh@gmail.com', 1, 1, '2024-06-13 10:13:14.616404'),
(12, 'pbkdf2_sha256$720000$fYw4HfREdeiO9sjK5bo0aE$HS2Nhb5KS6fIVCVeNyzf/hs8U0p7FVO5Bb2YSLY1nNA=', '2024-07-26 11:48:58.746161', 0, 'user', 'Prajil P', '', 'prajilprabhan924@gmail.com', 0, 1, '2024-06-27 12:02:24.015927'),
(14, 'pbkdf2_sha256$720000$k8hXa1nGwhnlzn3lb9Ugo9$mDPCy9ctKB+u85bNczkNb0yL3Mpu0qlk49Gzjatxiig=', '2024-06-28 16:12:03.176004', 0, 'john', 'John', '', 'jai@12.co', 0, 1, '2024-06-28 16:11:45.213636'),
(16, 'pbkdf2_sha256$720000$iUDbxaTpZmEnhkHCMVHFVn$lF+xcR8f5kVluZLyNPf/kXtwEyHteQutlXiBILiCw9Q=', '2024-09-29 12:38:16.997119', 0, 'tessajohn', 'Tessa', '', 'tessa@12.com', 0, 1, '2024-09-29 12:37:47.234726'),
(17, 'pbkdf2_sha256$720000$paCC3Z9XRlTd70oijMBv1J$C/xEpjbFwf2iLDgZjxALPi+RfZQxxAnmdwUWDdoVpqU=', '2024-10-03 16:12:55.188092', 0, 'vaishnav', 'Vaishnav', '', 'vaishnavkurup2@gmail.com', 1, 1, '2024-09-30 15:36:03.000000');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user_groups`
--

INSERT INTO `auth_user_groups` (`id`, `user_id`, `group_id`) VALUES
(3, 17, 2);

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2024-06-13 10:17:56.540608', '1', 'CANADA', 1, '[{\"added\": {}}]', 12, 1),
(2, '2024-06-13 10:29:09.709451', '1', 'CANADA', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 12, 1),
(3, '2024-06-13 10:33:14.672318', '2', 'UK', 1, '[{\"added\": {}}]', 12, 1),
(4, '2024-06-13 10:34:25.783989', '3', 'AUSTRALIA', 1, '[{\"added\": {}}]', 12, 1),
(5, '2024-06-13 10:37:08.616117', '4', 'NEW ZEALAND', 1, '[{\"added\": {}}]', 12, 1),
(6, '2024-06-13 10:38:13.494938', '5', 'IRELAND', 1, '[{\"added\": {}}]', 12, 1),
(7, '2024-06-13 10:39:26.993421', '6', 'SWEDen', 1, '[{\"added\": {}}]', 12, 1),
(8, '2024-06-13 10:40:24.277541', '7', 'GERMANY', 1, '[{\"added\": {}}]', 12, 1),
(9, '2024-06-13 10:41:19.338892', '8', 'SWITZERLAND', 1, '[{\"added\": {}}]', 12, 1),
(10, '2024-06-13 10:42:36.982172', '9', 'UNITED STATES', 1, '[{\"added\": {}}]', 12, 1),
(11, '2024-06-13 10:43:26.540330', '10', 'ITALY', 1, '[{\"added\": {}}]', 12, 1),
(12, '2024-06-13 10:44:29.182948', '11', 'DENMARK', 1, '[{\"added\": {}}]', 12, 1),
(13, '2024-06-13 10:45:15.006477', '12', 'SOUTH KOREA', 1, '[{\"added\": {}}]', 12, 1),
(14, '2024-06-13 10:46:58.531535', '13', 'BULGARIA', 1, '[{\"added\": {}}]', 12, 1),
(15, '2024-06-13 10:47:45.494024', '14', 'FRANCE', 1, '[{\"added\": {}}]', 12, 1),
(16, '2024-06-13 10:48:41.442630', '15', 'MALAYSIA', 1, '[{\"added\": {}}]', 12, 1),
(17, '2024-06-13 10:49:40.673146', '16', 'NETHERLAND', 1, '[{\"added\": {}}]', 12, 1),
(18, '2024-06-13 10:50:53.597319', '17', 'RUSSIA', 1, '[{\"added\": {}}]', 12, 1),
(19, '2024-06-13 10:51:42.276777', '18', 'UAE', 1, '[{\"added\": {}}]', 12, 1),
(20, '2024-06-13 10:53:21.638036', '19', 'SINGAPORE', 1, '[{\"added\": {}}]', 12, 1),
(21, '2024-06-13 10:57:08.523380', '20', 'PHILIPPINES', 1, '[{\"added\": {}}]', 12, 1),
(22, '2024-06-13 11:02:29.720683', '1', 'University of Toronto', 1, '[{\"added\": {}}]', 16, 1),
(23, '2024-06-13 11:02:46.179975', '2', 'University of British Columbia', 1, '[{\"added\": {}}]', 16, 1),
(24, '2024-06-13 11:03:00.588534', '3', 'McGill University', 1, '[{\"added\": {}}]', 16, 1),
(25, '2024-06-13 11:03:16.802665', '1', 'Faculty of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(26, '2024-06-13 11:03:33.957496', '2', 'Sauder School of Business', 1, '[{\"added\": {}}]', 15, 1),
(27, '2024-06-13 11:03:43.290716', '3', 'Faculty of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(28, '2024-06-13 11:03:56.499293', '4', 'School of Art and Desig', 1, '[{\"added\": {}}]', 15, 1),
(29, '2024-06-13 11:04:08.569461', '5', 'Faculty of Science', 1, '[{\"added\": {}}]', 15, 1),
(30, '2024-06-13 11:04:20.994327', '6', 'School of Environmental Studies', 1, '[{\"added\": {}}]', 15, 1),
(31, '2024-06-13 11:04:29.341101', '4', 'School of Art and Design', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 15, 1),
(32, '2024-06-13 11:24:49.485946', '1', 'Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(33, '2024-06-13 11:26:52.468942', '2', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(34, '2024-06-13 11:27:24.747786', '3', 'Biomedical Science', 1, '[{\"added\": {}}]', 18, 1),
(35, '2024-06-13 11:27:53.466381', '4', 'Graphic Design', 1, '[{\"added\": {}}]', 18, 1),
(36, '2024-06-13 11:28:25.007517', '5', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(37, '2024-06-13 11:28:45.362599', '6', 'Environmental Management', 1, '[{\"added\": {}}]', 18, 1),
(38, '2024-06-13 11:29:12.405639', '7', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(39, '2024-06-13 11:29:42.090108', '8', 'Finance', 1, '[{\"added\": {}}]', 18, 1),
(40, '2024-06-13 11:30:11.262610', '9', 'Public Health', 1, '[{\"added\": {}}]', 18, 1),
(41, '2024-06-13 11:30:43.568085', '10', 'Interior Design', 1, '[{\"added\": {}}]', 18, 1),
(42, '2024-06-13 13:12:00.493621', '1', 'Study Abroad Scholarship 1', 1, '[{\"added\": {}}]', 17, 1),
(43, '2024-06-13 13:16:31.979151', '2', 'Study abroad scholarship in canada', 1, '[{\"added\": {}}]', 17, 1),
(44, '2024-06-13 13:18:02.388648', '3', 'Study Abroad Scholarship 2', 1, '[{\"added\": {}}]', 17, 1),
(45, '2024-06-13 13:19:07.219446', '1', 'Study Abroad Scholarship in Canada1', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 17, 1),
(46, '2024-06-13 13:19:16.244478', '2', 'Study abroad scholarship in Canada2', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 17, 1),
(47, '2024-06-13 13:19:31.735527', '3', 'Study Abroad Scholarship Canada3', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 17, 1),
(48, '2024-06-13 13:22:15.859042', '1', 'Maple Lodge', 1, '[{\"added\": {}}]', 13, 1),
(49, '2024-06-13 13:27:19.643265', '2', 'Pine Hall', 1, '[{\"added\": {}}]', 13, 1),
(50, '2024-06-13 13:27:49.726103', '1', 'Maple Lodge', 2, '[{\"changed\": {\"fields\": [\"Rate\", \"Nearby attractions\"]}}]', 13, 1),
(51, '2024-06-13 14:02:09.736091', '2', 'Pine Hall', 2, '[{\"changed\": {\"fields\": [\"Nearby attractions\"]}}]', 13, 1),
(52, '2024-06-14 02:15:08.398748', '6', 'SWEDEN', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 12, 1),
(53, '2024-06-14 06:09:47.622224', '1', 'student', 1, '[{\"added\": {}}]', 3, 1),
(54, '2024-06-14 06:10:25.564656', '2', 'maha', 1, '[{\"added\": {}}]', 4, 1),
(55, '2024-06-14 06:10:42.022582', '2', 'maha', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 1),
(56, '2024-06-15 06:35:03.125282', '2', 'maha', 3, '', 4, 1),
(57, '2024-06-15 06:38:17.739218', '3', 'hai', 2, '[{\"changed\": {\"fields\": [\"Superuser status\", \"Groups\"]}}]', 4, 1),
(58, '2024-06-15 08:08:35.629616', '4', 'hello', 1, '[{\"added\": {}}]', 4, 1),
(59, '2024-06-15 08:09:37.910572', '4', 'hello', 2, '[{\"changed\": {\"fields\": [\"Staff status\"]}}]', 4, 1),
(60, '2024-06-16 08:38:34.733353', '1', 'Batch object (1)', 1, '[{\"added\": {}}]', 19, 1),
(61, '2024-06-16 09:50:17.110666', '1', 'Batch object (1)', 2, '[{\"changed\": {\"fields\": [\"Start time\", \"End time\"]}}]', 19, 1),
(62, '2024-06-16 09:57:58.246525', '1', 'Batch object (1)', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 19, 1),
(63, '2024-06-16 09:58:26.190981', '1', 'Batch object (1)', 2, '[{\"changed\": {\"fields\": [\"Online\"]}}]', 19, 1),
(64, '2024-06-16 10:00:34.041913', '2', 'Batch object (2)', 1, '[{\"added\": {}}]', 19, 1),
(65, '2024-06-16 10:01:14.450796', '2', 'Batch object (2)', 2, '[{\"changed\": {\"fields\": [\"Online\"]}}]', 19, 1),
(66, '2024-06-16 10:03:45.878044', '3', 'Batch object (3)', 1, '[{\"added\": {}}]', 19, 1),
(67, '2024-06-16 10:04:54.418978', '4', 'Batch object (4)', 1, '[{\"added\": {}}]', 19, 1),
(68, '2024-06-16 10:05:08.309035', '4', 'Batch object (4)', 2, '[{\"changed\": {\"fields\": [\"Online\"]}}]', 19, 1),
(69, '2024-06-16 10:09:46.996981', '5', 'Batch object (5)', 1, '[{\"added\": {}}]', 19, 1),
(70, '2024-06-16 10:10:15.404694', '3', 'Batch object (3)', 2, '[{\"changed\": {\"fields\": [\"Location\"]}}]', 19, 1),
(71, '2024-06-16 10:20:42.238313', '6', 'Batch object (6)', 1, '[{\"added\": {}}]', 19, 1),
(72, '2024-06-16 10:27:14.518291', '1', 'OET', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(73, '2024-06-16 10:27:38.478331', '2', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(74, '2024-06-16 10:27:43.669757', '2', 'IELTS', 2, '[]', 19, 1),
(75, '2024-06-16 10:28:03.318973', '3', 'OET', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(76, '2024-06-16 10:28:09.711317', '4', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(77, '2024-06-16 10:28:17.188630', '5', 'TOEFL', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(78, '2024-06-16 10:28:25.628639', '6', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(79, '2024-06-16 10:47:36.100160', '6', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(80, '2024-06-16 10:47:56.171940', '6', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(81, '2024-06-16 10:49:16.869959', '7', 'Toefl', 1, '[{\"added\": {}}]', 19, 1),
(82, '2024-06-16 10:50:17.492941', '8', 'PTE', 1, '[{\"added\": {}}]', 19, 1),
(83, '2024-06-16 10:51:21.379911', '9', 'German Language', 1, '[{\"added\": {}}]', 19, 1),
(84, '2024-06-16 10:52:44.263678', '10', 'PTE', 1, '[{\"added\": {}}]', 19, 1),
(85, '2024-06-17 13:36:33.018897', '3', 'hai', 3, '', 4, 1),
(86, '2024-06-17 17:18:26.315099', '1', 'haii', 1, '[{\"added\": {}}]', 10, 1),
(87, '2024-06-17 17:26:46.890879', '1', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 10, 1),
(88, '2024-06-17 17:28:18.875710', '1', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Textbooks\"]}}]', 10, 1),
(89, '2024-06-17 17:33:17.228319', '1', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[]', 10, 1),
(90, '2024-06-17 17:33:40.207912', '2', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 1, '[{\"added\": {}}]', 10, 1),
(91, '2024-06-17 17:33:41.506569', '3', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 1, '[{\"added\": {}}]', 10, 1),
(92, '2024-06-17 17:33:42.915615', '4', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 1, '[{\"added\": {}}]', 10, 1),
(93, '2024-06-17 17:34:01.022974', '5', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 1, '[{\"added\": {}}]', 10, 1),
(94, '2024-06-17 17:53:16.408152', '1', 'Global Education Hub', 1, '[{\"added\": {}}]', 11, 1),
(95, '2024-06-21 15:17:14.494520', '4', 'University of Oxford', 1, '[{\"added\": {}}]', 16, 1),
(96, '2024-06-21 15:24:18.734097', '7', 'Institute of Computer Science', 1, '[{\"added\": {}}]', 15, 1),
(97, '2024-06-21 15:26:23.461272', '11', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(98, '2024-06-21 15:26:36.793416', '11', 'Physics', 2, '[]', 18, 1),
(99, '2024-06-21 15:27:18.302237', '12', 'Artificial Intelligence', 1, '[{\"added\": {}}]', 18, 1),
(100, '2024-06-21 15:28:07.671026', '11', 'Computer Science', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Fees\"]}}]', 18, 1),
(101, '2024-06-21 15:29:11.120110', '5', 'University of Cambridge', 1, '[{\"added\": {}}]', 16, 1),
(102, '2024-06-21 15:29:45.390419', '8', 'Institute of Physics', 1, '[{\"added\": {}}]', 15, 1),
(103, '2024-06-21 15:29:49.131006', '13', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(104, '2024-06-21 15:30:17.422360', '14', 'Quantum Mechanics', 1, '[{\"added\": {}}]', 18, 1),
(105, '2024-06-21 15:30:44.665692', '6', 'Imperial College London', 1, '[{\"added\": {}}]', 16, 1),
(106, '2024-06-21 15:32:06.316601', '9', 'Institute of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(107, '2024-06-21 15:32:27.736037', '15', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(108, '2024-06-21 15:32:57.576335', '16', 'Electrical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(109, '2024-06-21 15:36:13.835193', '7', 'University of Sydney', 1, '[{\"added\": {}}]', 16, 1),
(110, '2024-06-21 15:36:26.178637', '10', 'Business School', 1, '[{\"added\": {}}]', 15, 1),
(111, '2024-06-21 15:36:44.579200', '17', 'Bachelor of Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(112, '2024-06-21 15:40:07.360813', '8', 'University of Melbourne', 1, '[{\"added\": {}}]', 16, 1),
(113, '2024-06-21 15:40:26.592838', '11', 'Business School', 1, '[{\"added\": {}}]', 15, 1),
(114, '2024-06-21 15:40:49.447750', '18', 'Bachelor of Business Administration\'', 1, '[{\"added\": {}}]', 18, 1),
(115, '2024-06-21 15:41:06.273425', '9', 'Australian National University', 1, '[{\"added\": {}}]', 16, 1),
(116, '2024-06-21 15:41:21.523312', '12', 'Law School', 1, '[{\"added\": {}}]', 15, 1),
(117, '2024-06-21 15:41:38.124484', '19', 'Bachelor of Laws (LLB)', 1, '[{\"added\": {}}]', 18, 1),
(118, '2024-06-21 15:42:09.865808', '10', 'Australian National University\'', 1, '[{\"added\": {}}]', 16, 1),
(119, '2024-06-21 15:42:22.367329', '13', 'ANU College of Business and Economics', 1, '[{\"added\": {}}]', 15, 1),
(120, '2024-06-21 15:42:45.735739', '20', 'Bachelor of Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(121, '2024-06-21 15:44:00.294371', '14', 'ANU College of Engineering and Computer Science', 1, '[{\"added\": {}}]', 15, 1),
(122, '2024-06-21 15:44:25.419072', '10', 'Australian National University\'', 3, '', 16, 1),
(123, '2024-06-21 15:46:30.270912', '21', 'Bachelor of Engineering (Software)', 1, '[{\"added\": {}}]', 18, 1),
(124, '2024-06-21 15:46:48.211683', '15', 'ANU College of Business and Economics', 1, '[{\"added\": {}}]', 15, 1),
(125, '2024-06-21 15:47:12.895256', '22', 'Bachelor of Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(126, '2024-06-21 15:47:38.406310', '11', 'University of Melbourne', 1, '[{\"added\": {}}]', 16, 1),
(127, '2024-06-21 15:47:51.097323', '16', 'Melbourne Business School', 1, '[{\"added\": {}}]', 15, 1),
(128, '2024-06-21 15:48:06.515045', '23', 'Master of Business Analytics', 1, '[{\"added\": {}}]', 18, 1),
(129, '2024-06-21 15:48:28.913848', '17', 'Melbourne School of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(130, '2024-06-21 15:48:57.574604', '24', 'Master of Engineering (Civil)', 1, '[{\"added\": {}}]', 18, 1),
(131, '2024-06-21 15:50:13.808501', '12', 'University of Auckland', 1, '[{\"added\": {}}]', 16, 1),
(132, '2024-06-21 15:50:29.008238', '18', 'School of Business', 1, '[{\"added\": {}}]', 15, 1),
(133, '2024-06-21 15:51:41.524646', '25', 'Bachelor of Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(134, '2024-06-21 15:51:56.160218', '13', 'University of Otago', 1, '[{\"added\": {}}]', 16, 1),
(135, '2024-06-21 15:52:05.935808', '19', 'Faculty of Arts', 1, '[{\"added\": {}}]', 15, 1),
(136, '2024-06-21 15:53:34.257501', '19', 'Faculty of Arts', 2, '[{\"changed\": {\"fields\": [\"University\"]}}]', 15, 1),
(137, '2024-06-21 15:53:36.301602', '26', 'Bachelor of Arts (Hons) in English', 1, '[{\"added\": {}}]', 18, 1),
(138, '2024-06-21 15:53:50.126520', '20', '\"School of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(139, '2024-06-21 15:54:21.022783', '27', 'Bachelor of Medicine and Surgery', 1, '[{\"added\": {}}]', 18, 1),
(140, '2024-06-21 15:55:29.981122', '21', 'Auckland Institute of Technology', 1, '[{\"added\": {}}]', 15, 1),
(141, '2024-06-21 15:55:54.997133', '28', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(142, '2024-06-21 15:56:32.955091', '29', 'Engineering', 1, '[{\"added\": {}}]', 18, 1),
(143, '2024-06-21 15:56:55.715548', '22', 'Otago Polytechnic', 1, '[{\"added\": {}}]', 15, 1),
(144, '2024-06-21 15:57:35.831481', '30', 'Art and Design', 1, '[{\"added\": {}}]', 18, 1),
(145, '2024-06-21 15:59:53.551660', '14', 'University of Dublin', 1, '[{\"added\": {}}]', 16, 1),
(146, '2024-06-21 16:00:10.407875', '15', 'National University of Ireland, Galway', 1, '[{\"added\": {}}]', 16, 1),
(147, '2024-06-21 16:00:28.502693', '23', 'School of Business', 1, '[{\"added\": {}}]', 15, 1),
(148, '2024-06-21 16:00:48.336536', '23', 'School of Business', 2, '[{\"changed\": {\"fields\": [\"University\"]}}]', 15, 1),
(149, '2024-06-21 16:01:17.777915', '24', 'Faculty of Arts', 1, '[{\"added\": {}}]', 15, 1),
(150, '2024-06-21 16:01:40.528166', '25', 'College of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(151, '2024-06-21 16:01:49.992310', '26', 'School of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(152, '2024-06-21 16:02:11.235333', '31', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(153, '2024-06-21 16:02:40.194928', '32', 'Art Histor', 1, '[{\"added\": {}}]', 18, 1),
(154, '2024-06-21 16:03:02.585327', '33', 'Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(155, '2024-06-21 16:03:31.038700', '34', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(156, '2024-06-21 16:03:54.503763', '35', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(157, '2024-06-21 16:04:20.454788', '36', 'Environmental Studies', 1, '[{\"added\": {}}]', 18, 1),
(158, '2024-06-21 16:05:41.074510', '16', 'University of Stockholm', 1, '[{\"added\": {}}]', 16, 1),
(159, '2024-06-21 16:05:56.141306', '17', 'Uppsala University', 1, '[{\"added\": {}}]', 16, 1),
(160, '2024-06-21 16:06:11.597874', '27', 'Stockholm Institute of Technology', 1, '[{\"added\": {}}]', 15, 1),
(161, '2024-06-21 16:06:28.608477', '28', 'Uppsala School of Economics', 1, '[{\"added\": {}}]', 15, 1),
(162, '2024-06-21 16:07:47.889746', '37', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(163, '2024-06-21 16:08:06.283024', '38', 'Economics', 1, '[{\"added\": {}}]', 18, 1),
(164, '2024-06-21 16:08:30.277414', '39', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(165, '2024-06-21 16:08:54.933734', '40', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(166, '2024-06-21 16:09:15.977418', '41', 'Art History', 1, '[{\"added\": {}}]', 18, 1),
(167, '2024-06-21 16:09:40.562697', '42', 'Political Science', 1, '[{\"added\": {}}]', 18, 1),
(168, '2024-06-21 16:12:14.515508', '18', 'Technical University of Munich\'', 1, '[{\"added\": {}}]', 16, 1),
(169, '2024-06-21 16:12:31.562681', '19', 'Heidelberg University', 1, '[{\"added\": {}}]', 16, 1),
(170, '2024-06-21 16:12:44.426483', '20', 'Freie Universität Berlin', 1, '[{\"added\": {}}]', 16, 1),
(171, '2024-06-21 16:12:59.842748', '21', 'RWTH Aachen University', 1, '[{\"added\": {}}]', 16, 1),
(172, '2024-06-21 16:13:18.121666', '22', 'University of Hamburg', 1, '[{\"added\": {}}]', 16, 1),
(173, '2024-06-21 16:14:01.981748', '29', 'School of Electrical Engineering and Computer Science', 1, '[{\"added\": {}}]', 15, 1),
(174, '2024-06-21 16:14:34.148826', '30', 'School of Architecture', 1, '[{\"added\": {}}]', 15, 1),
(175, '2024-06-21 16:14:48.773861', '31', 'School of Architecture', 1, '[{\"added\": {}}]', 15, 1),
(176, '2024-06-21 16:15:06.947756', '32', 'Department of Physics', 1, '[{\"added\": {}}]', 15, 1),
(177, '2024-06-21 16:15:23.221768', '33', 'Faculty of Mechanical Engineering', 1, '[{\"added\": {}}]', 15, 1),
(178, '2024-06-21 16:15:38.991857', '34', 'Faculty of Law', 1, '[{\"added\": {}}]', 15, 1),
(179, '2024-06-21 16:16:38.532798', '43', 'Computer Science\'', 1, '[{\"added\": {}}]', 18, 1),
(180, '2024-06-21 16:17:42.058229', '44', 'Electrical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(181, '2024-06-21 16:19:02.201570', '31', 'Faculty of Medicine', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 15, 1),
(182, '2024-06-21 16:19:36.730688', '45', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(183, '2024-06-21 16:20:08.086386', '46', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(184, '2024-06-21 16:20:37.465377', '47', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(185, '2024-06-21 16:21:01.912269', '48', 'Law', 1, '[{\"added\": {}}]', 18, 1),
(186, '2024-06-21 16:23:51.500595', '7', 'GERMANY', 2, '[{\"changed\": {\"fields\": [\"Quick facts\"]}}]', 12, 1),
(187, '2024-06-21 16:26:02.024636', '23', 'University of Zurich', 1, '[{\"added\": {}}]', 16, 1),
(188, '2024-06-21 16:26:19.057541', '24', 'ETH Zurich', 1, '[{\"added\": {}}]', 16, 1),
(189, '2024-06-21 16:26:38.894348', '25', 'University of Geneva', 1, '[{\"added\": {}}]', 16, 1),
(190, '2024-06-21 16:26:59.004312', '35', 'Faculty of Science', 1, '[{\"added\": {}}]', 15, 1),
(191, '2024-06-21 16:27:12.420001', '36', 'Faculty of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(192, '2024-06-21 16:27:27.051245', '37', 'Computer Science Department', 1, '[{\"added\": {}}]', 15, 1),
(193, '2024-06-21 16:27:41.130328', '38', 'Electrical Engineering Department', 1, '[{\"added\": {}}]', 15, 1),
(194, '2024-06-21 16:27:53.377942', '39', 'Faculty of Law', 1, '[{\"added\": {}}]', 15, 1),
(195, '2024-06-21 16:28:05.970163', '40', 'Faculty of Economics', 1, '[{\"added\": {}}]', 15, 1),
(196, '2024-06-21 16:28:41.710668', '49', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(197, '2024-06-21 16:29:10.513696', '50', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(198, '2024-06-21 16:29:32.080531', '51', 'Data Science', 1, '[{\"added\": {}}]', 18, 1),
(199, '2024-06-21 16:29:59.528919', '52', 'Electrical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(200, '2024-06-21 16:30:20.554163', '53', 'Law', 1, '[{\"added\": {}}]', 18, 1),
(201, '2024-06-21 16:30:47.863922', '54', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(202, '2024-06-21 16:35:45.378346', '26', 'Harvard University', 1, '[{\"added\": {}}]', 16, 1),
(203, '2024-06-21 16:36:01.053351', '27', 'Stanford University', 1, '[{\"added\": {}}]', 16, 1),
(204, '2024-06-21 16:36:32.067039', '28', 'Massachusetts Institute of Technology (MIT)', 1, '[{\"added\": {}}]', 16, 1),
(205, '2024-06-21 16:37:30.729430', '29', 'University of California', 1, '[{\"added\": {}}]', 16, 1),
(206, '2024-06-21 16:37:48.395507', '30', 'California Institute of Technology (Caltech)', 1, '[{\"added\": {}}]', 16, 1),
(207, '2024-06-21 16:38:02.960178', '31', 'University of Chicago', 1, '[{\"added\": {}}]', 16, 1),
(208, '2024-06-21 16:38:28.036202', '41', 'Harvard Business School', 1, '[{\"added\": {}}]', 15, 1),
(209, '2024-06-21 16:39:14.998311', '42', 'Stanford Graduate School of Business', 1, '[{\"added\": {}}]', 15, 1),
(210, '2024-06-21 16:39:28.598285', '43', 'MIT School of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(211, '2024-06-21 16:40:02.756661', '44', 'UC Berkeley College of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(212, '2024-06-21 16:40:30.099861', '29', 'University of California, Berkeley', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 16, 1),
(213, '2024-06-21 16:41:02.354584', '45', 'Caltech Division of Engineering and Applied Science', 1, '[{\"added\": {}}]', 15, 1),
(214, '2024-06-21 16:41:19.341859', '46', 'University of Chicago Booth School of Business', 1, '[{\"added\": {}}]', 15, 1),
(215, '2024-06-21 16:41:57.516461', '55', 'MBA Program', 1, '[{\"added\": {}}]', 18, 1),
(216, '2024-06-21 16:42:35.325824', '56', 'Master of Science in Management', 1, '[{\"added\": {}}]', 18, 1),
(217, '2024-06-21 16:43:04.409721', '57', 'Bachelor of Science in Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(218, '2024-06-21 17:41:47.472018', '58', 'Master of Engineering', 1, '[{\"added\": {}}]', 18, 1),
(219, '2024-06-21 17:42:32.571914', '59', 'Ph.D. in Engineering\'', 1, '[{\"added\": {}}]', 18, 1),
(220, '2024-06-21 17:43:02.855178', '60', 'Executive MBA Program', 1, '[{\"added\": {}}]', 18, 1),
(221, '2024-06-21 17:44:16.225188', '32', 'University of Rome', 1, '[{\"added\": {}}]', 16, 1),
(222, '2024-06-21 17:45:04.031125', '47', 'School of Arts', 1, '[{\"added\": {}}]', 15, 1),
(223, '2024-06-21 17:45:17.150077', '48', 'School of Arts', 1, '[{\"added\": {}}]', 15, 1),
(224, '2024-06-21 17:45:53.476951', '48', 'Engineering School', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 15, 1),
(225, '2024-06-21 17:46:32.418429', '61', 'Art History', 1, '[{\"added\": {}}]', 18, 1),
(226, '2024-06-21 17:46:59.134971', '62', 'Painting Techniques', 1, '[{\"added\": {}}]', 18, 1),
(227, '2024-06-21 17:47:17.525993', '63', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(228, '2024-06-21 17:47:41.336271', '64', 'Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(229, '2024-06-21 17:48:05.077878', '65', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(230, '2024-06-21 17:48:28.203249', '66', 'Italian Literature', 1, '[{\"added\": {}}]', 18, 1),
(231, '2024-06-21 17:49:20.653774', '33', 'University of Copenhagen', 1, '[{\"added\": {}}]', 16, 1),
(232, '2024-06-21 17:49:33.354560', '34', 'Aarhus University', 1, '[{\"added\": {}}]', 16, 1),
(233, '2024-06-21 17:49:53.019632', '35', 'Technical University of Denmark', 1, '[{\"added\": {}}]', 16, 1),
(234, '2024-06-21 17:50:09.930918', '49', 'Faculty of Science', 1, '[{\"added\": {}}]', 15, 1),
(235, '2024-06-21 17:50:25.530245', '50', 'Faculty of Humanities', 1, '[{\"added\": {}}]', 15, 1),
(236, '2024-06-21 17:50:56.348221', '51', 'School of Business and Social Sciences', 1, '[{\"added\": {}}]', 15, 1),
(237, '2024-06-21 17:51:08.945265', '52', 'Faculty of Health Sciences', 1, '[{\"added\": {}}]', 15, 1),
(238, '2024-06-21 17:51:23.373595', '53', 'Department of Electrical Engineering', 1, '[{\"added\": {}}]', 15, 1),
(239, '2024-06-21 17:51:34.395997', '54', 'Department of Civil Engineering', 1, '[{\"added\": {}}]', 15, 1),
(240, '2024-06-21 17:52:24.674696', '67', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(241, '2024-06-21 17:52:55.219081', '68', 'Literature Studies', 1, '[{\"added\": {}}]', 18, 1),
(242, '2024-06-21 17:53:27.188838', '69', 'International Business', 1, '[{\"added\": {}}]', 18, 1),
(243, '2024-06-21 17:54:03.391770', '70', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(244, '2024-06-21 17:54:19.992061', '71', 'Power Systems Engineering', 1, '[{\"added\": {}}]', 18, 1),
(245, '2024-06-21 17:54:38.365349', '72', 'Structural Engineering', 1, '[{\"added\": {}}]', 18, 1),
(246, '2024-06-21 17:56:11.460974', '36', 'Seoul National University', 1, '[{\"added\": {}}]', 16, 1),
(247, '2024-06-21 17:56:30.479758', '37', 'Korea University', 1, '[{\"added\": {}}]', 16, 1),
(248, '2024-06-21 17:56:50.219302', '38', 'Yonsei University', 1, '[{\"added\": {}}]', 16, 1),
(249, '2024-06-21 17:57:08.020319', '39', 'Pohang University of Science and Technology (POSTECH)', 1, '[{\"added\": {}}]', 16, 1),
(250, '2024-06-21 17:57:24.492794', '40', 'KAIST - Korea Advanced Institute of Science and Technology', 1, '[{\"added\": {}}]', 16, 1),
(251, '2024-06-21 17:57:37.303169', '41', 'Ewha Womans University', 1, '[{\"added\": {}}]', 16, 1),
(252, '2024-06-21 17:59:27.488678', '41', 'Ewha Womans University', 3, '', 16, 1),
(253, '2024-06-21 17:59:27.513910', '40', 'KAIST - Korea Advanced Institute of Science and Technology', 3, '', 16, 1),
(254, '2024-06-21 17:59:27.513910', '39', 'Pohang University of Science and Technology (POSTECH)', 3, '', 16, 1),
(255, '2024-06-21 18:00:22.257454', '55', 'Language Education Institute', 1, '[{\"added\": {}}]', 15, 1),
(256, '2024-06-21 18:00:36.781100', '56', 'International Summer Institute', 1, '[{\"added\": {}}]', 15, 1),
(257, '2024-06-21 18:00:48.991344', '57', 'Yonsei International Campus', 1, '[{\"added\": {}}]', 15, 1),
(258, '2024-06-21 18:01:26.290138', '73', 'Korean Language Program', 1, '[{\"added\": {}}]', 18, 1),
(259, '2024-06-21 18:01:51.241597', '74', 'Global Business Program', 1, '[{\"added\": {}}]', 18, 1),
(260, '2024-06-21 18:02:10.322153', '75', 'International Studies', 1, '[{\"added\": {}}]', 18, 1),
(261, '2024-06-21 18:03:36.083493', '76', 'East Asian Studies', 1, '[{\"added\": {}}]', 18, 1),
(262, '2024-06-21 18:57:35.003065', '42', 'Sofia University', 1, '[{\"added\": {}}]', 16, 1),
(263, '2024-06-21 18:57:49.827577', '43', 'Plovdiv University', 1, '[{\"added\": {}}]', 16, 1),
(264, '2024-06-21 18:58:06.441563', '44', 'Varna University', 1, '[{\"added\": {}}]', 16, 1),
(265, '2024-06-21 18:58:24.321395', '45', 'Burgas University', 1, '[{\"added\": {}}]', 16, 1),
(266, '2024-06-21 18:58:45.511654', '46', 'Veliko Tarnovo University', 1, '[{\"added\": {}}]', 16, 1),
(267, '2024-06-21 18:59:02.009043', '47', 'Ruse University', 1, '[{\"added\": {}}]', 16, 1),
(268, '2024-06-21 18:59:59.735557', '58', 'Faculty of Mathematics and Informatics', 1, '[{\"added\": {}}]', 15, 1),
(269, '2024-06-21 19:00:14.227933', '59', 'Faculty of Economics', 1, '[{\"added\": {}}]', 15, 1),
(270, '2024-06-21 19:00:30.112688', '60', 'Faculty of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(271, '2024-06-21 19:00:53.805168', '61', 'Faculty of Law', 1, '[{\"added\": {}}]', 15, 1),
(272, '2024-06-21 19:01:11.419438', '62', 'Faculty of Arts', 1, '[{\"added\": {}}]', 15, 1),
(273, '2024-06-21 19:01:25.952987', '63', 'Faculty of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(274, '2024-06-21 19:01:57.080245', '77', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(275, '2024-06-21 19:02:16.532468', '78', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(276, '2024-06-21 19:02:49.212690', '79', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(277, '2024-06-21 19:03:17.549521', '80', 'International Law\'', 1, '[{\"added\": {}}]', 18, 1),
(278, '2024-06-21 19:03:36.793179', '81', 'Fine Arts', 1, '[{\"added\": {}}]', 18, 1),
(279, '2024-06-21 19:04:02.030410', '82', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(280, '2024-06-21 19:05:27.957880', '48', 'University of Paris', 1, '[{\"added\": {}}]', 16, 1),
(281, '2024-06-21 19:05:41.667980', '49', 'University of Lyon', 1, '[{\"added\": {}}]', 16, 1),
(282, '2024-06-21 19:06:09.966579', '50', 'University of Bordeaux', 1, '[{\"added\": {}}]', 16, 1),
(283, '2024-06-21 19:06:29.693402', '64', 'Institute of Science', 1, '[{\"added\": {}}]', 15, 1),
(284, '2024-06-21 19:06:43.154530', '65', 'Institute of Arts', 1, '[{\"added\": {}}]', 15, 1),
(285, '2024-06-21 19:06:56.341534', '66', 'Institute of Technology', 1, '[{\"added\": {}}]', 15, 1),
(286, '2024-06-21 19:07:10.653681', '67', 'Institute of Humanities', 1, '[{\"added\": {}}]', 15, 1),
(287, '2024-06-21 19:07:22.931551', '68', 'Institute of Business', 1, '[{\"added\": {}}]', 15, 1),
(288, '2024-06-21 19:07:33.758813', '69', 'Institute of Business', 1, '[{\"added\": {}}]', 15, 1),
(289, '2024-06-21 19:08:08.050987', '83', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(290, '2024-06-21 19:08:33.928343', '84', 'Chemistry', 1, '[{\"added\": {}}]', 18, 1),
(291, '2024-06-21 19:08:55.324268', '85', 'History of Art', 1, '[{\"added\": {}}]', 18, 1),
(292, '2024-06-21 19:09:16.318875', '86', 'Music', 1, '[{\"added\": {}}]', 18, 1),
(293, '2024-06-21 19:09:38.494141', '87', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(294, '2024-06-21 19:09:55.525467', '88', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(295, '2024-06-21 19:10:13.156588', '89', 'Philosophy', 1, '[{\"added\": {}}]', 18, 1),
(296, '2024-06-21 19:10:38.254945', '90', 'Literature', 1, '[{\"added\": {}}]', 18, 1),
(297, '2024-06-21 19:10:58.822140', '91', 'Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(298, '2024-06-21 19:11:17.558130', '92', 'Economics', 1, '[{\"added\": {}}]', 18, 1),
(299, '2024-06-21 19:12:18.850007', '69', 'Institute of Medicine', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 15, 1),
(300, '2024-06-21 19:12:34.656935', '93', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(301, '2024-06-21 19:12:51.981976', '94', 'Nursing', 1, '[{\"added\": {}}]', 18, 1),
(302, '2024-06-21 19:14:09.404503', '51', 'University of Malaya', 1, '[{\"added\": {}}]', 16, 1),
(303, '2024-06-21 19:14:23.890307', '52', 'Universiti Kebangsaan Malaysia', 1, '[{\"added\": {}}]', 16, 1),
(304, '2024-06-21 19:14:42.851264', '70', 'Faculty of Computer Science', 1, '[{\"added\": {}}]', 15, 1),
(305, '2024-06-21 19:14:56.906977', '71', 'Faculty of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(306, '2024-06-21 19:15:10.322073', '72', 'Faculty of Business', 1, '[{\"added\": {}}]', 15, 1),
(307, '2024-06-21 19:15:34.043907', '73', 'Faculty of Arts', 1, '[{\"added\": {}}]', 15, 1),
(308, '2024-06-21 19:16:13.037540', '95', 'Bachelor of Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(309, '2024-06-21 19:16:31.792392', '96', 'Master of Data Science', 1, '[{\"added\": {}}]', 18, 1),
(310, '2024-06-21 19:16:54.197693', '97', 'Bachelor of Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(311, '2024-06-21 19:17:15.637798', '98', 'Master of Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(312, '2024-06-21 19:17:38.172631', '99', 'Bachelor of Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(313, '2024-06-21 19:17:55.214867', '100', 'Master of Finance', 1, '[{\"added\": {}}]', 18, 1),
(314, '2024-06-21 19:18:17.745184', '101', 'Bachelor of Arts in English Literature', 1, '[{\"added\": {}}]', 18, 1),
(315, '2024-06-21 19:18:34.656415', '102', 'Master of Fine Arts', 1, '[{\"added\": {}}]', 18, 1),
(316, '2024-06-21 19:24:05.869509', '53', 'University of Amsterdam', 1, '[{\"added\": {}}]', 16, 1),
(317, '2024-06-21 19:24:21.841461', '54', 'Delft University of Technology', 1, '[{\"added\": {}}]', 16, 1),
(318, '2024-06-21 19:24:34.485900', '74', 'Faculty of Science', 1, '[{\"added\": {}}]', 15, 1),
(319, '2024-06-21 19:24:51.739534', '75', 'Faculty of Humanities', 1, '[{\"added\": {}}]', 15, 1),
(320, '2024-06-21 19:25:02.961811', '76', 'Faculty of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(321, '2024-06-21 19:25:23.959100', '77', 'Faculty of Architecture', 1, '[{\"added\": {}}]', 15, 1),
(322, '2024-06-21 19:25:48.497034', '103', 'Physics', 1, '[{\"added\": {}}]', 18, 1),
(323, '2024-06-21 19:26:09.256699', '104', 'Chemistry', 1, '[{\"added\": {}}]', 18, 1),
(324, '2024-06-21 19:26:25.979075', '105', 'History', 1, '[{\"added\": {}}]', 18, 1),
(325, '2024-06-21 19:26:57.627235', '106', 'Philosophy', 1, '[{\"added\": {}}]', 18, 1),
(326, '2024-06-21 19:27:35.821095', '107', 'Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(327, '2024-06-21 19:27:58.296899', '108', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(328, '2024-06-21 19:28:55.428283', '55', 'Moscow State University', 1, '[{\"added\": {}}]', 16, 1),
(329, '2024-06-21 19:29:07.829793', '56', 'Saint Petersburg State University', 1, '[{\"added\": {}}]', 16, 1),
(330, '2024-06-21 19:29:18.709273', '78', 'Institute of Physics', 1, '[{\"added\": {}}]', 15, 1),
(331, '2024-06-21 19:29:32.195257', '79', 'Institute of Chemistry', 1, '[{\"added\": {}}]', 15, 1),
(332, '2024-06-21 19:29:42.839923', '80', 'Institute of Economic', 1, '[{\"added\": {}}]', 15, 1),
(333, '2024-06-21 19:29:55.077635', '81', 'Institute of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(334, '2024-06-21 19:30:35.453385', '109', 'Quantum Mechanics', 1, '[{\"added\": {}}]', 18, 1),
(335, '2024-06-21 19:30:53.468203', '110', 'Thermodynamics', 1, '[{\"added\": {}}]', 18, 1),
(336, '2024-06-21 19:31:09.698136', '111', 'Organic Chemistry', 1, '[{\"added\": {}}]', 18, 1),
(337, '2024-06-21 19:31:28.740870', '112', 'Inorganic Chemistry', 1, '[{\"added\": {}}]', 18, 1),
(338, '2024-06-21 19:32:03.640363', '113', 'Microeconomics', 1, '[{\"added\": {}}]', 18, 1),
(339, '2024-06-21 19:32:26.384637', '114', 'Macroeconomics', 1, '[{\"added\": {}}]', 18, 1),
(340, '2024-06-21 19:32:44.351535', '115', 'General Medicine', 1, '[{\"added\": {}}]', 18, 1),
(341, '2024-06-21 19:33:03.322893', '116', 'Surgery', 1, '[{\"added\": {}}]', 18, 1),
(342, '2024-06-21 19:33:10.991434', '113', 'Microeconomics', 2, '[{\"changed\": {\"fields\": [\"Institute\"]}}]', 18, 1),
(343, '2024-06-21 19:34:06.986577', '57', 'University of Dubai', 1, '[{\"added\": {}}]', 16, 1),
(344, '2024-06-21 19:34:20.859333', '58', 'Khalifa University', 1, '[{\"added\": {}}]', 16, 1),
(345, '2024-06-21 19:34:32.126181', '82', 'Institute of Business Administration', 1, '[{\"added\": {}}]', 15, 1),
(346, '2024-06-21 19:34:46.684653', '83', 'Institute of Computer Science', 1, '[{\"added\": {}}]', 15, 1),
(347, '2024-06-21 19:35:00.557091', '84', 'Institute of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(348, '2024-06-21 19:35:12.807779', '85', 'Institute of Medicine', 1, '[{\"added\": {}}]', 15, 1),
(349, '2024-06-21 19:35:35.326079', '117', 'Business Managemen', 1, '[{\"added\": {}}]', 18, 1),
(350, '2024-06-21 19:35:56.373487', '118', 'Marketing', 1, '[{\"added\": {}}]', 18, 1),
(351, '2024-06-21 19:36:13.062812', '119', 'Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(352, '2024-06-21 19:36:29.973760', '120', 'Software Engineering', 1, '[{\"added\": {}}]', 18, 1),
(353, '2024-06-21 19:36:51.274529', '121', 'Mechanical Engineering', 1, '[{\"added\": {}}]', 18, 1),
(354, '2024-06-21 19:37:06.890978', '122', 'Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(355, '2024-06-21 19:37:26.710597', '123', 'Medicine', 1, '[{\"added\": {}}]', 18, 1),
(356, '2024-06-21 19:37:42.950593', '124', 'Nursing', 1, '[{\"added\": {}}]', 18, 1),
(357, '2024-06-21 19:38:24.446486', '59', 'National University of Singapore', 1, '[{\"added\": {}}]', 16, 1),
(358, '2024-06-21 19:38:39.310213', '60', 'Nanyang Technological University', 1, '[{\"added\": {}}]', 16, 1),
(359, '2024-06-21 19:38:57.293329', '86', 'School of Computing', 1, '[{\"added\": {}}]', 15, 1),
(360, '2024-06-21 19:39:11.324067', '87', 'Faculty of Arts and Social Sciences', 1, '[{\"added\": {}}]', 15, 1),
(361, '2024-06-21 19:39:25.595852', '88', 'College of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(362, '2024-06-21 19:39:39.129757', '89', 'School of Biological Sciences', 1, '[{\"added\": {}}]', 15, 1),
(363, '2024-06-21 19:41:06.295792', '125', 'Bachelor of Computing in Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(364, '2024-06-21 19:41:29.049011', '126', 'Bachelor of Computing in Information Systems', 1, '[{\"added\": {}}]', 18, 1),
(365, '2024-06-21 19:41:53.236959', '127', 'Bachelor of Arts in Economics', 1, '[{\"added\": {}}]', 18, 1),
(366, '2024-06-21 19:42:15.501700', '128', 'Bachelor of Engineering in Mechanical Engineering\'', 1, '[{\"added\": {}}]', 18, 1),
(367, '2024-06-21 19:42:42.843989', '129', 'Bachelor of Engineering in Electrical and Electronic Engineering', 1, '[{\"added\": {}}]', 18, 1),
(368, '2024-06-21 19:43:04.355494', '130', 'Bachelor of Science in Biological Sciences', 1, '[{\"added\": {}}]', 18, 1),
(369, '2024-06-21 19:43:46.508354', '61', 'University of the Philippines', 1, '[{\"added\": {}}]', 16, 1),
(370, '2024-06-21 19:44:01.669237', '62', 'Ateneo de Manila University', 1, '[{\"added\": {}}]', 16, 1),
(371, '2024-06-21 19:44:15.126356', '63', 'De La Salle University', 1, '[{\"added\": {}}]', 16, 1),
(372, '2024-06-21 19:44:34.322565', '90', 'College of Engineering', 1, '[{\"added\": {}}]', 15, 1),
(373, '2024-06-21 19:44:46.096020', '91', 'College of Arts and Sciences', 1, '[{\"added\": {}}]', 15, 1),
(374, '2024-06-21 19:45:00.074529', '92', 'School of Social Sciences', 1, '[{\"added\": {}}]', 15, 1),
(375, '2024-06-21 19:45:12.808888', '93', 'School of Management', 1, '[{\"added\": {}}]', 15, 1),
(376, '2024-06-21 19:45:26.846746', '94', 'College of Computer Studies', 1, '[{\"added\": {}}]', 15, 1),
(377, '2024-06-21 19:45:37.816994', '95', 'College of Business', 1, '[{\"added\": {}}]', 15, 1),
(378, '2024-06-21 19:46:20.146561', '131', 'Bachelor of Science in Computer Science', 1, '[{\"added\": {}}]', 18, 1),
(379, '2024-06-21 19:46:40.404354', '132', 'Bachelor of Science in Civil Engineering', 1, '[{\"added\": {}}]', 18, 1),
(380, '2024-06-21 19:47:02.736716', '133', 'Bachelor of Arts in Communication Arts', 1, '[{\"added\": {}}]', 18, 1),
(381, '2024-06-21 19:47:32.136654', '134', 'Bachelor of Arts in Psychology', 1, '[{\"added\": {}}]', 18, 1),
(382, '2024-06-21 19:48:03.462066', '135', 'Bachelor of Science in Management', 1, '[{\"added\": {}}]', 18, 1),
(383, '2024-06-21 19:48:27.623197', '136', 'Bachelor of Arts in Economics', 1, '[{\"added\": {}}]', 18, 1),
(384, '2024-06-21 19:48:53.849173', '137', 'Bachelor of Science in Information Technology', 1, '[{\"added\": {}}]', 18, 1),
(385, '2024-06-21 19:49:14.302854', '138', 'Bachelor of Science in Business Administration', 1, '[{\"added\": {}}]', 18, 1),
(386, '2024-06-22 04:35:47.407554', '4', 'Chevening Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(387, '2024-06-22 04:36:47.865658', '5', 'Rhodes Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(388, '2024-06-22 04:37:41.516515', '6', 'Commonwealth Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(389, '2024-06-22 04:39:01.444721', '7', 'Gates Cambridge Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(390, '2024-06-22 04:40:03.148196', '8', 'Marshall Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(391, '2024-06-22 04:41:09.122933', '9', 'Australian Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(392, '2024-06-22 04:42:37.890710', '10', 'Down Under Study Grant', 1, '[{\"added\": {}}]', 17, 1),
(393, '2024-06-22 04:43:30.571549', '11', 'Sydney International Student Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(394, '2024-06-22 04:44:53.633124', '12', 'Melbourne Graduate Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(395, '2024-06-22 04:45:37.315524', '13', 'Australia-Asia Undergraduate Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(396, '2024-06-22 04:46:33.821332', '14', 'Brisbane International Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(397, '2024-06-22 04:48:18.554568', '15', 'New Zealand Excellence Awards', 1, '[{\"added\": {}}]', 17, 1),
(398, '2024-06-22 04:48:58.211663', '16', 'University of Auckland International Student Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(399, '2024-06-22 04:49:38.689081', '17', 'Victoria University of Wellington Doctoral Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(400, '2024-06-22 04:50:30.507502', '18', 'Lincoln University International Undergraduate Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(401, '2024-06-22 04:51:14.238237', '19', 'AUT International Excellence Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(402, '2024-06-22 04:53:15.623835', '20', 'New Ireland Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(403, '2024-06-22 04:54:21.351723', '21', 'New Ireland Research Fellowship', 1, '[{\"added\": {}}]', 17, 1),
(404, '2024-06-22 04:55:25.160660', '22', 'New Ireland Undergraduate Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(405, '2024-06-22 04:56:06.728763', '23', 'New Ireland Women\'s STEM Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(406, '2024-06-22 04:57:14.512046', '24', 'New Ireland Arts and Humanities Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(407, '2024-06-22 04:58:32.847506', '25', 'Sweden Global Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(408, '2024-06-22 04:59:37.064828', '26', 'Sweden Innovation and Entrepreneurship Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(409, '2024-06-22 05:00:43.091891', '27', 'Partial tuition fee waiver and a grant of $5,000 for the project', 1, '[{\"added\": {}}]', 17, 1),
(410, '2024-06-22 05:01:34.141091', '28', 'Sweden Cultural Exchange Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(411, '2024-06-22 05:02:17.342194', '29', 'Sweden Research Fellowship', 1, '[{\"added\": {}}]', 17, 1),
(412, '2024-06-22 05:03:07.433089', '30', 'Sweden Environmental Sustainability Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(413, '2024-06-22 05:08:22.425782', '27', 'Partial tuition fee waiver and a grant of $5,000 for the project', 3, '', 17, 1),
(414, '2024-06-22 05:09:52.506526', '31', 'International Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(415, '2024-06-22 05:10:27.500436', '32', 'Germany Innovators Award', 1, '[{\"added\": {}}]', 17, 1),
(416, '2024-06-22 05:11:07.558781', '33', 'Future Leaders Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(417, '2024-06-22 05:11:46.208499', '34', 'German Cultural Exchange Grant', 1, '[{\"added\": {}}]', 17, 1),
(418, '2024-06-22 05:12:34.676173', '35', 'STEM Scholarship for Women', 1, '[{\"added\": {}}]', 17, 1),
(419, '2024-06-22 05:22:11.349632', '36', 'International Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(420, '2024-06-22 05:22:54.508599', '37', 'Germany Innovators Award', 1, '[{\"added\": {}}]', 17, 1),
(421, '2024-06-22 05:24:10.061176', '37', 'Germany Innovators Award', 3, '', 17, 1),
(422, '2024-06-22 05:24:10.087242', '36', 'International Excellence Scholarship', 3, '', 17, 1),
(423, '2024-06-22 05:26:14.287626', '38', 'Swiss Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(424, '2024-06-22 05:27:06.736328', '39', 'Swiss Government Excellence Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(425, '2024-06-22 05:27:52.105198', '40', 'ETH Zurich International Master\'s Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(426, '2024-06-22 05:28:31.641168', '41', 'University of Geneva Excellence Masters Fellowships', 1, '[{\"added\": {}}]', 17, 1),
(427, '2024-06-22 05:29:20.075364', '42', 'IMD MBA Scholarships for International Students', 1, '[{\"added\": {}}]', 17, 1),
(428, '2024-06-22 05:30:40.601452', '43', 'Global Scholars Program', 1, '[{\"added\": {}}]', 17, 1),
(429, '2024-06-22 05:31:41.718869', '44', 'American Dream Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(430, '2024-06-22 05:32:28.952437', '45', 'STEM Excellence Award', 1, '[{\"added\": {}}]', 17, 1),
(431, '2024-06-22 05:33:19.385709', '46', 'Cultural Exchange Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(432, '2024-06-22 05:34:04.607003', '47', 'Future Leaders Fellowship', 1, '[{\"added\": {}}]', 17, 1),
(433, '2024-06-22 05:36:07.413834', '48', 'Italian Government Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(434, '2024-06-22 05:37:03.506700', '49', 'University of Bologna Study Grants', 1, '[{\"added\": {}}]', 17, 1),
(435, '2024-06-22 05:37:49.798199', '50', 'Politecnico di Milano Merit-Based Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(436, '2024-06-22 05:38:33.508026', '51', 'Sant\'Anna School of Advanced Studies Scholarships', 1, '[{\"added\": {}}]', 17, 1),
(437, '2024-06-22 05:39:21.099504', '52', 'Bocconi University International Awards', 1, '[{\"added\": {}}]', 17, 1),
(438, '2024-06-22 05:51:49.523310', '53', 'Denmark Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(439, '2024-06-22 05:52:50.593636', '54', 'Copenhagen Business School Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(440, '2024-06-22 05:55:19.461497', '55', 'South Korea Scholarship 1', 1, '[{\"added\": {}}]', 17, 1),
(441, '2024-06-22 05:55:59.485802', '56', 'South Korea Scholarship 2', 1, '[{\"added\": {}}]', 17, 1),
(442, '2024-06-22 05:56:38.229224', '57', 'South Korea Scholarship 3', 1, '[{\"added\": {}}]', 17, 1),
(443, '2024-06-22 05:57:20.765746', '58', 'South Korea Scholarship 4', 1, '[{\"added\": {}}]', 17, 1),
(444, '2024-06-22 05:58:16.875690', '59', 'South Korea Scholarship 5', 1, '[{\"added\": {}}]', 17, 1),
(445, '2024-06-22 09:52:13.291987', '60', 'Global Scholars Program', 1, '[{\"added\": {}}]', 17, 1),
(446, '2024-06-22 09:52:56.647662', '61', 'International Excellence Award', 1, '[{\"added\": {}}]', 17, 1),
(447, '2024-06-22 09:54:02.690215', '62', 'South Bulgaria Study Abroad Grant', 1, '[{\"added\": {}}]', 17, 1),
(448, '2024-06-22 09:54:53.572990', '63', 'Future Leaders Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(449, '2024-06-22 09:55:47.081395', '64', 'Cultural Exchange Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(450, '2024-06-22 09:57:04.941948', '65', 'Provence Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(451, '2024-06-22 09:57:41.917940', '66', 'Côte d\'Azur Merit Award', 1, '[{\"added\": {}}]', 17, 1),
(452, '2024-06-22 09:58:36.687228', '67', 'Languedoc Study Grant', 1, '[{\"added\": {}}]', 17, 1),
(453, '2024-06-22 09:59:32.260158', '68', 'Marseille Global Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(454, '2024-06-22 10:00:18.581618', '69', 'Occitanie Cultural Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(455, '2024-06-22 10:01:36.646290', '70', 'South Malaysia Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(456, '2024-06-22 10:02:30.714185', '71', 'South Malaysia Merit Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(457, '2024-06-22 10:03:16.866774', '72', 'South Malaysia Community Service Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(458, '2024-06-22 10:06:30.026594', '73', 'South Malaysia Arts and Culture Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(459, '2024-06-22 10:07:34.254905', '74', 'South Malaysia STEM Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(460, '2024-06-22 10:08:46.714276', '75', 'Amsterdam Merit Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(461, '2024-06-22 10:09:48.205816', '76', 'Holland Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(462, '2024-06-22 10:10:34.779247', '77', 'Erasmus University Holland Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(463, '2024-06-22 10:11:06.513844', '78', 'TU Delft Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(464, '2024-06-22 10:11:53.533411', '79', 'Leiden University Excellence Scholarship (LExS)', 1, '[{\"added\": {}}]', 17, 1),
(465, '2024-06-22 10:13:24.684133', '80', 'Russian Government Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(466, '2024-06-22 10:14:19.736851', '81', 'Moscow State University Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(467, '2024-06-22 10:15:27.912771', '82', 'St. Petersburg Academic Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(468, '2024-06-22 10:16:16.160694', '83', 'Russia Science and Technology Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(469, '2024-06-22 10:17:23.779113', '84', '\"Russian Cultural Exchange Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(470, '2024-06-22 10:18:43.898081', '85', 'UAE National Academic Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(471, '2024-06-22 10:20:18.565240', '86', 'Emirates Foundation Study Abroad Grant', 1, '[{\"added\": {}}]', 17, 1),
(472, '2024-06-22 10:21:14.192424', '87', 'Sheikh Zayed Overseas Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(473, '2024-06-22 10:22:05.449528', '88', 'Khalifa International Scholarshi', 1, '[{\"added\": {}}]', 17, 1),
(474, '2024-06-22 10:22:42.682130', '89', 'Dubai Future Leaders Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(475, '2024-06-22 10:29:10.176946', '90', 'Singapore Global Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(476, '2024-06-22 10:29:52.474843', '91', 'Singapore Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(477, '2024-06-22 10:30:36.058827', '92', 'ASEAN Undergraduate Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(478, '2024-06-22 10:31:11.203559', '93', 'Singapore Tech Innovators Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(479, '2024-06-22 10:31:44.768695', '94', 'Singapore Arts and Culture Scholarshi', 1, '[{\"added\": {}}]', 17, 1),
(480, '2024-06-22 10:32:58.093511', '95', 'Global Excellence Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(481, '2024-06-22 10:33:42.914819', '96', 'Philippines International Study Grant', 1, '[{\"added\": {}}]', 17, 1),
(482, '2024-06-22 10:34:47.887683', '97', 'ASEAN Academic Scholarship', 1, '[{\"added\": {}}]', 17, 1),
(483, '2024-06-22 10:35:31.189554', '98', 'Future Leaders Scholarship', 1, '[{\"added\": {}}]', 17, 1);
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(484, '2024-06-22 10:43:04.431556', '1', 'Part-Time Barista', 1, '[{\"added\": {}}]', 14, 1),
(485, '2024-06-22 11:40:22.887424', '2', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(486, '2024-06-22 11:41:20.021903', '3', 'Retail Associate', 1, '[{\"added\": {}}]', 14, 1),
(487, '2024-06-22 11:51:03.247587', '4', 'Waiter/Waitress', 1, '[{\"added\": {}}]', 14, 1),
(488, '2024-06-22 11:51:54.903765', '5', 'Teaching Assistant', 1, '[{\"added\": {}}]', 14, 1),
(489, '2024-06-22 14:06:02.341484', '6', 'Part-Time Barista', 1, '[{\"added\": {}}]', 14, 1),
(490, '2024-06-22 14:07:12.859214', '7', 'Retail Sales Associate', 1, '[{\"added\": {}}]', 14, 1),
(491, '2024-06-22 14:08:48.901556', '8', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(492, '2024-06-22 14:10:16.243283', '9', 'Retail Sales Associate', 1, '[{\"added\": {}}]', 14, 1),
(493, '2024-06-22 14:11:28.663684', '10', 'Wait Staff', 1, '[{\"added\": {}}]', 14, 1),
(494, '2024-06-22 14:13:34.413443', '11', 'Event Coordinator Assistant', 1, '[{\"added\": {}}]', 14, 1),
(495, '2024-06-22 14:14:32.687072', '12', 'Party Host', 1, '[{\"added\": {}}]', 14, 1),
(496, '2024-06-22 14:15:52.771651', '11', 'Event Coordinator Assistant', 2, '[{\"changed\": {\"fields\": [\"Country\"]}}]', 14, 1),
(497, '2024-06-22 14:17:11.868996', '13', 'Catering Assistant', 1, '[{\"added\": {}}]', 14, 1),
(498, '2024-06-22 14:18:25.800191', '14', 'DJ Assistant', 1, '[{\"added\": {}}]', 14, 1),
(499, '2024-06-22 14:19:26.227914', '15', 'Photobooth Operator', 1, '[{\"added\": {}}]', 14, 1),
(500, '2024-06-22 14:21:10.456989', '16', 'Part-Time Barista', 1, '[{\"added\": {}}]', 14, 1),
(501, '2024-06-22 14:23:45.492130', '17', 'Retail Assistant', 1, '[{\"added\": {}}]', 14, 1),
(502, '2024-06-22 14:25:46.057270', '18', 'Tutor for High School Students', 1, '[{\"added\": {}}]', 14, 1),
(503, '2024-06-22 14:26:38.110789', '19', 'Waitstaff', 1, '[{\"added\": {}}]', 14, 1),
(504, '2024-06-22 14:27:52.267283', '20', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(505, '2024-06-22 14:34:14.516750', '21', 'Part-Time Barista', 1, '[{\"added\": {}}]', 14, 1),
(506, '2024-06-22 14:35:42.226394', '22', 'Retail Assistant', 1, '[{\"added\": {}}]', 14, 1),
(507, '2024-06-22 14:37:02.992428', '23', 'Part-Time Tutor', 1, '[{\"added\": {}}]', 14, 1),
(508, '2024-06-22 14:38:20.298566', '24', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(509, '2024-06-22 14:39:14.214966', '25', 'Event Staff', 1, '[{\"added\": {}}]', 14, 1),
(510, '2024-06-22 14:41:56.654708', '26', 'Part-Time Research Assistant', 1, '[{\"added\": {}}]', 14, 1),
(511, '2024-06-22 14:43:28.760730', '27', 'Customer Service Representative', 1, '[{\"added\": {}}]', 14, 1),
(512, '2024-06-22 14:44:41.222769', '28', 'Barista', 1, '[{\"added\": {}}]', 14, 1),
(513, '2024-06-22 14:45:55.627598', '29', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(514, '2024-06-22 14:46:56.881739', '30', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(515, '2024-06-22 14:48:50.962120', '31', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(516, '2024-06-22 14:59:43.121486', '32', 'Retail Sales Associate', 1, '[{\"added\": {}}]', 14, 1),
(517, '2024-06-22 15:00:42.899965', '33', 'Barista', 1, '[{\"added\": {}}]', 14, 1),
(518, '2024-06-22 15:01:41.425830', '34', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(519, '2024-06-22 15:02:54.757781', '35', 'Event Staff', 1, '[{\"added\": {}}]', 14, 1),
(520, '2024-06-22 15:04:16.154465', '36', 'Part-time Barista', 1, '[{\"added\": {}}]', 14, 1),
(521, '2024-06-22 15:05:14.383829', '37', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(522, '2024-06-22 15:06:19.750298', '38', 'Retail Sales Associate', 1, '[{\"added\": {}}]', 14, 1),
(523, '2024-06-22 15:07:15.405970', '39', 'Event Staff', 1, '[{\"added\": {}}]', 14, 1),
(524, '2024-06-22 15:07:56.894065', '40', 'Tour Guide', 1, '[{\"added\": {}}]', 14, 1),
(525, '2024-06-22 15:09:36.765145', '41', 'Library Assistant', 1, '[{\"added\": {}}]', 14, 1),
(526, '2024-06-22 15:10:52.969339', '42', 'Barista', 1, '[{\"added\": {}}]', 14, 1),
(527, '2024-06-22 15:11:56.029682', '43', 'Research Assistant', 1, '[{\"added\": {}}]', 14, 1),
(528, '2024-06-22 15:13:05.771701', '44', 'Tutor', 1, '[{\"added\": {}}]', 14, 1),
(529, '2024-06-22 15:14:00.789787', '45', 'Event Staff', 1, '[{\"added\": {}}]', 14, 1),
(530, '2024-06-22 15:15:39.761527', '46', 'Part-Time Barista', 1, '[{\"added\": {}}]', 14, 1),
(531, '2024-06-22 15:16:38.087531', '47', 'Retail Assistant', 1, '[{\"added\": {}}]', 14, 1),
(532, '2024-06-22 15:17:52.247699', '48', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(533, '2024-06-22 15:18:53.398940', '49', 'Tour Guide', 1, '[{\"added\": {}}]', 14, 1),
(534, '2024-06-22 15:24:04.811248', '50', 'Kitchen Assistant', 1, '[{\"added\": {}}]', 14, 1),
(535, '2024-06-22 15:26:34.382441', '51', 'Student Assistant - Marketing', 1, '[{\"added\": {}}]', 14, 1),
(536, '2024-06-22 15:27:45.964663', '52', '\"Customer Service Representative', 1, '[{\"added\": {}}]', 14, 1),
(537, '2024-06-22 15:28:41.460406', '53', 'Research Assistant - Biotechnology', 1, '[{\"added\": {}}]', 14, 1),
(538, '2024-06-22 15:29:55.713114', '54', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(539, '2024-06-22 15:30:46.011136', '55', 'Administrative Assistant', 1, '[{\"added\": {}}]', 14, 1),
(540, '2024-06-22 15:53:26.852705', '56', 'English Tutor\"', 1, '[{\"added\": {}}]', 14, 1),
(541, '2024-06-22 15:54:40.544513', '57', '\"Customer Service Assistant', 1, '[{\"added\": {}}]', 14, 1),
(542, '2024-06-22 15:55:33.478238', '58', 'Restaurant Server', 1, '[{\"added\": {}}]', 14, 1),
(543, '2024-06-22 15:56:28.354249', '59', 'Marketing Intern', 1, '[{\"added\": {}}]', 14, 1),
(544, '2024-06-22 15:57:31.139637', '60', 'IT Support Specialist', 1, '[{\"added\": {}}]', 14, 1),
(545, '2024-06-22 15:59:10.116655', '61', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(546, '2024-06-22 16:00:28.517814', '62', 'Tour Guide Assistant', 1, '[{\"added\": {}}]', 14, 1),
(547, '2024-06-22 16:01:47.238279', '63', 'Social Media Coordinator', 1, '[{\"added\": {}}]', 14, 1),
(548, '2024-06-22 16:02:54.204774', '64', 'Restaurant Server', 1, '[{\"added\": {}}]', 14, 1),
(549, '2024-06-22 16:04:02.947472', '65', 'Web Developer Intern', 1, '[{\"added\": {}}]', 14, 1),
(550, '2024-06-22 16:05:47.931178', '66', 'Tour Guide Assistant', 1, '[{\"added\": {}}]', 14, 1),
(551, '2024-06-22 16:06:40.233309', '67', 'Café Waiter/Waitress', 1, '[{\"added\": {}}]', 14, 1),
(552, '2024-06-22 16:07:29.806339', '68', 'Language Tutor', 1, '[{\"added\": {}}]', 14, 1),
(553, '2024-06-22 16:08:09.031936', '69', 'Art Gallery Assistant', 1, '[{\"added\": {}}]', 14, 1),
(554, '2024-06-22 16:09:30.500023', '70', 'English Language Editor', 1, '[{\"added\": {}}]', 14, 1),
(555, '2024-06-22 16:12:39.156353', '71', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(556, '2024-06-22 16:13:27.983254', '72', 'Marketing Intern', 1, '[{\"added\": {}}]', 14, 1),
(557, '2024-06-22 16:15:21.639644', '73', 'Customer Service Representative', 1, '[{\"added\": {}}]', 14, 1),
(558, '2024-06-22 16:16:09.966280', '74', 'Event Coordinator Assistant', 1, '[{\"added\": {}}]', 14, 1),
(559, '2024-06-22 16:17:00.993015', '75', 'Graphic Design Intern', 1, '[{\"added\": {}}]', 14, 1),
(560, '2024-06-22 16:19:09.496259', '76', 'Student Assistant', 1, '[{\"added\": {}}]', 14, 1),
(561, '2024-06-22 16:20:16.968475', '77', 'Customer Service Representative', 1, '[{\"added\": {}}]', 14, 1),
(562, '2024-06-22 16:21:10.208798', '78', 'Marketing Intern', 1, '[{\"added\": {}}]', 14, 1),
(563, '2024-06-22 16:22:08.514149', '79', 'Sales Representative', 1, '[{\"added\": {}}]', 14, 1),
(564, '2024-06-22 16:23:28.507679', '80', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(565, '2024-06-22 16:25:04.674430', '81', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(566, '2024-06-22 16:26:08.150793', '82', 'Tour Guide', 1, '[{\"added\": {}}]', 14, 1),
(567, '2024-06-22 16:27:10.979520', '83', 'Social Media Intern', 1, '[{\"added\": {}}]', 14, 1),
(568, '2024-06-22 16:27:56.818727', '84', 'Retail Sales Associate', 1, '[{\"added\": {}}]', 14, 1),
(569, '2024-06-22 16:28:51.329945', '85', 'Barista', 1, '[{\"added\": {}}]', 14, 1),
(570, '2024-06-22 16:31:42.514198', '86', 'Marketing Assistant', 1, '[{\"added\": {}}]', 14, 1),
(571, '2024-06-22 16:32:53.717681', '87', 'Sales Associate\"', 1, '[{\"added\": {}}]', 14, 1),
(572, '2024-06-22 16:33:42.264527', '88', 'Content Writer', 1, '[{\"added\": {}}]', 14, 1),
(573, '2024-06-22 16:34:28.710324', '89', 'IT Support Intern\"', 1, '[{\"added\": {}}]', 14, 1),
(574, '2024-06-22 16:35:20.754045', '90', 'Event Coordinator', 1, '[{\"added\": {}}]', 14, 1),
(575, '2024-06-22 16:36:34.828322', '91', 'Marketing Intern', 1, '[{\"added\": {}}]', 14, 1),
(576, '2024-06-22 16:37:54.964081', '92', 'Customer Service Associate', 1, '[{\"added\": {}}]', 14, 1),
(577, '2024-06-22 16:38:43.904649', '93', 'Social Media Assistant', 1, '[{\"added\": {}}]', 14, 1),
(578, '2024-06-22 16:39:42.532122', '94', '\"Event Crew Member', 1, '[{\"added\": {}}]', 14, 1),
(579, '2024-06-22 16:40:39.914774', '95', 'Tutor (Mathematics)', 1, '[{\"added\": {}}]', 14, 1),
(580, '2024-06-22 16:41:52.526345', '96', 'English Tutor', 1, '[{\"added\": {}}]', 14, 1),
(581, '2024-06-22 16:42:38.592023', '97', 'Social Media Coordinator', 1, '[{\"added\": {}}]', 14, 1),
(582, '2024-06-22 16:43:30.999842', '98', 'Customer Service Representative', 1, '[{\"added\": {}}]', 14, 1),
(583, '2024-06-22 16:44:23.133350', '99', 'Graphic Designer', 1, '[{\"added\": {}}]', 14, 1),
(584, '2024-06-22 16:45:16.842391', '100', '\"Research Assistant', 1, '[{\"added\": {}}]', 14, 1),
(585, '2024-06-22 18:08:31.994322', '1', 'BankLoan object (1)', 1, '[{\"added\": {}}]', 7, 1),
(586, '2024-06-22 18:09:08.346176', '2', 'BankLoan object (2)', 1, '[{\"added\": {}}]', 7, 1),
(587, '2024-06-22 18:09:42.320149', '3', 'BankLoan object (3)', 1, '[{\"added\": {}}]', 7, 1),
(588, '2024-06-22 18:10:12.553545', '4', 'BankLoan object (4)', 1, '[{\"added\": {}}]', 7, 1),
(589, '2024-06-22 18:10:42.179073', '5', 'BankLoan object (5)', 1, '[{\"added\": {}}]', 7, 1),
(590, '2024-06-22 18:13:33.182375', '6', 'BankLoan object (6)', 1, '[{\"added\": {}}]', 7, 1),
(591, '2024-06-22 18:14:04.081662', '7', 'BankLoan object (7)', 1, '[{\"added\": {}}]', 7, 1),
(592, '2024-06-22 18:14:34.734261', '8', 'BankLoan object (8)', 1, '[{\"added\": {}}]', 7, 1),
(593, '2024-06-22 18:17:57.433863', '3', 'London Hotel', 1, '[{\"added\": {}}]', 13, 1),
(594, '2024-06-22 18:19:08.491959', '4', 'Oxford Dormitory', 1, '[{\"added\": {}}]', 13, 1),
(595, '2024-06-22 18:33:58.342063', '5', 'Sydney Beach Resort', 1, '[{\"added\": {}}]', 13, 1),
(596, '2024-06-22 18:35:22.578133', '6', 'Melbourne City Apartments', 1, '[{\"added\": {}}]', 13, 1),
(597, '2024-06-22 18:36:59.988577', '7', 'Kiwi Lodge', 1, '[{\"added\": {}}]', 13, 1),
(598, '2024-06-22 18:38:21.395674', '8', 'Oceanview Apartments', 1, '[{\"added\": {}}]', 13, 1),
(599, '2024-06-23 09:42:20.342594', '9', 'Ocean View Hostel', 1, '[{\"added\": {}}]', 13, 1),
(600, '2024-06-23 09:43:50.549047', '10', 'City Center Apartments', 1, '[{\"added\": {}}]', 13, 1),
(601, '2024-06-23 09:53:54.982721', '9', 'Stockholm Central Hostel', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Address\", \"Room type\", \"Facilities\", \"Room description\", \"Rate\", \"Nearby attractions\", \"Country\"]}}]', 13, 1),
(602, '2024-06-23 09:54:57.694141', '11', 'Göteborg Riverside Hotel', 1, '[{\"added\": {}}]', 13, 1),
(603, '2024-06-23 09:56:40.447474', '12', 'Berlin City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(604, '2024-06-23 09:58:56.381410', '13', 'Munich Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(605, '2024-06-23 10:02:15.398935', '14', 'Zurich City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(606, '2024-06-23 10:03:37.685034', '15', 'Geneva Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(607, '2024-06-23 13:32:42.093331', '16', 'New York City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(608, '2024-06-23 13:35:04.189786', '17', 'Los Angeles Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(609, '2024-06-23 13:36:51.897752', '18', 'Rome Student Hostel', 1, '[{\"added\": {}}]', 13, 1),
(610, '2024-06-23 13:38:43.350953', '19', 'Florence Historic Hotel', 1, '[{\"added\": {}}]', 13, 1),
(611, '2024-06-23 13:40:45.311752', '20', 'Copenhagen Central Hostel', 1, '[{\"added\": {}}]', 13, 1),
(612, '2024-06-23 13:42:14.994611', '21', '\"Aarhus Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(613, '2024-06-23 13:43:54.080011', '22', 'Seoul City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(614, '2024-06-23 13:45:20.489747', '23', 'Busan Beachfront Hotel', 1, '[{\"added\": {}}]', 13, 1),
(615, '2024-06-23 13:49:12.224824', '24', 'Sofia City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(616, '2024-06-23 13:50:47.611025', '25', 'Plovdiv Riverside Hotel', 1, '[{\"added\": {}}]', 13, 1),
(617, '2024-06-23 13:52:46.663106', '26', 'Paris Student Hostel', 1, '[{\"added\": {}}]', 13, 1),
(618, '2024-06-23 13:54:04.713396', '27', 'Lyon Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(619, '2024-06-23 13:55:57.489369', '28', 'Kuala Lumpur City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(620, '2024-06-23 13:57:20.058760', '29', 'Penang Beachside Hotel', 1, '[{\"added\": {}}]', 13, 1),
(621, '2024-06-23 13:59:13.060662', '30', 'Amsterdam Central Hostel', 1, '[{\"added\": {}}]', 13, 1),
(622, '2024-06-23 14:00:38.662985', '31', 'Rotterdam Riverside Hotel', 1, '[{\"added\": {}}]', 13, 1),
(623, '2024-06-23 14:16:38.661347', '32', 'Moscow City Hostel', 1, '[{\"added\": {}}]', 13, 1),
(624, '2024-06-23 14:19:03.388793', '33', 'Saint Petersburg Grand Hotel', 1, '[{\"added\": {}}]', 13, 1),
(625, '2024-06-23 14:20:32.515357', '34', 'Dubai Central Hostel', 1, '[{\"added\": {}}]', 13, 1),
(626, '2024-06-23 14:21:34.649201', '35', 'Abu Dhabi Comfort Hotel', 1, '[{\"added\": {}}]', 13, 1),
(627, '2024-06-23 14:23:38.399954', '36', 'Marina Bay Sands Hotel', 1, '[{\"added\": {}}]', 13, 1),
(628, '2024-06-23 14:24:44.877429', '37', 'Clarke Quay Hostel', 1, '[{\"added\": {}}]', 13, 1),
(629, '2024-06-23 14:26:08.920104', '38', 'Manila Downtown Hotel', 1, '[{\"added\": {}}]', 13, 1),
(630, '2024-06-23 14:27:09.545230', '39', 'Cebu Beach Resort', 1, '[{\"added\": {}}]', 13, 1),
(631, '2024-06-23 15:03:01.554722', '1', 'Study Overseas Center', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Location\", \"Country\", \"Website\", \"Contact email\", \"Contact phone\", \"Operating hours\"]}}]', 11, 1),
(632, '2024-06-23 15:04:24.166304', '2', 'Central Plaza, Downtown', 1, '[{\"added\": {}}]', 11, 1),
(633, '2024-06-23 15:05:31.451994', '3', 'Study Abroad Institute', 1, '[{\"added\": {}}]', 11, 1),
(634, '2024-06-23 15:10:45.768389', '5', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 10, 1),
(635, '2024-06-23 15:11:01.578656', '4', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 10, 1),
(636, '2024-06-23 15:11:10.988065', '3', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 10, 1),
(637, '2024-06-23 15:11:23.882325', '2', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 10, 1),
(638, '2024-06-23 15:11:30.680884', '1', 'The IELTS (International English Language Testing System) course materials are designed to prepare candidates for the exam by covering all four test sections: Listening, Reading, Writing, and Speaking', 2, '[{\"changed\": {\"fields\": [\"Name\"]}}]', 10, 1),
(639, '2024-06-23 15:14:42.413444', '1', 'TOEFL', 1, '[{\"added\": {}}]', 9, 1),
(640, '2024-06-23 15:16:56.133456', '2', 'Global Education Hub', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Location\", \"Country\"]}}]', 11, 1),
(641, '2024-06-23 15:17:32.372932', '2', 'English Proficiency Test', 1, '[{\"added\": {}}]', 9, 1),
(642, '2024-06-23 15:19:04.446632', '3', 'GRE', 1, '[{\"added\": {}}]', 9, 1),
(643, '2024-06-23 15:22:39.079633', '4', 'IELTS Center London', 1, '[{\"added\": {}}]', 11, 1),
(644, '2024-06-23 15:23:21.941755', '5', 'TOEFL Testing Center New York', 1, '[{\"added\": {}}]', 11, 1),
(645, '2024-06-23 15:24:14.319394', '6', 'PTE Academic Center Sydney', 1, '[{\"added\": {}}]', 11, 1),
(646, '2024-06-23 15:24:52.425712', '7', 'Goethe-Zentrum Berlin', 1, '[{\"added\": {}}]', 11, 1),
(647, '2024-06-23 15:25:32.887150', '8', 'OET Testing Center Melbourne', 1, '[{\"added\": {}}]', 11, 1),
(648, '2024-06-23 15:27:46.011494', '4', 'IELTS', 1, '[{\"added\": {}}]', 9, 1),
(649, '2024-06-23 15:28:21.889508', '5', 'IELTS', 1, '[{\"added\": {}}]', 9, 1),
(650, '2024-06-23 15:28:28.750969', '5', 'IELTS', 2, '[]', 9, 1),
(651, '2024-06-23 15:29:18.707622', '6', 'TOEFL', 1, '[{\"added\": {}}]', 9, 1),
(652, '2024-06-23 15:29:55.931874', '7', 'PTE Academic', 1, '[{\"added\": {}}]', 9, 1),
(653, '2024-06-23 15:30:51.057525', '8', 'Goethe-Zertifikat B1', 1, '[{\"added\": {}}]', 9, 1),
(654, '2024-06-23 15:31:39.634184', '9', 'OET (Occupational English Test)', 1, '[{\"added\": {}}]', 9, 1),
(655, '2024-06-23 18:15:12.767594', '2', 'Prajil P:Experience', 2, '[{\"changed\": {\"fields\": [\"Type\"]}}]', 22, 1),
(656, '2024-06-23 18:15:20.628102', '1', 'Prajil P:Experience', 2, '[{\"changed\": {\"fields\": [\"Type\"]}}]', 22, 1),
(657, '2024-06-24 10:01:32.433904', '4', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Exam date\"]}}]', 9, 1),
(658, '2024-06-25 06:27:16.352270', '5', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Video tutorial\"]}}]', 10, 1),
(659, '2024-06-25 06:28:08.097558', '4', 'OET', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Description\", \"Video tutorial\"]}}]', 10, 1),
(660, '2024-06-25 06:29:17.938391', '3', 'PTE', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Description\", \"Video tutorial\"]}}]', 10, 1),
(661, '2024-06-25 06:29:59.796671', '2', 'TOEFL', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Description\", \"Video tutorial\"]}}]', 10, 1),
(662, '2024-06-25 06:30:58.672972', '1', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Name\", \"Description\", \"Video tutorial\"]}}]', 10, 1),
(663, '2024-06-25 06:31:39.950093', '2', 'TOEFL', 2, '[{\"changed\": {\"fields\": [\"Description\"]}}]', 10, 1),
(664, '2024-06-25 06:38:14.341750', '1', 'TOEFL', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(665, '2024-06-25 06:38:20.629557', '9', 'OET (Occupational English Test)', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(666, '2024-06-25 06:38:29.907751', '8', 'Goethe-Zertifikat B1', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(667, '2024-06-25 06:38:43.000005', '7', 'PTE', 2, '[{\"changed\": {\"fields\": [\"Exam name\"]}}]', 9, 1),
(668, '2024-06-25 06:38:51.582475', '6', 'TOEFL', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(669, '2024-06-25 06:38:58.647935', '5', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(670, '2024-06-25 06:39:07.950540', '4', 'IELTS', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(671, '2024-06-25 06:39:18.317264', '3', 'GRE', 2, '[{\"changed\": {\"fields\": [\"Resources\"]}}]', 9, 1),
(672, '2024-06-25 06:39:25.234664', '2', 'English Proficiency Test', 2, '[]', 9, 1),
(673, '2024-06-25 06:39:29.822958', '1', 'TOEFL', 2, '[]', 9, 1),
(674, '2024-06-25 06:39:56.658399', '8', 'German Language test', 2, '[{\"changed\": {\"fields\": [\"Exam name\", \"Resources\"]}}]', 9, 1),
(675, '2024-06-26 07:12:31.647328', '1', 'Comment object (1)', 1, '[{\"added\": {}}]', 23, 1),
(676, '2024-06-26 07:12:55.768242', '1', 'Reply object (1)', 1, '[{\"added\": {}}]', 24, 1),
(677, '2024-06-27 11:55:26.655832', '4', 'hello', 3, '', 4, 1),
(678, '2024-06-27 11:55:26.658719', '5', 'movie', 3, '', 4, 1),
(679, '2024-06-27 11:55:26.661674', '8', 'tom', 3, '', 4, 1),
(680, '2024-06-27 11:55:26.664634', '7', 'user', 3, '', 4, 1),
(681, '2024-06-27 11:57:21.317783', '9', 'tom', 3, '', 4, 1),
(682, '2024-06-27 11:58:10.690406', '10', 'tom', 3, '', 4, 1),
(683, '2024-06-27 17:35:27.390491', '13', 'movie', 3, '', 4, 1),
(684, '2024-06-27 17:35:27.398811', '11', 'physics', 3, '', 4, 1),
(685, '2024-06-27 17:39:30.730888', '1', 'student', 3, '', 3, 1),
(686, '2024-06-27 17:54:07.420243', '2', 'tutor', 1, '[{\"added\": {}}]', 3, 1),
(687, '2024-06-28 15:23:39.940936', '3', 'Comment object (3)', 2, '[{\"added\": {\"name\": \"reply\", \"object\": \"Reply object (3)\"}}]', 23, 1),
(688, '2024-06-28 16:09:39.392921', '3', 'Comment object (3)', 3, '', 23, 1),
(689, '2024-06-28 16:09:39.399526', '2', 'Comment object (2)', 3, '', 23, 1),
(690, '2024-06-28 16:09:39.399526', '1', 'Comment object (1)', 3, '', 23, 1),
(691, '2024-06-28 18:28:42.567448', '9', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(692, '2024-06-28 18:30:24.981123', '9', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(693, '2024-06-28 18:30:31.941669', '6', 'German Language', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 19, 1),
(694, '2024-06-30 16:47:18.371925', '7', 'flyhigh:white box testing succesfully completed', 2, '[]', 24, 1),
(695, '2024-06-30 16:47:21.721983', '6', 'user:I totally agree! Tokyo was amazing. I found that using a translation app helped a lot when I first arrived.', 2, '[{\"changed\": {\"fields\": [\"Body\"]}}]', 24, 1),
(696, '2024-06-30 16:47:25.548710', '5', 'john:I\'m heading to Paris next semester! Any tips on finding affordable housing?', 2, '[]', 24, 1),
(697, '2024-09-30 13:56:30.067328', '4', ':', 3, '', 22, 1),
(698, '2024-09-30 15:35:04.501942', '15', 'vaishnav10', 3, '', 4, 1),
(699, '2024-09-30 15:39:19.459348', '17', 'vaishnav', 2, '[{\"changed\": {\"fields\": [\"password\"]}}]', 4, 1),
(700, '2024-09-30 15:45:25.703028', '17', 'vaishnav', 2, '[{\"changed\": {\"fields\": [\"Staff status\", \"Groups\"]}}]', 4, 1),
(701, '2024-10-02 09:18:11.732043', '12', 'user', 2, '[{\"changed\": {\"fields\": [\"password\"]}}]', 4, 1),
(702, '2024-10-02 09:22:54.221303', '6', 'Comment object (6)', 2, '[{\"changed\": {\"fields\": [\"Body\"]}}, {\"changed\": {\"name\": \"reply\", \"object\": \"Reply object (8)\", \"fields\": [\"Body\"]}}]', 23, 1),
(703, '2024-10-02 09:23:35.788684', '13', 'Reply object (13)', 1, '[{\"added\": {}}]', 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(13, 'app', 'accommodation'),
(7, 'app', 'bankloan'),
(19, 'app', 'batch'),
(21, 'app', 'batchreg'),
(23, 'app', 'comment'),
(28, 'app', 'comments'),
(12, 'app', 'country'),
(18, 'app', 'course'),
(10, 'app', 'coursematerial'),
(26, 'app', 'customuser'),
(20, 'app', 'examregistration'),
(22, 'app', 'experience'),
(15, 'app', 'institute'),
(14, 'app', 'jobvacancy'),
(27, 'app', 'profile'),
(24, 'app', 'reply'),
(29, 'app', 'replys'),
(17, 'app', 'scholarship'),
(25, 'app', 'student'),
(11, 'app', 'testcenter'),
(9, 'app', 'testdata'),
(16, 'app', 'university'),
(8, 'app', 'visa'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2024-06-13 10:04:10.847665'),
(2, 'auth', '0001_initial', '2024-06-13 10:04:11.222455'),
(3, 'admin', '0001_initial', '2024-06-13 10:04:11.321120'),
(4, 'admin', '0002_logentry_remove_auto_add', '2024-06-13 10:04:11.347654'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2024-06-13 10:04:11.361985'),
(6, 'contenttypes', '0002_remove_content_type_name', '2024-06-13 10:04:11.428883'),
(7, 'auth', '0002_alter_permission_name_max_length', '2024-06-13 10:04:11.489206'),
(8, 'auth', '0003_alter_user_email_max_length', '2024-06-13 10:04:11.563736'),
(9, 'auth', '0004_alter_user_username_opts', '2024-06-13 10:04:11.573122'),
(10, 'auth', '0005_alter_user_last_login_null', '2024-06-13 10:04:11.654312'),
(11, 'auth', '0006_require_contenttypes_0002', '2024-06-13 10:04:11.654312'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2024-06-13 10:04:11.654312'),
(13, 'auth', '0008_alter_user_username_max_length', '2024-06-13 10:04:11.695798'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2024-06-13 10:04:11.813438'),
(15, 'auth', '0010_alter_group_name_max_length', '2024-06-13 10:04:11.855531'),
(16, 'auth', '0011_update_proxy_permissions', '2024-06-13 10:04:11.888551'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2024-06-13 10:04:11.917989'),
(18, 'sessions', '0001_initial', '2024-06-13 10:04:11.955119'),
(19, 'app', '0001_initial', '2024-06-13 10:11:21.145642'),
(20, 'app', '0002_batch', '2024-06-16 08:15:35.958663'),
(21, 'app', '0003_batch_location', '2024-06-16 08:20:06.174756'),
(22, 'app', '0004_rename_titles_batch_title', '2024-06-16 09:57:32.246829'),
(23, 'app', '0005_alter_batch_location', '2024-06-16 10:08:15.780244'),
(24, 'app', '0006_batch_image_alter_batch_location', '2024-06-16 10:24:10.432173'),
(25, 'app', '0007_examregistration', '2024-06-16 16:56:07.910104'),
(26, 'app', '0008_alter_examregistration_passport_upload_batchreg', '2024-06-17 12:53:50.863909'),
(27, 'app', '0009_delete_bankloan', '2024-06-22 17:54:38.866936'),
(28, 'app', '0010_bankloan', '2024-06-22 17:55:42.431797'),
(29, 'app', '0011_remove_bankloan_eligible_expense_and_more', '2024-06-22 18:02:09.321316'),
(30, 'app', '0012_remove_testcenter_address_and_more', '2024-06-23 14:58:38.015496'),
(31, 'app', '0013_alter_testcenter_country', '2024-06-23 14:59:15.241193'),
(32, 'app', '0014_coursematerial_name', '2024-06-23 15:08:45.055419'),
(33, 'app', '0015_experience', '2024-06-23 17:52:14.288201'),
(34, 'app', '0016_comment_reply', '2024-06-26 07:09:44.362925'),
(35, 'app', '0016_student', '2024-06-26 10:18:57.964038'),
(36, 'app', '0017_delete_student', '2024-06-26 10:19:52.404581'),
(37, 'app', '0016_alter_experience_address_alter_experience_phone', '2024-06-26 12:21:59.447060'),
(38, 'app', '0017_customuser', '2024-06-27 06:25:59.079719'),
(39, 'app', '0018_delete_customuser', '2024-06-27 06:25:59.093200'),
(40, 'app', '0017_profile', '2024-06-27 10:52:19.366684'),
(41, 'app', '0018_alter_profile_gender', '2024-06-27 11:54:08.327974'),
(42, 'app', '0019_comments_replys', '2024-06-28 07:58:22.454943'),
(43, 'app', '0020_rename_comments_comment_rename_replys_reply', '2024-06-28 08:01:28.651092'),
(44, 'app', '0021_alter_comment_date_alter_reply_comment_and_more', '2024-06-30 16:45:45.766732'),
(45, 'app', '0022_alter_comment_date_alter_reply_date', '2024-07-02 12:16:18.449296'),
(46, 'app', '0023_alter_comment_date_alter_reply_date', '2024-07-02 12:16:24.662593'),
(47, 'app', '0024_remove_experience_type', '2024-07-02 16:33:18.296652');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('03zoi4g0xgk8tqy39bon16wdf2v7jw4y', '.eJxVjDkOwjAUBe_iGlmx_eOFkp4zWP6LcQAlUpYKcXeIlALaNzPvpXLZ1pa3ReY8sDorY9Xpd8RCDxl3wvcy3iZN07jOA-pd0Qdd9HVieV4O9--glaV9a0JmilBrtACJsJoKlmoXvOl9EJMiI1IqyYl0HMBTcCk4cb4P6DpQ7w8sKThN:1sTGbw:IuqodJnpRwC-W-78-IJaweeDqDu89BIEj7pBStE7__M', '2024-07-29 07:59:04.290672'),
('139egiv1m5wmhnp91bqq3bfavam4zbpn', '.eJxVjDkOwjAUBe_iGlmx_eOFkp4zWP6LcQAlUpYKcXeIlALaNzPvpXLZ1pa3ReY8sDorY9Xpd8RCDxl3wvcy3iZN07jOA-pd0Qdd9HVieV4O9--glaV9a0JmilBrtACJsJoKlmoXvOl9EJMiI1IqyYl0HMBTcCk4cb4P6DpQ7w8sKThN:1sXJRS:eENjry_aT8wdPGjunjJM7Impz1-cj-HI4yLHIWnj35c', '2024-08-09 11:48:58.754164'),
('28bh0f5ha5t0yn7r3venxqjvdg1v9bmk', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sIktt:7LraC2Tb-I0FOE_LVgwrECzQqrHqap4RMrU4IlfMZSE', '2024-06-30 08:06:09.808072'),
('89i19a35h4urvt5znu4zn0pwmqpy5m02', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sLRWQ:3IJTKKC0KEPLNTK6h-PV3QqlQaJTacQ2V4TvLhPoNdA', '2024-07-07 18:01:02.124083'),
('9mypwqtwyflmzr5xam76twqr9p4t6w12', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sN5tu:lpceVAIcHzMcuprwbACU224o7Vuml1d7HJwhkaDcNt8', '2024-07-12 07:20:06.496441'),
('cfca6b06520wup3g2vizzizon3m9s1vi', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sVTPe:dJLst2HezN30ckEkcg9dDEAhChe5-jUjeASsPssKtgU', '2024-08-04 10:03:30.067735'),
('fi1rpvy51cll5pozyhci6mfugq1nyii9', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sNygN:1Z2Bz2FiRV0FEaAeYOcZKIDbrUX6h0YJPzUkZX9P3Xg', '2024-07-14 17:49:47.337735'),
('gklre26z1jfytwmrs2rckeb1qzorlcl6', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1svvUp:tbUjW8QaQA320lt_AHvuM--JueEDIRtnTWhHt4yX9yM', '2024-10-16 09:18:11.742809'),
('k2zyrqed3b58dlopv7frnsqftdk8qtlf', '.eJxVjEEOwiAQRe_C2pCBKaW4dN8zkBkYbNXQpLQr491Nky50-997_60i7dsU9yZrnLO6KuPV5XdkSk-pB8kPqvdFp6Vu68z6UPRJmx6XLK_b6f4dTNSmo7YOO8hmwOB6ixAEBxMSIfRgihuK9QG5cPDQAQuTJEFwqZSerfOgPl_ZoDdw:1swORj:UEJYZxjtfzjSB538EC_2tnDijRH8e40r7im6KIDJb70', '2024-10-17 16:12:55.190244'),
('k6aopqclp5utlxn2nukmazoc1qg0vjdj', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sHhVW:VQnFn-1JmscvC-V993owrM5MMHKhAM2eo9d_YfkRdPo', '2024-06-27 10:16:38.934693'),
('mrjfvj9obn7nbw4z80cusgxw2ah0nnjt', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sKfxZ:tFBr0e8vCMFr_farDpQ6-xdyKbYH86uXA_43P6GPi8I', '2024-07-05 15:13:53.599349'),
('n0gcdihi4vkw0w7pqcshrnzpuygqaydw', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sITg0:NMxQ1wnhPQ4qbXlmVyQR0VtbP499_RqtfgO12HCLSDM', '2024-06-29 13:42:40.985160'),
('q1ehbxzmi9w1kuofw7psqr2yewlmb7vm', '.eJxVjDsOwjAQBe_iGlkY_9aU9DmDtWuvcQA5UpxUiLuTSCmgfTPz3iLiutS4dp7jmMVVKHH63QjTk9sO8gPbfZJpass8ktwVedAuhynz63a4fwcVe91qr5l8YLS-5GC98clBMaQI3IWDhTM5xxh481hbLqA1gTYQSLlMAcTnC-eXN94:1sINBW:m7RIpGM7znoCXNh0Yzms5G2TBVsKujq3T4ffHKdRI5s', '2024-06-29 06:46:46.873680'),
('ux1c7ydcbqm5c4ubz2wqezpbdhe2k60o', '.eJxVjDkOwjAUBe_iGlmx_eOFkp4zWP6LcQAlUpYKcXeIlALaNzPvpXLZ1pa3ReY8sDorY9Xpd8RCDxl3wvcy3iZN07jOA-pd0Qdd9HVieV4O9--glaV9a0JmilBrtACJsJoKlmoXvOl9EJMiI1IqyYl0HMBTcCk4cb4P6DpQ7w8sKThN:1sOZOq:hE2qPvjv3B5Ro2r4hBcx_qYkQm2QdwK1LgOc_LTjdFM', '2024-07-16 09:02:08.929181');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `app_accommodation`
--
ALTER TABLE `app_accommodation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_accommodation_country_id_6715f455_fk_app_country_id` (`country_id`);

--
-- Indexes for table `app_bankloan`
--
ALTER TABLE `app_bankloan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_batch`
--
ALTER TABLE `app_batch`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_batchreg`
--
ALTER TABLE `app_batchreg`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_batchreg_batch_id_3169465d_fk_app_batch_id` (`batch_id`);

--
-- Indexes for table `app_comment`
--
ALTER TABLE `app_comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_comments_name_id_6eea5f2f_fk_auth_user_id` (`name_id`);

--
-- Indexes for table `app_country`
--
ALTER TABLE `app_country`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_course`
--
ALTER TABLE `app_course`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_course_institute_id_d2c57123_fk_app_institute_id` (`institute_id`);

--
-- Indexes for table `app_coursematerial`
--
ALTER TABLE `app_coursematerial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_examregistration`
--
ALTER TABLE `app_examregistration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_experience`
--
ALTER TABLE `app_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_institute`
--
ALTER TABLE `app_institute`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_institute_university_id_57b13175_fk_app_university_id` (`university_id`);

--
-- Indexes for table `app_jobvacancy`
--
ALTER TABLE `app_jobvacancy`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_jobvacancy_country_id_adf4ba64_fk_app_country_id` (`country_id`);

--
-- Indexes for table `app_profile`
--
ALTER TABLE `app_profile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `app_reply`
--
ALTER TABLE `app_reply`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_replys_name_id_af3eb11e_fk_auth_user_id` (`name_id`),
  ADD KEY `app_replys_comment_id_1cbb9c70_fk_app_comment_id` (`comment_id`);

--
-- Indexes for table `app_scholarship`
--
ALTER TABLE `app_scholarship`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_scholarship_country_id_0a50a988_fk_app_country_id` (`country_id`);

--
-- Indexes for table `app_testcenter`
--
ALTER TABLE `app_testcenter`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_testdata`
--
ALTER TABLE `app_testdata`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_testdata_resources_id_ad6c3bcd_fk_app_coursematerial_id` (`resources_id`),
  ADD KEY `app_testdata_test_center_id_093364c8_fk_app_testcenter_id` (`test_center_id`);

--
-- Indexes for table `app_university`
--
ALTER TABLE `app_university`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_university_country_id_9c37c93c_fk_app_country_id` (`country_id`);

--
-- Indexes for table `app_visa`
--
ALTER TABLE `app_visa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `app_accommodation`
--
ALTER TABLE `app_accommodation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `app_bankloan`
--
ALTER TABLE `app_bankloan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `app_batch`
--
ALTER TABLE `app_batch`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `app_batchreg`
--
ALTER TABLE `app_batchreg`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `app_comment`
--
ALTER TABLE `app_comment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `app_country`
--
ALTER TABLE `app_country`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `app_course`
--
ALTER TABLE `app_course`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT for table `app_coursematerial`
--
ALTER TABLE `app_coursematerial`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `app_examregistration`
--
ALTER TABLE `app_examregistration`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `app_experience`
--
ALTER TABLE `app_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `app_institute`
--
ALTER TABLE `app_institute`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `app_jobvacancy`
--
ALTER TABLE `app_jobvacancy`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `app_profile`
--
ALTER TABLE `app_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `app_reply`
--
ALTER TABLE `app_reply`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `app_scholarship`
--
ALTER TABLE `app_scholarship`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `app_testcenter`
--
ALTER TABLE `app_testcenter`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `app_testdata`
--
ALTER TABLE `app_testdata`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `app_university`
--
ALTER TABLE `app_university`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `app_visa`
--
ALTER TABLE `app_visa`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=704;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `app_accommodation`
--
ALTER TABLE `app_accommodation`
  ADD CONSTRAINT `app_accommodation_country_id_6715f455_fk_app_country_id` FOREIGN KEY (`country_id`) REFERENCES `app_country` (`id`);

--
-- Constraints for table `app_batchreg`
--
ALTER TABLE `app_batchreg`
  ADD CONSTRAINT `app_batchreg_batch_id_3169465d_fk_app_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `app_batch` (`id`);

--
-- Constraints for table `app_comment`
--
ALTER TABLE `app_comment`
  ADD CONSTRAINT `app_comments_name_id_6eea5f2f_fk_auth_user_id` FOREIGN KEY (`name_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `app_course`
--
ALTER TABLE `app_course`
  ADD CONSTRAINT `app_course_institute_id_d2c57123_fk_app_institute_id` FOREIGN KEY (`institute_id`) REFERENCES `app_institute` (`id`);

--
-- Constraints for table `app_institute`
--
ALTER TABLE `app_institute`
  ADD CONSTRAINT `app_institute_university_id_57b13175_fk_app_university_id` FOREIGN KEY (`university_id`) REFERENCES `app_university` (`id`);

--
-- Constraints for table `app_jobvacancy`
--
ALTER TABLE `app_jobvacancy`
  ADD CONSTRAINT `app_jobvacancy_country_id_adf4ba64_fk_app_country_id` FOREIGN KEY (`country_id`) REFERENCES `app_country` (`id`);

--
-- Constraints for table `app_profile`
--
ALTER TABLE `app_profile`
  ADD CONSTRAINT `app_profile_user_id_87d292a0_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `app_reply`
--
ALTER TABLE `app_reply`
  ADD CONSTRAINT `app_replys_comment_id_1cbb9c70_fk_app_comment_id` FOREIGN KEY (`comment_id`) REFERENCES `app_comment` (`id`),
  ADD CONSTRAINT `app_replys_name_id_af3eb11e_fk_auth_user_id` FOREIGN KEY (`name_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `app_scholarship`
--
ALTER TABLE `app_scholarship`
  ADD CONSTRAINT `app_scholarship_country_id_0a50a988_fk_app_country_id` FOREIGN KEY (`country_id`) REFERENCES `app_country` (`id`);

--
-- Constraints for table `app_testdata`
--
ALTER TABLE `app_testdata`
  ADD CONSTRAINT `app_testdata_resources_id_ad6c3bcd_fk_app_coursematerial_id` FOREIGN KEY (`resources_id`) REFERENCES `app_coursematerial` (`id`),
  ADD CONSTRAINT `app_testdata_test_center_id_093364c8_fk_app_testcenter_id` FOREIGN KEY (`test_center_id`) REFERENCES `app_testcenter` (`id`);

--
-- Constraints for table `app_university`
--
ALTER TABLE `app_university`
  ADD CONSTRAINT `app_university_country_id_9c37c93c_fk_app_country_id` FOREIGN KEY (`country_id`) REFERENCES `app_country` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
