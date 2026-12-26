USE sehaty;
SET SQL_SAFE_UPDATES = 0;
DROP TEMPORARY TABLE IF EXISTS regle_quartier;
CREATE TEMPORARY TABLE regle_quartier (
  id_regle     INT AUTO_INCREMENT PRIMARY KEY,
  priorite     TINYINT      NOT NULL,
  motif        VARCHAR(150) NOT NULL,
  nom_quartier VARCHAR(80)  NOT NULL 
);

INSERT INTO regle_quartier (priorite, motif, nom_quartier) VALUES
  (1, 'Hay (Al|El) Qods',                         'Hay Al Qods'),
  (1, 'Dhar Lamhalla|Dhar Lmhalla',               'Dhar Lamhalla'),
  (1, 'Centre-ville',                             'Centre-ville'),
  (1, 'Lazaret',                                  'Lazaret'),
  (1, 'Oued Nachef|Sabouni',                      'Oued Nachef'),
  (1, 'Hay (Saada|Assaada)',                      'Hay Saâda'),
  (1, 'Koulouch|Koulouj|Hay El Hassani',          'Hay El Hassani'),   
  (1, 'Andalous',                                 'Hay Andalous'),
  (1, 'Les Iris|Lotissement Iris',                'Les Iris'),
  (1, 'Hay (Alouahda|Al Wahda|El Wahda)',         'Al Wahda'),
  (1, 'Hay Alhouda',                              'Hay Al Houda'),
  (1, 'Hay Si Lakhdar',                           'Village Si Lakhdar'),
  (1, 'Hay Al Mohammadi|Hay Mohamadi',            'Hay Mohamadi'),
  (1, 'Hay Zitoune',                              'Al Zaytoun'),
  (1, 'Hay (Essalam|Salam)',                      'Hay Salam'),
  (1, 'Hay Nahda',                                'Hay Nahda'),
  (1, 'Hay Al Mostakbal',                         'Hay Al Mostakbal'),
  (1, 'Hay Drafif',                               'Hay Drafif'),
  (1, 'Hay Karsinti',                             'Hay Karsinti'),
  (1, 'Hay Houbous',                              'Hay Houbous'),
  (1, 'Hay Al Malaab',                            'Hay Al Malaab'),
  (1, 'Hay Al Irfane',                            'Al Irfane'),
  (1, 'Jorf Lakhdar',                             'Jorf Lakhdar'),
  (1, 'Laal[ae]j',                                'Lotissement Laalej'), 
  (1, 'Lotissement Soltani',                      'Lotissement Soltani'),
  (1, 'Brahim Roudani|Talhaoui',                  'Lotissement Talhaoui'),
  -- Priorite 2 : indices forts
  (2, 'Route Sidi Yahya',                         'Sidi Yahya'),
  (2, 'Al Aounia',                                'El Aounia'),
  (2, 'Tayret',                                   'Route Tayret'),
  (2, 'Maqdis|Maqdiss|Makdis',                    'Hay Al Qods'),      
  (2, '\\bCHU\\b|P.le m.dical',                   'Al Irfane'),        
  (2, 'M ?barek (Al |El )?Bekk?ay',               'Al Wahda'),         
  (2, 'Rue B[0-9]+',                              'Village Si Lakhdar'), 
  (2, 'Rue Saiss',                                'Dhar Lamhalla'),    
  (2, 'R[iy]ad Isly|Marjane',                     'Riad'),             
  (2, 'Abou Bakr El Kadiri|Benkhirane',           'Benkhirane'),
  (2, 'Hassan Loukili',                           'Hay Khalloufi'),
  (2, 'Mostafa Lou(i)?jdi|Aouinat Serrak|Awinat Saraq', 'Aouinat Serrak'),
  (2, 'Avenue Al Qods|Sant. El Qods|Naboulssi',   'Hay Al Qods'),
  (2, 'Mouad (Ibn|Bnou) Jabal',                   'Hay Ibn Khaldoun'),  
  -- Priorite 3 : grands axes du centre
  (3, 'Allal Ben Abd(ellah|allah)',               'Centre-ville'),
  (3, 'Mohamm?ed V([^I]|$)',                      'Centre-ville'),     
  (3, 'Hassan II',                                'Centre-ville'),
  (3, 'Idriss (Al |El )?Akbar',                   'Centre-ville'),
  (3, 'Zerktouni|Derfoufi|Fetouaki',              'Centre-ville'),
  (3, 'Mourabitine',                              'Centre-ville'),
  (3, 'Youssef Ibn Tach(a)?fine|Ibn Tachafine',   'Centre-ville'),
  (3, 'Ibn Rochd|Ibn Sina',                       'Centre-ville'),
  (3, 'Bel ?Hou(c|ss)ine',                        'Centre-ville'),    
  (3, 'Jakarta|Chefchaouen|Anoual',               'Centre-ville'),
  (3, 'Maghr[ie]b (Al |El )?Arabi',               'Centre-ville'),
  (3, 'Bir Anzarane|Rue de Casablanca|Chouhada',  'Centre-ville'),
  (3, 'Mou?ha Ouhammou|Arrazi|Errazi',             'Centre-ville'),
  (3, 'Al Mahatta|March. couvert',                'Centre-ville'),
  (3, 'Ben ?Lakhdar|Bellakhdar',                  'Centre-ville'),     
  (3, 'CNSS',                                     'Centre-ville'),
  (3, 'Mohamed Abdou',                            'Centre-ville'),     
  (3, 'Rue de (F[eè]s|Marrakech|Mekn[eè]s)|Rue Safi', 'Centre-ville'),
  (3, 'R.sidence Farah',                          'Centre-ville'),     
  (3, 'Yacoub (El|Al) Mansour',                   'Yacoub El Mansour'),
  (3, 'Allal (El|Al) Fassi',                      'Centre-ville'),
 
  (4, 'Oued Eddahab|Jelloul Mohamm?ed|Al Fahd|Gaza|Alg.rie|Ahfir',                 'Centre-ville'),
  (4, 'Fay.al Ibn Abd|Amgala|Hayfea|Mokhtar Jazouli|Ibnou El Khatib',              'Centre-ville'),
  (4, 'Sidi Driss|Mahi Koudane|Al Farabi|Shell|Rahmouni Boualam|Abi Temmame|Moulay Hassan', 'Centre-ville'),
  (4, 'Cadi Ayad|Moulay Slim(ane|an)|Lagrari|Sidi Brahim|Kssar El Kbir|Madina Mounouara|Rue Lakhdar|Belhachemi|Oum El Banine', 'Centre-ville'),  
  (4, 'Palestine',                                'Hay Al Qods'),      
  (4, 'Toumert',                                  'Hay Al Qods');      

