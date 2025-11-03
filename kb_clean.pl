:- dynamic preferenza_categoria/1.
:- dynamic preferenza_tipo/1.
:- dynamic preferenza_costo/1.
:- dynamic preferenza_valutazione_minima/1.
:- dynamic preferenza_giorno/1.
:- dynamic preferenza_orario/1.
:- dynamic preferenza_peso/1.
:- discontiguous orario_primavera_estate/4.
:- discontiguous orario_autunno_inverno/4.



% ============================================================================
% FATTI PRINCIPALI: POI di Roma con coordinate GPS, valutazioni e costi
% ============================================================================

showplace(roma, pantheon, 41.8986159, 12.4768334, 4.8, pagamento, 1).
showplace(roma, casa_delle_vestali, 41.891324, 12.4866709, 4.4, pagamento, 2).
showplace(roma, san_giovanni_in_laterano, 41.8858494, 12.5055874, 4.5, gratuito, 3).
showplace(roma, basilica_san_pietro, 41.893851, 12.4931577, 4.8, gratuito, 4).
showplace(roma, santa_maria_maggiore, 41.8976275, 12.4984704, 4.6, gratuito, 5).
showplace(roma, basilica_san_paolo, 41.8586971, 12.4767833, 4.5, gratuito, 6).
showplace(roma, colosseo, 41.8909705, 12.4922415, 4.7, pagamento, 7).
showplace(roma, piazza_campidoglio, 41.8932408, 12.4829815, 4.5, gratuito, 8).
showplace(roma, palazzo_quirinale, 41.9006543, 12.4860337, 4.3, pagamento, 9).
showplace(roma, fontana_trevi, 41.9009778, 12.4832848, 4.7, gratuito, 10).
showplace(roma, palazzo_civilta_italiana, 41.8367053, 12.4651239, 4.1, pagamento, 11).
showplace(roma, arco_costantino, 41.8897622, 12.4906668, 4.4, gratuito, 12).
showplace(roma, museo_ara_pacis, 41.9061386, 12.4754631, 4.3, pagamento, 13).
showplace(roma, palazzo_giustizia, 41.9041509, 12.4702435, 4.0, gratuito, 14).
showplace(roma, ponte_sant_angelo, 41.9019246, 12.4664612, 4.5, gratuito, 15).
showplace(roma, piramide_cestia, 41.8764486, 12.480854, 4.2, pagamento, 16).
showplace(roma, porta_maggiore, 41.8914321, 12.5151827, 4.1, gratuito, 17).
showplace(roma, piazza_spagna, 41.9056345, 12.4823487, 4.6, gratuito, 18).
showplace(roma, piazza_navona, 41.8989282, 12.4731178, 4.7, gratuito, 19).
showplace(roma, piazza_san_pietro, 41.9023901, 12.4566961, 4.8, gratuito, 20).
showplace(roma, colonna_marco_aurelio, 41.9008489, 12.4799871, 4.3, gratuito, 21).
showplace(roma, castel_sant_angelo, 41.9031178, 12.4663427, 4.6, pagamento, 22).
showplace(roma, piazza_popolo, 41.9107502, 12.4768248, 4.5, gratuito, 23).
showplace(roma, piazza_repubblica, 41.9026992, 12.4964179, 4.2, gratuito, 24).
showplace(roma, foro_romano, 41.8916414, 12.4867296, 4.7, pagamento, 25).
showplace(roma, terme_caracalla, 41.8788285, 12.4924737, 4.4, pagamento, 26).
showplace(roma, parco_acquedotti, 41.8448385, 12.5623742, 4.4, gratuito, 27).

showplace(barcellona, sagrada_familia, 41.40363, 2.17436, 4.8, pagamento, 1).
showplace(barcellona, park_guell, 41.41449, 2.15269, 4.4, pagamento, 2).
showplace(barcellona, casa_batllo, 41.39167, 2.16494, 4.7, pagamento, 3).
showplace(barcellona, casa_mila_la_pedrera, 41.395444, 2.162011, 4.6, pagamento, 4).
showplace(barcellona, la_rambla, 41.38078, 2.17372, 4.4, gratuito, 5).
showplace(barcellona, mercat_de_la_boqueria, 41.381944, 2.171, 4.5, gratuito, 6).
showplace(barcellona, placa_de_catalunya, 41.387359, 2.170023, 4.5, gratuito, 7).
showplace(barcellona, museu_picasso, 41.385216, 2.180893, 4.4, pagamento, 8).
showplace(barcellona, palau_de_la_musica_catalana, 41.38755, 2.175172, 4.7, pagamento, 9).
showplace(barcellona, museu_nacional_d_art_de_catalunya, 41.368439, 2.15357, 4.7, pagamento, 10).
showplace(barcellona, poble_espanyol, 41.3687, 2.1483, 4.2, pagamento, 11).
showplace(barcellona, magic_fountain_of_montjuic, 41.371159, 2.15174, 4.6, gratuito, 12).
showplace(barcellona, montjuic_castle, 41.362959, 2.165064, 4.4, pagamento, 13).
showplace(barcellona, fundacio_joan_miro, 41.368678, 2.159921, 4.5, pagamento, 14).
showplace(barcellona, camp_nou, 41.3809, 2.12282, 4.6, pagamento, 15).
showplace(barcellona, tibidabo_panorama, 41.422684, 2.118589, 4.5, pagamento, 16).
showplace(barcellona, tibidabo_amusement_park, 41.421839, 2.119941, 4.4, pagamento, 17).
showplace(barcellona, passeig_de_gracia, 41.389193, 2.168832, 4.7, gratuito, 18).
showplace(barcellona, illa_de_la_discordia, 41.391705, 2.16512, 4.6, gratuito, 19).
showplace(barcellona, catedral_di_barcelona, 41.38414, 2.17602, 4.6, gratuito, 20).
showplace(barcellona, la_barceloneta_beach, 41.377354, 2.191704, 4.4, gratuito, 21).
showplace(barcellona, port_vell_maremagnum, 41.375194, 2.180683, 4.6, gratuito, 22).
showplace(barcellona, museu_d_historia_de_catalunya, 41.380834, 2.185886, 4.5, pagamento, 23).
showplace(barcellona, torre_glories, 41.403568, 2.189603, 4.0, pagamento, 24).

