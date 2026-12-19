
USE sehaty;
SET SQL_SAFE_UPDATES = 0;

SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Médecine générale');

INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Bademana Worgue Xavier','Boulevard Rahmouni Boualam, derrière la boucherie Mhaya, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697416'),
('Ousslim Abdelhamid','Polyclinique de la CNSS, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685049'),
('Mohammed Belfilali','P444+975, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708370'),
('Belhoussine Drissi Rachid Mohamed','Avenue Fayçal Ibn Abdelaziz, N°1, Oujda','valide',FALSE,NULL,@spec,NULL,'0611261827'),
('Azizi Nadia','N°3, Dhar Lamhalla, Rue E2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536745354'),
('Lakrad Othmane','197 Avenue Moulay Sliman, 2ème étage, appartement 3, Oujda','valide',FALSE,NULL,@spec,NULL,'0538919948'),
('Mansar Malika','39 Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536741265'),
('Mimouni Hanane','Lotissement Jenane Chark, N°99, Sadret Bouaamoud, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Ben Cherigui Mohammed','Résidence Saidi, angle rue Jakarta et Belhoussine, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Ben Elmostafa Abdelkhalek','55 Boulevard Lieutenant Bel Houcine, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689359'),
('Aouragh Amal','Hay Alhouda, rue Ibn Achrass, immeuble 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536748743'),
('Dendane Abdelkrim','28 Boulevard Hassan Loukili, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696737'),
('Margoum Ayoub','Angle rue Zellaka et boulevard Sidi Mohamed Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0764838816'),
('Boutkhil Mohammed','1 Boulevard Mohammed V, angle rue Mokhtar Jazouli, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682041'),
('Minhas Ferhat','63 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685670'),
('Houari Mohammed','3 Boulevard Jelloul Mohammed, Oujda','valide',FALSE,NULL,@spec,NULL,'0681346336'),
('Salmi Hossam','Boulevard Oued Eddahab, Oujda','valide',FALSE,NULL,@spec,NULL,'0536747134'),
('Elhakmi Najat','8 rue Ibnou El Khatib, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696960'),
('Alaoui Samira','Avenue Mohammed VI, Résidence Farah, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Benmansour Hassan','16 rue B, Lotissement Sabouni, Oujda','valide',FALSE,NULL,@spec,NULL,'0536515339'),
('Laaroussi Mimoun','15 Avenue Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536740327'),
('Chadmi Tijani','Boulevard Allal Ben Abdellah, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536789435'),
('Mesror Barek','Boulevard d’Ahfir, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Khattach Houssam','Immeuble 6, 2ème étage, N°4, Boulevard Mohammed Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536517414'),
('Atia Nouhaila','Boulevard Al Fahd, 59 rue El File, Oujda','valide',FALSE,NULL,@spec,NULL,'0538479501'),
('Arfaoui Atika','Boulevard Fayçal Ibn Abdul Aziz, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681144'),
('Bouabdellaoui Mohamed','4 rue Mahi Koudane, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686080'),
('Hoummada Anas','Centre de santé Oued Nachef, Oujda','valide',FALSE,NULL,@spec,NULL,'0668370786'),
('Benyahya Rachid','5 Avenue Youssef Ibn Tachafine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700201'),
('Chelqi Issam','Clinique Al Irfane, Boulevard Jelloul Mohamed N°7, Oujda','valide',FALSE,NULL,@spec,NULL,'0537674629'),
('El Kaouachi Mohammed','Boulevard Algérie, Lotissement Acharkia N°71, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Elamri Abdenbi','Boulevard Allal El Fassi, bâtiment B, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705933'),
('Meziyane Elmostafa','Immeuble des Habbous, Boulevard Al Maghreb Al Arabi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683860'),
('Mousa Najib','66 rue Massa, Lotissement Les Iris, 2ème étage, appartement 4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536532623'),
('Ramdane Noureddine','25 Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688976'),
('Elyakoubi Rajaa','Bloc 4, N°301, Oujda','valide',FALSE,NULL,@spec,NULL,'0536613843'),
('Tahri Karima','Lotissement Soltani N°1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536501450'),
('Saadi Mohammed','Rue Abou Hassan Al Marini, Résidence Al Kaoutar, appartement 14, Oujda','valide',FALSE,NULL,@spec,NULL,'0615155542'),
('Fellah Abderrezzak','N°24, Boulevard Bir Anzarane, Oujda','valide',FALSE,NULL,@spec,NULL,'0538511206'),
('Bouayad Samia','6 rue Tayret, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685708'),
('Brahim Bella','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684505'),
('El Idrissi El Hassani Rachid','704 Route Sidi Yahya, Lotissement Al Qods, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Elmimouni Omar','Boulevard Allal El Fassi, Bloc 27/2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691859'),
('Hannour Said','Rue 115 N°25, Koulouch, Oujda','valide',FALSE,NULL,@spec,NULL,'0536522257'),
('Rhaouti Fatima Zahra','22 Boulevard Allal El Fassi, Résidence Riad, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681807'),
('Bemmira Nadia','4 rue de Mahe, Porte 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685354'),
('Es Sadki Belkheir','Jorf Lakhdar, Route de Taza, Oujda','valide',FALSE,NULL,@spec,NULL,'0658449899'),
('Khatiri Nabil','74 rue Alwahda, Oujda','valide',FALSE,NULL,@spec,NULL,'0536692904'),
('Nouri Oumkeltoum','Hay Saada, rue Mostafa Skekar, N°26, Oujda','valide',FALSE,NULL,@spec,NULL,'0536530300'),
('Boushaba Kaoutar','Route de Taza, Résidence Al Kaoutar N°230, Hay Drafif, Oujda','valide',FALSE,NULL,@spec,NULL,'0536742728'),
('Elkaouachi Loubna','Hay Nahda, Lotissement Zarzane N°163, Oujda','valide',FALSE,NULL,@spec,NULL,'0536515252'),
('Benyamna Abdennasser','Hay Al Mostakbal, rue Doha 1, N°41, Oujda','valide',FALSE,NULL,@spec,NULL,'0537674629'),
('Sadki Mohammed','Avenue Mohammed VI, rue 1, N°1, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Gana Fadela','Hay El Andalous, Oujda','valide',FALSE,NULL,@spec,NULL,'0536500872'),
('Zakrite Ouafae','Polyclinique Arrahma, Oujda','valide',FALSE,NULL,@spec,NULL,'0667541933'),
('Bellouki Samia','Rue M Barek El Bekkay, Oujda','valide',FALSE,NULL,@spec,NULL,'0536511354'),
('Boujemaa Boudar','39 rue Moulay Youssef, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688563'),
('Bouazza Latifa','44 rue El Mourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704892'),
('Kaouachi Samiya','3 Boulevard Mohammed V, immeuble BCM, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682453'),
('Ouriemchi Aicha','15 Boulevard Abdellah Belhachemi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691505'),
('El Hamlili Ahmed','10 rue Bouroum, Hay Andalous, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682705'),
('Daoudi Faiza','69 Boulevard Mansour Dahbi, Hay Koulouj, Oujda','valide',FALSE,NULL,@spec,NULL,'0536521785'),
('Rassi Mustapha','Lotissement Laalej, rue A N°82, Oujda','valide',FALSE,NULL,@spec,NULL,'0536744687'),
('Harrou Hanane','Route de Taza, Lotissement Assalama, 1er étage, N°454, Oujda','valide',FALSE,NULL,@spec,NULL,'0535641001'),
('Serghini Zakia','19 rue de Casablanca, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686009'),
('Oudrhiri Zineb','Route de Taza, Oujda','valide',FALSE,NULL,@spec,NULL,'0536516673'),
('Yaakoubi Abdelhamid','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536523728'),
('Benchekroun Abdelkrim','Rue Oued Eddahab, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696789'),
('Chaieb Naima','119 rue Jakarta, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688081'),
('Mokaouim Khalid','Ryad Isly, quartier Marjane, Centre Oriental Al Kindy, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707081'),
('Mokhtari Mouna','M35H+V54, Oujda','valide',FALSE,NULL,@spec,NULL,'0622906789'),
('Keli Zaineb','Résidence Saidi, angle rue Jakarta et Lieutenant Belhoussine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707088'),
('Hammouti Ilyas','Boulevard Jakarta, immeuble 7, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0532084972'),
('El Arbi Zouhair','Hay Karsinti, rue 19 N°1, Hay Al Mohammadi, Oujda','valide',FALSE,NULL,@spec,NULL,'0532084972'),
('Ahmed Ahmadou','M4C4+9CM, Boulevard Abderrahim Bouabid, Oujda','valide',FALSE,NULL,@spec,NULL,'0661438771'),
('Mikou Najia','Boulevard Mouad Bnou Jabal, Oujda','valide',FALSE,NULL,@spec,NULL,'0536516633'),
('Lahlou Faiza','265 Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697053'),
('Aissaoui Hanane','9 Boulevard Zerktouni, rue Boukhari, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689455'),
('Houti Aicha','18 Lotissement Laalej, Route Sidi Yahya, Oujda','valide',FALSE,NULL,@spec,NULL,'0536503709'),
('Kaouachi Abdel Illah','Lotissement Salam N°356, Dhar Lamhalla, Oujda','valide',FALSE,NULL,@spec,NULL,'0536741126'),
('Rahmani Ouafae','186 Lotissement Al Wafae, Lazaret, Oujda','valide',FALSE,NULL,@spec,NULL,'0536745974'),
('Benkirane Lhoussine Mohamed','23 Avenue Allal El Fassi, Résidence Ryad, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685753');