INSERT IGNORE INTO quartier (nom_quartier) VALUES
  ('Hay Khalloufi'),
  ('Aouinat Serrak'),
  ('Hay Ibn Khaldoun'),
  ('Jorf Lakhdar'),
  ('Lotissement Laalej'),
  ('Lotissement Soltani'),
  ('Lotissement Talhaoui'),
  ('Oujda');           

UPDATE medecin SET id_quartier = NULL
WHERE id_quartier = (SELECT id_quartier FROM quartier WHERE nom_quartier = 'Oujda');

SELECT r.* FROM regle_quartier r
LEFT JOIN quartier q ON q.nom_quartier = r.nom_quartier
WHERE q.id_quartier IS NULL;


UPDATE medecin m
SET m.id_quartier = (
      SELECT q.id_quartier
      FROM regle_quartier r
      JOIN quartier q ON q.nom_quartier = r.nom_quartier
      WHERE m.adresse_cabinet REGEXP r.motif
      ORDER BY r.priorite, r.id_regle
      LIMIT 1
)
WHERE m.id_quartier IS NULL
  AND m.adresse_cabinet IS NOT NULL;

UPDATE medecin m
JOIN quartier q ON q.nom_quartier = 'Oujda'
SET m.id_quartier = q.id_quartier
WHERE m.id_quartier IS NULL;


CREATE OR REPLACE VIEW v_medecin_recherche AS
SELECT t.id_medecin, t.nom_affiche, t.nom_specialite, t.nom_quartier, t.adresse_cabinet,
       t.telephone, t.accepte_rdv, t.est_test, t.id_specialite, t.id_quartier,
       CONCAT('https://www.google.com/maps/search/?api=1&query=',
              REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(t.recherche_maps,
                '%','%25'),'&','%26'),'+','%2B'),'#','%23'),' ','%20')) AS lien_maps
FROM (
  SELECT m.id_medecin,
         COALESCE(m.nom_medecin, CONCAT(u.prenom,' ',u.nom)) AS nom_affiche,
         s.nom_specialite, q.nom_quartier, m.adresse_cabinet, m.telephone,
         m.accepte_rdv, m.est_test, m.id_specialite, m.id_quartier,
         CASE
           WHEN m.adresse_cabinet IS NULL OR m.adresse_cabinet LIKE 'Adresse non pr%'
             THEN CONCAT(IF(COALESCE(m.nom_medecin,'') LIKE 'Centre%', '', 'Dr '),
                         COALESCE(m.nom_medecin, CONCAT(u.prenom,' ',u.nom)), ', Oujda, Maroc')
           WHEN m.adresse_cabinet REGEXP '[0-9A-Z]{4}[+][0-9A-Z]{2,3}'
             THEN CONCAT(REGEXP_SUBSTR(m.adresse_cabinet, '[0-9A-Z]{4}[+][0-9A-Z]{2,3}'), ' Oujda Maroc')
           ELSE CONCAT(m.adresse_cabinet, ', Maroc')
         END AS recherche_maps
  FROM medecin m
  LEFT JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
  JOIN specialite s       ON s.id_specialite  = m.id_specialite
  LEFT JOIN quartier q    ON q.id_quartier    = m.id_quartier
  WHERE m.statut_validation = 'valide'
) t;
