// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uygulama_veritabani.dart';

// ignore_for_file: type=lint
class $YerelOdalarTable extends YerelOdalar
    with TableInfo<$YerelOdalarTable, YerelOdalarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YerelOdalarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _turMeta = const VerificationMeta('tur');
  @override
  late final GeneratedColumn<String> tur = GeneratedColumn<String>(
    'tur',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _adMeta = const VerificationMeta('ad');
  @override
  late final GeneratedColumn<String> ad = GeneratedColumn<String>(
    'ad',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aciklamaMeta = const VerificationMeta(
    'aciklama',
  );
  @override
  late final GeneratedColumn<String> aciklama = GeneratedColumn<String>(
    'aciklama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarYoluMeta = const VerificationMeta(
    'avatarYolu',
  );
  @override
  late final GeneratedColumn<String> avatarYolu = GeneratedColumn<String>(
    'avatar_yolu',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _davetKoduMeta = const VerificationMeta(
    'davetKodu',
  );
  @override
  late final GeneratedColumn<String> davetKodu = GeneratedColumn<String>(
    'davet_kodu',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duyuruModuMuMeta = const VerificationMeta(
    'duyuruModuMu',
  );
  @override
  late final GeneratedColumn<bool> duyuruModuMu = GeneratedColumn<bool>(
    'duyuru_modu_mu',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("duyuru_modu_mu" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ortakArkaPlanUrlMeta = const VerificationMeta(
    'ortakArkaPlanUrl',
  );
  @override
  late final GeneratedColumn<String> ortakArkaPlanUrl = GeneratedColumn<String>(
    'ortak_arka_plan_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seriSayaciMeta = const VerificationMeta(
    'seriSayaci',
  );
  @override
  late final GeneratedColumn<int> seriSayaci = GeneratedColumn<int>(
    'seri_sayaci',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _xpPuaniMeta = const VerificationMeta(
    'xpPuani',
  );
  @override
  late final GeneratedColumn<int> xpPuani = GeneratedColumn<int>(
    'xp_puani',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _seviyeMeta = const VerificationMeta('seviye');
  @override
  late final GeneratedColumn<int> seviye = GeneratedColumn<int>(
    'seviye',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sabitliMiMeta = const VerificationMeta(
    'sabitliMi',
  );
  @override
  late final GeneratedColumn<bool> sabitliMi = GeneratedColumn<bool>(
    'sabitli_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sabitli_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _arsivliMiMeta = const VerificationMeta(
    'arsivliMi',
  );
  @override
  late final GeneratedColumn<bool> arsivliMi = GeneratedColumn<bool>(
    'arsivli_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("arsivli_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _medyaGorunurluguEzmesiMeta =
      const VerificationMeta('medyaGorunurluguEzmesi');
  @override
  late final GeneratedColumn<bool> medyaGorunurluguEzmesi =
      GeneratedColumn<bool>(
        'medya_gorunurlugu_ezmesi',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("medya_gorunurlugu_ezmesi" IN (0, 1))',
        ),
      );
  static const VerificationMeta _okunmamisSayisiMeta = const VerificationMeta(
    'okunmamisSayisi',
  );
  @override
  late final GeneratedColumn<int> okunmamisSayisi = GeneratedColumn<int>(
    'okunmamis_sayisi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sonMesajOnizlemeMeta = const VerificationMeta(
    'sonMesajOnizleme',
  );
  @override
  late final GeneratedColumn<String> sonMesajOnizleme = GeneratedColumn<String>(
    'son_mesaj_onizleme',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _guncellenmeZamaniMeta = const VerificationMeta(
    'guncellenmeZamani',
  );
  @override
  late final GeneratedColumn<DateTime> guncellenmeZamani =
      GeneratedColumn<DateTime>(
        'guncellenme_zamani',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tur,
    ad,
    aciklama,
    avatarYolu,
    davetKodu,
    duyuruModuMu,
    ortakArkaPlanUrl,
    seriSayaci,
    xpPuani,
    seviye,
    sabitliMi,
    arsivliMi,
    medyaGorunurluguEzmesi,
    okunmamisSayisi,
    sonMesajOnizleme,
    guncellenmeZamani,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'yerel_odalar';
  @override
  VerificationContext validateIntegrity(
    Insertable<YerelOdalarData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tur')) {
      context.handle(
        _turMeta,
        tur.isAcceptableOrUnknown(data['tur']!, _turMeta),
      );
    } else if (isInserting) {
      context.missing(_turMeta);
    }
    if (data.containsKey('ad')) {
      context.handle(_adMeta, ad.isAcceptableOrUnknown(data['ad']!, _adMeta));
    }
    if (data.containsKey('aciklama')) {
      context.handle(
        _aciklamaMeta,
        aciklama.isAcceptableOrUnknown(data['aciklama']!, _aciklamaMeta),
      );
    }
    if (data.containsKey('avatar_yolu')) {
      context.handle(
        _avatarYoluMeta,
        avatarYolu.isAcceptableOrUnknown(data['avatar_yolu']!, _avatarYoluMeta),
      );
    }
    if (data.containsKey('davet_kodu')) {
      context.handle(
        _davetKoduMeta,
        davetKodu.isAcceptableOrUnknown(data['davet_kodu']!, _davetKoduMeta),
      );
    }
    if (data.containsKey('duyuru_modu_mu')) {
      context.handle(
        _duyuruModuMuMeta,
        duyuruModuMu.isAcceptableOrUnknown(
          data['duyuru_modu_mu']!,
          _duyuruModuMuMeta,
        ),
      );
    }
    if (data.containsKey('ortak_arka_plan_url')) {
      context.handle(
        _ortakArkaPlanUrlMeta,
        ortakArkaPlanUrl.isAcceptableOrUnknown(
          data['ortak_arka_plan_url']!,
          _ortakArkaPlanUrlMeta,
        ),
      );
    }
    if (data.containsKey('seri_sayaci')) {
      context.handle(
        _seriSayaciMeta,
        seriSayaci.isAcceptableOrUnknown(data['seri_sayaci']!, _seriSayaciMeta),
      );
    }
    if (data.containsKey('xp_puani')) {
      context.handle(
        _xpPuaniMeta,
        xpPuani.isAcceptableOrUnknown(data['xp_puani']!, _xpPuaniMeta),
      );
    }
    if (data.containsKey('seviye')) {
      context.handle(
        _seviyeMeta,
        seviye.isAcceptableOrUnknown(data['seviye']!, _seviyeMeta),
      );
    }
    if (data.containsKey('sabitli_mi')) {
      context.handle(
        _sabitliMiMeta,
        sabitliMi.isAcceptableOrUnknown(data['sabitli_mi']!, _sabitliMiMeta),
      );
    }
    if (data.containsKey('arsivli_mi')) {
      context.handle(
        _arsivliMiMeta,
        arsivliMi.isAcceptableOrUnknown(data['arsivli_mi']!, _arsivliMiMeta),
      );
    }
    if (data.containsKey('medya_gorunurlugu_ezmesi')) {
      context.handle(
        _medyaGorunurluguEzmesiMeta,
        medyaGorunurluguEzmesi.isAcceptableOrUnknown(
          data['medya_gorunurlugu_ezmesi']!,
          _medyaGorunurluguEzmesiMeta,
        ),
      );
    }
    if (data.containsKey('okunmamis_sayisi')) {
      context.handle(
        _okunmamisSayisiMeta,
        okunmamisSayisi.isAcceptableOrUnknown(
          data['okunmamis_sayisi']!,
          _okunmamisSayisiMeta,
        ),
      );
    }
    if (data.containsKey('son_mesaj_onizleme')) {
      context.handle(
        _sonMesajOnizlemeMeta,
        sonMesajOnizleme.isAcceptableOrUnknown(
          data['son_mesaj_onizleme']!,
          _sonMesajOnizlemeMeta,
        ),
      );
    }
    if (data.containsKey('guncellenme_zamani')) {
      context.handle(
        _guncellenmeZamaniMeta,
        guncellenmeZamani.isAcceptableOrUnknown(
          data['guncellenme_zamani']!,
          _guncellenmeZamaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_guncellenmeZamaniMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  YerelOdalarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YerelOdalarData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tur'],
      )!,
      ad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ad'],
      ),
      aciklama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aciklama'],
      )!,
      avatarYolu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_yolu'],
      ),
      davetKodu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}davet_kodu'],
      ),
      duyuruModuMu: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}duyuru_modu_mu'],
      )!,
      ortakArkaPlanUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ortak_arka_plan_url'],
      ),
      seriSayaci: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seri_sayaci'],
      )!,
      xpPuani: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp_puani'],
      )!,
      seviye: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seviye'],
      )!,
      sabitliMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sabitli_mi'],
      )!,
      arsivliMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}arsivli_mi'],
      )!,
      medyaGorunurluguEzmesi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}medya_gorunurlugu_ezmesi'],
      ),
      okunmamisSayisi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}okunmamis_sayisi'],
      )!,
      sonMesajOnizleme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}son_mesaj_onizleme'],
      ),
      guncellenmeZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}guncellenme_zamani'],
      )!,
    );
  }

  @override
  $YerelOdalarTable createAlias(String alias) {
    return $YerelOdalarTable(attachedDatabase, alias);
  }
}

class YerelOdalarData extends DataClass implements Insertable<YerelOdalarData> {
  /// Sunucu UUID oda kimliği.
  final String id;

  /// Oda türü: `group`, `direct`, `saved`.
  final String tur;

  /// Oda adı (DM için karşı kullanıcının görünen adı önbelleklenir).
  final String? ad;

  /// Oda açıklaması.
  final String aciklama;

  /// Oda profil görseli yolu.
  final String? avatarYolu;

  /// Grup davet kodu (`A7K9-M2P4`).
  final String? davetKodu;

  /// Yalnızca yöneticiler yazabilir modu.
  final bool duyuruModuMu;

  /// Paylaşımlı oda arka planı (odadaki herkes görür).
  final String? ortakArkaPlanUrl;

  /// Günlük grup serisi (Streak) sayacı.
  final int seriSayaci;

  /// Oda deneyim puanı (XP).
  final int xpPuani;

  /// Oda seviyesi (1..50).
  final int seviye;

  /// Kullanıcının bu odayı sabitleyip sabitlemediği.
  final bool sabitliMi;

  /// Kullanıcının bu odayı arşivleyip arşivlemediği.
  final bool arsivliMi;

  /// Oda bazlı Medya Görünürlüğü ezmesi (null: global ayarı kullan).
  final bool? medyaGorunurluguEzmesi;

  /// Okunmamış mesaj sayısı.
  final int okunmamisSayisi;

  /// Son mesaj önizleme metni.
  final String? sonMesajOnizleme;

  /// Son güncellenme zamanı (sıralama için).
  final DateTime guncellenmeZamani;
  const YerelOdalarData({
    required this.id,
    required this.tur,
    this.ad,
    required this.aciklama,
    this.avatarYolu,
    this.davetKodu,
    required this.duyuruModuMu,
    this.ortakArkaPlanUrl,
    required this.seriSayaci,
    required this.xpPuani,
    required this.seviye,
    required this.sabitliMi,
    required this.arsivliMi,
    this.medyaGorunurluguEzmesi,
    required this.okunmamisSayisi,
    this.sonMesajOnizleme,
    required this.guncellenmeZamani,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tur'] = Variable<String>(tur);
    if (!nullToAbsent || ad != null) {
      map['ad'] = Variable<String>(ad);
    }
    map['aciklama'] = Variable<String>(aciklama);
    if (!nullToAbsent || avatarYolu != null) {
      map['avatar_yolu'] = Variable<String>(avatarYolu);
    }
    if (!nullToAbsent || davetKodu != null) {
      map['davet_kodu'] = Variable<String>(davetKodu);
    }
    map['duyuru_modu_mu'] = Variable<bool>(duyuruModuMu);
    if (!nullToAbsent || ortakArkaPlanUrl != null) {
      map['ortak_arka_plan_url'] = Variable<String>(ortakArkaPlanUrl);
    }
    map['seri_sayaci'] = Variable<int>(seriSayaci);
    map['xp_puani'] = Variable<int>(xpPuani);
    map['seviye'] = Variable<int>(seviye);
    map['sabitli_mi'] = Variable<bool>(sabitliMi);
    map['arsivli_mi'] = Variable<bool>(arsivliMi);
    if (!nullToAbsent || medyaGorunurluguEzmesi != null) {
      map['medya_gorunurlugu_ezmesi'] = Variable<bool>(medyaGorunurluguEzmesi);
    }
    map['okunmamis_sayisi'] = Variable<int>(okunmamisSayisi);
    if (!nullToAbsent || sonMesajOnizleme != null) {
      map['son_mesaj_onizleme'] = Variable<String>(sonMesajOnizleme);
    }
    map['guncellenme_zamani'] = Variable<DateTime>(guncellenmeZamani);
    return map;
  }

  YerelOdalarCompanion toCompanion(bool nullToAbsent) {
    return YerelOdalarCompanion(
      id: Value(id),
      tur: Value(tur),
      ad: ad == null && nullToAbsent ? const Value.absent() : Value(ad),
      aciklama: Value(aciklama),
      avatarYolu: avatarYolu == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarYolu),
      davetKodu: davetKodu == null && nullToAbsent
          ? const Value.absent()
          : Value(davetKodu),
      duyuruModuMu: Value(duyuruModuMu),
      ortakArkaPlanUrl: ortakArkaPlanUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(ortakArkaPlanUrl),
      seriSayaci: Value(seriSayaci),
      xpPuani: Value(xpPuani),
      seviye: Value(seviye),
      sabitliMi: Value(sabitliMi),
      arsivliMi: Value(arsivliMi),
      medyaGorunurluguEzmesi: medyaGorunurluguEzmesi == null && nullToAbsent
          ? const Value.absent()
          : Value(medyaGorunurluguEzmesi),
      okunmamisSayisi: Value(okunmamisSayisi),
      sonMesajOnizleme: sonMesajOnizleme == null && nullToAbsent
          ? const Value.absent()
          : Value(sonMesajOnizleme),
      guncellenmeZamani: Value(guncellenmeZamani),
    );
  }

