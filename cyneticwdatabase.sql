/*
SQLyog Community Edition- MySQL GUI v5.22a
Host - 5.0.19-nt : Database - cybernetics
*********************************************************************
Server version : 5.0.19-nt
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

create database if not exists `cybernetics`;

USE `cybernetics`;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `agent` */

DROP TABLE IF EXISTS `agent`;

CREATE TABLE `agent` (
  `UserID` varchar(50) NOT NULL default '',
  `uname` varchar(50) NOT NULL default '',
  `pass` varchar(50) default NULL,
  `FirstName` varchar(100) default NULL,
  `LastName` varchar(100) default NULL,
  `Gender` varchar(25) default NULL,
  `DOB` varchar(25) default NULL,
  `ContactNo` varchar(15) default NULL,
  `EmailID` varchar(100) default NULL,
  `Address` varchar(200) default NULL,
  `City` varchar(100) default NULL,
  `PinCode` varchar(10) default NULL,
  `State` varchar(100) default NULL,
  `Country` varchar(100) default NULL,
  `image` varchar(500) default NULL,
  `status` varchar(100) default 'false'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `agent` */

insert  into `agent`(`UserID`,`uname`,`pass`,`FirstName`,`LastName`,`Gender`,`DOB`,`ContactNo`,`EmailID`,`Address`,`City`,`PinCode`,`State`,`Country`,`image`,`status`) values ('USR-00007','raju','raju','Raju','Singh','Male','13-04-2024','955868958','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302610495437.jpg','false'),('USR-00012','saa','saa','aaaa','aaa','Male','12-07-2024','67676767676','6vdf','fdfdf','Delhi','4545','fgf','America','UserImage_1310750205687.jpg','false'),('USR-00010','santosh','123','santosh','kumar','Male','17-06-2024','952314765656','cv','vc','Delhi','9635','cvcv','Australia','UserImage_1308970473203.jpg','false'),('USR-00006','somil','somil','SomilL','Lohani','Male','20-04-2024','9555821757','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302424396968.jpg','false'),('STU-00004','ranjeet','kumar','ranjeet','kumar','Male','19-07-2024','5454567676','hjhjk@gmail.com','kjfkdj','Delhi','5454','fg','America','UserImage_1311184236093.jpg','false'),('STU-00007','santosh','123','santosh','kumar','Male','','8010041439','sk91440@gmail.com','','Delhi','110045','up','India','UserImage_1311309063890.jpg','false'),('STU-00011','sachin','sachin','Sachin','kumar','Male','09-08-2024','85904954954','sachin@gamil.ocm','kfjdjf','Delhi','1111','jfhdj','India','UserImage_1314658972515.jpg','false'),('STU-00014','as','as','aaaas','','Select','','','','','Select','','','Select','UserImage_1321118125031.jpg','false'),('Agent-00001','xx','xx','xx','xx','Select','','','','','Gurgoan','','','America','UserImage_1321159707671.jpg','false'),('Agent-00002','kk','kk','kk','kk','Select','','','','','Select','','','Select','UserImage_1321125952281.jpg','false'),('Agent-00003','a','a','a','a','Male','09-02-2024','234567','ghgfg','fgfg','Delhi','455454','fgffg','Australia','UserImage_1328852753186.jpg','false');

/*Table structure for table `auto_gen_id` */

DROP TABLE IF EXISTS `auto_gen_id`;

CREATE TABLE `auto_gen_id` (
  `form_name` varchar(100) NOT NULL default '',
  `prefix_id` varchar(50) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `auto_gen_id` */

insert  into `auto_gen_id`(`form_name`,`prefix_id`) values ('signup','STU-00014'),('chief','Chief-00004'),('agent','Agent-00003'),('citizen','Citizen-00010'),('payment','DRAFT-00005'),('gift','Gift-00004'),('feed','Feed-00002'),('evi','Evi-00001'),('job','Job-00001'),('case','Case-00001'),('faq','Faq-00001');

/*Table structure for table `chatting` */

DROP TABLE IF EXISTS `chatting`;

CREATE TABLE `chatting` (
  `id` varchar(100) default NULL,
  `sid` varchar(100) default NULL,
  `mess` varchar(100) default NULL,
  `date` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `chatting` */

insert  into `chatting`(`id`,`sid`,`mess`,`date`) values ('a','kk','fgh','2024-02-09 21:53:05'),('kk','a','gbh','2024-02-09 21:53:25');

/*Table structure for table `chief` */

DROP TABLE IF EXISTS `chief`;

CREATE TABLE `chief` (
  `UserID` varchar(50) NOT NULL default '',
  `uname` varchar(50) NOT NULL default '',
  `pass` varchar(50) default NULL,
  `FirstName` varchar(100) default NULL,
  `LastName` varchar(100) default NULL,
  `Gender` varchar(25) default NULL,
  `DOB` varchar(25) default NULL,
  `ContactNo` varchar(15) default NULL,
  `EmailID` varchar(100) default NULL,
  `Address` varchar(200) default NULL,
  `City` varchar(100) default NULL,
  `PinCode` varchar(10) default NULL,
  `State` varchar(100) default NULL,
  `Country` varchar(100) default NULL,
  `image` varchar(500) default NULL,
  `status` varchar(100) default 'false'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `chief` */

insert  into `chief`(`UserID`,`uname`,`pass`,`FirstName`,`LastName`,`Gender`,`DOB`,`ContactNo`,`EmailID`,`Address`,`City`,`PinCode`,`State`,`Country`,`image`,`status`) values ('USR-00007','raju','raju','Raju','Singh','Male','13-04-2024','955868958','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302610495437.jpg','false'),('USR-00012','saa','saa','aaaa','aaa','Male','12-07-2024','67676767676','6vdf','fdfdf','Delhi','4545','fgf','America','UserImage_1310750205687.jpg','false'),('USR-00010','santosh','123','santosh','kumar','Male','17-06-2024','952314765656','cv','vc','Delhi','9635','cvcv','Australia','UserImage_1308970473203.jpg','false'),('USR-00006','somil','somil','SomilL','Lohani','Male','20-04-2024','9555821757','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302424396968.jpg','false'),('STU-00004','ranjeet','kumar','ranjeet','kumar','Male','19-07-2024','5454567676','hjhjk@gmail.com','kjfkdj','Delhi','5454','fg','America','UserImage_1311184236093.jpg','false'),('STU-00007','santosh','123','santosh','kumar','Male','','8010041439','sk91440@gmail.com','','Delhi','110045','up','India','UserImage_1311309063890.jpg','false'),('STU-00011','sachin','sachin','Sachin','kumar','Male','09-08-2024','85904954954','sachin@gamil.ocm','kfjdjf','Delhi','','jfhdj','America','UserImage_1314658972515.jpg','false'),('STU-00014','as','as','aaaas','','Select','','','','','Select','','','Select','UserImage_1321118125031.jpg','false'),('Chief-00001','cv','cv','','','Select','','','','','Select','','','Select','UserImage_1321118886703.jpg','false'),('Chief-00002','zc','zc','zc','zc','Female','12-11-2024','454545','vbvbv','sd','Select','','','Select','UserImage_1321119060875.jpg','false'),('Chief-00003','jj','jj','jj','jj','Male','25-11-2024','','','','Select','','','Select','UserImage_1321125886968.jpg','false'),('Chief-00004','a','a','a','a','Male','09-02-2024','12234344455','ggg','s','Delhi','4444','jkkj','Australia','UserImage_1328852664453.jpg','false');

/*Table structure for table `citizen` */

DROP TABLE IF EXISTS `citizen`;

CREATE TABLE `citizen` (
  `UserID` varchar(50) NOT NULL default '',
  `uname` varchar(50) NOT NULL default '',
  `pass` varchar(50) default NULL,
  `FirstName` varchar(100) default NULL,
  `LastName` varchar(100) default NULL,
  `Gender` varchar(25) default NULL,
  `DOB` varchar(25) default NULL,
  `ContactNo` varchar(15) default NULL,
  `EmailID` varchar(100) default NULL,
  `Address` varchar(200) default NULL,
  `City` varchar(100) default NULL,
  `PinCode` varchar(10) default NULL,
  `State` varchar(100) default NULL,
  `Country` varchar(100) default NULL,
  `image` varchar(1000) default NULL,
  `status` varchar(100) default 'false',
  `thumb` varchar(1000) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `citizen` */

insert  into `citizen`(`UserID`,`uname`,`pass`,`FirstName`,`LastName`,`Gender`,`DOB`,`ContactNo`,`EmailID`,`Address`,`City`,`PinCode`,`State`,`Country`,`image`,`status`,`thumb`) values ('Citizen-00001','df','df','df','','Select','','','','','Select','','','Select','UserImage_1321124353031.jpg','false',NULL),('Citizen-00002','a','a','a','a','Male','09-02-2024','334334444444','dcdd','ss','Delhi','454545','ffffffff','Australia','UserImage_1328852905589.jpg','false',NULL),('Citizen-00003','b','b','b','b','Male','','','','','Select','','','Select','UserImage_1328982431459.jpg','false',NULL),('Citizen-00004','kkk','kkk','kkk','kkk','Female','11-02-2024','','','','Select','','','Select','UserImage_1328982684190.JPG','false',NULL),('Citizen-00005','dc','dc','ccc','ccc','Male','11-02-2024','44444444444444','dffd','f','Gurgoan','44444','ffffffff','America','UserImage_1328983200768.jpg','false','UserImage_1328983200768.JPG'),('Citizen-00006','bb','bb','bb','bb','Female','11-02-2024','','','','Select','','','Select','UserImage_1328983425777.jpg','false','UserImage_1328983425777.JPG'),('Citizen-00007','asd','asd','asd','asd','Female','11-02-2024','','','','Select','','','Select','UserImage_1328984375247.jpg','false','UserImage_1328984375247.JPG'),('Citizen-00008','qw','qw','qw','qw','Female','11-02-2024','12234344455','dffd','sssssss','Gurgoan','22222','d','Australia','UserImage_1328984759662.jpg','false','UserImage_1328984759662.JPG'),('Citizen-00009','sss','sss','sss','sss','Female','11-02-2024','','','','Select','','','Select','UserImage_1328985194077.jpg','false','UserImage_1328985194077.JPG'),('Citizen-00010','aaa','aaa','aaaa','aaaa','Male','','','','','Select','','','Select','UserImage_1328985400013.JPG','false',NULL);

/*Table structure for table `createcase` */

DROP TABLE IF EXISTS `createcase`;

CREATE TABLE `createcase` (
  `UserID` varchar(100) default NULL,
  `Image` varchar(100) default NULL,
  `agent` varchar(100) default NULL,
  `casename` varchar(100) default NULL,
  `cdate` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `createcase` */

insert  into `createcase`(`UserID`,`Image`,`agent`,`casename`,`cdate`) values ('Case-00001','UserImage_1328852531479.doc','raju','marder','09-02-2024'),('Case-00001','UserImage_1328853346040.doc','a','sdsd','16-02-2024');

/*Table structure for table `evidance` */

DROP TABLE IF EXISTS `evidance`;

CREATE TABLE `evidance` (
  `userid` varchar(100) default NULL,
  `Image` varchar(100) default NULL,
  `name` varchar(100) default NULL,
  `casename` varchar(100) default NULL,
  `date` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `evidance` */

insert  into `evidance`(`userid`,`Image`,`name`,`casename`,`date`) values ('Evi-00001','UserImage_1328986286797.sql','qw','hhh','2024-02-11 10:51:26');

/*Table structure for table `faq` */

DROP TABLE IF EXISTS `faq`;

CREATE TABLE `faq` (
  `id` varchar(100) default NULL,
  `name` varchar(100) default NULL,
  `tip` varchar(100) default NULL,
  `date` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `faq` */

insert  into `faq`(`id`,`name`,`tip`,`date`) values ('Faq-00001','a','mhat is java','2024-02-09 21:49:46');

/*Table structure for table `ministry` */

DROP TABLE IF EXISTS `ministry`;

CREATE TABLE `ministry` (
  `uname` varchar(100) default NULL,
  `pass` varchar(100) default NULL,
  `image` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `ministry` */

insert  into `ministry`(`uname`,`pass`,`image`) values ('a','a',NULL);

/*Table structure for table `onlinejob` */

DROP TABLE IF EXISTS `onlinejob`;

CREATE TABLE `onlinejob` (
  `UserID` varchar(100) default NULL,
  `Image` varchar(100) default NULL,
  `uname` varchar(100) default NULL,
  `pass` varchar(100) default NULL,
  `FirstName` varchar(100) default NULL,
  `LastName` varchar(100) default NULL,
  `Gender` varchar(100) default NULL,
  `DOB` varchar(100) default NULL,
  `ContactNo` varchar(100) default NULL,
  `EmailID` varchar(100) default NULL,
  `Address` varchar(100) default NULL,
  `City` varchar(100) default NULL,
  `PinCode` varchar(100) default NULL,
  `State` varchar(100) default NULL,
  `Country` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `onlinejob` */

insert  into `onlinejob`(`UserID`,`Image`,`uname`,`pass`,`FirstName`,`LastName`,`Gender`,`DOB`,`ContactNo`,`EmailID`,`Address`,`City`,`PinCode`,`State`,`Country`) values ('Job-00001','UserImage_1328853032932.jpg','a','ffff','sss','ss','Male','09-02-2024','334334444444','ss','jjk','jk','',NULL,'jk');

/*Table structure for table `reply` */

DROP TABLE IF EXISTS `reply`;

CREATE TABLE `reply` (
  `id` varchar(100) default NULL,
  `comment` varchar(100) default NULL,
  `by1` varchar(100) default NULL,
  `date` varchar(100) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `reply` */

insert  into `reply`(`id`,`comment`,`by1`,`date`) values ('Faq-00001','java is language','kk','2024-02-09 21:54:14');

/*Table structure for table `signup` */

DROP TABLE IF EXISTS `signup`;

CREATE TABLE `signup` (
  `UserID` varchar(50) NOT NULL default '',
  `uname` varchar(50) NOT NULL default '',
  `pass` varchar(50) default NULL,
  `FirstName` varchar(100) default NULL,
  `LastName` varchar(100) default NULL,
  `Gender` varchar(25) default NULL,
  `DOB` varchar(25) default NULL,
  `ContactNo` varchar(15) default NULL,
  `EmailID` varchar(100) default NULL,
  `Address` varchar(200) default NULL,
  `City` varchar(100) default NULL,
  `PinCode` varchar(10) default NULL,
  `State` varchar(100) default NULL,
  `Country` varchar(100) default NULL,
  `image` varchar(500) default NULL,
  `status` varchar(100) default 'false'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `signup` */

insert  into `signup`(`UserID`,`uname`,`pass`,`FirstName`,`LastName`,`Gender`,`DOB`,`ContactNo`,`EmailID`,`Address`,`City`,`PinCode`,`State`,`Country`,`image`,`status`) values ('USR-00007','raju','raju','Raju','Singh','Male','13-04-2024','955868958','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302610495437.jpg','false'),('USR-00012','saa','saa','aaaa','aaa','Male','12-07-2024','67676767676','6vdf','fdfdf','Delhi','4545','fgf','America','UserImage_1310750205687.jpg','false'),('USR-00010','santosh','123','santosh','kumar','Male','17-06-2024','952314765656','cv','vc','Delhi','9635','cvcv','Australia','UserImage_1308970473203.jpg','false'),('USR-00006','somil','somil','SomilL','Lohani','Male','20-04-2024','9555821757','kant975@gmail.com','Na','Delhi','110018','Delhi','India','UserImage_1302424396968.jpg','false'),('STU-00004','ranjeet','kumar','ranjeet','kumar','Male','19-07-2024','5454567676','hjhjk@gmail.com','kjfkdj','Delhi','5454','fg','America','UserImage_1311184236093.jpg','false'),('STU-00007','santosh','123','santosh','kumar','Male','','8010041439','sk91440@gmail.com','','Delhi','110045','up','India','UserImage_1311309063890.jpg','false'),('STU-00011','sachin','sachin','Sachin','kumar','Male','09-08-2024','85904954954','sachin@gamil.ocm','kfjdjf','Delhi','','jfhdj','America','UserImage_1314658972515.jpg','false'),('STU-00014','as','as','aaaas','','Select','','','','','Select','','','Select','UserImage_1321118125031.jpg','false');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