-- ---------------------------------------------------------------------
-- 2.2  MÉDECINE INTERNE  (2)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Médecine interne');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('El Attar Nadia','Rue Chefchaouen, Résidence Mehdi N°2, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0615864131'),
('Alami Ali','63 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697991');

-- ---------------------------------------------------------------------
-- 2.3  CARDIOLOGIE  (25)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Cardiologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Agharbi Sanae','Rue Ibn Rochd, Immeuble Café Paradise, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536709191'),
('Elrabbani Wassim','Boulevard Idriss Al Akbar, angle Rue Arrazi, Immeuble Al Morabitine, 3ème étage, appartement N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536703154'),
('El Ouazzani Rachid','25 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688892'),
('Kadiri Sara','Boulevard Yacoub Al Mansour, Oujda','valide',FALSE,NULL,@spec,NULL,'0522054949'),
('Melhaoui Abdellatif','Boulevard Mohammed V, N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536703550'),
('Elkoutbi Abderrahim','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536335715'),
('Hdidou Youssef','CHU Mohammed VI, Avenue Thami Jilali, BP 4806, Oujda','valide',FALSE,NULL,@spec,NULL,'0536539100'),
('Kerzazi Hassan','Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705577'),
('Derraz Youssef','M3FJ+3G5, Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707004'),
('Chtayti Mekki','Rue Anoual, Résidence El Baraka, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689019'),
('Mouedder Fadoua','1er étage, Immeuble Badr, Boulevard Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0674706215'),
('Bechrouri Amar','24 Boulevard Youssef Ibn Tachfine, Appartement N°308, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704271'),
('Salhi Ahmed','7 Rue Ibn Sina, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684433'),
('Cherkaoui Samira','Résidence Riad Oujda, Avenue Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536654321'),
('Elhadi Hayat','5 Rue Chefchaouen, Immeuble Benchakou, 1er étage, N°7, Oujda','valide',FALSE,NULL,@spec,NULL,'0600314580'),
('Ghalem Amine','Immeuble Miraj, 2ème étage, N°5, Boulevard Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681919'),
('Bouabdella Ahmed','Boulevard Zerktouni, Immeuble Essaada B, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700800'),
('Babakhouya Abdeladim','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0666877585'),
('Drissi Kamili Hassan','Rue Moulay Ahmed Lagrari, Immeuble Mounia, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708760'),
('Benali Elhassani','18 Boulevard Youssef Ibn Tachfine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702285'),
('El Aidi Farid','Clinique Badr, Lotissement La Colline, Hay Al Qods, Oujda','valide',FALSE,NULL,@spec,NULL,'0537674629'),
('Atarraf Ahmed','79 Rue de Fès, Oujda','valide',FALSE,NULL,@spec,NULL,'0536611469'),
('Benomar Mohamed','6 Boulevard El Mourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685464'),
('Lahlou Mhammed','104 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708760'),
('El Alami El Sabeh Ihssan','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682168');


SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Pédiatrie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Noureddine MAAOUANE','112 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683864'),
('BOUAZZAOUI NAIMA','Boulevard Hassan II, immeuble Chourouk, Oujda','valide',FALSE,NULL,@spec,NULL,'0536640000'),
('Meriem AIT MOULOUD','Angle boulevard Idriss Al Akbar et rue Chefchaouen, immeuble Mehdi, 3e étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710193'),
('BENJELLOUN SAID','Rue de Fès, immeuble Al Amal, Oujda','valide',FALSE,NULL,@spec,NULL,'0536670000'),
('Benyounes MELHAOUI','53 Boulevard El Fetouaki, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706600'),
('Sanae EL IMLAHI ECHCHAER','Boulevard Mohamed Derfoufi, 1er étage, n°8, appartement 4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689095'),
('Choukri DERKAOUI MOHAMED','17 Rue El Mourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697770'),
('Abdelmajid GHOMARI','104 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536701210'),
('Zahra BELYAZID','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686366'),
('Abderrahim ZAAZAA','24 Boulevard Bir Anzarane, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686400'),
('Mounia CHALAL','Immeuble Mahdaoui, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686728'),
('Najlae NASSIRI','Immeuble Hajja Rabia, 26 Rue Chouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0668474200'),
('Mohamed ELYAGOUBI','14 Rue Mehdi Ben Toumert, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684702'),
('Amal HASSAINE','Centre-ville, Oujda','valide',FALSE,NULL,@spec,NULL,'0711445515'),
('Fatine EL AISSAOUI','5 Boulevard Allal Ben Abdellah et rue Ghandi, appartement 4, 2e étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702260'),
('Esseddiq FADHIL','28 Boulevard Echouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685049'),
('Nabil CHIGUER','Boulevard Mohammed Ben Lakhdar, résidence Achark, 3e étage, appartement 7, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684400'),
('Imane AGOUNI','Boulevard Jalloul Mohammed, 14 Hay Saada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536536243'),
('Mekki KARIM RAHAL','Clinique Le Maroc, 2 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536701415'),
('Hichame Moumni','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686869');

-- ---------------------------------------------------------------------
-- 2.5  GYNÉCOLOGIE  (25)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Gynécologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Tikaoui Nadia Hanane','22 Rue Mouha Ouhammou, 3ème étage, appartement N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686363'),
('Amaoui Mouhsine','28 Boulevard Armée de la Libération et Moha Ouhammou, appartement N°1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536690304'),
('Lahjouji Mohamed','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710020'),
('Benalla Meryem','16 Rue El Mourabitine, Immeuble Bezza, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685410'),
('Loukili Iss','Boulevard Zerktouni, Immeuble Saada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536712555'),
('Oukrid Mohammed','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685548'),
('Hichour Khalid','22 Rue Mouha Ouhammou, 3ème étage, appartement N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686888'),
('Ismaili Kacem','107 Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0668914747'),
('Ramdani Hassan','5 Rue Chefchaouen, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705200'),
('Bensaid Zine El Abidine','2 Rue Oum El Banine, appartement N°4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707089'),
('Hssini Hanan','16 Rue Youssef Ibn Tachfine, 3ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681707'),
('Aissaoui Aissam','Angle rues Ichbilia et Saad Zaghloul, résidence Razki, rez-de-chaussée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704848'),
('Layachi Abdessadek','2 Avenue Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702960'),
('Boushaba Omar','30 Boulevard Moulay Youssef, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682476'),
('El Ouafi Mohamed','Boulevard Allal El Fassi, Bloc 30, appartement N°3, Oujda','valide',FALSE,NULL,@spec,NULL,'0536680450'),
('Benazza Khalid','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710607'),
('Moumen Abdelhamid','17 Rue Cadi Ayad, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707111'),
('Ouzaher Hamza','100 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688990'),
('Oulhaci Fathia','65 Boulevard d’Ahfir, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700121'),
('Yamani Mohamed','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536709192'),
('El Amrani Bouchra','26 Rue Achouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697263'),
('Bouyabla Hind','37 Rue Lieutenant Belhoucine, Complexe Arrahma, 3ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691724'),
('Ouchni Mimoun','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536690764'),
('Elmadmad Fatiha','Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691356'),
('Rhazi Benyounes','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0678730069');

-- ---------------------------------------------------------------------
-- 2.6  DERMATOLOGIE  (16)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Dermatologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Imane ALOUANI','22, Immeuble Badra, Boulevard Mohammed Ben Lakhdar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681633'),
('Sefraoui SAIDA','26, Boulevard Hassan II, Immeuble Miraj, 3ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536506634'),
('Jamaleddine JDAINI','86 Avenue Chouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536616410'),
('Hanan RAGRAGUI OUASMIN','1er étage, Appartement 3, Hassi Baida, Boulevard Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536538349'),
('Mohamed TAOUFIK BELLAHCENE','1 Boulevard Mohamed V, Immeuble Kada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696200'),
('Elmokhtar HADDAM','1 Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697477'),
('Soumaya FARAS','3ème étage, Complexe Rahma, Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704545'),
('Doha AMRANI JOUTEI','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706517'),
('Mohammed BENAHMED','Rue Errazi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536719999'),
('Zoubir IMANE','Immeuble Almourabitine, 1er étage, N°4, en face de la maternité de l’Hôpital Al Farabi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684645'),
('Khalfatni SARA','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0532365900'),
('Hanae BOUZIDI','N°6, 2ème étage, Rue Mohamed Bellakhdar et Saad Zeghloul, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707052'),
('Abdelmalek GHOMARI','Angle Boulevard Allal Ben Abdellah et Ibn Khaldoun, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700900'),
('Taieb BELKADI','Boulevard Mohamed V, Immeuble Yacoubi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536711848'),
('Youssef BOUYAHYAOUI','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700014'),
('Chellioui FAOUZI','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706364');

