-- phpMyAdmin SQL Dump
-- version 4.9.7
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 20, 2022 at 10:30 PM
-- Server version: 5.7.31
-- PHP Version: 7.3.29-1~deb10u1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dott_holidays`
--

-- --------------------------------------------------------

--
-- Table structure for table `about`
--

CREATE TABLE `about` (
  `id` int(11) NOT NULL,
  `our_story_description` text NOT NULL,
  `creators_description` text NOT NULL,
  `creators_image1` varchar(155) NOT NULL,
  `creators_image2` varchar(155) NOT NULL,
  `staff_description` text NOT NULL,
  `staff_image` varchar(155) NOT NULL,
  `mission_description` text NOT NULL,
  `mission_image` varchar(155) NOT NULL,
  `vision_description` text NOT NULL,
  `vision_image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `about`
--

INSERT INTO `about` (`id`, `our_story_description`, `creators_description`, `creators_image1`, `creators_image2`, `staff_description`, `staff_image`, `mission_description`, `mission_image`, `vision_description`, `vision_image`) VALUES
(1, '<p>It was the year 2010&hellip; While the rest of the world was attempting to recover from natural disasters and the Great Recession by dreaming of new hope, participating in various wild schemes, and listening to unknown authors to success , 2 MATES from Andhra Pradesh-India shunned these distractions and instead focused their youthful, entrepreneurial lives on what they truly loved &ndash; travel and tourism.</p>\r\n\r\n<p>SIVA and KALYAN were their names, and exploring was their game. This pair popped up to have explored the pinnacle of travel, and thankfully their attention spans were longer than their tiny, tiny steps. Not long after, DOTT HOLIDAYS PVT LTD was founded.</p>\r\n', '<p>Over decades of experience in travel &amp; tourism, Mr Siva &amp; Mr Kalayn has served thousands of Guest since its inception in 2010. With passion in their heart along with their childhood friendship they transformed their life and inspiring many of us .. DOTT holidays is one of the promising holiday &amp; leading organisation in Andhra Pradesh &amp; Telangana as well in India. With multiple challenges, they had faced and conquered all the difficulties and dedicated to conducting business in a responsible &amp; professional manner which leads the organization to top-level. Having master degrees in hand started their careers as an executive in a travel fraternity. DOTT holidays born out of their hardship &amp; passion towards their goal and finally, it turned into a great saga in the travel fraternity.</p>\r\n\r\n<p>DOTT holidays will be now competing with many nation/ tourism authorities and recently collaborate with destination management across the globe. They believe that the organization will be served for years globally.</p>\r\n', '4fa28525f1b59310f410d53e9ee937c4.jpg', '10291583c609a921e0fc12fd6272328d.png', '<p>Lorem, ipsum, dolor sit amet consectetur adipisicing elit. Et necessitatibus architecto dignissimos aliquam sint, eius quibusdam obcaecati quis nihil accusantium placeat incidunt dolorem tempora recusandae quidem est culpa odit. Facilis. Lorem ipsum, dolor, sit amet consectetur adipisicing elit. Sapiente, ea quo et repellat tenetur, modi consequuntur cum excepturi, obcaecati doloribus quod quia fugit, tempore blanditiis! Qui amet eveniet eum, saepe?</p>\r\n', 'e29d25a0084cdf11ee4964a55377b477.jpg', '<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Assumenda rem quibusdam repellat perspiciatis ab odio neque ullam odit</p>\r\n', '50df0b96292cfc7fa73b28c3c24d42b9.jpg', '<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Assumenda rem quibusdam repellat perspiciatis ab odio neque ullam odit</p>\r\n', '00c1dcf0c1ba581343d147fdff5b4878.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `access_rights`
--

CREATE TABLE `access_rights` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL,
  `privileges_code` varchar(100) DEFAULT NULL,
  `status` int(11) NOT NULL,
  `created_at` varchar(25) DEFAULT NULL,
  `updated_at` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `admin_dashboard_main_menu`
--

CREATE TABLE `admin_dashboard_main_menu` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_name` varchar(100) NOT NULL,
  `menu_icon` varchar(100) DEFAULT NULL,
  `display_order` int(11) NOT NULL,
  `created_at` varchar(25) NOT NULL,
  `updated_at` varchar(25) NOT NULL,
  `menu_url` varchar(100) NOT NULL DEFAULT '#',
  `status` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_dashboard_main_menu`
--

INSERT INTO `admin_dashboard_main_menu` (`id`, `menu_name`, `menu_icon`, `display_order`, `created_at`, `updated_at`, `menu_url`, `status`) VALUES
(1, 'Admin Control Panel', 'fa fa-th-large', 0, '1623047703', '', '#', 1),
(13, 'Enquiries', 'fa fa-comments-o', 101, '1623119550', '', 'enquiries', 1),
(14, 'CMS Pages', 'fa fa-book', 11, '1623125694', '', 'Cms_pages', 0),
(15, 'Admin Login Logs', 'fa fa-user', 104, '1623218389', '', 'login_logs', 1),
(40, 'Our services', 'fa fa-image', 8, '1647628693', '', 'our_services', 1),
(22, 'Gallery', 'fa fa-edit', 6, '1643468480', '', 'gallery', 1),
(37, 'Visa', 'fa fa-home', 4, '1647372472', '', 'visa', 1),
(26, 'Meta content ', 'fa fa-home', 10, '1643563774', '', 'meta_content', 1),
(28, 'Header Backgrounds', 'fa fa-edit', 8, '1643568298', '1648039664', 'header_backgrounds', 1),
(42, 'Footer content', 'fa fa-home', 9, '1647847174', '', '#', 1),
(34, 'Home page content', 'fa fa-home', 1, '1646041414', '', '#', 1),
(38, 'Destinations', 'fa fa-edit', 2, '1647425793', '', 'destinations', 1),
(39, 'Back packing', 'fa fa-edit', 6, '1647508538', '', '#', 1);

-- --------------------------------------------------------

--
-- Table structure for table `admin_dashboard_sub_menu`
--

CREATE TABLE `admin_dashboard_sub_menu` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_name` varchar(100) NOT NULL,
  `menu_url` varchar(100) NOT NULL,
  `main_menu_id` int(10) UNSIGNED NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT '10',
  `created_at` varchar(25) NOT NULL,
  `updated_at` varchar(25) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_dashboard_sub_menu`
--

INSERT INTO `admin_dashboard_sub_menu` (`id`, `menu_name`, `menu_url`, `main_menu_id`, `display_order`, `created_at`, `updated_at`, `status`) VALUES
(1, 'Database Backup', 'dbbackup', 1, 1, '1623050682', '', 1),
(2, 'Social Media Links', 'Social_media_links', 1, 2, '1623050707', '', 1),
(3, 'Site Settings', 'site_settings', 1, 3, '1623050729', '', 1),
(4, 'Change Password	', 'change_password', 1, 4, '1623050771', '', 1),
(5, 'Sliders', 'sliders', 2, 1, '1623051600', '', 1),
(37, 'Sliders', 'sliders', 34, 1, '1646041539', '', 1),
(38, 'About', 'about', 34, 2, '1646041664', '', 1),
(39, 'Why Us', 'why_us', 34, 3, '1646041690', '1646121488', 1),
(40, 'Testimonials', 'testimonials', 34, 4, '1646041743', '', 1),
(41, 'Flights home content', 'flights_content', 34, 5, '1646129157', '1648039783', 1),
(42, 'Gallery', 'gallery', 22, 5, '1647372351', '', 1),
(43, 'Videos', 'videos', 22, 2, '1647372383', '1647372400', 1),
(44, 'Visa', 'visa', 37, 1, '1647372491', '', 1),
(45, 'Other', 'others', 37, 2, '1647372515', '1647373640', 1),
(46, 'Visa why choose', 'visa_why_choose', 37, 3, '1647373709', '', 1),
(47, 'Back pack zones', 'backpack_zones', 39, 1, '1647508599', '', 1),
(48, 'Backpack countries', 'backpack_countries', 39, 2, '1647508626', '', 1),
(49, 'Manage national locations', 'manage_cities', 38, 2, '1647508712', '1647976878', 1),
(50, 'Destinations', 'destinations', 38, 1, '1647508739', '', 1),
(51, 'Privacy policy', 'privacy_policy', 42, 1, '1647847271', '', 1),
(53, 'Careers', 'careers', 42, 3, '1647847323', '', 1),
(55, 'Blog', 'blog', 42, 5, '1647847474', '', 1),
(56, 'National Tour packages', 'tour_packages', 38, 4, '1647855498', '', 1),
(57, 'Tour packages view images', 'tour_images', 38, 4, '1647862084', '', 0),
(75, 'Visa Enquiries', 'visa_enquiries', 13, 6, '', '', 1),
(59, 'Branches', 'branches', 42, 6, '1647954998', '', 1),
(60, 'Flight enquiries', 'flight_enquiries', 13, 2, '1647976250', '', 1),
(61, 'Contact enquiries', 'enquiries', 13, 2, '1647976363', '', 1),
(62, 'Privacy policy', 'privacy_policy', 42, 7, '1648014262', '', 1),
(63, 'Terms and conditions', 'terms_conditions', 42, 8, '1648014448', '', 1),
(64, 'Pick your trial', 'piligrime_packages', 38, 6, '1648101665', '1648102475', 1),
(65, 'Home page headings', 'home_page_headings', 34, 8, '', '', 1),
(66, 'National holidays', 'national_holidays', 38, 6, '', '', 1),
(67, 'Manage international locations', 'manage_international', 38, 3, '', '', 1),
(68, 'Tour package enquiries', 'tour_enquiries', 13, 3, '', '', 1),
(69, 'Get in touch', 'get_in_touch', 13, 4, '', '', 1),
(70, 'Backpack enquiries', 'backpack_enquiries', 13, 5, '', '', 1),
(71, 'Career enquiries', 'career_enquiries', 13, 6, '', '', 1),
(72, 'Most popular destination', 'most_popular', 34, 8, '', '', 1),
(73, 'Form Images', 'form_images', 34, 8, '', '', 1),
(74, 'International tour packages', 'international_tours', 38, 5, '', '', 1),
(76, 'Feedback enquiries', 'feedback_enquiries', 13, 8, '', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `backpack_countries`
--

CREATE TABLE `backpack_countries` (
  `id` int(11) NOT NULL,
  `backpackzone_id` int(11) NOT NULL,
  `country_name` varchar(60) NOT NULL,
  `country_image` varchar(155) NOT NULL,
  `background_img` varchar(155) NOT NULL COMMENT 'Image size should be:width:1920px;height:600px;',
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `backpack_countries`
--

INSERT INTO `backpack_countries` (`id`, `backpackzone_id`, `country_name`, `country_image`, `background_img`, `slug`) VALUES
(1, 1, 'Cambodia', 'd4fedabffde94bf0279d81bb4f9ce725.jpg', '17a9d07667c3ed043c56e2eeef1393c7.jpg', 'cambodia'),
(2, 1, 'China', '9a405d66da9abb67dfd68ffb4b58c32b.jpg', '', 'china'),
(3, 1, 'Hong kong', '0230fb997160ab6deba91069b856cf75.jpg', '', 'hong-kong'),
(4, 1, 'Indonesia', 'fd9add3ef848656cdd5e20510f4700a6.jpg', '', 'indonesia'),
(5, 1, 'Japan', '1326c10933155c17e71c85d738257af7.jpg', '', 'japan'),
(7, 1, 'South Korea', '56901d1c8280ea07b82d27be387245b9.jpg', '0d24e8daef2f949184176020405d4395.jpg', 'south-korea');

-- --------------------------------------------------------

--
-- Table structure for table `backpack_enquiries`
--

CREATE TABLE `backpack_enquiries` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` varchar(60) NOT NULL,
  `message` varchar(120) NOT NULL,
  `created_at` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `backpack_enquiries`
--

INSERT INTO `backpack_enquiries` (`id`, `name`, `email`, `phone`, `message`, `created_at`) VALUES
(1, 'AMULYA', 'amulyadott@gmail.com', '07799688666', 'cngc', '1649071095'),
(2, 'AMULYA', 'amulyadott@gmail.com', '07799688666', 'Test Mail', '1649673402');

-- --------------------------------------------------------

--
-- Table structure for table `backpack_view`
--

CREATE TABLE `backpack_view` (
  `id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:364px;Height:255px;',
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `backpack_view`
--

INSERT INTO `backpack_view` (`id`, `country_id`, `title`, `description`, `image`, `slug`) VALUES
(1, 1, 'Wanderlust', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>', '9ff698dcf8f42dca6afdae3b041108cb.jpg', 'cambodia'),
(2, 1, 'Travel Like A Local', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>', '21b104c31825000778e12ae7e3fa2ce0.jpg', 'cambodia'),
(3, 1, 'Funky Hostel', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>\r\n', '221e3f712788f63a840b27c4d11f4499.jpg', 'cambodia'),
(4, 1, 'Freedom to Explore', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>\r\n', 'd38c717a44402289a726a853e77c24f6.jpg', 'cambodia'),
(5, 1, 'Travel Junkies', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>\r\n', '8a9422e237b01dce42a68286acd14473.jpg', 'cambodia'),
(6, 1, 'Freedom to Explore', '<p>Lorem ipsum dolor sit amet consectetur adipisicing consectetur adipisicing elit. Incidunt mollitia vero voluptates pariatur, repudiandae quam ex dolor dolorem eum amet.</p>\r\n', '1477205be5a1929d17864cd7c0d90206.jpg', 'cambodia'),
(8, 2, 'teting', '<p>jhvbkjvbkj</p>\r\n', '6f1aac86b4be40b0cc9ddbb4c8641e70.jpg', 'china');

-- --------------------------------------------------------

--
-- Table structure for table `backpack_zones`
--

CREATE TABLE `backpack_zones` (
  `id` int(11) NOT NULL,
  `zone_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `backpack_zones`
--

INSERT INTO `backpack_zones` (`id`, `zone_name`) VALUES
(1, 'Backpack Asia'),
(2, 'Backpack Europe'),
(3, 'Backpack Africa'),
(4, 'Backpack North America'),
(5, 'Backpack South America');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `heading` varchar(100) DEFAULT NULL,
  `sub_heading` varchar(60) DEFAULT NULL,
  `image1` varchar(155) NOT NULL COMMENT 'Image size should be:Width:1519px;Height:700px;',
  `image2` varchar(155) DEFAULT NULL COMMENT 'Optional'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `heading`, `sub_heading`, `image1`, `image2`) VALUES
(1, 'Enjoy Vacation with', 'Dott Holidays', 'b3ef8cf0d9f1bd01f7b73a46e26b98f2.jpg', '0184cbd27fcb9e60d79e817562bcc18e.png'),
(2, 'Enjoy Vacation with', 'Dott Holidays', '6fac4f68c83f7e415bb3b57608ae0ba8.jpg', ''),
(4, 'Enjoy Vacation with', 'Dott Holidays', 'a16fd832ad6a0d989417df1394c02a80.jpg', ''),
(5, 'Enjoy Vacation with', 'Dott Holidays', 'c061fbb88ba958d93cf7331af35f88b3.jpg', NULL),
(6, '', '', 'b12f20c268ec784ffc404468767b7337.jpg', NULL),
(8, 'Enjoy Vacation With', 'Dott Holidays', 'bc7df0086eefc5d3ebbb2b04cb73c5f3.jpg', NULL),
(9, 'Enjoy Vacation with', 'Dott Holidays', '8b698ee2f44b439d96cdb02c985c4040.jpg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blog`
--

CREATE TABLE `blog` (
  `id` int(11) NOT NULL,
  `blog_title` varchar(80) NOT NULL,
  `blog_description` text NOT NULL,
  `blog_image` varchar(155) NOT NULL,
  `posted_date` varchar(40) NOT NULL COMMENT 'Date format should be: dd-mm-yyyy',
  `blog_view_image` varchar(155) NOT NULL,
  `blog_view_description` text NOT NULL,
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `blog`
--

INSERT INTO `blog` (`id`, `blog_title`, `blog_description`, `blog_image`, `posted_date`, `blog_view_image`, `blog_view_description`, `slug`) VALUES
(1, 'Pack wisely before traveling', '<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n', '2811683f8b2dafac1074c4a3dc6a8754.jpg', '21-12-2021', 'df64f56d4475ac4b10eecc8c50fecff0.jpg', '<p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Nam, consectetur nobis quidem tempore, reprehenderit saepe dicta consequuntur minima voluptatem at quisquam doloremque repellendus quibusdam, necessitatibus cupiditate ipsum. Quia, minus, cumque. Lorem ipsum dolor, sit amet, consectetur adipisicing elit. Quaerat, doloribus enim iusto quisquam delectus, nisi beatae laborum, quia nam deleniti distinctio id est. Eius veniam minus, in pariatur quisquam facilis? Lorem ipsum dolor sit amet consectetur adipisicing elit. Tempore, itaque vero repellat voluptatibus sunt corporis ipsam illo eveniet similique id at eius, rem dignissimos incidunt, deleniti quia atque pariatur sapiente?</p>\r\n', 'pack-wisely-before-traveling'),
(2, 'Why Shouldn’t Ride Elephants in France', '<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n', 'd73e5d7a0fc9aa1feb45a7b9dde0aa0e.jpg', '21-12-2021', 'e3611bc4c8ab2fe09969ff0ac800a598.jpg', '<p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Nam, consectetur nobis quidem tempore, reprehenderit saepe dicta consequuntur minima voluptatem at quisquam doloremque repellendus quibusdam, necessitatibus cupiditate ipsum. Quia, minus, cumque. Lorem ipsum dolor, sit amet, consectetur adipisicing elit. Quaerat, doloribus enim iusto quisquam delectus, nisi beatae laborum, quia nam deleniti distinctio id est. Eius veniam minus, in pariatur quisquam facilis? Lorem ipsum dolor sit amet consectetur adipisicing elit. Tempore, itaque vero repellat voluptatibus sunt corporis ipsam illo eveniet similique id at eius, rem dignissimos incidunt, deleniti quia atque pariatur sapiente?</p>\r\n', 'why-shouldnt-ride-elephants-in-france'),
(3, 'Why Shouldn’t Ride Elephants in France', '<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n', '8d683cbea9cd16a93167b43b034af88e.jpg', '21-12-2021', '619a63d2d196f8e31c6a1ce08eb4cc05.jpg', '<p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Nam, consectetur nobis quidem tempore, reprehenderit saepe dicta consequuntur minima voluptatem at quisquam doloremque repellendus quibusdam, necessitatibus cupiditate ipsum. Quia, minus, cumque. Lorem ipsum dolor, sit amet, consectetur adipisicing elit. Quaerat, doloribus enim iusto quisquam delectus, nisi beatae laborum, quia nam deleniti distinctio id est. Eius veniam minus, in pariatur quisquam facilis? Lorem ipsum dolor sit amet consectetur adipisicing elit. Tempore, itaque vero repellat voluptatibus sunt corporis ipsam illo eveniet similique id at eius, rem dignissimos incidunt, deleniti quia atque pariatur sapiente?</p>\r\n', 'why-shouldnt-ride-elephants-in-france'),
(4, 'Pack wisely before traveling', '<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n', '0debc7a192dfa4dfed4947ca6882d345.jpg', '21-12-2021', 'f3d62114c0aa06293fe60307eca1f40e.jpg', '<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n\r\n<p>Some quick example text to build on the card title and make up the bulk of the card&#39;s content.</p>\r\n', 'pack-wisely-before-traveling'),
(5, 'Consult Agent or Travel Own', '<p>akjgfagfkahgfkahfalueloqiuqgrhslkjsdvkjdbfv slhflah&nbsp;</p>\r\n', '350821ba839f8473cada9911a2f1ea25.jpg', '11.04.2022', '02abcf2672a5ada95f48f42738d9225c.jpg', '<p>,ksjfdlkajfkjsdkzhdkzj</p>\r\n', 'consult-agent-or-travel-own');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` int(11) NOT NULL,
  `branch_name` varchar(60) NOT NULL,
  `address` text NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'image size should be:105px;height:105px;'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `branch_name`, `address`, `image`) VALUES
(1, 'Hyderabad', '<p>H.No.1-2-597/20/1to6/21, Flat 201, 2nd floor<br />Suryalakeview, Barafbhag colony,<br />Lowertankbund,Domalguda, Hyderabad</p>', '87cc5cd38124a23468de13c63e9c8e16.jpg'),
(2, 'Vizag', '<p>#47-14-3,shop no.5&amp;6,Gd.Floor,Potluri Classic, Main Road,Dwaraka Nagar, Visakapatnam.</p>', 'abdc5001c64ef683dfd9a3dc7a211ed5.jpg'),
(3, 'Rajahmundry', '<p>D.No.46-13-17/a,Back side of Gandhi park,Ground Floor, Opp.bharat diagnostics, Danavaipet, Rajahmundry-533101.</p>', 'cb079febddd257f1cd1afcdfce4a0f2f.jpg'),
(4, 'Bhimavaram', '<p>#6-164,1st Floor,Sri Achyula Ramaraju Complex, Beside Narayana Jr.college, Jp Road, Bhimavaram, West Godavari Dist.</p>', 'f4e679c60c97e118406a4e19d47d7670.jpg'),
(5, 'Vijaywada', '<p>#40-6-11,Gd.Floor,Meenakshi Towers, Muralipark Road,Mogalrajpuram, Vijaywada.</p>', 'cb3b6b2b700b310b3002204a59f1701f.jpg'),
(6, 'Nellore', '<p>D.No:15-1-4,shop no 3, first floor, NSR Complex, Beside Atmakur Bustand, James Garden, Minibypass Road, Nellore 524002.</p>', 'e2eb4dad95fcc1247e3a18b6dda6b5df.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `careers`
--

CREATE TABLE `careers` (
  `id` int(11) NOT NULL,
  `job_title` varchar(60) NOT NULL,
  `experience` varchar(40) NOT NULL,
  `location` varchar(40) NOT NULL,
  `job_description` text NOT NULL,
  `posted_date` varchar(60) NOT NULL,
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `careers`
--

INSERT INTO `careers` (`id`, `job_title`, `experience`, `location`, `job_description`, `posted_date`, `slug`) VALUES
(1, 'Marketing Executinve', '2 Years', 'Hyderabad', '<p>Lorem ipsum dolor, sit, amet consectetur adipisicing elit. Delectus inventore tempore eos hic nisi, magni laboriosam consequuntur perferendis atque eum cumque dolore, beatae voluptates ea quo provident qui ab autem.</p>\r\n\r\n<p>&nbsp;</p>\r\n', '21-12-2021', 'marketing-executinve'),
(2, 'Branch Manager', '2 Years', 'Hyderabad', '<p>Lorem ipsum dolor, sit, amet consectetur adipisicing elit. Delectus inventore tempore eos hic nisi, magni laboriosam consequuntur perferendis atque eum cumque dolore, beatae voluptates ea quo provident qui ab autem.</p>\r\n\r\n<p>&nbsp;</p>\r\n', '21-12-2021', 'branch-manager'),
(3, 'Tourist Guide', ' 2 Years', 'Hyderabad', '<p>Lorem ipsum dolor, sit, amet consectetur adipisicing elit. Delectus inventore tempore eos hic nisi, magni laboriosam consequuntur perferendis atque eum cumque dolore, beatae voluptates ea quo provident qui ab autem.</p>\r\n', ' 21-12-2021', 'tourist-guide'),
(4, 'Jr. Accounts', '2', 'Tirupati', '<p>Must-have experience in Tally.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n', '11.04.2022', 'jr-accounts');

-- --------------------------------------------------------

--
-- Table structure for table `careers_form`
--

CREATE TABLE `careers_form` (
  `id` int(11) NOT NULL,
  `applied_for` varchar(60) NOT NULL,
  `name` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` varchar(60) NOT NULL,
  `message` varchar(60) NOT NULL,
  `experience` varchar(60) NOT NULL,
  `file` varchar(80) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `careers_form`
--

INSERT INTO `careers_form` (`id`, `applied_for`, `name`, `email`, `phone`, `message`, `experience`, `file`, `created_at`) VALUES
(3, 'marketing-executinve', 'Sai Satish', 'saisatishadiraju@gmail.com', '9948899374', 'hhvghu', '1', '7d17098aea9ca9559d026bb51b48644591.doc', '1648064194'),
(4, 'marketing-executinve', 'AMULYA', 'amulyadott@gmail.com', '07799688666', 'Test Mail', '2', 'Europe_Paris_Swiss_6N_7D_@_Dott.doc', '1649673671'),
(5, 'jr-accounts', 'AMULYA', 'amulyadott@gmail.com', '07799688666', 'Job', '2', 'Europe_Promo_7N_8D_@_Dott_Holidays_Srubhi.doc', '1649674174');

-- --------------------------------------------------------

--
-- Table structure for table `check_ip`
--

CREATE TABLE `check_ip` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(60) NOT NULL,
  `date` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `check_ip`
--

INSERT INTO `check_ip` (`id`, `ip_address`, `date`) VALUES
(21, '115.246.192.21', '1650345735'),
(22, '202.53.69.163', '1650346188'),
(23, '103.110.169.132', '1650346298'),
(24, '103.110.169.136', '1650364889'),
(25, '103.110.169.137', '1650366918'),
(26, '49.36.214.125', '1650367472'),
(27, '49.37.144.171', '1650392030');

-- --------------------------------------------------------

--
-- Table structure for table `cms_pages`
--

CREATE TABLE `cms_pages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `link` varchar(100) NOT NULL,
  `created_at` varchar(30) NOT NULL,
  `updated_at` varchar(30) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `type` enum('National','International') NOT NULL,
  `zone_name` varchar(60) NOT NULL,
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `type`, `zone_name`, `slug`) VALUES
(1, 'National', 'East India Tours', 'east-india-tours'),
(2, 'National', 'North India Tours', 'north-india-tours'),
(3, 'National', 'South India Tours', 'south-india-tours'),
(4, 'National', 'West India Tours', 'west-india-tours'),
(5, 'National', 'India Island Tours', 'india-island-tours'),
(6, 'International', 'Africa', 'africa'),
(7, 'International', 'Americas', 'americas'),
(8, 'International', 'Asia', 'asia'),
(9, 'International', 'Europe', 'europe'),
(10, 'International', 'Middle East', 'middle-east'),
(11, 'International', 'Pacific', 'pacific'),
(12, 'International', 'Islands', 'islands');

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`id`, `name`, `email`, `phone`, `message`, `created_at`) VALUES
(1, 'Sai Satish', 'saisatishethreyas@gmail.com', '9948899374', 'testing', '1647976113'),
(3, 'Sai Satish', 'saisatishadiraju@gmail.com', '9948899374', 'testing bacpack', '1648119276'),
(4, 'Sai Satish', 'saisatishadiraju@gmail.com', '9948899374', 'yugfugiu', '1648552628'),
(5, 'Sai Satish', 'abcd@gmail.com', '9948899374', 'hbh', '1648619047'),
(6, 'AMULYA', 'amulyadott@gmail.com', '07799688666', 'Enquiry', '1649673822');

-- --------------------------------------------------------

--
-- Table structure for table `feedback_form`
--

CREATE TABLE `feedback_form` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `destination` varchar(60) NOT NULL,
  `travel_date` varchar(60) NOT NULL,
  `review` varchar(60) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `feedback_form`
--

INSERT INTO `feedback_form` (`id`, `name`, `destination`, `travel_date`, `review`, `created_at`) VALUES
(1, 'Sai Satish', 'kjbkj', '2022-03-11', 'jkbkj', '1648061040'),
(2, 'Sai Satish', 'kjbkj', '2022-03-10', 'fd fed', '1648214193'),
(3, 'Sai Satish', 'kjbkj', '2022-03-10', 'gfvuhguii', '1648552483'),
(4, 'AMULYA', 'dfg', '2022-04-13', 'sdf', '1649245571'),
(5, 'fdsfhgh', 'vizag', '2222-10-21', 'sdfghj', '1649245646'),
(6, 'Sai Satish', 'kjbkj', '2022-04-06', 'testing', '1649322969'),
(7, 'AMULYA', 'Goa', '2022-02-02', 'Nice Trip', '1649673702');

-- --------------------------------------------------------

--
-- Table structure for table `flights_content`
--

CREATE TABLE `flights_content` (
  `id` int(11) NOT NULL,
  `heading` varchar(100) NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:975px;Height:400px;'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `flights_content`
--

INSERT INTO `flights_content` (`id`, `heading`, `image`) VALUES
(1, 'To Know <br>the Exact <br>Flight Fare', '09277567da6ea8af8cf4322dc30a449f.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `flights_form`
--

CREATE TABLE `flights_form` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `from` varchar(40) NOT NULL,
  `to` varchar(40) NOT NULL,
  `onward_date` varchar(60) DEFAULT NULL,
  `return_date` varchar(60) DEFAULT NULL,
  `no_of_travellers` varchar(40) NOT NULL,
  `adults` varchar(40) NOT NULL,
  `child` varchar(40) NOT NULL,
  `contact_number` varchar(60) NOT NULL,
  `email` varchar(40) NOT NULL,
  `message` varchar(120) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `flights_form`
--

INSERT INTO `flights_form` (`id`, `name`, `from`, `to`, `onward_date`, `return_date`, `no_of_travellers`, `adults`, `child`, `contact_number`, `email`, `message`, `created_at`) VALUES
(1, 'Sai Satish', 'br', 'etrnrt', '12-03-2022', '', '4', '2', '2', '9948899374', 'saisatishethreyas@gmail.com', 'gfnf', '1647868659'),
(2, 'Sai Satish', 'br', 'etrnrt', '05-03-2022', '09-03-2022', '7', '4', '3', '9948899374', 'saisatishadiraju@gmail.com', 'yugvyu', '1648550963'),
(3, 'AMULYA', 'Hyderabad, Rajiv Gandhi International Ai', 'Bengaluru, Kempegowda International Airp', '07-04-2022', '', '5', '5', '0', '07799688666', 'amulyadott@gmail.com', 'hi', '1649070706'),
(13, 'Sai Satish', 'br', 'etrnrt', '16-04-2022', '', '2', '1', '1', '9948899374', 'saisatishethreyas@gmail.com', 'testing', '1649322765'),
(14, 'AMULYA', 'Hyderabad, Rajiv Gandhi International Ai', 'Bengaluru, Kempegowda International Airp', '13-04-2022', '14-04-2022', '5', '3', '2', '07799688666', 'amulyadott@gmail.com', 'Test mail', '1649673276');

-- --------------------------------------------------------

--
-- Table structure for table `folder_images`
--

CREATE TABLE `folder_images` (
  `id` int(11) NOT NULL,
  `gallery_id` int(11) NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `folder_images`
--

INSERT INTO `folder_images` (`id`, `gallery_id`, `image`) VALUES
(1, 1, 'd45e79124e9c53197024d1078e879920.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `form_images`
--

CREATE TABLE `form_images` (
  `id` int(11) NOT NULL,
  `contact_image` varchar(155) NOT NULL,
  `flights_image` varchar(155) NOT NULL,
  `backpack_image` varchar(155) NOT NULL,
  `feedback_image` varchar(155) NOT NULL,
  `careers_image` varchar(155) NOT NULL,
  `flights_popup_img` varchar(155) NOT NULL,
  `flights_popup_heading1` varchar(100) NOT NULL,
  `flights_popup_heading2` varchar(100) NOT NULL,
  `feedback_popup_img` varchar(155) NOT NULL,
  `feedback_popup_heading1` varchar(100) NOT NULL,
  `feedback_popup_heading2` varchar(100) NOT NULL,
  `visa_popup_img` varchar(155) NOT NULL,
  `visa_popup_heading1` varchar(100) NOT NULL,
  `visa_popup_heading2` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `form_images`
--

INSERT INTO `form_images` (`id`, `contact_image`, `flights_image`, `backpack_image`, `feedback_image`, `careers_image`, `flights_popup_img`, `flights_popup_heading1`, `flights_popup_heading2`, `feedback_popup_img`, `feedback_popup_heading1`, `feedback_popup_heading2`, `visa_popup_img`, `visa_popup_heading1`, `visa_popup_heading2`) VALUES
(1, '4af512251cbebb48eeb69aaa7acdc29f.jpg', '3c9a69c50b9f9e3864da6b29910559ae.jpg', '0da40c6e27f7020be7183c4b76b0e2fc.png', '242cd2c2d5edfc6bd0182ddbc97b6db5.jpg', '9297618625b0414708beb5bebdbba47e.jpg', '76c22e50ba529f9e538e068b77f8d397.jpg', 'Our Ticketing Team Will Get In Touch With You Shortly.', 'Happy Flying..', 'ba102421b99daca55396f87bd450d24a.jpg', 'Thank you for travelling with us ,', 'and we would be delighted to assist you with your future vacation plans.', 'f31715666541edda6499eba085a997fc.jpg', 'Our team will get in touch with you shortly', 'Our team will get in touch with you shortly');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `location_title` varchar(60) NOT NULL,
  `date` varchar(40) NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:374px;Height:234px;'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `location_title`, `date`, `image`) VALUES
(1, 'Location title', '02-17-2022', '89d2f8330a1e70c77f4c9980d990b642.jpg'),
(2, 'Location title', '02-17-2022', '308a9662e377c783d7dc41f2f5c59385.jpg'),
(3, 'Location title', '02-17-2022', '829cc34391e4729fb2734bab57a8d8b7.jpg'),
(4, 'Location title', '02-17-2022', '9116f85eec46c7c3454555523cc49b9f.jpg'),
(5, 'Location title', '02-17-2022', '5bf03a632275d791c55bfd592f1e3016.jpg'),
(6, 'Location title', '02-17-2022', '440a85914aac95b7754634ab6b8ec18a.jpg'),
(7, 'Location title', '02-17-2022', '05f478658e949a6c6cd02aae6e68d0d7.jpg'),
(8, 'Location title', '02-17-2022', '7a6653474ad25942acfa62edabfd78dd.jpg'),
(11, 'Dubai', '11/03/2022', '5ec3fefdbbc9d54035f819b559b439b1.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `getin_touch`
--

CREATE TABLE `getin_touch` (
  `id` int(11) NOT NULL,
  `fullname` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `message` varchar(80) NOT NULL,
  `phone` varchar(60) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `getin_touch`
--

INSERT INTO `getin_touch` (`id`, `fullname`, `email`, `message`, `phone`, `created_at`) VALUES
(1, 'Sai Satish', 'saisatishadiraju@gmail.com', 'fkhfy', '9948899374', '1648031149'),
(2, 'AMULYA', 'amulyadott@gmail.com', 'Query', '07799688666', '1649070510'),
(4, 'AMULYA', 'amulyadott@gmail.com', 'jhf', '07799688666', '1649071034'),
(5, 'Sai Satish', 'saisatishadiraju@gmail.com', 'xfckjcx', '9948899374', '1649251222'),
(6, 'Sai Satish', 'saisatishadiraju@gmail.com', 'xfckjcx', '9948899374', '1649251224'),
(7, 'AMULYA', 'amulyadott@gmail.com', 'Test Mail', '07799688666', '1649673187'),
(8, 'AMULYA', 'amulyadott@gmail.com', 'lo', '07799688666', '1649762751');

-- --------------------------------------------------------

--
-- Table structure for table `header_backgrounds`
--

CREATE TABLE `header_backgrounds` (
  `id` int(11) NOT NULL,
  `about_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `visa_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `flights_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `gallery_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `blog_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `careers_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `feedback_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `contact_image` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px; max-size:500kb',
  `terms_conditions_img` varchar(155) NOT NULL,
  `privacy_policy_img` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `header_backgrounds`
--

INSERT INTO `header_backgrounds` (`id`, `about_image`, `visa_image`, `flights_image`, `gallery_image`, `blog_image`, `careers_image`, `feedback_image`, `contact_image`, `terms_conditions_img`, `privacy_policy_img`) VALUES
(1, 'd8bd6d37cfa8477ece64b0622dac8f96.jpg', '6e8ac45d1f70353be66698a6b659d4e0.jpg', '67dc3405ab0cdd8bbcb88a9068f7ccbc.jpg', '693713324fc4982f71f1bc6c37f3380f.jpg', '484db4675da387aa0e78df783f6f6a4b.jpg', 'e62c10b20edc81db23f7f4e398c549ba.jpg', '7df75d45219df0b9d0c2ff58274e10c8.jpg', '9da2e17781dd07540f9c7fc805a14ae0.jpg', '37a0e8b2459e725cc1c222e859c10b30.jpg', 'e32f56c5e3dfc56f43121a99bfe2ebe6.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `home_page_headings`
--

CREATE TABLE `home_page_headings` (
  `id` int(11) NOT NULL,
  `upcoming_trips_heading1` varchar(120) NOT NULL,
  `upcoming_trips_heading2` varchar(60) NOT NULL,
  `travels_heading1` varchar(120) NOT NULL,
  `travels_heading2` varchar(60) NOT NULL,
  `pick_your_trial_heading1` varchar(60) NOT NULL,
  `pick_your_trial_heading2` varchar(60) NOT NULL,
  `national_holiday_heading1` varchar(60) NOT NULL,
  `national_holiday_heading2` varchar(60) NOT NULL,
  `clients_heading1` varchar(60) NOT NULL,
  `clients_heading2` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `home_page_headings`
--

INSERT INTO `home_page_headings` (`id`, `upcoming_trips_heading1`, `upcoming_trips_heading2`, `travels_heading1`, `travels_heading2`, `pick_your_trial_heading1`, `pick_your_trial_heading2`, `national_holiday_heading1`, `national_holiday_heading2`, `clients_heading1`, `clients_heading2`) VALUES
(2, 'MOST POPULAR', 'Upcoming Trips', 'OUR BLOG', 'Travel Articles', 'MOST POPULAR', 'Pick Your Trail', 'THE BEST OF INDIA', 'National Holidays', 'HAPPY STORIES FROM CLIENTS AROUND THE WORLD', 'Client Feedback');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `ip_address` varchar(20) NOT NULL,
  `created_at` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`id`, `name`, `ip_address`, `created_at`) VALUES
(1, 'admin@swarnaandhra.com', '::1', '1623317523'),
(2, 'admin@colourmoon.com', '::1', '1643100564'),
(3, 'admin@colourmoon.com', '::1', '1643348004'),
(4, 'admin@colourmoon.com', '::1', '1643448633'),
(5, 'admin@colourmoon.com', '::1', '1643463028'),
(6, 'admin@colourmoon.com', '::1', '1643562498'),
(7, 'admin@colourmoon.com', '::1', '1643776864'),
(8, 'admin@colourmoon.com', '::1', '1643776965'),
(9, 'admin@colourmoon.com', '::1', '1643777018'),
(10, 'admin@colourmoon.com', '::1', '1644040333'),
(11, 'admin@colourmoon.com', '::1', '1644212116'),
(12, 'admin@colourmoon.com', '::1', '1646041379'),
(13, 'admin@colourmoon.com', '::1', '1646117276'),
(14, 'admin@colourmoon.com', '::1', '1646672048'),
(15, 'admin@colourmoon.com', '::1', '1646940761'),
(16, 'admin@colourmoon.com', '::1', '1647425768'),
(17, 'admin@colourmoon.com', '::1', '1647508502'),
(18, 'admin@colourmoon.com', '::1', '1647535155'),
(19, 'admin@colourmoon.com', '::1', '1647594182'),
(20, 'admin@colourmoon.com', '::1', '1647627662'),
(21, 'admin@colourmoon.com', '::1', '1647841656'),
(22, 'admin@colourmoon.com', '::1', '1647925138'),
(23, 'admin@colourmoon.com', '::1', '1647939942'),
(24, 'admin@colourmoon.com', '::1', '1647972516'),
(25, 'admin@colourmoon.com', '::1', '1648010410'),
(26, 'admin@colourmoon.com', '::1', '1648032110'),
(27, 'admin@colourmoon.com', '::1', '1648056852'),
(28, 'admin@colourmoon.com', '::1', '1648078232'),
(29, 'admin@colourmoon.com', '::1', '1648100486'),
(30, 'admin@colourmoon.com', '::1', '1648215093'),
(31, 'admin@colourmoon.com', '49.204.238.56', '1648231295'),
(32, 'admin@colourmoon.com', '115.246.192.21', '1648280833'),
(33, 'admin@colourmoon.com', '115.246.192.21', '1648449427'),
(34, 'admin@colourmoon.com', '115.246.192.21', '1648558950'),
(35, 'admin@colourmoon.com', '115.246.192.21', '1648615093'),
(36, 'admin@colourmoon.com', '115.246.192.21', '1648618320'),
(37, 'admin@colourmoon.com', '115.246.192.21', '1648620635'),
(38, 'admin@colourmoon.com', '115.246.192.21', '1648702942'),
(39, 'admin@colourmoon.com', '115.246.192.21', '1648789575'),
(40, 'admin@colourmoon.com', '103.110.169.132', '1649051837'),
(41, 'admin@colourmoon.com', '103.110.169.132', '1649067413'),
(42, 'admin@colourmoon.com', '49.37.153.170', '1649154037'),
(43, 'admin@colourmoon.com', '115.246.192.21', '1649237062'),
(44, 'admin@colourmoon.com', '103.110.169.132', '1649242999'),
(45, 'admin@colourmoon.com', '49.37.148.102', '1649268805'),
(46, 'admin@colourmoon.com', '115.246.192.21', '1649322655'),
(47, 'admin@colourmoon.com', '103.110.169.132', '1649334155'),
(48, 'admin@colourmoon.com', '103.110.169.132', '1649402395'),
(49, 'admin@colourmoon.com', '115.246.192.21', '1649406918'),
(50, 'admin@colourmoon.com', '49.37.155.5', '1649408312'),
(51, 'admin@colourmoon.com', '49.37.155.5', '1649408882'),
(52, 'admin@colourmoon.com', '103.110.169.132', '1649421950'),
(53, 'admin@colourmoon.com', '115.246.192.21', '1649479759'),
(54, 'admin@colourmoon.com', '49.37.151.80', '1649585801'),
(55, 'admin@colourmoon.com', '103.110.169.132', '1649655036'),
(56, 'admin@colourmoon.com', '115.246.192.21', '1649655276'),
(57, 'admin@colourmoon.com', '103.110.169.132', '1649673117'),
(58, 'admin@colourmoon.com', '49.37.151.145', '1649702999'),
(59, 'admin@colourmoon.com', '115.246.192.21', '1649739206'),
(60, 'admin@colourmoon.com', '103.110.169.132', '1649742102'),
(61, 'admin@colourmoon.com', '103.110.169.132', '1649756419'),
(62, 'admin@colourmoon.com', '115.246.192.21', '1649830682'),
(63, 'admin@colourmoon.com', '103.110.169.132', '1649832103'),
(64, 'admin@colourmoon.com', '103.110.169.132', '1650345633'),
(65, 'admin@colourmoon.com', '115.246.192.21', '1650347969'),
(66, 'admin@colourmoon.com', '49.37.144.171', '1650390516'),
(67, 'admin@colourmoon.com', '103.110.169.137', '1650434131'),
(68, 'admin@colourmoon.com', '115.246.192.21', '1650440853'),
(69, 'admin@colourmoon.com', '49.37.150.118', '1650473157');

-- --------------------------------------------------------

--
-- Table structure for table `manage_cities`
--

CREATE TABLE `manage_cities` (
  `id` int(11) NOT NULL,
  `zone_id` int(11) NOT NULL,
  `city_name` varchar(60) NOT NULL,
  `image` varchar(155) DEFAULT NULL COMMENT 'Image size should be:Width:1920px;Height:600px;',
  `slug` varchar(60) NOT NULL,
  `zone_slug` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `manage_cities`
--

INSERT INTO `manage_cities` (`id`, `zone_id`, `city_name`, `image`, `slug`, `zone_slug`) VALUES
(1, 1, 'Bihar', '3b2a91219a13c1cdbcada3074f76a801.jpg', 'bihar', 'National'),
(2, 1, 'Jharkhand', NULL, 'jharkhand', 'National'),
(3, 1, 'Odisha', NULL, 'odisha', 'National'),
(4, 1, 'West bengal', NULL, 'west-bengal', 'National'),
(5, 1, 'Arunachal Pradesh', NULL, 'arunachal-pradesh', 'National'),
(6, 1, 'Assam', NULL, 'assam', 'National'),
(7, 1, 'Meghalaya', NULL, 'meghalaya', 'National'),
(8, 1, 'Manipur', NULL, 'manipur', 'National'),
(9, 1, 'Mizoram', NULL, 'mizoram', 'National'),
(10, 1, 'Nagaland', NULL, 'nagaland', 'National'),
(11, 1, 'Tripura', NULL, 'tripura', 'National'),
(12, 2, 'Chandigarh', NULL, 'chandigarh', 'National'),
(13, 2, 'Delhi', NULL, 'delhi', 'National'),
(14, 2, 'Haryana', NULL, 'haryana', 'National'),
(15, 2, 'Himachal pradesh', NULL, 'himachal-pradesh', 'National'),
(16, 2, 'Jammu and kashmir', NULL, 'jammu-and-kashmir', 'National'),
(17, 2, 'Ladakh', NULL, 'ladakh', 'National'),
(18, 2, 'Punjab', NULL, 'punjab', 'National'),
(20, 2, 'Uttarakhnad', 'cd93811a158d6731af958977a17a9aa1.jpg', 'uttarakhnad', 'National'),
(21, 2, 'Uttar pradesh', NULL, 'uttar-pradesh', 'National'),
(22, 6, 'Botswana', NULL, 'botswana', 'International'),
(23, 6, 'Kenya', NULL, 'kenya', 'International'),
(24, 6, 'Morocco', NULL, 'morocco', 'International'),
(25, 6, 'Namibia', NULL, 'namibia', 'International'),
(26, 6, 'Rwanda', NULL, 'rwanda', 'International'),
(27, 8, 'Thailand', NULL, 'thailand', 'International'),
(34, 3, 'Andhra Pradesh', '9bd57e2a4fbfdeb2e3b4a5274781944b.jpg', 'andhra-pradesh', 'National'),
(35, 3, 'Karnataka', '89504ca299e930e08ff0c01bf11d48ca.jpg', 'karnataka', 'National'),
(36, 3, 'Kerala', 'c8e3c0e6606a304ad1d4c438551a36c9.jpg', 'kerala', 'National'),
(37, 3, 'Tamilnadu', NULL, 'tamilnadu', 'National'),
(38, 3, 'Telangana', NULL, 'telangana', 'National'),
(39, 4, 'Goa', '295a71c5779bcba091b2585d9596fafa.jpg', 'goa', 'National'),
(40, 4, 'Gujarath', 'af04119bfb6b70007642a9864a91ce68.jpg', 'gujarath', 'National'),
(41, 4, 'Maharashtra', NULL, 'maharashtra', 'National'),
(42, 4, 'Rajasthan', 'df0b21aa7d58b8a0324965d5aac6a948.jpg', 'rajasthan', 'National'),
(43, 5, 'Andaman & Nicobar Islands', NULL, 'andaman--nicobar-islands', 'National'),
(44, 5, 'Lakshwadeep Islands', NULL, 'lakshwadeep-islands', 'National'),
(45, 7, 'Alaska', NULL, 'alaska', 'International'),
(46, 7, 'Canada', NULL, 'canada', 'International'),
(47, 7, 'Central America', NULL, 'central-america', 'International'),
(48, 7, 'Mexico', NULL, 'mexico', 'International'),
(49, 7, 'South America', NULL, 'south-america', 'International'),
(50, 7, 'Usa', NULL, 'usa', 'International'),
(51, 6, 'South Africa', NULL, 'south-africa', 'International'),
(52, 6, 'Tanzania', NULL, 'tanzania', 'International'),
(53, 6, 'Uganda', NULL, 'uganda', 'International'),
(54, 6, 'Zambia', NULL, 'zambia', 'International'),
(55, 6, 'Zimbabwe', NULL, 'zimbabwe', 'International'),
(56, 8, 'Cambodia', NULL, 'cambodia', 'International'),
(57, 8, 'China', NULL, 'china', 'International'),
(58, 8, 'Hong kong', NULL, 'hong-kong', 'International'),
(59, 8, 'Indonesia', NULL, 'indonesia', 'International'),
(60, 8, 'Japan', NULL, 'japan', 'International'),
(61, 8, 'Korea', NULL, 'korea', 'International'),
(62, 8, 'Laos', NULL, 'laos', 'International'),
(63, 8, 'Malaysia', NULL, 'malaysia', 'International'),
(64, 8, 'Myanmar', NULL, 'myanmar', 'International'),
(65, 9, 'Albania', NULL, 'albania', 'International'),
(66, 9, 'Armania', NULL, 'armania', 'International'),
(67, 9, 'Austria', NULL, 'austria', 'International'),
(68, 10, 'Egypt', NULL, 'egypt', 'International'),
(69, 10, 'Israel', NULL, 'israel', 'International'),
(70, 11, 'Australia', NULL, 'australia', 'International'),
(71, 11, 'Fiji', NULL, 'fiji', 'International'),
(72, 11, 'French polynesia', NULL, 'french-polynesia', 'International'),
(73, 11, 'Newzealand', NULL, 'newzealand', 'International'),
(74, 12, 'Medagaskar', NULL, 'medagaskar', 'International'),
(75, 12, 'Maldives', NULL, 'maldives', 'International'),
(80, 8, 'Singapore', '0fd3cf45f9fe2dfffa0e692cc573744a.jpg', 'singapore', 'International'),
(81, 9, 'France', '0af191985a8e6ae592da1e71e2434611.jpg', 'france', 'International');

-- --------------------------------------------------------

--
-- Table structure for table `meta_content`
--

CREATE TABLE `meta_content` (
  `id` int(11) NOT NULL,
  `page` varchar(155) DEFAULT NULL,
  `seo_title` varchar(100) NOT NULL,
  `seo_meta_keywords` varchar(150) NOT NULL,
  `seo_meta_description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `meta_content`
--

INSERT INTO `meta_content` (`id`, `page`, `seo_title`, `seo_meta_keywords`, `seo_meta_description`) VALUES
(1, 'about', 'About', 'Dott holidays', 'Dott holidays'),
(2, 'videos', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(3, 'photos', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(4, 'contact', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(5, 'visa', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(6, 'flights', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(7, 'home', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(8, 'terms_conditions', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(9, 'privacy_policy', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(10, 'careers', 'Dott holidays', 'Dott holidays', 'Dott holidays'),
(11, 'blog', 'Dott holidays', 'Dott holidays', 'Dott holidays');

-- --------------------------------------------------------

--
-- Table structure for table `most_popular`
--

CREATE TABLE `most_popular` (
  `id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `heading` varchar(120) NOT NULL,
  `description` varchar(200) NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:904px;Height:400px;',
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `most_popular`
--

INSERT INTO `most_popular` (`id`, `tour_id`, `title`, `heading`, `description`, `image`, `slug`) VALUES
(1, 27, 'Thailand', 'THE MOST POPULAR<br>\r\nDESTINATION THIS YEAR', 'Most popular', '1d55c95a99efd233478001fd4b9d4af3.jpg', 'thailand');

-- --------------------------------------------------------

--
-- Table structure for table `national_holidays`
--

CREATE TABLE `national_holidays` (
  `id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:352px;height:300px;',
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `national_holidays`
--

INSERT INTO `national_holidays` (`id`, `title`, `description`, `image`, `slug`) VALUES
(1, 'South India Tours', '<p>&nbsp;South India is a treasure mine of tranquilly, gorgeous views, nature pleasure, and India&#39;s glorious past. As a result, it has become one of India&#39;s most popular tourist sites.</p>\r\n', '090b51d3f0f153d434e1557780528602.jpg', 'south-india-tours'),
(2, 'North India Tours', '<p>North India is a treasure trove of tremendous natural beauty, rich culture, and a variety of soothing experiences. It is blessed with diversified scenery and a rich cultural past that will leave you amazed.</p>\r\n', 'f0765442ab56f2e1c9aac5f3ef0258a2.jpg', 'north-india-tours'),
(3, 'East India Tours', '<p>Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s</p>\r\n', '1778d96771ac2496542a66b02e3a7b7e.jpg', 'east-india-tours'),
(4, 'West India Tours', '<p>Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s,</p>\r\n', '72ddca339a9d36164397f68ba84de11a.jpg', 'west-india-tours'),
(5, 'Islands Tours', '<p>Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s,</p>\r\n', 'a6165da749072de784261d2d9618dce1.jpg', 'islands-tours');

-- --------------------------------------------------------

--
-- Table structure for table `others`
--

CREATE TABLE `others` (
  `id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `others`
--

INSERT INTO `others` (`id`, `title`, `description`, `image`) VALUES
(1, 'Hotels', '<p>Offer a variety of hotel options, from budget to luxury and has a list of options for every guest. We are authorized by IATA and recognized by the Ministry of Tourism, Government of India. Fastened with major hotel groups, allowing us to offer competitive prices to our customers. With the experience of over 2 decades in the travel industry, we offer a wide range of hotels, resorts, and serviced apartments in India and abroad. We make sure you have a pleasant stay in your preferred hotels which provides excellent service and value for money.</p>\r\n', 'a139a95f96c1c3d88f71192697082716.jpg'),
(2, 'Insurance', '<p>Travelling is enjoyable. This may sound like an exaggeration, but you understand what we&rsquo;re talking about. This is your chance to be carefree, to go exploring and discover new places to visit. However, several circumstances can detract from your holiday cheer. Consider becoming ill and requiring medical attention. Everyone is aware that medical bills in another nation might be prohibitively expensive. We believe in &ldquo;Safe Travel&rdquo; and provide Comprehensive Travel Insurance to all of our passengers.</p>\r\n', '9b98801d8c46613c0b8f0d869c5223ac.jpg'),
(3, 'Forex', '<p>We are dedicated to assisting you in buying or selling forex for your international travels. Our expert and well-trained Tour Advisors are always available to assist you in obtaining favourable foreign exchange rates as well as providing free and easy documentation support. In addition, we also provide information on the RBI rules and FERA laws for transporting foreign currency overseas in a calendar year (Basic Travel Quota Allowance).</p>\r\n', 'ee4cc1e3589528d36ec1ffde6e1f924b.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `our_achievements`
--

CREATE TABLE `our_achievements` (
  `id` int(11) NOT NULL,
  `title1` varchar(40) NOT NULL,
  `title1_number` varchar(40) NOT NULL,
  `title2` varchar(60) NOT NULL,
  `title2_number` varchar(40) NOT NULL,
  `title3` varchar(40) NOT NULL,
  `title3_number` varchar(60) NOT NULL,
  `title4` varchar(60) NOT NULL,
  `title4_number` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `our_achievements`
--

INSERT INTO `our_achievements` (`id`, `title1`, `title1_number`, `title2`, `title2_number`, `title3`, `title3_number`, `title4`, `title4_number`) VALUES
(1, 'Experience', '4,000', 'Doctors', '700', 'Students Studing', '2400', 'Satisfied Parents', '300');

-- --------------------------------------------------------

--
-- Table structure for table `our_existence`
--

CREATE TABLE `our_existence` (
  `id` int(11) NOT NULL,
  `country_name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL,
  `climate_image` varchar(155) NOT NULL,
  `climate_description` text NOT NULL,
  `slug` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `our_existence`
--

INSERT INTO `our_existence` (`id`, `country_name`, `description`, `image`, `climate_image`, `climate_description`, `slug`) VALUES
(1, 'UKRAINE', '<p>Georgia is a a country located in the Caucasus, at the intersection of Eastern Europe and Western Asia. Tbilisi is the capital and largest city, home to roughly a quarter of the population. Students reach Georgia from all over the globe particularly Indians. MBBS in Georgia is offered as a six year course and its degree is recognized by most medical bodies in the world as the study is in American education pattern with good patient exposure and practical knowledge, University infrastructure, climatic conditions and affordable tuition fee play key role in opting MBBS in Georgia.</p>\r\n', '09ae04e457a335fd020b726dc5bb155a.jpg', '3757821e7eb39c48a38206e61c73ff9b.jpg', '<p>Georgia&#39;s climate is affected by temperate humid influences from the west and continental influences from the east. The Greater Caucasus range moderates local climate by serving as a barrier against cold air from the north. Warm, moist air from the Black Sea moves easily into the coastal lowlands from the west.The plains of eastern Georgia are shielded from the influence of the Black Sea by mountains that provide a more continental climate.At higher elevations, precipitation is sometimes twice as heavy as in the eastern plains.In the west, the climate is subtropical.</p>\r\n', 'ukraine'),
(2, 'KYRGYZSTAN', '<p>Georgia is a a country located in the Caucasus, at the intersection of Eastern Europe and Western Asia. Tbilisi is the capital and largest city, home to roughly a quarter of the population. Students reach Georgia from all over the globe particularly Indians. MBBS in Georgia is offered as a six year course and its degree is recognized by most medical bodies in the world as the study is in American education pattern with good patient exposure and practical knowledge, University infrastructure, climatic conditions and affordable tuition fee play key role in opting MBBS in Georgia.</p>\r\n', 'ef471e7d3487c3b19c2408af8f83c1da.jpg', 'd6bdce705958842525309e238b6b3899.jpg', '<p>Georgia is a a country located in the Caucasus, at the intersection of Eastern Europe and Western Asia. Tbilisi is the capital and largest city, home to roughly a quarter of the population. Students reach Georgia from all over the globe particularly Indians. MBBS in Georgia is offered as a six year course and its degree is recognized by most medical bodies in the world as the study is in American education pattern with good patient exposure and practical knowledge, University infrastructure, climatic conditions and affordable tuition fee play key role in opting MBBS in Georgia.</p>\r\n', 'kyrgyzstan'),
(3, 'Uzbekisthan', '<p>Uzbekistan is a country in Central Asia. Its capital and largest city is Tashkent. Students reach Uzbekistan from all over the globe particularly Indians from Asian countries. MBBS in Uzbekistan is offered as a six year course and five year course as well, its degree is recognized by most Medical bodies in the world. Best patient exposure, practical knowledge, University infrastructure, good climatic conditions and less tuition fee play key role in opting MBBS in Uzbekistan.</p>\r\n\r\n<p>To join MBBS in Uzbekistan criteria is to clear 12th (Intermediate) with 60 percent marks and secure qualifying marks in NEET - UG.</p>\r\n', '79b78d84060c22bf142be1448f0e58c3.jpg', 'fad38e17fd8ce416c6cf3368b0a5f93f.jpg', '<p>Uzbekistan&#39;s climate is arid continental. The northern region of Uzbekistan is temperate, whilst the southern region is subtropical. The country&rsquo;s climate is characterized by seasonal and day-to-night fluctuations in air temperatures. Summer in Uzbekistan is long, dry and hot; Spring is humid; and Winter in Uzbekistan is irregular.</p>\r\n', 'uzbekisthan'),
(4, 'Georgia', '<p>Georgia is a a country located in the Caucasus, at the intersection of Eastern Europe and Western Asia. Tbilisi is the capital and largest city, home to roughly a quarter of the population. Students reach Georgia from all over the globe particularly Indians. MBBS in Georgia is offered as a six year course and its degree is recognized by most medical bodies in the world as the study is in American education pattern with good patient exposure and practical knowledge, University infrastructure, climatic conditions and affordable tuition fee play key role in opting MBBS in Georgia.</p>\r\n', '9cd94b37deff327a79c729b45952ce59.png', '946ccc91dd2f8af5375cde78d184e699.png', '<p>Georgia&#39;s climate is affected by temperate humid influences from the west and continental influences from the east. The Greater Caucasus range moderates local climate by serving as a barrier against cold air from the north. Warm, moist air from the Black Sea moves easily into the coastal lowlands from the west.The plains of eastern Georgia are shielded from the influence of the Black Sea by mountains that provide a more continental climate.At higher elevations, precipitation is sometimes twice as heavy as in the eastern plains.In the west, the climate is subtropical.</p>\r\n', 'georgia');

-- --------------------------------------------------------

--
-- Table structure for table `our_services`
--

CREATE TABLE `our_services` (
  `id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `our_services`
--

INSERT INTO `our_services` (`id`, `title`, `image`) VALUES
(1, 'Holiday Packages', '942410a251ae87c1642e4fb542a29655.jpg'),
(2, 'Ticket Booking (Flight, Cruise, Train)', '941c1a3a27353a614b17e616cdfb0ba8.jpg'),
(3, 'Visas', '88f7e45972d3e9cfb96312dace0c745f.jpg'),
(4, 'Forex', 'e43096a6768e01d0e1341cd2e3c0a970.jpg'),
(5, 'Insurance', '57c2ebde9f858d46ffd5db8e6f48cc81.jpg'),
(6, 'Hotel Booking', 'b9ef8d17dbf0492f172d7841f66ce2f9.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `piligrime_packages`
--

CREATE TABLE `piligrime_packages` (
  `id` int(11) NOT NULL,
  `package_name` varchar(60) NOT NULL,
  `package_image` varchar(155) NOT NULL COMMENT 'Image size should be width:293px;height:335px;',
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `piligrime_packages`
--

INSERT INTO `piligrime_packages` (`id`, `package_name`, `package_image`, `slug`) VALUES
(1, 'Piligrime Tours', '56a52eb426f0643ce43c66f7c3497206.jpg', 'piligrime-tours'),
(2, 'Adventure Tours', 'cc8875a93e287cfa822e9875b58d6899.jpg', 'adventure-tours'),
(3, 'Outstanding Tours', '102821cb8feffdb0a3e0a027d33d0965.jpg', 'outstanding-tours'),
(4, 'Group Tours', '3272edfea6549b03ff7274af39399cbf.jpg', 'group-tours'),
(5, 'Honeymoon Tours', '66128722655b588df1f633930ef2385c.jpg', 'honeymoon-tours'),
(6, 'Back Packing Tours', 'ea87a933bc2e27c36c830c7a22f25a47.jpg', 'back-packing-tours');

-- --------------------------------------------------------

--
-- Table structure for table `privacy_policy`
--

CREATE TABLE `privacy_policy` (
  `id` int(11) NOT NULL,
  `description` text NOT NULL,
  `file` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `privacy_policy`
--

INSERT INTO `privacy_policy` (`id`, `description`, `file`) VALUES
(1, '<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Lorem ipsum dolor sit amet consectetur adipisicing, elit. Consectetur sint eos minus nobis dolorum voluptates natus possimus vero, libero magni autem veniam, nesciunt quisquam hic, odit maxime temporibus necessitatibus adipisci.Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet sed voluptas in, quia velit blanditiis, magnam quos explicabo dignissimos. Dolor maiores expedita deserunt adipisci ab eius qui repellendus atque? Eaque. deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Lorem ipsum dolor sit amet consectetur adipisicing, elit. Consectetur sint eos minus nobis dolorum voluptates natus possimus vero, libero magni autem veniam, nesciunt quisquam hic, odit maxime temporibus necessitatibus adipisci.Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet sed voluptas in, quia velit blanditiis, magnam quos explicabo dignissimos. Dolor maiores expedita deserunt adipisci ab eius qui repellendus atque? Eaque. deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n', '1b6388fb24b7bc041e27e86ba0b548e3.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `related_events`
--

CREATE TABLE `related_events` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `event_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `related_events`
--

INSERT INTO `related_events` (`id`, `event_id`, `event_description`) VALUES
(1, 1, '<p>Lorem ipsum dolor sit amet consectur adipis eiusmod tempor.</p>\r\n'),
(2, 1, '<p>Lorem ipsum dolor sit amet consectur adipis eiusmod tempor.</p>\r\n'),
(3, 2, '<p>Lorem ipsum dolor sit amet consectur adipis eiusmod tempor.</p>\r\n'),
(4, 2, '<p>Lorem ipsum dolor sit amet consectur adipis eiusmod tempor.</p>\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `service_name` varchar(155) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `service_name`, `description`, `image`) VALUES
(1, 'University guidance', '<p>we guide students to best universities according to their financial status.</p>', 'e213393de76f249e0b51094d233f7ad5.png'),
(2, 'Visa', '<p>right from the moment of registration visa processing is took care to be smoothly transitioned.</p>', 'c2894c94fa8eb1163af8bfc198a99f30.png'),
(3, 'Briefing', '<p>This session make sure that students are aware of everything about the country they are travelling</p>', '960b8663161b859497a76b123a1488e3.png'),
(4, 'Travel', '<p>Nothing to do, students have to just sit back and relax.</p>', '656904df523d46817d21dadbb732bfe7.png'),
(5, 'Accompanying', '<p>with every student batch we accompany along with them to the university.</p>', 'bbecb37dea49a77d7a100b9a20f10adc.png');

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(11) NOT NULL,
  `site_name` varchar(100) DEFAULT NULL,
  `logo` varchar(100) NOT NULL COMMENT '<font color="red">Note:</font> Upload Height: 160px; Width: 184px',
  `favicon` varchar(100) NOT NULL COMMENT '<font color="red">Note:</font> Upload Height: 160px; Width: 184px',
  `contact_number` varchar(100) NOT NULL,
  `contact_email` varchar(60) DEFAULT NULL,
  `backpack_email` varchar(60) NOT NULL,
  `head_office` varchar(200) NOT NULL,
  `corporate_office` varchar(200) NOT NULL,
  `address` text,
  `about_site` text NOT NULL,
  `google_analytics` varchar(300) DEFAULT NULL,
  `seo_title` text,
  `seo_keywords` text,
  `seo_description` text,
  `created_at` varchar(25) NOT NULL,
  `updated_at` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `site_name`, `logo`, `favicon`, `contact_number`, `contact_email`, `backpack_email`, `head_office`, `corporate_office`, `address`, `about_site`, `google_analytics`, `seo_title`, `seo_keywords`, `seo_description`, `created_at`, `updated_at`) VALUES
(1, 'Dottholidays', 'ca12ffbc4afa897e0a7fa46290710b1a.png', 'd193ca6f8047daf41a715c04d36319f8.png', '+91 9293111119', ' contactus@dottholidays.com', 'backpackingmemories@dottholidays.com', '<p>Hno.1-2-597/20/1to6/21, Flat 201, 2nd floor Suryalakeview,Barafbhag colony,<br />\r\nLowertankbund, Domalguda, Hyderabad</p>\r\n', '<p>Shop No.316,<br />\r\nCentral Park Tilak Road,<br />\r\nTirupathi. 517501</p>\r\n', '<p>Visakhapatnam Andhra pradesh</p>\r\n', '<p>Dottholidays</p>\r\n', '', 'Dottholidays', 'Dottholidays', 'Dottholidays', '', '1649054668');

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` int(11) NOT NULL,
  `facebook` varchar(100) DEFAULT NULL,
  `twitter` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `facebook`, `twitter`, `instagram`) VALUES
(1, 'https://www.facebook.com/DOTT-Holidays-103669474914921', 'https://twitter.com/Dott_Holidays', 'https://www.instagram.com/dottholidays/');

-- --------------------------------------------------------

--
-- Table structure for table `terms_conditions`
--

CREATE TABLE `terms_conditions` (
  `id` int(11) NOT NULL,
  `description` text NOT NULL,
  `file` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `terms_conditions`
--

INSERT INTO `terms_conditions` (`id`, `description`, `file`) VALUES
(1, '<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Lorem ipsum dolor sit amet consectetur adipisicing, elit. Consectetur sint eos minus nobis dolorum voluptates natus possimus vero, libero magni autem veniam, nesciunt quisquam hic, odit maxime temporibus necessitatibus adipisci.Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet sed voluptas in, quia velit blanditiis, magnam quos explicabo dignissimos. Dolor maiores expedita deserunt adipisci ab eius qui repellendus atque? Eaque. deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Lorem ipsum dolor sit amet consectetur adipisicing, elit. Consectetur sint eos minus nobis dolorum voluptates natus possimus vero, libero magni autem veniam, nesciunt quisquam hic, odit maxime temporibus necessitatibus adipisci.Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa Lorem ipsum dolor sit amet, consectetur adipisicing elit. Amet sed voluptas in, quia velit blanditiis, magnam quos explicabo dignissimos. Dolor maiores expedita deserunt adipisci ab eius qui repellendus atque? Eaque. deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n\r\n<p>Lorem ipsum dolor sit amet, consectetur adipisicing, elit. Ea, ullam sit delectus, animi quasi maiores. Eveniet vitae qui quaerat id ducimus quae laborum exercitationem, delectus quibusdam architecto iste ipsa deleniti! Lorem, ipsum dolor sit amet consectetur adipisicing, elit. Voluptas perferendis voluptatibus ex minus dolor quam eveniet modi aliquam saepe, architecto. Tenetur consequatur dolorum quisquam, neque veniam magni eveniet, hic labore.</p>\r\n', '76fd2186d36e5e5cb635930908c981b3.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(155) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `description`, `image`, `created_at`) VALUES
(1, 'Leela Krishna Kamisetty', '<p>Hi, we selected this destination Maldives location for our 10th-anniversary vacation. Generally, people thought that this location is for a honeymoon couple and we are here with our kids. We have enjoyed it a lot and it is the perfect location to relax, rejuvenate, enjoy your private time, you can take out the busy schedule &amp; spend quality time with your family. During this covid situation here they followed covid 19 protocols, very hygiene, cool, no more rush and super clean. &nbsp;In this process, Dott Holidays helped us a lot they made our entire travel very smooth going and easy. I highly recommend them for any of your future vacation plans.</p>\r\n', 'a6d4d3e809c735ae7db07791b503f064.png', '1649054668'),
(2, 'Leela Krishna Kamisetty', '<p>Hi, we selected this destination Maldives location for our 10th-anniversary vacation. Generally, people thought that this location is for a honeymoon couple and we are here with our kids. We have enjoyed it a lot and it is the perfect location to relax, rejuvenate, enjoy your private time, you can take out the busy schedule &amp; spend quality time with your family. During this covid situation here they followed covid 19 protocols, very hygiene, cool, no more rush and super clean. &nbsp;In this process, Dott Holidays helped us a lot they made our entire travel very smooth going and easy. I highly recommend them for any of your future vacation plans.</p>\r\n', '5c4ae1cf0b35e5fee7988272c1e52890.png', '1649054668'),
(3, 'Leela Krishna Kamisetty', '<p>Hi, we selected this destination Maldives location for our 10th-anniversary vacation. Generally, people thought that this location is for a honeymoon couple and we are here with our kids. We have enjoyed it a lot and it is the perfect location to relax, rejuvenate, enjoy your private time, you can take out the busy schedule &amp; spend quality time with your family. During this covid situation here they followed covid 19 protocols, very hygiene, cool, no more rush and super clean. &nbsp;In this process, Dott Holidays helped us a lot they made our entire travel very smooth going and easy. I highly recommend them for any of your future vacation plans.</p>\r\n', 'a4bc4099b9565d59cc0fdfc5bf526008.png', '1649054668');

-- --------------------------------------------------------

--
-- Table structure for table `tourpackage_images`
--

CREATE TABLE `tourpackage_images` (
  `id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `display_order` varchar(40) NOT NULL,
  `tour_image` varchar(155) NOT NULL,
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tourpackage_images`
--

INSERT INTO `tourpackage_images` (`id`, `tour_id`, `display_order`, `tour_image`, `slug`) VALUES
(5, 1, '4', 'albania-flag.png', 'gaya'),
(6, 1, '7', 's1-min.jpg', 'gaya'),
(13, 12, '1', 'eiffel_11zon.jpg', 'explore-europe'),
(14, 12, '2', 'lucerne_11zon1.jpg', 'explore-europe'),
(15, 13, '1', 'alleppey_Dott.jpg', 'the-paradise-of-south'),
(16, 15, '1', 'thailand_temple_@_Dott_Holidays.jpg', 'amazing-thailand'),
(17, 15, '2', 'bangkok_beach_@_Dott_Holidays.jpg', 'amazing-thailand'),
(18, 15, '3', 'Pattaya_Dott_Holidays.jpg', 'amazing-thailand'),
(19, 9, '2', 'Tirupati1.jpg', 'spiritual-tirupati'),
(20, 9, '1', 'TIRUMALA_TEMPLE_Dott_Holidays.jpg', 'spiritual-tirupati'),
(21, 17, '2', 'Munnar_@_Dott_Holidays1.jpg', 'stunning-kerala--kanya-kumari'),
(22, 17, '1', 'Cochin_@_Dott_Holidays.jpg', 'stunning-kerala--kanya-kumari'),
(23, 17, '3', 'Alleppey_@_Dott_Holidays.jpg', 'stunning-kerala--kanya-kumari'),
(24, 17, '4', 'Kovalam_@_Dott_Holidays.jpg', 'stunning-kerala--kanya-kumari'),
(25, 17, '5', 'Kanyakumari_@_Dott_Holidays.jpg', 'stunning-kerala--kanya-kumari'),
(26, 18, '1', 'Cochin_@_Dott_Holidays1.jpg', 'cochin--munnar'),
(27, 18, '2', 'Munnar_@_Dott_Holidays2.jpg', 'cochin--munnar'),
(28, 19, '1', 'Munnar_@_Dott_Holidays3.jpg', 'cochin-munnar--alleppey'),
(29, 19, '2', 'Cochin_@_Dott_Holidays2.jpg', 'cochin-munnar--alleppey'),
(30, 19, '3', 'Alleppey_@_Dott_Holidays1.jpg', 'cochin-munnar--alleppey'),
(31, 10, '1', 'Munnar_@_Dott_Holidays4.jpg', 'munnar-thekkady--alleppey'),
(32, 10, '2', 'Alleppey_@_Dott_Holidays2.jpg', 'munnar-thekkady--alleppey'),
(33, 9, '3', 'Tirumala_Gallery_Dott_Holidays.jpg', 'spiritual-tirupati'),
(34, 9, '4', 'Tirupati_1.jpg', 'spiritual-tirupati');

-- --------------------------------------------------------

--
-- Table structure for table `tour_packages`
--

CREATE TABLE `tour_packages` (
  `id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL,
  `package_category` int(11) DEFAULT NULL,
  `is_package_suggestable` enum('Yes','No') DEFAULT NULL,
  `national_holiday` int(11) DEFAULT NULL,
  `is_national_suggestable` enum('Yes','No') DEFAULT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be width:374px;Height:262px;',
  `banner_view_image` varchar(155) NOT NULL COMMENT 'Image size should be:width:1920px;height:600px;',
  `title` varchar(60) NOT NULL,
  `slot` varchar(40) NOT NULL,
  `type` enum('All','Individual tours','Group tours','Mice') NOT NULL,
  `is_upcoming_tour` enum('Yes','No') NOT NULL,
  `upcoming_tour_image` varchar(155) DEFAULT NULL COMMENT 'Image size should be:387px;height:536px;',
  `overview` text NOT NULL,
  `highlights` text NOT NULL,
  `inclusions` text NOT NULL,
  `exclusions` text NOT NULL,
  `imp_points` text NOT NULL,
  `price` varchar(60) DEFAULT NULL COMMENT 'Price is optional',
  `file` varchar(80) DEFAULT NULL,
  `city_name` varchar(60) NOT NULL,
  `slug` varchar(60) NOT NULL,
  `zone_slug` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tour_packages`
--

INSERT INTO `tour_packages` (`id`, `location_id`, `package_category`, `is_package_suggestable`, `national_holiday`, `is_national_suggestable`, `image`, `banner_view_image`, `title`, `slot`, `type`, `is_upcoming_tour`, `upcoming_tour_image`, `overview`, `highlights`, `inclusions`, `exclusions`, `imp_points`, `price`, `file`, `city_name`, `slug`, `zone_slug`) VALUES
(9, 34, 1, 'Yes', 1, 'Yes', 'd1c95394a7886b389045ac337a73e28a.jpg', '308263f80d461db5a940066bee657d9b.jpg', 'Spiritual Tirupati', '2N 3D', 'Individual tours', 'Yes', 'cb3983710267776a59fa5123565228b1.jpg', '<p>Tirupathi- Best Heritage City of Andhra Pradesh</p>\r\n\r\n<p>Tirumala Temple, Annavaram Temple, Kanaka Durga Temple, Shahi Jamia Masjid, Gundala Matha Shrine, and Amaravati are all renowned pilgrim destinations in Andhra Pradesh. In the summer, hill stations like Araku Valley, Horsley Hills, Lambasingi, and Maredumilli are popular tourist attractions. Many beaches can be found along Andhra Pradesh&#39;s second-longest coastal line, including R.K Beach, Rushikonda Beach, Mypadu Beach, and Baptla Beach. With its rich foliage, rice fields, and coconut trees, Konaseema is also known for its natural beauty. Bird watchers flock to Pulicat and Kolleru Lake to see migratory birds.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>AP (B, L, D) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'andhra-pradesh', 'spiritual-tirupati', 'National'),
(10, 36, 5, 'Yes', 1, 'Yes', '90837e740714f1c5c711b919c1c40783.jpg', '83e256278cf9dee38d20d012878704e2.jpg', 'Munnar, Thekkady & Alleppey', '4N 5D', 'Individual tours', 'No', 'b5a56637ae3b943087a865a09331c584.jpg', '<p>Explore Munnar, a famous honeymoon destination and called South India&#39;s Kashmir, Periyar National Park in Thekkady and also Venice of the East, Alleppey for its beautiful canals, backwaters and beaches.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s own land and for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors. Periyar National Park a home to a variety of species and is surrounded by lush green woods.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'kerala', 'munnar-thekkady--alleppey', 'National'),
(12, 81, 4, 'Yes', NULL, NULL, 'fce50a9a7b42772c39c1e12fa9ca184e.jpg', '16b2404fbb743443f1ede085816f594b.jpg', 'Explore Europe', '12N 13D', 'Group tours', 'Yes', '9fb1003c7c28df9b0c563d9d0909d3e1.jpg', '<p>Come and fall in love with this awesome EUROPE..</p>\r\n\r\n<p>Europe is the second smallest continent in size but the third largest in population. The European continent houses land area of 50 countries. ... Of the European countries, 27 nations belong to the European Union (EU) which is a political and economic union.</p>\r\n', '<ul>\r\n	<li>FRANCE : GUIDED CITY TOUR, EIFFEL 3<sup>rd</sup> LEVEL(SUBJECT TO AVAILABILITY), SEINE RIVER CRUISE,</li>\r\n</ul>\r\n\r\n<p style=\"margin-left:.5in\">DISNEYLAND (OPTIONAL)</p>\r\n\r\n<ul>\r\n	<li>BELGIUM: ORIENTATION TOUR OF BRUSSELS, ATOMIUM PHOTOSHOP</li>\r\n</ul>\r\n\r\n<ul>\r\n	<li>NETHERLANDS : MADURADAM, CANAL CRUSIE</li>\r\n	<li>GERMANY: COLOGNE CATHEDRAL, LAKE TITSEE, CUCKOO CLOCKS OUTLET, BLOCK FOREST REGION</li>\r\n</ul>\r\n\r\n<ul>\r\n	<li>SWITZERLAND: MT TITLIS, LUCERNE/ZURICH ORIENTATION TOUR.RHINE FALLS BOAT RIDE, JUNGFRAUJOCH(OPTIONAL)</li>\r\n	<li>AUSTRIA: SWAROVSKI CRYSTAL MUSEUM, INNSBRUCK ORIENTATION TOUR</li>\r\n</ul>\r\n\r\n<ul>\r\n	<li>ITLAY: VENICE GUIDED CITY TOUR WITH GONDOLA RIDE, FLORANCE GUIDED WALKING TOUR, PISA</li>\r\n</ul>\r\n\r\n<p style=\"margin-left:.5in\">PHOTO STOP</p>\r\n\r\n<ul>\r\n	<li>ROME: GUIDED CITY TOUR.</li>\r\n	<li>VATICAN: CITY VISIT</li>\r\n</ul>\r\n', '<ol>\r\n	<li>4 Star or Similar Category Accommodation as per the itinerary</li>\r\n	<li>Round trip Airfare by Economy class</li>\r\n	<li>Overseas Health/Medical Insurance</li>\r\n	<li>VISA fee &amp; processing charges.</li>\r\n	<li>Daily Veg, Jain &amp; Non-Veg Meals all Days as per the itinerary</li>\r\n	<li>Guide as per the itinerary.</li>\r\n	<li>Entrances as per the itinerary</li>\r\n	<li>Private Vehicle with English Speaking Driver Throughout the Journey as per Itinerary</li>\r\n</ol>\r\n\r\n<p>(NOTE: DRIVER WILL ONLY DRIVE THE VEHICLE AS PER ITINERARY, HE WILL NOT ACT AS A GUIDE OR TOUR MANAGER)</p>\r\n', '<ol>\r\n	<li>Overseas Health/Medical Insurance above 50k Euros</li>\r\n	<li>RT-PCR or any test recommended by the destination country and/or home country</li>\r\n	<li>GST &amp; TCS of 5% payable to Govt of India</li>\r\n	<li>A Security deposit if any at hotels</li>\r\n	<li>Early check-in and late check-out at hotels</li>\r\n	<li>Driver Tips of EUR 3 Per Person Per Day</li>\r\n	<li>Meals other than specified in the itinerary.</li>\r\n	<li>Video and Camera Permits, Entrance Fees to attractions</li>\r\n	<li>Porterage, tips, telephone calls, laundry, Insurance</li>\r\n	<li>Any item of personal nature such as Laundry, tips, shopping, telephone bills, etc.</li>\r\n	<li>Any other item not mentioned in the &ldquo;Holiday Price Includes &ldquo;head</li>\r\n</ol>\r\n', '<ol>\r\n	<li>The above price is based on a minimum of 40 adults travelling together.</li>\r\n	<li>The above price is not valid for travel during the black-out period, trade fair period, and special events.</li>\r\n	<li>EUC Driving regulation/ Law for drivers: Working Hours: Maximum 11 Hours/day. Driving Hours: maximum 9 hours/day. (Every 4 hours and a half must rest min 45 min). Everyday sleeping period: Minimum 11 hours before starting another day</li>\r\n	<li>There is no refund for any non-utilization of any services.</li>\r\n	<li>Allclientsshouldhaveoverseastravelinsurancefortheentiretraveldurationoftheirholiday. Please check the details with our travel consultant.</li>\r\n	<li>Shouldtheperiodoftravel, the number of participants, the type of accommodation, the type of transport, or the duration of the trip, change the quote will be revised accordingly.</li>\r\n</ol>\r\n\r\n<p>Request for early hotel check-in or late check-out is to the discretion of the hotel unless pre-booked and</p>\r\n', '2,09,999/-', 'ESCORTED GROUP TOUR OF EUROPE FOR 13DAYS.docx', 'france', 'explore-europe', 'International'),
(13, 36, 3, 'No', 1, 'Yes', '291489be77cdb6c964c050fe44e1cd01.jpg', '5d507cde4464bb9bf7879897071d79c5.jpg', 'The Paradise Of South', '5N 6D', 'Individual tours', 'Yes', '0aedf1adc1e56d11c6e4cd27d75f7ad9.jpg', '<p>Kerala is an enchantingly beautiful, emerald green area bordered on one side by the Western Ghats and the other by the Arabian Sea, and studded with rivers, lagoons, backwaters, and lush flora.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s land for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known and are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors. Periyar National Park a home to a variety of species and is surrounded by lush green woods.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', '8f8048006aecd3194de4b20bb4b472ea.pdf', 'kerala', 'the-paradise-of-south', 'National'),
(15, 27, 4, 'Yes', NULL, NULL, 'e8aa68b2c7de34f3fb0a999c25dad2d6.jpg', '8f1ae22012be6fa318aa9e106254a2b4.jpg', 'Amazing Thailand ', '4N 5D', 'Group tours', 'Yes', '3875244dc37ed16bddb93ee6e2a1ef70.jpg', '<p>Close your eyes and picture the experience of your dreams. Relaxation, adventure, culture or romance, you can bring it to life in Thailand.</p>\r\n\r\n<p>Thailand- A French scholar referred to Thai as a &#39;free man&quot;. Be a freeman from your responsibilities by vising Thailand for tourism. Thailand attracts tourists with its historical, and cultural insights and natural islands. Phuket, Krabi and Phi Phi islands are the most tourist destinations in southern Thailand. Many ancient Buddhist temples in Bangkok attract tourists with their architecture and culture. Bangkok and Pattaya city is the best economic tourist destinations.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Over-seas Medi-claim Insurance</p>\r\n\r\n<p>All must sightseeing</p>\r\n\r\n<p>Meals as per the itinerary</p>\r\n\r\n<p>Return airport transfers by speed boat transfers (PVT Transfers)</p>\r\n\r\n<p>No hidden charges</p>\r\n\r\n<p>Gallary</p>\r\n', '<p>City Tour with Entry-level fees (which are mentioned in Itinerary)</p>\r\n\r\n<p>2 Nights&#39; accommodation in Pattaya</p>\r\n\r\n<p>2 Night accommodation in Bangkok</p>\r\n\r\n<p>Sri Racha tiger entry with breakfast</p>\r\n\r\n<p>Alcazar show</p>\r\n\r\n<p>Coral island tour</p>\r\n\r\n<p>Half-day city tour and temple tour</p>\r\n\r\n<p>Safari world with the marine park in Bangkok</p>\r\n\r\n<p>2 Lunch and 2 Dinner at pty</p>\r\n\r\n<p>2 Lunch and 2 dinners at bkk</p>\r\n\r\n<p>All transfers and sightseeing</p>\r\n\r\n<p>Boarding from Chennai</p>\r\n\r\n<p>Tour representative</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Individual activities (Telephones, laundry, Beverages, Drinking water and Etc,.)</p>\r\n\r\n<p>What does not includes in Itinerary.</p>\r\n\r\n<p>GST 05%</p>\r\n', '<p>We reserve the right to amend, alter, vary or withdraw any particular departure, or excursion advertised. For the convenience of our passengers, we will sometimes amend the itinerary. However, all the services will remain the same</p>\r\n\r\n<p>There are no refunds for any services i.e. meals, sightseeing etc. not utilized on your tour</p>\r\n\r\n<p>Tours operated are subject to RBI/GOI regulations. Part of the tour cost will be paid in USD out of your BTQ at the prevailing rate of exchange.</p>\r\n', '', 'amazing_thailand_4N_5D_group_dott_holidays.pdf', 'thailand', 'amazing-thailand', 'International'),
(16, 34, 1, 'Yes', 1, 'No', 'f11c86f6b1b190de314e93ba10bcdadb.jpg', 'd776cb4691b402b22ee3b50536d5e998.jpg', 'Tirupathi, Kanipakam & Golden Temple', '3N 4D', 'Individual tours', 'No', 'b96dcb73591931f9198d1642e24fbaef.jpg', '<p>Tirupathi- Best Heritage City of Andhra Pradesh</p>\r\n\r\n<p>Tirumala Temple, Annavaram Temple, Kanaka Durga Temple, Shahi Jamia Masjid, Gundala Matha Shrine, and Amaravati are all renowned pilgrim destinations in Andhra Pradesh. In the summer, hill stations like Araku Valley, Horsley Hills, Lambasingi, and Maredumilli are popular tourist attractions. Many beaches can be found along Andhra Pradesh&#39;s second-longest coastal line, including R.K Beach, Rushikonda Beach, Mypadu Beach, and Baptla Beach. With its rich foliage, rice fields, and coconut trees, Konaseema is also known for its natural beauty. Bird watchers flock to Pulicat and Kolleru Lake to see migratory birds.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>AP (B, L, D) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'andhra-pradesh', 'tirupathi-kanipakam--golden-temple', 'National'),
(17, 36, 3, 'Yes', 1, 'Yes', '062b56ef91d3d662ac9c6e412f40c35c.jpg', '3988553e187a8889049b0d16303aa692.jpg', 'Stunning Kerala & Kanya Kumari', '7N 8D', 'Individual tours', 'Yes', 'e674666025fc90fcee7025625322690b.jpg', '<p>Kerala is an enchantingly beautiful, emerald green area bordered on one side by the Western Ghats and the other by the Arabian Sea, and studded with rivers, lagoons, backwaters, and lush flora.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s land for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known and are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors. Periyar National Park a home to a variety of species and is surrounded by lush green woods.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'kerala', 'stunning-kerala--kanya-kumari', 'National'),
(18, 36, 3, 'Yes', 1, 'No', '070c0bde12c9daaeee43156871f5754c.jpg', '2ae2561d717c9c98e2d3c8a735eedb55.jpg', 'Cochin & Munnar', '3N 4D', 'Individual tours', 'No', NULL, '<p>Explore Cochin, the Queen of the Arabian Sea, and Munnar, a famous honeymoon destination called South India&#39;s Kashmir.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s own land for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known and are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'kerala', 'cochin--munnar', 'National'),
(19, 36, 3, 'Yes', 1, 'Yes', '475661be2d5ed745383f98b5ca3d38a4.jpg', '2d38ed85cbc9f5d75a810b9ace352007.jpg', 'Cochin, Munnar & Alleppey', '4N 5D', 'Individual tours', 'No', NULL, '<p>Explore Cochin, the Queen of the Arabian Sea, and Munnar, a famous honeymoon destination called South India&#39;s Kashmir and also Venice of the East, Alleppey is known for its beautiful canals, backwaters and beaches.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s own land for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known and are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors.</p>\r\n\r\n<p>&nbsp;</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'kerala', 'cochin-munnar--alleppey', 'National'),
(20, 36, 5, 'Yes', 1, 'No', '56b43448c9046b924c894a1bc5ab27b8.jpg', 'a0bbebe541ea66fb7f52b67486a133ae.jpg', 'Outstanding Kerala', '6N 7D', 'Individual tours', 'No', NULL, '<p>Kerala is an enchantingly beautiful, emerald green area bordered on one side by the Western Ghats and the other by the Arabian Sea, and studded with rivers, lagoons, backwaters, and lush flora.</p>\r\n\r\n<p>Kerala is regarded as God&#39;s land for its ecotourism ventures and picturesque backwaters. Kerala&#39;s beaches, backwaters at Alleppey and Kollam, mountain ranges, and animal reserves are well-known and are packed with tourists. Beaches at Kovalam, Muzhappilangad, Bekal, and Kappad are among the state&#39;s most popular beach destinations. Around Kollam&#39;s Ashtamudi Lake, backwater tourism and lake resorts are famous. Lovely hill stations and resorts are situated at Munnar, Wayanad, Nelliampathy, Vagamon, and Ponmudi. Medical tourism is quite popular in the state, and it is attracting many visitors. Periyar National Park a home to a variety of species and is surrounded by lush green woods.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'kerala', 'outstanding-kerala', 'National'),
(21, 39, 6, 'Yes', 4, 'Yes', 'a5fc1348df09f200430701aaba27c38e.jpg', '43fdff6227feaf0b6cffd8a1db6d753c.jpg', 'A Glimpse Of Goa', '3N 4D', 'Individual tours', 'Yes', 'b456debc261df5488366a471a73b74ef.jpg', '<p>Goa- With its crystal clear beaches, picturesque coastlines, churches and shopping attracts a lot of tourists and is a popular destination for weddings, family trips and bachelor parties and mice tours.</p>\r\n\r\n<p>Goa is a holiday destination for many foreigners and locals. Each beach here in Goa has its own charm and religious places like churches and temples grab tourists&rsquo; attention. Shigmostav, Feast of Saint Xavier, Goa Carnival, Ganesh Chaturthi, Christmas, Sunburn Festival, Goa Cashew &amp; Coconut fest and many more popular events takes place throughout the year.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Water sports are among Goa&#39;s most popular tourist attractions. Jet skiing, parasailing, banana boat ride, water scooter rides and many other activities are available at beaches like Baga and Calangute. Cruises, Bungee Jumping, DJ events, Casinos, and Nightlife at Pubs attract the youth in Goa.</p>\r\n', '<p>3* Accommodation</p>\r\n\r\n<p>3 Breakfasts &amp; 3 Dinners</p>\r\n\r\n<p>North &amp; South Goa Sightseeing</p>\r\n', '<p>3*Accommodation on a DBL sharing basis</p>\r\n\r\n<p>MAP Plan(Breakfast and Dinner)@Hotels</p>\r\n\r\n<p>Transportation by PVT basis(point to point)</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Lunch</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Any Personal Activities</p>\r\n\r\n<p>Any Kind of Travel Insurance</p>\r\n\r\n<p>What is not Included is Extra</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'goa', 'a-glimpse-of-goa', 'National'),
(22, 40, 1, 'Yes', 4, 'Yes', 'de6f2aca8ab71985e4f12d30c565ddcf.jpg', 'e4e475015c2ca483bc91d516982356ab.jpg', '4 Jyothirlingas & 5 Dwarakalu', '10N 11D', 'Group tours', 'No', NULL, '<p>The term jyotirlinga refers to Lord Shiva&#39;s radiant signals. There are 12 jyotirlingas throughout India, and this journey will focus on a few of them.</p>\r\n\r\n<p>Gujarat is regarded as one of the country&#39;s safest states. UNESCO sites, religious sites, animal reserves including Asiatic lions, Jyotirlinga, Char Dham Temples, museums, the huge white desert Rann of Kutch, Statue of Unity, and Gandhian heritage monuments are among the attractions to visit in Gujarat. On your first visit, the richness of history, tradition, and culture will surprise you. Gujarat has become one of India&#39;s most popular tourist destinations with its colourful festivals, rich heritage, and exquisite cuisine</p>\r\n\r\n<p><span style=\"color:#FF8C00\"><strong>Cities Covered:</strong></span></p>\r\n', '<p>3* Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>Tour Manager</p>\r\n', '<p>3* Standard Accommodation on Double Sharing Basis.</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>All Veg Meals</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>Train Tickets (3AC), Subject To Availability</p>\r\n\r\n<p>Tour Manager</p>\r\n', '<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n\r\n<p>Local Tour Guide</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'gujarath', '4-jyothirlingas--5-dwarakalu', 'National'),
(23, 42, 3, 'Yes', 4, 'Yes', '7f3d093bfc1039e25bcf8ab63387482e.jpg', '56472746ee91aa56adbd61b2ace13ba9.jpg', 'Amazing Delhi, Agra & Jaipur', '5N 6D', 'Individual tours', 'No', NULL, '<p>Explore UNESCO historical sites in Delhi, the splendour of Mughal architecture in Agra and Jaipur, as well as Rajasthan&#39;s most glorious city.</p>\r\n\r\n<p>DELHI-Delhi is both an Indian union territory and a metropolis, comprising two distinct worlds: New Delhi and Old Delhi. Delhi has a diverse range of tourist attractions, including monuments, museums, temples, and modern-day marketplaces. Exploring the city is like visiting a miniature India, with Delhi Tourism reflecting India&#39;s rich culture.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>AGRA - Agra is a renowned tourist destination in Uttar Pradesh since it is home to the Taj Mahal, one of the world&#39;s seven wonders. Two other UNESCO World Heritage Sites, Agra Fort and Fatehpur Sikri, provide a glimpse into the Mughal empire&#39;s architectural history and legacy.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Rajasthan is India&#39;s largest state by area and is renowned as the &quot;Land of Kings.&quot; UNESCO has designated Rajasthan as a world heritage site for its forts and palaces. Historical palaces and forts in Jaipur, the Thar desert, Mount Abu, wildlife reserves, and mediaeval religious temples are all famous tourist attractions. Many events and festivals are organised by the tourism agency all across the state.</p>\r\n\r\n<p>&nbsp;</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'rajasthan', 'amazing-delhi-agra--jaipur', 'National'),
(24, 20, 3, 'Yes', 2, 'Yes', 'a51b25b8d86b0b082aa2876560e0d717.jpg', '77dddfee93b1c359d3f9d0286b7cc697.jpg', 'Astonishing Uttarakhand', '5N 6D', 'Individual tours', 'No', NULL, '<p>Admire the natural splendor of Nainital, a lovely Himalayan lake town and tiger habitat. Jim Corbett.</p>\r\n\r\n<p>Nainital, also known as India&#39;s lake district, welcomes visitors and offers a variety of water sports on freshwater lakes. The Jim Corbett National Park, India&#39;s first national park, is located in Uttarakhand. Ecotourism and the first tiger conservation project are two of the city&#39;s most well-known features. Uttarakhand is known for many Hindu pilgrimage sites. As a result, religious tourism accounts for a significant component of the state&#39;s tourism. The Char Dham Yatra, which translates to &quot;journey to four centres,&quot; begins in Yamunotri and travels through Gangotri, Kedarnath, and Badrinath to conclude their pilgrimage. Aside from Chardham, travellers go to Panch Kedar (God Shiva&#39;s five holy temples) and Panch Prayag (five sacred river confluences). The Haridwar Kumbh Mela (fair) occurs every 12 years and is a prominent tourist destination in the state during January and February.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttarakhnad', 'astonishing-uttarakhand', 'National'),
(25, 15, 1, 'Yes', 2, 'No', 'b2ecc807615e3eef823891a8872fbee6.jpg', '2a141c4ad961818e4f23ffd4a126f546.jpg', 'Best Of Himachal Pradesh, Agra & Delhi', '7N 8D', 'Individual tours', 'No', NULL, '<p>Explore the magnificence of Himachal Pradesh&#39;s natural beauty as well as Agra&#39;s Mughal architecture and Delhi&#39;s UNESCO heritage monuments.</p>\r\n\r\n<p>Himachal Pradesh is noted for its dramatic scenery, many peaks, flowing rivers, and pristine natural beauty. This mountainous state has a section of the Himalayas that attracts both domestic and international tourists. Nature lovers, honeymooners, adventurers, history enthusiasts, and spiritual searchers can find everything to enjoy in Himachal Pradesh tourism. Popular hill station locations include Shimla, Manali, Dharamshala, Kullu, Dalhousie, Kufri, Chamba, and many more. Ice skating in Shimla, skiing in Manali, paragliding in Bir Billing and Solang Valley, rafting in Kullu, trekking, boating, and horseback riding are all popular sports in this snow-capped state. Hindu pilgrims flock to Naina Devi Temple, Jwala Ki Temple, and other shrines. The toy train journey between Kalka and Shimla provides travellers with a memorable experience and is regarded as India&#39;s most scenic train journey. Many people come here in the winter to experience the snow-covered hill stations as well as winter sports activities.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'himachal-pradesh', 'best-of-himachal-pradesh-agra--delhi', 'National');
INSERT INTO `tour_packages` (`id`, `location_id`, `package_category`, `is_package_suggestable`, `national_holiday`, `is_national_suggestable`, `image`, `banner_view_image`, `title`, `slot`, `type`, `is_upcoming_tour`, `upcoming_tour_image`, `overview`, `highlights`, `inclusions`, `exclusions`, `imp_points`, `price`, `file`, `city_name`, `slug`, `zone_slug`) VALUES
(26, 16, 3, 'Yes', 2, 'No', '3c06a05f0932e91e564aabe3ce5f70b1.jpg', '6e99d96698486977e536ba922c29f375.jpg', 'Best Of Jammu & Kashmir', '5N 6D', 'Individual tours', 'No', NULL, '<p>Jammu &amp; Kashmir is known to be a picturesque scenery tourist destination in India. If you want to see the blooming tulips, and meadows in mountains, March to October is the best time to visit Jammu &amp; Kashmir. Winter in Kashmir attracts snow lovers with snow-capped mountains, mesmerizing view of frozen Dal Lake, skiing and cable car rides. It has its charm to fascinate tourists with the only floating market in India, unique handcrafts, boathouses and many more. Amarnath cave temple and Vaishno Devi temple are the most visited pilgrimage places in Kashmir.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'jammu-and-kashmir', 'best-of-jammu--kashmir', 'National'),
(27, 42, 4, 'Yes', 4, 'No', '2c0bcb8cc91e106f4d7dfd16934fd251.jpg', '73edbc5e9a924a14f51b924983485d25.jpg', 'Best Of Rajasthan', '10N 11D', 'Group tours', 'No', NULL, '<p>Rajasthan is a state rich in cultural legacy as well as natural beauty.</p>\r\n\r\n<p>Rajasthan is India&#39;s largest state by area and is renowned as the &quot;Land of Kings.&quot; UNESCO has designated Rajasthan as a world heritage site for its forts and palaces. Historical palaces and forts in Jaipur, the Thar desert, Mount Abu, wildlife reserves, and mediaeval religious temples are all famous tourist attractions. Many events and festivals are organised by the tourism agency all across the state.</p>\r\n', '<p style=\"margin-left:22.5pt\">Star Accommodation</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Travel Insurance</p>\r\n\r\n<p style=\"margin-left:22.5pt\">AP (B, L, D) / MAP (B, L or D) Plan</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Tour Manager</p>\r\n', '<p style=\"margin-left:22.5pt\">Star Accommodation as per package</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Transportation by AC Vehicle</p>\r\n\r\n<p style=\"margin-left:22.5pt\">AP plan as per package</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Toll parking, Driver Batta, Interstate taxes included</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Travel Insurance</p>\r\n', '<p style=\"margin-left:22.5pt\">Flight / Train Tickets</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Entry Tickets / Adventure Activities</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Personal Expenses</p>\r\n\r\n<p style=\"margin-left:22.5pt\">5% GST</p>\r\n', '<p style=\"margin-left:22.5pt\">The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">There are no refunds for any services that are not used.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p style=\"margin-left:22.5pt\">If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p style=\"margin-left:22.5pt\">We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p style=\"margin-left:22.5pt\">There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'rajasthan', 'best-of-rajasthan', 'National'),
(28, 15, 5, 'Yes', 2, 'Yes', 'b5783ec3b02b46f8990e507a7bda9557.jpg', '81ab1eb71d80ea2c294594bed3928dc1.jpg', 'Shimla, Manali & Kullu', '5N 6D', 'Individual tours', 'No', NULL, '<p>Himachal Pradesh - Land of Gods and Goddess (Dev Bhoomi)</p>\r\n\r\n<p>Himachal Pradesh is noted for its dramatic scenery, many peaks, flowing rivers, and pristine natural beauty. This mountainous state has a section of the Himalayas that attracts both domestic and international tourists. Popular hill station locations include Shimla, Manali, Dharamsala, Kullu, Dalhousie, Kufri, Chamba, and many more. Ice skating in Shimla, skiing in Manali, paragliding in Bir Billing and Solang Valley, rafting in Kullu, trekking, boating, and horseback riding are all popular sports in this snow-capped state. Hindu pilgrims flock to Naina Devi Temple, Jwala Ki Temple, and other shrines. The toy train journey between Kalka and Shimla provides travellers with a memorable experience and is regarded as India&#39;s most scenic train journey. Many people come here in the winter to experience the snow-covered hill stations as well as winter sports activities.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'himachal-pradesh', 'shimla-manali--kullu', 'National'),
(29, 20, 1, 'Yes', 2, 'Yes', 'a851a4132fc96ff38f9ad17ca7687c74.jpg', '2df51a72135fe926cb3f10562da2677e.jpg', 'Chardham Yatra ', '10N 11D', 'Group tours', 'Yes', '83e7b69f346f807afe6e156c92c4cf51.jpg', '<p>Uttarakhand - Sacred Land for Those Seeking Salvation.</p>\r\n\r\n<p>Uttarakhand is known for its many Hindu pilgrimage sites. As a result, religious tourism accounts for a significant component of the state&#39;s tourism. The Char Dham Yatra, which translates to &quot;journey to four centres,&quot; begins in Yamunotri and travels through Gangotri, Kedarnath, and Badrinath to conclude their pilgrimage. Aside from Chardham, travellers go to Panch Kedar (God Shiva&#39;s five holy temples) and Panch Prayag (five sacred river confluences). The Haridwar Kumbh Mela (fair) occurs every 12 years and is a prominent tourist destination in the state during January and February. Nainital, also known as India&#39;s lake district, welcomes visitors and offers a variety of water sports on freshwater lakes. The Jim Corbett National Park, India&#39;s first national park, is located in Uttarakhand. Ecotourism and the first tiger conservation project are two of the city&#39;s most well-known features.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>AP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttarakhnad', 'chardham-yatra', 'National'),
(30, 20, 2, 'Yes', 2, 'No', 'eee620814018b962ed24a3224d4d864e.jpg', 'b45f969d48a385a2eef8b7c390511e6f.jpg', 'Charming Nainital', '4N 5D', 'Individual tours', 'No', NULL, '<p>Nainital - The Charming Himalayan Lake Town</p>\r\n\r\n<p>Nainital, also known as India&#39;s lake district, welcomes visitors and offers a variety of water sports on freshwater lakes. The Jim Corbett National Park, India&#39;s first national park, is located in Uttarakhand. Ecotourism and the first tiger conservation project are two of the city&#39;s most well-known features. Uttarakhand is known for many Hindu pilgrimage sites. As a result, religious tourism accounts for a significant component of the state&#39;s tourism. The Char Dham Yatra, which translates to &quot;journey to four centres,&quot; begins in Yamunotri and travels through Gangotri, Kedarnath, and Badrinath to conclude their pilgrimage. Aside from Chardham, travellers go to Panch Kedar (God Shiva&#39;s five holy temples) and Panch Prayag (five sacred river confluences). The Haridwar Kumbh Mela (fair) occurs every 12 years and is a prominent tourist destination in the state during January and February.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttarakhnad', 'charming-nainital', 'National'),
(31, 20, 1, 'Yes', 2, 'No', '956caaa03eb4a2418ebbb0f57000db34.jpg', 'ab0563261dd5d1b3c82c096bc0a6d7ca.jpg', 'Do Dham Yatra', '6N 7D', 'Group tours', 'No', NULL, '<p>Uttarakhand - Sacred Land for Those Seeking Salvation.</p>\r\n\r\n<p>Uttarakhand is known for its many Hindu pilgrimage sites. As a result, religious tourism accounts for a significant component of the state&#39;s tourism. The Do Dham Yatra, which translates to &quot;journey to two centres i.e Kedarnath &amp; Badrinath,&quot;. Aside from Do Dham, travellers go to Chardham Yatra, PanchKedar (God Shiva&#39;s five holy temples) and PanchPrayag (five sacred river confluences). The Haridwar Kumbh Mela (fair) occurs every 12 years and is a prominent tourist destination in the state during January and February. Nainital, also known as India&#39;s lake district, welcomes visitors and offers a variety of water sports on freshwater lakes. The Jim Corbett National Park, India&#39;s first national park, is located in Uttarakhand. Ecotourism and the first tiger conservation project are two of the city&#39;s most well-known features.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>AP(B, L, D) /MAP(B, L or D) Plan</p>\r\n\r\n<p>Tour Manager</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>AP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, Interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of 10 and above passengers travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip varies, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, early hotel check-in or late check-out requests are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttarakhnad', 'do-dham-yatra', 'National'),
(32, 16, 4, 'Yes', 2, 'No', '0c408593d9ccca5bfed2a1feca71c967.jpg', 'e4f15d2c965b4430c66d49744fa14ff9.jpg', 'Heavenly Kashmir', '5N 6D', 'Group tours', 'No', NULL, '<p>Kashmir - Paradise on Earth</p>\r\n\r\n<p>Overview Kashmir is known to be a picturesque scenery tourist destination in India. If you want to see the blooming tulips, meadows in mountains, March to October is the best time to visit Jammu &amp; Kashmir. Winter in Kashmir attracts snow lovers with snow-capped mountains, mesmerizing view of frozen Dal Lake, skiing and cable car rides. It has its charm to fascinate tourists with the only floating market in India, unique handcrafts, boathouses and many more. Amarnath cave temple and Vaishno Devi temple are the most visited pilgrimage places in Kashmir.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'jammu-and-kashmir', 'heavenly-kashmir', 'National'),
(33, 16, 5, 'Yes', 2, 'No', 'd9dd0dadcd7963d9e7fc27049ce0830b.jpg', 'b97d226ced6bccb21d17634d01e9d05d.jpg', 'Magnificent Kashmir', '4N 5D', 'Individual tours', 'No', NULL, '<p>Kashmir - The Switzerland of India</p>\r\n\r\n<p>Kashmir is known to be a picturesque scenery tourist destination in India. If you want to see the blooming tulips, meadows in mountains, March to October is the best time to visit Jammu &amp; Kashmir. Winter in Kashmir attracts snow lovers with snow-capped mountains, mesmerizing view of frozen Dal Lake, skiing and cable car rides. It has its charm to fascinate tourists with the only floating market in India, unique handcrafts, boathouses and many more. Amarnath cave temple and Vaishno Devi temple are the most visited pilgrimage places in Kashmir.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'jammu-and-kashmir', 'magnificent-kashmir', 'National'),
(34, 17, 3, 'Yes', 2, 'No', '0b3abfb87a9908187bca0939fa5f0bae.jpg', '0ea207a24661f50aeac6013a95fb3bda.jpg', 'Mesmerizing Leh', '5N 6D', 'Individual tours', 'No', NULL, '<p>Leh Ladakh &ndash; The Land of High Passes</p>\r\n\r\n<p>Ladakh is breathtakingly beautiful, with its snow-capped peaks, pure blue skies, and desolate mountains with zig-zagging rivers. It is noted for its stunning splendour as well as some of the most demanding treks. This rough mountain trail is popular with mountain bikers. Because of its Buddhist culture and tradition, Ladakh is often referred to as &quot;Little Tibet&quot;. Hemis, Alchi, Thiksey, Diskit, Likir, and many more Ladakh monasteries, as well as their annual festivals featuring a dance performance by monks, draw both residents and tourists. Many people come to Leh, the joint capital of Ladakh, to relax and rejuvenate. Leh Palace, Magnetic Hill, Pangong Lake, Tso Moriri Lake, Nubra Valley, Shanti Stupa, Kargil, Sangam Point, Jama Masjid, and Chamba Temple are popular destinations among tourists around Leh. Motorcycle &amp; Trekking lovers are becoming more aware of Ladakh&#39;s stunning and thrilling places.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'ladakh', 'mesmerizing-leh', 'National'),
(35, 42, 3, 'Yes', 4, 'Yes', '8484db16c0a124f3e4d1e6a058b1960d.jpg', '0f923a9c63e9e509a60fb0da2b251528.jpg', 'Striking Rajasthan', '6N 7D', 'Individual tours', 'Yes', 'b9b0842e2c432b7f3b422e56ab5b856d.jpg', '<h2>Rajasthan is a state with a profusion of color-coordinated cities.</h2>\r\n\r\n<p>Rajasthan is India&#39;s largest state by area and is renowned as the &quot;Land of Kings.&quot; UNESCO has designated Rajasthan as a world heritage site for its forts and palaces. Historical palaces and forts in Jaipur, the Thar desert, Mount Abu, wildlife reserves, and mediaeval religious temples are all famous tourist attractions. Many events and festivals are organised by the tourism agency all across the state.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'rajasthan', 'striking-rajasthan', 'National'),
(36, 15, 3, 'Yes', 2, 'Yes', '7944a34a26b3672b47b5cf4e7981687e.jpg', 'c562b982d49ab25b27fe2647c43629bd.jpg', 'Unforgettable Himachal Pradesh', '8N 9D', 'Individual tours', 'No', NULL, '<p>Himachal Pradesh - A Paradise for Nature Lover.</p>\r\n\r\n<p>Himachal Pradesh is noted for its dramatic scenery, many peaks, flowing rivers, and pristine natural beauty. This mountainous state has a section of the Himalayas that attracts both domestic and international tourists. Nature lovers, honeymooners, adventurers, history enthusiasts, and spiritual searchers can find everything to enjoy in Himachal Pradesh tourism. Popular hill station locations include Shimla, Manali, Dharmasala, Kullu, Dalhousie, Kufri, Chamba, and many more. Ice skating in Shimla, skiing in Manali, paragliding in Bir Billing and Solang Valley, rafting in Kullu, trekking, boating, and horseback riding are all popular sports in this snow-capped state. Hindu pilgrims flock to Naina Devi Temple, Jwala Ki Temple, and other shrines. The toy train journey between Kalka and Shimla provides travellers with a memorable experience and is regarded as India&#39;s most scenic train journey. Many people come here in the winter to experience the snow-covered hill stations as well as winter sports activities.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'himachal-pradesh', 'unforgettable-himachal-pradesh', 'National'),
(37, 20, 3, 'Yes', 2, 'Yes', '93b989a007e8352ecb150430f7c0f6a4.jpg', '7b82469dc5791d58d046519406e7a459.jpg', 'Uttarakhand Leisure Tour', '6N 7D', 'Individual tours', 'No', NULL, '<p>Uttarakhand - Sacred Land for Those Seeking Salvation.</p>\r\n\r\n<p>Uttarakhand is known for many Hindu pilgrimage sites. As a result, religious tourism accounts for a significant component of the state&#39;s tourism. The Char Dham Yatra, which translates to &quot;journey to four centres,&quot; begins in Yamunotri and travels through Gangotri, Kedarnath, and Badrinath to conclude their pilgrimage. Aside from Chardham, travellers go to Panch Kedar (God Shiva&#39;s five holy temples) and Panch Prayag (five sacred river confluences). The Haridwar Kumbh Mela (fair) occurs every 12 years and is a prominent tourist destination in the state during January and February. Nainital, also known as India&#39;s lake district, welcomes visitors and offers a variety of water sports on freshwater lakes. The Jim Corbett National Park, India&#39;s first national park, is located in Uttarakhand. Ecotourism and the first tiger conservation project are two of the city&#39;s most well-known features.</p>\r\n', '<p>Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>CP (B) / MAP (B, L or D) Plan</p>\r\n', '<p>Star Accommodation as per package</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>MAP plan as per package</p>\r\n\r\n<p>Toll parking, Driver Batta, interstate taxes included</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>Flight / Train Tickets</p>\r\n\r\n<p>Meal plan (lunch)</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttarakhnad', 'uttarakhand-leisure-tour', 'National'),
(38, 21, 1, 'Yes', 2, 'No', '68c80711974b7415b1dea08a81b449fc.png', 'ac9bbdba517736292939a55c471ca75c.png', 'Varanasi By Train', '9N 10D', 'Group tours', 'No', NULL, '<p>Varanasi - The Eternal Home Of Lord Shiva.</p>\r\n\r\n<p>Uttar Pradesh, India&#39;s most populous state, is home to a diversity of ancient sites and temples, and also a rich cultural heritage. Places in this state such as Mathura are famed for being the birthplace of Lord Krishna, Ayodhya for Lord Rama, and Sarnath for being the site of Buddha&#39;s first speech on Dharma. Agra for the Taj Mahal, Varanasi for the most sacred city, Lucknow for the state capital, Noida for the urban city, Jhansi for historical sites, and Allahabad (Praygraj) for the confluence of three rivers, Kumbha Mela festival organized once in 12 years are some of the other famous cities in the state. There are many more noteworthy places to see and enjoy during your visit to Varanasi. Gold and silver thread work, wooden toys, carpet weaving, glass bangles, perfumes, a range of handicrafts, and creative brass goods are all popular in the city.</p>\r\n', '<p>3 * Star Accommodation</p>\r\n\r\n<p>Travel Insurance</p>\r\n', '<p>3 * Star Accommodation on Double Sharing Basis.</p>\r\n\r\n<p>Transportation by AC Vehicle</p>\r\n\r\n<p>All Veg Meals</p>\r\n\r\n<p>Travel Insurance</p>\r\n\r\n<p>Train Tickets (3AC), Subject To Availability</p>\r\n\r\n<p>Tour Manager</p>\r\n', '<p>Train Meals</p>\r\n\r\n<p>Entry Tickets / Adventure Activities</p>\r\n\r\n<p>Personal Expenses</p>\r\n\r\n<p>5% GST</p>\r\n\r\n<p>Local Tour Guide</p>\r\n', '<p>The above price is based on a minimum of two persons travelling together.</p>\r\n\r\n<p>The pricing listed above does not apply to travel during blackout periods, trade show periods, or special events.</p>\r\n\r\n<p>There are no refunds for any services that are not used.</p>\r\n\r\n<p>It is recommended that all clients purchase travel insurance for the duration of their vacation. Please check with our travel specialist for specifics. (This does not apply to individual travellers).</p>\r\n\r\n<p>If the date of travel, the number of participants, the type of lodging, the mode of transportation, or the length of the trip vary, the quote will be updated.</p>\r\n\r\n<p>Unless pre-booked and pre-paid in advance, requests for early hotel check-in or late check-out are at the hotel&#39;s discretion.</p>\r\n\r\n<p>Peak Season Surcharge &ndash; If applicable, as well as any costs incurred as a result of natural disasters such as landslides, road closures, political unrest (strikes), and so on (to be borne by the client and paid directly on the spot).</p>\r\n\r\n<p>We have the right to change, revise, vary, or cancel any advertised departure or excursion. We will occasionally change the itinerary for the benefit of our passengers. All services, however, will remain unchanged.</p>\r\n\r\n<p>There are no reimbursements for any services not used on your tours, such as meals or sightseeing.</p>\r\n', '', NULL, 'uttar-pradesh', 'varanasi-by-train', 'National');

-- --------------------------------------------------------

--
-- Table structure for table `tour_packages_enquiry`
--

CREATE TABLE `tour_packages_enquiry` (
  `id` int(11) NOT NULL,
  `fullname` varchar(60) NOT NULL,
  `current_city` varchar(60) NOT NULL,
  `no_of_adults` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` varchar(60) NOT NULL,
  `date_of_travel` varchar(60) NOT NULL,
  `message` varchar(60) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tour_packages_enquiry`
--

INSERT INTO `tour_packages_enquiry` (`id`, `fullname`, `current_city`, `no_of_adults`, `email`, `phone`, `date_of_travel`, `message`, `created_at`) VALUES
(1, 'Sai Satish', 'East Godavari', '2', 'abcd@gmail.com', '9948899374', '08-03-2022', 'kjbkj', '1648066487'),
(2, 'AMULYA', 'Tirupati', '1', 'amulyadott@gmail.com', '07799688666', '22-04-2022', 'Test Mail', '1649673519'),
(3, 'Sai Satish', 'East Godavari', '1', 'abcd@gmail.com', '9948899374', '05-04-2022', 'bjjjo', '1649703516');

-- --------------------------------------------------------

--
-- Table structure for table `tour_programs`
--

CREATE TABLE `tour_programs` (
  `id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `slug` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tour_programs`
--

INSERT INTO `tour_programs` (`id`, `tour_id`, `title`, `description`, `slug`) VALUES
(6, 1, 'Jaipur — Ajmer — Pushkar (165kms/4-5hrs)', 'Pick up from Jaipur Airport/Railway station, Proceed to Hotel for Fresh up, Visit Local sightseeing like Amer Fort, Jal Mahal, Birla Mandir, Hawa Mahal, Overnight stay.', 'gaya'),
(7, 1, 'Jaipur — Ajmer — Pushkar (165kms/4-5hrs)', 'Today we are Travelling to Ajmer to visit the Famous Hazrat Khawaja Gharib Nawaz Rahmatullah Alaih after that we Proceed to visit Pushkar visit Brahma Temple, Overnight stay at Pushkar.', 'gaya'),
(8, 1, 'Pushkar — Udaipur (330 Kms/7-8 Hrs)', 'Today we Proceed to Udaipur En-route visit Chittorgarh Fort, stay at Udaipur.', 'gaya'),
(9, 1, 'Udaipur Local Sightseeing', 'Today we Explore Udaipur Local sightseeing like Lake Pichola, Fateh Sagar Lake, Rana Pratap Memorial, Jagdish Mandir, City Palace, Overnight stay.', 'gaya'),
(11, 1, 'Mt Abu — Jodhpur (275 Kms/5-6 Hrs)', 'Today we travel to Jodhpur, On Arrival visit Mehrangarh Fort, Evening Local Market near Clock Tower, Overnight stay.', 'gaya'),
(12, 1, 'Jodhpur — Jaisalmer (295kms/5-6hrs)', 'Today we will go for Jaisalmer, Evening free for Leisure, Overnight stay @Tents.', 'gaya'),
(13, 2, 'Jaipur Local Sightseeing', 'Pick up from Jaipur Airport/Railway station, Proceed to Hotel for Fresh up, Visit Local sightseeing like Amer Fort, Jal Mahal, Birla Mandir, Hawa Mahal, Overnight stay.', 'best-of-thailand'),
(14, 2, 'Jaipur — Ajmer — Pushkar (165kms/4-5hrs)', 'Today we are Travelling to Ajmer to visit the Famous Hazrat Khawaja Gharib Nawaz Rahmatullah Alaih after that we Proceed to visit Pushkar visit Brahma Temple, Overnight stay at Pushkar.', 'best-of-thailand'),
(15, 2, 'Pushkar — Udaipur (330 Kms/7-8 Hrs)', 'Today we Proceed to Udaipur En-route visit Chittorgarh Fort, stay at Udaipur.', 'best-of-thailand'),
(16, 2, 'Udaipur Local Sightseeing', 'Today we Explore Udaipur Local sightseeing like Lake Pichola, Fateh Sagar Lake, Rana Pratap Memorial, Jagdish Mandir, City Palace, Overnight stay.', 'best-of-thailand'),
(24, 10, ' Cochin — Munnar (135kms / 4-5hrs)', 'Pick up from Cochin Airport transfer to Munnar, En-route visit Cheeyappara and Valara Waterfalls, Upon Arrive, Check in Hotel, free for Leisure, Overnight stay', 'munnar-thekkady--alleppey'),
(25, 10, ' Munnar', 'After Breakfast, proceed for local sightseeing. Situated at the confluence of three mountain streams — Mudrapuzha, Nallathanni and Kundale, Munnar is 1600 Meters above sea level. This majestic hill station was once the summer resort of the British government in South India. Local sightseeing of Munnar includes visits to Mattupetty Dam, Kundale Lake and Echo point. Afternoon proceeds to Rajamalai where the rarest species of mountain goat, ', 'munnar-thekkady--alleppey'),
(26, 10, ' Munnar — Alleppey (180kms/5hrs)', 'After breakfast check out from the hotel and drive to Thekkady (04 Hrs.); On arrival check in to the hotel. Proceed for the sightseeing tour of the Periyar wildlife reserve. The Periyar wildlife sanctuary in Thekkady is spread across 777 sq. km of which 360 sq. km is a thick evergreen forest. Prominent for its geomorphology, diversity of wildlife and scenic beauty, the sanctuary was declared a Tiger Reserve in 1978. Optional activities like Boating at Periyar Lake, Spice Plantation visit and Elephant Ride can be done at an extra cost.', 'munnar-thekkady--alleppey'),
(27, 10, ' Thekkady -Alleppey (140kms/4hrs)', 'After breakfast, check out from the hotel and drive to Alleppey to board Houseboat — The highlight of the Kerala Tour. Check-in time is 01:00 PM and the cruise starts with lunch. Delight in the facilities and amenities in your houseboat and pass through the lush coconut lagoons, never-ending paddy fields, narrow canals and coir villages. Witness the local inhabitants engaged in making coir products, rustic homes, and ancient temples and swaying coconut groves. Food will be served onboard.', 'munnar-thekkady--alleppey'),
(28, 10, ' Alleppey — Cochin (130KMS /2-3 HRS)', 'After breakfast, Check out from Houseboat, transfer to Cochin Airport as per flight schedule', 'munnar-thekkady--alleppey'),
(29, 11, 'Day 1 India - Malaysia', 'On arrival by flight to Kualalumpur, we proceed on a half-day city tour. Visit King’s Palace engulf both Islamic and Malay architecture, Merdeka Square the Malaysian first independence ceremony held here. Next, we visit Petronas Twin Towers the headquarters of a national petroleum company in Malaysia and you conclude the city tour by visiting the Victory monument. Stop by at the famous KL Tower, an observatory deck you can enjoy a 360o view from 335 meters height. Relish your lunch and dinner at the local Indian restaurant. Overnight stay at hotel. (L&D)', 'singapore'),
(30, 12, 'DAY 1: ARRIVE IN PARIS - DINNER', 'Welcome to Paris, France’s Capital. On arrival atthe airport, you will be received by an experiencedTour Manager. Complete Immigration and formalities. Dinner in Indian Restaurant. Transfer to Hotel.Overnight Stay in Hotel.', 'explore-europe'),
(31, 12, 'DAY 2: PARIS CITY TOUR-EIFFEL TOWER- RIVER CRUISE (BF, L & D)', 'Enjoy the continental breakfast at the hotel. Proceed to the Guided City tour of Paris. See Arc de Triomphe, Champs Elysees, Place de la Concorde, Magdalene Church the Opera, Vondem Square, Alexander Bridge, Concorde Square, Invalides, and much more. Lunch in Indian Restaurant. Proceed to the Eiffel Tower’s top 3rd level for a spectacular  view. Evening cruise in Seine River. Dinner in an Indian restaurant. Overnight in Paris.', 'explore-europe'),
(32, 12, 'DAY 3: DISNEYLAND 1DAY 1PARK OPTIONAL - BRUSSELS- ( BF,PL & D)', 'Today morning after a continental breakfast, check-out from the hotel. Proceed to Disney land. Packed lunch.  Proceed to Brussels. Dinner in Indian Restaurant. Overnight in Brussels.', 'explore-europe'),
(33, 12, 'DAY 4: BRUSSELS GUIDED CITY TOUR- MADURODAM- CANAL CRUISE (BF, L & D)', 'Breakfast in Indian Restaurant. Check-out. Proceed to the Brussels Guided City tour. In the afternoon lunch in Hauge, Netherlands. Now we proceed to Madurodam (Madurodam is a miniature park and tourist attraction in the Scheveningen district of The Hague in the Netherlands. It is home to a range of 1:25 scale model replicas of famous Dutch landmarks, historical cities, and large developments). Evening Proceed to Amsterdam Canal Cruise. Now we Proceed to Dinner in an Indian restaurant. Overnight in Hotel.', 'explore-europe'),
(34, 12, 'DAY 5: COLOGNE CATHEDRAL- FRANKFURT CITY TOUR (BF, L & D)', 'Breakfast at the hotel, Check-out. Proceed to Cologne. Photo-stop at Cologne Cathedral. Lunch in Restaurant.  Proceed to Frankfurt. Frankfurt city orientation city tour. Dinner in Restaurant. Overnight in Frankfurt.', 'explore-europe'),
(35, 12, 'DAY 6: BLACK FOREST-LAKE TITISEE- RHINEFALLS (BF, L& D)', 'Breakfast at Hotel and Check-out.Now proceed to the Drubba via the Black Forest. Visit The Drubba Clock store.  Lake Titisee. Lunch in an Indian or Local Restaurant. Proceed to Zurich on the way to visit Rhine Falls. Boat Ride at Rhine Falls. Arrive in Zurich. Dinner in Indian Restaurant. Check-In to Hotel. Overnight in Zurich.', 'explore-europe'),
(36, 12, 'DAY 7: INTERLAKEN- JUNGFRAUJOCH(Optional)-LAKE THUN, BRIENZ (BF, L & D)', 'Breakfast at Hotel, Proceed to Interlaken. Visit Jungfraujoch on a beautiful train journey(optional). Visit Lake Thun and Brienz. Visit Yash Raj Statue. Proceed back to Zurich, Dinner in Restaurant. Overnight in Zurich.', 'explore-europe'),
(37, 12, 'DAY 8: MT TITLIS- LUCERNE CITY TOUR (BF, L & D)', 'Breakfast at Hotel, now we proceed to Engelberg for a day excursion to Mt Titles. Lunch at Mt Titlis Restaurant. Now we Proceed to the Lucerne City Orientation tour. See chapel Bridge, Lion Monument, etc.  Proceed to Zurich. Dinner and Overnight Stay in Zurich.', 'explore-europe'),
(38, 12, 'DAY 9: INNSBRUCK-SWAROVSKI CRYSTAL MUSEUM-GOLDEN ROOF (BF, L & D)', 'Breakfast at Hotel, Check-Out. Now proceed to Innsbruck. On the way visit Vaduz.  On arrival in Innsbruck visit the Swarovski Crystal Museumwith Entry. Orientation tour of Innsbruck. Dinner in Restaurant, overnight in Innsbruck.', 'explore-europe'),
(39, 12, 'DAY 10: VENICE GUIDED CITY TOUR- RETURN BOAT RIDE (BF, L& D)', 'Breakfast at Hotel, check-out. Proceed to Mestre. Proceed to Venice Island ona Boat Ride. Our guide takes you ona tour around Venice Island town as we see St. Marks’s Basilica, Doge’s Palace, and the clock Tower. Proceed back to Mestre. Dinner in Indian Restaurant. Overnight in AREZZO', 'explore-europe'),
(40, 12, 'DAY 11: FLORENCE- MICHELANGELO SQUARE- ROME (BF, L& D)', 'Breakfast at Hotel, check-out, Proceed to Rome the Capital of Italy. On the way visit Florence city, Visit Michelangelo Square for a Spectacular view of the city. Lunch in Indian Restaurant in Florance.Proceed to Rome, Dinner in an Indian restaurant. Overnight in AREZZO.', 'explore-europe'),
(41, 12, 'DAY 12: GUIDED TOUR OF VATICAN CITY- ROME GUIDED CITY TOUR (BF, L& D)', 'Breakfast at Hotel, Check-Out. Proceed to Vatican City to meet our guide. Now we proceed on a guided Tourof the  Vatican Museum, Sistine Chapel & St Peters Basilica. Lunch in Indian Restaurant. After lunch,our Guide will take you     For a guided city tour of Rome, see The Colosseum, trevi fountain, Spanish steps,Pantheon, and many more. Dinner In Hotel. Overnight Stay in PISA.', 'explore-europe'),
(42, 12, 'DAY 13: LEANING TOWER OF PISA- AIRPORT TRANSFER (BF, L& D)', 'Today Morning after Breakfast at Hotel, we check out and Proceed to the Leaning Tower of Pisa.A Photo-stop at  Theleaning Tower of Pisa. Lunch in Restaurant and Proceed to the Airport for Flight back Home with a lot of  Memories, pictures on mobiles and cameras, take time to post the best pictures on your Instagram, and don’t forget  To follow and tag us on your post @dottholidays', 'explore-europe'),
(43, 13, ' Cochin — Munnar (135kms / 4-5hrs)', 'Pick up from Cochin Airport transfer to Munnar, En-route visit Cheeyappara and Valara Waterfalls, Upon Arrive, Check in Hotel, free for Leisure, Overnight stay.', 'the-paradise-of-south'),
(44, 13, ' Munnar', 'After Breakfast, proceed for local sightseeing. Situated at the confluence of three mountain streams — Mudrapuzha, Nallathanni and Kundale, Munnar is 1600 Meters above sea level. This majestic hill station was once the summer resort of the British government in South India. Local sightseeing of Munnar includes visits to Mattupetty Dam, Kundale Lake and Echo point. Afternoon proceeds to Rajamalai where the rarest species of mountain goat, ', 'the-paradise-of-south'),
(45, 13, 'Munnar — Alleppey (180kms/5hrs)', 'After breakfast check out from the hotel and drive to Thekkady (04 Hrs.); On arrival check in to the hotel. Proceed for the sightseeing tour of the Periyar wildlife reserve. The Periyar wildlife sanctuary in Thekkady is spread across 777 sq. km of which 360 sq. km is a thick evergreen forest. Prominent for its geomorphology, diversity of wildlife and scenic beauty, the sanctuary was declared a Tiger Reserve in 1978. Optional activities like Boating at Periyar Lake, Spice Plantation visit and Elephant Ride can be done at an extra cost.', 'the-paradise-of-south'),
(46, 13, 'Thekkady -Alleppey (140kms/4hrs)', 'After breakfast, check out from the hotel and drive to Alleppey to board Houseboat — The highlight of the Kerala Tour. Check-in time is 01:00 PM and the cruise starts with lunch. Delight in the facilities and amenities in your houseboat and pass through the lush coconut lagoons, never-ending paddy fields, narrow canals and coir villages. Witness the local inhabitants engaged in making coir products, rustic homes, and ancient temples and swaying coconut groves. Food will be served onboard.', 'the-paradise-of-south'),
(47, 13, 'Alleppey — Trivandrum/Kovalam (175kms /2-3 Hrs)', 'After breakfast, Check out from Houseboat, transfer to Kovalam, Upon Arrival check in Hotel, Enjoy Leisure in Beach, Evening visit Anantha Padmanabha Swamy Temple, Evening back Hotel, Overnight stay.', 'the-paradise-of-south'),
(48, 13, 'Kovalam — Trivandrum', 'After Breakfast, drop at Trivandrum Airport as per flight Schedule', 'the-paradise-of-south'),
(49, 15, 'Day 1 Bangkok To Pattaya – Visit Alcazar Show (B, L, D)', 'On arrival Bangkok airport, after finishing immigration formalities & baggage claim shall transfer to Pattaya. Enrooted entry to Sri racha tiger zoo with a breakfast. Post Lunch Check-in to the hotel. Later in the evening we are proceed to Pattaya’s most popular Alcazar show - a marvelous combination of music, dance and costume. Overnight stay at Pattaya hotel.', 'amazing-thailand'),
(50, 15, 'Day 2 Pattaya Coral Island Tour – Panoramic City Tour Of Pattaya – Gems Gallery (B, L, D)', 'Today After continental breakfast at your hotel gets set to explore the charm and beauty of coral island start with an exciting speedboat ride to the island. Here you can enjoy various water sports activities like parasailing, under sea walking, Jet ski etc. on your own (pls carry goggles and swim wear). After Lunch we are proceeding to Pattaya panoramic city tour with Diamond Gems Gallery. Enjoy unlimited Indian hot veg/non veg Lunch and Dinner at local finest Indian restaurant. (B.F, L, D)', 'amazing-thailand'),
(51, 15, 'Day 3 Pattaya – Bangkok – Golden Buddha & Marble Budha Temple Tour (B, L, D)', 'Today morning after an American breakfast Check out hotel, later we will proceed to Bangkok city tour begins with “the perfect architecture of Thai art”. Visit Marble Buddha Temple, oldest temple in Bangkok. Also visit ‘watt traimit’- the temple of the golden Buddha where the Buddha statue is made up of five and half tones of pure solid gold. Enjoy unlimited Indian hot veg/non veg Lunch and Dinner at local finest Indian restaurant. Overnight at hotel in Bangkok.', 'amazing-thailand'),
(52, 15, 'Day 4 Bangkok – Fully Day Safari World & Marine Park Tour (B, L, D)', 'Today morning after an American breakfast, we will proceed to Safari world, - Thailand’s only open-air zoo where animals like sea lion, dolphins, birds perform on stage. Enjoy Lunch at safari world. Evening return to hotel and Enjoy unlimited Indian hot veg/non veg Dinner at local finest Indian restaurant. Overnight at hotel in Bangkok. (B.F, L, D)', 'amazing-thailand'),
(53, 15, 'Day 5 Bangkok To India By Flight- Shopping Tour (B.F, L)', 'After breakfast, check-out the hotel and get transfer to airport, after lunch transfer to airport for return flight to our motherland', 'amazing-thailand'),
(54, 9, 'TIRUPATHI — TIRUMALA — TIRUPATHI (30 KMS / ONE WAY)', 'Pick up from Renigunta Airport / Tirupathi Railway station, Proceed to Hotel for Fresh up, Visit Tirumala Balaji Temple, Evening back to Hotel, Overnight stay @ Tirupathi.', 'spiritual-tirupati'),
(55, 9, 'TIRUPATHI LOCAL SIGHTSEEING', 'Today we Explore Tirupathi — visit Thiruchanoor Sri Padmavathi Amma Vari Temple, Kapila Theertham, Iscon Temple, Sri Govinda Raja Swamy Temple, Kalyana Venkateswara Swamy Temple, Evening Back to Hotel Overnight stay @Tirupathi.', 'spiritual-tirupati'),
(56, 9, 'TIRUPATHI — SRI KALAHASTI — TIRUPATHI', 'Early Morning Proceed to Srikalahasti visit Temple and Do Pooja and Drop at Renigunta Airport / Tirupathi railway station.', 'spiritual-tirupati'),
(57, 16, 'Tirupathi — Tirumala — Tirupathi (30 Kms / One Way)', 'Pick up from Renigunta Airport / Tirupathi Railway station, Proceed to Hotel for Fresh up, Visit Tirumala Balaji Temple, Evening back to Hotel, Overnight stay @ Tirupathi.', 'tirupathi-kanipakam--golden-temple'),
(58, 16, ' Tirupathi Local Sightseeing', 'Today we Explore Tirupathi — visit Thiruchanoor Sri Padmavathi Amma Vari Temple, Kapila Theertham, Iscon Temple, Sri Govinda Raja Swamy Temple, Kalyana Venkateswara Swamy Temple, Evening Back to Hotel Overnight stay @Tirupathi.', 'tirupathi-kanipakam--golden-temple'),
(59, 16, ' Tirupathi — Kanipakam — Golden Temple — Tirupathi (125kms/ One Way)', 'Early Morning proceed to Sripuram Golden Temple, After visiting back to Tirupathi En route visit Kanipakam Varasiddi Temple, Evening Arrive and overnight stay @Tirupathi.', 'tirupathi-kanipakam--golden-temple'),
(60, 16, ' Tirupathi — Sri Kalahasti — Tirupathi', 'Early Morning Proceed to Srikalahasti visit Temple and Do Pooja and Drop at Renigunta Airport / Tirupathi railway station.', 'tirupathi-kanipakam--golden-temple'),
(61, 17, 'Cochin', 'Pick Up From Cochin Airport, Proceed To Hotel Check-in, After Fresh Up Visits Chinese Fishing Net, Portuguese Museum, St Francis Church, Lulu Mall, Overnight Stay.', 'stunning-kerala--kanya-kumari'),
(62, 17, 'Cochin — Munnar (135kms / 4-5hrs)', 'Pick Up From Cochin Airport Transfer To Munnar, En-route Visit Cheeyappara And Valara Waterfalls, Upon Arrive, Check In Hotel, Free For Leisure, Overnight Stay.', 'stunning-kerala--kanya-kumari'),
(63, 17, 'Munnar', 'After Breakfast, Proceed For Local Sightseeing. Situated At The Confluence Of Three Mountain Streams — Mudrapuzha, Nallathanni And Kundale, Munnar Is 1600 Meters Above Sea Level. This Majestic Hill Station Was Once The Summer Resort Of The British Government In South India. Local Sightseeing Of Munnar Includes Visits To Mattupetty Dam, Kundale Lake And Echo Point. Afternoon Proceeds To Rajamalai Where The Rarest Species Of Mountain Goat, \"nilgiri Thars\", Can Be Spotted.', 'stunning-kerala--kanya-kumari'),
(64, 17, 'Munnar — Thekkady (90kms /3hrs)', 'After Breakfast Check Out From The Hotel And Drive To Thekkady (04 Hrs.); On Arrival Check In To The Hotel. Proceed For The Sightseeing Tour Of The Periyar Wildlife Reserve. The Periyar Wildlife Sanctuary In Thekkady Is Spread Across 777 Sq. Km Of Which 360 Sq. Km Is A Thick Evergreen Forest. Prominent For Its Geomorphology, Diversity Of Wildlife And Scenic Beauty, The Sanctuary Was Declared A Tiger Reserve In 1978. Optional Activities Like Boating At Periyar Lake, Spice Plantation Visit And Elephant Ride Can Be Done At An Extra Cost.', 'stunning-kerala--kanya-kumari'),
(65, 17, 'Thekkady - Alleppey (140kms/4hrs)', 'After Breakfast, Check Out From The Hotel And Drive To Alleppey To Board Houseboat — The Highlight Of The Kerala Tour. Check-in Time Is 01:00 Pm And The Cruise Starts With Lunch. Delight In The Facilities And Amenities In Your Houseboat And Pass Through The Lush Coconut Lagoons, Never-ending Paddy Fields, Narrow Canals And Coir Villages. Witness The Local Inhabitants Engaged In Making Coir Products, Rustic Homes, And Ancient Temples And Swaying Coconut Groves. Food Will Be Served Onboard.', 'stunning-kerala--kanya-kumari'),
(66, 17, 'Alleppey — Trivandrum/Kovalam (175kms /2-3 Hrs)', 'After Breakfast, Check Out From Houseboat, Transfer To Kovalam, Upon Arrival Check In Hotel, Enjoy Leisure In Beach, Evening Visit Anantha Padmanabha Swamy Temple, Evening Back Hotel, Overnight Stay.', 'stunning-kerala--kanya-kumari'),
(67, 17, 'Kovalam — Kanya Kumari (Day Trip) (80kms /One Way)', 'After Breakfast, Proceed To Kanya Kumari, On Arrival Visit, Bhagavathy Amman Temple, Boating For Vivekananda Rock Memorial, And Visit Suchindram Temple, Evening Back To Kovalam, Overnight Stay.', 'stunning-kerala--kanya-kumari'),
(68, 17, 'Kovalam — Trivandrum (20kms)', 'After Breakfast, Drop At Trivandrum Airport As Per Flight Schedule.', 'stunning-kerala--kanya-kumari'),
(69, 18, 'Cochin — Munnar (135kms / 4-5hrs)', 'Pick-up From Cochin Airport And Transport To Munnar, Kerala Visit The Cheeyappara And Valara Waterfalls Along The Route. Upon Arrival, Check In At The Hotel And Enjoy Your Free Time. Staying Overnight At The Hotel.', 'cochin--munnar'),
(70, 18, 'Munnar', 'After Breakfast, Explore Sightseeing In The Area. Munnar Is 1600 Metres Above Sea Level And Is At The Confluence Of Three Mountain Streams: Mudrapuzha, Nallathanni, And Kundale. This Magnificent Highland Station Was Formerly The British Government\'s Summer Retreat In South India. Later Visit Mattupetty Dam, Kundale Lake, And Echo Point Were Among Munnar\'s Local Attractions. Afternoon Drive To Rajamalai, Home To The World\'s Rarest Mountain Goats, The \"Nilgiri Thars.\"', 'cochin--munnar'),
(71, 18, 'Munnar — Cochin (135kms / 4-5 Hrs)', 'Check Out Of The Hotel And Drive To Cochin After Breakfast. After Checking Into Your Hotel, Proceed To Sightseeing In Cochin, Such As The Chinese Fishing Net, The Portuguese Museum, And St Francis Church. Later In The Evening Free For Shopping And Overnight Stay At Hotel.', 'cochin--munnar'),
(72, 18, 'Cochin', 'After Breakfast, Check Out Of The Hotel And Proceed To The Cochin Airport As Per Your Flight Schedule.', 'cochin--munnar'),
(73, 19, 'Cochin - Munnar (135kms / 4-5hrs)', 'Pick up from Cochin Airport transfer to Munnar, En-route visit Cheeyappara and Valara Waterfalls, Upon Arrive, Check in Hotel, free for Leisure, Overnight stay.', 'cochin-munnar--alleppey'),
(74, 19, 'Munnar', 'After breakfast, continue sightseeing in the area. Munnar is 1600 metres above sea level and is at the confluence of three mountain streams: Muthirapuzha, Nallathanni, and Kundale. This magnificent highland station was formerly the British government\'s summer retreat in South India. Visits to Mattupetty Dam, Kundale Lake, and Echo Point are among Munnar\'s local attractions. Afternoon excursion to Rajamalai, home to the world\'s rarest mountain goats, the \"Nilgiri Thars.\"', 'cochin-munnar--alleppey'),
(75, 19, 'Munnar - Alleppey (180kms/5hrs)', 'After breakfast, check out from the hotel and drive to Alleppey to board Houseboat - The highlight of the Kerala Tour. Check-in time is 01:00 PM and the cruise starts with lunch. Delight in the facilities and amenities in your houseboat and pass through the lush coconut lagoons, never-ending paddy fields, narrow canals and coir villages. Witness the local inhabitants engaged in making coir products, rustic homes, and ancient temples and swaying coconut groves. Food will be served onboard.', 'cochin-munnar--alleppey'),
(76, 19, 'Alleppey - Cochin (130kms /2-3 Hrs)', 'After breakfast, Check out from Houseboat, Proceed to Cochin, On Arrival check in Hotel, visit Cochin Local sightseeing like Chinese Fishing Net, Portuguese Museum, St Francis Church, Evening shopping, Overnight stay.', 'cochin-munnar--alleppey'),
(77, 19, 'Cochin', 'After Breakfast, check out from Hotel, transfer to Cochin Airport as per flight schedule.', 'cochin-munnar--alleppey'),
(78, 20, 'Cochin', 'Pick Up From Cochin Airport, Proceed To Hotel Check-in, After Fresh Up Visits Chinese Fishing Net, Portuguese Museum, St Francis Church, Lulu Mall, Overnight Stay.', 'outstanding-kerala'),
(79, 20, 'Cochin — Munnar (135kms / 4-5hrs)', 'Pick Up From Cochin Airport Transfer To Munnar, En-route Visit Cheeyappara And Valara Waterfalls, Upon Arrive, Check In Hotel, Free For Leisure, Overnight Stay.', 'outstanding-kerala'),
(80, 20, 'Munnar — Alleppey (180kms/5hrs)', 'After Breakfast, Proceed For Local Sightseeing. Situated At The Confluence Of Three Mountain Streams — Mudrapuzha, Nallathanni And Kundale, Munnar Is 1600 Meters Above Sea Level. This Majestic Hill Station Was Once The Summer Resort Of The British Government In South India. Local Sightseeing Of Munnar Includes Visits To Mattupetty Dam, Kundale Lake And Echo Point. Afternoon Proceeds To Rajamalai Where The Rarest Species Of Mountain Goat, \"nilgiri Thars\", Can Be Spotted.', 'outstanding-kerala'),
(81, 20, 'Munnar — Thekkady (90kms /3hrs)', 'After Breakfast Check Out From The Hotel And Drive To Thekkady (04 Hrs.); On Arrival Check In To The Hotel. Proceed For The Sightseeing Tour Of The Periyar Wildlife Reserve. The Periyar Wildlife Sanctuary In Thekkady Is Spread Across 777 Sq. Km Of Which 360 Sq. Km Is A Thick Evergreen Forest. Prominent For Its Geomorphology, Diversity Of Wildlife And Scenic Beauty, The Sanctuary Was Declared A Tiger Reserve In 1978. Optional Activities Like Boating At Periyar Lake, Spice Plantation Visit And Elephant Ride Can Be Done At An Extra Cost.', 'outstanding-kerala'),
(82, 20, 'Thekkady - Alleppey (140kms/4hrs)', 'After Breakfast, Check Out From The Hotel And Drive To Alleppey To Board Houseboat — The Highlight Of The Kerala Tour. Check-in Time Is 01:00 Pm And The Cruise Starts With Lunch. Delight In The Facilities And Amenities In Your Houseboat And Pass Through The Lush Coconut Lagoons, Never-ending Paddy Fields, Narrow Canals And Coir Villages. Witness The Local Inhabitants Engaged In Making Coir Products, Rustic Homes, And Ancient Temples And Swaying Coconut Groves. Food Will Be Served Onboard.', 'outstanding-kerala'),
(83, 20, 'Alleppey — Trivandrum/Kovalam (175kms /2-3 Hrs)', 'After Breakfast, Check Out From Houseboat, Transfer To Kovalam, Upon Arrival Check In Hotel, Enjoy Leisure In Beach, Evening Visit Anantha Padmanabha Swamy Temple, Evening Back Hotel, Overnight Stay.', 'outstanding-kerala'),
(84, 20, 'Kovalam — Trivandrum', 'After Breakfast, Drop At Trivandrum Airport As Per Flight Schedule.', 'outstanding-kerala'),
(85, 21, 'Goa', 'Upon arrival at Goa Airport, proceed to Hotel & check-in. Evening free for Leisure, Overnight stay at hotel.', 'a-glimpse-of-goa'),
(86, 21, 'South Goa', 'After breakfast, explore South Goa\'s highlights, including the Old Goa Church, Shree Mangueshi Temple, Miramar Beach, Dona Paula Beach, and a Mondovi River cruise (optional). Return to the hotel in the evening. Dinner with a night\'s stay at the hotel.', 'a-glimpse-of-goa'),
(87, 21, 'North Goa', 'After Breakfast, explore North Goa Sightseeing places like Fort Agoda, Calangute Beach, Candolim Beach, Anjuna Beach, Baga Beach and Vagator Beach. Return to the hotel in the evening. Dinner with a night\'s stay at the hotel.', 'a-glimpse-of-goa'),
(88, 21, 'Departure', 'After Breakfast, Drop at Goa Airport as per your flight schedule.', 'a-glimpse-of-goa'),
(89, 22, 'Board Train', 'Boarding Train no.06733, RMM OKHA EXPRESS From Katpadi@09:30AM / Tirupathi @11:40AM / Renigunta @12:05PM / Cuddapah @14:00PM / Kurnool @18:30PM / Kacheguda @23:50PM PM Full day Train Journey', '4-jyothirlingas--5-dwarakalu'),
(90, 22, 'Train Journey', 'Full Day Train Journey', '4-jyothirlingas--5-dwarakalu'),
(91, 22, 'Dwarka Local', 'Morning Arrive Dwarka @09:40AM, pick up from Railway station, proceed to Hotel check-in, (subject to availability), After Fresh up and Lunch, visit Local sightseeing like Nageshwar Jyothirlingam, Bed Dwarka, Rukmini Mandir, Dwarakdeesh Mandir, Overnight stay', '4-jyothirlingas--5-dwarakalu'),
(92, 22, 'Dwarka — Porbandar — Somnath (245kms/5-6 Hrs)', 'After Breakfast, check out from Hotel, Proceed to Somnath En route visit Porbandar (Sudhama) Temple & Kriti Mandir), Evening arrive visit Somnath Temple, Overnight stay', '4-jyothirlingas--5-dwarakalu'),
(93, 22, 'Somnath — Bhavnagar (295kms / 6-7 Hrs)', 'Early Morning visit Bhalka Tirth, Krishna Death Place, Triveni sangamam, Bala Ram Gufa After Breakfast, Proceed to Bhav Nagar, Evening visit Nishkalank Mahadev Mandir, stay.', '4-jyothirlingas--5-dwarakalu'),
(94, 22, 'Bhav Nagar — Dakor — Unity Of Statue(345 Kms / 8-9 Hrs)— Udaipur (420 Kms/10-11hrs)', 'Early Morning @ 5 AM Proceed to Dakor, visit Dakor Krishna Temple, After Darshan, proceed to Unity of Statue, Late Evening (After Dinner), Overnight Journey To Udaipur.', '4-jyothirlingas--5-dwarakalu'),
(95, 22, 'Udaipur', 'Early Morning Arrive at Udaipur, Hotel check-in, After Breakfast, visit Kankorli and Nathdwara, After Lunch, visit the City Palace, Jagdish Mandir, and overnight stay.', '4-jyothirlingas--5-dwarakalu'),
(96, 22, 'Udaipur - Ahmedabad (285kms / 6-7 Hrs) - Ujjain', 'Early Morning Breakfast, @7AM, Proceed to Ahmedabad, On Arrival visit Sabarmati Ashramam, Akshardham, After Dinner Night boards the Train @11PM to Ujjain, Night Journey.', '4-jyothirlingas--5-dwarakalu'),
(97, 22, 'Ujjain - Omkareshwar - Ujjain', 'Morning Arrive in Ujjain |@06:50AM Pickup from Railway station, Hotel check-in, After Breakfast, Proceed to Omakareshwar Jyothirlingam and back to Ujjain Overnight stay.', '4-jyothirlingas--5-dwarakalu'),
(98, 22, 'Ujjain', 'Early Morning @3AM, visit Mahakaleshwar Jyothirlingam, After Breakfast, visit KalBhairava Temple, Harsiddhi Sakthipeetam, Ganesh Temple, Ram Mandir Ghat, After Darshan Proceed to drop at Ujjain Railway station to board the train at 6:00 PM.', '4-jyothirlingas--5-dwarakalu'),
(99, 22, 'Train Journey', 'Train Journey - Dropping - Manchiryala @10:30AM / Warangal @12:00PM / Vijayawada @15:00PM / Nellore @18:45PM / Chennai @22:45PM', '4-jyothirlingas--5-dwarakalu'),
(100, 23, 'Delhi', 'Pick up from Delhi Airport transfer to Hotel, Visit Local sightseeing like India Gate, Red Fort, Akshardham Overnight stay at Hotel.', 'amazing-delhi-agra--jaipur'),
(101, 23, 'Delhi — Agra (245KMS / 4-5HRS)', 'After Early Breakfast, proceed to Agra (Friday Closed) En-route visit Mathura Temple, On Arrive check in hotel, visit Taj Mahal, Agra Fort, overnight stay at Agra.', 'amazing-delhi-agra--jaipur'),
(102, 23, 'Agra — Jaipur (235KMS / 4-5 HRS)', 'After breakfast drive to Jaipur En-route visit Fathepur Sikri, on arrival at Jaipur, visit Birla Mandir, Overnight stay at Jaipur.', 'amazing-delhi-agra--jaipur'),
(103, 23, 'Jaipur', 'After breakfast, visit Local sightseeing like City Palace, Jantar Mantar, Amer fort, Jal Mahal, Hawa Mahal, Overnight stay.', 'amazing-delhi-agra--jaipur'),
(104, 23, 'Jaipur — Delhi (245KMS/4-5HRS)', 'After Breakfast, drive to Delhi, On Arrive check in hotel, visit Birla Mandir, Qutub Minar, Indira Gandhi Museum, Evening shopping, overnight stay.', 'amazing-delhi-agra--jaipur'),
(105, 23, 'Delhi', 'After Early Breakfast, check out from hotel, drop at Delhi Airport.', 'amazing-delhi-agra--jaipur'),
(108, 24, 'DELHI — JIM CORBETT (310kms/ 7-8HRS)', 'Morning Arrive in Delhi Airport, pick up and Transfer to Jim Corbett, Upon Arrival, Check in Hotel, Evening free for Leisure, Overnight stay.', 'astonishing-uttarakhand'),
(109, 24, 'JIM CORBETT', 'Early morning drive in the park by jeep to view some of the most exotic wildlife. Flora and fauna. The afternoon proceeds for yet another gaze viewing drive to spot the tiger. Evening Free for leisure, Overnight stay.', 'astonishing-uttarakhand'),
(110, 24, 'JIM CORBETT — NAINITAL (115KMS / 3 HRS)', 'After breakfast, check out from Hotel, Afternoon Proceed to Nainital Sightseeing visit Naini Peak, Enjoy Optional Cable Car Ride or Enjoy Boating in Naini Lake, Overnight stay.', 'astonishing-uttarakhand'),
(111, 24, 'NAINITAL', 'After Breakfast, today you will visit some of the most beautiful lakes of the region at the foothills of the Himalayas famous for scenic beauty, Bhimtal and Naukuchiyatal. Later drive to Ramgarh and enjoy your delicious lunch in the backdrop of the Snow-Clad mountains. Rest of the day at leisure for shopping and individual activities.', 'astonishing-uttarakhand'),
(112, 24, 'NAINITAL — DELHI (325KMS/8-9HRS)', 'Early in the Morning, After Breakfast, check out from Hotel, proceed to Delhi, On Arrival check in Hotel, visit India Gate, Overnight stay.', 'astonishing-uttarakhand'),
(113, 24, 'DELHI', 'After Breakfast, check out from Hotel, visit Qutub Minar, Red Fort, Akshardham, Evening drop at Delhi Airport as per flight schedule.', 'astonishing-uttarakhand'),
(114, 25, 'Delhi — Shimla (365kms/8-9hrs)', 'Pick up from Delhi Airport transfer to Shimla (365KMS/ 8-9Hrs Journey), Evening Arrival check-in hotel, Overnight stay.', 'best-of-himachal-pradesh-agra--delhi'),
(115, 25, 'Shimla Local Sightseeing', 'After breakfast, proceed to visit Local sightseeing like Kufri, Himalayan Zoo, Church, Mall Road, overnight stay at Shimla.', 'best-of-himachal-pradesh-agra--delhi'),
(116, 25, 'Shimla — Manali (285kms/8-10hrs)', 'After breakfast drive to Solang Valley, Hadimba Temple and Vashisht Kund, Mall Road, Evening free for Leisure Overnight stay at Manali.', 'best-of-himachal-pradesh-agra--delhi'),
(117, 25, 'Manali', 'After breakfast drive to Rohtang pass (Tuesday Closed) (Subject to availability) (or) Solang Valley, Hadimba Temple and Vashisht Kund, Mall Road, Evening free for Leisure Overnight stay at Manali.', 'best-of-himachal-pradesh-agra--delhi'),
(118, 25, 'Manali — Chandigarh (325kms/9-10hrs)', 'After Early breakfast drive to Chandigarh, Evening check Hotel, Overnight stay.', 'best-of-himachal-pradesh-agra--delhi'),
(119, 25, 'Chandigarh — Delhi (265kms/5-6hrs)', 'After Breakfast, check out from hotel, visit Rock Garden, Rose Garden, Afternoon proceed to Delhi, Evening check Hotel, Overnight stay.', 'best-of-himachal-pradesh-agra--delhi'),
(120, 25, 'Delhi — Mathura — Agra (265kms/One Way) — Delhi', 'After Early Breakfast, proceed to Agra En-route visit Mathura Temple, On Arrival visit Taj Mahal, Agra fort, Evening back to Delhi, Overnight stay.', 'best-of-himachal-pradesh-agra--delhi'),
(121, 25, 'Delhi', 'After Early Breakfast, check out from hotel, proceed to Delhi Local sightseeing like India Gate, Red Fort, Qutub Minar, Akshardham, Evening drop at Delhi Airport.', 'best-of-himachal-pradesh-agra--delhi'),
(122, 26, 'SRINAGAR', 'Morning Arrive at Srinagar Airport, pick up and Transfer to Hotel, Visit Mughal Gardens, Shankaracharya Temple, Shikara Ride at Dal Lake, Overnight stay.', 'best-of-jammu--kashmir'),
(123, 26, 'SRINAGAR — GULMARG — SRINAGAR (55KMS / 2HRS / ONE WAY)', 'Early morning drive to Gulmarg, Enjoy Snow Activities, Gondola Cable Car Ride, Evening back to Srinagar, Overnight stay.', 'best-of-jammu--kashmir'),
(124, 26, 'SRINAGAR — PAHALGAM (90KMS /3 HRS)', 'After Early breakfast, check out from hotel, proceed to Pahalgam. Upon Arrive check in hotel, visit local sightseeing (by Local Vehicle) like Chandanwari, Aru Valley, Beetab Valley, Mini Switzerland, Overnight stay @Hotel.', 'best-of-jammu--kashmir'),
(125, 26, 'PAHALGAM — KATRA (265KMS / 12-14HRS)', 'Early Morning Transfer to Katra, Late Night check in Hotel, Overnight stay.', 'best-of-jammu--kashmir'),
(126, 26, 'KATRA — MATA VAISHNO DEVI — KATRA (16KMS / ONE WAY)', 'Early Morning, proceed to Mata Vaishno Devi Temple (by trek/Doli/Horse/Heli), Evening back to Hotel, Overnight stay.', 'best-of-jammu--kashmir'),
(127, 26, 'KATRA — JAMMU (55KMS /2 HRS)', 'After Breakfast, check out from hotel, transfer to Jammu Airport as per flight schedule.', 'best-of-jammu--kashmir'),
(128, 27, 'Jaipur Local Sightseeing', 'Pick up from Jaipur Airport/Railway station, Proceed to Hotel for Fresh up, Visit Local sightseeing like Amer Fort, Jal Mahal, Birla Mandir, Hawa Mahal, Overnight stay.', 'best-of-rajasthan'),
(129, 27, 'Jaipur — Ajmer — Pushkar (165kms/4-5hrs)', 'Today we are Travelling to Ajmer to visit the Famous Hazrat Khawaja Gharib Nawaz Rahmatullah Alaih after that we Proceed to visit Pushkar visit Brahma Temple, Overnight stay at Pushkar.', 'best-of-rajasthan'),
(130, 27, 'Pushkar — Udaipur (330 Kms/7-8 Hrs)', 'Today we Proceed to Udaipur En-route visit Chittorgarh Fort, stay at Udaipur.', 'best-of-rajasthan'),
(131, 27, 'Udaipur Local Sightseeing', 'Today we Explore Udaipur Local sightseeing like Lake Pichola, Fateh Sagar Lake, Rana Pratap Memorial, Jagdish Mandir, City Palace, Overnight stay.', 'best-of-rajasthan'),
(132, 27, 'Udaipur — Mt Abu (235kms/5-6hrs)', 'This Morning We Travel to Kankorli, Nathdwara, Afternoon proceed to Mt Abu, Evening Arrive visit Dilwara Temple, Overnight stay.', 'best-of-rajasthan'),
(133, 27, 'Mt Abu — Jodhpur (275 Kms/5-6 Hrs)', 'Today we travel to Jodhpur, On Arrival visit Mehrangarh Fort, Evening Local Market near Clock Tower, Overnight stay.', 'best-of-rajasthan'),
(134, 27, 'Jodhpur — Jaisalmer (295kms/5-6hrs)', 'Today we will go for Jaisalmer, Evening free for Leisure, Overnight stay @Tents.', 'best-of-rajasthan'),
(135, 27, 'Jaisalmer Local Sightseeing', 'Today We will Explore the local sightseeing like Jaisalmer Fort (Golden Fort), Patwa Haveli, Gadisar Lake, Evening Enjoy with Optional Activities like Camel Rides, Sunset Point, at San Dunes, Evening Enjoy the Cultural Activities, Overnight stay.', 'best-of-rajasthan'),
(136, 27, 'Jaisalmer — Bikaner (345 Kms/5-6hrs)', 'Today We are Travelling to Bikaner Enroute to visit Karni Mata Temple (Rats Temple), Late Evening Arrive Overnight stay at Bikaner.', 'best-of-rajasthan'),
(137, 27, 'Bikaner — Jaipur (345kms/7-8hrs)', 'Morning Explore Junagarh Fort, After that we proceed to Jaipur, Evening Arrive, Free for Leisure, Shopping, Overnight stay.', 'best-of-rajasthan'),
(138, 27, 'Jaipur', 'Morning visit City Palace, Jantar Mantar, Afternoon drop at Jaipur Airport / Railway station to back to Hometown.', 'best-of-rajasthan'),
(139, 28, 'Delhi — Shimla (365kms/9-10hrs)', 'Today Pick up from Delhi Airport/ Railway station, Proceed to Shimla, Evening Arrive in, Free for Leisure, Overnight stay', 'shimla-manali--kullu'),
(140, 28, 'Shimla', 'Today We Explore Shimla like Kufri, Himalayan Zoo, Church, Evening Shopping at Mall Road, Overnight stay.', 'shimla-manali--kullu'),
(141, 28, 'Shimla — Kullu — Manali (285kms/8-10hrs)', 'Today we travel to Manali Enroute visit the Beas River, Ponda Dam, you can enjoy optional cost for White Water River Rafting @Kullu, Evening Arrive, Manali, Overnight stay.', 'shimla-manali--kullu'),
(142, 28, 'Manali', 'Today we can Explore Manali — Rohtang Pass (on local Vehicle) (Subject to availability)/ Solang Valley, Vashist Kund, Hadimba Temple, Evening free for Mall Road, Overnight stay.', 'shimla-manali--kullu'),
(143, 28, 'Manali — Chandigarh (335 Kms/8-9 Hrs)', 'Today We will proceed to Chandigarh, En-route visit Pinjore Gardens, Late Evening Arrive, Overnight stay at Chandigarh.', 'shimla-manali--kullu'),
(144, 28, 'Departure', 'This Morning Explore Chandigarh — Rock Garden, Rose Garden, Afternoon drop at Chandigarh Airport to back Hometown.', 'shimla-manali--kullu'),
(145, 29, 'Delhi / Dehradun - Haridwar', 'Pickup from Delhi / Dehradun Airport/ Railway station & transfer to Haridwar. Evening attends Ganga Aarti Har ki Pauri. Dinner & O/N stay.', 'chardham-yatra'),
(146, 29, 'Haridwar — Barkot (205KMS/6-7HRS)', 'Post breakfast check-out from the hotel & drive to Barkot via Mussoorie. On arrival, check-in at the hotel in Barkot for dinner & overnight stay.', 'chardham-yatra'),
(147, 29, 'Barkot — Yamunotri — Barkot (42kms Drive/5 Kms Trek)', 'This morning after breakfast, drive to Janki Chatti, trek starts from here to Yamunotri (5kms). Either by walking or by horse or by Doli at their own cost. After arrival at Yamunotri, One can cook rice by packing it in a cloth and dipping it in the hot water of the hot kund. Pilgrims take this cooked rice home as \"Prasad\". Here near the temple \"Pooja\" can be offered to Divya Shila, after taking bath in Jamnabai Kund\'s warm water and having \"Darshan\" of pious \"Yamunaji\" returning to Jankichatti. Later drive back to Barkot. O/N Barkot. Hanuman Chatti: The confluence of Hanuman Ganga & Yamuna River Yamunotri Temple: Maharani Gularia of Jaipur built the temple in the 19th Century. It was destroyed twice in the present century and rebuilt again. Surya Kund: There are several thermal springs in the vicinity of the temple, which flows into numerous pools. The most important of these is Surya Kund. Divya Shila: A rock pillar, worshipped before entering the Yamunotri Temple. Yamunotri: Yamunotri is situated in the western region of the Garhwal Himalayas and is at a height of 3,235 meters above sea level. Yamunotri is the source of the river Yamuna. The shrine of Yamunotri is located on the Bandar Poonch peak.', 'chardham-yatra'),
(148, 29, 'Barkot — Uttarkashi (82 Kms/4Hrs)', 'The morning after breakfast drive to Uttarkashi. En-route visit Prakateshwar Cave, on arrival Uttarkashi check in Hotel, Later visit Vishwanath Temple. Overnight stay in Uttarkashi hotel. Uttarkashi: Situated at the bank of river Bhagirathi. The temple of Lord Vishwanath is located here where a massive iron trident is erected. The other important temples situated here are Ekadash Rudra, Bhairav, Gyaneshwar and Goddess Kuteti Devi.', 'chardham-yatra'),
(149, 29, 'Uttarkashi — Gangotri — Uttarkashi (100kms Per Way)', 'The morning after breakfast proceed to Gangotri (3048 metres), en route we enjoy picturesque Harsil village, Bhagirathi River and the most magnificent view of the Himalayas. On arrival Gangotri takes a holy dip in the sacred river Ganges, also called Bhagirathi at its origin. After Gangotri Darshan & Pooja drive back to Uttarkashi. Overnight stay at Uttarkashi hotel. Gangotri: Gangotri is the place high in the Garhwal Himalayas from where the holy Ganges originates. According to the legend, it was here the Ganga descended on the earth when Lord Shiva released the mighty river from the locks of his hair. The temple of Gangotri, dedicated to Goddess Ganga stands on the bank of the river.', 'chardham-yatra'),
(150, 29, 'Uttarkashi — Guptkashi/Sitapur (240 Km/8Hrs)', 'Early morning, after breakfast drive to Guptkashi/Sitapur en route to Tehri Dam. Check-in Hotel. Evening free at leisure. Overnight stay at Camp/Hotel.', 'chardham-yatra'),
(151, 29, 'Guptkashi To Kedarnath & Back', 'Post breakfast proceeds to Kedarnath by Helicopter at their own cost. Take Darshan of Shri kedarnath Ji. After darshan back to Guptkashi. Dinner & O/N stay. Helicopter tickets not included in the package.', 'chardham-yatra'),
(152, 29, 'Guptkashi — Badrinath', 'The morning after breakfast drive to Badrinath via Joshimath. En-route visit Narsingh Bhagwan Temple at Joshimath. Check-in Hotel. Later in the evening visit Badrinath Temple for Aarti. Overnight stay at Badrinath hotel. Narsingh Temple This is an ancient temple of Lord Vishnu in Narsingh Avtar and the main temple of Joshimath. When the Badrinath temple remains closed during winter every year, one idol of Lord Badri is brought to the Narsingh temple and worshipped for six months. Badrinath: Badrinath is one of the most important of all the four(Char) Dhams in India. This temple is located between Nar & Narayan mountain ranges and in the shadow of the Nilkantha peak at the height of 3,133 metres. It is the most popular of Vishnu pilgrimages among the five Badries, also known as Vishal Badri.', 'chardham-yatra'),
(153, 29, 'Badrinath — Srinagar', 'The morning after Darshan visit Mana, Bhimpul, etc. later drives to Srinagar. Check-in to the hotel & O/N stay.', 'chardham-yatra'),
(154, 29, 'Srinagar - Haridwar', 'Post breakfast checks out from the hotel & transfer to Haridwar via Rishikesh. Enroute visit Ram Jhula, laxman jhula. Later drive to Haridwar. Dinner & O/N stay.', 'chardham-yatra'),
(155, 29, 'Haridwar To Delhi', 'Post breakfast checks out from hotel & transfer to Delhi. Drop at Delhi Airport/Railway station.', 'chardham-yatra'),
(156, 30, 'DELHI — NAINITAL (325KMS/8-9HRS)', 'Pick up from Delhi Airport transfer to Nainital, Evening Arrive, Overnight stay at Hotel.', 'charming-nainital'),
(157, 30, 'NAINITAL', 'After Breakfast, Enjoy snow viewpoint by cable car at the foothills of the Himalayas. Visit ChidIya Ghar, and Hanuman Garhi temple, Sunset Point, Overnight stay at Hotel.', 'charming-nainital'),
(158, 30, 'NAINITAL', 'After breakfast, half day sightseeing like a lake tour visiting Sattal, Bhimtal and Naukuchiatal. Later enjoy boating at Naini lake and visit Naina Devi Temple. Stay at Hotel.', 'charming-nainital'),
(159, 30, 'NAINITAL — DELHI (325KMS/8-9HRS)', 'Early Morning, After Breakfast, check out from Hotel, proceed to Delhi, On Arrival check in Hotel, visit India Gate, Overnight stay.', 'charming-nainital'),
(160, 30, 'DELHI', 'After Breakfast, check out from Hotel, visit Qutub Minar, Red Fort, Akshardham, Evening drop at Delhi Airport as per flight schedule.', 'charming-nainital'),
(161, 31, 'Delhi-Haridwar', 'Arrive in Delhi and drive to Haridwar. A local sight-seeing tour of Haridwar like Manasa Devi, Chandi Devi, Ganga Aarti at Har ki Pauri. Stay overnight at the hotel in Haridwar.', 'do-dham-yatra'),
(162, 31, 'Haridwar-Rishikesh-Gauptkashi/Sitapur: (185 Km, 7 Hrs Drive)', 'Drive to Guptkashi along with river Ganga till Deoprayag. Then along Alakhnanda up to Rudraprayag then Along Mandakani till Guptkashi. Arrive and transfer to camp/Hotel. Dinner and night stay at the Camp/Cottages/Hotel.', 'do-dham-yatra'),
(163, 31, 'Guptakashi/Rampur–Phata-Kedarnath-Guptkashi/Rampur', 'Departure to Phata at 05:30 am to take the helicopter for Kedarnath Ji. The flight duration is approximately 15 minutes from Phata. Upon arrival at Kedarnath Ji proceed for the holy darshan at Kedarnath temple. After darshan return to Phata by Helicopter. Overnight stay in Guptkashi in Camp/Cottages/Hotel. NOTE: Helicopter Tickets Are Subject To Availability --- (OR) Early hours proceed to Sonprayag (4 km), then to Gaurikund (5 km) by Govt. Jeep and later proceed to Kedarnath (19 km) by pony / Doli / walk. After Darshan & Pooja at Temple, return to Gupthakashi/Rampur. Overnight stay.', 'do-dham-yatra'),
(164, 31, 'Sitapur/Rampur/ Gupthakashi- Badrinath (220 Km / 8 Hrs)', 'After an early breakfast, we proceed to Badrinath. We halt for some time en route at Chopta. Chopta is popularly called the \" Switzerland Of India\". You can enjoy a splendid view of the snow-capped Himalayan peaks from here. Enjoy the beautiful drive through medicinal forests. When you arrive at Badrinath check into your hotel for an overnight stay.', 'do-dham-yatra'),
(165, 31, 'Badrinath –Rudraprayag: (165 Kms, 6 Hrs)', 'Get up early in the morning and see the beauty of the majestic Neel Khant peak. There is a hot water spring here called Tapt Kund. The devotees take a holy dip here before taking Darshan of the Badrinath Temple. Have your breakfast and then drive to Mana Village. This is the last village on the Indo-China border. Dep 11:00 then drive to Rudraprayag. Dinner & stay overnight at the hotel.', 'do-dham-yatra'),
(166, 31, 'Rudraprayag– Rishikesh/Haridwar (140 Km, 06 Hrs)', 'After breakfast, we proceed to Rishikesh. Evening visit Ramjhula, Lakshman Jhula, Geeta Bhawan, Shivanand Ashram, Ganga Aarti at Parmarth Niketan. Stay overnight in Rishikesh/Haridwar.', 'do-dham-yatra'),
(167, 31, 'Rishikesh/Haridwar-Delhi', 'After breakfast departure for Delhi.', 'do-dham-yatra'),
(168, 32, 'Srinagar Sightseeing', 'Pick up from Srinagar Airport, Proceed to Houseboat for Fresh up, Visit Local sightseeing like Sankara Acharya Temple, Shikar Ride @Dal Lake, Overnight stay', 'heavenly-kashmir'),
(169, 32, 'Srinagar — Gulmarg (55kms/ 2 Hrs)', 'Today we are Travelling to Gulmarg to visit the Famous Snow Point and Optional Activities Like Gondola Ride (Cable Car), Skiing, Sledge, Motorbike, Overnight stay @ Gulmarg', 'heavenly-kashmir'),
(170, 32, 'Gulmarg — Pahalgam (140 Kms / 3-4 Hrs)', 'Today we Proceed to Explore Pahalgam like Chandanwari, Beetab Valley, Aru Valley, (By Local Union Vehicle), Evening Free For Leisure, Overnight stay @Pahalgam', 'heavenly-kashmir'),
(171, 32, 'Pahalgam — Srinagar (95kms / 2-3 Hrs)', 'Today we travel to Srinagar, Explore Srinagar sightseeing of Mughal Gardens like Shalimar Garden, Cheshmashahi Garden, Evening free for shopping, Overnight stay', 'heavenly-kashmir'),
(172, 32, 'Srinagar — Sonmarg — Srinagar (85 Kms/ One Way)', 'Today we Proceed to Sonmarg Explore Thajiwas Glacier (on Own), Zoji La Pass (Local Union Vehicle), Evening back to Srinagar, Overnight stay', 'heavenly-kashmir'),
(173, 32, 'Srinagar', 'Drop at Srinagar Airport to back Hometown', 'heavenly-kashmir'),
(174, 33, 'Srinagar Sightseeing', 'Pick up from Srinagar Airport, Proceed to Houseboat for Fresh up, Visit Local sightseeing like Sankara Acharya Temple, Shikar Ride @Dal Lake, Overnight stay', 'magnificent-kashmir'),
(175, 33, 'Srinagar — Gulmarg — Srinagar (55kms/ One Way)', 'Today we are Travelling to Gulmarg to visit the Famous Snow Point and Optional Activities Like Gondola Ride (Cable Car), Skiing, Sledge, Motorbike, Evening Back to Srinagar Overnight stay', 'magnificent-kashmir'),
(176, 33, 'Srinagar — Sonmarg — Srinagar (85 Kms/ One Way)', 'Today we Proceed to Sonmarg Explore Thajiwas Glacier (on Own), Zoji La Pass (Local Union Vehicle), Evening back to Srinagar, Overnight stay', 'magnificent-kashmir'),
(177, 33, 'Srinagar — Pahalgam — Srinagar (95 Kms / One Way)', 'Today we Proceed to Explore Pahalgam like Chandanwari, Beetab Valley, Aru Valley, (By Local Union Vehicle), Evening back to Srinagar, Overnight stay', 'magnificent-kashmir'),
(178, 33, 'Srinagar', 'Today we Explore Srinagar Like Mughal Gardens, Afternoon drop at Srinagar Airport to back hometown', 'magnificent-kashmir'),
(179, 34, 'Leh', 'Experience a wonderful flight over the Himalayas. On arrival, you will be received by our representative and transfer to the hotel. After welcome tea and coffee, rest for the whole day & and let your body take complete acclimatization. Late afternoon, if health permits, drive to Shanti Stupa & stay back. Overnight Hotel.', 'mesmerizing-leh'),
(180, 34, 'Leh/GurduwaraPathar Sahib/ Magnetic Hill, Sangam.', 'Just after a sumptuous breakfast drive to visit Gurudwara Pathar Sahib, magical Magnetic Hill, the Sangam (confluence) of Zanskar and Indus River. Overnight Hotel.', 'mesmerizing-leh'),
(181, 34, 'Leh / Nubra Valley Via Khardongla. 125 Km.', 'After an early breakfast, drive to beautiful Nubra valley via Khardungla (The Highest Motorable road in the World, 18,380 ft) & visit Diskit monastery with the zig-zag trail continues and drive till Hundar village. On arrival check-in Hotel / Camp. Afternoon enjoys the beauty of sand dune and double hump camel. Overnight at Nubra.', 'mesmerizing-leh'),
(182, 34, 'Nubra To Pangong', 'Today after breakfast, we get up early morning and have a wonderful view of Nubra valley. Later drive to Pangong via Durbuk. On arrival check-in Hotel / Camp. Afternoon enjoys the beauty of Pangong Lake. Overnight at Pangong.', 'mesmerizing-leh'),
(183, 34, 'Pangong Lake — Leh', 'Today after breakfast, start your drive to Leh via Thiksey monastery and Shay Monastery. Rest of the time free for shopping & Leisure on your own. Overnight at Hotel.', 'mesmerizing-leh'),
(184, 34, 'Departure', 'Early Morning transfer to airport and fly for onward destination. Leave footprints with taking sweet memories of Ladakh!', 'mesmerizing-leh');
INSERT INTO `tour_programs` (`id`, `tour_id`, `title`, `description`, `slug`) VALUES
(185, 35, 'JAIPUR LOCAL SIGHTSEEING', 'Pick up from Jaipur Airport/Railway station, Proceed to Hotel for Fresh up, Visit Local sightseeing like Amer Fort, Jal Mahal, Birla Mandir, Hawa Mahal, Overnight stay', 'striking-rajasthan'),
(186, 35, 'JAIPUR — AJMER — PUSHKAR (165KMS/4-5HRS)', 'Today we are Travelling to Ajmer to visit the Famous Hazrat Khawaja Gharib Nawaz Rahmatullah Alaih after that we Proceed to visit Pushkar visit Brahma Temple, Overnight stay at Pushkar.', 'striking-rajasthan'),
(187, 35, 'PUSHKAR — UDAIPUR (330 KMS/7-8 HRS)', 'Today we Proceed to Udaipur En-route visit Chittorgarh Fort, stay at Udaipur', 'striking-rajasthan'),
(188, 35, 'UDAIPUR LOCAL SIGHTSEEING', 'Today we Explore Udaipur Local sightseeing like Lake Pichola, Fateh Sagar Lake, Rana Pratap Memorial, Jagdish Mandir, City Palace, Overnight stay', 'striking-rajasthan'),
(189, 35, 'UDAIPUR — JODHPUR (255 KMS/5 HRS)', 'Today we travel to Jodhpur, On Arrival visit Mehrangarh Fort, Evening Local Market near Clock Tower, Overnight stay', 'striking-rajasthan'),
(190, 35, 'JODHPUR — JAIPUR (365KMS/7-8HRS)', 'Today We Proceed to Jaipur, Evening Arrive, Free for Leisure, Shopping, Overnight stay', 'striking-rajasthan'),
(191, 35, 'JAIPUR', 'Morning visit City Palace, Jantar Mantar, Afternoon drop at Jaipur Airport / Railway station to back to Hometown', 'striking-rajasthan'),
(192, 36, 'Delhi — Shimla (365kms/8-9hrs)', 'Pick up from Delhi Airport transfer to Shimla (365KMS/ 8-9Hrs Journey), Evening Arrival check-in hotel, Overnight stay', 'unforgettable-himachal-pradesh'),
(193, 36, 'Shimla Local Sightseeing', 'After breakfast, proceed to visit Local sightseeing like Kufri, Himalayan Zoo, Church, Mall Road, overnight stay at Shimla', 'unforgettable-himachal-pradesh'),
(194, 36, 'Shimla — Manali (285kms/8-10hrs)', 'After breakfast drive to Solang Valley, Hadimba Temple and Vashisht Kund, Mall Road, Evening free for Leisure Overnight stay at Manali.', 'unforgettable-himachal-pradesh'),
(195, 36, 'Manali', 'After breakfast drive to Rohtang pass (Tuesday Closed) (Subject to availability) (or) Solang Valley, Hadimba Temple and Vashisht Kund, Mall Road, Evening free for Leisure Overnight stay at Manali.', 'unforgettable-himachal-pradesh'),
(196, 36, 'Manali — Dharmashala (290kms/8-9hrs)', 'After Early breakfast drive to Dharamshala En route visit Jwalamukhi Shakthipeetam, Evening Arrive check in Hotel, Overnight stay', 'unforgettable-himachal-pradesh'),
(197, 36, 'Dharamshala — Dalhousie (125kms/4-5hrs)', 'After Breakfast, check out from hotel, visit Half day Mcleod Ganj Sightseeing like Bagnath Temple, and waterfalls, Afternoon proceeds to Dalhousie, Late Evening check Hotel, stay.', 'unforgettable-himachal-pradesh'),
(198, 36, 'Dalhousie', 'After Breakfast, proceed to local sightseeing like Khajjiar, Satdhara Waterfalls, Panchpula Waterfalls, Bakrota Hills (subject to availability), Evening back to hotel, stay', 'unforgettable-himachal-pradesh'),
(199, 36, 'Dalhousie — Amritsar (220kms/5-6hrs)', 'After Early Breakfast, check out from hotel, proceed to Amritsar, Evening Arrive check in Hotel, Visit Golden Temple, Overnight stay', 'unforgettable-himachal-pradesh'),
(200, 36, 'Amritsar — Delhi (470kms/8-9hrs)', 'After Early Breakfast, transfer to Delhi, Evening drop at Airport for Return Journey.', 'unforgettable-himachal-pradesh'),
(201, 37, 'Delhi — Nainital (325kms/8-9hrs)', 'Pick up from Delhi Airport transfer to Nainital, after arrival, Overnight stay at Hotel.', 'uttarakhand-leisure-tour'),
(202, 37, 'Nainital', 'After breakfast, take a cable car ride to a snow viewpoint in the Himalayan foothills. Visit Chidiya Ghar, Hanuman Garhi Temple and Sunset Point. Overnight stay at Hotel', 'uttarakhand-leisure-tour'),
(203, 37, 'Nainital –Jim Corbett (110kms/3-4hrs)', 'Check out of the hotel early in the morning after breakfast. Go to Jim Corbett. After arriving at the hotel, check-in and go on an optional Jeep Safari in the evening. Stay the night.', 'uttarakhand-leisure-tour'),
(204, 37, 'Jim Corbett — Haridwar (200kms / 4-5hrs)', 'Check out of the resort and go to Haridwar after breakfast. Afternoon visit for Ganga Arthi, Manasa Devi, Chandi Devi, Har ki Pauri, Stay at a hotel for the night.', 'uttarakhand-leisure-tour'),
(205, 37, 'Haridwar — Rishikesh (20kms) — Mussoorie (80kms)', 'After breakfast, check out of the hotel and go to Rishikesh, where you will see Ram Jhula, Laxman Jhula, Geetha Ashram, and Shivananda Ashram. Late afternoon, drive to Mussoorie, where you will check into a hotel and spend the night.', 'uttarakhand-leisure-tour'),
(206, 37, 'Mussoorie', 'After breakfast, visit Kempty Waterfalls, Lal Tibba, Camels Back Road, and Hill Church Mall Road in Mussoorie. Stay in Mussoorie.', 'uttarakhand-leisure-tour'),
(207, 37, 'Mussoorie — Delhi (320kms / 7-8 Hrs)', 'After an early breakfast, Check out of the hotel and transfer to the Delhi airport.', 'uttarakhand-leisure-tour'),
(208, 38, 'Board Train', 'Boarding Train no.02295, Sanghamithra Express, From Bangalore@09:10AM / Perambur @14:35PM / Gudur @17:30PM / Nellore @18:00PM / Vijayawada @21:45PM Full day Train Journey', 'varanasi-by-train'),
(209, 38, 'Train Journey', 'Full Day Train Journey', 'varanasi-by-train'),
(210, 38, 'Varanasi Local', 'Early Morning Arrive Dd Upadhyaya Jn @04:00AM, pick up from Railway station, proceed to Varanasi (20KMS / 45MIN), Hotel check-in, (subject to availability), After Fresh up and Breakfast, visit Local sightseeing like Ghats by Boat, Kala Bhairava Temple, Kasi Visweswara Temple, Visalakshi Amman Temple, Annapurna Temple, Evening visit Ganga Arti, Overnight stay', 'varanasi-by-train'),
(211, 38, 'Varanasi – Bodhgaya (265 Kms/ 6-7 Hrs)', 'After Breakfast, check out from Hotel, proceed to Bodhgaya, On Arrive check in Hotel, Evening Proceed to Local sightseeing like Mahabodhi Temple, Great Buddha Statue, Overnight stay', 'varanasi-by-train'),
(212, 38, ': Bodhgaya – Gaya – Varanasi', 'Early Morning Proceed to Gaya visit Vishnu pad Temple, Phalguni River, Mangala Gauri Shakthipeetam, After Breakfast, check out from Hotel, Proceed to Varanasi, Evening free for Shopping, Overnight stay.', 'varanasi-by-train'),
(213, 38, ': Varanasi – Ayodhya – Allahabad (395 Kms / 10-11 Hrs)', 'Early Morning Proceed to Ayodhya (220 KMS / 5-6 HRS), On Arrival Visit Ram Janmabhoomi, After Darshan, the Evening proceeds to Allahabad, Late Evening Arrive, check-in Hotel, Overnight stay.', 'varanasi-by-train'),
(214, 38, 'Allahabad – Varanasi (135 Kms / 3-4 Hrs)', 'Early Morning Visit Triveni Sangamam do some Spiritual Pinda Pradana, After Breakfast, visit Hanuman Temple, Alopi Devi Shakthipeetam, After Darshan, Proceed to Varanasi, Evening Arrive, Hotel Check-in, Overnight stay.', 'varanasi-by-train'),
(215, 38, ' Varanasi', 'Early Morning visit Kasi Viswanath Temple (Due to Pournami), After Breakfast, check out from Hotel, proceed to Sarnath, Evening drop at DD Upadhyaya Jn @20:30PM to board the Train', 'varanasi-by-train'),
(216, 38, 'Train Journey', 'Full Day Train Journey, Warangal @23:25PM', 'varanasi-by-train'),
(217, 38, 'Back To Home', 'Vijayawada @02:55AM / Nellore @06:30AM / Gudur @07:15AM / Perambur @09:40AM / Katpadi @11:45AM / Bangalore @16:30PM', 'varanasi-by-train');

-- --------------------------------------------------------

--
-- Table structure for table `university_images`
--

CREATE TABLE `university_images` (
  `id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `image` varchar(155) NOT NULL,
  `name` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `university_images`
--

INSERT INTO `university_images` (`id`, `country_id`, `image`, `name`) VALUES
(1, 1, '25deb16e5e111d292cf9649e2c7c96dc.jpg', 'National Pirogov Memorial Medical University - Vinnytsia'),
(2, 1, '444784ae97075565e34eeca2aea4e020.jpg', 'Kyin Medical University - Kyiv'),
(3, 2, '8f8dc7cd916632aa9036b9be1ade3c09.jpg', 'Asian Medical Institute - Kant'),
(4, 3, '56b00b0162644ff7619690c48569d0f4.jpg', 'ANDIJAN STATE MEDICAL UNIVERSITY'),
(5, 4, 'bf5831c9193d7630abcc74f11f516864.png', 'Georgin American Universtiy');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `username` varchar(60) DEFAULT NULL COMMENT 'This will be username, email is username',
  `mobile` varchar(20) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `salt` varchar(25) DEFAULT NULL,
  `created_at` varchar(30) NOT NULL,
  `updated_at` varchar(30) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `username`, `mobile`, `password`, `salt`, `created_at`, `updated_at`, `status`) VALUES
(1, 1, 'Admin', 'admin@colourmoon.com', '9948899374', '6058f20919b53ca150f513921f18d89e', 's45GLbESn9403', '1479899025', '1643779861', 1);

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

CREATE TABLE `videos` (
  `id` int(11) NOT NULL,
  `location_title` varchar(60) NOT NULL,
  `date` varchar(40) NOT NULL,
  `image` varchar(155) NOT NULL COMMENT 'Image size should be:Width:374px;Height:234px;',
  `video_id` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `videos`
--

INSERT INTO `videos` (`id`, `location_title`, `date`, `image`, `video_id`) VALUES
(1, 'Location title', '02-17-2022', '1f0dc81c042b7b63f3e7005433effffa.jpg', 'cIZEiujAtqY'),
(2, 'Location title', '02-17-2022', '117e2d094581baed0e4d700ea1839610.jpg', 'ltdI4trZNXo'),
(3, 'Location title', '02-17-2022', 'a38fad8da866791c1075f8c99cd9a7c9.jpg', 'ltdI4trZNXo'),
(4, 'Location title', '02-17-2022', 'bb8f6f03df3f96d73c06cdd9bb776ef5.jpg', 'h0DkoPB75Mk'),
(5, 'Location title	', '22-04-21', '5c34613a570eed9da4d8653ae30b7051.jpg', 'EKKDR1x6IVY'),
(6, 'Location title', '02-17-2022', '53a9ff804f0bcc34bf87a2afb4d9897d.jpg', 'v0uzklldxWY'),
(7, 'Dubai', '11/03/2022', 'f40e2f7c40adbe330bca057f9f3789eb.png', 'https://youtu.be/oJEtndeSfbY');

-- --------------------------------------------------------

--
-- Table structure for table `visa`
--

CREATE TABLE `visa` (
  `id` int(11) NOT NULL,
  `country_name` varchar(60) NOT NULL,
  `country_flag` varchar(155) NOT NULL,
  `tourist_visa_requirements` text NOT NULL,
  `tourist_visa_fee` varchar(40) NOT NULL,
  `business_visa_requirements` text NOT NULL,
  `business_visa_fee` varchar(40) NOT NULL,
  `background_img` varchar(155) NOT NULL COMMENT 'image size should be:1920px;height:600px;',
  `seo_meta_keywords` varchar(200) NOT NULL,
  `seo_meta_description` varchar(200) NOT NULL,
  `slug` varchar(40) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `visa`
--

INSERT INTO `visa` (`id`, `country_name`, `country_flag`, `tourist_visa_requirements`, `tourist_visa_fee`, `business_visa_requirements`, `business_visa_fee`, `background_img`, `seo_meta_keywords`, `seo_meta_description`, `slug`, `created_at`) VALUES
(1, 'Albania', 'dc37166cac96600f7584cbe4d4d71ca2.png', '<p>Lorem ipsum, dolor, sit amet consectetur adipisicing elit. Maiores modi eum tempore, eligendi odit sed quas natus accusamus, neque dolor at tenetur. Dolores quod fugit laudantium officia deserunt, blanditiis ratione. Lorem, ipsum dolor, sit amet consectetur adipisicing elit. Incidunt laboriosam deserunt voluptatem, consequuntur totam deleniti, enim asperiores quam non magnam magni odit ex obcaecati hic dicta consectetur sapiente earum tenetur.</p>\r\n', '10,000/-', '<p>Lorem ipsum, dolor, sit amet consectetur adipisicing elit. Maiores modi eum tempore, eligendi odit sed quas natus accusamus, neque dolor at tenetur. Dolores quod fugit laudantium officia deserunt, blanditiis ratione. Lorem, ipsum dolor, sit amet consectetur adipisicing elit. Incidunt laboriosam deserunt voluptatem, consequuntur totam deleniti, enim asperiores quam non magnam magni odit ex obcaecati hic dicta consectetur sapiente earum tenetur.</p>\r\n', '10,000/-', '3ab45557ceb169c992781044b892f579.jpg', '', '', 'albania', '1647374045'),
(2, 'ANDORRA', '40038d62519693f661e09b3d697d1e74.png', '<p>dfnd</p>\r\n', '10,000/-', '<p>zdxzhb</p>\r\n', '10,000/-', 'fcc860cc4662618f591fc436f3cb077a.png', 'andorra', 'andorra', 'andorra', ''),
(3, 'ANGOLA', 'e2b24cca43ff0d492a6dcd4582fe96d3.png', '<p>xd zx</p>\r\n', '20,000/-', '<p>dfndxf</p>\r\n', '10,000/-', '8ebc8ebdb32af38a6b7421308f4d0a1d.png', 'ANGOLA', 'ANGOLA', 'angola', ''),
(4, 'FRANCE', 'a35a960ab7634d5277952666f316b639.png', '<p>kgkjhgkjh</p>\r\n', '9,521', '<p>hgjkg</p>\r\n', '12,546', 'cf4f6f08dd6b7c16061912a0a2b2f23d.jpg', 'France Visa Dott Holidays', 'Apply Easily For France Visa With Dott Holidays', 'france', '1649425076');

-- --------------------------------------------------------

--
-- Table structure for table `visa_enquiry`
--

CREATE TABLE `visa_enquiry` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `travel_date` varchar(60) NOT NULL,
  `country` varchar(60) NOT NULL,
  `visa_type` varchar(60) NOT NULL,
  `no_of_adults` varchar(60) NOT NULL,
  `no_of_children` varchar(60) NOT NULL,
  `no_of_infants` varchar(40) NOT NULL,
  `residence` varchar(60) NOT NULL,
  `phone` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `created_at` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `visa_enquiry`
--

INSERT INTO `visa_enquiry` (`id`, `name`, `travel_date`, `country`, `visa_type`, `no_of_adults`, `no_of_children`, `no_of_infants`, `residence`, `phone`, `email`, `created_at`) VALUES
(1, 'Sai Satish', '22-03-2022', 'India', 'Business', '1', '1', '2', 'jkbhigu', '9948899374', 'abcd@gmail.com', '1648065771'),
(2, 'AMULYA', '06-04-2022', 'India', 'Tourist', '2', '2', '2', 'fgdh', '07799688666', 'amulyadott@gmail.com', '1649070954'),
(3, 'Sai Satish', '27-04-2022', 'India', 'Business', '3', '2', '1', 'jkbhigu', '9948899374', 'saisatishadiraju@gmail.com', '1649323569'),
(4, 'AMULYA', '06-04-2022', 'India', 'Tourist', '5', '2', '0', 'dfdhh', '07799688666', 'amulyadott@gmail.com', '1649673361');

-- --------------------------------------------------------

--
-- Table structure for table `visa_why_choose`
--

CREATE TABLE `visa_why_choose` (
  `id` int(11) NOT NULL,
  `title` varchar(60) NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `visa_why_choose`
--

INSERT INTO `visa_why_choose` (`id`, `title`, `image`) VALUES
(1, 'Visa for all countries', 'a8e4681a411d5a0b3b9d7697366091b8.png'),
(2, '98% Success rate', '2191d82fc79fe32680175a33d136bf17.png'),
(3, 'End to End Assistance', '1235e804e19bc1e26b3135a261ac79ad.png'),
(4, 'Experience Visa Professionals', 'dcfcc17bcd4e44dc7783b706aef5e33d.png'),
(5, 'Secure & Classified', '3a37e6581d1100b48d9e9b79e743aacc.png');

-- --------------------------------------------------------

--
-- Table structure for table `why_us`
--

CREATE TABLE `why_us` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `image` varchar(155) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `why_us`
--

INSERT INTO `why_us` (`id`, `title`, `image`) VALUES
(1, '24/7 CUSTOMER<br />SUPPORT', '7e01e3545fd2cf248422f1d6724272fe.png'),
(2, 'TOUR MANAGER<br />ASSISTANCE', '2eb094cd7149dc28e60358b6ab6f3006.png'),
(3, 'CUSTOMIZED<br />TRAVEL PACKAGES', '07653f0bbfde390d6547ea30b8aa2c4f.png'),
(4, 'NO HIDDEN<br />CHARGES', '34d9a2dadbc205e3b8cf9756c11f1c72.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `access_rights`
--
ALTER TABLE `access_rights`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `admin_dashboard_main_menu`
--
ALTER TABLE `admin_dashboard_main_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_dashboard_sub_menu`
--
ALTER TABLE `admin_dashboard_sub_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `backpack_countries`
--
ALTER TABLE `backpack_countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `backpack_enquiries`
--
ALTER TABLE `backpack_enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `backpack_view`
--
ALTER TABLE `backpack_view`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `backpack_zones`
--
ALTER TABLE `backpack_zones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog`
--
ALTER TABLE `blog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `careers`
--
ALTER TABLE `careers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `careers_form`
--
ALTER TABLE `careers_form`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `check_ip`
--
ALTER TABLE `check_ip`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cms_pages`
--
ALTER TABLE `cms_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback_form`
--
ALTER TABLE `feedback_form`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `flights_content`
--
ALTER TABLE `flights_content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `flights_form`
--
ALTER TABLE `flights_form`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `folder_images`
--
ALTER TABLE `folder_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `form_images`
--
ALTER TABLE `form_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `getin_touch`
--
ALTER TABLE `getin_touch`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `header_backgrounds`
--
ALTER TABLE `header_backgrounds`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_page_headings`
--
ALTER TABLE `home_page_headings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manage_cities`
--
ALTER TABLE `manage_cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meta_content`
--
ALTER TABLE `meta_content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `most_popular`
--
ALTER TABLE `most_popular`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `national_holidays`
--
ALTER TABLE `national_holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `others`
--
ALTER TABLE `others`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `our_achievements`
--
ALTER TABLE `our_achievements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `our_existence`
--
ALTER TABLE `our_existence`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `our_services`
--
ALTER TABLE `our_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `piligrime_packages`
--
ALTER TABLE `piligrime_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `privacy_policy`
--
ALTER TABLE `privacy_policy`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `related_events`
--
ALTER TABLE `related_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tourpackage_images`
--
ALTER TABLE `tourpackage_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tour_packages`
--
ALTER TABLE `tour_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tour_packages_enquiry`
--
ALTER TABLE `tour_packages_enquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tour_programs`
--
ALTER TABLE `tour_programs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `university_images`
--
ALTER TABLE `university_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visa`
--
ALTER TABLE `visa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visa_enquiry`
--
ALTER TABLE `visa_enquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visa_why_choose`
--
ALTER TABLE `visa_why_choose`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `why_us`
--
ALTER TABLE `why_us`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about`
--
ALTER TABLE `about`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_dashboard_main_menu`
--
ALTER TABLE `admin_dashboard_main_menu`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `admin_dashboard_sub_menu`
--
ALTER TABLE `admin_dashboard_sub_menu`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `backpack_countries`
--
ALTER TABLE `backpack_countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `backpack_enquiries`
--
ALTER TABLE `backpack_enquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `backpack_view`
--
ALTER TABLE `backpack_view`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `backpack_zones`
--
ALTER TABLE `backpack_zones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `blog`
--
ALTER TABLE `blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `careers`
--
ALTER TABLE `careers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `careers_form`
--
ALTER TABLE `careers_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `check_ip`
--
ALTER TABLE `check_ip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `cms_pages`
--
ALTER TABLE `cms_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `feedback_form`
--
ALTER TABLE `feedback_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `flights_content`
--
ALTER TABLE `flights_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `flights_form`
--
ALTER TABLE `flights_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `folder_images`
--
ALTER TABLE `folder_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `form_images`
--
ALTER TABLE `form_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `getin_touch`
--
ALTER TABLE `getin_touch`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `header_backgrounds`
--
ALTER TABLE `header_backgrounds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `home_page_headings`
--
ALTER TABLE `home_page_headings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `manage_cities`
--
ALTER TABLE `manage_cities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `meta_content`
--
ALTER TABLE `meta_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `most_popular`
--
ALTER TABLE `most_popular`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `national_holidays`
--
ALTER TABLE `national_holidays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `others`
--
ALTER TABLE `others`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `our_achievements`
--
ALTER TABLE `our_achievements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `our_existence`
--
ALTER TABLE `our_existence`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `our_services`
--
ALTER TABLE `our_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `piligrime_packages`
--
ALTER TABLE `piligrime_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `privacy_policy`
--
ALTER TABLE `privacy_policy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `related_events`
--
ALTER TABLE `related_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tourpackage_images`
--
ALTER TABLE `tourpackage_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `tour_packages`
--
ALTER TABLE `tour_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `tour_packages_enquiry`
--
ALTER TABLE `tour_packages_enquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tour_programs`
--
ALTER TABLE `tour_programs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=218;

--
-- AUTO_INCREMENT for table `university_images`
--
ALTER TABLE `university_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `videos`
--
ALTER TABLE `videos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `visa`
--
ALTER TABLE `visa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `visa_enquiry`
--
ALTER TABLE `visa_enquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `visa_why_choose`
--
ALTER TABLE `visa_why_choose`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `why_us`
--
ALTER TABLE `why_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
