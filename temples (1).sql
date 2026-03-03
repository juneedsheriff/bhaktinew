-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 103.21.58.6:3306
-- Generation Time: Feb 26, 2026 at 10:48 AM
-- Server version: 8.0.39
-- PHP Version: 8.4.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kalyafbj_bhakti-latest`
--

-- --------------------------------------------------------

--
-- Table structure for table `temples`
--

CREATE TABLE `temples` (
  `index_id` int NOT NULL,
  `banner` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `my_stery` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `god_id` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `temple_age` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `temple_place` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `log_date` date NOT NULL,
  `sthalam` longtext COLLATE utf8mb4_general_ci NOT NULL,
  `puranam` longtext COLLATE utf8mb4_general_ci NOT NULL,
  `photos` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `varnam` text COLLATE utf8mb4_general_ci NOT NULL,
  `highlights` text COLLATE utf8mb4_general_ci NOT NULL,
  `sevas` text COLLATE utf8mb4_general_ci NOT NULL,
  `open_time` time NOT NULL,
  `close_time` time NOT NULL,
  `gallery_image` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `video_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_thumbnail` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `country` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `state` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `town` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `lat` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `lang` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `order_by` int NOT NULL,
  `speciality` text COLLATE utf8mb4_general_ci NOT NULL,
  `time` text COLLATE utf8mb4_general_ci NOT NULL,
  `speciality_title` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('approved','unapproved') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `temples`
--

INSERT INTO `temples` (`index_id`, `banner`, `my_stery`, `god_id`, `title`, `temple_age`, `temple_place`, `log_date`, `sthalam`, `puranam`, `photos`, `varnam`, `highlights`, `sevas`, `open_time`, `close_time`, `gallery_image`, `video_url`, `video_thumbnail`, `country`, `state`, `city`, `town`, `address`, `lat`, `lang`, `order_by`, `speciality`, `time`, `speciality_title`, `status`) VALUES
(53, '1735638300.jpg', '1', '4', 'Sri Varasidhi Vinayaka Swamy Temple 2', '1336', '', '2025-11-15', '<p>The temple was constructed in the early 11th century CE by the Chola king Kulothunga Chola andwas expanded further in 1336 by the Emperors of Vijayanagara.</p>\r\n\r\n<p><img alt=\"Kanipakam temple to get a makeover\" src=\"https://assets.thehansindia.com/h-upload/2021/06/11/1081675-kanipakam.webp\" style=\"height:180px; width:300px\" /></p>\r\n', '<p> As per legend, it is believed that the deity is Swayambhu. The deity is seen in the well, full of water always.The history of this temple is worth knowing fact. About a 1000 years ago, there lived three physically-disabled brothers. While one of the brothers was blind, the other was dumb and the third was deaf.</p>\r\n\r\n<p>They earned their modest living by cultivating a small piece of land close to Viharapuri village.On a certain day, when one of the brothers was irrigating the land and the other two were drawing the water from a well using the Piccota System.During the task, to their utter dismay,they discovered that the water of the well had dried up.</p>\r\n\r\n<p>One of the brothers got down the well and began digging its bed with an iron spade. Soon after commencing this job, he was awe-struck to realise that his spade has been floundering about in the waters and hitting a stone-like object underneath. Whent he brothers saw blood oozing  out from the stone formation, they were astounded to behold the miracle.</p>\r\n\r\n<p>In no time, the blood mixed with the entire water in the well in such a way that there was no difference between the two.Meanwhile, the brothers got blessed by the divine sight and got rid of their former physical defects. When the news of these events reached the ears of the villagers, they rushed towards the well and tried hard to deepen the well.</p>\r\n\r\n<p>Their endeavour, however, bore no fruit because a self-manifested idol of LordGanesha showed itself to them.Stunned beyond words with the divine revelation, the villagers offered loads of coconuts and other love offerings to the self-manifested idol,along with their humble prayers.The coconut water started flowing into a stream, to a distance of more than one and a quarter acres.</p>\r\n\r\n<p>This phenomenon led to the coinage of the word “Kanipakam” where\"Kani\" means wet land and \"Pakam\" means flow of water into wet land.Till this day, the idol lies in its original place, that is, in the well from beneath it had sprung. The waters of the holywell never dry up,thus signifying the immortality of the Divine Power. In the monsoons, the well overflows with the sanctified water, and it is offered to the devotees as theertham.</p>\r\n', '1763201585.jpg', '<p>An unbelievable truth about the divine image of Lord Vinayaka of Kanipakam is that the idol is reportedly growing in size with the passage of time. Currently, only the knees and abdomen of the idol are visible. The testimony to the fact is the silver kavacham (armour) offered to the idol by one of the ardent devotees about fifty years ago, which does not fit the idol today</p>\r\n\r\n<p>The self-manifested idol of Ganpati of Kanipakam is the lord of justice himself. Interestingly, several people have been visiting the temple since a long time to resolve mutual strife by taking a dip in the sacred waters of the temple tank and swear before the idol of the deity.</p>\r\n\r\n<p>There have been cases when the sinner accepts his faults immediately after taking the holy dip and even before stepping into the “court of justice” or the inner chambers ofthe temple. Such is the power of Sri Varasiddhi Vinayaka and his glory is worthy of being sung in every corner of the globe.</p>\r\n\r\n<p> Another interesting aspect of Kanipakam is the Bahuda River, which flows near the Sri Varsiddhi Vinayaka Temple. Long ago, as a story goes,there were two brothers Sankha and Likhita. One day, they started for a pilgrimage to Kanipakam. Due to the arduous journey,Likhita was very hungry.He ignored the advice of his elder sibling and plucked a mango for his meal from the nearby mangrove without the permission of its owner. Sankha reported the issue to the king of that place and asked for a punishment befitting Likhita’s sin committed during the pilgrimage.</p>\r\n\r\n<p>The ruler chopped off both the arms of Likhita as a punishment. When the two brothers reached Kanipakam and took a dip in its sacred waters an amazing miracle happened.To the astonishment of two brothers, the chopped arms of Likhita were restored. Soon after this incident, the ruler of that place named the river as Bahuda(“Bahu” means arms and “Da” means giver.</p>\r\n', '<p>The self-manifested idol of Ganpati of Kanipakam divine image of Lord Vinayaka of Kanipakam </p>\r\n\r\n<p>The Bahuda River, which flows near the Sri Varsiddhi Vinayaka Temple</p>\r\n\r\n<p>Sacred waters of the temple tank</p>\r\n', '<p>4:00 AM – 5:00 AM Suprabhatham and BinduTheerthabhishekam</p>\r\n\r\n<p>5: 00 AM – 5:30 AM Nijaroopa Darshanam</p>\r\n\r\n<p>5:30 AM – 6:00 AM Special Abhishekam</p>\r\n\r\n<p>6:00 AM – 7:30 AM Sarva Darshanam</p>\r\n\r\n<p>7:30 AM – 8:00 AM Ksheera Abhishekam</p>\r\n\r\n<p>8:00 AM – 9:00 AM Sarva Darshanam</p>\r\n\r\n<p>9:00 AM – 10:00 AM Special Abhishekam</p>\r\n\r\n<p>10:00 AM – 11:00 AM Sarva Darshanam</p>\r\n\r\n<p>11:00 AM – 12:00 Noon Special Abhishekam</p>\r\n\r\n<p>12:00 Noon – 4:30 PM Sarva Darshanam</p>\r\n\r\n<p>4:30 PM – 5:00 PM Nijaroopa Darshanam</p>\r\n\r\n<p>5:00 PM – 5:30 PM Pramanaalu</p>\r\n\r\n<p>5:30 PM – 5:45 PM Suddhi (Temple Cleaning)</p>\r\n\r\n<p>5:45 PM – 6:15 PM Ksheera Abhishekam</p>\r\n\r\n<p>6:15 PM – 6:45 PM Maha Harathi</p>\r\n\r\n<p>6:45 PM – 9:00 PM Sarva Darshanam</p>\r\n\r\n<p>9:00 PM – 9:30 PM Ekantha Seva</p>\r\n', '00:00:00', '00:00:00', '1734760023_6766565792289.jpg,1734760023_676656579253f.jpg,1734760023_6766565792654.jpg,1734760023_676656579279f.jpg,1734760023_676656579296b.jpg,,1734760023_6766565792c43.j,1763202092_6918542cef095.jp', NULL, NULL, 'IN', '5327', '154095', '50', 'Swayambhu Sri Varasiddhi Vinayaka Swamy vari Devasthanam, Kanipakam, Irala Mandal - 517131, Chittoor', '15.806232', '78.041971', 0, '<p>The idol is growing in size with the passage of time.Sri Varasiddi Vinayaka&#39;s swayambhu idol is believed to be the defender of truth. Disputes between people are resolved by taking an oath. It is a regular practice for the people of this region to take a holy bath in the temple tank and swear before the lord to prove their innocence.</p>\r\n', ' <ul class=\"timing-list\">\r\n                                        <li><span class=\"day-name\">Monday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                        <li><span class=\"day-name\">Tuesday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                        <li><span class=\"day-name\">Wednesday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                        <li><span class=\"day-name\">Thursday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                        <li><span class=\"day-name\">Friday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                        <li><span class=\"day-name\">Saturday</span><span class=\"time-range\">4:00 AM – 9:30 PM</span></li>\r\n                                    </ul>', 'Swayambhu Temples', 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `temple_videos`
--

CREATE TABLE `temple_videos` (
  `index_id` int NOT NULL AUTO_INCREMENT,
  `temple_id` int NOT NULL,
  `video_url` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `video_thumbnail` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`index_id`),
  KEY `temple_id` (`temple_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `temples`
--
ALTER TABLE `temples`
  ADD PRIMARY KEY (`index_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `temples`
--
ALTER TABLE `temples`
  MODIFY `index_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `temple_videos`
--
ALTER TABLE `temple_videos`
  MODIFY `index_id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
