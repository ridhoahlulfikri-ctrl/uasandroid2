import 'doa_model.dart';

final List<Doa> defaultDoaList = [
  Doa(
    judul: 'Doa Sebelum Tidur',
    arab: 'اللهم باسمك أموت وأحيا',
    latin: 'Allahumma bismika amuutu wa ahyaa',
    arti: 'Ya Allah, dengan nama-Mu aku mati dan aku hidup.',
  ),

  Doa(
    judul: 'Doa Bangun Tidur',
    arab: 'الحمد لله الذي أحيانا بعدما أماتنا وإليه النشور',
    latin:
        'Alhamdulillahil ladzi ahyana ba’da ma amatana wa ilaihin nusyur',
    arti:
        'Segala puji bagi Allah yang menghidupkan kami setelah mematikan kami dan kepada-Nya kami dibangkitkan.',
  ),

  Doa(
    judul: 'Doa Sebelum Makan',
    arab: 'اللهم بارك لنا فيما رزقتنا وقنا عذاب النار',
    latin: 'Allahumma barik lana fiima razaqtana wa qina adzaban naar',
    arti:
        'Ya Allah, berkahilah rezeki yang Engkau berikan kepada kami dan peliharalah kami dari siksa neraka.',
  ),

  Doa(
    judul: 'Doa Sesudah Makan',
    arab: 'الحمد لله الذي أطعمنا وسقانا وجعلنا من المسلمين',
    latin:
        'Alhamdulillahil ladzi ath’amana wa saqana wa ja’alana minal muslimin',
    arti:
        'Segala puji bagi Allah yang telah memberi kami makan dan minum serta menjadikan kami orang-orang muslim.',
  ),

  Doa(
    judul: 'Doa Masuk Rumah',
    arab: 'بسم الله ولجنا وبسم الله خرجنا وعلى ربنا توكلنا',
    latin:
        'Bismillahi walajna wa bismillahi kharajna wa ala rabbina tawakkalna',
    arti:
        'Dengan nama Allah kami masuk, dengan nama Allah kami keluar, dan kepada Tuhan kami bertawakal.',
  ),

  Doa(
    judul: 'Doa Keluar Rumah',
    arab: 'بسم الله توكلت على الله لا حول ولا قوة إلا بالله',
    latin:
        'Bismillahi tawakkaltu alallah la haula wa la quwwata illa billah',
    arti:
        'Dengan nama Allah, aku bertawakal kepada Allah. Tiada daya dan kekuatan kecuali dengan pertolongan Allah.',
  ),

  Doa(
    judul: 'Doa Masuk Masjid',
    arab: 'اللهم افتح لي أبواب رحمتك',
    latin: 'Allahummaftah li abwaba rahmatik',
    arti: 'Ya Allah, bukakanlah untukku pintu-pintu rahmat-Mu.',
  ),

  Doa(
    judul: 'Doa Keluar Masjid',
    arab: 'اللهم إني أسألك من فضلك',
    latin: 'Allahumma inni as-aluka min fadhlik',
    arti: 'Ya Allah, sesungguhnya aku memohon karunia-Mu.',
  ),

  Doa(
    judul: 'Doa Sebelum Belajar',
    arab: 'رب زدني علما وارزقني فهما',
    latin: 'Rabbi zidni ilma warzuqni fahma',
    arti: 'Ya Tuhanku, tambahkanlah ilmu kepadaku dan berikanlah aku pemahaman.',
  ),

  Doa(
    judul: 'Doa Sesudah Belajar',
    arab: 'اللهم انفعني بما علمتني وعلمني ما ينفعني',
    latin:
        'Allahumma anfa’ni bima allamtani wa allimni ma yanfa’uni',
    arti:
        'Ya Allah, jadikanlah ilmu yang Engkau ajarkan bermanfaat bagiku dan ajarkanlah kepadaku ilmu yang bermanfaat.',
  ),

  Doa(
    judul: 'Doa Sebelum Wudhu',
    arab: 'بسم الله',
    latin: 'Bismillah',
    arti: 'Dengan nama Allah.',
  ),

  Doa(
    judul: 'Doa Sesudah Wudhu',
    arab:
        'أشهد أن لا إله إلا الله وحده لا شريك له وأشهد أن محمدا عبده ورسوله',
    latin:
        'Asyhadu alla ilaha illallah wahdahu la syarika lah wa asyhadu anna Muhammadan abduhu wa rasuluh',
    arti:
        'Aku bersaksi bahwa tidak ada Tuhan selain Allah Yang Maha Esa, tiada sekutu bagi-Nya, dan aku bersaksi bahwa Muhammad adalah hamba dan utusan-Nya.',
  ),

  Doa(
    judul: 'Doa Masuk Kamar Mandi',
    arab: 'اللهم إني أعوذ بك من الخبث والخبائث',
    latin: 'Allahumma inni a’udzu bika minal khubutsi wal khabaa-its',
    arti:
        'Ya Allah, aku berlindung kepada-Mu dari godaan setan laki-laki dan perempuan.',
  ),

  Doa(
    judul: 'Doa Keluar Kamar Mandi',
    arab: 'غفرانك',
    latin: 'Ghufranaka',
    arti: 'Aku memohon ampun kepada-Mu.',
  ),

  Doa(
    judul: 'Doa Bepergian',
    arab:
        'سبحان الذي سخر لنا هذا وما كنا له مقرنين وإنا إلى ربنا لمنقلبون',
    latin:
        'Subhanalladzi sakhkhara lana hadza wa ma kunna lahu muqrinin wa inna ila rabbina lamunqalibun',
    arti:
        'Maha Suci Allah yang telah menundukkan kendaraan ini bagi kami, padahal kami sebelumnya tidak mampu menguasainya.',
  ),

  Doa(
    judul: 'Doa Naik Kendaraan',
    arab: 'بسم الله والحمد لله',
    latin: 'Bismillah walhamdulillah',
    arti: 'Dengan nama Allah dan segala puji bagi Allah.',
  ),

  Doa(
    judul: 'Doa Memohon Kesembuhan',
    arab:
        'اللهم رب الناس أذهب البأس اشف أنت الشافي لا شفاء إلا شفاؤك',
    latin:
        'Allahumma rabban nas adzhibil ba’s isyfi anta asy-syafi la syifa’a illa syifa’uk',
    arti:
        'Ya Allah Tuhan seluruh manusia, hilangkanlah penyakit ini. Sembuhkanlah, Engkaulah Maha Penyembuh.',
  ),

  Doa(
    judul: 'Doa Memohon Rezeki',
    arab: 'اللهم اكفني بحلالك عن حرامك وأغنني بفضلك عمن سواك',
    latin:
        'Allahummakfini bihalalika an haramika wa aghnini bifadhlika amman siwak',
    arti:
        'Ya Allah, cukupkanlah aku dengan rezeki yang halal sehingga terhindar dari yang haram, dan kayakanlah aku dengan karunia-Mu.',
  ),

  Doa(
    judul: 'Doa Kedua Orang Tua',
    arab:
        'رب اغفر لي ولوالدي وارحمهما كما ربياني صغيرا',
    latin:
        'Rabbighfir li wa liwalidayya warhamhuma kama rabbayani shaghira',
    arti:
        'Ya Tuhanku, ampunilah aku dan kedua orang tuaku, serta sayangilah mereka sebagaimana mereka menyayangiku di waktu kecil.',
  ),

  Doa(
    judul: 'Doa Setelah Salat',
    arab:
        'اللهم أنت السلام ومنك السلام تباركت يا ذا الجلال والإكرام',
    latin:
        'Allahumma antas salam wa minkas salam tabarakta ya dzal jalali wal ikram',
    arti:
        'Ya Allah, Engkaulah Maha Sejahtera, dari-Mu kesejahteraan, Maha Suci Engkau wahai Tuhan Yang Memiliki Keagungan dan Kemuliaan.',
  ),
];