-- ---------------------------------------------------------------------
-- 2.7  PSYCHIATRIE  (13)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Psychiatrie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Abdelkader DRIOUCH','Boulevard Anoual, Résidence Al Baraka, N°2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696463'),
('Bouchra IMOUNACHEN','Immeuble Al-Amal, Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682089'),
('Zaki GUEMMI','74 Boulevard Bir Anzarane, Immeuble Kissami, Oujda','valide',FALSE,NULL,@spec,NULL,'0536618109'),
('Abdelmajid GUEMMI','Résidence Farah, angle Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689107'),
('Larbi OUADI','Centre de Santé El Qods, Oujda','valide',FALSE,NULL,@spec,NULL,'0536613118'),
('Hammou ALLAOUI','71 Avenue Derfoufi, Marché couvert, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683469'),
('Atif MANSOUR','Rue Jakarta, Résidence Saïdi, Oujda','valide',FALSE,NULL,@spec,NULL,'0531130707'),
('Hlal HAYAT','Pôle médical en face du CHU Mohammed VI, Oujda','valide',FALSE,NULL,@spec,NULL,'0536535419'),
('Fouad KENNAB','Bureau 4, 2ème étage, Rue Hassi Baida, Boulevard Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683637'),
('Benali NOUREDDINE','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683469'),
('Moustatia MERYEM','2ème étage, Résidence Saidi, Appartement 3, angle Rue Jakarta et Rue Lieutenant Belhoucine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536712025'),
('JELTI ADIL','3ème étage, Complexe Arrahma, Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0668386381'),
('Elhassan KHAROUAA','Angle Boulevard Maghrib El Arabi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684901');

-- ---------------------------------------------------------------------
-- 2.8  NEUROLOGIE  (6)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Neurologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Nineb Amine','98 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702121'),
('Zekhnini Khalid','2ème étage, Boulevard Zerktouni, Immeuble Saada, Bloc A, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707589'),
('Tahiry','N°77 RDC, Lotissement Les Iris, Boulevard Oum Rabie, Rue Oued Ziz, Oujda','valide',FALSE,NULL,@spec,NULL,'0530302425'),
('Karouach Abdelkrim','Résidence Mehdi, 1 Rue Chefchaouen, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697868'),
('Azzouzi Mohammed','44 Rue Al Mourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536711066'),
('Salmi Belkacem','Ben Bouchaib, 14 Sidi Driss, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697035');

-- ---------------------------------------------------------------------
-- 2.9  DIABÉTOLOGIE, ENDOCRINOLOGIE ET SYNDROME DES OVAIRES POLYKYSTIQUES  (12)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Diabétologie, endocrinologie et syndrome des ovaires polykystiques');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Kerfati Mohammed Rafiq','5ème étage, Résidence Rania, 4 Rue Ibn Rochd, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685555'),
('Farih Salma','Boulevard Zerktouni, Immeuble Saada, Bloc B, 3ème étage, N°2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705955'),
('Bouchamma Yousra','1er étage, N°106, Immeuble Omar Ibn Abdelaziz, 24 Boulevard Youssef Ibn Tachfine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684390'),
('Achach Ossama','1er étage, Appartement N°4, Immeuble Bensaria, Avenue Yacoub Al Mansour, Oujda','valide',FALSE,NULL,@spec,NULL,'0536530046'),
('Lazreg Youssef','En face du dispensaire Moulay Driss, 37 Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697002'),
('Bouhaba Karima','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706162'),
('El Mekkaoui Safae','1er étage, Résidence Ibn Tachafine, N°7 Boulevard Youssef Ibn Tachfine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707775'),
('Abid Ali','Boulevard Idriss Al Akbar, angle Rue Errazi, Résidence Almourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688600'),
('Khlifi Asmaa','Hay Assaada, Lotissement Benmoussa 21, Immeuble Pôle Médical, 3ème étage, App N°9, près du CHU, Oujda','valide',FALSE,NULL,@spec,NULL,'0536538091'),
('Mahroug Ikram','Résidence Al Amal, 4 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683516'),
('Mouqla Faïza','M3PH+4WP, P27, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707015'),
('El Amrani Mohammed','M3FQ+QM2, Avenue Al Qods, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710165');


SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Gastro-entérologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Kaddouri Mohammed Adil','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0609800558'),
('El Eulj Oumayma','Pôle médical, M34P+8G2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536530030'),
('Bakari Ghizlane','Angle Rue Chefchaouen et Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536680033'),
('Boubbou','Immeuble, 37 Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686896'),
('Tahri Ilias','Boulevard Mohammed Ben Lakhdar, Résidence Achark, 3ème étage, Appartement N°10, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700015'),
('El Abbassi Noureddine','22 Rue Moha Ouhammou, 2ème étage, Appartement N°4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686769'),
('Zizzi Mohammed','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686618'),
('Kharrasse Ghizlane','375 Boulevard Jelloul Mohamed, Lotissement La Colline, près ACIMA et CHU, Oujda','valide',FALSE,NULL,@spec,NULL,'0668039990'),
('Jalal Houda','Appartement 2, Résidence Bensaria, Avenue Yacoub Al Mansour, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700001'),
('Merzouk Soumaya','N°6, Oujda','valide',FALSE,NULL,@spec,NULL,'0662010840'),
('Bouhadjeb Noureddine','1er étage, 112 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536703535'),
('Tahiri Mohamed','104 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686642'),
('Hamzaoui Hassan','2 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686677'),
('Cherrabi Mohamed','Al Mahatta, 44 Rue Al Mourabitine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684270'),
('Mokhtari Salima','Hôpital Al Farabi, Résidence Al Mourabitine, Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700080');

