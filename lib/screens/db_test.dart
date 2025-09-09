import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/services.dart' show ByteData, rootBundle;
import 'package:cached_network_image/cached_network_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plant Database')),
        body: const PlantDatabaseScreen(),
      ),
    );
  }
}

class PlantDatabaseScreen extends StatefulWidget {
  const PlantDatabaseScreen({super.key});

  @override
  _PlantDatabaseScreenState createState() => _PlantDatabaseScreenState();
}

class _PlantDatabaseScreenState extends State<PlantDatabaseScreen> {
  Database? _database;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initDatabase();
    });
    // 검색어 변경 시 UI 업데이트
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  Future<void> _initDatabase() async {
    try {
      String dbPath = await getDatabasesPath();
      String path = join(dbPath, 'plant_database.db');

      bool dbExists = await databaseExists(path);
      if (!dbExists) {
        try {
          ByteData data = await rootBundle.load('assets/db/plant_database.db');
          List<int> bytes = data.buffer.asUint8List();
          await File(path).writeAsBytes(bytes, flush: true);
          print('Database copied from assets to $path');
        } catch (e) {
          print('Error copying database from assets: $e');
          await _createDatabase(path);
        }
      }

      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS plants (
              cntntsNo TEXT,
              cntntsSj TEXT,
              rtnFileUrl TEXT,
              rtnThumbFileUrl TEXT,
              plntbneNm TEXT,
              plntzrNm TEXT,
              distbNm TEXT,
              fmlNm TEXT,
              orgplceInfo TEXT,
              adviseInfo TEXT,
              growthHgInfo TEXT,
              growthAraInfo TEXT,
              smellCodeNm TEXT,
              toxctyInfo TEXT,
              prpgtEraInfo TEXT,
              etcEraInfo TEXT,
              managelevelCodeNm TEXT,
              grwtveCodeNm TEXT,
              grwhTpCodeNm TEXT,
              winterLwetTpCodeNm TEXT,
              hdCodeNm TEXT,
              frtlzrInfo TEXT,
              soilInfo TEXT,
              watercycleSprngCodeNm TEXT,
              watercycleSummerCodeNm TEXT,
              watercycleAutumnCodeNm TEXT,
              watercycleWinterCodeNm TEXT,
              dlthtsManageInfo TEXT,
              speclmanageInfo TEXT,
              fncltyInfo TEXT,
              managedemanddoCodeNm TEXT,
              clCodeNm TEXT,
              grwhstleCodeNm TEXT,
              indoorpsncpacompositionCodeNm TEXT,
              eclgyCodeNm TEXT,
              lefmrkCodeNm TEXT,
              lefcolrCodeNm TEXT,
              ignSeasonCodeNm TEXT,
              flclrCodeNm TEXT,
              fmldeSeasonCodeNm TEXT,
              fmldecolrCodeNm TEXT,
              prpgtmthCodeNm TEXT,
              lighttdemanddoCodeNm TEXT,
              postngplaceCodeNm TEXT,
              dlthtsCodeNm TEXT
            )
          ''');
        },
      );

      print('Database initialized successfully');
      setState(() {});
    } catch (e) {
      print('Error initializing database: $e');
    }
  }

  Future<void> _createDatabase(String path) async {
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS plants (
            cntntsNo TEXT,
            cntntsSj TEXT,
            rtnFileUrl TEXT,
            rtnThumbFileUrl TEXT,
            plntbneNm TEXT,
            plntzrNm TEXT,
            distbNm TEXT,
            fmlNm TEXT,
            orgplceInfo TEXT,
            adviseInfo TEXT,
            growthHgInfo TEXT,
            growthAraInfo TEXT,
            smellCodeNm TEXT,
            toxctyInfo TEXT,
            prpgtEraInfo TEXT,
            etcEraInfo TEXT,
            managelevelCodeNm TEXT,
            grwtveCodeNm TEXT,
            grwhTpCodeNm TEXT,
            winterLwetTpCodeNm TEXT,
            hdCodeNm TEXT,
            frtlzrInfo TEXT,
            soilInfo TEXT,
            watercycleSprngCodeNm TEXT,
            watercycleSummerCodeNm TEXT,
            watercycleAutumnCodeNm TEXT,
            watercycleWinterCodeNm TEXT,
            dlthtsManageInfo TEXT,
            speclmanageInfo TEXT,
            fncltyInfo TEXT,
            managedemanddoCodeNm TEXT,
            clCodeNm TEXT,
            grwhstleCodeNm TEXT,
            indoorpsncpacompositionCodeNm TEXT,
            eclgyCodeNm TEXT,
            lefmrkCodeNm TEXT,
            lefcolrCodeNm TEXT,
            ignSeasonCodeNm TEXT,
            flclrCodeNm TEXT,
            fmldeSeasonCodeNm TEXT,
            fmldecolrCodeNm TEXT,
            prpgtmthCodeNm TEXT,
            lighttdemanddoCodeNm TEXT,
            postngplaceCodeNm TEXT,
            dlthtsCodeNm TEXT
          )
        ''');
      },
    );
    print('New database created at $path');
  }

  Future<List<Map<String, dynamic>>> _fetchPlants() async {
    if (_database == null) {
      print('Database not initialized');
      return [];
    }
    try {
      if (_searchQuery.isEmpty) {
        return await _database!.query('plants', limit: 1000);
      } else {
        return await _database!.query(
          'plants',
          where: 'cntntsSj LIKE ?',
          whereArgs: ['%$_searchQuery%'],
          limit: 1000,
        );
      }
    } catch (e) {
      print('Error querying plants: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 검색바
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: '식물 이름을 입력하세요',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ),
        // GridView
        Expanded(
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: _fetchPlants(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No plants found'));
              }
              final plants = snapshot.data!;
              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 한 행에 3개 항목
                  crossAxisSpacing: 8.0, // 항목 간 가로 간격
                  mainAxisSpacing: 8.0, // 항목 간 세로 간격
                  childAspectRatio: 0.8, // 항목의 가로:세로 비율
                ),
                itemCount: plants.length,
                cacheExtent: 1000.0, // 화면 밖 이미지 로드 제한
                itemBuilder: (context, index) {
                  final plant = plants[index];
                  // rtnThumbFileUrl을 우선 사용, 없으면 rtnFileUrl의 첫 번째 URL 사용
                  String? imageUrl;
                  if (plant['rtnThumbFileUrl'] != null &&
                      plant['rtnThumbFileUrl'].isNotEmpty) {
                    imageUrl = plant['rtnThumbFileUrl'].split('|').first;
                  } else if (plant['rtnFileUrl'] != null &&
                      plant['rtnFileUrl'].isNotEmpty) {
                    imageUrl = plant['rtnFileUrl'].split('|').first;
                  }
                  return Card(
                    elevation: 2.0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: imageUrl != null
                              ? CachedNetworkImage(
                                  imageUrl: imageUrl,
                                  fit: BoxFit.cover,
                                  memCacheWidth: 150, // 메모리 캐시 크기 제한
                                  memCacheHeight: 150,
                                  fadeInDuration: const Duration(
                                    milliseconds: 500,
                                  ),
                                  placeholder: (context, url) =>
                                      const CircularProgressIndicator(),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                )
                              : const Icon(Icons.image_not_supported, size: 50),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            plant['cntntsSj'] ?? 'No Name',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            plant['plntbneNm'] ?? 'No Scientific Name',
                            style: const TextStyle(fontSize: 10),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _database?.close();
    super.dispose();
  }
}
