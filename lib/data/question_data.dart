import '../models/questionnaire.dart';

List<Question> get questionnaireData => [
  Question(
    id: 'q1',
    getQuestionText: (loc) => loc.q1Text,
    choices: [
      Choice(
        id: 'q1A',
        getHumanText: (loc) => loc.q1cA,
        hiddenAiRule: 'STRICT RULE [ARCHITECTURE]: USE FLATTENED FOLDER STRUCTURE (lib/screens, lib/models, lib/services). PRIORITIZE SPEED OVER ABSTRACTION. BASIC STATE MANAGEMENT ALLOWED.',
      ),
      Choice(
        id: 'q1B',
        getHumanText: (loc) => loc.q1cB,
        hiddenAiRule: 'STRICT RULE [ARCHITECTURE]: USE FEATURE-FIRST CLEAN ARCHITECTURE. NEVER MIX BUSINESS LOGIC IN UI WIDGETS. STRICTLY SEPARATE PRESENTATION, DOMAIN, AND DATA LAYERS.',
      ),
      Choice(
        id: 'q1C',
        getHumanText: (loc) => loc.q1cC,
        hiddenAiRule: 'STRICT RULE [ARCHITECTURE]: STRICT DOMAIN-DRIVEN DESIGN (DDD). ENFORCE DEPENDENCY INJECTION. USE ABSTRACT REPOSITORIES/INTERFACES. ISOLATE UI FROM BUSINESS LOGIC.',
      ),
    ],
  ),
  Question(
    id: 'q2',
    getQuestionText: (loc) => loc.q2Text,
    choices: [
      Choice(
        id: 'q2A',
        getHumanText: (loc) => loc.q2cA,
        hiddenAiRule: 'STRICT RULE [DATA_LAYER]: USE DIO. ALWAYS CHECK CONNECTIVITY BEFORE API CALLS. DO NOT CACHE GLOBALLY. SHOW ERROR WHEN OFFLINE.',
      ),
      Choice(
        id: 'q2B',
        getHumanText: (loc) => loc.q2cB,
        hiddenAiRule: 'STRICT RULE [DATA_LAYER]: IMPLEMENT READ-ONLY CACHING (SHARED PREFERENCES/HIVE). REPOSITORIES MUST FALLBACK TO CACHE ON NETWORK EXCEPTIONS.',
      ),
      Choice(
        id: 'q2C',
        getHumanText: (loc) => loc.q2cC,
        hiddenAiRule: 'STRICT RULE [DATA_LAYER]: STRICT OFFLINE-FIRST ARCHITECTURE. USE ISAR/SQLITE AS SINGLE SOURCE OF TRUTH. UI LISTENS TO LOCAL DB. PUSH EDITS VIA BACKGROUND SYNC QUEUE.',
      ),
    ],
  ),
  Question(
    id: 'q3',
    getQuestionText: (loc) => loc.q3Text,
    choices: [
      Choice(
        id: 'q3A',
        getHumanText: (loc) => loc.q3cA,
        hiddenAiRule: 'STRICT RULE [STATE]: USE RIVERPOD FUTURE-PROVIDERS / ASYNC-NOTIFIERS. DATA IS FETCHED ON-DEMAND VIA REST CALLS.',
      ),
      Choice(
        id: 'q3B',
        getHumanText: (loc) => loc.q3cB,
        hiddenAiRule: 'STRICT RULE [STATE]: REAL-TIME DATA ONLY. STRICTLY USE WEBSOCKETS OR REALTIME LISTENERS. BIND UI TO STREAM-PROVIDERS TO REACT AUTOMATICALLY.',
      ),
    ],
  ),
  Question(
    id: 'q4',
    getQuestionText: (loc) => loc.q4Text,
    choices: [
      Choice(
        id: 'q4A',
        getHumanText: (loc) => loc.q4cA,
        hiddenAiRule: 'STRICT RULE [ROUTING]: USE STANDARD NAVIGATOR 2.0. AVOID THIRD-PARTY ROUTERS. KEEP DECLARATIVE PUSH/POP ROUTING.',
      ),
      Choice(
        id: 'q4B',
        getHumanText: (loc) => loc.q4cB,
        hiddenAiRule: 'STRICT RULE [ROUTING]: STRICTLY USE GO_ROUTER. DEFINE CENTRALIZED ROUTES WITH CLEAR PATH PARAMETERS. HANDLE AUTH REDIRECTS AT THE ROUTER LEVEL.',
      ),
    ],
  ),
  Question(
    id: 'q5',
    getQuestionText: (loc) => loc.q5Text,
    choices: [
      Choice(
        id: 'q5A',
        getHumanText: (loc) => loc.q5cA,
        hiddenAiRule: 'STRICT RULE [BACKEND]: USE BASS (FIREBASE/SUPABASE). DO NOT WRITE CUSTOM REST CLIENTS. USE SDKS FOR AUTH/DB/STORAGE.',
      ),
      Choice(
        id: 'q5B',
        getHumanText: (loc) => loc.q5cB,
        hiddenAiRule: 'STRICT RULE [BACKEND]: STRICTLY USE DIO FOR REST API CALLS. REQUIRE FREEZED AND JSON_SERIALIZABLE FOR STRICT DATA MODELS. NO LOOSE JSON PARSING.',
      ),
      Choice(
        id: 'q5C',
        getHumanText: (loc) => loc.q5cC,
        hiddenAiRule: 'STRICT RULE [BACKEND]: THIS IS A PURELY LOCAL APP. DO NOT INCLUDE ANY HTTP PACKAGES. PROCESS AND STORE EVERYTHING LOCALLY.',
      ),
    ],
  ),
  Question(
    id: 'q6',
    getQuestionText: (loc) => loc.q6Text,
    choices: [
      Choice(
        id: 'q6A',
        getHumanText: (loc) => loc.q6cA,
        hiddenAiRule: 'STRICT RULE [UI]: STRICT MATERIAL DESIGN 3. USE DEFAULT FLUTTER WIDGETS. AVOID CUSTOM UI ELEMENTS TO PRIORITIZE SPEED.',
      ),
      Choice(
        id: 'q6B',
        getHumanText: (loc) => loc.q6cB,
        hiddenAiRule: 'STRICT RULE [UI]: DO NOT HARDCODE COLORS OR TEXT STYLES IN WIDGETS. BUILD A STRICT DESIGN SYSTEM USING THEME EXTENSIONS IN LIB/CORE/THEME. CREATE REUSABLE ATOMIC WIDGETS.',
      ),
    ],
  ),
  Question(
    id: 'q7',
    getQuestionText: (loc) => loc.q7Text,
    choices: [
      Choice(
        id: 'q7A',
        getHumanText: (loc) => loc.q7cA,
        hiddenAiRule: 'STRICT RULE [L10N]: STRINGS CAN BE HARDCODED DIRECTLY IN UI. LOCALIZATION NOT REQUIRED TO OPTIMIZE DEVELOPMENT SPEED.',
      ),
      Choice(
        id: 'q7B',
        getHumanText: (loc) => loc.q7cB,
        hiddenAiRule: 'STRICT RULE [L10N]: NEVER HARDCODE STRINGS IN UI. STRICTLY USE FLUTTER_LOCALIZATIONS, .ARB FILES, AND APPLOCALIZATIONS.OF(CONTEXT) FOR ALL TEXT.',
      ),
    ],
  ),
  Question(
    id: 'q8',
    getQuestionText: (loc) => loc.q8Text,
    choices: [
      Choice(
        id: 'q8A',
        getHumanText: (loc) => loc.q8cA,
        hiddenAiRule: 'STRICT RULE [HARDWARE]: SOFTWARE ONLY. NEVER INSTALL, REQUEST, OR CODE NATIVE PLATFORM CHANNELS/HARDWARE PACKAGES.',
      ),
      Choice(
        id: 'q8B',
        getHumanText: (loc) => loc.q8cB,
        hiddenAiRule: 'STRICT RULE [HARDWARE]: ISOLATE ALL NATIVE HARDWARE LOGIC INTO DEDICATED SERVICE CLASSES. THE UI MUST NOT DIRECTLY REQUEST HARDWARE ACCESS. MANAGE PERMISSIONS STRICTLY.',
      ),
    ],
  ),
  Question(
    id: 'q9',
    getQuestionText: (loc) => loc.q9Text,
    choices: [
      Choice(
        id: 'q9A',
        getHumanText: (loc) => loc.q9cA,
        hiddenAiRule: 'STRICT RULE [TESTING]: NO TESTS REQUIRED BESIDES BASIC MANUAL START. FOCUS PURELY ON FEATURE GENERATION SPEED OVER STABILITY.',
      ),
      Choice(
        id: 'q9B',
        getHumanText: (loc) => loc.q9cB,
        hiddenAiRule: 'STRICT RULE [TESTING]: WRITE UNIT TESTS ONLY FOR CORE BUSINESS LOGIC, UTILS, AND DATA MODELS. UI WIDGET TESTS NOT NEEDED.',
      ),
      Choice(
        id: 'q9C',
        getHumanText: (loc) => loc.q9cC,
        hiddenAiRule: 'STRICT RULE [TESTING]: MANDATORY TEST-DRIVEN DEVELOPMENT (TDD). YOU MUST WRITE UNIT, WIDGET, AND INTEGRATION TESTS BEFORE THE NEXT ACTION. NO EXCUSES.',
      ),
    ],
  ),
];

const String baseRules = '''
---
# BASE INSTRUCTIONS (ALWAYS ON)
1. ALWAYS use standard, modern Dart naming conventions (camelCase, PascalCase for classes).
2. NEVER tolerate messy code. Re-factor duplicated logic (DRY).
3. ENSURE null-safety is utilized elegantly without abusing the ! operator.
---
''';