-- ---------------------------------------------------------------------
-- 2.11  NÉPHROLOGIE  (9)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Néphrologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Centre de néphrologie et de dialyse Benabdellah','13 Boulevard Jelloul Mohammed, Oujda','valide',FALSE,NULL,@spec,NULL,'0662205314'),
('Centre de Néphrologie et d''Hémodialyse de l''Oriental','6 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700010'),
('Centre d''Hémodialyse et de Néphrologie Al Ihssane','66 rue Amgala, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705451'),
('Centre de Dialyse Les Iris (Dr Jamaï)','35 Boulevard Mohamed Ben Lakhdar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536712829'),
('Centre de Dialyse et des Maladies des Reins Al Amal','M37X+2RW, Rue Hayfea, Oujda','valide',FALSE,NULL,@spec,NULL,'0708220801'),
('Centre des Maladies des Reins et d''Hémodialyse Le Parc','Boulevard Oued Eddahab, Oujda','valide',FALSE,NULL,@spec,NULL,'0536505766'),
('El Alaoui Ismaili Fatiha','32 Boulevard Gaza, Oujda','valide',FALSE,NULL,@spec,NULL,NULL),
('Centre de Dialyse Alhakim','12 Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0661362424'),
('Mhammedi Alaoui','M3GM+J5G, Boulevard Idriss Al Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0661362424');

-- ---------------------------------------------------------------------
-- 2.12  ONCOLOGIE  (2)
-- ---------------------------------------------------------------------
SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Oncologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Sbai Ali','Lotissement Benmoussa, Hay Al Irfane, Immeuble Pôle Médical, 2ème étage, en face du CHU Mohammed VI, Oujda','valide',FALSE,NULL,@spec,NULL,'0600365363'),
('Centre Oriental d''Oncologie Al Kindy','P3CP+X5F, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707081');


SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Ophtalmologie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Centre Taoufique Ophtalmologie (Dr Taoufik Ramdani)','Pôle médical en face du CHU et du centre d''oncologie, Oujda','valide',FALSE,NULL,@spec,NULL,'0536533300'),
('Ramdani Hicham','2 Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536690555'),
('Atmani Mohammed','1er étage, Immeuble Miraj, 26 Boulevard Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536503305'),
('Sayah Islam','2ème étage, appartement 22, Immeuble El Harti, angle Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682525'),
('Aboutayeb Faouzi','Appartements 5 et 6, 65 Rue Mohammed Ben Boujemaa, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685868'),
('Benkhalti Abdelghani','M3MJ+9JW, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686707'),
('Gueddari Abdelfattah','N°4, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682524'),
('Bachiri Mahmoud','4ème étage, Résidence Achark, Boulevard Mohammed Ben Lakhdar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536699933'),
('Ayad Abdelkader','3ème étage, Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685884'),
('Baddi Imane','Complexe Arrahma, 37 Rue Lieutenant Bel Houcine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705469'),
('Oujidi Wissale','5e étage, appartement 19, Immeuble Al Houda, 176 Boulevard Mohammed Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0709607041');


SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Oto-rhino-laryngologie (ORL)');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Benyakhlef Said','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705511'),
('Tazi Asmae','2ème étage, Appartement 7, près du CHU Mohammed VI, Oujda','valide',FALSE,NULL,@spec,NULL,'0536537090'),
('Lahcini Amine','1er étage, Immeuble Al Amal, N°7 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536687059'),
('Aissaoui Fouad','3ème étage, Résidence Mehdi, au-dessus du café O''Regal, Rue Chefchaouen, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708383'),
('Hajji Mohamed','Café Le Flore, Résidence Al Mourabitine, en face des urgences de l''hôpital Al Farabi, 2ème étage, N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536690590'),
('Salhi Yahya','Angle Avenue Al Qods, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702270'),
('Essadki Moussa','Rue Lakhdar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691895'),
('Habib Allah Mohammed','Place Istiklal, Immeuble Faiza, 1er étage, Appartement 3, près du marché couvert, porte 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0673581223'),
('El Alaoui Ali','3ème étage, Immeuble Al Mountazah, Rue Arrazi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707080'),
('Atoini Abdelkrim','Résidence, Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706603'),
('El Mediouni El Mostapha','Rue Ibn Rochd, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686653');


SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Orthopédie');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Amri','Mezzanine, ex cinéma Le Paris, 73 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0625925925'),
('Ibn El Kadi Khalid','2ème étage, Appartement N°3, Résidence Achark, Boulevard Mohammed Ben Lakhdar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683420'),
('Abdeljaouad Najib','Service de traumatologie-orthopédie B, CHU Mohammed VI, Boulevard Al Irfane, Oujda','valide',FALSE,NULL,@spec,NULL,'0661375817'),
('El Kebir Moulay Rachid','Rue Mohamed Abdou, Immeuble Essaada, Bloc C, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702789'),
('Abid-Allah Driss','Villa n°8, Boulevard Hassan II, en face de la station Shell, Oujda','valide',FALSE,NULL,@spec,NULL,'0604922999'),
('Taha Abdeljalil','1er étage, Résidence Farah, Boulevard Mohammed V, angle Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707700'),
('Nassiri Ahmed','M3GJ+QCR, Oujda','valide',FALSE,NULL,@spec,NULL,'0536690101');