% ============================================================================
% PREZZI FITTIZI PER POI A PAGAMENTO DI ROMA
% ============================================================================

costo_ingresso(roma, pantheon, 5.00).
costo_ingresso(roma, casa_delle_vestali, 8.00).
costo_ingresso(roma, colosseo, 16.00).
costo_ingresso(roma, palazzo_quirinale, 12.00).
costo_ingresso(roma, palazzo_civilta_italiana, 6.00).
costo_ingresso(roma, museo_ara_pacis, 10.00).
costo_ingresso(roma, piramide_cestia, 4.00).
costo_ingresso(roma, castel_sant_angelo, 14.00).
costo_ingresso(roma, foro_romano, 12.00).
costo_ingresso(roma, terme_caracalla, 8.00).

costo_ingresso(barcellona, sagrada_familia, 25.00).
costo_ingresso(barcellona, park_guell, 10.00).
costo_ingresso(barcellona, casa_batllo, 35.00).
costo_ingresso(barcellona, casa_mila_la_pedrera, 28.00).
costo_ingresso(barcellona, museu_picasso, 12.00).
costo_ingresso(barcellona, palau_de_la_musica_catalana, 20.00).
costo_ingresso(barcellona, museu_nacional_d_art_de_catalunya, 12.00).
costo_ingresso(barcellona, poble_espanyol, 14.00).
costo_ingresso(barcellona, montjuic_castle, 5.00).
costo_ingresso(barcellona, fundacio_joan_miro, 13.00).
costo_ingresso(barcellona, camp_nou, 28.00).
costo_ingresso(barcellona, tibidabo_panorama, 7.50).
costo_ingresso(barcellona, tibidabo_amusement_park, 35.00).
costo_ingresso(barcellona, museu_d_historia_de_catalunya, 6.00).
costo_ingresso(barcellona, torre_glories, 15.00).


% ============================================================================
% CATEGORIE DEI POI
% ============================================================================

category(roma, pantheon, monumento).
category(roma, casa_delle_vestali, monumento).
category(roma, san_giovanni_in_laterano, basilica).
category(roma, basilica_san_pietro, basilica).
category(roma, santa_maria_maggiore, basilica).
category(roma, basilica_san_paolo, basilica).
category(roma, colosseo, monumento).
category(roma, piazza_campidoglio, piazza).
category(roma, palazzo_quirinale, palazzo).
category(roma, fontana_trevi, fontana).
category(roma, palazzo_civilta_italiana, museo).
category(roma, arco_costantino, monumento).
category(roma, museo_ara_pacis, museo).
category(roma, palazzo_giustizia, edificio_pubblico).
category(roma, ponte_sant_angelo, ponte).
category(roma, piramide_cestia, monumento).
category(roma, porta_maggiore, monumento).
category(roma, piazza_spagna, piazza).
category(roma, piazza_navona, piazza).
category(roma, piazza_san_pietro, piazza).
category(roma, colonna_marco_aurelio, monumento).
category(roma, castel_sant_angelo, castello).
category(roma, piazza_popolo, piazza).
category(roma, piazza_repubblica, piazza).
category(roma, foro_romano, sito_archeologico).
category(roma, terme_caracalla, sito_archeologico).
category(roma, parco_acquedotti, parco).

