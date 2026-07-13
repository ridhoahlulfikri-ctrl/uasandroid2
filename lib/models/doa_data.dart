import 'doa_model.dart';

final List<Doa> defaultDoaList = [
    Doa(
    judul: 'Doa Sebelum Tidur',
    arab: 'اللَّهُمَّ بِاسْمِكَ أَمُوتُ وَأَحْيَا',
    latin: 'Allahumma bismika amuutu wa ahyaa',
    arti: 'Ya Allah, dengan nama-Mu aku mati dan aku hidup.',
    ),

    Doa(
    judul: 'Doa Bangun Tidur',
    arab: 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    latin: 'Alhamdulillahil ladzi ahyaanaa ba\'da maa amaatanaa wa ilaihin nusyuur.',
    arti: 'Segala puji bagi Allah yang telah menghidupkan kami setelah mematikan kami, dan kepada-Nya kami akan dibangkitkan.',
    ),

    Doa(
    judul: 'Doa Sebelum Makan',
    arab: 'اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ',
    latin: 'Allahumma baarik lanaa fiimaa razaqtanaa wa qinaa \'adzaaban naar.',
    arti: 'Ya Allah, berkahilah rezeki yang telah Engkau berikan kepada kami dan peliharalah kami dari siksa neraka.',
    ),

    Doa(
    judul: 'Doa Sesudah Makan',
    arab: 'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ',
    latin: 'Alhamdulillahil ladzi ath\'amanaa wa saqaanaa wa ja\'alanaa minal muslimiin.',
    arti: 'Segala puji bagi Allah yang telah memberi kami makan, memberi kami minum, dan menjadikan kami termasuk orang-orang Islam.',
    ),

    Doa(
    judul: 'Doa Masuk Rumah',
    arab: 'بِسْمِ اللَّهِ وَلَجْنَا، وَبِسْمِ اللَّهِ خَرَجْنَا، وَعَلَى رَبِّنَا تَوَكَّلْنَا',
    latin: 'Bismillaahi walajnaa wa bismillaahi kharajnaa wa \'alaa rabbinaa tawakkalnaa.',
    arti: 'Dengan nama Allah kami masuk, dengan nama Allah kami keluar, dan kepada Tuhan kami bertawakal.',
    ),

    Doa(
    judul: 'Doa Keluar Rumah',
    arab: 'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
    latin: 'Bismillaahi tawakkaltu \'alallaah, laa haula wa laa quwwata illaa billaah.',
    arti: 'Dengan nama Allah, aku bertawakal kepada Allah. Tiada daya dan kekuatan kecuali dengan pertolongan Allah.',
    ),

    Doa(
    judul: 'Doa Masuk Masjid',
    arab: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
    latin: 'Allahummaftah lii abwaaba rahmatik.',
    arti: 'Ya Allah, bukakanlah untukku pintu-pintu rahmat-Mu.',
    ),

    Doa(
    judul: 'Doa Keluar Masjid',
    arab: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
    latin: 'Allahumma innii as-aluka min fadhlik.',
    arti: 'Ya Allah, sesungguhnya aku memohon karunia-Mu.',
    ),

    Doa(
    judul: 'Doa Sebelum Belajar',
    arab: 'رَبِّ زِدْنِي عِلْمًا وَارْزُقْنِي فَهْمًا',
    latin: 'Rabbi zidnii \'ilman warzuqnii fahman.',
    arti: 'Ya Tuhanku, tambahkanlah ilmu kepadaku dan berikanlah aku pemahaman.',
    ),

    Doa(
    judul: 'Doa Sesudah Belajar',
    arab: 'اللَّهُمَّ إِنِّي أَسْتَوْدِعُكَ مَا عَلَّمْتَنِي فَارْدُدْهُ إِلَيَّ عِنْدَ حَاجَتِي إِلَيْهِ، وَلَا تُنْسِنِيهِ يَا رَبَّ الْعَالَمِينَ',
    latin: 'Allahumma innii astawdi\'uka maa \'allamtanii fardudhu ilayya \'inda haajatii ilaih, wa laa tunsiniihi yaa Rabbal \'aalamiin.',
    arti: 'Ya Allah, aku titipkan kepada-Mu ilmu yang telah Engkau ajarkan kepadaku. Kembalikanlah kepadaku ketika aku membutuhkannya dan jangan Engkau jadikan aku lupa terhadapnya, wahai Tuhan seluruh alam.',
    ),

    Doa(
    judul: 'Doa Sebelum Wudu',
    arab: 'بِسْمِ اللَّهِ',
    latin: 'Bismillāh.',
    arti: 'Dengan menyebut nama Allah.',
    ),

    Doa(
    judul: 'Doa Sesudah Wudu',
    arab: 'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ، اللَّهُمَّ اجْعَلْنِي مِنَ التَّوَّابِينَ وَاجْعَلْنِي مِنَ الْمُتَطَهِّرِينَ',
    latin: 'Asyhadu an lā ilāha illallāhu waḥdahū lā syarīka lah, wa asyhadu anna Muḥammadan \'abduhū wa rasūluh. Allāhummaj\'alnī minat-tawwābīn waj\'alnī minal-mutaṭahhirīn.',
    arti: 'Aku bersaksi bahwa tiada Tuhan selain Allah Yang Maha Esa, tiada sekutu bagi-Nya. Aku bersaksi bahwa Nabi Muhammad adalah hamba dan utusan-Nya. Ya Allah, jadikanlah aku termasuk orang-orang yang bertaubat dan orang-orang yang bersuci.',
    ),

    Doa(
    judul: 'Doa Masuk Kamar Mandi',
    arab: 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ',
    latin: 'Allāhumma innī a\'ūdzu bika minal-khubutsi wal-khabā\'its.',
    arti: 'Ya Allah, sesungguhnya aku berlindung kepada-Mu dari godaan setan laki-laki dan setan perempuan.',
    ),

    Doa(
    judul: 'Doa Keluar Kamar Mandi',
    arab: 'غُفْرَانَكَ',
    latin: 'Ghufrānaka.',
    arti: 'Aku memohon ampun kepada-Mu.',
    ),

    Doa(
    judul: 'Doa Memakai Pakaian',
    arab: 'الْحَمْدُ لِلَّهِ الَّذِي كَسَانِي هَذَا الثَّوْبَ وَرَزَقَنِيهِ مِنْ غَيْرِ حَوْلٍ مِنِّي وَلَا قُوَّةٍ',
    latin: 'Alḥamdulillāhilladzī kasānī hādzaṡ-ṡauba wa razaqanīhi min ghairi ḥaulin minnī wa lā quwwah.',
    arti: 'Segala puji bagi Allah yang telah memberiku pakaian ini sebagai rezeki tanpa daya dan kekuatan dariku.',
    ),

    Doa(
    judul: 'Doa Melepas Pakaian',
    arab: 'بِسْمِ اللَّهِ',
    latin: 'Bismillāh.',
    arti: 'Dengan menyebut nama Allah.',
    ),

    Doa(
    judul: 'Doa Bercermin',
    arab: 'اللَّهُمَّ كَمَا حَسَّنْتَ خَلْقِي فَحَسِّنْ خُلُقِي',
    latin: 'Allāhumma kamā ḥassanta khalqī faḥassin khuluqī.',
    arti: 'Ya Allah, sebagaimana Engkau telah membaguskan rupa tubuhku, maka baguskanlah pula akhlakku.',
    ),

    Doa(
    judul: 'Doa Naik Kendaraan',
    arab: 'بِسْمِ اللَّهِ ۚ الْحَمْدُ لِلَّهِ ۚ سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ ۝ وَإِنَّا إِلَىٰ رَبِّنَا لَمُنْقَلِبُونَ',
    latin: 'Bismillāh. Alḥamdulillāh. Subḥānalladzī sakhkhara lanā hādzā wa mā kunnā lahū muqrinīn. Wa innā ilā rabbinā lamunqalibūn.',
    arti: 'Dengan nama Allah. Segala puji bagi Allah. Maha Suci Allah yang telah menundukkan kendaraan ini bagi kami, padahal kami sebelumnya tidak mampu menguasainya. Dan sesungguhnya kepada Tuhan kami, kami akan kembali.',
    ),

    Doa(
    judul: 'Doa Ketika Hujan',
    arab: 'اللَّهُمَّ صَيِّبًا نَافِعًا',
    latin: 'Allahumma shayyiban naafi\'an.',
    arti: 'Ya Allah, jadikanlah hujan ini hujan yang bermanfaat.',
    ),

    Doa(
    judul: 'Doa Setelah Hujan',
    arab: 'مُطِرْنَا بِفَضْلِ اللَّهِ وَرَحْمَتِهِ',
    latin: 'Muthirnaa bifadhlillaahi wa rahmatih.',
    arti: 'Kami diberi hujan berkat karunia dan rahmat Allah.',
    ),

    Doa(
    judul: 'Doa Mendengar Petir',
    arab: 'سُبْحَانَ الَّذِي يُسَبِّحُ الرَّعْدُ بِحَمْدِهِ وَالْمَلَائِكَةُ مِنْ خِيفَتِهِ',
    latin: 'Subhaanalladzi yusabbihur ra\'du bihamdihi wal malaaikatu min khiifatih.',
    arti: 'Mahasuci Allah yang petir bertasbih dengan memuji-Nya, demikian pula para malaikat karena takut kepada-Nya.',
    ),

    Doa(
    judul: 'Doa Memohon Kesembuhan',
    arab: 'اللَّهُمَّ رَبَّ النَّاسِ أَذْهِبِ الْبَأْسَ، اشْفِ أَنْتَ الشَّافِي، لَا شِفَاءَ إِلَّا شِفَاؤُكَ، شِفَاءً لَا يُغَادِرُ سَقَمًا',
    latin: 'Allahumma rabban naasi adzhibil ba\'sa, isyfi antasy syaafii, laa syifaa-a illaa syifaa-uka, syifaa-an laa yughaadiru saqaman.',
    arti: 'Ya Allah, Tuhan seluruh manusia, hilangkanlah penyakit ini. Sembuhkanlah, Engkaulah Maha Penyembuh. Tidak ada kesembuhan selain kesembuhan dari-Mu, kesembuhan yang tidak meninggalkan penyakit.',
    ),

    Doa(
    judul: 'Doa Menjenguk Orang Sakit',
    arab: 'لَا بَأْسَ طَهُورٌ إِنْ شَاءَ اللَّهُ',
    latin: 'Laa ba\'sa, thahuurun in syaa Allah.',
    arti: 'Tidak mengapa, semoga sakit ini menjadi penyuci dosa, insya Allah.',
    ),

    Doa(
    judul: 'Doa Kedua Orang Tua',
    arab: 'رَبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
    latin: 'Rabbighfir lii wa liwaalidayya warhamhumaa kamaa rabbayaanii shaghiiraa.',
    arti: 'Ya Tuhanku, ampunilah aku dan kedua orang tuaku, sayangilah mereka sebagaimana mereka telah menyayangiku ketika aku kecil.',
    ),

    Doa(
    judul: 'Doa Memohon Rezeki',
    arab: 'اللَّهُمَّ اكْفِنِي بِحَلَالِكَ عَنْ حَرَامِكَ، وَأَغْنِنِي بِفَضْلِكَ عَمَّنْ سِوَاكَ',
    latin: 'Allahummakfinii bihalaalika \'an haraamika wa aghninii bifadhlika \'amman siwaak.',
    arti: 'Ya Allah, cukupkanlah aku dengan rezeki-Mu yang halal sehingga terhindar dari yang haram, dan kayakanlah aku dengan karunia-Mu dari selain-Mu.',
    ),

    Doa(
    judul: 'Doa Memohon Ilmu yang Bermanfaat',
    arab: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا، وَرِزْقًا طَيِّبًا، وَعَمَلًا مُتَقَبَّلًا',
    latin: 'Allahumma innii as-aluka \'ilman naafi\'an, wa rizqan thayyiban, wa \'amalan mutaqabbalan.',
    arti: 'Ya Allah, sesungguhnya aku memohon kepada-Mu ilmu yang bermanfaat, rezeki yang baik, dan amal yang Engkau terima.',
    ),

    Doa(
    judul: 'Doa Sapu Jagat',
    arab: 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
    latin: 'Rabbanaa aatinaa fid dunyaa hasanah, wa fil aakhirati hasanah, wa qinaa \'adzaaban naar.',
    arti: 'Ya Tuhan kami, berilah kami kebaikan di dunia, kebaikan di akhirat, dan peliharalah kami dari siksa neraka.',
    ),

    Doa(
    judul: 'Doa Setelah Salat',
    arab: 'أَسْتَغْفِرُ اللَّهَ، أَسْتَغْفِرُ اللَّهَ، أَسْتَغْفِرُ اللَّهَ. اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
    latin: 'Astaghfirullaah (3x). Allahumma antas salaam wa minkas salaam tabaarakta yaa dzal jalaali wal ikraam.',
    arti: 'Aku memohon ampun kepada Allah (3 kali). Ya Allah, Engkaulah Yang Maha Sejahtera, dari-Mu kesejahteraan. Mahaberkah Engkau, wahai Tuhan Yang Memiliki Keagungan dan Kemuliaan.',
    ),


];