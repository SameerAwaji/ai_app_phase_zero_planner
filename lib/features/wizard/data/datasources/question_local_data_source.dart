import '../../domain/entities/question.dart';
import '../../domain/entities/choice.dart';

final List<Question> questionsBank = [
  const Question(
    id: 'q1',
    text: 'What will be the primary architecture pattern?',
    choices: [
      Choice(
        id: 'q1a',
        text: 'Feature-First / Domain Driven Design',
        ruleSnippet: 'STRICT RULE [ARCHITECTURE]: USE FEATURE-FIRST CLEAN ARCHITECTURE. STRICTLY SEPARATE PRESENTATION, DOMAIN, AND DATA LAYERS.',
      ),
      Choice(
        id: 'q1b',
        text: 'Layer-First (Standard MVC)',
        ruleSnippet: 'STRICT RULE [ARCHITECTURE]: USE STANDARD LAYER-FIRST DESIGN (CONTROLLERS, MODELS, VIEWS).',
      ),
      Choice(
        id: 'q1c',
        text: 'Single File / Rapid Prototype',
        ruleSnippet: 'STRICT RULE [ARCHITECTURE]: PROTOTYPE ARCHITECTURE. NO STRICT LAYERING REQUIRED. PRIORITIZE SPEED OVER CLEANLINESS.',
      ),
    ],
  ),
  const Question(
    id: 'q2',
    text: 'How should data persistence map out?',
    choices: [
      Choice(
        id: 'q2a',
        text: 'Offline-First (Local Syncing)',
        ruleSnippet: 'STRICT RULE [DATA_LAYER]: STRICT OFFLINE-FIRST ARCHITECTURE. USE SQLITE AS SINGLE SOURCE OF TRUTH. PUSH EDITS VIA BACKGROUND SYNC.',
      ),
      Choice(
        id: 'q2b',
        text: 'Cloud-First / API Only',
        ruleSnippet: 'STRICT RULE [DATA_LAYER]: API-DRIVEN. FETCH DATA DIRECTLY FROM BACKEND. NO LOCAL CACHING EXCEPT FOR CRITICAL SECRETS.',
      ),
    ],
  ),
  const Question(
    id: 'q3',
    text: 'What state management approach is required?',
    choices: [
      Choice(
        id: 'q3a',
        text: 'Riverpod (AsyncNotifiers)',
        ruleSnippet: 'STRICT RULE [STATE]: USE RIVERPOD FUTURE-PROVIDERS / ASYNC-NOTIFIERS. IMMUTABLE STATE STRICTLY ENFORCED.',
      ),
      Choice(
        id: 'q3b',
        text: 'BLoC / Cubit',
        ruleSnippet: 'STRICT RULE [STATE]: STRICTLY MAPPED FLUTTER_BLOC. EVERY SCREEN MUST HAVE ITS OWN BLOC EVENT-STATE DEFINITION.',
      ),
    ],
  ),
  const Question(
    id: 'q4',
    text: 'Which routing strategy will the app use?',
    choices: [
      Choice(
        id: 'q4a',
        text: 'GoRouter (Declarative)',
        ruleSnippet: 'STRICT RULE [ROUTING]: STRICTLY USE GO_ROUTER. DEFINE CENTRALIZED ROUTES WITH CLEAR PATH PARAMETERS. HANDLE AUTH REDIRECTS.',
      ),
      Choice(
        id: 'q4b',
        text: 'Navigator 1.0 (Push/Pop)',
        ruleSnippet: 'STRICT RULE [ROUTING]: USE IMPERATIVE NAVIGATOR.PUSH(). NEVER USE NAMED ROUTES TO MAINTAIN LINEAR NAVIGATION.',
      ),
    ],
  ),
  const Question(
    id: 'q5',
    text: 'What is the backend expectation?',
    choices: [
      Choice(
        id: 'q5a',
        text: 'Local App Offline purely',
        ruleSnippet: 'STRICT RULE [BACKEND]: THIS IS A PURELY LOCAL APP. DO NOT INCLUDE ANY HTTP PACKAGES.',
      ),
      Choice(
        id: 'q5b',
        text: 'Firebase / Supabase',
        ruleSnippet: 'STRICT RULE [BACKEND]: USE BAAS SDK NATIVELY. WRITE STREAMS TO FIREBASE / SUPABASE DIRECTLY.',
      ),
    ],
  ),
  const Question(
    id: 'q6',
    text: 'Describe the UI Design expectations',
    choices: [
      Choice(
        id: 'q6a',
        text: 'Strict Material Design 3',
        ruleSnippet: 'STRICT RULE [UI]: STRICT MATERIAL DESIGN 3. USE DEFAULT FLUTTER WIDGETS. AVOID CUSTOM UI ELEMENTS TO PRIORITIZE SPEED.',
      ),
      Choice(
        id: 'q6b',
        text: 'Custom Heavy Aesthetic',
        ruleSnippet: 'STRICT RULE [UI]: BUILD HIGHLY CUSTOMIZED, METICULOUS UI. USE GLASSMORPHISM, NEON ACCENTS, AND CUSTOM SHADOWS. DO NOT RELY ON MATERIAL DEFAULTS.',
      ),
    ],
  ),
  const Question(
    id: 'q7',
    text: 'Localization Requirements?',
    choices: [
      Choice(
        id: 'q7a',
        text: 'Hardcoded Strings Only',
        ruleSnippet: 'STRICT RULE [L10N]: STRINGS CAN BE HARDCODED DIRECTLY IN UI. LOCALIZATION NOT REQUIRED TO OPTIMIZE DEVELOPMENT SPEED.',
      ),
      Choice(
        id: 'q7b',
        text: 'Multi-Language Arb',
        ruleSnippet: 'STRICT RULE [L10N]: EVERY STRING MUST BE MAPPED TO APPLOCALIZATIONS. NEVER HARDCODE ANY ENGLISH TEXT IN THE UI COMPONENTS.',
      ),
    ],
  ),
  const Question(
    id: 'q8',
    text: 'Hardware integrations required?',
    choices: [
      Choice(
        id: 'q8a',
        text: 'Software Only',
        ruleSnippet: 'STRICT RULE [HARDWARE]: SOFTWARE ONLY. NEVER INSTALL, REQUEST, OR CODE NATIVE PLATFORM CHANNELS/HARDWARE PACKAGES.',
      ),
      Choice(
        id: 'q8b',
        text: 'Device Sensors & Storage',
        ruleSnippet: 'STRICT RULE [HARDWARE]: ENABLE CAMERA/LOCATION/BLUETOOTH CHANNELS. NATIVE CAPABILITIES REQUIRED.',
      ),
    ],
  ),
  const Question(
    id: 'q9',
    text: 'What is the Testing Policy?',
    choices: [
      Choice(
        id: 'q9a',
        text: 'Strict TDD (Mandatory)',
        ruleSnippet: 'STRICT RULE [TESTING]: MANDATORY TEST-DRIVEN DEVELOPMENT (TDD). YOU MUST WRITE UNIT, WIDGET, AND INTEGRATION TESTS BEFORE THE NEXT ACTION. NO EXCUSES.',
      ),
      Choice(
        id: 'q9b',
        text: 'Write Code Now, Test Later',
        ruleSnippet: 'STRICT RULE [TESTING]: TESTS ARE LOWER PRIORITY THAN VELOCITY. WIDGET TESTS EXCLUDED. ONLY TEST VITAL BUSINESS LOGIC IF TIME PERMITS.',
      ),
    ],
  )
];