category(barcellona, sagrada_familia, basilica).
category(barcellona, park_guell, parco).
category(barcellona, casa_batllo, edificio_storico).
category(barcellona, casa_mila_la_pedrera, edificio_storico).
category(barcellona, la_rambla, viale).
category(barcellona, mercat_de_la_boqueria, mercato).
category(barcellona, placa_de_catalunya, piazza).
category(barcellona, museu_picasso, museo).
category(barcellona, palau_de_la_musica_catalana, teatro).
category(barcellona, museu_nacional_d_art_de_catalunya, museo).
category(barcellona, poble_espanyol, museo).
category(barcellona, magic_fountain_of_montjuic, fontana).
category(barcellona, montjuic_castle, castello).
category(barcellona, fundacio_joan_miro, museo).
category(barcellona, camp_nou, stadio).
category(barcellona, tibidabo_panorama, panoramico).
category(barcellona, tibidabo_amusement_park, parco_divertimenti).
category(barcellona, passeig_de_gracia, viale).
category(barcellona, illa_de_la_discordia, architettura).
category(barcellona, catedral_di_barcelona, cattedrale).
category(barcellona, la_barceloneta_beach, spiaggia).
category(barcellona, port_vell_maremagnum, porto).
category(barcellona, museu_d_historia_de_catalunya, museo).
category(barcellona, torre_glories, torre).


% ============================================================================
% ORARI STAGIONALI
% ============================================================================

% Pantheon
orario_primavera_estate(roma, pantheon, [lun,mar,mer,gio,ven,sab,dom], "09:00-20:00").
orario_autunno_inverno(roma, pantheon,  [lun,mar,mer,gio,ven,sab,dom], "09:00-18:00").

% Casa delle Vestali
orario_primavera_estate(roma, casa_delle_vestali, [lun,mar,mer,gio,ven,sab,dom], "08:30-19:30").
orario_autunno_inverno(roma, casa_delle_vestali,  [lun,mar,mer,gio,ven,sab,dom], "08:30-17:30").

% San Giovanni in Laterano
orario_primavera_estate(roma, san_giovanni_in_laterano, [lun,mar,mer,gio,ven,sab,dom], "07:00-19:00").
orario_autunno_inverno(roma, san_giovanni_in_laterano,  [lun,mar,mer,gio,ven,sab,dom], "07:00-18:00").

% Santa Maria Maggiore
orario_primavera_estate(roma, santa_maria_maggiore, [lun,mar,mer,gio,ven,sab,dom], "07:00-19:00").
orario_autunno_inverno(roma, santa_maria_maggiore,  [lun,mar,mer,gio,ven,sab,dom], "07:00-18:00").

% Basilica San Paolo
orario_primavera_estate(roma, basilica_san_paolo, [lun,mar,mer,gio,ven,sab,dom], "07:00-19:00").
orario_autunno_inverno(roma, basilica_san_paolo,  [lun,mar,mer,gio,ven,sab,dom], "07:00-18:00").

% Palazzo della Civiltà Italiana
orario_primavera_estate(roma, palazzo_civilta_italiana, [lun,mar,mer,gio,ven,sab,dom], "10:00-20:00").
orario_autunno_inverno(roma, palazzo_civilta_italiana,  [lun,mar,mer,gio,ven,sab,dom], "10:00-18:00").

% Museo Ara Pacis
orario_primavera_estate(roma, museo_ara_pacis, [lun,mar,mer,gio,ven,sab,dom], "09:30-20:00").
orario_autunno_inverno(roma, museo_ara_pacis,  [lun,mar,mer,gio,ven,sab,dom], "09:30-18:00").

% Palazzo del Quirinale
orario_primavera_estate(roma, palazzo_quirinale, [lun,mar,mer,gio,ven,sab,dom], "10:00-19:00").
orario_autunno_inverno(roma, palazzo_quirinale,  [lun,mar,mer,gio,ven,sab,dom], "10:00-17:00").

% Foro Romano
orario_primavera_estate(roma, foro_romano, [lun,mar,mer,gio,ven,sab,dom], "08:30-19:30").
orario_autunno_inverno(roma, foro_romano,  [lun,mar,mer,gio,ven,sab,dom], "08:30-17:00").

% Terme di Caracalla
orario_primavera_estate(roma, terme_caracalla, [mar,mer,gio,ven,sab,dom], "09:00-19:30").
orario_autunno_inverno(roma, terme_caracalla,  [mar,mer,gio,ven,sab,dom], "09:00-17:00").

% Piramide Cestia
orario_primavera_estate(roma, piramide_cestia, [lun,mar,mer,gio,ven,sab,dom], "09:00-19:00").
orario_autunno_inverno(roma, piramide_cestia,  [lun,mar,mer,gio,ven,sab,dom], "09:00-17:00").

% Basilica San Pietro
orario_primavera_estate(roma, basilica_san_pietro, [lun,mar,mer,gio,ven,sab,dom], "07:00-19:30").
orario_autunno_inverno(roma, basilica_san_pietro,  [lun,mar,mer,gio,ven,sab,dom], "07:00-18:00").

% Colosseo
orario_primavera_estate(roma, colosseo,            [lun,mar,mer,gio,ven,sab,dom], "08:30-20:00").
orario_autunno_inverno(roma, colosseo,             [lun,mar,mer,gio,ven,sab,dom], "08:30-17:00").