SET @spec := (SELECT id_specialite FROM specialite WHERE nom_specialite = 'Médecine dentaire');
INSERT INTO medecin (nom_medecin, adresse_cabinet, statut_validation, accepte_rdv, id_utilisateur, id_specialite, id_quartier, telephone) VALUES
('Ramdani Hajar','Hay Al Andalous, Rue Mishkat, 1er étage, au-dessus de la pharmacie Santé & Nature, Oujda','valide',FALSE,NULL,@spec,NULL,'0536538536'),
('Moussaoui Tarik','Boulevard Abdellah Chefchaouni, Immeuble Halim, N°39, 2ème étage, appartement 5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696978'),
('Touil Abdelkhalek','38 Boulevard Sultan Moulay Mohamed, Oujda','valide',FALSE,NULL,@spec,NULL,'0536619879'),
('Mimouni Chakib','6 Avenue Driss Ben Bouchaib, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689988'),
('Khalfatni Khalid','Boulevard Mohammed V, angle Allal Ben Abdellah, Résidence Farah, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536701856'),
('Ismaili Abdelkarim','640 Rue de Meknès, Oujda','valide',FALSE,NULL,@spec,NULL,'0536698048'),
('Bahkani Abdelhafid','158 Boulevard Palestine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536613470'),
('Nougaoui Abdenasar','109 Rue Ibn Sina, Oujda','valide',FALSE,NULL,@spec,NULL,'0536611112'),
('Merimi Elhoucine','21 Rue Sidi Brahim, Oujda','valide',FALSE,NULL,@spec,NULL,'0536628130'),
('Bourachdi Ghita','12 Rue Bir Anzarane, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704011'),
('Haddar Nahid','Rue Jamal Eddine Al Afghani, Boulevard Derfoufi, Immeuble Al Mouhandis, 2ème étage, appartement 21, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705131'),
('Chetibi Mohamed','Boulevard Allal El Fassi, Bloc 27, Oujda','valide',FALSE,NULL,@spec,NULL,'0536701279'),
('El Hajoui Nihad','N°5, Boulevard Oued Eddahab, Oujda','valide',FALSE,NULL,@spec,NULL,'0536747413'),
('Rhlid Houssam-Eddine','Rue Hassi Baida, Boulevard Hassan II, 1er étage, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0624893027'),
('Touzani Ali','4 Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700935'),
('Belcaid Abdelkader','44 Rue de Casablanca, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681814'),
('Motaib Amine','71/73 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686534'),
('Zbairi Mohamed','53 Boulevard de la Résistance, angle Rue Chaoui, Oujda','valide',FALSE,NULL,@spec,NULL,'0536611632'),
('Ghezoui Soumia','Immeuble Benmoussa, N°18 Bis, 2ème étage, Bureau N°4, PI 16 Août, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682425'),
('Roqai Chaoui Malika','186 Boulevard Oued Eddahab, Lotissement Wafaa Lazaret, Oujda','valide',FALSE,NULL,@spec,NULL,'0536746723'),
('Bensebou Hamza','En face du jardin, Boulevard Naboulssi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536503254'),
('Bouras Abderrahman','65 Quartier Ahfir, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697944'),
('Quortobi Sanae','1er étage, Immeuble Zinbi, Boulevard Zerktouni, Oujda','valide',FALSE,NULL,@spec,NULL,'0536680650'),
('Mehraz Noureddine','Avenue Allal El Fassi, Bloc 56, 1er étage, N°1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536696580'),
('Sadki Fakhr-Eddine','131 Boulevard Moulay Hassan, Oujda','valide',FALSE,NULL,@spec,NULL,'0536704732'),
('Mokhtari Sara','Pôle médical, 1er étage, appartement 1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536532534'),
('Abdi Ahmed','Angle Boulevard Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682751'),
('Rhafes Salima','Route Sidi Yahya, Lotissement Jiar, N°45, Oujda','valide',FALSE,NULL,@spec,NULL,'0701365300'),
('Bendaha Mohammed','42 Boulevard Mohamed Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536372142'),
('Mabrouki Mohammed','53 Boulevard Mohammed V, Avenue Amrani, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0671802007'),
('Rabhi Daisy Manal','Rue Mouahidines, Oujda','valide',FALSE,NULL,@spec,NULL,'0536548689'),
('Lefrarni Akram','Boulevard Abdelkhalek Torres, Immeuble N°264, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688939'),
('Loukili Mimoun','122 Avenue Chouhada, Avenue Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536627908'),
('Rharrabti Samira','354 Avenue Hassan II, Oujda','valide',FALSE,NULL,@spec,NULL,'0536230809'),
('Aziz Mustapha','15 Avenue Abderrahim Bouabid, Lotissement Nakhil, Hay Houbous, Oujda','valide',FALSE,NULL,@spec,NULL,'0536747589'),
('Benali Oussama','Résidence Rania, 4 Rue Ibn Rochd, appartement 10, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683032'),
('Korjit Chaimae','N°80, Route Al Aounia, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0779376962'),
('Corty Zakaria','Angle Avenue Al Qods et Rue Jakarta, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686193'),
('Erraoui Azzedine','Boulevard Maghrib Al Arabi, angle Rue Imam Malik, Immeuble Khalloufi, 1er étage, N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707759'),
('Moujtahid Hayat','27 Rue Casablanca et Rue Safi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706765'),
('Bouabdellah Noual','47 Rue du Sahara, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710200'),
('Sabia Amal','Immeuble Farah, Boulevard Al Maqdis, 1er étage, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536507173'),
('Kaddouri Mourad','Rue B39, Route de Taza, Boulevard Mbarek Al Bekkay Lehbil, Oujda','valide',FALSE,NULL,@spec,NULL,'0536511499'),
('Moujtahid Abdelbasset','Rue Madina Mounouara, Immeuble Yacoubi, 2ème étage, appartement 4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706765'),
('Zaazaa Ahmed','Boulevard Fetouaki, Immeuble El Malki, Oujda','valide',FALSE,NULL,@spec,NULL,'0536706731'),
('Mimouni Mouhsine','78 Rue de Casablanca, Immeuble Belhoucine, Oujda','valide',FALSE,NULL,@spec,NULL,'0661361332'),
('Benazzi Youssef','Rue Mohamed Abdou, immeuble non précisé, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707343'),
('Boutkhil Mouna','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536292462'),
('Zeryouhi Abdelhalim','12 Bis Rue Yacoub El Mansour, Oujda','valide',FALSE,NULL,@spec,NULL,'0536613667'),
('Elaichi Elhoucine','53 Boulevard El Fetouaki, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685851'),
('Elbeydi Mustapha','11 Rue Anoual, Résidence El Baraka, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689314'),
('Boussetta Sanae','Centre de santé urbain, Oujda','valide',FALSE,NULL,@spec,NULL,'0520506165'),
('Ayyadi Elhoucine','351 Boulevard Mouad Ibn Jabal, Lotissement Militaire, Oujda','valide',FALSE,NULL,@spec,NULL,'0536512952'),
('Omari Fatima','61 Route Mostafa Louijdi, Aouinat Serrak, appartement N°1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536533952'),
('Alla Oussama','N°31, Boulevard Oum Rabie, Lotissement Les Iris, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536536732'),
('Bellaouchi Anass','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536514305'),
('Bacha Nadia','Cabinet Dentaire OMFAM, N°5, Oujda','valide',FALSE,NULL,@spec,NULL,'0536685767'),
('El Makrini Imane','Boulevard Abderrahim Bouabid, Lotissement Laalaj, Immeuble B Azzouz, 1er étage, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0536506050'),
('Jai Toufik','M3GM+W25, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697618'),
('Zarrouki Mohammed','Boulevard Hassan II, Immeuble Badr, 2ème étage, N°13, Oujda','valide',FALSE,NULL,@spec,NULL,'0536701060'),
('Lyagoubi Mohamed Hicham','Route de Taza, Immeuble Boubou, Oujda','valide',FALSE,NULL,@spec,NULL,'0536512429'),
('Tourabi Sihame','Lot Cabab, Boulevard Al Maqdiss, N°6, Hay Al Qods, 2ème étage, appartement 4, Oujda','valide',FALSE,NULL,@spec,NULL,'0651732795'),
('Belgaid Rachad Ahmed','Avenue Moulay Ahmed Lagrari, Immeuble Mounia, N°7, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710809'),
('Harnafi Abdelhafid','Rue de Marrakech, Oujda','valide',FALSE,NULL,@spec,NULL,'0671465250'),
('Belallam Driss','8 Hay Al Malaab, Route de la Gare, Oujda','valide',FALSE,NULL,@spec,NULL,'0536695164'),
('Alami','119 Rue Jakarta, 2ème étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684658'),
('Zeriouli Meryem','237 Boulevard Abou Bakr El Kadiri, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536550459'),
('Abdellaoui Aicha','272 Rue Abdelkhalek Torres, Oujda','valide',FALSE,NULL,@spec,NULL,'0536707809'),
('Hida Ikam','170 Rue Ras Asfour, Oujda','valide',FALSE,NULL,@spec,NULL,'0536687696'),
('Talssi Noureddine','42 Boulevard Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536508060'),
('Merzouki Rachid','5 Boulevard Chefchaouni, Immeuble Benkachour, Oujda','valide',FALSE,NULL,@spec,NULL,'0536705374'),
('Beyadh Ouafae','Boulevard Jich Tahrir, Immeuble Cristal, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681814'),
('Arbaoui Salima','Angle Boulevard Idriss Akbar, Oujda','valide',FALSE,NULL,@spec,NULL,'0536711555'),
('Zarrouki Mouad','Hay El Qods, Boulevard Al Makdis, Lot 6, appartement 3, Oujda','valide',FALSE,NULL,@spec,NULL,'0536507350'),
('Iliasse Soukaina','Route de Taza, Oujda','valide',FALSE,NULL,@spec,NULL,'0536548743'),
('Ghalem Rania','Immeuble Miraj, Boulevard Hassan II, 2ème étage, appartement N°6, Oujda','valide',FALSE,NULL,@spec,NULL,'0536686810'),
('Elbekkay Hafid','104 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683771'),
('Mokhtari Touria','Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536689548'),
('Zekhnini Abdelmounaim','Rue Ibn Rochd, Immeuble Baraka, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708064'),
('Touzani Adnane','Immeuble Nakhil, Boulevard Al Maqdis, Oujda','valide',FALSE,NULL,@spec,NULL,'0536508060'),
('Jebouri Ilyass','Rue Saiss, Oujda','valide',FALSE,NULL,@spec,NULL,'0536748981'),
('Elotmani Souad','Boulevard Mohammed V, Immeuble Maaouane 61, 3ème étage, appartement 6, Oujda','valide',FALSE,NULL,@spec,NULL,'0712249218'),
('Elghali Rachid','Angle Boulevard Derfoufi et Mohamed El Qourri, Immeuble Café Les Champs Elysées, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0661361046'),
('Yaakoubi Soukaina','Route Al Aounia, Lotissement Amri Oumssaad, N°126, 1er étage, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0696104063'),
('Boukriss Smail','Boulevard Mohammed V, Résidence Kada, 1er étage, N°2, Oujda','valide',FALSE,NULL,@spec,NULL,'0532162808'),
('Yahyaoui Fadoua','Boulevard Mohammed Ben Lakhdar, N°41, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697469'),
('Zohir Mohammed','94 Boulevard Mohamed Derfoufi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536703367'),
('Lazar Hayat','37 Bis Boulevard Mansour Eddahbi, Hay El Hassani, Oujda','valide',FALSE,NULL,@spec,NULL,'0536523393'),
('Yousfi Mohammed','Rue Chouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0625850367'),
('Basraoui Omar','Immeuble El Baraka, 2ème étage, P1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683939'),
('Azzimani Jalal','Route Awinat Saraq, Lotissement Iris, Rue Daraa, 1er étage, N°11, Oujda','valide',FALSE,NULL,@spec,NULL,'0536537455'),
('Beyadh Abdelkader','26 Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681814'),
('Hamdi Mostafa','63 Immeuble La Bourse, Oujda','valide',FALSE,NULL,@spec,NULL,'0536710360'),
('Azzimani Najib','187 Avenue Moulay Slimane, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681599'),
('Hmani Ouafae','Route de Taza, Hay Si Lakhdar, Rue B30, N°92, appartement 1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536518607'),
('Ettaouil Noura','N°4, Rue B1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536514643'),
('Zaid Samy','Lotissement Talhaoui, Boulevard Brahim Roudani, N°68, Rue Sarrae 1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536542526'),
('Meqqadmi Mohammed','Bir Anzarane, Immeuble Kawtar Sakania, 3ème étage, Bureau 18, Oujda','valide',FALSE,NULL,@spec,NULL,'0643293065'),
('Chariba Ahmed','55 Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0610216454'),
('El Mouafak Nadia','Rue M1, Hay Alouahda, Immeuble 1, appartement 1, 1er étage, Avenue Mbarek Bekkay Lahbil, Oujda','valide',FALSE,NULL,@spec,NULL,'0626135118'),
('Bakhti Oualid','19 Boulevard El Fetouaki, angle Rue Melillia, 1er étage, appartement 2, Oujda','valide',FALSE,NULL,@spec,NULL,'0550091818'),
('Er Rami Abdeslam','Boulevard Echouhada, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700207'),
('Elabed Brahim','16 Boulevard El Mourabitine, Immeuble Beza, Oujda','valide',FALSE,NULL,@spec,NULL,'0536680370'),
('Elharti Ilham','Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0536684284'),
('Hadraoui Fatima Zahra','Centre de qualification, Oujda','valide',FALSE,NULL,@spec,NULL,'0536744711'),
('Nassiri Ilham','Boulevard Maghrib Arabi, immeuble non précisé, Oujda','valide',FALSE,NULL,@spec,NULL,'0536712515'),
('Benameur Lamiaa','1 Boulevard Mohammed V, Oujda','valide',FALSE,NULL,@spec,NULL,'0536703671'),
('Allai Mohammed','Rue Al Mourabitine, Immeuble Beza, 2ème étage, appartement 4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700158'),
('Tahri Mohammed Reda','Ancien 11ème Arrondissement, Lotissement Salam, Dhar Lmhalla, Rue Saiss, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0538736204'),
('Chourak Mohamed','M35W+PJV, Oujda','valide',FALSE,NULL,@spec,NULL,'0536535188'),
('Bousselhame Yassine','112 Boulevard Allal Ben Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708245'),
('Benelmostafa Chafik Kamal','56 Boulevard Fetouaki, Immeuble Zerktouni, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697449'),
('Jeouit Mostafa','Bloc AC, Oujda','valide',FALSE,NULL,@spec,NULL,'0536744441'),
('Mabrouk Aziza','Boulevard Moulay Abdellah, Oujda','valide',FALSE,NULL,@spec,NULL,'0536698007'),
('Amara Yasmine','Boulevard Zerktouni, Résidence Zerktouni, 1er étage, Oujda','valide',FALSE,NULL,@spec,NULL,'0536708068'),
('Serji Tahar','5 Boulevard Al Maghrib Al Arabi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697760'),
('Eljai Taoufiq','Boulevard Idriss El Akbar, immeuble non précisé, Oujda','valide',FALSE,NULL,@spec,NULL,'0536697618'),
('Jmahri Taoufik','1 Angle Boulevard El Fetouaki et Rue Lavoisier, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700055'),
('Bencherif Salima','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681568'),
('Fellah Mostafa','1 Rue Abi Temmame, 2ème étage, N°4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691620'),
('Maamri Bouchra','27 Rue Moulay Hassan, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681990'),
('Mimouni Mohamed','Rue Kssar El Kbir, Immeuble Mimouni, 2ème étage, N°4, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682341'),
('Benaddi Niama','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0520506165'),
('Benabdellah Asmae','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536702525'),
('Grain Abdelkader','Cabinet PTT, Délégation, Oujda','valide',FALSE,NULL,@spec,NULL,'0536687700'),
('Chennouf Amina','P444+975, Oujda','valide',FALSE,NULL,@spec,NULL,'0536683551'),
('Benmansour Nezha','5 Boulevard Anoual, Immeuble Belqaid, 1er étage, appartement 1, Oujda','valide',FALSE,NULL,@spec,NULL,'0536680741'),
('Berhili Abdallah','Boulevard Allal El Fassi, Oujda','valide',FALSE,NULL,@spec,NULL,'0536681890'),
('Zaid Mostapha','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0536711622'),
('Bachiri Samira','Adresse non précisée, Oujda','valide',FALSE,NULL,@spec,NULL,'0520506165'),
('Achach Safae','Angle Rue Lieutenant Belhoucine et Rue Jakarta, Résidence Saidi, 3ème étage, appartement 12, Oujda','valide',FALSE,NULL,@spec,NULL,'0536682605'),
('Naïmi Amar','37 Boulevard Lieutenant Belhoucine, appartement 11, Oujda','valide',FALSE,NULL,@spec,NULL,'0536700194'),
('Ais Tewfik','95 Rue Lieutenant Belhoucine, Oujda','valide',FALSE,NULL,@spec,NULL,'0536691919'),
('Mahmoud Elhassane','Boulevard Jakarta, angle Rue Koweït, Oujda','valide',FALSE,NULL,@spec,NULL,'0536688230'),
('Al Aichi Houssine','53 Boulevard Fetouaki, Oujda','valide',FALSE,NULL,@spec,NULL,'0536512952');


SELECT COUNT(*) AS medecins FROM medecin WHERE id_utilisateur IS NULL;   

SELECT s.nom_specialite, COUNT(m.id_medecin) AS nb_medecins
FROM specialite s
LEFT JOIN medecin m ON m.id_specialite = s.id_specialite
GROUP BY s.id_specialite, s.nom_specialite
ORDER BY nb_medecins DESC;