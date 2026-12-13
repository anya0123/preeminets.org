-- Migration 02: Populate unique SEO searchDescription metadata across all 15 presses
-- and ensure Google Scholar + Dublin Core indexing plugins remain enabled.

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM `press_settings` WHERE `setting_name` = 'searchDescription' AND `locale` = 'en' AND `press_id` BETWEEN 2 AND 16;

INSERT INTO `press_settings` (`press_id`, `locale`, `setting_name`, `setting_value`) VALUES
(2, 'en', 'searchDescription', 'Peer-reviewed open-access academic books and research monographs advancing technical innovation and global welfare at Preeminent Research Publication.'),
(3, 'en', 'searchDescription', 'Technical monographs and engineering publications exploring mechanical design, aerospace systems, and applied innovation at Preeminent Gearwings.'),
(4, 'en', 'searchDescription', 'Scholarly books and peer-reviewed technical studies in computer science, engineering, and applied physical sciences.'),
(5, 'en', 'searchDescription', 'Peer-reviewed monographs and clinical research publications in medicine, biotechnology, public health, and biological sciences.'),
(6, 'en', 'searchDescription', 'Creative engineering storytelling, DIY maker guides, and grassroots innovation publications from Preeminent Tinker Tales.'),
(7, 'en', 'searchDescription', 'Academic training resources, skill development guides, and research mentorship publications from Preeminent Research Academy and Career Development Center.'),
(8, 'en', 'searchDescription', 'Publications exploring automotive engineering, mobility innovation, smart systems, and mechanical design at Preeminent Auto Magic World.'),
(9, 'en', 'searchDescription', 'Early STEM education books, science activities, and illustrated learning resources for young readers from Whirlie Gear Kids.'),
(10, 'en', 'searchDescription', 'Peer-reviewed graphic novels, comics, and sequential art research publications from Preeminent''s International Journal of Graphic Novels and Comics.'),
(11, 'en', 'searchDescription', 'Authoritative news bulletins, research highlights, academic milestones, and institutional updates from Preeminent News Bulletin.'),
(12, 'en', 'searchDescription', 'Recognizing distinguished scholarly achievement, lifetime research contributions, and global technical leadership.'),
(13, 'en', 'searchDescription', 'Kinetic engineering publications, motion studies, and creative mechanical design monographs from Preeminent''s Moving Marvels.'),
(14, 'en', 'searchDescription', 'Robotics, coding, and computational thinking books and learning guides for young innovators from Wizkidz Automata.'),
(15, 'en', 'searchDescription', 'Peer-reviewed monographs exploring culture, history, socio-economic development, ethics, and human society.'),
(16, 'en', 'searchDescription', 'Interdisciplinary flagship periodical translating technical research and social welfare insights for academics, policymakers, and curious readers.');

UPDATE `plugin_settings` SET `setting_value` = '1'
WHERE `plugin_name` IN ('googlescholarplugin', 'dublincoremetaplugin') AND `setting_name` = 'enabled';

UPDATE `author_affiliation_settings`
SET `setting_value` = REPLACE(REPLACE(`setting_value`, 'Cariier Development', 'Career Development'), 'Carrier Development', 'Career Development')
WHERE `setting_name` = 'name' AND (`setting_value` LIKE '%Cariier Development%' OR `setting_value` LIKE '%Carrier Development%');

UPDATE `user_settings`
SET `setting_value` = REPLACE(REPLACE(`setting_value`, 'Cariier Development', 'Career Development'), 'Carrier Development', 'Career Development')
WHERE `setting_name` = 'affiliation' AND (`setting_value` LIKE '%Cariier Development%' OR `setting_value` LIKE '%Carrier Development%');

COMMIT;