  factory YerelOdalarData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YerelOdalarData(
      id: serializer.fromJson<String>(json['id']),
      tur: serializer.fromJson<String>(json['tur']),
      ad: serializer.fromJson<String?>(json['ad']),
      aciklama: serializer.fromJson<String>(json['aciklama']),
      avatarYolu: serializer.fromJson<String?>(json['avatarYolu']),
      davetKodu: serializer.fromJson<String?>(json['davetKodu']),
      duyuruModuMu: serializer.fromJson<bool>(json['duyuruModuMu']),
      ortakArkaPlanUrl: serializer.fromJson<String?>(json['ortakArkaPlanUrl']),
      seriSayaci: serializer.fromJson<int>(json['seriSayaci']),
      xpPuani: serializer.fromJson<int>(json['xpPuani']),
      seviye: serializer.fromJson<int>(json['seviye']),
      sabitliMi: serializer.fromJson<bool>(json['sabitliMi']),
      arsivliMi: serializer.fromJson<bool>(json['arsivliMi']),
      medyaGorunurluguEzmesi: serializer.fromJson<bool?>(
        json['medyaGorunurluguEzmesi'],
      ),
      okunmamisSayisi: serializer.fromJson<int>(json['okunmamisSayisi']),
      sonMesajOnizleme: serializer.fromJson<String?>(json['sonMesajOnizleme']),
      guncellenmeZamani: serializer.fromJson<DateTime>(
        json['guncellenmeZamani'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tur': serializer.toJson<String>(tur),
      'ad': serializer.toJson<String?>(ad),
      'aciklama': serializer.toJson<String>(aciklama),
      'avatarYolu': serializer.toJson<String?>(avatarYolu),
      'davetKodu': serializer.toJson<String?>(davetKodu),
      'duyuruModuMu': serializer.toJson<bool>(duyuruModuMu),
      'ortakArkaPlanUrl': serializer.toJson<String?>(ortakArkaPlanUrl),
      'seriSayaci': serializer.toJson<int>(seriSayaci),
      'xpPuani': serializer.toJson<int>(xpPuani),
      'seviye': serializer.toJson<int>(seviye),
      'sabitliMi': serializer.toJson<bool>(sabitliMi),
      'arsivliMi': serializer.toJson<bool>(arsivliMi),
      'medyaGorunurluguEzmesi': serializer.toJson<bool?>(
        medyaGorunurluguEzmesi,
      ),
      'okunmamisSayisi': serializer.toJson<int>(okunmamisSayisi),
      'sonMesajOnizleme': serializer.toJson<String?>(sonMesajOnizleme),
      'guncellenmeZamani': serializer.toJson<DateTime>(guncellenmeZamani),
    };
  }

  YerelOdalarData copyWith({
    String? id,
    String? tur,
    Value<String?> ad = const Value.absent(),
    String? aciklama,
    Value<String?> avatarYolu = const Value.absent(),
    Value<String?> davetKodu = const Value.absent(),
    bool? duyuruModuMu,
    Value<String?> ortakArkaPlanUrl = const Value.absent(),
    int? seriSayaci,
    int? xpPuani,
    int? seviye,
    bool? sabitliMi,
    bool? arsivliMi,
    Value<bool?> medyaGorunurluguEzmesi = const Value.absent(),
    int? okunmamisSayisi,
    Value<String?> sonMesajOnizleme = const Value.absent(),
    DateTime? guncellenmeZamani,
  }) => YerelOdalarData(
    id: id ?? this.id,
    tur: tur ?? this.tur,
    ad: ad.present ? ad.value : this.ad,
    aciklama: aciklama ?? this.aciklama,
    avatarYolu: avatarYolu.present ? avatarYolu.value : this.avatarYolu,
    davetKodu: davetKodu.present ? davetKodu.value : this.davetKodu,
    duyuruModuMu: duyuruModuMu ?? this.duyuruModuMu,
    ortakArkaPlanUrl: ortakArkaPlanUrl.present
        ? ortakArkaPlanUrl.value
        : this.ortakArkaPlanUrl,
    seriSayaci: seriSayaci ?? this.seriSayaci,
    xpPuani: xpPuani ?? this.xpPuani,
    seviye: seviye ?? this.seviye,
    sabitliMi: sabitliMi ?? this.sabitliMi,
    arsivliMi: arsivliMi ?? this.arsivliMi,
    medyaGorunurluguEzmesi: medyaGorunurluguEzmesi.present
        ? medyaGorunurluguEzmesi.value
        : this.medyaGorunurluguEzmesi,
    okunmamisSayisi: okunmamisSayisi ?? this.okunmamisSayisi,
    sonMesajOnizleme: sonMesajOnizleme.present
        ? sonMesajOnizleme.value
        : this.sonMesajOnizleme,
    guncellenmeZamani: guncellenmeZamani ?? this.guncellenmeZamani,
  );
  YerelOdalarData copyWithCompanion(YerelOdalarCompanion data) {
    return YerelOdalarData(
      id: data.id.present ? data.id.value : this.id,
      tur: data.tur.present ? data.tur.value : this.tur,
      ad: data.ad.present ? data.ad.value : this.ad,
      aciklama: data.aciklama.present ? data.aciklama.value : this.aciklama,
      avatarYolu: data.avatarYolu.present
          ? data.avatarYolu.value
          : this.avatarYolu,
      davetKodu: data.davetKodu.present ? data.davetKodu.value : this.davetKodu,
      duyuruModuMu: data.duyuruModuMu.present
          ? data.duyuruModuMu.value
          : this.duyuruModuMu,
      ortakArkaPlanUrl: data.ortakArkaPlanUrl.present
          ? data.ortakArkaPlanUrl.value
          : this.ortakArkaPlanUrl,
      seriSayaci: data.seriSayaci.present
          ? data.seriSayaci.value
          : this.seriSayaci,
      xpPuani: data.xpPuani.present ? data.xpPuani.value : this.xpPuani,
      seviye: data.seviye.present ? data.seviye.value : this.seviye,
      sabitliMi: data.sabitliMi.present ? data.sabitliMi.value : this.sabitliMi,
      arsivliMi: data.arsivliMi.present ? data.arsivliMi.value : this.arsivliMi,
      medyaGorunurluguEzmesi: data.medyaGorunurluguEzmesi.present
          ? data.medyaGorunurluguEzmesi.value
          : this.medyaGorunurluguEzmesi,
      okunmamisSayisi: data.okunmamisSayisi.present
          ? data.okunmamisSayisi.value
          : this.okunmamisSayisi,
      sonMesajOnizleme: data.sonMesajOnizleme.present
          ? data.sonMesajOnizleme.value
          : this.sonMesajOnizleme,
      guncellenmeZamani: data.guncellenmeZamani.present
          ? data.guncellenmeZamani.value
          : this.guncellenmeZamani,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YerelOdalarData(')
          ..write('id: $id, ')
          ..write('tur: $tur, ')
          ..write('ad: $ad, ')
          ..write('aciklama: $aciklama, ')
          ..write('avatarYolu: $avatarYolu, ')
          ..write('davetKodu: $davetKodu, ')
          ..write('duyuruModuMu: $duyuruModuMu, ')
          ..write('ortakArkaPlanUrl: $ortakArkaPlanUrl, ')
          ..write('seriSayaci: $seriSayaci, ')
          ..write('xpPuani: $xpPuani, ')
          ..write('seviye: $seviye, ')
          ..write('sabitliMi: $sabitliMi, ')
          ..write('arsivliMi: $arsivliMi, ')
          ..write('medyaGorunurluguEzmesi: $medyaGorunurluguEzmesi, ')
          ..write('okunmamisSayisi: $okunmamisSayisi, ')
          ..write('sonMesajOnizleme: $sonMesajOnizleme, ')
          ..write('guncellenmeZamani: $guncellenmeZamani')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tur,
    ad,
    aciklama,
    avatarYolu,
    davetKodu,
    duyuruModuMu,
    ortakArkaPlanUrl,
    seriSayaci,
    xpPuani,
    seviye,
    sabitliMi,
    arsivliMi,
    medyaGorunurluguEzmesi,
    okunmamisSayisi,
    sonMesajOnizleme,
    guncellenmeZamani,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YerelOdalarData &&
          other.id == this.id &&
          other.tur == this.tur &&
          other.ad == this.ad &&
          other.aciklama == this.aciklama &&
          other.avatarYolu == this.avatarYolu &&
          other.davetKodu == this.davetKodu &&
          other.duyuruModuMu == this.duyuruModuMu &&
          other.ortakArkaPlanUrl == this.ortakArkaPlanUrl &&
          other.seriSayaci == this.seriSayaci &&
          other.xpPuani == this.xpPuani &&
          other.seviye == this.seviye &&
          other.sabitliMi == this.sabitliMi &&
          other.arsivliMi == this.arsivliMi &&
          other.medyaGorunurluguEzmesi == this.medyaGorunurluguEzmesi &&
          other.okunmamisSayisi == this.okunmamisSayisi &&
          other.sonMesajOnizleme == this.sonMesajOnizleme &&
          other.guncellenmeZamani == this.guncellenmeZamani);
}

class YerelOdalarCompanion extends UpdateCompanion<YerelOdalarData> {
  final Value<String> id;
  final Value<String> tur;
  final Value<String?> ad;
  final Value<String> aciklama;
  final Value<String?> avatarYolu;
  final Value<String?> davetKodu;
  final Value<bool> duyuruModuMu;
  final Value<String?> ortakArkaPlanUrl;
  final Value<int> seriSayaci;
  final Value<int> xpPuani;
  final Value<int> seviye;
  final Value<bool> sabitliMi;
  final Value<bool> arsivliMi;
  final Value<bool?> medyaGorunurluguEzmesi;
  final Value<int> okunmamisSayisi;
  final Value<String?> sonMesajOnizleme;
  final Value<DateTime> guncellenmeZamani;
  final Value<int> rowid;
  const YerelOdalarCompanion({
    this.id = const Value.absent(),
    this.tur = const Value.absent(),
    this.ad = const Value.absent(),
    this.aciklama = const Value.absent(),
    this.avatarYolu = const Value.absent(),
    this.davetKodu = const Value.absent(),
    this.duyuruModuMu = const Value.absent(),
    this.ortakArkaPlanUrl = const Value.absent(),
    this.seriSayaci = const Value.absent(),
    this.xpPuani = const Value.absent(),
    this.seviye = const Value.absent(),
    this.sabitliMi = const Value.absent(),
    this.arsivliMi = const Value.absent(),
    this.medyaGorunurluguEzmesi = const Value.absent(),
    this.okunmamisSayisi = const Value.absent(),
    this.sonMesajOnizleme = const Value.absent(),
    this.guncellenmeZamani = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  YerelOdalarCompanion.insert({
    required String id,
    required String tur,
    this.ad = const Value.absent(),
    this.aciklama = const Value.absent(),
    this.avatarYolu = const Value.absent(),
    this.davetKodu = const Value.absent(),
    this.duyuruModuMu = const Value.absent(),
    this.ortakArkaPlanUrl = const Value.absent(),
    this.seriSayaci = const Value.absent(),
    this.xpPuani = const Value.absent(),
    this.seviye = const Value.absent(),
    this.sabitliMi = const Value.absent(),
    this.arsivliMi = const Value.absent(),
    this.medyaGorunurluguEzmesi = const Value.absent(),
    this.okunmamisSayisi = const Value.absent(),
    this.sonMesajOnizleme = const Value.absent(),
    required DateTime guncellenmeZamani,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tur = Value(tur),
       guncellenmeZamani = Value(guncellenmeZamani);
  static Insertable<YerelOdalarData> custom({
    Expression<String>? id,
    Expression<String>? tur,
    Expression<String>? ad,
    Expression<String>? aciklama,
    Expression<String>? avatarYolu,
    Expression<String>? davetKodu,
    Expression<bool>? duyuruModuMu,
    Expression<String>? ortakArkaPlanUrl,
    Expression<int>? seriSayaci,
    Expression<int>? xpPuani,
    Expression<int>? seviye,
    Expression<bool>? sabitliMi,
    Expression<bool>? arsivliMi,
    Expression<bool>? medyaGorunurluguEzmesi,
    Expression<int>? okunmamisSayisi,
    Expression<String>? sonMesajOnizleme,
    Expression<DateTime>? guncellenmeZamani,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tur != null) 'tur': tur,
      if (ad != null) 'ad': ad,
      if (aciklama != null) 'aciklama': aciklama,
      if (avatarYolu != null) 'avatar_yolu': avatarYolu,
      if (davetKodu != null) 'davet_kodu': davetKodu,
      if (duyuruModuMu != null) 'duyuru_modu_mu': duyuruModuMu,
      if (ortakArkaPlanUrl != null) 'ortak_arka_plan_url': ortakArkaPlanUrl,
      if (seriSayaci != null) 'seri_sayaci': seriSayaci,
      if (xpPuani != null) 'xp_puani': xpPuani,
      if (seviye != null) 'seviye': seviye,
      if (sabitliMi != null) 'sabitli_mi': sabitliMi,
      if (arsivliMi != null) 'arsivli_mi': arsivliMi,
      if (medyaGorunurluguEzmesi != null)
        'medya_gorunurlugu_ezmesi': medyaGorunurluguEzmesi,
      if (okunmamisSayisi != null) 'okunmamis_sayisi': okunmamisSayisi,
      if (sonMesajOnizleme != null) 'son_mesaj_onizleme': sonMesajOnizleme,
      if (guncellenmeZamani != null) 'guncellenme_zamani': guncellenmeZamani,
      if (rowid != null) 'rowid': rowid,
    });
  }

  YerelOdalarCompanion copyWith({
    Value<String>? id,
    Value<String>? tur,
    Value<String?>? ad,
    Value<String>? aciklama,
    Value<String?>? avatarYolu,
    Value<String?>? davetKodu,
    Value<bool>? duyuruModuMu,
    Value<String?>? ortakArkaPlanUrl,
    Value<int>? seriSayaci,
    Value<int>? xpPuani,
    Value<int>? seviye,
    Value<bool>? sabitliMi,
    Value<bool>? arsivliMi,
    Value<bool?>? medyaGorunurluguEzmesi,
    Value<int>? okunmamisSayisi,
    Value<String?>? sonMesajOnizleme,
    Value<DateTime>? guncellenmeZamani,
    Value<int>? rowid,
  }) {
    return YerelOdalarCompanion(
      id: id ?? this.id,
      tur: tur ?? this.tur,
      ad: ad ?? this.ad,
      aciklama: aciklama ?? this.aciklama,
      avatarYolu: avatarYolu ?? this.avatarYolu,
      davetKodu: davetKodu ?? this.davetKodu,
      duyuruModuMu: duyuruModuMu ?? this.duyuruModuMu,
      ortakArkaPlanUrl: ortakArkaPlanUrl ?? this.ortakArkaPlanUrl,
      seriSayaci: seriSayaci ?? this.seriSayaci,
      xpPuani: xpPuani ?? this.xpPuani,
      seviye: seviye ?? this.seviye,
      sabitliMi: sabitliMi ?? this.sabitliMi,
      arsivliMi: arsivliMi ?? this.arsivliMi,
      medyaGorunurluguEzmesi:
          medyaGorunurluguEzmesi ?? this.medyaGorunurluguEzmesi,
      okunmamisSayisi: okunmamisSayisi ?? this.okunmamisSayisi,
      sonMesajOnizleme: sonMesajOnizleme ?? this.sonMesajOnizleme,
      guncellenmeZamani: guncellenmeZamani ?? this.guncellenmeZamani,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tur.present) {
      map['tur'] = Variable<String>(tur.value);
    }
    if (ad.present) {
      map['ad'] = Variable<String>(ad.value);
    }
    if (aciklama.present) {
      map['aciklama'] = Variable<String>(aciklama.value);
    }
    if (avatarYolu.present) {
      map['avatar_yolu'] = Variable<String>(avatarYolu.value);
    }
    if (davetKodu.present) {
      map['davet_kodu'] = Variable<String>(davetKodu.value);
    }
    if (duyuruModuMu.present) {
      map['duyuru_modu_mu'] = Variable<bool>(duyuruModuMu.value);
    }
    if (ortakArkaPlanUrl.present) {
      map['ortak_arka_plan_url'] = Variable<String>(ortakArkaPlanUrl.value);
    }
    if (seriSayaci.present) {
      map['seri_sayaci'] = Variable<int>(seriSayaci.value);
    }
    if (xpPuani.present) {
      map['xp_puani'] = Variable<int>(xpPuani.value);
    }
    if (seviye.present) {
      map['seviye'] = Variable<int>(seviye.value);
    }
    if (sabitliMi.present) {
      map['sabitli_mi'] = Variable<bool>(sabitliMi.value);
    }
    if (arsivliMi.present) {
      map['arsivli_mi'] = Variable<bool>(arsivliMi.value);
    }
    if (medyaGorunurluguEzmesi.present) {
      map['medya_gorunurlugu_ezmesi'] = Variable<bool>(
        medyaGorunurluguEzmesi.value,
      );
    }
    if (okunmamisSayisi.present) {
      map['okunmamis_sayisi'] = Variable<int>(okunmamisSayisi.value);
    }
    if (sonMesajOnizleme.present) {
      map['son_mesaj_onizleme'] = Variable<String>(sonMesajOnizleme.value);
    }
    if (guncellenmeZamani.present) {
      map['guncellenme_zamani'] = Variable<DateTime>(guncellenmeZamani.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YerelOdalarCompanion(')
          ..write('id: $id, ')
          ..write('tur: $tur, ')
          ..write('ad: $ad, ')
          ..write('aciklama: $aciklama, ')
          ..write('avatarYolu: $avatarYolu, ')
          ..write('davetKodu: $davetKodu, ')
          ..write('duyuruModuMu: $duyuruModuMu, ')
          ..write('ortakArkaPlanUrl: $ortakArkaPlanUrl, ')
          ..write('seriSayaci: $seriSayaci, ')
          ..write('xpPuani: $xpPuani, ')
          ..write('seviye: $seviye, ')
          ..write('sabitliMi: $sabitliMi, ')
          ..write('arsivliMi: $arsivliMi, ')
          ..write('medyaGorunurluguEzmesi: $medyaGorunurluguEzmesi, ')
          ..write('okunmamisSayisi: $okunmamisSayisi, ')
          ..write('sonMesajOnizleme: $sonMesajOnizleme, ')
          ..write('guncellenmeZamani: $guncellenmeZamani, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $YerelOdaUyeleriTable extends YerelOdaUyeleri
    with TableInfo<$YerelOdaUyeleriTable, YerelOdaUyeleriData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YerelOdaUyeleriTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _odaIdMeta = const VerificationMeta('odaId');
  @override
  late final GeneratedColumn<String> odaId = GeneratedColumn<String>(
    'oda_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kullaniciIdMeta = const VerificationMeta(
    'kullaniciId',
  );
  @override
  late final GeneratedColumn<String> kullaniciId = GeneratedColumn<String>(
    'kullanici_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rolMeta = const VerificationMeta('rol');
  @override
  late final GeneratedColumn<String> rol = GeneratedColumn<String>(
    'rol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('member'),
  );
  static const VerificationMeta _gorunenAdMeta = const VerificationMeta(
    'gorunenAd',
  );
  @override
  late final GeneratedColumn<String> gorunenAd = GeneratedColumn<String>(
    'gorunen_ad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kullaniciAdiMeta = const VerificationMeta(
    'kullaniciAdi',
  );
  @override
  late final GeneratedColumn<String> kullaniciAdi = GeneratedColumn<String>(
    'kullanici_adi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kisiEtiketiMetinMeta = const VerificationMeta(
    'kisiEtiketiMetin',
  );
  @override
  late final GeneratedColumn<String> kisiEtiketiMetin = GeneratedColumn<String>(
    'kisi_etiketi_metin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kisiEtiketiRenkMeta = const VerificationMeta(
    'kisiEtiketiRenk',
  );
  @override
  late final GeneratedColumn<String> kisiEtiketiRenk = GeneratedColumn<String>(
    'kisi_etiketi_renk',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odaDurumMetniMeta = const VerificationMeta(
    'odaDurumMetni',
  );
  @override
  late final GeneratedColumn<String> odaDurumMetni = GeneratedColumn<String>(
    'oda_durum_metni',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odaDurumBitisMeta = const VerificationMeta(
    'odaDurumBitis',
  );
  @override
  late final GeneratedColumn<DateTime> odaDurumBitis =
      GeneratedColumn<DateTime>(
        'oda_durum_bitis',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    odaId,
    kullaniciId,
    rol,
    gorunenAd,
    kullaniciAdi,
    kisiEtiketiMetin,
    kisiEtiketiRenk,
    odaDurumMetni,
    odaDurumBitis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'yerel_oda_uyeleri';
  @override
  VerificationContext validateIntegrity(
    Insertable<YerelOdaUyeleriData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('oda_id')) {
      context.handle(
        _odaIdMeta,
        odaId.isAcceptableOrUnknown(data['oda_id']!, _odaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_odaIdMeta);
    }
    if (data.containsKey('kullanici_id')) {
      context.handle(
        _kullaniciIdMeta,
        kullaniciId.isAcceptableOrUnknown(
          data['kullanici_id']!,
          _kullaniciIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kullaniciIdMeta);
    }
    if (data.containsKey('rol')) {
      context.handle(
        _rolMeta,
        rol.isAcceptableOrUnknown(data['rol']!, _rolMeta),
      );
    }
    if (data.containsKey('gorunen_ad')) {
      context.handle(
        _gorunenAdMeta,
        gorunenAd.isAcceptableOrUnknown(data['gorunen_ad']!, _gorunenAdMeta),
      );
    } else if (isInserting) {
      context.missing(_gorunenAdMeta);
    }
    if (data.containsKey('kullanici_adi')) {
      context.handle(
        _kullaniciAdiMeta,
        kullaniciAdi.isAcceptableOrUnknown(
          data['kullanici_adi']!,
          _kullaniciAdiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kullaniciAdiMeta);
    }
    if (data.containsKey('kisi_etiketi_metin')) {
      context.handle(
        _kisiEtiketiMetinMeta,
        kisiEtiketiMetin.isAcceptableOrUnknown(
          data['kisi_etiketi_metin']!,
          _kisiEtiketiMetinMeta,
        ),
      );
    }
    if (data.containsKey('kisi_etiketi_renk')) {
      context.handle(
        _kisiEtiketiRenkMeta,
        kisiEtiketiRenk.isAcceptableOrUnknown(
          data['kisi_etiketi_renk']!,
          _kisiEtiketiRenkMeta,
        ),
      );
    }
    if (data.containsKey('oda_durum_metni')) {
      context.handle(
        _odaDurumMetniMeta,
        odaDurumMetni.isAcceptableOrUnknown(
          data['oda_durum_metni']!,
          _odaDurumMetniMeta,
        ),
      );
    }
    if (data.containsKey('oda_durum_bitis')) {
      context.handle(
        _odaDurumBitisMeta,
        odaDurumBitis.isAcceptableOrUnknown(
          data['oda_durum_bitis']!,
          _odaDurumBitisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {odaId, kullaniciId};
  @override
  YerelOdaUyeleriData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YerelOdaUyeleriData(
      odaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oda_id'],
      )!,
      kullaniciId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kullanici_id'],
      )!,
      rol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rol'],
      )!,
      gorunenAd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gorunen_ad'],
      )!,
      kullaniciAdi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kullanici_adi'],
      )!,
      kisiEtiketiMetin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kisi_etiketi_metin'],
      ),
      kisiEtiketiRenk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kisi_etiketi_renk'],
      ),
      odaDurumMetni: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oda_durum_metni'],
      ),
      odaDurumBitis: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}oda_durum_bitis'],
      ),
    );
  }

  @override
  $YerelOdaUyeleriTable createAlias(String alias) {
    return $YerelOdaUyeleriTable(attachedDatabase, alias);
  }
}

class YerelOdaUyeleriData extends DataClass
    implements Insertable<YerelOdaUyeleriData> {
  /// Oda kimliği.
  final String odaId;

  /// Kullanıcı kimliği.
  final String kullaniciId;

  /// Rol: `owner`, `admin`, `member`.
  final String rol;

  /// Görünen ad.
  final String gorunenAd;

  /// Benzersiz kullanıcı adı (`@username`).
  final String kullaniciAdi;

  /// Grup içi özel kişi etiketi (ör. `Backend`, `Kaptan`).
  final String? kisiEtiketiMetin;

  /// Grup içi kişi etiketi HEX rengi.
  final String? kisiEtiketiRenk;

  /// Odaya özel süreli durum metni.
  final String? odaDurumMetni;

  /// Süreli durumun bitiş zamanı.
  final DateTime? odaDurumBitis;
  const YerelOdaUyeleriData({
    required this.odaId,
    required this.kullaniciId,
    required this.rol,
    required this.gorunenAd,
    required this.kullaniciAdi,
    this.kisiEtiketiMetin,
    this.kisiEtiketiRenk,
    this.odaDurumMetni,
    this.odaDurumBitis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['oda_id'] = Variable<String>(odaId);
    map['kullanici_id'] = Variable<String>(kullaniciId);
    map['rol'] = Variable<String>(rol);
    map['gorunen_ad'] = Variable<String>(gorunenAd);
    map['kullanici_adi'] = Variable<String>(kullaniciAdi);
    if (!nullToAbsent || kisiEtiketiMetin != null) {
      map['kisi_etiketi_metin'] = Variable<String>(kisiEtiketiMetin);
    }
    if (!nullToAbsent || kisiEtiketiRenk != null) {
      map['kisi_etiketi_renk'] = Variable<String>(kisiEtiketiRenk);
    }
    if (!nullToAbsent || odaDurumMetni != null) {
      map['oda_durum_metni'] = Variable<String>(odaDurumMetni);
    }
    if (!nullToAbsent || odaDurumBitis != null) {
      map['oda_durum_bitis'] = Variable<DateTime>(odaDurumBitis);
    }
    return map;
  }

  YerelOdaUyeleriCompanion toCompanion(bool nullToAbsent) {
    return YerelOdaUyeleriCompanion(
      odaId: Value(odaId),
      kullaniciId: Value(kullaniciId),
      rol: Value(rol),
      gorunenAd: Value(gorunenAd),
      kullaniciAdi: Value(kullaniciAdi),
      kisiEtiketiMetin: kisiEtiketiMetin == null && nullToAbsent
          ? const Value.absent()
          : Value(kisiEtiketiMetin),
      kisiEtiketiRenk: kisiEtiketiRenk == null && nullToAbsent
          ? const Value.absent()
          : Value(kisiEtiketiRenk),
      odaDurumMetni: odaDurumMetni == null && nullToAbsent
          ? const Value.absent()
          : Value(odaDurumMetni),
      odaDurumBitis: odaDurumBitis == null && nullToAbsent
          ? const Value.absent()
          : Value(odaDurumBitis),
    );
  }

  factory YerelOdaUyeleriData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YerelOdaUyeleriData(
      odaId: serializer.fromJson<String>(json['odaId']),
      kullaniciId: serializer.fromJson<String>(json['kullaniciId']),
      rol: serializer.fromJson<String>(json['rol']),
      gorunenAd: serializer.fromJson<String>(json['gorunenAd']),
      kullaniciAdi: serializer.fromJson<String>(json['kullaniciAdi']),
      kisiEtiketiMetin: serializer.fromJson<String?>(json['kisiEtiketiMetin']),
      kisiEtiketiRenk: serializer.fromJson<String?>(json['kisiEtiketiRenk']),
      odaDurumMetni: serializer.fromJson<String?>(json['odaDurumMetni']),
      odaDurumBitis: serializer.fromJson<DateTime?>(json['odaDurumBitis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'odaId': serializer.toJson<String>(odaId),
      'kullaniciId': serializer.toJson<String>(kullaniciId),
      'rol': serializer.toJson<String>(rol),
      'gorunenAd': serializer.toJson<String>(gorunenAd),
      'kullaniciAdi': serializer.toJson<String>(kullaniciAdi),
      'kisiEtiketiMetin': serializer.toJson<String?>(kisiEtiketiMetin),
      'kisiEtiketiRenk': serializer.toJson<String?>(kisiEtiketiRenk),
      'odaDurumMetni': serializer.toJson<String?>(odaDurumMetni),
      'odaDurumBitis': serializer.toJson<DateTime?>(odaDurumBitis),
    };
  }

  YerelOdaUyeleriData copyWith({
    String? odaId,
    String? kullaniciId,
    String? rol,
    String? gorunenAd,
    String? kullaniciAdi,
    Value<String?> kisiEtiketiMetin = const Value.absent(),
    Value<String?> kisiEtiketiRenk = const Value.absent(),
    Value<String?> odaDurumMetni = const Value.absent(),
    Value<DateTime?> odaDurumBitis = const Value.absent(),
  }) => YerelOdaUyeleriData(
    odaId: odaId ?? this.odaId,
    kullaniciId: kullaniciId ?? this.kullaniciId,
    rol: rol ?? this.rol,
    gorunenAd: gorunenAd ?? this.gorunenAd,
    kullaniciAdi: kullaniciAdi ?? this.kullaniciAdi,
    kisiEtiketiMetin: kisiEtiketiMetin.present
        ? kisiEtiketiMetin.value
        : this.kisiEtiketiMetin,
    kisiEtiketiRenk: kisiEtiketiRenk.present
        ? kisiEtiketiRenk.value
        : this.kisiEtiketiRenk,
    odaDurumMetni: odaDurumMetni.present
        ? odaDurumMetni.value
        : this.odaDurumMetni,
    odaDurumBitis: odaDurumBitis.present
        ? odaDurumBitis.value
        : this.odaDurumBitis,
  );
  YerelOdaUyeleriData copyWithCompanion(YerelOdaUyeleriCompanion data) {
    return YerelOdaUyeleriData(
      odaId: data.odaId.present ? data.odaId.value : this.odaId,
      kullaniciId: data.kullaniciId.present
          ? data.kullaniciId.value
          : this.kullaniciId,
      rol: data.rol.present ? data.rol.value : this.rol,
      gorunenAd: data.gorunenAd.present ? data.gorunenAd.value : this.gorunenAd,
      kullaniciAdi: data.kullaniciAdi.present
          ? data.kullaniciAdi.value
          : this.kullaniciAdi,
      kisiEtiketiMetin: data.kisiEtiketiMetin.present
          ? data.kisiEtiketiMetin.value
          : this.kisiEtiketiMetin,
      kisiEtiketiRenk: data.kisiEtiketiRenk.present
          ? data.kisiEtiketiRenk.value
          : this.kisiEtiketiRenk,
      odaDurumMetni: data.odaDurumMetni.present
          ? data.odaDurumMetni.value
          : this.odaDurumMetni,
      odaDurumBitis: data.odaDurumBitis.present
          ? data.odaDurumBitis.value
          : this.odaDurumBitis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YerelOdaUyeleriData(')
          ..write('odaId: $odaId, ')
          ..write('kullaniciId: $kullaniciId, ')
          ..write('rol: $rol, ')
          ..write('gorunenAd: $gorunenAd, ')
          ..write('kullaniciAdi: $kullaniciAdi, ')
          ..write('kisiEtiketiMetin: $kisiEtiketiMetin, ')
          ..write('kisiEtiketiRenk: $kisiEtiketiRenk, ')
          ..write('odaDurumMetni: $odaDurumMetni, ')
          ..write('odaDurumBitis: $odaDurumBitis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    odaId,
    kullaniciId,
    rol,
    gorunenAd,
    kullaniciAdi,
    kisiEtiketiMetin,
    kisiEtiketiRenk,
    odaDurumMetni,
    odaDurumBitis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YerelOdaUyeleriData &&
          other.odaId == this.odaId &&
          other.kullaniciId == this.kullaniciId &&
          other.rol == this.rol &&
          other.gorunenAd == this.gorunenAd &&
          other.kullaniciAdi == this.kullaniciAdi &&
          other.kisiEtiketiMetin == this.kisiEtiketiMetin &&
          other.kisiEtiketiRenk == this.kisiEtiketiRenk &&
          other.odaDurumMetni == this.odaDurumMetni &&
          other.odaDurumBitis == this.odaDurumBitis);
}

class YerelOdaUyeleriCompanion extends UpdateCompanion<YerelOdaUyeleriData> {
  final Value<String> odaId;
  final Value<String> kullaniciId;
  final Value<String> rol;
  final Value<String> gorunenAd;
  final Value<String> kullaniciAdi;
  final Value<String?> kisiEtiketiMetin;
  final Value<String?> kisiEtiketiRenk;
  final Value<String?> odaDurumMetni;
  final Value<DateTime?> odaDurumBitis;
  final Value<int> rowid;
  const YerelOdaUyeleriCompanion({
    this.odaId = const Value.absent(),
    this.kullaniciId = const Value.absent(),
    this.rol = const Value.absent(),
    this.gorunenAd = const Value.absent(),
    this.kullaniciAdi = const Value.absent(),
    this.kisiEtiketiMetin = const Value.absent(),
    this.kisiEtiketiRenk = const Value.absent(),
    this.odaDurumMetni = const Value.absent(),
    this.odaDurumBitis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  YerelOdaUyeleriCompanion.insert({
    required String odaId,
    required String kullaniciId,
    this.rol = const Value.absent(),
    required String gorunenAd,
    required String kullaniciAdi,
    this.kisiEtiketiMetin = const Value.absent(),
    this.kisiEtiketiRenk = const Value.absent(),
    this.odaDurumMetni = const Value.absent(),
    this.odaDurumBitis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : odaId = Value(odaId),
       kullaniciId = Value(kullaniciId),
       gorunenAd = Value(gorunenAd),
       kullaniciAdi = Value(kullaniciAdi);
  static Insertable<YerelOdaUyeleriData> custom({
    Expression<String>? odaId,
    Expression<String>? kullaniciId,
    Expression<String>? rol,
    Expression<String>? gorunenAd,
    Expression<String>? kullaniciAdi,
    Expression<String>? kisiEtiketiMetin,
    Expression<String>? kisiEtiketiRenk,
    Expression<String>? odaDurumMetni,
    Expression<DateTime>? odaDurumBitis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (odaId != null) 'oda_id': odaId,
      if (kullaniciId != null) 'kullanici_id': kullaniciId,
      if (rol != null) 'rol': rol,
      if (gorunenAd != null) 'gorunen_ad': gorunenAd,
      if (kullaniciAdi != null) 'kullanici_adi': kullaniciAdi,
      if (kisiEtiketiMetin != null) 'kisi_etiketi_metin': kisiEtiketiMetin,
      if (kisiEtiketiRenk != null) 'kisi_etiketi_renk': kisiEtiketiRenk,
      if (odaDurumMetni != null) 'oda_durum_metni': odaDurumMetni,
      if (odaDurumBitis != null) 'oda_durum_bitis': odaDurumBitis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  YerelOdaUyeleriCompanion copyWith({
    Value<String>? odaId,
    Value<String>? kullaniciId,
    Value<String>? rol,
    Value<String>? gorunenAd,
    Value<String>? kullaniciAdi,
    Value<String?>? kisiEtiketiMetin,
    Value<String?>? kisiEtiketiRenk,
    Value<String?>? odaDurumMetni,
    Value<DateTime?>? odaDurumBitis,
    Value<int>? rowid,
  }) {
    return YerelOdaUyeleriCompanion(
      odaId: odaId ?? this.odaId,
      kullaniciId: kullaniciId ?? this.kullaniciId,
      rol: rol ?? this.rol,
      gorunenAd: gorunenAd ?? this.gorunenAd,
      kullaniciAdi: kullaniciAdi ?? this.kullaniciAdi,
      kisiEtiketiMetin: kisiEtiketiMetin ?? this.kisiEtiketiMetin,
      kisiEtiketiRenk: kisiEtiketiRenk ?? this.kisiEtiketiRenk,
      odaDurumMetni: odaDurumMetni ?? this.odaDurumMetni,
      odaDurumBitis: odaDurumBitis ?? this.odaDurumBitis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (odaId.present) {
      map['oda_id'] = Variable<String>(odaId.value);
    }
    if (kullaniciId.present) {
      map['kullanici_id'] = Variable<String>(kullaniciId.value);
    }
    if (rol.present) {
      map['rol'] = Variable<String>(rol.value);
    }
    if (gorunenAd.present) {
      map['gorunen_ad'] = Variable<String>(gorunenAd.value);
    }
    if (kullaniciAdi.present) {
      map['kullanici_adi'] = Variable<String>(kullaniciAdi.value);
    }
    if (kisiEtiketiMetin.present) {
      map['kisi_etiketi_metin'] = Variable<String>(kisiEtiketiMetin.value);
    }
    if (kisiEtiketiRenk.present) {
      map['kisi_etiketi_renk'] = Variable<String>(kisiEtiketiRenk.value);
    }
    if (odaDurumMetni.present) {
      map['oda_durum_metni'] = Variable<String>(odaDurumMetni.value);
    }
    if (odaDurumBitis.present) {
      map['oda_durum_bitis'] = Variable<DateTime>(odaDurumBitis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YerelOdaUyeleriCompanion(')
          ..write('odaId: $odaId, ')
          ..write('kullaniciId: $kullaniciId, ')
          ..write('rol: $rol, ')
          ..write('gorunenAd: $gorunenAd, ')
          ..write('kullaniciAdi: $kullaniciAdi, ')
          ..write('kisiEtiketiMetin: $kisiEtiketiMetin, ')
          ..write('kisiEtiketiRenk: $kisiEtiketiRenk, ')
          ..write('odaDurumMetni: $odaDurumMetni, ')
          ..write('odaDurumBitis: $odaDurumBitis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $YerelMesajlarTable extends YerelMesajlar
    with TableInfo<$YerelMesajlarTable, YerelMesajlarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YerelMesajlarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _istemciMesajIdMeta = const VerificationMeta(
    'istemciMesajId',
  );
  @override
  late final GeneratedColumn<String> istemciMesajId = GeneratedColumn<String>(
    'istemci_mesaj_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sunucuIdMeta = const VerificationMeta(
    'sunucuId',
  );
  @override
  late final GeneratedColumn<String> sunucuId = GeneratedColumn<String>(
    'sunucu_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odaIdMeta = const VerificationMeta('odaId');
  @override
  late final GeneratedColumn<String> odaId = GeneratedColumn<String>(
    'oda_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gonderenIdMeta = const VerificationMeta(
    'gonderenId',
  );
  @override
  late final GeneratedColumn<String> gonderenId = GeneratedColumn<String>(
    'gonderen_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _turMeta = const VerificationMeta('tur');
  @override
  late final GeneratedColumn<String> tur = GeneratedColumn<String>(
    'tur',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('text'),
  );
  static const VerificationMeta _icerikMeta = const VerificationMeta('icerik');
  @override
  late final GeneratedColumn<String> icerik = GeneratedColumn<String>(
    'icerik',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yanitlananIdMeta = const VerificationMeta(
    'yanitlananId',
  );
  @override
  late final GeneratedColumn<String> yanitlananId = GeneratedColumn<String>(
    'yanitlanan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _altTartismaKokIdMeta = const VerificationMeta(
    'altTartismaKokId',
  );
  @override
  late final GeneratedColumn<String> altTartismaKokId = GeneratedColumn<String>(
    'alt_tartisma_kok_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _efektMeta = const VerificationMeta('efekt');
  @override
  late final GeneratedColumn<String> efekt = GeneratedColumn<String>(
    'efekt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _spoilerMiMeta = const VerificationMeta(
    'spoilerMi',
  );
  @override
  late final GeneratedColumn<bool> spoilerMi = GeneratedColumn<bool>(
    'spoiler_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("spoiler_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _tekSeferlikMiMeta = const VerificationMeta(
    'tekSeferlikMi',
  );
  @override
  late final GeneratedColumn<bool> tekSeferlikMi = GeneratedColumn<bool>(
    'tek_seferlik_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tek_seferlik_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sessizMiMeta = const VerificationMeta(
    'sessizMi',
  );
  @override
  late final GeneratedColumn<bool> sessizMi = GeneratedColumn<bool>(
    'sessiz_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sessiz_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sabitliMiMeta = const VerificationMeta(
    'sabitliMi',
  );
  @override
  late final GeneratedColumn<bool> sabitliMi = GeneratedColumn<bool>(
    'sabitli_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sabitli_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ustveriJsonMeta = const VerificationMeta(
    'ustveriJson',
  );
  @override
  late final GeneratedColumn<String> ustveriJson = GeneratedColumn<String>(
    'ustveri_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _senkronDurumuMeta = const VerificationMeta(
    'senkronDurumu',
  );
  @override
  late final GeneratedColumn<String> senkronDurumu = GeneratedColumn<String>(
    'senkron_durumu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _hataMesajiMeta = const VerificationMeta(
    'hataMesaji',
  );
  @override
  late final GeneratedColumn<String> hataMesaji = GeneratedColumn<String>(
    'hata_mesaji',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duzenlenmeZamaniMeta = const VerificationMeta(
    'duzenlenmeZamani',
  );
  @override
  late final GeneratedColumn<DateTime> duzenlenmeZamani =
      GeneratedColumn<DateTime>(
        'duzenlenme_zamani',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _silinmeZamaniMeta = const VerificationMeta(
    'silinmeZamani',
  );
  @override
  late final GeneratedColumn<DateTime> silinmeZamani =
      GeneratedColumn<DateTime>(
        'silinme_zamani',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _olusturulmaZamaniMeta = const VerificationMeta(
    'olusturulmaZamani',
  );
  @override
  late final GeneratedColumn<DateTime> olusturulmaZamani =
      GeneratedColumn<DateTime>(
        'olusturulma_zamani',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    istemciMesajId,
    sunucuId,
    odaId,
    gonderenId,
    tur,
    icerik,
    yanitlananId,
    altTartismaKokId,
    efekt,
    spoilerMi,
    tekSeferlikMi,
    sessizMi,
    sabitliMi,
    ustveriJson,
    senkronDurumu,
    hataMesaji,
    duzenlenmeZamani,
    silinmeZamani,
    olusturulmaZamani,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'yerel_mesajlar';
  @override
  VerificationContext validateIntegrity(
    Insertable<YerelMesajlarData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('istemci_mesaj_id')) {
      context.handle(
        _istemciMesajIdMeta,
        istemciMesajId.isAcceptableOrUnknown(
          data['istemci_mesaj_id']!,
          _istemciMesajIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_istemciMesajIdMeta);
    }
    if (data.containsKey('sunucu_id')) {
      context.handle(
        _sunucuIdMeta,
        sunucuId.isAcceptableOrUnknown(data['sunucu_id']!, _sunucuIdMeta),
      );
    }
    if (data.containsKey('oda_id')) {
      context.handle(
        _odaIdMeta,
        odaId.isAcceptableOrUnknown(data['oda_id']!, _odaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_odaIdMeta);
    }
    if (data.containsKey('gonderen_id')) {
      context.handle(
        _gonderenIdMeta,
        gonderenId.isAcceptableOrUnknown(data['gonderen_id']!, _gonderenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gonderenIdMeta);
    }
    if (data.containsKey('tur')) {
      context.handle(
        _turMeta,
        tur.isAcceptableOrUnknown(data['tur']!, _turMeta),
      );
    }
    if (data.containsKey('icerik')) {
      context.handle(
        _icerikMeta,
        icerik.isAcceptableOrUnknown(data['icerik']!, _icerikMeta),
      );
    }
    if (data.containsKey('yanitlanan_id')) {
      context.handle(
        _yanitlananIdMeta,
        yanitlananId.isAcceptableOrUnknown(
          data['yanitlanan_id']!,
          _yanitlananIdMeta,
        ),
      );
    }
    if (data.containsKey('alt_tartisma_kok_id')) {
      context.handle(
        _altTartismaKokIdMeta,
        altTartismaKokId.isAcceptableOrUnknown(
          data['alt_tartisma_kok_id']!,
          _altTartismaKokIdMeta,
        ),
      );
    }
    if (data.containsKey('efekt')) {
      context.handle(
        _efektMeta,
        efekt.isAcceptableOrUnknown(data['efekt']!, _efektMeta),
      );
    }
    if (data.containsKey('spoiler_mi')) {
      context.handle(
        _spoilerMiMeta,
        spoilerMi.isAcceptableOrUnknown(data['spoiler_mi']!, _spoilerMiMeta),
      );
    }
    if (data.containsKey('tek_seferlik_mi')) {
      context.handle(
        _tekSeferlikMiMeta,
        tekSeferlikMi.isAcceptableOrUnknown(
          data['tek_seferlik_mi']!,
          _tekSeferlikMiMeta,
        ),
      );
    }
    if (data.containsKey('sessiz_mi')) {
      context.handle(
        _sessizMiMeta,
        sessizMi.isAcceptableOrUnknown(data['sessiz_mi']!, _sessizMiMeta),
      );
    }
    if (data.containsKey('sabitli_mi')) {
      context.handle(
        _sabitliMiMeta,
        sabitliMi.isAcceptableOrUnknown(data['sabitli_mi']!, _sabitliMiMeta),
      );
    }
    if (data.containsKey('ustveri_json')) {
      context.handle(
        _ustveriJsonMeta,
        ustveriJson.isAcceptableOrUnknown(
          data['ustveri_json']!,
          _ustveriJsonMeta,
        ),
      );
    }
    if (data.containsKey('senkron_durumu')) {
      context.handle(
        _senkronDurumuMeta,
        senkronDurumu.isAcceptableOrUnknown(
          data['senkron_durumu']!,
          _senkronDurumuMeta,
        ),
      );
    }
    if (data.containsKey('hata_mesaji')) {
      context.handle(
        _hataMesajiMeta,
        hataMesaji.isAcceptableOrUnknown(data['hata_mesaji']!, _hataMesajiMeta),
      );
    }
    if (data.containsKey('duzenlenme_zamani')) {
      context.handle(
        _duzenlenmeZamaniMeta,
        duzenlenmeZamani.isAcceptableOrUnknown(
          data['duzenlenme_zamani']!,
          _duzenlenmeZamaniMeta,
        ),
      );
    }
    if (data.containsKey('silinme_zamani')) {
      context.handle(
        _silinmeZamaniMeta,
        silinmeZamani.isAcceptableOrUnknown(
          data['silinme_zamani']!,
          _silinmeZamaniMeta,
        ),
      );
    }
    if (data.containsKey('olusturulma_zamani')) {
      context.handle(
        _olusturulmaZamaniMeta,
        olusturulmaZamani.isAcceptableOrUnknown(
          data['olusturulma_zamani']!,
          _olusturulmaZamaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_olusturulmaZamaniMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {istemciMesajId};
  @override
  YerelMesajlarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YerelMesajlarData(
      istemciMesajId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}istemci_mesaj_id'],
      )!,
      sunucuId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sunucu_id'],
      ),
      odaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oda_id'],
      )!,
      gonderenId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gonderen_id'],
      )!,
      tur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tur'],
      )!,
      icerik: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icerik'],
      ),
      yanitlananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}yanitlanan_id'],
      ),
      altTartismaKokId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alt_tartisma_kok_id'],
      ),
      efekt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}efekt'],
      )!,
      spoilerMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}spoiler_mi'],
      )!,
      tekSeferlikMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tek_seferlik_mi'],
      )!,
      sessizMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sessiz_mi'],
      )!,
      sabitliMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sabitli_mi'],
      )!,
      ustveriJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ustveri_json'],
      )!,
      senkronDurumu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}senkron_durumu'],
      )!,
      hataMesaji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hata_mesaji'],
      ),
      duzenlenmeZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}duzenlenme_zamani'],
      ),
      silinmeZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}silinme_zamani'],
      ),
      olusturulmaZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}olusturulma_zamani'],
      )!,
    );
  }

  @override
  $YerelMesajlarTable createAlias(String alias) {
    return $YerelMesajlarTable(attachedDatabase, alias);
  }
}

class YerelMesajlarData extends DataClass
    implements Insertable<YerelMesajlarData> {
  /// Offline idempotency anahtarı (UUIDv4 — birincil yerel anahtar).
  final String istemciMesajId;

  /// Sunucu tarafından atanan kesin UUID (henüz senkronize olmadıysa null).
  final String? sunucuId;

  /// Mesajın ait olduğu oda kimliği.
  final String odaId;

  /// Gönderen kullanıcı kimliği.
  final String gonderenId;

  /// Mesaj türü (`text`, `media`, `voice`, `video_note`, `file`, `poll`, ...).
  final String tur;

  /// Mesaj metni (Markdown + kod bloğu içerebilir).
  final String? icerik;

  /// Yanıtlanan mesaj kimliği.
  final String? yanitlananId;

  /// Alt tartışma (Thread) kök mesaj kimliği.
  final String? altTartismaKokId;

  /// Mesaj efekti (`none`, `confetti`, `gift`, `whisper`, `shout`).
  final String efekt;

  /// Spoiler / gizli mesaj bayrağı.
  final bool spoilerMi;

  /// Bir kez görüntüle bayrağı.
  final bool tekSeferlikMi;

  /// Sessiz gönderim bayrağı.
  final bool sessizMi;

  /// Sabitli mesaj bayrağı.
  final bool sabitliMi;

  /// Mesaj tipine özel JSON üstverisi (waveform, anket, etkinlik vb.).
  final String ustveriJson;

  /// Senkronizasyon durumu: `uploading`, `pending`, `synced`, `failed`.
  final String senkronDurumu;

  /// Hata durumunda kullanıcıya gösterilecek kısa Türkçe gerekçe.
  final String? hataMesaji;

  /// Düzenlenme zamanı.
  final DateTime? duzenlenmeZamani;

  /// Soft-delete silinme zamanı.
  final DateTime? silinmeZamani;

  /// Oluşturulma zamanı (cursor pagination anahtarı).
  final DateTime olusturulmaZamani;
  const YerelMesajlarData({
    required this.istemciMesajId,
    this.sunucuId,
    required this.odaId,
    required this.gonderenId,
    required this.tur,
    this.icerik,
    this.yanitlananId,
    this.altTartismaKokId,
    required this.efekt,
    required this.spoilerMi,
    required this.tekSeferlikMi,
    required this.sessizMi,
    required this.sabitliMi,
    required this.ustveriJson,
    required this.senkronDurumu,
    this.hataMesaji,
    this.duzenlenmeZamani,
    this.silinmeZamani,
    required this.olusturulmaZamani,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['istemci_mesaj_id'] = Variable<String>(istemciMesajId);
    if (!nullToAbsent || sunucuId != null) {
      map['sunucu_id'] = Variable<String>(sunucuId);
    }
    map['oda_id'] = Variable<String>(odaId);
    map['gonderen_id'] = Variable<String>(gonderenId);
    map['tur'] = Variable<String>(tur);
    if (!nullToAbsent || icerik != null) {
      map['icerik'] = Variable<String>(icerik);
    }
    if (!nullToAbsent || yanitlananId != null) {
      map['yanitlanan_id'] = Variable<String>(yanitlananId);
    }
    if (!nullToAbsent || altTartismaKokId != null) {
      map['alt_tartisma_kok_id'] = Variable<String>(altTartismaKokId);
    }
    map['efekt'] = Variable<String>(efekt);
    map['spoiler_mi'] = Variable<bool>(spoilerMi);
    map['tek_seferlik_mi'] = Variable<bool>(tekSeferlikMi);
    map['sessiz_mi'] = Variable<bool>(sessizMi);
    map['sabitli_mi'] = Variable<bool>(sabitliMi);
    map['ustveri_json'] = Variable<String>(ustveriJson);
    map['senkron_durumu'] = Variable<String>(senkronDurumu);
    if (!nullToAbsent || hataMesaji != null) {
      map['hata_mesaji'] = Variable<String>(hataMesaji);
    }
    if (!nullToAbsent || duzenlenmeZamani != null) {
      map['duzenlenme_zamani'] = Variable<DateTime>(duzenlenmeZamani);
    }
    if (!nullToAbsent || silinmeZamani != null) {
      map['silinme_zamani'] = Variable<DateTime>(silinmeZamani);
    }
    map['olusturulma_zamani'] = Variable<DateTime>(olusturulmaZamani);
    return map;
  }

  YerelMesajlarCompanion toCompanion(bool nullToAbsent) {
    return YerelMesajlarCompanion(
      istemciMesajId: Value(istemciMesajId),
      sunucuId: sunucuId == null && nullToAbsent
          ? const Value.absent()
          : Value(sunucuId),
      odaId: Value(odaId),
      gonderenId: Value(gonderenId),
      tur: Value(tur),
      icerik: icerik == null && nullToAbsent
          ? const Value.absent()
          : Value(icerik),
      yanitlananId: yanitlananId == null && nullToAbsent
          ? const Value.absent()
          : Value(yanitlananId),
      altTartismaKokId: altTartismaKokId == null && nullToAbsent
          ? const Value.absent()
          : Value(altTartismaKokId),
      efekt: Value(efekt),
      spoilerMi: Value(spoilerMi),
      tekSeferlikMi: Value(tekSeferlikMi),
      sessizMi: Value(sessizMi),
      sabitliMi: Value(sabitliMi),
      ustveriJson: Value(ustveriJson),
      senkronDurumu: Value(senkronDurumu),
      hataMesaji: hataMesaji == null && nullToAbsent
          ? const Value.absent()
          : Value(hataMesaji),
      duzenlenmeZamani: duzenlenmeZamani == null && nullToAbsent
          ? const Value.absent()
          : Value(duzenlenmeZamani),
      silinmeZamani: silinmeZamani == null && nullToAbsent
          ? const Value.absent()
          : Value(silinmeZamani),
      olusturulmaZamani: Value(olusturulmaZamani),
    );
  }

  factory YerelMesajlarData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YerelMesajlarData(
      istemciMesajId: serializer.fromJson<String>(json['istemciMesajId']),
      sunucuId: serializer.fromJson<String?>(json['sunucuId']),
      odaId: serializer.fromJson<String>(json['odaId']),
      gonderenId: serializer.fromJson<String>(json['gonderenId']),
      tur: serializer.fromJson<String>(json['tur']),
      icerik: serializer.fromJson<String?>(json['icerik']),
      yanitlananId: serializer.fromJson<String?>(json['yanitlananId']),
      altTartismaKokId: serializer.fromJson<String?>(json['altTartismaKokId']),
      efekt: serializer.fromJson<String>(json['efekt']),
      spoilerMi: serializer.fromJson<bool>(json['spoilerMi']),
      tekSeferlikMi: serializer.fromJson<bool>(json['tekSeferlikMi']),
      sessizMi: serializer.fromJson<bool>(json['sessizMi']),
      sabitliMi: serializer.fromJson<bool>(json['sabitliMi']),
      ustveriJson: serializer.fromJson<String>(json['ustveriJson']),
      senkronDurumu: serializer.fromJson<String>(json['senkronDurumu']),
      hataMesaji: serializer.fromJson<String?>(json['hataMesaji']),
      duzenlenmeZamani: serializer.fromJson<DateTime?>(
        json['duzenlenmeZamani'],
      ),
      silinmeZamani: serializer.fromJson<DateTime?>(json['silinmeZamani']),
      olusturulmaZamani: serializer.fromJson<DateTime>(
        json['olusturulmaZamani'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'istemciMesajId': serializer.toJson<String>(istemciMesajId),
      'sunucuId': serializer.toJson<String?>(sunucuId),
      'odaId': serializer.toJson<String>(odaId),
      'gonderenId': serializer.toJson<String>(gonderenId),
      'tur': serializer.toJson<String>(tur),
      'icerik': serializer.toJson<String?>(icerik),
      'yanitlananId': serializer.toJson<String?>(yanitlananId),
      'altTartismaKokId': serializer.toJson<String?>(altTartismaKokId),
      'efekt': serializer.toJson<String>(efekt),
      'spoilerMi': serializer.toJson<bool>(spoilerMi),
      'tekSeferlikMi': serializer.toJson<bool>(tekSeferlikMi),
      'sessizMi': serializer.toJson<bool>(sessizMi),
      'sabitliMi': serializer.toJson<bool>(sabitliMi),
      'ustveriJson': serializer.toJson<String>(ustveriJson),
      'senkronDurumu': serializer.toJson<String>(senkronDurumu),
      'hataMesaji': serializer.toJson<String?>(hataMesaji),
      'duzenlenmeZamani': serializer.toJson<DateTime?>(duzenlenmeZamani),
      'silinmeZamani': serializer.toJson<DateTime?>(silinmeZamani),
      'olusturulmaZamani': serializer.toJson<DateTime>(olusturulmaZamani),
    };
  }

  YerelMesajlarData copyWith({
    String? istemciMesajId,
    Value<String?> sunucuId = const Value.absent(),
    String? odaId,
    String? gonderenId,
    String? tur,
    Value<String?> icerik = const Value.absent(),
    Value<String?> yanitlananId = const Value.absent(),
    Value<String?> altTartismaKokId = const Value.absent(),
    String? efekt,
    bool? spoilerMi,
    bool? tekSeferlikMi,
    bool? sessizMi,
    bool? sabitliMi,
    String? ustveriJson,
    String? senkronDurumu,
    Value<String?> hataMesaji = const Value.absent(),
    Value<DateTime?> duzenlenmeZamani = const Value.absent(),
    Value<DateTime?> silinmeZamani = const Value.absent(),
    DateTime? olusturulmaZamani,
  }) => YerelMesajlarData(
    istemciMesajId: istemciMesajId ?? this.istemciMesajId,
    sunucuId: sunucuId.present ? sunucuId.value : this.sunucuId,
    odaId: odaId ?? this.odaId,
    gonderenId: gonderenId ?? this.gonderenId,
    tur: tur ?? this.tur,
    icerik: icerik.present ? icerik.value : this.icerik,
    yanitlananId: yanitlananId.present ? yanitlananId.value : this.yanitlananId,
    altTartismaKokId: altTartismaKokId.present
        ? altTartismaKokId.value
        : this.altTartismaKokId,
    efekt: efekt ?? this.efekt,
    spoilerMi: spoilerMi ?? this.spoilerMi,
    tekSeferlikMi: tekSeferlikMi ?? this.tekSeferlikMi,
    sessizMi: sessizMi ?? this.sessizMi,
    sabitliMi: sabitliMi ?? this.sabitliMi,
    ustveriJson: ustveriJson ?? this.ustveriJson,
    senkronDurumu: senkronDurumu ?? this.senkronDurumu,
    hataMesaji: hataMesaji.present ? hataMesaji.value : this.hataMesaji,
    duzenlenmeZamani: duzenlenmeZamani.present
        ? duzenlenmeZamani.value
        : this.duzenlenmeZamani,
    silinmeZamani: silinmeZamani.present
        ? silinmeZamani.value
        : this.silinmeZamani,
    olusturulmaZamani: olusturulmaZamani ?? this.olusturulmaZamani,
  );
  YerelMesajlarData copyWithCompanion(YerelMesajlarCompanion data) {
    return YerelMesajlarData(
      istemciMesajId: data.istemciMesajId.present
          ? data.istemciMesajId.value
          : this.istemciMesajId,
      sunucuId: data.sunucuId.present ? data.sunucuId.value : this.sunucuId,
      odaId: data.odaId.present ? data.odaId.value : this.odaId,
      gonderenId: data.gonderenId.present
          ? data.gonderenId.value
          : this.gonderenId,
      tur: data.tur.present ? data.tur.value : this.tur,
      icerik: data.icerik.present ? data.icerik.value : this.icerik,
      yanitlananId: data.yanitlananId.present
          ? data.yanitlananId.value
          : this.yanitlananId,
      altTartismaKokId: data.altTartismaKokId.present
          ? data.altTartismaKokId.value
          : this.altTartismaKokId,
      efekt: data.efekt.present ? data.efekt.value : this.efekt,
      spoilerMi: data.spoilerMi.present ? data.spoilerMi.value : this.spoilerMi,
      tekSeferlikMi: data.tekSeferlikMi.present
          ? data.tekSeferlikMi.value
          : this.tekSeferlikMi,
      sessizMi: data.sessizMi.present ? data.sessizMi.value : this.sessizMi,
      sabitliMi: data.sabitliMi.present ? data.sabitliMi.value : this.sabitliMi,
      ustveriJson: data.ustveriJson.present
          ? data.ustveriJson.value
          : this.ustveriJson,
      senkronDurumu: data.senkronDurumu.present
          ? data.senkronDurumu.value
          : this.senkronDurumu,
      hataMesaji: data.hataMesaji.present
          ? data.hataMesaji.value
          : this.hataMesaji,
      duzenlenmeZamani: data.duzenlenmeZamani.present
          ? data.duzenlenmeZamani.value
          : this.duzenlenmeZamani,
      silinmeZamani: data.silinmeZamani.present
          ? data.silinmeZamani.value
          : this.silinmeZamani,
      olusturulmaZamani: data.olusturulmaZamani.present
          ? data.olusturulmaZamani.value
          : this.olusturulmaZamani,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YerelMesajlarData(')
          ..write('istemciMesajId: $istemciMesajId, ')
          ..write('sunucuId: $sunucuId, ')
          ..write('odaId: $odaId, ')
          ..write('gonderenId: $gonderenId, ')
          ..write('tur: $tur, ')
          ..write('icerik: $icerik, ')
          ..write('yanitlananId: $yanitlananId, ')
          ..write('altTartismaKokId: $altTartismaKokId, ')
          ..write('efekt: $efekt, ')
          ..write('spoilerMi: $spoilerMi, ')
          ..write('tekSeferlikMi: $tekSeferlikMi, ')
          ..write('sessizMi: $sessizMi, ')
          ..write('sabitliMi: $sabitliMi, ')
          ..write('ustveriJson: $ustveriJson, ')
          ..write('senkronDurumu: $senkronDurumu, ')
          ..write('hataMesaji: $hataMesaji, ')
          ..write('duzenlenmeZamani: $duzenlenmeZamani, ')
          ..write('silinmeZamani: $silinmeZamani, ')
          ..write('olusturulmaZamani: $olusturulmaZamani')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    istemciMesajId,
    sunucuId,
    odaId,
    gonderenId,
    tur,
    icerik,
    yanitlananId,
    altTartismaKokId,
    efekt,
    spoilerMi,
    tekSeferlikMi,
    sessizMi,
    sabitliMi,
    ustveriJson,
    senkronDurumu,
    hataMesaji,
    duzenlenmeZamani,
    silinmeZamani,
    olusturulmaZamani,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YerelMesajlarData &&
          other.istemciMesajId == this.istemciMesajId &&
          other.sunucuId == this.sunucuId &&
          other.odaId == this.odaId &&
          other.gonderenId == this.gonderenId &&
          other.tur == this.tur &&
          other.icerik == this.icerik &&
          other.yanitlananId == this.yanitlananId &&
          other.altTartismaKokId == this.altTartismaKokId &&
          other.efekt == this.efekt &&
          other.spoilerMi == this.spoilerMi &&
          other.tekSeferlikMi == this.tekSeferlikMi &&
          other.sessizMi == this.sessizMi &&
          other.sabitliMi == this.sabitliMi &&
          other.ustveriJson == this.ustveriJson &&
          other.senkronDurumu == this.senkronDurumu &&
          other.hataMesaji == this.hataMesaji &&
          other.duzenlenmeZamani == this.duzenlenmeZamani &&
          other.silinmeZamani == this.silinmeZamani &&
          other.olusturulmaZamani == this.olusturulmaZamani);
}

class YerelMesajlarCompanion extends UpdateCompanion<YerelMesajlarData> {
  final Value<String> istemciMesajId;
  final Value<String?> sunucuId;
  final Value<String> odaId;
  final Value<String> gonderenId;
  final Value<String> tur;
  final Value<String?> icerik;
  final Value<String?> yanitlananId;
  final Value<String?> altTartismaKokId;
  final Value<String> efekt;
  final Value<bool> spoilerMi;
  final Value<bool> tekSeferlikMi;
  final Value<bool> sessizMi;
  final Value<bool> sabitliMi;
  final Value<String> ustveriJson;
  final Value<String> senkronDurumu;
  final Value<String?> hataMesaji;
  final Value<DateTime?> duzenlenmeZamani;
  final Value<DateTime?> silinmeZamani;
  final Value<DateTime> olusturulmaZamani;
  final Value<int> rowid;
  const YerelMesajlarCompanion({
    this.istemciMesajId = const Value.absent(),
    this.sunucuId = const Value.absent(),
    this.odaId = const Value.absent(),
    this.gonderenId = const Value.absent(),
    this.tur = const Value.absent(),
    this.icerik = const Value.absent(),
    this.yanitlananId = const Value.absent(),
    this.altTartismaKokId = const Value.absent(),
    this.efekt = const Value.absent(),
    this.spoilerMi = const Value.absent(),
    this.tekSeferlikMi = const Value.absent(),
    this.sessizMi = const Value.absent(),
    this.sabitliMi = const Value.absent(),
    this.ustveriJson = const Value.absent(),
    this.senkronDurumu = const Value.absent(),
    this.hataMesaji = const Value.absent(),
    this.duzenlenmeZamani = const Value.absent(),
    this.silinmeZamani = const Value.absent(),
    this.olusturulmaZamani = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  YerelMesajlarCompanion.insert({
    required String istemciMesajId,
    this.sunucuId = const Value.absent(),
    required String odaId,
    required String gonderenId,
    this.tur = const Value.absent(),
    this.icerik = const Value.absent(),
    this.yanitlananId = const Value.absent(),
    this.altTartismaKokId = const Value.absent(),
    this.efekt = const Value.absent(),
    this.spoilerMi = const Value.absent(),
    this.tekSeferlikMi = const Value.absent(),
    this.sessizMi = const Value.absent(),
    this.sabitliMi = const Value.absent(),
    this.ustveriJson = const Value.absent(),
    this.senkronDurumu = const Value.absent(),
    this.hataMesaji = const Value.absent(),
    this.duzenlenmeZamani = const Value.absent(),
    this.silinmeZamani = const Value.absent(),
    required DateTime olusturulmaZamani,
    this.rowid = const Value.absent(),
  }) : istemciMesajId = Value(istemciMesajId),
       odaId = Value(odaId),
       gonderenId = Value(gonderenId),
       olusturulmaZamani = Value(olusturulmaZamani);
  static Insertable<YerelMesajlarData> custom({
    Expression<String>? istemciMesajId,
    Expression<String>? sunucuId,
    Expression<String>? odaId,
    Expression<String>? gonderenId,
    Expression<String>? tur,
    Expression<String>? icerik,
    Expression<String>? yanitlananId,
    Expression<String>? altTartismaKokId,
    Expression<String>? efekt,
    Expression<bool>? spoilerMi,
    Expression<bool>? tekSeferlikMi,
    Expression<bool>? sessizMi,
    Expression<bool>? sabitliMi,
    Expression<String>? ustveriJson,
    Expression<String>? senkronDurumu,
    Expression<String>? hataMesaji,
    Expression<DateTime>? duzenlenmeZamani,
    Expression<DateTime>? silinmeZamani,
    Expression<DateTime>? olusturulmaZamani,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (istemciMesajId != null) 'istemci_mesaj_id': istemciMesajId,
      if (sunucuId != null) 'sunucu_id': sunucuId,
      if (odaId != null) 'oda_id': odaId,
      if (gonderenId != null) 'gonderen_id': gonderenId,
      if (tur != null) 'tur': tur,
      if (icerik != null) 'icerik': icerik,
      if (yanitlananId != null) 'yanitlanan_id': yanitlananId,
      if (altTartismaKokId != null) 'alt_tartisma_kok_id': altTartismaKokId,
      if (efekt != null) 'efekt': efekt,
      if (spoilerMi != null) 'spoiler_mi': spoilerMi,
      if (tekSeferlikMi != null) 'tek_seferlik_mi': tekSeferlikMi,
      if (sessizMi != null) 'sessiz_mi': sessizMi,
      if (sabitliMi != null) 'sabitli_mi': sabitliMi,
      if (ustveriJson != null) 'ustveri_json': ustveriJson,
      if (senkronDurumu != null) 'senkron_durumu': senkronDurumu,
      if (hataMesaji != null) 'hata_mesaji': hataMesaji,
      if (duzenlenmeZamani != null) 'duzenlenme_zamani': duzenlenmeZamani,
      if (silinmeZamani != null) 'silinme_zamani': silinmeZamani,
      if (olusturulmaZamani != null) 'olusturulma_zamani': olusturulmaZamani,
      if (rowid != null) 'rowid': rowid,
    });
  }

  YerelMesajlarCompanion copyWith({
    Value<String>? istemciMesajId,
    Value<String?>? sunucuId,
    Value<String>? odaId,
    Value<String>? gonderenId,
    Value<String>? tur,
    Value<String?>? icerik,
    Value<String?>? yanitlananId,
    Value<String?>? altTartismaKokId,
    Value<String>? efekt,
    Value<bool>? spoilerMi,
    Value<bool>? tekSeferlikMi,
    Value<bool>? sessizMi,
    Value<bool>? sabitliMi,
    Value<String>? ustveriJson,
    Value<String>? senkronDurumu,
    Value<String?>? hataMesaji,
    Value<DateTime?>? duzenlenmeZamani,
    Value<DateTime?>? silinmeZamani,
    Value<DateTime>? olusturulmaZamani,
    Value<int>? rowid,
  }) {
    return YerelMesajlarCompanion(
      istemciMesajId: istemciMesajId ?? this.istemciMesajId,
      sunucuId: sunucuId ?? this.sunucuId,
      odaId: odaId ?? this.odaId,
      gonderenId: gonderenId ?? this.gonderenId,
      tur: tur ?? this.tur,
      icerik: icerik ?? this.icerik,
      yanitlananId: yanitlananId ?? this.yanitlananId,
      altTartismaKokId: altTartismaKokId ?? this.altTartismaKokId,
      efekt: efekt ?? this.efekt,
      spoilerMi: spoilerMi ?? this.spoilerMi,
      tekSeferlikMi: tekSeferlikMi ?? this.tekSeferlikMi,
      sessizMi: sessizMi ?? this.sessizMi,
      sabitliMi: sabitliMi ?? this.sabitliMi,
      ustveriJson: ustveriJson ?? this.ustveriJson,
      senkronDurumu: senkronDurumu ?? this.senkronDurumu,
      hataMesaji: hataMesaji ?? this.hataMesaji,
      duzenlenmeZamani: duzenlenmeZamani ?? this.duzenlenmeZamani,
      silinmeZamani: silinmeZamani ?? this.silinmeZamani,
      olusturulmaZamani: olusturulmaZamani ?? this.olusturulmaZamani,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (istemciMesajId.present) {
      map['istemci_mesaj_id'] = Variable<String>(istemciMesajId.value);
    }
    if (sunucuId.present) {
      map['sunucu_id'] = Variable<String>(sunucuId.value);
    }
    if (odaId.present) {
      map['oda_id'] = Variable<String>(odaId.value);
    }
    if (gonderenId.present) {
      map['gonderen_id'] = Variable<String>(gonderenId.value);
    }
    if (tur.present) {
      map['tur'] = Variable<String>(tur.value);
    }
    if (icerik.present) {
      map['icerik'] = Variable<String>(icerik.value);
    }
    if (yanitlananId.present) {
      map['yanitlanan_id'] = Variable<String>(yanitlananId.value);
    }
    if (altTartismaKokId.present) {
      map['alt_tartisma_kok_id'] = Variable<String>(altTartismaKokId.value);
    }
    if (efekt.present) {
      map['efekt'] = Variable<String>(efekt.value);
    }
    if (spoilerMi.present) {
      map['spoiler_mi'] = Variable<bool>(spoilerMi.value);
    }
    if (tekSeferlikMi.present) {
      map['tek_seferlik_mi'] = Variable<bool>(tekSeferlikMi.value);
    }
    if (sessizMi.present) {
      map['sessiz_mi'] = Variable<bool>(sessizMi.value);
    }
    if (sabitliMi.present) {
      map['sabitli_mi'] = Variable<bool>(sabitliMi.value);
    }
    if (ustveriJson.present) {
      map['ustveri_json'] = Variable<String>(ustveriJson.value);
    }
    if (senkronDurumu.present) {
      map['senkron_durumu'] = Variable<String>(senkronDurumu.value);
    }
    if (hataMesaji.present) {
      map['hata_mesaji'] = Variable<String>(hataMesaji.value);
    }
    if (duzenlenmeZamani.present) {
      map['duzenlenme_zamani'] = Variable<DateTime>(duzenlenmeZamani.value);
    }
    if (silinmeZamani.present) {
      map['silinme_zamani'] = Variable<DateTime>(silinmeZamani.value);
    }
    if (olusturulmaZamani.present) {
      map['olusturulma_zamani'] = Variable<DateTime>(olusturulmaZamani.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YerelMesajlarCompanion(')
          ..write('istemciMesajId: $istemciMesajId, ')
          ..write('sunucuId: $sunucuId, ')
          ..write('odaId: $odaId, ')
          ..write('gonderenId: $gonderenId, ')
          ..write('tur: $tur, ')
          ..write('icerik: $icerik, ')
          ..write('yanitlananId: $yanitlananId, ')
          ..write('altTartismaKokId: $altTartismaKokId, ')
          ..write('efekt: $efekt, ')
          ..write('spoilerMi: $spoilerMi, ')
          ..write('tekSeferlikMi: $tekSeferlikMi, ')
          ..write('sessizMi: $sessizMi, ')
          ..write('sabitliMi: $sabitliMi, ')
          ..write('ustveriJson: $ustveriJson, ')
          ..write('senkronDurumu: $senkronDurumu, ')
          ..write('hataMesaji: $hataMesaji, ')
          ..write('duzenlenmeZamani: $duzenlenmeZamani, ')
          ..write('silinmeZamani: $silinmeZamani, ')
          ..write('olusturulmaZamani: $olusturulmaZamani, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $YerelEklerTable extends YerelEkler
    with TableInfo<$YerelEklerTable, YerelEklerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YerelEklerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _istemciMesajIdMeta = const VerificationMeta(
    'istemciMesajId',
  );
  @override
  late final GeneratedColumn<String> istemciMesajId = GeneratedColumn<String>(
    'istemci_mesaj_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odaIdMeta = const VerificationMeta('odaId');
  @override
  late final GeneratedColumn<String> odaId = GeneratedColumn<String>(
    'oda_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosyaAdiMeta = const VerificationMeta(
    'dosyaAdi',
  );
  @override
  late final GeneratedColumn<String> dosyaAdi = GeneratedColumn<String>(
    'dosya_adi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTipiMeta = const VerificationMeta(
    'mimeTipi',
  );
  @override
  late final GeneratedColumn<String> mimeTipi = GeneratedColumn<String>(
    'mime_tipi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosyaBoyutuBaytMeta = const VerificationMeta(
    'dosyaBoyutuBayt',
  );
  @override
  late final GeneratedColumn<int> dosyaBoyutuBayt = GeneratedColumn<int>(
    'dosya_boyutu_bayt',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _depolamaYoluMeta = const VerificationMeta(
    'depolamaYolu',
  );
  @override
  late final GeneratedColumn<String> depolamaYolu = GeneratedColumn<String>(
    'depolama_yolu',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yerelOnbellekYoluMeta = const VerificationMeta(
    'yerelOnbellekYolu',
  );
  @override
  late final GeneratedColumn<String> yerelOnbellekYolu =
      GeneratedColumn<String>(
        'yerel_onbellek_yolu',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tusYuklemeUrlMeta = const VerificationMeta(
    'tusYuklemeUrl',
  );
  @override
  late final GeneratedColumn<String> tusYuklemeUrl = GeneratedColumn<String>(
    'tus_yukleme_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yuklemeYuzdesiMeta = const VerificationMeta(
    'yuklemeYuzdesi',
  );
  @override
  late final GeneratedColumn<double> yuklemeYuzdesi = GeneratedColumn<double>(
    'yukleme_yuzdesi',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _etiketlerJsonMeta = const VerificationMeta(
    'etiketlerJson',
  );
  @override
  late final GeneratedColumn<String> etiketlerJson = GeneratedColumn<String>(
    'etiketler_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _kasadaYildizliMiMeta = const VerificationMeta(
    'kasadaYildizliMi',
  );
  @override
  late final GeneratedColumn<bool> kasadaYildizliMi = GeneratedColumn<bool>(
    'kasada_yildizli_mi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("kasada_yildizli_mi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    istemciMesajId,
    odaId,
    dosyaAdi,
    mimeTipi,
    dosyaBoyutuBayt,
    depolamaYolu,
    yerelOnbellekYolu,
    tusYuklemeUrl,
    yuklemeYuzdesi,
    etiketlerJson,
    kasadaYildizliMi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'yerel_ekler';
  @override
  VerificationContext validateIntegrity(
    Insertable<YerelEklerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('istemci_mesaj_id')) {
      context.handle(
        _istemciMesajIdMeta,
        istemciMesajId.isAcceptableOrUnknown(
          data['istemci_mesaj_id']!,
          _istemciMesajIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_istemciMesajIdMeta);
    }
    if (data.containsKey('oda_id')) {
      context.handle(
        _odaIdMeta,
        odaId.isAcceptableOrUnknown(data['oda_id']!, _odaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_odaIdMeta);
    }
    if (data.containsKey('dosya_adi')) {
      context.handle(
        _dosyaAdiMeta,
        dosyaAdi.isAcceptableOrUnknown(data['dosya_adi']!, _dosyaAdiMeta),
      );
    } else if (isInserting) {
      context.missing(_dosyaAdiMeta);
    }
    if (data.containsKey('mime_tipi')) {
      context.handle(
        _mimeTipiMeta,
        mimeTipi.isAcceptableOrUnknown(data['mime_tipi']!, _mimeTipiMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTipiMeta);
    }
    if (data.containsKey('dosya_boyutu_bayt')) {
      context.handle(
        _dosyaBoyutuBaytMeta,
        dosyaBoyutuBayt.isAcceptableOrUnknown(
          data['dosya_boyutu_bayt']!,
          _dosyaBoyutuBaytMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dosyaBoyutuBaytMeta);
    }
    if (data.containsKey('depolama_yolu')) {
      context.handle(
        _depolamaYoluMeta,
        depolamaYolu.isAcceptableOrUnknown(
          data['depolama_yolu']!,
          _depolamaYoluMeta,
        ),
      );
    }
    if (data.containsKey('yerel_onbellek_yolu')) {
      context.handle(
        _yerelOnbellekYoluMeta,
        yerelOnbellekYolu.isAcceptableOrUnknown(
          data['yerel_onbellek_yolu']!,
          _yerelOnbellekYoluMeta,
        ),
      );
    }
    if (data.containsKey('tus_yukleme_url')) {
      context.handle(
        _tusYuklemeUrlMeta,
        tusYuklemeUrl.isAcceptableOrUnknown(
          data['tus_yukleme_url']!,
          _tusYuklemeUrlMeta,
        ),
      );
    }
    if (data.containsKey('yukleme_yuzdesi')) {
      context.handle(
        _yuklemeYuzdesiMeta,
        yuklemeYuzdesi.isAcceptableOrUnknown(
          data['yukleme_yuzdesi']!,
          _yuklemeYuzdesiMeta,
        ),
      );
    }
    if (data.containsKey('etiketler_json')) {
      context.handle(
        _etiketlerJsonMeta,
        etiketlerJson.isAcceptableOrUnknown(
          data['etiketler_json']!,
          _etiketlerJsonMeta,
        ),
      );
    }
    if (data.containsKey('kasada_yildizli_mi')) {
      context.handle(
        _kasadaYildizliMiMeta,
        kasadaYildizliMi.isAcceptableOrUnknown(
          data['kasada_yildizli_mi']!,
          _kasadaYildizliMiMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  YerelEklerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YerelEklerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      istemciMesajId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}istemci_mesaj_id'],
      )!,
      odaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oda_id'],
      )!,
      dosyaAdi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosya_adi'],
      )!,
      mimeTipi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_tipi'],
      )!,
      dosyaBoyutuBayt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dosya_boyutu_bayt'],
      )!,
      depolamaYolu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}depolama_yolu'],
      ),
      yerelOnbellekYolu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}yerel_onbellek_yolu'],
      ),
      tusYuklemeUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tus_yukleme_url'],
      ),
      yuklemeYuzdesi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}yukleme_yuzdesi'],
      )!,
      etiketlerJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiketler_json'],
      )!,
      kasadaYildizliMi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}kasada_yildizli_mi'],
      )!,
    );
  }

  @override
  $YerelEklerTable createAlias(String alias) {
    return $YerelEklerTable(attachedDatabase, alias);
  }
}

class YerelEklerData extends DataClass implements Insertable<YerelEklerData> {
  /// Ek kimliği.
  final String id;

  /// Bağlı olduğu yerel mesaj kimliği.
  final String istemciMesajId;

  /// Oda kimliği.
  final String odaId;

  /// Dosya adı.
  final String dosyaAdi;

  /// Doğrulanmış MIME tipi.
  final String mimeTipi;

  /// Dosya boyutu (bayt).
  final int dosyaBoyutuBayt;

  /// Sunucu Private Storage yolu.
  final String? depolamaYolu;

  /// Cihazdaki gizli önbellek dosya yolu (`.nomedia` dizini).
  final String? yerelOnbellekYolu;

  /// TUS devam ettirme bağlantısı (ağ kopmasında kaldığı yerden devam).
  final String? tusYuklemeUrl;

  /// Yükleme ilerlemesi (`0.0..1.0`).
  final double yuklemeYuzdesi;

  /// Evrensel serbest `#etiket` listesi (JSON dizi).
  final String etiketlerJson;

  /// Dosya Kasasında yıldızlı olup olmadığı.
  final bool kasadaYildizliMi;
  const YerelEklerData({
    required this.id,
    required this.istemciMesajId,
    required this.odaId,
    required this.dosyaAdi,
    required this.mimeTipi,
    required this.dosyaBoyutuBayt,
    this.depolamaYolu,
    this.yerelOnbellekYolu,
    this.tusYuklemeUrl,
    required this.yuklemeYuzdesi,
    required this.etiketlerJson,
    required this.kasadaYildizliMi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['istemci_mesaj_id'] = Variable<String>(istemciMesajId);
    map['oda_id'] = Variable<String>(odaId);
    map['dosya_adi'] = Variable<String>(dosyaAdi);
    map['mime_tipi'] = Variable<String>(mimeTipi);
    map['dosya_boyutu_bayt'] = Variable<int>(dosyaBoyutuBayt);
    if (!nullToAbsent || depolamaYolu != null) {
      map['depolama_yolu'] = Variable<String>(depolamaYolu);
    }
    if (!nullToAbsent || yerelOnbellekYolu != null) {
      map['yerel_onbellek_yolu'] = Variable<String>(yerelOnbellekYolu);
    }
    if (!nullToAbsent || tusYuklemeUrl != null) {
      map['tus_yukleme_url'] = Variable<String>(tusYuklemeUrl);
    }
    map['yukleme_yuzdesi'] = Variable<double>(yuklemeYuzdesi);
    map['etiketler_json'] = Variable<String>(etiketlerJson);
    map['kasada_yildizli_mi'] = Variable<bool>(kasadaYildizliMi);
    return map;
  }

  YerelEklerCompanion toCompanion(bool nullToAbsent) {
    return YerelEklerCompanion(
      id: Value(id),
      istemciMesajId: Value(istemciMesajId),
      odaId: Value(odaId),
      dosyaAdi: Value(dosyaAdi),
      mimeTipi: Value(mimeTipi),
      dosyaBoyutuBayt: Value(dosyaBoyutuBayt),
      depolamaYolu: depolamaYolu == null && nullToAbsent
          ? const Value.absent()
          : Value(depolamaYolu),
      yerelOnbellekYolu: yerelOnbellekYolu == null && nullToAbsent
          ? const Value.absent()
          : Value(yerelOnbellekYolu),
      tusYuklemeUrl: tusYuklemeUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(tusYuklemeUrl),
      yuklemeYuzdesi: Value(yuklemeYuzdesi),
      etiketlerJson: Value(etiketlerJson),
      kasadaYildizliMi: Value(kasadaYildizliMi),
    );
  }

  factory YerelEklerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YerelEklerData(
      id: serializer.fromJson<String>(json['id']),
      istemciMesajId: serializer.fromJson<String>(json['istemciMesajId']),
      odaId: serializer.fromJson<String>(json['odaId']),
      dosyaAdi: serializer.fromJson<String>(json['dosyaAdi']),
      mimeTipi: serializer.fromJson<String>(json['mimeTipi']),
      dosyaBoyutuBayt: serializer.fromJson<int>(json['dosyaBoyutuBayt']),
      depolamaYolu: serializer.fromJson<String?>(json['depolamaYolu']),
      yerelOnbellekYolu: serializer.fromJson<String?>(
        json['yerelOnbellekYolu'],
      ),
      tusYuklemeUrl: serializer.fromJson<String?>(json['tusYuklemeUrl']),
      yuklemeYuzdesi: serializer.fromJson<double>(json['yuklemeYuzdesi']),
      etiketlerJson: serializer.fromJson<String>(json['etiketlerJson']),
      kasadaYildizliMi: serializer.fromJson<bool>(json['kasadaYildizliMi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'istemciMesajId': serializer.toJson<String>(istemciMesajId),
      'odaId': serializer.toJson<String>(odaId),
      'dosyaAdi': serializer.toJson<String>(dosyaAdi),
      'mimeTipi': serializer.toJson<String>(mimeTipi),
      'dosyaBoyutuBayt': serializer.toJson<int>(dosyaBoyutuBayt),
      'depolamaYolu': serializer.toJson<String?>(depolamaYolu),
      'yerelOnbellekYolu': serializer.toJson<String?>(yerelOnbellekYolu),
      'tusYuklemeUrl': serializer.toJson<String?>(tusYuklemeUrl),
      'yuklemeYuzdesi': serializer.toJson<double>(yuklemeYuzdesi),
      'etiketlerJson': serializer.toJson<String>(etiketlerJson),
      'kasadaYildizliMi': serializer.toJson<bool>(kasadaYildizliMi),
    };
  }

  YerelEklerData copyWith({
    String? id,
    String? istemciMesajId,
    String? odaId,
    String? dosyaAdi,
    String? mimeTipi,
    int? dosyaBoyutuBayt,
    Value<String?> depolamaYolu = const Value.absent(),
    Value<String?> yerelOnbellekYolu = const Value.absent(),
    Value<String?> tusYuklemeUrl = const Value.absent(),
    double? yuklemeYuzdesi,
    String? etiketlerJson,
    bool? kasadaYildizliMi,
  }) => YerelEklerData(
    id: id ?? this.id,
    istemciMesajId: istemciMesajId ?? this.istemciMesajId,
    odaId: odaId ?? this.odaId,
    dosyaAdi: dosyaAdi ?? this.dosyaAdi,
    mimeTipi: mimeTipi ?? this.mimeTipi,
    dosyaBoyutuBayt: dosyaBoyutuBayt ?? this.dosyaBoyutuBayt,
    depolamaYolu: depolamaYolu.present ? depolamaYolu.value : this.depolamaYolu,
    yerelOnbellekYolu: yerelOnbellekYolu.present
        ? yerelOnbellekYolu.value
        : this.yerelOnbellekYolu,
    tusYuklemeUrl: tusYuklemeUrl.present
        ? tusYuklemeUrl.value
        : this.tusYuklemeUrl,
    yuklemeYuzdesi: yuklemeYuzdesi ?? this.yuklemeYuzdesi,
    etiketlerJson: etiketlerJson ?? this.etiketlerJson,
    kasadaYildizliMi: kasadaYildizliMi ?? this.kasadaYildizliMi,
  );
  YerelEklerData copyWithCompanion(YerelEklerCompanion data) {
    return YerelEklerData(
      id: data.id.present ? data.id.value : this.id,
      istemciMesajId: data.istemciMesajId.present
          ? data.istemciMesajId.value
          : this.istemciMesajId,
      odaId: data.odaId.present ? data.odaId.value : this.odaId,
      dosyaAdi: data.dosyaAdi.present ? data.dosyaAdi.value : this.dosyaAdi,
      mimeTipi: data.mimeTipi.present ? data.mimeTipi.value : this.mimeTipi,
      dosyaBoyutuBayt: data.dosyaBoyutuBayt.present
          ? data.dosyaBoyutuBayt.value
          : this.dosyaBoyutuBayt,
      depolamaYolu: data.depolamaYolu.present
          ? data.depolamaYolu.value
          : this.depolamaYolu,
      yerelOnbellekYolu: data.yerelOnbellekYolu.present
          ? data.yerelOnbellekYolu.value
          : this.yerelOnbellekYolu,
      tusYuklemeUrl: data.tusYuklemeUrl.present
          ? data.tusYuklemeUrl.value
          : this.tusYuklemeUrl,
      yuklemeYuzdesi: data.yuklemeYuzdesi.present
          ? data.yuklemeYuzdesi.value
          : this.yuklemeYuzdesi,
      etiketlerJson: data.etiketlerJson.present
          ? data.etiketlerJson.value
          : this.etiketlerJson,
      kasadaYildizliMi: data.kasadaYildizliMi.present
          ? data.kasadaYildizliMi.value
          : this.kasadaYildizliMi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YerelEklerData(')
          ..write('id: $id, ')
          ..write('istemciMesajId: $istemciMesajId, ')
          ..write('odaId: $odaId, ')
          ..write('dosyaAdi: $dosyaAdi, ')
          ..write('mimeTipi: $mimeTipi, ')
          ..write('dosyaBoyutuBayt: $dosyaBoyutuBayt, ')
          ..write('depolamaYolu: $depolamaYolu, ')
          ..write('yerelOnbellekYolu: $yerelOnbellekYolu, ')
          ..write('tusYuklemeUrl: $tusYuklemeUrl, ')
          ..write('yuklemeYuzdesi: $yuklemeYuzdesi, ')
          ..write('etiketlerJson: $etiketlerJson, ')
          ..write('kasadaYildizliMi: $kasadaYildizliMi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    istemciMesajId,
    odaId,
    dosyaAdi,
    mimeTipi,
    dosyaBoyutuBayt,
    depolamaYolu,
    yerelOnbellekYolu,
    tusYuklemeUrl,
    yuklemeYuzdesi,
    etiketlerJson,
    kasadaYildizliMi,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YerelEklerData &&
          other.id == this.id &&
          other.istemciMesajId == this.istemciMesajId &&
          other.odaId == this.odaId &&
          other.dosyaAdi == this.dosyaAdi &&
          other.mimeTipi == this.mimeTipi &&
          other.dosyaBoyutuBayt == this.dosyaBoyutuBayt &&
          other.depolamaYolu == this.depolamaYolu &&
          other.yerelOnbellekYolu == this.yerelOnbellekYolu &&
          other.tusYuklemeUrl == this.tusYuklemeUrl &&
          other.yuklemeYuzdesi == this.yuklemeYuzdesi &&
          other.etiketlerJson == this.etiketlerJson &&
          other.kasadaYildizliMi == this.kasadaYildizliMi);
}

class YerelEklerCompanion extends UpdateCompanion<YerelEklerData> {
  final Value<String> id;
  final Value<String> istemciMesajId;
  final Value<String> odaId;
  final Value<String> dosyaAdi;
  final Value<String> mimeTipi;
  final Value<int> dosyaBoyutuBayt;
  final Value<String?> depolamaYolu;
  final Value<String?> yerelOnbellekYolu;
  final Value<String?> tusYuklemeUrl;
  final Value<double> yuklemeYuzdesi;
  final Value<String> etiketlerJson;
  final Value<bool> kasadaYildizliMi;
  final Value<int> rowid;
  const YerelEklerCompanion({
    this.id = const Value.absent(),
    this.istemciMesajId = const Value.absent(),
    this.odaId = const Value.absent(),
    this.dosyaAdi = const Value.absent(),
    this.mimeTipi = const Value.absent(),
    this.dosyaBoyutuBayt = const Value.absent(),
    this.depolamaYolu = const Value.absent(),
    this.yerelOnbellekYolu = const Value.absent(),
    this.tusYuklemeUrl = const Value.absent(),
    this.yuklemeYuzdesi = const Value.absent(),
    this.etiketlerJson = const Value.absent(),
    this.kasadaYildizliMi = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  YerelEklerCompanion.insert({
    required String id,
    required String istemciMesajId,
    required String odaId,
    required String dosyaAdi,
    required String mimeTipi,
    required int dosyaBoyutuBayt,
    this.depolamaYolu = const Value.absent(),
    this.yerelOnbellekYolu = const Value.absent(),
    this.tusYuklemeUrl = const Value.absent(),
    this.yuklemeYuzdesi = const Value.absent(),
    this.etiketlerJson = const Value.absent(),
    this.kasadaYildizliMi = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       istemciMesajId = Value(istemciMesajId),
       odaId = Value(odaId),
       dosyaAdi = Value(dosyaAdi),
       mimeTipi = Value(mimeTipi),
       dosyaBoyutuBayt = Value(dosyaBoyutuBayt);
  static Insertable<YerelEklerData> custom({
    Expression<String>? id,
    Expression<String>? istemciMesajId,
    Expression<String>? odaId,
    Expression<String>? dosyaAdi,
    Expression<String>? mimeTipi,
    Expression<int>? dosyaBoyutuBayt,
    Expression<String>? depolamaYolu,
    Expression<String>? yerelOnbellekYolu,
    Expression<String>? tusYuklemeUrl,
    Expression<double>? yuklemeYuzdesi,
    Expression<String>? etiketlerJson,
    Expression<bool>? kasadaYildizliMi,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (istemciMesajId != null) 'istemci_mesaj_id': istemciMesajId,
      if (odaId != null) 'oda_id': odaId,
      if (dosyaAdi != null) 'dosya_adi': dosyaAdi,
      if (mimeTipi != null) 'mime_tipi': mimeTipi,
      if (dosyaBoyutuBayt != null) 'dosya_boyutu_bayt': dosyaBoyutuBayt,
      if (depolamaYolu != null) 'depolama_yolu': depolamaYolu,
      if (yerelOnbellekYolu != null) 'yerel_onbellek_yolu': yerelOnbellekYolu,
      if (tusYuklemeUrl != null) 'tus_yukleme_url': tusYuklemeUrl,
      if (yuklemeYuzdesi != null) 'yukleme_yuzdesi': yuklemeYuzdesi,
      if (etiketlerJson != null) 'etiketler_json': etiketlerJson,
      if (kasadaYildizliMi != null) 'kasada_yildizli_mi': kasadaYildizliMi,
      if (rowid != null) 'rowid': rowid,
    });
  }

  YerelEklerCompanion copyWith({
    Value<String>? id,
    Value<String>? istemciMesajId,
    Value<String>? odaId,
    Value<String>? dosyaAdi,
    Value<String>? mimeTipi,
    Value<int>? dosyaBoyutuBayt,
    Value<String?>? depolamaYolu,
    Value<String?>? yerelOnbellekYolu,
    Value<String?>? tusYuklemeUrl,
    Value<double>? yuklemeYuzdesi,
    Value<String>? etiketlerJson,
    Value<bool>? kasadaYildizliMi,
    Value<int>? rowid,
  }) {
    return YerelEklerCompanion(
      id: id ?? this.id,
      istemciMesajId: istemciMesajId ?? this.istemciMesajId,
      odaId: odaId ?? this.odaId,
      dosyaAdi: dosyaAdi ?? this.dosyaAdi,
      mimeTipi: mimeTipi ?? this.mimeTipi,
      dosyaBoyutuBayt: dosyaBoyutuBayt ?? this.dosyaBoyutuBayt,
      depolamaYolu: depolamaYolu ?? this.depolamaYolu,
      yerelOnbellekYolu: yerelOnbellekYolu ?? this.yerelOnbellekYolu,
      tusYuklemeUrl: tusYuklemeUrl ?? this.tusYuklemeUrl,
      yuklemeYuzdesi: yuklemeYuzdesi ?? this.yuklemeYuzdesi,
      etiketlerJson: etiketlerJson ?? this.etiketlerJson,
      kasadaYildizliMi: kasadaYildizliMi ?? this.kasadaYildizliMi,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (istemciMesajId.present) {
      map['istemci_mesaj_id'] = Variable<String>(istemciMesajId.value);
    }
    if (odaId.present) {
      map['oda_id'] = Variable<String>(odaId.value);
    }
    if (dosyaAdi.present) {
      map['dosya_adi'] = Variable<String>(dosyaAdi.value);
    }
    if (mimeTipi.present) {
      map['mime_tipi'] = Variable<String>(mimeTipi.value);
    }
    if (dosyaBoyutuBayt.present) {
      map['dosya_boyutu_bayt'] = Variable<int>(dosyaBoyutuBayt.value);
    }
    if (depolamaYolu.present) {
      map['depolama_yolu'] = Variable<String>(depolamaYolu.value);
    }
    if (yerelOnbellekYolu.present) {
      map['yerel_onbellek_yolu'] = Variable<String>(yerelOnbellekYolu.value);
    }
    if (tusYuklemeUrl.present) {
      map['tus_yukleme_url'] = Variable<String>(tusYuklemeUrl.value);
    }
    if (yuklemeYuzdesi.present) {
      map['yukleme_yuzdesi'] = Variable<double>(yuklemeYuzdesi.value);
    }
    if (etiketlerJson.present) {
      map['etiketler_json'] = Variable<String>(etiketlerJson.value);
    }
    if (kasadaYildizliMi.present) {
      map['kasada_yildizli_mi'] = Variable<bool>(kasadaYildizliMi.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YerelEklerCompanion(')
          ..write('id: $id, ')
          ..write('istemciMesajId: $istemciMesajId, ')
          ..write('odaId: $odaId, ')
          ..write('dosyaAdi: $dosyaAdi, ')
          ..write('mimeTipi: $mimeTipi, ')
          ..write('dosyaBoyutuBayt: $dosyaBoyutuBayt, ')
          ..write('depolamaYolu: $depolamaYolu, ')
          ..write('yerelOnbellekYolu: $yerelOnbellekYolu, ')
          ..write('tusYuklemeUrl: $tusYuklemeUrl, ')
          ..write('yuklemeYuzdesi: $yuklemeYuzdesi, ')
          ..write('etiketlerJson: $etiketlerJson, ')
          ..write('kasadaYildizliMi: $kasadaYildizliMi, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BekleyenKuyrukTable extends BekleyenKuyruk
    with TableInfo<$BekleyenKuyrukTable, BekleyenKuyrukData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BekleyenKuyrukTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _varlikKimligiMeta = const VerificationMeta(
    'varlikKimligi',
  );
  @override
  late final GeneratedColumn<String> varlikKimligi = GeneratedColumn<String>(
    'varlik_kimligi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _varlikTuruMeta = const VerificationMeta(
    'varlikTuru',
  );
  @override
  late final GeneratedColumn<String> varlikTuru = GeneratedColumn<String>(
    'varlik_turu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _islemMeta = const VerificationMeta('islem');
  @override
  late final GeneratedColumn<String> islem = GeneratedColumn<String>(
    'islem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yukJsonMeta = const VerificationMeta(
    'yukJson',
  );
  @override
  late final GeneratedColumn<String> yukJson = GeneratedColumn<String>(
    'yuk_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _denemeSayisiMeta = const VerificationMeta(
    'denemeSayisi',
  );
  @override
  late final GeneratedColumn<int> denemeSayisi = GeneratedColumn<int>(
    'deneme_sayisi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sonrakiDenemeZamaniMeta =
      const VerificationMeta('sonrakiDenemeZamani');
  @override
  late final GeneratedColumn<DateTime> sonrakiDenemeZamani =
      GeneratedColumn<DateTime>(
        'sonraki_deneme_zamani',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _olusturulmaZamaniMeta = const VerificationMeta(
    'olusturulmaZamani',
  );
  @override
  late final GeneratedColumn<DateTime> olusturulmaZamani =
      GeneratedColumn<DateTime>(
        'olusturulma_zamani',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    varlikKimligi,
    varlikTuru,
    islem,
    yukJson,
    denemeSayisi,
    sonrakiDenemeZamani,
    olusturulmaZamani,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bekleyen_kuyruk';
  @override
  VerificationContext validateIntegrity(
    Insertable<BekleyenKuyrukData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('varlik_kimligi')) {
      context.handle(
        _varlikKimligiMeta,
        varlikKimligi.isAcceptableOrUnknown(
          data['varlik_kimligi']!,
          _varlikKimligiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_varlikKimligiMeta);
    }
    if (data.containsKey('varlik_turu')) {
      context.handle(
        _varlikTuruMeta,
        varlikTuru.isAcceptableOrUnknown(data['varlik_turu']!, _varlikTuruMeta),
      );
    } else if (isInserting) {
      context.missing(_varlikTuruMeta);
    }
    if (data.containsKey('islem')) {
      context.handle(
        _islemMeta,
        islem.isAcceptableOrUnknown(data['islem']!, _islemMeta),
      );
    } else if (isInserting) {
      context.missing(_islemMeta);
    }
    if (data.containsKey('yuk_json')) {
      context.handle(
        _yukJsonMeta,
        yukJson.isAcceptableOrUnknown(data['yuk_json']!, _yukJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_yukJsonMeta);
    }
    if (data.containsKey('deneme_sayisi')) {
      context.handle(
        _denemeSayisiMeta,
        denemeSayisi.isAcceptableOrUnknown(
          data['deneme_sayisi']!,
          _denemeSayisiMeta,
        ),
      );
    }
    if (data.containsKey('sonraki_deneme_zamani')) {
      context.handle(
        _sonrakiDenemeZamaniMeta,
        sonrakiDenemeZamani.isAcceptableOrUnknown(
          data['sonraki_deneme_zamani']!,
          _sonrakiDenemeZamaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sonrakiDenemeZamaniMeta);
    }
    if (data.containsKey('olusturulma_zamani')) {
      context.handle(
        _olusturulmaZamaniMeta,
        olusturulmaZamani.isAcceptableOrUnknown(
          data['olusturulma_zamani']!,
          _olusturulmaZamaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_olusturulmaZamaniMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BekleyenKuyrukData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BekleyenKuyrukData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      varlikKimligi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}varlik_kimligi'],
      )!,
      varlikTuru: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}varlik_turu'],
      )!,
      islem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}islem'],
      )!,
      yukJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}yuk_json'],
      )!,
      denemeSayisi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deneme_sayisi'],
      )!,
      sonrakiDenemeZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sonraki_deneme_zamani'],
      )!,
      olusturulmaZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}olusturulma_zamani'],
      )!,
    );
  }

  @override
  $BekleyenKuyrukTable createAlias(String alias) {
    return $BekleyenKuyrukTable(attachedDatabase, alias);
  }
}

class BekleyenKuyrukData extends DataClass
    implements Insertable<BekleyenKuyrukData> {
  /// Kuyruk kayıt kimliği (FIFO sıralama için artan tam sayı).
  final int id;

  /// İlişkili istemci mesaj/varlık kimliği.
  final String varlikKimligi;

  /// Varlık türü: `message`, `reaction`, `checklist`, `vote`.
  final String varlikTuru;

  /// İşlem: `UPSERT`, `UPDATE`, `DELETE`.
  final String islem;

  /// Sunucuya gönderilecek JSON yükü.
  final String yukJson;

  /// Başarısız deneme sayısı (maks. 5).
  final int denemeSayisi;

  /// Bir sonraki deneme zamanı (Exponential Backoff + Jitter).
  final DateTime sonrakiDenemeZamani;

  /// Kuyruğa eklenme zamanı.
  final DateTime olusturulmaZamani;
  const BekleyenKuyrukData({
    required this.id,
    required this.varlikKimligi,
    required this.varlikTuru,
    required this.islem,
    required this.yukJson,
    required this.denemeSayisi,
    required this.sonrakiDenemeZamani,
    required this.olusturulmaZamani,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['varlik_kimligi'] = Variable<String>(varlikKimligi);
    map['varlik_turu'] = Variable<String>(varlikTuru);
    map['islem'] = Variable<String>(islem);
    map['yuk_json'] = Variable<String>(yukJson);
    map['deneme_sayisi'] = Variable<int>(denemeSayisi);
    map['sonraki_deneme_zamani'] = Variable<DateTime>(sonrakiDenemeZamani);
    map['olusturulma_zamani'] = Variable<DateTime>(olusturulmaZamani);
    return map;
  }

  BekleyenKuyrukCompanion toCompanion(bool nullToAbsent) {
    return BekleyenKuyrukCompanion(
      id: Value(id),
      varlikKimligi: Value(varlikKimligi),
      varlikTuru: Value(varlikTuru),
      islem: Value(islem),
      yukJson: Value(yukJson),
      denemeSayisi: Value(denemeSayisi),
      sonrakiDenemeZamani: Value(sonrakiDenemeZamani),
      olusturulmaZamani: Value(olusturulmaZamani),
    );
  }

  factory BekleyenKuyrukData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BekleyenKuyrukData(
      id: serializer.fromJson<int>(json['id']),
      varlikKimligi: serializer.fromJson<String>(json['varlikKimligi']),
      varlikTuru: serializer.fromJson<String>(json['varlikTuru']),
      islem: serializer.fromJson<String>(json['islem']),
      yukJson: serializer.fromJson<String>(json['yukJson']),
      denemeSayisi: serializer.fromJson<int>(json['denemeSayisi']),
      sonrakiDenemeZamani: serializer.fromJson<DateTime>(
        json['sonrakiDenemeZamani'],
      ),
      olusturulmaZamani: serializer.fromJson<DateTime>(
        json['olusturulmaZamani'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'varlikKimligi': serializer.toJson<String>(varlikKimligi),
      'varlikTuru': serializer.toJson<String>(varlikTuru),
      'islem': serializer.toJson<String>(islem),
      'yukJson': serializer.toJson<String>(yukJson),
      'denemeSayisi': serializer.toJson<int>(denemeSayisi),
      'sonrakiDenemeZamani': serializer.toJson<DateTime>(sonrakiDenemeZamani),
      'olusturulmaZamani': serializer.toJson<DateTime>(olusturulmaZamani),
    };
  }

  BekleyenKuyrukData copyWith({
    int? id,
    String? varlikKimligi,
    String? varlikTuru,
    String? islem,
    String? yukJson,
    int? denemeSayisi,
    DateTime? sonrakiDenemeZamani,
    DateTime? olusturulmaZamani,
  }) => BekleyenKuyrukData(
    id: id ?? this.id,
    varlikKimligi: varlikKimligi ?? this.varlikKimligi,
    varlikTuru: varlikTuru ?? this.varlikTuru,
    islem: islem ?? this.islem,
    yukJson: yukJson ?? this.yukJson,
    denemeSayisi: denemeSayisi ?? this.denemeSayisi,
    sonrakiDenemeZamani: sonrakiDenemeZamani ?? this.sonrakiDenemeZamani,
    olusturulmaZamani: olusturulmaZamani ?? this.olusturulmaZamani,
  );
  BekleyenKuyrukData copyWithCompanion(BekleyenKuyrukCompanion data) {
    return BekleyenKuyrukData(
      id: data.id.present ? data.id.value : this.id,
      varlikKimligi: data.varlikKimligi.present
          ? data.varlikKimligi.value
          : this.varlikKimligi,
      varlikTuru: data.varlikTuru.present
          ? data.varlikTuru.value
          : this.varlikTuru,
      islem: data.islem.present ? data.islem.value : this.islem,
      yukJson: data.yukJson.present ? data.yukJson.value : this.yukJson,
      denemeSayisi: data.denemeSayisi.present
          ? data.denemeSayisi.value
          : this.denemeSayisi,
      sonrakiDenemeZamani: data.sonrakiDenemeZamani.present
          ? data.sonrakiDenemeZamani.value
          : this.sonrakiDenemeZamani,
      olusturulmaZamani: data.olusturulmaZamani.present
          ? data.olusturulmaZamani.value
          : this.olusturulmaZamani,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BekleyenKuyrukData(')
          ..write('id: $id, ')
          ..write('varlikKimligi: $varlikKimligi, ')
          ..write('varlikTuru: $varlikTuru, ')
          ..write('islem: $islem, ')
          ..write('yukJson: $yukJson, ')
          ..write('denemeSayisi: $denemeSayisi, ')
          ..write('sonrakiDenemeZamani: $sonrakiDenemeZamani, ')
          ..write('olusturulmaZamani: $olusturulmaZamani')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    varlikKimligi,
    varlikTuru,
    islem,
    yukJson,
    denemeSayisi,
    sonrakiDenemeZamani,
    olusturulmaZamani,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BekleyenKuyrukData &&
          other.id == this.id &&
          other.varlikKimligi == this.varlikKimligi &&
          other.varlikTuru == this.varlikTuru &&
          other.islem == this.islem &&
          other.yukJson == this.yukJson &&
          other.denemeSayisi == this.denemeSayisi &&
          other.sonrakiDenemeZamani == this.sonrakiDenemeZamani &&
          other.olusturulmaZamani == this.olusturulmaZamani);
}

class BekleyenKuyrukCompanion extends UpdateCompanion<BekleyenKuyrukData> {
  final Value<int> id;
  final Value<String> varlikKimligi;
  final Value<String> varlikTuru;
  final Value<String> islem;
  final Value<String> yukJson;
  final Value<int> denemeSayisi;
  final Value<DateTime> sonrakiDenemeZamani;
  final Value<DateTime> olusturulmaZamani;
  const BekleyenKuyrukCompanion({
    this.id = const Value.absent(),
    this.varlikKimligi = const Value.absent(),
    this.varlikTuru = const Value.absent(),
    this.islem = const Value.absent(),
    this.yukJson = const Value.absent(),
    this.denemeSayisi = const Value.absent(),
    this.sonrakiDenemeZamani = const Value.absent(),
    this.olusturulmaZamani = const Value.absent(),
  });
  BekleyenKuyrukCompanion.insert({
    this.id = const Value.absent(),
    required String varlikKimligi,
    required String varlikTuru,
    required String islem,
    required String yukJson,
    this.denemeSayisi = const Value.absent(),
    required DateTime sonrakiDenemeZamani,
    required DateTime olusturulmaZamani,
  }) : varlikKimligi = Value(varlikKimligi),
       varlikTuru = Value(varlikTuru),
       islem = Value(islem),
       yukJson = Value(yukJson),
       sonrakiDenemeZamani = Value(sonrakiDenemeZamani),
       olusturulmaZamani = Value(olusturulmaZamani);
  static Insertable<BekleyenKuyrukData> custom({
    Expression<int>? id,
    Expression<String>? varlikKimligi,
    Expression<String>? varlikTuru,
    Expression<String>? islem,
    Expression<String>? yukJson,
    Expression<int>? denemeSayisi,
    Expression<DateTime>? sonrakiDenemeZamani,
    Expression<DateTime>? olusturulmaZamani,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (varlikKimligi != null) 'varlik_kimligi': varlikKimligi,
      if (varlikTuru != null) 'varlik_turu': varlikTuru,
      if (islem != null) 'islem': islem,
      if (yukJson != null) 'yuk_json': yukJson,
      if (denemeSayisi != null) 'deneme_sayisi': denemeSayisi,
      if (sonrakiDenemeZamani != null)
        'sonraki_deneme_zamani': sonrakiDenemeZamani,
      if (olusturulmaZamani != null) 'olusturulma_zamani': olusturulmaZamani,
    });
  }

  BekleyenKuyrukCompanion copyWith({
    Value<int>? id,
    Value<String>? varlikKimligi,
    Value<String>? varlikTuru,
    Value<String>? islem,
    Value<String>? yukJson,
    Value<int>? denemeSayisi,
    Value<DateTime>? sonrakiDenemeZamani,
    Value<DateTime>? olusturulmaZamani,
  }) {
    return BekleyenKuyrukCompanion(
      id: id ?? this.id,
      varlikKimligi: varlikKimligi ?? this.varlikKimligi,
      varlikTuru: varlikTuru ?? this.varlikTuru,
      islem: islem ?? this.islem,
      yukJson: yukJson ?? this.yukJson,
      denemeSayisi: denemeSayisi ?? this.denemeSayisi,
      sonrakiDenemeZamani: sonrakiDenemeZamani ?? this.sonrakiDenemeZamani,
      olusturulmaZamani: olusturulmaZamani ?? this.olusturulmaZamani,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (varlikKimligi.present) {
      map['varlik_kimligi'] = Variable<String>(varlikKimligi.value);
    }
    if (varlikTuru.present) {
      map['varlik_turu'] = Variable<String>(varlikTuru.value);
    }
    if (islem.present) {
      map['islem'] = Variable<String>(islem.value);
    }
    if (yukJson.present) {
      map['yuk_json'] = Variable<String>(yukJson.value);
    }
    if (denemeSayisi.present) {
      map['deneme_sayisi'] = Variable<int>(denemeSayisi.value);
    }
    if (sonrakiDenemeZamani.present) {
      map['sonraki_deneme_zamani'] = Variable<DateTime>(
        sonrakiDenemeZamani.value,
      );
    }
    if (olusturulmaZamani.present) {
      map['olusturulma_zamani'] = Variable<DateTime>(olusturulmaZamani.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BekleyenKuyrukCompanion(')
          ..write('id: $id, ')
          ..write('varlikKimligi: $varlikKimligi, ')
          ..write('varlikTuru: $varlikTuru, ')
          ..write('islem: $islem, ')
          ..write('yukJson: $yukJson, ')
          ..write('denemeSayisi: $denemeSayisi, ')
          ..write('sonrakiDenemeZamani: $sonrakiDenemeZamani, ')
          ..write('olusturulmaZamani: $olusturulmaZamani')
          ..write(')'))
        .toString();
  }
}

class $SenkronImlecleriTable extends SenkronImlecleri
    with TableInfo<$SenkronImlecleriTable, SenkronImlecleriData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SenkronImlecleriTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kapsamAnahtariMeta = const VerificationMeta(
    'kapsamAnahtari',
  );
  @override
  late final GeneratedColumn<String> kapsamAnahtari = GeneratedColumn<String>(
    'kapsam_anahtari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sonSenkronZamaniMeta = const VerificationMeta(
    'sonSenkronZamani',
  );
  @override
  late final GeneratedColumn<DateTime> sonSenkronZamani =
      GeneratedColumn<DateTime>(
        'son_senkron_zamani',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [kapsamAnahtari, sonSenkronZamani];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'senkron_imlecleri';
  @override
  VerificationContext validateIntegrity(
    Insertable<SenkronImlecleriData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kapsam_anahtari')) {
      context.handle(
        _kapsamAnahtariMeta,
        kapsamAnahtari.isAcceptableOrUnknown(
          data['kapsam_anahtari']!,
          _kapsamAnahtariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kapsamAnahtariMeta);
    }
    if (data.containsKey('son_senkron_zamani')) {
      context.handle(
        _sonSenkronZamaniMeta,
        sonSenkronZamani.isAcceptableOrUnknown(
          data['son_senkron_zamani']!,
          _sonSenkronZamaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sonSenkronZamaniMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kapsamAnahtari};
  @override
  SenkronImlecleriData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SenkronImlecleriData(
      kapsamAnahtari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kapsam_anahtari'],
      )!,
      sonSenkronZamani: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}son_senkron_zamani'],
      )!,
    );
  }

  @override
  $SenkronImlecleriTable createAlias(String alias) {
    return $SenkronImlecleriTable(attachedDatabase, alias);
  }
}

class SenkronImlecleriData extends DataClass
    implements Insertable<SenkronImlecleriData> {
  /// Kapsam anahtarı (ör. `rooms_list`, `room:<id>`).
  final String kapsamAnahtari;

  /// Son başarılı senkronizasyon zaman damgası.
  final DateTime sonSenkronZamani;
  const SenkronImlecleriData({
    required this.kapsamAnahtari,
    required this.sonSenkronZamani,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kapsam_anahtari'] = Variable<String>(kapsamAnahtari);
    map['son_senkron_zamani'] = Variable<DateTime>(sonSenkronZamani);
    return map;
  }

  SenkronImlecleriCompanion toCompanion(bool nullToAbsent) {
    return SenkronImlecleriCompanion(
      kapsamAnahtari: Value(kapsamAnahtari),
      sonSenkronZamani: Value(sonSenkronZamani),
    );
  }

  factory SenkronImlecleriData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SenkronImlecleriData(
      kapsamAnahtari: serializer.fromJson<String>(json['kapsamAnahtari']),
      sonSenkronZamani: serializer.fromJson<DateTime>(json['sonSenkronZamani']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kapsamAnahtari': serializer.toJson<String>(kapsamAnahtari),
      'sonSenkronZamani': serializer.toJson<DateTime>(sonSenkronZamani),
    };
  }

  SenkronImlecleriData copyWith({
    String? kapsamAnahtari,
    DateTime? sonSenkronZamani,
  }) => SenkronImlecleriData(
    kapsamAnahtari: kapsamAnahtari ?? this.kapsamAnahtari,
    sonSenkronZamani: sonSenkronZamani ?? this.sonSenkronZamani,
  );
  SenkronImlecleriData copyWithCompanion(SenkronImlecleriCompanion data) {
    return SenkronImlecleriData(
      kapsamAnahtari: data.kapsamAnahtari.present
          ? data.kapsamAnahtari.value
          : this.kapsamAnahtari,
      sonSenkronZamani: data.sonSenkronZamani.present
          ? data.sonSenkronZamani.value
          : this.sonSenkronZamani,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SenkronImlecleriData(')
          ..write('kapsamAnahtari: $kapsamAnahtari, ')
          ..write('sonSenkronZamani: $sonSenkronZamani')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kapsamAnahtari, sonSenkronZamani);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SenkronImlecleriData &&
          other.kapsamAnahtari == this.kapsamAnahtari &&
          other.sonSenkronZamani == this.sonSenkronZamani);
}

class SenkronImlecleriCompanion extends UpdateCompanion<SenkronImlecleriData> {
  final Value<String> kapsamAnahtari;
  final Value<DateTime> sonSenkronZamani;
  final Value<int> rowid;
  const SenkronImlecleriCompanion({
    this.kapsamAnahtari = const Value.absent(),
    this.sonSenkronZamani = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SenkronImlecleriCompanion.insert({
    required String kapsamAnahtari,
    required DateTime sonSenkronZamani,
    this.rowid = const Value.absent(),
  }) : kapsamAnahtari = Value(kapsamAnahtari),
       sonSenkronZamani = Value(sonSenkronZamani);
  static Insertable<SenkronImlecleriData> custom({
    Expression<String>? kapsamAnahtari,
    Expression<DateTime>? sonSenkronZamani,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kapsamAnahtari != null) 'kapsam_anahtari': kapsamAnahtari,
      if (sonSenkronZamani != null) 'son_senkron_zamani': sonSenkronZamani,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SenkronImlecleriCompanion copyWith({
    Value<String>? kapsamAnahtari,
    Value<DateTime>? sonSenkronZamani,
    Value<int>? rowid,
  }) {
    return SenkronImlecleriCompanion(
      kapsamAnahtari: kapsamAnahtari ?? this.kapsamAnahtari,
      sonSenkronZamani: sonSenkronZamani ?? this.sonSenkronZamani,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kapsamAnahtari.present) {
      map['kapsam_anahtari'] = Variable<String>(kapsamAnahtari.value);
    }
    if (sonSenkronZamani.present) {
      map['son_senkron_zamani'] = Variable<DateTime>(sonSenkronZamani.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SenkronImlecleriCompanion(')
          ..write('kapsamAnahtari: $kapsamAnahtari, ')
          ..write('sonSenkronZamani: $sonSenkronZamani, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$UygulamaVeritabani extends GeneratedDatabase {
  _$UygulamaVeritabani(QueryExecutor e) : super(e);
  $UygulamaVeritabaniManager get managers => $UygulamaVeritabaniManager(this);
  late final $YerelOdalarTable yerelOdalar = $YerelOdalarTable(this);
  late final $YerelOdaUyeleriTable yerelOdaUyeleri = $YerelOdaUyeleriTable(
    this,
  );
  late final $YerelMesajlarTable yerelMesajlar = $YerelMesajlarTable(this);
  late final $YerelEklerTable yerelEkler = $YerelEklerTable(this);
  late final $BekleyenKuyrukTable bekleyenKuyruk = $BekleyenKuyrukTable(this);
  late final $SenkronImlecleriTable senkronImlecleri = $SenkronImlecleriTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    yerelOdalar,
    yerelOdaUyeleri,
    yerelMesajlar,
    yerelEkler,
    bekleyenKuyruk,
    senkronImlecleri,
  ];
}

typedef $$YerelOdalarTableCreateCompanionBuilder =
    YerelOdalarCompanion Function({
      required String id,
      required String tur,
      Value<String?> ad,
      Value<String> aciklama,
      Value<String?> avatarYolu,
      Value<String?> davetKodu,
      Value<bool> duyuruModuMu,
      Value<String?> ortakArkaPlanUrl,
      Value<int> seriSayaci,
      Value<int> xpPuani,
      Value<int> seviye,
      Value<bool> sabitliMi,
      Value<bool> arsivliMi,
      Value<bool?> medyaGorunurluguEzmesi,
      Value<int> okunmamisSayisi,
      Value<String?> sonMesajOnizleme,
      required DateTime guncellenmeZamani,
      Value<int> rowid,
    });
typedef $$YerelOdalarTableUpdateCompanionBuilder =
    YerelOdalarCompanion Function({
      Value<String> id,
      Value<String> tur,
      Value<String?> ad,
      Value<String> aciklama,
      Value<String?> avatarYolu,
      Value<String?> davetKodu,
      Value<bool> duyuruModuMu,
      Value<String?> ortakArkaPlanUrl,
      Value<int> seriSayaci,
      Value<int> xpPuani,
      Value<int> seviye,
      Value<bool> sabitliMi,
      Value<bool> arsivliMi,
      Value<bool?> medyaGorunurluguEzmesi,
      Value<int> okunmamisSayisi,
      Value<String?> sonMesajOnizleme,
      Value<DateTime> guncellenmeZamani,
      Value<int> rowid,
    });

class $$YerelOdalarTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdalarTable> {
  $$YerelOdalarTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tur => $composableBuilder(
    column: $table.tur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ad => $composableBuilder(
    column: $table.ad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aciklama => $composableBuilder(
    column: $table.aciklama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarYolu => $composableBuilder(
    column: $table.avatarYolu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get davetKodu => $composableBuilder(
    column: $table.davetKodu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get duyuruModuMu => $composableBuilder(
    column: $table.duyuruModuMu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ortakArkaPlanUrl => $composableBuilder(
    column: $table.ortakArkaPlanUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seriSayaci => $composableBuilder(
    column: $table.seriSayaci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xpPuani => $composableBuilder(
    column: $table.xpPuani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seviye => $composableBuilder(
    column: $table.seviye,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sabitliMi => $composableBuilder(
    column: $table.sabitliMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get arsivliMi => $composableBuilder(
    column: $table.arsivliMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get medyaGorunurluguEzmesi => $composableBuilder(
    column: $table.medyaGorunurluguEzmesi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get okunmamisSayisi => $composableBuilder(
    column: $table.okunmamisSayisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sonMesajOnizleme => $composableBuilder(
    column: $table.sonMesajOnizleme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get guncellenmeZamani => $composableBuilder(
    column: $table.guncellenmeZamani,
    builder: (column) => ColumnFilters(column),
  );
}

class $$YerelOdalarTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdalarTable> {
  $$YerelOdalarTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tur => $composableBuilder(
    column: $table.tur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ad => $composableBuilder(
    column: $table.ad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aciklama => $composableBuilder(
    column: $table.aciklama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarYolu => $composableBuilder(
    column: $table.avatarYolu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get davetKodu => $composableBuilder(
    column: $table.davetKodu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get duyuruModuMu => $composableBuilder(
    column: $table.duyuruModuMu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ortakArkaPlanUrl => $composableBuilder(
    column: $table.ortakArkaPlanUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seriSayaci => $composableBuilder(
    column: $table.seriSayaci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xpPuani => $composableBuilder(
    column: $table.xpPuani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seviye => $composableBuilder(
    column: $table.seviye,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sabitliMi => $composableBuilder(
    column: $table.sabitliMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get arsivliMi => $composableBuilder(
    column: $table.arsivliMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get medyaGorunurluguEzmesi => $composableBuilder(
    column: $table.medyaGorunurluguEzmesi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get okunmamisSayisi => $composableBuilder(
    column: $table.okunmamisSayisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sonMesajOnizleme => $composableBuilder(
    column: $table.sonMesajOnizleme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get guncellenmeZamani => $composableBuilder(
    column: $table.guncellenmeZamani,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$YerelOdalarTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdalarTable> {
  $$YerelOdalarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tur =>
      $composableBuilder(column: $table.tur, builder: (column) => column);

  GeneratedColumn<String> get ad =>
      $composableBuilder(column: $table.ad, builder: (column) => column);

  GeneratedColumn<String> get aciklama =>
      $composableBuilder(column: $table.aciklama, builder: (column) => column);

  GeneratedColumn<String> get avatarYolu => $composableBuilder(
    column: $table.avatarYolu,
    builder: (column) => column,
  );

  GeneratedColumn<String> get davetKodu =>
      $composableBuilder(column: $table.davetKodu, builder: (column) => column);

  GeneratedColumn<bool> get duyuruModuMu => $composableBuilder(
    column: $table.duyuruModuMu,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ortakArkaPlanUrl => $composableBuilder(
    column: $table.ortakArkaPlanUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seriSayaci => $composableBuilder(
    column: $table.seriSayaci,
    builder: (column) => column,
  );

  GeneratedColumn<int> get xpPuani =>
      $composableBuilder(column: $table.xpPuani, builder: (column) => column);

  GeneratedColumn<int> get seviye =>
      $composableBuilder(column: $table.seviye, builder: (column) => column);

  GeneratedColumn<bool> get sabitliMi =>
      $composableBuilder(column: $table.sabitliMi, builder: (column) => column);

  GeneratedColumn<bool> get arsivliMi =>
      $composableBuilder(column: $table.arsivliMi, builder: (column) => column);

  GeneratedColumn<bool> get medyaGorunurluguEzmesi => $composableBuilder(
    column: $table.medyaGorunurluguEzmesi,
    builder: (column) => column,
  );

  GeneratedColumn<int> get okunmamisSayisi => $composableBuilder(
    column: $table.okunmamisSayisi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sonMesajOnizleme => $composableBuilder(
    column: $table.sonMesajOnizleme,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get guncellenmeZamani => $composableBuilder(
    column: $table.guncellenmeZamani,
    builder: (column) => column,
  );
}

class $$YerelOdalarTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $YerelOdalarTable,
          YerelOdalarData,
          $$YerelOdalarTableFilterComposer,
          $$YerelOdalarTableOrderingComposer,
          $$YerelOdalarTableAnnotationComposer,
          $$YerelOdalarTableCreateCompanionBuilder,
          $$YerelOdalarTableUpdateCompanionBuilder,
          (
            YerelOdalarData,
            BaseReferences<
              _$UygulamaVeritabani,
              $YerelOdalarTable,
              YerelOdalarData
            >,
          ),
          YerelOdalarData,
          PrefetchHooks Function()
        > {
  $$YerelOdalarTableTableManager(
    _$UygulamaVeritabani db,
    $YerelOdalarTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YerelOdalarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YerelOdalarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YerelOdalarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tur = const Value.absent(),
                Value<String?> ad = const Value.absent(),
                Value<String> aciklama = const Value.absent(),
                Value<String?> avatarYolu = const Value.absent(),
                Value<String?> davetKodu = const Value.absent(),
                Value<bool> duyuruModuMu = const Value.absent(),
                Value<String?> ortakArkaPlanUrl = const Value.absent(),
                Value<int> seriSayaci = const Value.absent(),
                Value<int> xpPuani = const Value.absent(),
                Value<int> seviye = const Value.absent(),
                Value<bool> sabitliMi = const Value.absent(),
                Value<bool> arsivliMi = const Value.absent(),
                Value<bool?> medyaGorunurluguEzmesi = const Value.absent(),
                Value<int> okunmamisSayisi = const Value.absent(),
                Value<String?> sonMesajOnizleme = const Value.absent(),
                Value<DateTime> guncellenmeZamani = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelOdalarCompanion(
                id: id,
                tur: tur,
                ad: ad,
                aciklama: aciklama,
                avatarYolu: avatarYolu,
                davetKodu: davetKodu,
                duyuruModuMu: duyuruModuMu,
                ortakArkaPlanUrl: ortakArkaPlanUrl,
                seriSayaci: seriSayaci,
                xpPuani: xpPuani,
                seviye: seviye,
                sabitliMi: sabitliMi,
                arsivliMi: arsivliMi,
                medyaGorunurluguEzmesi: medyaGorunurluguEzmesi,
                okunmamisSayisi: okunmamisSayisi,
                sonMesajOnizleme: sonMesajOnizleme,
                guncellenmeZamani: guncellenmeZamani,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tur,
                Value<String?> ad = const Value.absent(),
                Value<String> aciklama = const Value.absent(),
                Value<String?> avatarYolu = const Value.absent(),
                Value<String?> davetKodu = const Value.absent(),
                Value<bool> duyuruModuMu = const Value.absent(),
                Value<String?> ortakArkaPlanUrl = const Value.absent(),
                Value<int> seriSayaci = const Value.absent(),
                Value<int> xpPuani = const Value.absent(),
                Value<int> seviye = const Value.absent(),
                Value<bool> sabitliMi = const Value.absent(),
                Value<bool> arsivliMi = const Value.absent(),
                Value<bool?> medyaGorunurluguEzmesi = const Value.absent(),
                Value<int> okunmamisSayisi = const Value.absent(),
                Value<String?> sonMesajOnizleme = const Value.absent(),
                required DateTime guncellenmeZamani,
                Value<int> rowid = const Value.absent(),
              }) => YerelOdalarCompanion.insert(
                id: id,
                tur: tur,
                ad: ad,
                aciklama: aciklama,
                avatarYolu: avatarYolu,
                davetKodu: davetKodu,
                duyuruModuMu: duyuruModuMu,
                ortakArkaPlanUrl: ortakArkaPlanUrl,
                seriSayaci: seriSayaci,
                xpPuani: xpPuani,
                seviye: seviye,
                sabitliMi: sabitliMi,
                arsivliMi: arsivliMi,
                medyaGorunurluguEzmesi: medyaGorunurluguEzmesi,
                okunmamisSayisi: okunmamisSayisi,
                sonMesajOnizleme: sonMesajOnizleme,
                guncellenmeZamani: guncellenmeZamani,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$YerelOdalarTable, YerelOdalarData>(table),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $YerelOdalarTable,
                    YerelOdalarData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$YerelOdalarTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $YerelOdalarTable,
      YerelOdalarData,
      $$YerelOdalarTableFilterComposer,
      $$YerelOdalarTableOrderingComposer,
      $$YerelOdalarTableAnnotationComposer,
      $$YerelOdalarTableCreateCompanionBuilder,
      $$YerelOdalarTableUpdateCompanionBuilder,
      (
        YerelOdalarData,
        BaseReferences<
          _$UygulamaVeritabani,
          $YerelOdalarTable,
          YerelOdalarData
        >,
      ),
      YerelOdalarData,
      PrefetchHooks Function()
    >;
typedef $$YerelOdaUyeleriTableCreateCompanionBuilder =
    YerelOdaUyeleriCompanion Function({
      required String odaId,
      required String kullaniciId,
      Value<String> rol,
      required String gorunenAd,
      required String kullaniciAdi,
      Value<String?> kisiEtiketiMetin,
      Value<String?> kisiEtiketiRenk,
      Value<String?> odaDurumMetni,
      Value<DateTime?> odaDurumBitis,
      Value<int> rowid,
    });
typedef $$YerelOdaUyeleriTableUpdateCompanionBuilder =
    YerelOdaUyeleriCompanion Function({
      Value<String> odaId,
      Value<String> kullaniciId,
      Value<String> rol,
      Value<String> gorunenAd,
      Value<String> kullaniciAdi,
      Value<String?> kisiEtiketiMetin,
      Value<String?> kisiEtiketiRenk,
      Value<String?> odaDurumMetni,
      Value<DateTime?> odaDurumBitis,
      Value<int> rowid,
    });

class $$YerelOdaUyeleriTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdaUyeleriTable> {
  $$YerelOdaUyeleriTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kullaniciId => $composableBuilder(
    column: $table.kullaniciId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gorunenAd => $composableBuilder(
    column: $table.gorunenAd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kullaniciAdi => $composableBuilder(
    column: $table.kullaniciAdi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kisiEtiketiMetin => $composableBuilder(
    column: $table.kisiEtiketiMetin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kisiEtiketiRenk => $composableBuilder(
    column: $table.kisiEtiketiRenk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get odaDurumMetni => $composableBuilder(
    column: $table.odaDurumMetni,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get odaDurumBitis => $composableBuilder(
    column: $table.odaDurumBitis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$YerelOdaUyeleriTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdaUyeleriTable> {
  $$YerelOdaUyeleriTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kullaniciId => $composableBuilder(
    column: $table.kullaniciId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gorunenAd => $composableBuilder(
    column: $table.gorunenAd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kullaniciAdi => $composableBuilder(
    column: $table.kullaniciAdi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kisiEtiketiMetin => $composableBuilder(
    column: $table.kisiEtiketiMetin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kisiEtiketiRenk => $composableBuilder(
    column: $table.kisiEtiketiRenk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get odaDurumMetni => $composableBuilder(
    column: $table.odaDurumMetni,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get odaDurumBitis => $composableBuilder(
    column: $table.odaDurumBitis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$YerelOdaUyeleriTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $YerelOdaUyeleriTable> {
  $$YerelOdaUyeleriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get odaId =>
      $composableBuilder(column: $table.odaId, builder: (column) => column);

  GeneratedColumn<String> get kullaniciId => $composableBuilder(
    column: $table.kullaniciId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rol =>
      $composableBuilder(column: $table.rol, builder: (column) => column);

  GeneratedColumn<String> get gorunenAd =>
      $composableBuilder(column: $table.gorunenAd, builder: (column) => column);

  GeneratedColumn<String> get kullaniciAdi => $composableBuilder(
    column: $table.kullaniciAdi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kisiEtiketiMetin => $composableBuilder(
    column: $table.kisiEtiketiMetin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kisiEtiketiRenk => $composableBuilder(
    column: $table.kisiEtiketiRenk,
    builder: (column) => column,
  );

  GeneratedColumn<String> get odaDurumMetni => $composableBuilder(
    column: $table.odaDurumMetni,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get odaDurumBitis => $composableBuilder(
    column: $table.odaDurumBitis,
    builder: (column) => column,
  );
}

class $$YerelOdaUyeleriTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $YerelOdaUyeleriTable,
          YerelOdaUyeleriData,
          $$YerelOdaUyeleriTableFilterComposer,
          $$YerelOdaUyeleriTableOrderingComposer,
          $$YerelOdaUyeleriTableAnnotationComposer,
          $$YerelOdaUyeleriTableCreateCompanionBuilder,
          $$YerelOdaUyeleriTableUpdateCompanionBuilder,
          (
            YerelOdaUyeleriData,
            BaseReferences<
              _$UygulamaVeritabani,
              $YerelOdaUyeleriTable,
              YerelOdaUyeleriData
            >,
          ),
          YerelOdaUyeleriData,
          PrefetchHooks Function()
        > {
  $$YerelOdaUyeleriTableTableManager(
    _$UygulamaVeritabani db,
    $YerelOdaUyeleriTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YerelOdaUyeleriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YerelOdaUyeleriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YerelOdaUyeleriTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> odaId = const Value.absent(),
                Value<String> kullaniciId = const Value.absent(),
                Value<String> rol = const Value.absent(),
                Value<String> gorunenAd = const Value.absent(),
                Value<String> kullaniciAdi = const Value.absent(),
                Value<String?> kisiEtiketiMetin = const Value.absent(),
                Value<String?> kisiEtiketiRenk = const Value.absent(),
                Value<String?> odaDurumMetni = const Value.absent(),
                Value<DateTime?> odaDurumBitis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelOdaUyeleriCompanion(
                odaId: odaId,
                kullaniciId: kullaniciId,
                rol: rol,
                gorunenAd: gorunenAd,
                kullaniciAdi: kullaniciAdi,
                kisiEtiketiMetin: kisiEtiketiMetin,
                kisiEtiketiRenk: kisiEtiketiRenk,
                odaDurumMetni: odaDurumMetni,
                odaDurumBitis: odaDurumBitis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String odaId,
                required String kullaniciId,
                Value<String> rol = const Value.absent(),
                required String gorunenAd,
                required String kullaniciAdi,
                Value<String?> kisiEtiketiMetin = const Value.absent(),
                Value<String?> kisiEtiketiRenk = const Value.absent(),
                Value<String?> odaDurumMetni = const Value.absent(),
                Value<DateTime?> odaDurumBitis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelOdaUyeleriCompanion.insert(
                odaId: odaId,
                kullaniciId: kullaniciId,
                rol: rol,
                gorunenAd: gorunenAd,
                kullaniciAdi: kullaniciAdi,
                kisiEtiketiMetin: kisiEtiketiMetin,
                kisiEtiketiRenk: kisiEtiketiRenk,
                odaDurumMetni: odaDurumMetni,
                odaDurumBitis: odaDurumBitis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$YerelOdaUyeleriTable, YerelOdaUyeleriData>(
                    table,
                  ),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $YerelOdaUyeleriTable,
                    YerelOdaUyeleriData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$YerelOdaUyeleriTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $YerelOdaUyeleriTable,
      YerelOdaUyeleriData,
      $$YerelOdaUyeleriTableFilterComposer,
      $$YerelOdaUyeleriTableOrderingComposer,
      $$YerelOdaUyeleriTableAnnotationComposer,
      $$YerelOdaUyeleriTableCreateCompanionBuilder,
      $$YerelOdaUyeleriTableUpdateCompanionBuilder,
      (
        YerelOdaUyeleriData,
        BaseReferences<
          _$UygulamaVeritabani,
          $YerelOdaUyeleriTable,
          YerelOdaUyeleriData
        >,
      ),
      YerelOdaUyeleriData,
      PrefetchHooks Function()
    >;
typedef $$YerelMesajlarTableCreateCompanionBuilder =
    YerelMesajlarCompanion Function({
      required String istemciMesajId,
      Value<String?> sunucuId,
      required String odaId,
      required String gonderenId,
      Value<String> tur,
      Value<String?> icerik,
      Value<String?> yanitlananId,
      Value<String?> altTartismaKokId,
      Value<String> efekt,
      Value<bool> spoilerMi,
      Value<bool> tekSeferlikMi,
      Value<bool> sessizMi,
      Value<bool> sabitliMi,
      Value<String> ustveriJson,
      Value<String> senkronDurumu,
      Value<String?> hataMesaji,
      Value<DateTime?> duzenlenmeZamani,
      Value<DateTime?> silinmeZamani,
      required DateTime olusturulmaZamani,
      Value<int> rowid,
    });
typedef $$YerelMesajlarTableUpdateCompanionBuilder =
    YerelMesajlarCompanion Function({
      Value<String> istemciMesajId,
      Value<String?> sunucuId,
      Value<String> odaId,
      Value<String> gonderenId,
      Value<String> tur,
      Value<String?> icerik,
      Value<String?> yanitlananId,
      Value<String?> altTartismaKokId,
      Value<String> efekt,
      Value<bool> spoilerMi,
      Value<bool> tekSeferlikMi,
      Value<bool> sessizMi,
      Value<bool> sabitliMi,
      Value<String> ustveriJson,
      Value<String> senkronDurumu,
      Value<String?> hataMesaji,
      Value<DateTime?> duzenlenmeZamani,
      Value<DateTime?> silinmeZamani,
      Value<DateTime> olusturulmaZamani,
      Value<int> rowid,
    });

class $$YerelMesajlarTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $YerelMesajlarTable> {
  $$YerelMesajlarTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sunucuId => $composableBuilder(
    column: $table.sunucuId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gonderenId => $composableBuilder(
    column: $table.gonderenId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tur => $composableBuilder(
    column: $table.tur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icerik => $composableBuilder(
    column: $table.icerik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yanitlananId => $composableBuilder(
    column: $table.yanitlananId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get altTartismaKokId => $composableBuilder(
    column: $table.altTartismaKokId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get efekt => $composableBuilder(
    column: $table.efekt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get spoilerMi => $composableBuilder(
    column: $table.spoilerMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tekSeferlikMi => $composableBuilder(
    column: $table.tekSeferlikMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sessizMi => $composableBuilder(
    column: $table.sessizMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sabitliMi => $composableBuilder(
    column: $table.sabitliMi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ustveriJson => $composableBuilder(
    column: $table.ustveriJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senkronDurumu => $composableBuilder(
    column: $table.senkronDurumu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hataMesaji => $composableBuilder(
    column: $table.hataMesaji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get duzenlenmeZamani => $composableBuilder(
    column: $table.duzenlenmeZamani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get silinmeZamani => $composableBuilder(
    column: $table.silinmeZamani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => ColumnFilters(column),
  );
}

class $$YerelMesajlarTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $YerelMesajlarTable> {
  $$YerelMesajlarTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sunucuId => $composableBuilder(
    column: $table.sunucuId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gonderenId => $composableBuilder(
    column: $table.gonderenId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tur => $composableBuilder(
    column: $table.tur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icerik => $composableBuilder(
    column: $table.icerik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yanitlananId => $composableBuilder(
    column: $table.yanitlananId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get altTartismaKokId => $composableBuilder(
    column: $table.altTartismaKokId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get efekt => $composableBuilder(
    column: $table.efekt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get spoilerMi => $composableBuilder(
    column: $table.spoilerMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tekSeferlikMi => $composableBuilder(
    column: $table.tekSeferlikMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sessizMi => $composableBuilder(
    column: $table.sessizMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sabitliMi => $composableBuilder(
    column: $table.sabitliMi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ustveriJson => $composableBuilder(
    column: $table.ustveriJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senkronDurumu => $composableBuilder(
    column: $table.senkronDurumu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hataMesaji => $composableBuilder(
    column: $table.hataMesaji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get duzenlenmeZamani => $composableBuilder(
    column: $table.duzenlenmeZamani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get silinmeZamani => $composableBuilder(
    column: $table.silinmeZamani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$YerelMesajlarTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $YerelMesajlarTable> {
  $$YerelMesajlarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sunucuId =>
      $composableBuilder(column: $table.sunucuId, builder: (column) => column);

  GeneratedColumn<String> get odaId =>
      $composableBuilder(column: $table.odaId, builder: (column) => column);

  GeneratedColumn<String> get gonderenId => $composableBuilder(
    column: $table.gonderenId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tur =>
      $composableBuilder(column: $table.tur, builder: (column) => column);

  GeneratedColumn<String> get icerik =>
      $composableBuilder(column: $table.icerik, builder: (column) => column);

  GeneratedColumn<String> get yanitlananId => $composableBuilder(
    column: $table.yanitlananId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get altTartismaKokId => $composableBuilder(
    column: $table.altTartismaKokId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get efekt =>
      $composableBuilder(column: $table.efekt, builder: (column) => column);

  GeneratedColumn<bool> get spoilerMi =>
      $composableBuilder(column: $table.spoilerMi, builder: (column) => column);

  GeneratedColumn<bool> get tekSeferlikMi => $composableBuilder(
    column: $table.tekSeferlikMi,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sessizMi =>
      $composableBuilder(column: $table.sessizMi, builder: (column) => column);

  GeneratedColumn<bool> get sabitliMi =>
      $composableBuilder(column: $table.sabitliMi, builder: (column) => column);

  GeneratedColumn<String> get ustveriJson => $composableBuilder(
    column: $table.ustveriJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get senkronDurumu => $composableBuilder(
    column: $table.senkronDurumu,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hataMesaji => $composableBuilder(
    column: $table.hataMesaji,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get duzenlenmeZamani => $composableBuilder(
    column: $table.duzenlenmeZamani,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get silinmeZamani => $composableBuilder(
    column: $table.silinmeZamani,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => column,
  );
}

class $$YerelMesajlarTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $YerelMesajlarTable,
          YerelMesajlarData,
          $$YerelMesajlarTableFilterComposer,
          $$YerelMesajlarTableOrderingComposer,
          $$YerelMesajlarTableAnnotationComposer,
          $$YerelMesajlarTableCreateCompanionBuilder,
          $$YerelMesajlarTableUpdateCompanionBuilder,
          (
            YerelMesajlarData,
            BaseReferences<
              _$UygulamaVeritabani,
              $YerelMesajlarTable,
              YerelMesajlarData
            >,
          ),
          YerelMesajlarData,
          PrefetchHooks Function()
        > {
  $$YerelMesajlarTableTableManager(
    _$UygulamaVeritabani db,
    $YerelMesajlarTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YerelMesajlarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YerelMesajlarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YerelMesajlarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> istemciMesajId = const Value.absent(),
                Value<String?> sunucuId = const Value.absent(),
                Value<String> odaId = const Value.absent(),
                Value<String> gonderenId = const Value.absent(),
                Value<String> tur = const Value.absent(),
                Value<String?> icerik = const Value.absent(),
                Value<String?> yanitlananId = const Value.absent(),
                Value<String?> altTartismaKokId = const Value.absent(),
                Value<String> efekt = const Value.absent(),
                Value<bool> spoilerMi = const Value.absent(),
                Value<bool> tekSeferlikMi = const Value.absent(),
                Value<bool> sessizMi = const Value.absent(),
                Value<bool> sabitliMi = const Value.absent(),
                Value<String> ustveriJson = const Value.absent(),
                Value<String> senkronDurumu = const Value.absent(),
                Value<String?> hataMesaji = const Value.absent(),
                Value<DateTime?> duzenlenmeZamani = const Value.absent(),
                Value<DateTime?> silinmeZamani = const Value.absent(),
                Value<DateTime> olusturulmaZamani = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelMesajlarCompanion(
                istemciMesajId: istemciMesajId,
                sunucuId: sunucuId,
                odaId: odaId,
                gonderenId: gonderenId,
                tur: tur,
                icerik: icerik,
                yanitlananId: yanitlananId,
                altTartismaKokId: altTartismaKokId,
                efekt: efekt,
                spoilerMi: spoilerMi,
                tekSeferlikMi: tekSeferlikMi,
                sessizMi: sessizMi,
                sabitliMi: sabitliMi,
                ustveriJson: ustveriJson,
                senkronDurumu: senkronDurumu,
                hataMesaji: hataMesaji,
                duzenlenmeZamani: duzenlenmeZamani,
                silinmeZamani: silinmeZamani,
                olusturulmaZamani: olusturulmaZamani,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String istemciMesajId,
                Value<String?> sunucuId = const Value.absent(),
                required String odaId,
                required String gonderenId,
                Value<String> tur = const Value.absent(),
                Value<String?> icerik = const Value.absent(),
                Value<String?> yanitlananId = const Value.absent(),
                Value<String?> altTartismaKokId = const Value.absent(),
                Value<String> efekt = const Value.absent(),
                Value<bool> spoilerMi = const Value.absent(),
                Value<bool> tekSeferlikMi = const Value.absent(),
                Value<bool> sessizMi = const Value.absent(),
                Value<bool> sabitliMi = const Value.absent(),
                Value<String> ustveriJson = const Value.absent(),
                Value<String> senkronDurumu = const Value.absent(),
                Value<String?> hataMesaji = const Value.absent(),
                Value<DateTime?> duzenlenmeZamani = const Value.absent(),
                Value<DateTime?> silinmeZamani = const Value.absent(),
                required DateTime olusturulmaZamani,
                Value<int> rowid = const Value.absent(),
              }) => YerelMesajlarCompanion.insert(
                istemciMesajId: istemciMesajId,
                sunucuId: sunucuId,
                odaId: odaId,
                gonderenId: gonderenId,
                tur: tur,
                icerik: icerik,
                yanitlananId: yanitlananId,
                altTartismaKokId: altTartismaKokId,
                efekt: efekt,
                spoilerMi: spoilerMi,
                tekSeferlikMi: tekSeferlikMi,
                sessizMi: sessizMi,
                sabitliMi: sabitliMi,
                ustveriJson: ustveriJson,
                senkronDurumu: senkronDurumu,
                hataMesaji: hataMesaji,
                duzenlenmeZamani: duzenlenmeZamani,
                silinmeZamani: silinmeZamani,
                olusturulmaZamani: olusturulmaZamani,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$YerelMesajlarTable, YerelMesajlarData>(table),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $YerelMesajlarTable,
                    YerelMesajlarData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$YerelMesajlarTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $YerelMesajlarTable,
      YerelMesajlarData,
      $$YerelMesajlarTableFilterComposer,
      $$YerelMesajlarTableOrderingComposer,
      $$YerelMesajlarTableAnnotationComposer,
      $$YerelMesajlarTableCreateCompanionBuilder,
      $$YerelMesajlarTableUpdateCompanionBuilder,
      (
        YerelMesajlarData,
        BaseReferences<
          _$UygulamaVeritabani,
          $YerelMesajlarTable,
          YerelMesajlarData
        >,
      ),
      YerelMesajlarData,
      PrefetchHooks Function()
    >;
typedef $$YerelEklerTableCreateCompanionBuilder =
    YerelEklerCompanion Function({
      required String id,
      required String istemciMesajId,
      required String odaId,
      required String dosyaAdi,
      required String mimeTipi,
      required int dosyaBoyutuBayt,
      Value<String?> depolamaYolu,
      Value<String?> yerelOnbellekYolu,
      Value<String?> tusYuklemeUrl,
      Value<double> yuklemeYuzdesi,
      Value<String> etiketlerJson,
      Value<bool> kasadaYildizliMi,
      Value<int> rowid,
    });
typedef $$YerelEklerTableUpdateCompanionBuilder =
    YerelEklerCompanion Function({
      Value<String> id,
      Value<String> istemciMesajId,
      Value<String> odaId,
      Value<String> dosyaAdi,
      Value<String> mimeTipi,
      Value<int> dosyaBoyutuBayt,
      Value<String?> depolamaYolu,
      Value<String?> yerelOnbellekYolu,
      Value<String?> tusYuklemeUrl,
      Value<double> yuklemeYuzdesi,
      Value<String> etiketlerJson,
      Value<bool> kasadaYildizliMi,
      Value<int> rowid,
    });

class $$YerelEklerTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $YerelEklerTable> {
  $$YerelEklerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosyaAdi => $composableBuilder(
    column: $table.dosyaAdi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeTipi => $composableBuilder(
    column: $table.mimeTipi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dosyaBoyutuBayt => $composableBuilder(
    column: $table.dosyaBoyutuBayt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get depolamaYolu => $composableBuilder(
    column: $table.depolamaYolu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yerelOnbellekYolu => $composableBuilder(
    column: $table.yerelOnbellekYolu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tusYuklemeUrl => $composableBuilder(
    column: $table.tusYuklemeUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get yuklemeYuzdesi => $composableBuilder(
    column: $table.yuklemeYuzdesi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiketlerJson => $composableBuilder(
    column: $table.etiketlerJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get kasadaYildizliMi => $composableBuilder(
    column: $table.kasadaYildizliMi,
    builder: (column) => ColumnFilters(column),
  );
}

class $$YerelEklerTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $YerelEklerTable> {
  $$YerelEklerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get odaId => $composableBuilder(
    column: $table.odaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosyaAdi => $composableBuilder(
    column: $table.dosyaAdi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeTipi => $composableBuilder(
    column: $table.mimeTipi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dosyaBoyutuBayt => $composableBuilder(
    column: $table.dosyaBoyutuBayt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get depolamaYolu => $composableBuilder(
    column: $table.depolamaYolu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yerelOnbellekYolu => $composableBuilder(
    column: $table.yerelOnbellekYolu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tusYuklemeUrl => $composableBuilder(
    column: $table.tusYuklemeUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get yuklemeYuzdesi => $composableBuilder(
    column: $table.yuklemeYuzdesi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiketlerJson => $composableBuilder(
    column: $table.etiketlerJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get kasadaYildizliMi => $composableBuilder(
    column: $table.kasadaYildizliMi,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$YerelEklerTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $YerelEklerTable> {
  $$YerelEklerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get istemciMesajId => $composableBuilder(
    column: $table.istemciMesajId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get odaId =>
      $composableBuilder(column: $table.odaId, builder: (column) => column);

  GeneratedColumn<String> get dosyaAdi =>
      $composableBuilder(column: $table.dosyaAdi, builder: (column) => column);

  GeneratedColumn<String> get mimeTipi =>
      $composableBuilder(column: $table.mimeTipi, builder: (column) => column);

  GeneratedColumn<int> get dosyaBoyutuBayt => $composableBuilder(
    column: $table.dosyaBoyutuBayt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get depolamaYolu => $composableBuilder(
    column: $table.depolamaYolu,
    builder: (column) => column,
  );

  GeneratedColumn<String> get yerelOnbellekYolu => $composableBuilder(
    column: $table.yerelOnbellekYolu,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tusYuklemeUrl => $composableBuilder(
    column: $table.tusYuklemeUrl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get yuklemeYuzdesi => $composableBuilder(
    column: $table.yuklemeYuzdesi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etiketlerJson => $composableBuilder(
    column: $table.etiketlerJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get kasadaYildizliMi => $composableBuilder(
    column: $table.kasadaYildizliMi,
    builder: (column) => column,
  );
}

class $$YerelEklerTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $YerelEklerTable,
          YerelEklerData,
          $$YerelEklerTableFilterComposer,
          $$YerelEklerTableOrderingComposer,
          $$YerelEklerTableAnnotationComposer,
          $$YerelEklerTableCreateCompanionBuilder,
          $$YerelEklerTableUpdateCompanionBuilder,
          (
            YerelEklerData,
            BaseReferences<
              _$UygulamaVeritabani,
              $YerelEklerTable,
              YerelEklerData
            >,
          ),
          YerelEklerData,
          PrefetchHooks Function()
        > {
  $$YerelEklerTableTableManager(_$UygulamaVeritabani db, $YerelEklerTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YerelEklerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YerelEklerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YerelEklerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> istemciMesajId = const Value.absent(),
                Value<String> odaId = const Value.absent(),
                Value<String> dosyaAdi = const Value.absent(),
                Value<String> mimeTipi = const Value.absent(),
                Value<int> dosyaBoyutuBayt = const Value.absent(),
                Value<String?> depolamaYolu = const Value.absent(),
                Value<String?> yerelOnbellekYolu = const Value.absent(),
                Value<String?> tusYuklemeUrl = const Value.absent(),
                Value<double> yuklemeYuzdesi = const Value.absent(),
                Value<String> etiketlerJson = const Value.absent(),
                Value<bool> kasadaYildizliMi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelEklerCompanion(
                id: id,
                istemciMesajId: istemciMesajId,
                odaId: odaId,
                dosyaAdi: dosyaAdi,
                mimeTipi: mimeTipi,
                dosyaBoyutuBayt: dosyaBoyutuBayt,
                depolamaYolu: depolamaYolu,
                yerelOnbellekYolu: yerelOnbellekYolu,
                tusYuklemeUrl: tusYuklemeUrl,
                yuklemeYuzdesi: yuklemeYuzdesi,
                etiketlerJson: etiketlerJson,
                kasadaYildizliMi: kasadaYildizliMi,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String istemciMesajId,
                required String odaId,
                required String dosyaAdi,
                required String mimeTipi,
                required int dosyaBoyutuBayt,
                Value<String?> depolamaYolu = const Value.absent(),
                Value<String?> yerelOnbellekYolu = const Value.absent(),
                Value<String?> tusYuklemeUrl = const Value.absent(),
                Value<double> yuklemeYuzdesi = const Value.absent(),
                Value<String> etiketlerJson = const Value.absent(),
                Value<bool> kasadaYildizliMi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => YerelEklerCompanion.insert(
                id: id,
                istemciMesajId: istemciMesajId,
                odaId: odaId,
                dosyaAdi: dosyaAdi,
                mimeTipi: mimeTipi,
                dosyaBoyutuBayt: dosyaBoyutuBayt,
                depolamaYolu: depolamaYolu,
                yerelOnbellekYolu: yerelOnbellekYolu,
                tusYuklemeUrl: tusYuklemeUrl,
                yuklemeYuzdesi: yuklemeYuzdesi,
                etiketlerJson: etiketlerJson,
                kasadaYildizliMi: kasadaYildizliMi,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$YerelEklerTable, YerelEklerData>(table),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $YerelEklerTable,
                    YerelEklerData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$YerelEklerTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $YerelEklerTable,
      YerelEklerData,
      $$YerelEklerTableFilterComposer,
      $$YerelEklerTableOrderingComposer,
      $$YerelEklerTableAnnotationComposer,
      $$YerelEklerTableCreateCompanionBuilder,
      $$YerelEklerTableUpdateCompanionBuilder,
      (
        YerelEklerData,
        BaseReferences<_$UygulamaVeritabani, $YerelEklerTable, YerelEklerData>,
      ),
      YerelEklerData,
      PrefetchHooks Function()
    >;
typedef $$BekleyenKuyrukTableCreateCompanionBuilder =
    BekleyenKuyrukCompanion Function({
      Value<int> id,
      required String varlikKimligi,
      required String varlikTuru,
      required String islem,
      required String yukJson,
      Value<int> denemeSayisi,
      required DateTime sonrakiDenemeZamani,
      required DateTime olusturulmaZamani,
    });
typedef $$BekleyenKuyrukTableUpdateCompanionBuilder =
    BekleyenKuyrukCompanion Function({
      Value<int> id,
      Value<String> varlikKimligi,
      Value<String> varlikTuru,
      Value<String> islem,
      Value<String> yukJson,
      Value<int> denemeSayisi,
      Value<DateTime> sonrakiDenemeZamani,
      Value<DateTime> olusturulmaZamani,
    });

class $$BekleyenKuyrukTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $BekleyenKuyrukTable> {
  $$BekleyenKuyrukTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get varlikKimligi => $composableBuilder(
    column: $table.varlikKimligi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get varlikTuru => $composableBuilder(
    column: $table.varlikTuru,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get islem => $composableBuilder(
    column: $table.islem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yukJson => $composableBuilder(
    column: $table.yukJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get denemeSayisi => $composableBuilder(
    column: $table.denemeSayisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sonrakiDenemeZamani => $composableBuilder(
    column: $table.sonrakiDenemeZamani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BekleyenKuyrukTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $BekleyenKuyrukTable> {
  $$BekleyenKuyrukTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get varlikKimligi => $composableBuilder(
    column: $table.varlikKimligi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get varlikTuru => $composableBuilder(
    column: $table.varlikTuru,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get islem => $composableBuilder(
    column: $table.islem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yukJson => $composableBuilder(
    column: $table.yukJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get denemeSayisi => $composableBuilder(
    column: $table.denemeSayisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sonrakiDenemeZamani => $composableBuilder(
    column: $table.sonrakiDenemeZamani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BekleyenKuyrukTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $BekleyenKuyrukTable> {
  $$BekleyenKuyrukTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get varlikKimligi => $composableBuilder(
    column: $table.varlikKimligi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get varlikTuru => $composableBuilder(
    column: $table.varlikTuru,
    builder: (column) => column,
  );

  GeneratedColumn<String> get islem =>
      $composableBuilder(column: $table.islem, builder: (column) => column);

  GeneratedColumn<String> get yukJson =>
      $composableBuilder(column: $table.yukJson, builder: (column) => column);

  GeneratedColumn<int> get denemeSayisi => $composableBuilder(
    column: $table.denemeSayisi,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sonrakiDenemeZamani => $composableBuilder(
    column: $table.sonrakiDenemeZamani,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get olusturulmaZamani => $composableBuilder(
    column: $table.olusturulmaZamani,
    builder: (column) => column,
  );
}

class $$BekleyenKuyrukTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $BekleyenKuyrukTable,
          BekleyenKuyrukData,
          $$BekleyenKuyrukTableFilterComposer,
          $$BekleyenKuyrukTableOrderingComposer,
          $$BekleyenKuyrukTableAnnotationComposer,
          $$BekleyenKuyrukTableCreateCompanionBuilder,
          $$BekleyenKuyrukTableUpdateCompanionBuilder,
          (
            BekleyenKuyrukData,
            BaseReferences<
              _$UygulamaVeritabani,
              $BekleyenKuyrukTable,
              BekleyenKuyrukData
            >,
          ),
          BekleyenKuyrukData,
          PrefetchHooks Function()
        > {
  $$BekleyenKuyrukTableTableManager(
    _$UygulamaVeritabani db,
    $BekleyenKuyrukTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BekleyenKuyrukTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BekleyenKuyrukTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BekleyenKuyrukTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> varlikKimligi = const Value.absent(),
                Value<String> varlikTuru = const Value.absent(),
                Value<String> islem = const Value.absent(),
                Value<String> yukJson = const Value.absent(),
                Value<int> denemeSayisi = const Value.absent(),
                Value<DateTime> sonrakiDenemeZamani = const Value.absent(),
                Value<DateTime> olusturulmaZamani = const Value.absent(),
              }) => BekleyenKuyrukCompanion(
                id: id,
                varlikKimligi: varlikKimligi,
                varlikTuru: varlikTuru,
                islem: islem,
                yukJson: yukJson,
                denemeSayisi: denemeSayisi,
                sonrakiDenemeZamani: sonrakiDenemeZamani,
                olusturulmaZamani: olusturulmaZamani,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String varlikKimligi,
                required String varlikTuru,
                required String islem,
                required String yukJson,
                Value<int> denemeSayisi = const Value.absent(),
                required DateTime sonrakiDenemeZamani,
                required DateTime olusturulmaZamani,
              }) => BekleyenKuyrukCompanion.insert(
                id: id,
                varlikKimligi: varlikKimligi,
                varlikTuru: varlikTuru,
                islem: islem,
                yukJson: yukJson,
                denemeSayisi: denemeSayisi,
                sonrakiDenemeZamani: sonrakiDenemeZamani,
                olusturulmaZamani: olusturulmaZamani,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BekleyenKuyrukTable, BekleyenKuyrukData>(table),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $BekleyenKuyrukTable,
                    BekleyenKuyrukData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BekleyenKuyrukTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $BekleyenKuyrukTable,
      BekleyenKuyrukData,
      $$BekleyenKuyrukTableFilterComposer,
      $$BekleyenKuyrukTableOrderingComposer,
      $$BekleyenKuyrukTableAnnotationComposer,
      $$BekleyenKuyrukTableCreateCompanionBuilder,
      $$BekleyenKuyrukTableUpdateCompanionBuilder,
      (
        BekleyenKuyrukData,
        BaseReferences<
          _$UygulamaVeritabani,
          $BekleyenKuyrukTable,
          BekleyenKuyrukData
        >,
      ),
      BekleyenKuyrukData,
      PrefetchHooks Function()
    >;
typedef $$SenkronImlecleriTableCreateCompanionBuilder =
    SenkronImlecleriCompanion Function({
      required String kapsamAnahtari,
      required DateTime sonSenkronZamani,
      Value<int> rowid,
    });
typedef $$SenkronImlecleriTableUpdateCompanionBuilder =
    SenkronImlecleriCompanion Function({
      Value<String> kapsamAnahtari,
      Value<DateTime> sonSenkronZamani,
      Value<int> rowid,
    });

class $$SenkronImlecleriTableFilterComposer
    extends Composer<_$UygulamaVeritabani, $SenkronImlecleriTable> {
  $$SenkronImlecleriTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kapsamAnahtari => $composableBuilder(
    column: $table.kapsamAnahtari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sonSenkronZamani => $composableBuilder(
    column: $table.sonSenkronZamani,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SenkronImlecleriTableOrderingComposer
    extends Composer<_$UygulamaVeritabani, $SenkronImlecleriTable> {
  $$SenkronImlecleriTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kapsamAnahtari => $composableBuilder(
    column: $table.kapsamAnahtari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sonSenkronZamani => $composableBuilder(
    column: $table.sonSenkronZamani,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SenkronImlecleriTableAnnotationComposer
    extends Composer<_$UygulamaVeritabani, $SenkronImlecleriTable> {
  $$SenkronImlecleriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kapsamAnahtari => $composableBuilder(
    column: $table.kapsamAnahtari,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sonSenkronZamani => $composableBuilder(
    column: $table.sonSenkronZamani,
    builder: (column) => column,
  );
}

class $$SenkronImlecleriTableTableManager
    extends
        RootTableManager<
          _$UygulamaVeritabani,
          $SenkronImlecleriTable,
          SenkronImlecleriData,
          $$SenkronImlecleriTableFilterComposer,
          $$SenkronImlecleriTableOrderingComposer,
          $$SenkronImlecleriTableAnnotationComposer,
          $$SenkronImlecleriTableCreateCompanionBuilder,
          $$SenkronImlecleriTableUpdateCompanionBuilder,
          (
            SenkronImlecleriData,
            BaseReferences<
              _$UygulamaVeritabani,
              $SenkronImlecleriTable,
              SenkronImlecleriData
            >,
          ),
          SenkronImlecleriData,
          PrefetchHooks Function()
        > {
  $$SenkronImlecleriTableTableManager(
    _$UygulamaVeritabani db,
    $SenkronImlecleriTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SenkronImlecleriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SenkronImlecleriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SenkronImlecleriTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kapsamAnahtari = const Value.absent(),
                Value<DateTime> sonSenkronZamani = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SenkronImlecleriCompanion(
                kapsamAnahtari: kapsamAnahtari,
                sonSenkronZamani: sonSenkronZamani,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kapsamAnahtari,
                required DateTime sonSenkronZamani,
                Value<int> rowid = const Value.absent(),
              }) => SenkronImlecleriCompanion.insert(
                kapsamAnahtari: kapsamAnahtari,
                sonSenkronZamani: sonSenkronZamani,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SenkronImlecleriTable, SenkronImlecleriData>(
                    table,
                  ),
                  BaseReferences<
                    _$UygulamaVeritabani,
                    $SenkronImlecleriTable,
                    SenkronImlecleriData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SenkronImlecleriTableProcessedTableManager =
    ProcessedTableManager<
      _$UygulamaVeritabani,
      $SenkronImlecleriTable,
      SenkronImlecleriData,
      $$SenkronImlecleriTableFilterComposer,
      $$SenkronImlecleriTableOrderingComposer,
      $$SenkronImlecleriTableAnnotationComposer,
      $$SenkronImlecleriTableCreateCompanionBuilder,
      $$SenkronImlecleriTableUpdateCompanionBuilder,
      (
        SenkronImlecleriData,
        BaseReferences<
          _$UygulamaVeritabani,
          $SenkronImlecleriTable,
          SenkronImlecleriData
        >,
      ),
      SenkronImlecleriData,
      PrefetchHooks Function()
    >;

class $UygulamaVeritabaniManager {
  final _$UygulamaVeritabani _db;
  $UygulamaVeritabaniManager(this._db);
  $$YerelOdalarTableTableManager get yerelOdalar =>
      $$YerelOdalarTableTableManager(_db, _db.yerelOdalar);
  $$YerelOdaUyeleriTableTableManager get yerelOdaUyeleri =>
      $$YerelOdaUyeleriTableTableManager(_db, _db.yerelOdaUyeleri);
  $$YerelMesajlarTableTableManager get yerelMesajlar =>
      $$YerelMesajlarTableTableManager(_db, _db.yerelMesajlar);
  $$YerelEklerTableTableManager get yerelEkler =>
      $$YerelEklerTableTableManager(_db, _db.yerelEkler);
  $$BekleyenKuyrukTableTableManager get bekleyenKuyruk =>
      $$BekleyenKuyrukTableTableManager(_db, _db.bekleyenKuyruk);
  $$SenkronImlecleriTableTableManager get senkronImlecleri =>
      $$SenkronImlecleriTableTableManager(_db, _db.senkronImlecleri);
}