% Castel Sant Angelo
orario_primavera_estate(roma, castel_sant_angelo,  [mar,mer,gio,ven,sab,dom],     "09:00-20:00").
orario_autunno_inverno(roma, castel_sant_angelo,   [mar,mer,gio,ven,sab,dom],     "09:00-18:00").

% Fontana di Trevi
orario_primavera_estate(roma, fontana_trevi, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, fontana_trevi,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza di Spagna
orario_primavera_estate(roma, piazza_spagna, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_spagna,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza Navona
orario_primavera_estate(roma, piazza_navona, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_navona,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza San Pietro
orario_primavera_estate(roma, piazza_san_pietro, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_san_pietro,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza del Popolo
orario_primavera_estate(roma, piazza_popolo, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_popolo,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza della Repubblica
orario_primavera_estate(roma, piazza_repubblica, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_repubblica,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Piazza del Campidoglio
orario_primavera_estate(roma, piazza_campidoglio, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, piazza_campidoglio,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Ponte Sant Angelo
orario_primavera_estate(roma, ponte_sant_angelo, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, ponte_sant_angelo,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Porta Maggiore
orario_primavera_estate(roma, porta_maggiore, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, porta_maggiore,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Arco di Costantino
orario_primavera_estate(roma, arco_costantino, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, arco_costantino,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Colonna di Marco Aurelio
orario_primavera_estate(roma, colonna_marco_aurelio, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(roma, colonna_marco_aurelio,  [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Parco degli Acquedotti
orario_primavera_estate(roma, parco_acquedotti, [lun,mar,mer,gio,ven,sab,dom], "07:00-19:00").
orario_autunno_inverno(roma, parco_acquedotti,  [lun,mar,mer,gio,ven,sab,dom], "07:00-17:00").

% Sagrada Familia
orario_primavera_estate(barcellona, sagrada_familia, [lun,mar,mer,gio,ven,sab,dom], "09:00-20:00").
orario_autunno_inverno(barcellona, sagrada_familia, [lun,mar,mer,gio,ven,sab,dom], "09:00-18:00").

% Park Guell
orario_primavera_estate(barcellona, park_guell, [lun,mar,mer,gio,ven,sab,dom], "09:00-20:00").
orario_autunno_inverno(barcellona, park_guell, [lun,mar,mer,gio,ven,sab,dom], "09:00-18:00").

% Casa Batllo
orario_primavera_estate(barcellona, casa_batllo, [lun,mar,mer,gio,ven,sab,dom], "09:00-21:00").
orario_autunno_inverno(barcellona, casa_batllo, [lun,mar,mer,gio,ven,sab,dom], "09:00-19:00").

% Casa Mila La Pedrera
orario_primavera_estate(barcellona, casa_mila_la_pedrera, [lun,mar,mer,gio,ven,sab,dom], "09:00-20:00").
orario_autunno_inverno(barcellona, casa_mila_la_pedrera, [lun,mar,mer,gio,ven,sab,dom], "09:00-18:00").

% La Rambla
orario_primavera_estate(barcellona, la_rambla, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, la_rambla, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Mercat de la Boqueria
orario_primavera_estate(barcellona, mercat_de_la_boqueria, [lun,mar,mer,gio,ven,sab], "08:00-20:30").
orario_autunno_inverno(barcellona, mercat_de_la_boqueria, [lun,mar,mer,gio,ven,sab], "08:00-19:30").

% Placa de Catalunya
orario_primavera_estate(barcellona, placa_de_catalunya, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, placa_de_catalunya, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Museu Picasso
orario_primavera_estate(barcellona, museu_picasso, [mar,mer,gio,ven,sab,dom], "10:00-19:00").
orario_autunno_inverno(barcellona, museu_picasso, [mar,mer,gio,ven,sab,dom], "10:00-17:00").

% Palau de la Musica Catalana
orario_primavera_estate(barcellona, palau_de_la_musica_catalana, [lun,mar,mer,gio,ven,sab], "10:00-15:30").
orario_autunno_inverno(barcellona, palau_de_la_musica_catalana, [lun,mar,mer,gio,ven,sab], "10:00-15:30").

% Museu Nacional d Art de Catalunya
orario_primavera_estate(barcellona, museu_nacional_d_art_de_catalunya, [mar,mer,gio,ven,sab,dom], "10:00-18:00").
orario_autunno_inverno(barcellona, museu_nacional_d_art_de_catalunya, [mar,mer,gio,ven,sab,dom], "10:00-16:00").

% Poble Espanyol
orario_primavera_estate(barcellona, poble_espanyol, [lun,mar,mer,gio,ven,sab,dom], "09:00-20:00").
orario_autunno_inverno(barcellona, poble_espanyol, [lun,mar,mer,gio,ven,sab,dom], "09:00-18:00").

% Magic Fountain of Montjuic
orario_primavera_estate(barcellona, magic_fountain_of_montjuic, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, magic_fountain_of_montjuic, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Montjuic Castle
orario_primavera_estate(barcellona, montjuic_castle, [lun,mar,mer,gio,ven,sab,dom], "10:00-20:00").
orario_autunno_inverno(barcellona, montjuic_castle, [lun,mar,mer,gio,ven,sab,dom], "10:00-18:00").

% Fundacio Joan Miro
orario_primavera_estate(barcellona, fundacio_joan_miro, [mar,mer,gio,ven,sab,dom], "10:00-18:00").
orario_autunno_inverno(barcellona, fundacio_joan_miro, [mar,mer,gio,ven,sab,dom], "10:00-16:00").

% Camp Nou
orario_primavera_estate(barcellona, camp_nou, [lun,mar,mer,gio,ven,sab,dom], "10:00-18:30").
orario_autunno_inverno(barcellona, camp_nou, [lun,mar,mer,gio,ven,sab,dom], "10:00-17:30").

% Tibidabo Panorama
orario_primavera_estate(barcellona, tibidabo_panorama, [lun,mar,mer,gio,ven,sab,dom], "10:00-18:00").
orario_autunno_inverno(barcellona, tibidabo_panorama, [lun,mar,mer,gio,ven,sab,dom], "10:00-16:00").

% Tibidabo Amusement Park
orario_primavera_estate(barcellona, tibidabo_amusement_park, [lun,mar,mer,gio,ven,sab,dom], "11:00-20:00").
orario_autunno_inverno(barcellona, tibidabo_amusement_park, [lun,mar,mer,gio,ven,sab,dom], "11:00-18:00").

% Passeig de Gracia
orario_primavera_estate(barcellona, passeig_de_gracia, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, passeig_de_gracia, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Illa de la Discordia
orario_primavera_estate(barcellona, illa_de_la_discordia, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, illa_de_la_discordia, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Catedral di Barcelona
orario_primavera_estate(barcellona, catedral_di_barcelona, [lun,mar,mer,gio,ven,sab,dom], "08:00-19:30").
orario_autunno_inverno(barcellona, catedral_di_barcelona, [lun,mar,mer,gio,ven,sab,dom], "08:00-18:30").

% La Barceloneta Beach
orario_primavera_estate(barcellona, la_barceloneta_beach, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, la_barceloneta_beach, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Port Vell Maremagnum
orario_primavera_estate(barcellona, port_vell_maremagnum, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").
orario_autunno_inverno(barcellona, port_vell_maremagnum, [lun,mar,mer,gio,ven,sab,dom], "Sempre aperto").

% Museu d Historia de Catalunya
orario_primavera_estate(barcellona, museu_d_historia_de_catalunya, [mar,mer,gio,ven,sab,dom], "10:00-20:00").
orario_autunno_inverno(barcellona, museu_d_historia_de_catalunya, [mar,mer,gio,ven,sab,dom], "10:00-18:00").

% Torre Glories
orario_primavera_estate(barcellona, torre_glories, [lun,mar,mer,gio,ven,sab,dom], "10:00-20:00").
orario_autunno_inverno(barcellona, torre_glories, [lun,mar,mer,gio,ven,sab,dom], "10:00-18:00").


% Emisferi e stagioni
emisfero(roma, boreale).
emisfero(barcellona, boreale).

% 3 mesi per stagione (emisfero boreale)
stagione(boreale, inverno,   [dic,gen,feb]).
stagione(boreale, primavera, [mar,apr,mag]).
stagione(boreale, estate,    [giu,lug,ago]).
stagione(boreale, autunno,   [set,ott,nov]).

% 3 mesi per stagione (emisfero australe)
stagione(australe, inverno,   [giu,lug,ago]).
stagione(australe, primavera, [set,ott,nov]).
stagione(australe, estate,    [dic,gen,feb]).
stagione(australe, autunno,   [mar,apr,mag]).

% ============================================================================
% REGOLE 
% ============================================================================

poi_gratuiti(Citta, ListaPOI) :-
findall(NomePOI, showplace(Citta, NomePOI, _, _, _, gratuito, _), ListaPOI).

poi_pagamento(Citta, ListaPOI) :-
findall(NomePOI, showplace(Citta, NomePOI, _, _, _, pagamento, _), ListaPOI).

info_poi(Citta, NomePOI, Lat, Lon, Valutazione, Costo, ID) :-
showplace(Citta, NomePOI, Lat, Lon, Valutazione, Costo, ID).

poi_citta(Citta, ListaPOI) :-
findall(NomePOI, showplace(Citta, NomePOI, _, _, _, _, _), ListaPOI).

poi_categoria(Citta, NomePOI, Categoria) :-
category(Citta, NomePOI, Categoria).

numero_poi(Citta, Numero) :-
findall(_, showplace(Citta, _, _, _, _, _, _), Lista),
length(Lista, Numero).

% ============================================================================
% REGOLE ORARI
% ============================================================================

mese_stagione(Citta,Mese,Stagione) :-
emisfero(Citta, Emisfero),
stagione(Emisfero, Stagione, Mesi),
member(Mese, Mesi).

stagione_gruppo(primavera, primavera_estate).
stagione_gruppo(autunno, autunno_inverno).
stagione_gruppo(inverno, autunno_inverno).
stagione_gruppo(estate, primavera_estate).

orario_stagione(Citta, NomePOI, Mese, Giorno, Orario) :-
 mese_stagione(Citta, Mese, Stagione),
 stagione_gruppo(Stagione, primavera_estate),
 orario_primavera_estate(Citta, NomePOI, Giorni, Orario),
 member(Giorno, Giorni).

orario_stagione(Citta, NomePOI, Mese, Giorno, Orario) :-
 mese_stagione(Citta, Mese, Stagione),
 stagione_gruppo(Stagione, autunno_inverno),
 orario_autunno_inverno(Citta, NomePOI, Giorni, Orario),
 member(Giorno, Giorni).

% ============================================================================
% REGOLE VISITABILE INTERNAMENTE O ESTERNAMENTE
% ============================================================================

poi_interno(Citta, Poi) :-
    showplace(Citta, Poi, _, _, _, pagamento, _).

poi_interno(Citta, Poi) :-
    showplace(Citta, Poi, _, _, _, gratuito, _),
    (orario_primavera_estate(Citta, Poi, _, OrarioPE) ; orario_autunno_inverno(Citta, Poi, _, OrarioAI)),
    OrarioPE \= "Sempre aperto",
    OrarioAI \= "Sempre aperto".

poi_esterno(Citta, Poi) :-
    showplace(Citta, Poi, _, _, _, gratuito, _),
    (orario_primavera_estate(Citta, Poi, _, "Sempre aperto") ; orario_autunno_inverno(Citta, Poi, _, "Sempre aperto")).

% ============================================================================
% DISTANZA EUCLIDEA
% ============================================================================

distanza_euclidea(Citta, Poi1, Poi2, Distanza) :-
 showplace(Citta, Poi1, Lat1, Lon1, _, _, _),
 showplace(Citta, Poi2, Lat2, Lon2, _, _, _),
 Distanza is sqrt((Lat1 - Lat2)^2 + (Lon1 - Lon2)^2).

% ============================================================================
% VALUTAZIONE MEDIA
% ============================================================================

valutazione_media(Citta,Poi1,Poi2,Media) :-
 showplace(Citta, Poi1, _, _, Valutazione1, _, _),
 showplace(Citta, Poi2, _, _, Valutazione2, _, _),
 Media is ((Valutazione1 + Valutazione2) / 2).

% ============================================================================
% COSTO ARCO
% ============================================================================
 
 costo_arco(Citta,Poi1,Poi2,Costo) :-
  Alpha= 1000.0,
  Beta= 1.0,
  L=100,
  distanza_euclidea(Citta,Poi1,Poi2,Distanza),
  valutazione_media(Citta,Poi1,Poi2,Media),
  % Calcolo del costo: somma di fattore distanza e fattore valutazione
  FattoreDistanza is (Alpha * Distanza * (1+(Distanza*L))),
  FattoreValutazione is (Beta * (5-Media)),
  Costo is FattoreDistanza + FattoreValutazione.

% Verifica se un punto è dentro il rombo corretto (con Start e Goal al centro dei lati corti)
punto_dentro_rombo(Lat, Lon, VerticeSinistroSupLat, VerticeSinistroSupLon, 
                           VerticeDestroSupLat, VerticeDestroSupLon,
                           VerticeSinistroInfLat, VerticeSinistroInfLon,
                           VerticeDestroInfLat, VerticeDestroInfLon) :-
    % Verifica se il punto è dentro il quadrilatero formato dai 4 vertici
    % Usa la formula del punto in poligono per un quadrilatero
    punto_dentro_quadrilatero(Lat, Lon, VerticeSinistroSupLat, VerticeSinistroSupLon, 
                             VerticeDestroSupLat, VerticeDestroSupLon,
                             VerticeDestroInfLat, VerticeDestroInfLon,
                             VerticeSinistroInfLat, VerticeSinistroInfLon).

% Verifica se un punto è dentro un quadrilatero
punto_dentro_quadrilatero(Lat, Lon, Lat1, Lon1, Lat2, Lon2, Lat3, Lon3, Lat4, Lon4) :-
    % Implementazione del point-in-polygon per un quadrilatero
    % Conta il numero di intersezioni con i lati
    conta_intersezioni(Lat, Lon, Lat1, Lon1, Lat2, Lon2, Count1),
    conta_intersezioni(Lat, Lon, Lat2, Lon2, Lat3, Lon3, Count2),
    conta_intersezioni(Lat, Lon, Lat3, Lon3, Lat4, Lon4, Count3),
    conta_intersezioni(Lat, Lon, Lat4, Lon4, Lat1, Lon1, Count4),
    TotalCount is Count1 + Count2 + Count3 + Count4,
    TotalCount mod 2 =:= 1.

% Conta le intersezioni di una linea orizzontale con un segmento
conta_intersezioni(Lat, Lon, Lat1, Lon1, Lat2, Lon2, Count) :-
    (Lat1 =:= Lat2 ->
        Count = 0
    ;
        (Lat1 < Lat2 ->
            (Lat >= Lat1, Lat < Lat2 ->
                % Calcola l intersezione
                T is (Lat - Lat1) / (Lat2 - Lat1),
                IntersectionLon is Lon1 + T * (Lon2 - Lon1),
                (IntersectionLon > Lon ->
                    Count = 1
                ;
                    Count = 0
                )
            ;
                Count = 0
            )
        ;
            (Lat >= Lat2, Lat < Lat1 ->
                % Calcola l intersezione
                T is (Lat - Lat1) / (Lat2 - Lat1),
                IntersectionLon is Lon1 + T * (Lon2 - Lon1),
                (IntersectionLon > Lon ->
                    Count = 1
                ;
                    Count = 0
                )
            ;
                Count = 0
            )
        )
    ).

% ============================================================================
% FUNZIONI AUSILIARIE
% ============================================================================

% Trova il minimo di una lista
minimo_lista([X], X).
minimo_lista([X|Rest], Min) :-
    minimo_lista(Rest, RestMin),
    Min is min(X, RestMin).

% Trova il massimo di una lista
massimo_lista([X], X).
massimo_lista([X|Rest], Max) :-
    massimo_lista(Rest, RestMax),
    Max is max(X, RestMax).

% ============================================================================
% FUNZIONE GENERICA PER CALCOLARE POI CON LARGHEZZA VARIABILE
% ============================================================================

% Trova i POI nell area a rombo tra Start e Goal con larghezza percentuale variabile
poi_in_area_ricerca_percentuale(Citta, Start, Goal, Percentuale, POILista) :-
    % Ottieni coordinate di Start e Goal
    showplace(Citta, Start, LatStart, LonStart, _, _, _),
    showplace(Citta, Goal, LatGoal, LonGoal, _, _, _),
    
    % Calcola la distanza tra i due POI
    distanza_euclidea(Citta, Start, Goal, DistanzaTotale),
    
    % Larghezza del rombo = Percentuale della distanza totale
    LarghezzaRombo is DistanzaTotale * (Percentuale / 100),
    
    % Calcola l angolo della direzione tra Start e Goal
    DeltaLat is LatGoal - LatStart,
    DeltaLon is LonGoal - LonStart,
    Angolo is atan2(DeltaLon, DeltaLat),
    
    % Calcola i vettori perpendicolari (sinistra e destra)
    AngoloSinistra is Angolo + (pi/2),
    AngoloDestra is Angolo - (pi/2),
    
    % Calcola la direzione perpendicolare alla linea Start-Goal
    % Larghezza perpendicolare = LarghezzaRombo/2
    LarghezzaPerpendicolare is LarghezzaRombo / 2,
    
    % Vertici del rombo (4 vertici agli estremi)
    % Vertice sinistro superiore
    VerticeSinistroSupLat is LatStart + LarghezzaPerpendicolare * cos(AngoloSinistra),
    VerticeSinistroSupLon is LonStart + LarghezzaPerpendicolare * sin(AngoloSinistra),
    
    % Vertice destro superiore  
    VerticeDestroSupLat is LatStart + LarghezzaPerpendicolare * cos(AngoloDestra),
    VerticeDestroSupLon is LonStart + LarghezzaPerpendicolare * sin(AngoloDestra),
    
    % Vertice destro inferiore
    VerticeDestroInfLat is LatGoal + LarghezzaPerpendicolare * cos(AngoloDestra),
    VerticeDestroInfLon is LonGoal + LarghezzaPerpendicolare * sin(AngoloDestra),
    
    % Vertice sinistro inferiore
    VerticeSinistroInfLat is LatGoal + LarghezzaPerpendicolare * cos(AngoloSinistra),
    VerticeSinistroInfLon is LonGoal + LarghezzaPerpendicolare * sin(AngoloSinistra),
    
    % Calcola i confini del rombo (bounding box)
    minimo_lista([LatStart, LatGoal, VerticeSinistroSupLat, VerticeDestroSupLat, VerticeSinistroInfLat, VerticeDestroInfLat], LatMin),
    massimo_lista([LatStart, LatGoal, VerticeSinistroSupLat, VerticeDestroSupLat, VerticeSinistroInfLat, VerticeDestroInfLat], LatMax),
    minimo_lista([LonStart, LonGoal, VerticeSinistroSupLon, VerticeDestroSupLon, VerticeSinistroInfLon, VerticeDestroInfLon], LonMin),
    massimo_lista([LonStart, LonGoal, VerticeSinistroSupLon, VerticeDestroSupLon, VerticeSinistroInfLon, VerticeDestroInfLon], LonMax),
    
    % Trova tutti i POI nell area del rombo
    % Prima trova tutti i POI nel bounding box (filtro veloce)
    findall((POI, Lat, Lon), 
            (showplace(Citta, POI, Lat, Lon, _, _, _),
             Lat >= LatMin, Lat =< LatMax,
             Lon >= LonMin, Lon =< LonMax),
            POIListaBox),
    % Ottimizzazione per percorsi molto lunghi: se ci sono troppi POI nel bounding box,
    % evita il controllo geometrico costoso e restituisci solo Start e Goal
    % La regola adattiva ridurrà poi la percentuale per trovare altri POI
    length(POIListaBox, NumPOIBox),
    (NumPOIBox > 40 ->
        % Troppi POI: restituisci solo Start e Goal per evitare calcoli costosi che bloccano
        POILista = [Start, Goal]
    ;
        % Pochi POI: filtra normalmente quelli dentro il rombo (calcolo preciso)
        findall(POI,
                (member((POI, Lat, Lon), POIListaBox),
                 (POI = Start ; POI = Goal ; 
                  (POI \= Start, POI \= Goal,
                   punto_dentro_rombo(Lat, Lon, VerticeSinistroSupLat, VerticeSinistroSupLon, 
                                            VerticeDestroSupLat, VerticeDestroSupLon,
                                            VerticeSinistroInfLat, VerticeSinistroInfLon,
                                            VerticeDestroInfLat, VerticeDestroInfLon)))),
                POILista)
    ).


% ============================================================================
% REGOLA ADATTIVA PER RIDURRE LA DIMENSIONE DEL ROMBO
% ============================================================================

% Regola adattiva che riduce automaticamente la dimensione del rombo fino a <= 10 POI
poi_in_area_ricerca_adattiva_semplice(Citta, Start, Goal, PercentualeFinale, POILista) :-
    poi_in_area_ricerca_adattiva_semplice_aux(Citta, Start, Goal, 100, POILista, PercentualeFinale).

% Funzione ausiliaria ricorsiva - caso base: <= 10 POI
poi_in_area_ricerca_adattiva_semplice_aux(Citta, Start, Goal, Percentuale, POILista, Percentuale) :-
    poi_in_area_ricerca_percentuale(Citta, Start, Goal, Percentuale, POILista),
    length(POILista, NumeroPOI),
    NumeroPOI =< 10.

% Funzione ausiliaria ricorsiva - caso ricorsivo: > 10 POI
poi_in_area_ricerca_adattiva_semplice_aux(Citta, Start, Goal, Percentuale, POILista, PercentualeFinale) :-
    poi_in_area_ricerca_percentuale(Citta, Start, Goal, Percentuale, POIListaTemp),
    length(POIListaTemp, NumeroPOI),
    NumeroPOI > 10,
    NuovaPercentuale is Percentuale - 5,
    NuovaPercentuale >= 5, % Evita di andare sotto il 5%
    poi_in_area_ricerca_adattiva_semplice_aux(Citta, Start, Goal, NuovaPercentuale, POILista, PercentualeFinale).

% ============================================================================
% ALGORITMO A* PER POI
% ============================================================================

% Algoritmo A* che trova il percorso ottimale
ricerca_percorso_ottimale(Citta, Start, Goal, Percorso, Costo) :-
    % Ottieni i POI dall area di ricerca adattiva
    poi_in_area_ricerca_adattiva_semplice(Citta, Start, Goal, _, POILista),
    
    % Verifica che Start e Goal siano nella lista
    member(Start, POILista),
    member(Goal, POILista),
    
    % Trova il percorso ottimale usando algoritmo A*
    calcola_percorso_astar(Citta, Start, Goal, POILista, Percorso, Costo).

% Algoritmo A* con funzione euristica
calcola_percorso_astar(Citta, Start, Goal, POILista, Percorso, Costo) :-
    % Inizializza la coda con il nodo di partenza
    % Formato: (f, g, h, nodo, percorso)
    distanza_euclidea(Citta, Start, Goal, HStart),
    ricerca_astar(Citta, Goal, POILista, [(HStart, 0, HStart, Start, [Start])], Percorso, Costo).

% Ricerca A* con coda di priorità
ricerca_astar(_Citta, Goal, _POILista, [(_, G, _, Goal, Percorso)|_], Percorso, G).

ricerca_astar(Citta, Goal, POILista, [(_, G, _, Current, Percorso)|Resto], PercorsoFinale, CostoFinale) :-
    Current \= Goal,
    
    % Trova tutti i vicini non visitati
    findall((FNew, GNew, HNew, Vicino, PercorsoNew),
            (member(Vicino, POILista),
             Vicino \= Current,
             \+ member(Vicino, Percorso),
             costo_arco(Citta, Current, Vicino, CostoArco),
             CostoArco > 0,
             GNew is G + CostoArco,
             distanza_euclidea(Citta, Vicino, Goal, HNew),
             FNew is GNew + HNew,
             append(Percorso, [Vicino], PercorsoNew)),
            Vicini),
    
    % Aggiungi i vicini alla coda
    append(Resto, Vicini, CodaNuova),
    
    % Ordina per f (costo totale stimato)
    sort(CodaNuova, CodaOrdinata),
    
    % Continua la ricerca
    ricerca_astar(Citta, Goal, POILista, CodaOrdinata, PercorsoFinale, CostoFinale).

