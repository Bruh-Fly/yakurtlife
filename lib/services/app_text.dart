import 'package:flutter/widgets.dart';

extension AppText on BuildContext {
  String tr(String english, String vietnamese) {
    final code = Localizations.localeOf(this).languageCode;
    if (code == 'vi') return vietnamese;
    if (code == 'en') return english;
    return _translations[english]?[code] ?? english;
  }
}

const _translations = <String, Map<String, String>>{
  'Today': {
    'es': 'Hoy',
    'fr': "Aujourd’hui",
    'zh': '今天',
    'hi': 'आज',
    'ar': 'اليوم'
  },
  'Summary': {
    'es': 'Resumen',
    'fr': 'Résumé',
    'zh': '总结',
    'hi': 'सारांश',
    'ar': 'الملخص'
  },
  'Details': {
    'es': 'Detalles',
    'fr': 'Détails',
    'zh': '详情',
    'hi': 'विवरण',
    'ar': 'التفاصيل'
  },
  'Eaten': {
    'es': 'Consumido',
    'fr': 'Consommé',
    'zh': '已摄入',
    'hi': 'खाया',
    'ar': 'المتناول'
  },
  'Remaining': {
    'es': 'Restante',
    'fr': 'Restant',
    'zh': '剩余',
    'hi': 'शेष',
    'ar': 'المتبقي'
  },
  'Burned': {
    'es': 'Quemado',
    'fr': 'Brûlé',
    'zh': '已消耗',
    'hi': 'जली कैलोरी',
    'ar': 'المحروق'
  },
  'Nutrition': {
    'es': 'Nutrición',
    'fr': 'Nutrition',
    'zh': '营养',
    'hi': 'पोषण',
    'ar': 'التغذية'
  },
  'More': {'es': 'Más', 'fr': 'Plus', 'zh': '更多', 'hi': 'और', 'ar': 'المزيد'},
  'Breakfast': {
    'es': 'Desayuno',
    'fr': 'Petit-déjeuner',
    'zh': '早餐',
    'hi': 'नाश्ता',
    'ar': 'الإفطار'
  },
  'Lunch': {
    'es': 'Almuerzo',
    'fr': 'Déjeuner',
    'zh': '午餐',
    'hi': 'दोपहर का भोजन',
    'ar': 'الغداء'
  },
  'Dinner': {
    'es': 'Cena',
    'fr': 'Dîner',
    'zh': '晚餐',
    'hi': 'रात का खाना',
    'ar': 'العشاء'
  },
  'Snacks': {
    'es': 'Tentempiés',
    'fr': 'Collations',
    'zh': '零食',
    'hi': 'नाश्ता',
    'ar': 'وجبات خفيفة'
  },
  'Fasting': {
    'es': 'Ayuno',
    'fr': 'Jeûne',
    'zh': '禁食',
    'hi': 'उपवास',
    'ar': 'الصيام'
  },
  'Go to Fasting': {
    'es': 'Ir al ayuno',
    'fr': 'Ouvrir le jeûne',
    'zh': '进入禁食',
    'hi': 'उपवास खोलें',
    'ar': 'ابدأ الصيام'
  },
  'Water': {'es': 'Agua', 'fr': 'Eau', 'zh': '饮水', 'hi': 'पानी', 'ar': 'الماء'},
  'Activities': {
    'es': 'Actividades',
    'fr': 'Activités',
    'zh': '活动',
    'hi': 'गतिविधियाँ',
    'ar': 'الأنشطة'
  },
  'Search': {
    'es': 'Buscar',
    'fr': 'Rechercher',
    'zh': '搜索',
    'hi': 'खोजें',
    'ar': 'بحث'
  },
  'Camera': {
    'es': 'Cámara',
    'fr': 'Caméra',
    'zh': '相机',
    'hi': 'कैमरा',
    'ar': 'الكاميرا'
  },
  'Barcode': {
    'es': 'Código de barras',
    'fr': 'Code-barres',
    'zh': '条形码',
    'hi': 'बारकोड',
    'ar': 'الباركود'
  },
  'Voice/Text': {
    'es': 'Voz/Texto',
    'fr': 'Voix/Texte',
    'zh': '语音/文字',
    'hi': 'आवाज़/पाठ',
    'ar': 'صوت/نص'
  },
  'Search food online': {
    'es': 'Buscar alimentos en línea',
    'fr': 'Rechercher des aliments',
    'zh': '在线搜索食物',
    'hi': 'खाना ऑनलाइन खोजें',
    'ar': 'ابحث عن الطعام'
  },
  'Settings': {
    'es': 'Ajustes',
    'fr': 'Paramètres',
    'zh': '设置',
    'hi': 'सेटिंग्स',
    'ar': 'الإعدادات'
  },
  'Preferences': {
    'es': 'Preferencias',
    'fr': 'Préférences',
    'zh': '偏好设置',
    'hi': 'प्राथमिकताएँ',
    'ar': 'التفضيلات'
  },
  'Language': {
    'es': 'Idioma',
    'fr': 'Langue',
    'zh': '语言',
    'hi': 'भाषा',
    'ar': 'اللغة'
  },
  'Active': {
    'es': 'Activo',
    'fr': 'Actif',
    'zh': '活跃',
    'hi': 'सक्रिय',
    'ar': 'نشط'
  },
  'Green Days': {
    'es': 'Días verdes',
    'fr': 'Jours verts',
    'zh': '达标日',
    'hi': 'ग्रीन दिन',
    'ar': 'أيام الالتزام'
  },
  'Weight': {
    'es': 'Peso',
    'fr': 'Poids',
    'zh': '体重',
    'hi': 'वज़न',
    'ar': 'الوزن'
  },
  'Share Your Success': {
    'es': 'Comparte tu progreso',
    'fr': 'Partagez vos progrès',
    'zh': '分享你的进步',
    'hi': 'अपनी प्रगति साझा करें',
    'ar': 'شارك إنجازك'
  },
  'View day details': {
    'es': 'Ver detalles del día',
    'fr': 'Voir les détails du jour',
    'zh': '查看每日详情',
    'hi': 'दिन का विवरण देखें',
    'ar': 'عرض تفاصيل اليوم'
  },
  'Diary': {
    'es': 'Diario',
    'fr': 'Journal',
    'zh': '日记',
    'hi': 'डायरी',
    'ar': 'يومياتي'
  },
  'Recipes': {
    'es': 'Recetas',
    'fr': 'Recettes',
    'zh': '食谱',
    'hi': 'रेसिपी',
    'ar': 'الوصفات'
  },
  'Profile': {
    'es': 'Perfil',
    'fr': 'Profil',
    'zh': '个人资料',
    'hi': 'प्रोफ़ाइल',
    'ar': 'الملف الشخصي'
  },
  'Pro': {'es': 'Pro', 'fr': 'Pro', 'zh': '专业版', 'hi': 'प्रो', 'ar': 'برو'},
  'Calories': {
    'es': 'Calorías',
    'fr': 'Calories',
    'zh': '卡路里',
    'hi': 'कैलोरी',
    'ar': 'السعرات'
  },
  'Carbs': {
    'es': 'Carbohidratos',
    'fr': 'Glucides',
    'zh': '碳水',
    'hi': 'कार्ब्स',
    'ar': 'الكربوهيدرات'
  },
  'Protein': {
    'es': 'Proteína',
    'fr': 'Protéines',
    'zh': '蛋白质',
    'hi': 'प्रोटीन',
    'ar': 'البروتين'
  },
  'Fat': {
    'es': 'Grasa',
    'fr': 'Lipides',
    'zh': '脂肪',
    'hi': 'वसा',
    'ar': 'الدهون'
  },
  'Goal': {
    'es': 'Objetivo',
    'fr': 'Objectif',
    'zh': '目标',
    'hi': 'लक्ष्य',
    'ar': 'الهدف'
  },
  'Meals': {
    'es': 'Comidas',
    'fr': 'Repas',
    'zh': '餐食',
    'hi': 'भोजन',
    'ar': 'الوجبات'
  },
  'Nutrition facts': {
    'es': 'Datos nutricionales',
    'fr': 'Valeurs nutritionnelles',
    'zh': '营养信息',
    'hi': 'पोषण तथ्य',
    'ar': 'حقائق التغذية'
  },
  'Track now': {
    'es': 'Registrar ahora',
    'fr': 'Suivre maintenant',
    'zh': '立即记录',
    'hi': 'अभी ट्रैक करें',
    'ar': 'سجّل الآن'
  },
  'Add more': {
    'es': 'Añadir más',
    'fr': 'Ajouter plus',
    'zh': '继续添加',
    'hi': 'और जोड़ें',
    'ar': 'أضف المزيد'
  },
  'Welcome to recipes!': {
    'es': '¡Bienvenido a las recetas!',
    'fr': 'Bienvenue dans les recettes !',
    'zh': '欢迎来到食谱！',
    'hi': 'रेसिपी में आपका स्वागत है!',
    'ar': 'مرحبًا بك في الوصفات!',
  },
  'Transform your cooking experience into a delightful and rewarding adventure.':
      {
    'es':
        'Convierte tu experiencia culinaria en una aventura divertida y gratificante.',
    'fr':
        'Transformez votre cuisine en une aventure agréable et enrichissante.',
    'zh': '让烹饪体验成为愉快而有收获的旅程。',
    'hi': 'खाना पकाने को एक आनंददायक और उपयोगी अनुभव बनाएं।',
    'ar': 'حوّل تجربة الطهي إلى رحلة ممتعة ومفيدة.',
  },
  'Let’s start by answering a few quick questions about your cooking habits and preferences.':
      {
    'es':
        'Empecemos con unas preguntas sobre tus hábitos y preferencias al cocinar.',
    'fr':
        'Commençons par quelques questions sur vos habitudes et préférences culinaires.',
    'zh': '先回答几个关于烹饪习惯和偏好的问题吧。',
    'hi': 'खाना पकाने की आदतों और पसंद के बारे में कुछ सवालों से शुरू करें।',
    'ar': 'لنبدأ ببعض الأسئلة عن عاداتك وتفضيلاتك في الطهي.',
  },
  'Get Started': {
    'es': 'Empezar',
    'fr': 'Commencer',
    'zh': '开始',
    'hi': 'शुरू करें',
    'ar': 'ابدأ',
  },
  'Show me recipes': {
    'es': 'Ver recetas',
    'fr': 'Afficher les recettes',
    'zh': '查看食谱',
    'hi': 'रेसिपी दिखाएं',
    'ar': 'اعرض الوصفات',
  },
  'Continue': {
    'es': 'Continuar',
    'fr': 'Continuer',
    'zh': '继续',
    'hi': 'जारी रखें',
    'ar': 'متابعة',
  },
  'What is your cooking level?': {
    'es': '¿Cuál es tu nivel de cocina?',
    'fr': 'Quel est votre niveau en cuisine ?',
    'zh': '你的烹饪水平如何？',
    'hi': 'आपका खाना पकाने का स्तर क्या है?',
    'ar': 'ما مستوى خبرتك في الطهي؟',
  },
  'How much time do you have?': {
    'es': '¿Cuánto tiempo tienes?',
    'fr': 'De combien de temps disposez-vous ?',
    'zh': '你有多少时间？',
    'hi': 'आपके पास कितना समय है?',
    'ar': 'كم من الوقت لديك؟',
  },
  'What kind of food do you prefer?': {
    'es': '¿Qué tipo de comida prefieres?',
    'fr': 'Quel type de cuisine préférez-vous ?',
    'zh': '你喜欢哪种食物？',
    'hi': 'आपको किस तरह का खाना पसंद है?',
    'ar': 'ما نوع الطعام الذي تفضله؟',
  },
  'You can change these preferences any time.': {
    'es': 'Puedes cambiar estas preferencias cuando quieras.',
    'fr': 'Vous pouvez modifier ces préférences à tout moment.',
    'zh': '你可以随时更改这些偏好。',
    'hi': 'आप इन प्राथमिकताओं को कभी भी बदल सकते हैं।',
    'ar': 'يمكنك تغيير هذه التفضيلات في أي وقت.',
  },
  'Beginner': {
    'es': 'Principiante',
    'fr': 'Débutant',
    'zh': '初学者',
    'hi': 'शुरुआती',
    'ar': 'مبتدئ',
  },
  'Home cook': {
    'es': 'Cocinero aficionado',
    'fr': 'Cuisine familiale',
    'zh': '家常烹饪',
    'hi': 'घरेलू रसोइया',
    'ar': 'طاهٍ منزلي',
  },
  'Confident': {
    'es': 'Avanzado',
    'fr': 'À l’aise',
    'zh': '熟练',
    'hi': 'आत्मविश्वासी',
    'ar': 'متمكن',
  },
  'I am learning the basics': {
    'es': 'Estoy aprendiendo lo básico',
    'fr': 'J’apprends les bases',
    'zh': '我正在学习基础知识',
    'hi': 'मैं बुनियादी बातें सीख रहा/रही हूँ',
    'ar': 'أتعلم الأساسيات',
  },
  'I cook familiar meals': {
    'es': 'Cocino platos que ya conozco',
    'fr': 'Je cuisine des plats familiers',
    'zh': '我会做熟悉的菜',
    'hi': 'मैं परिचित व्यंजन बनाता/बनाती हूँ',
    'ar': 'أطبخ أطباقًا مألوفة',
  },
  'I enjoy trying new techniques': {
    'es': 'Me gusta probar técnicas nuevas',
    'fr': 'J’aime essayer de nouvelles techniques',
    'zh': '我喜欢尝试新技巧',
    'hi': 'मुझे नई तकनीकें आज़माना पसंद है',
    'ar': 'أحب تجربة تقنيات جديدة',
  },
  'Under 20 min': {
    'es': 'Menos de 20 min',
    'fr': 'Moins de 20 min',
    'zh': '20分钟以内',
    'hi': '20 मिनट से कम',
    'ar': 'أقل من 20 دقيقة',
  },
  'Under 45 min': {
    'es': 'Menos de 45 min',
    'fr': 'Moins de 45 min',
    'zh': '45分钟以内',
    'hi': '45 मिनट से कम',
    'ar': 'أقل من 45 دقيقة',
  },
  'Any time': {
    'es': 'Cualquier duración',
    'fr': 'Sans limite',
    'zh': '不限时间',
    'hi': 'कोई भी समय',
    'ar': 'أي مدة',
  },
  'Quick recipes': {
    'es': 'Recetas rápidas',
    'fr': 'Recettes rapides',
    'zh': '快捷食谱',
    'hi': 'जल्दी बनने वाली रेसिपी',
    'ar': 'وصفات سريعة',
  },
  'A little more time': {
    'es': 'Un poco más de tiempo',
    'fr': 'Un peu plus de temps',
    'zh': '多花一点时间',
    'hi': 'थोड़ा अधिक समय',
    'ar': 'وقت أطول قليلًا',
  },
  'No time limit': {
    'es': 'Sin límite de tiempo',
    'fr': 'Sans limite de temps',
    'zh': '时间不限',
    'hi': 'समय की कोई सीमा नहीं',
    'ar': 'لا يوجد حد زمني',
  },
  'No preference': {
    'es': 'Sin preferencias',
    'fr': 'Aucune préférence',
    'zh': '没有偏好',
    'hi': 'कोई पसंद नहीं',
    'ar': 'بلا تفضيل',
  },
  'Show all recipes': {
    'es': 'Mostrar todas las recetas',
    'fr': 'Afficher toutes les recettes',
    'zh': '显示所有食谱',
    'hi': 'सभी रेसिपी दिखाएं',
    'ar': 'اعرض كل الوصفات',
  },
  'Vegetarian': {
    'es': 'Vegetariano',
    'fr': 'Végétarien',
    'zh': '素食',
    'hi': 'शाकाहारी',
    'ar': 'نباتي',
  },
  'Vegan': {
    'es': 'Vegano',
    'fr': 'Végétalien',
    'zh': '纯素',
    'hi': 'वीगन',
    'ar': 'نباتي صرف',
  },
  'Plant-forward ideas': {
    'es': 'Ideas con más vegetales',
    'fr': 'Idées riches en végétaux',
    'zh': '以植物为主的创意',
    'hi': 'पौधों पर आधारित सुझाव',
    'ar': 'أفكار تعتمد على النباتات',
  },
  'Plant-based recipes': {
    'es': 'Recetas vegetales',
    'fr': 'Recettes végétales',
    'zh': '植物性食谱',
    'hi': 'पौधों पर आधारित रेसिपी',
    'ar': 'وصفات نباتية',
  },
  'Popular Categories': {
    'es': 'Categorías populares',
    'fr': 'Catégories populaires',
    'zh': '热门类别',
    'hi': 'लोकप्रिय श्रेणियाँ',
    'ar': 'فئات شائعة',
  },
  'Explore by country': {
    'es': 'Explorar por país',
    'fr': 'Explorer par pays',
    'zh': '按国家探索',
    'hi': 'देश के अनुसार देखें',
    'ar': 'استكشف حسب البلد',
  },
  'Recipes from': {
    'es': 'Recetas de',
    'fr': 'Recettes de',
    'zh': '来自此地的食谱：',
    'hi': 'यहाँ के व्यंजन:',
    'ar': 'وصفات من',
  },
  'Search results': {
    'es': 'Resultados de búsqueda',
    'fr': 'Résultats de recherche',
    'zh': '搜索结果',
    'hi': 'खोज परिणाम',
    'ar': 'نتائج البحث',
  },
  'Discover': {
    'es': 'Descubrir',
    'fr': 'Découvrir',
    'zh': '发现',
    'hi': 'खोजें',
    'ar': 'اكتشف',
  },
  'Search recipes around the world': {
    'es': 'Buscar recetas de todo el mundo',
    'fr': 'Rechercher des recettes du monde entier',
    'zh': '搜索世界各地的食谱',
    'hi': 'दुनिया भर की रेसिपी खोजें',
    'ar': 'ابحث عن وصفات من العالم',
  },
  'Filter recipes by calories': {
    'es': 'Filtrar recetas por calorías',
    'fr': 'Filtrer par calories',
    'zh': '按热量筛选食谱',
    'hi': 'कैलोरी के अनुसार छाँटें',
    'ar': 'تصفية الوصفات حسب السعرات',
  },
  'View ingredients & method': {
    'es': 'Ver ingredientes y preparación',
    'fr': 'Voir les ingrédients et la préparation',
    'zh': '查看食材和做法',
    'hi': 'सामग्री और विधि देखें',
    'ar': 'عرض المكونات وطريقة التحضير',
  },
  'Filter by estimated calories': {
    'es': 'Filtrar por calorías estimadas',
    'fr': 'Filtrer selon les calories estimées',
    'zh': '按估算热量筛选',
    'hi': 'अनुमानित कैलोरी के अनुसार छाँटें',
    'ar': 'تصفية حسب السعرات المقدرة',
  },
  'Recipes without nutrition labels use a rough category estimate.': {
    'es': 'Las recetas sin datos nutricionales usan una estimación general.',
    'fr': 'Une estimation est utilisée sans données nutritionnelles.',
    'zh': '没有营养标签的食谱使用类别估算值。',
    'hi': 'पोषण जानकारी न होने पर श्रेणी का अनुमान दिखाया जाता है।',
    'ar': 'تستخدم الوصفات بلا بيانات غذائية تقديرًا تقريبيًا.',
  },
  'Enable calorie filter': {
    'es': 'Activar filtro de calorías',
    'fr': 'Activer le filtre calorique',
    'zh': '启用热量筛选',
    'hi': 'कैलोरी फ़िल्टर चालू करें',
    'ar': 'تفعيل تصفية السعرات',
  },
  'per serving': {
    'es': 'por porción',
    'fr': 'par portion',
    'zh': '每份',
    'hi': 'प्रति सर्विंग',
    'ar': 'لكل حصة',
  },
  'Reset': {
    'es': 'Restablecer',
    'fr': 'Réinitialiser',
    'zh': '重置',
    'hi': 'रीसेट',
    'ar': 'إعادة ضبط',
  },
  'Show recipes': {
    'es': 'Ver recetas',
    'fr': 'Afficher les recettes',
    'zh': '显示食谱',
    'hi': 'रेसिपी दिखाएं',
    'ar': 'اعرض الوصفات',
  },
  'Retry': {
    'es': 'Reintentar',
    'fr': 'Réessayer',
    'zh': '重试',
    'hi': 'फिर कोशिश करें',
    'ar': 'أعد المحاولة',
  },
  'No favorite recipes yet.': {
    'es': 'Aún no tienes recetas favoritas.',
    'fr': 'Aucune recette favorite pour le moment.',
    'zh': '还没有收藏的食谱。',
    'hi': 'अभी कोई पसंदीदा रेसिपी नहीं है।',
    'ar': 'لا توجد وصفات مفضلة بعد.',
  },
  'No recipes found.': {
    'es': 'No se encontraron recetas.',
    'fr': 'Aucune recette trouvée.',
    'zh': '没有找到食谱。',
    'hi': 'कोई रेसिपी नहीं मिली।',
    'ar': 'لم يتم العثور على وصفات.',
  },
  'Recipe details are unavailable.': {
    'es': 'Los detalles no están disponibles.',
    'fr': 'Les détails de la recette sont indisponibles.',
    'zh': '暂时无法获取食谱详情。',
    'hi': 'रेसिपी का विवरण उपलब्ध नहीं है।',
    'ar': 'تفاصيل الوصفة غير متاحة.',
  },
  'Translating recipe…': {
    'es': 'Traduciendo receta…',
    'fr': 'Traduction de la recette…',
    'zh': '正在翻译食谱…',
    'hi': 'रेसिपी का अनुवाद हो रहा है…',
    'ar': 'جارٍ ترجمة الوصفة…',
  },
  'Ingredients': {
    'es': 'Ingredientes',
    'fr': 'Ingrédients',
    'zh': '食材',
    'hi': 'सामग्री',
    'ar': 'المكونات',
  },
  'Cooking steps': {
    'es': 'Pasos de preparación',
    'fr': 'Étapes de préparation',
    'zh': '烹饪步骤',
    'hi': 'पकाने के चरण',
    'ar': 'خطوات الطهي',
  },
  'Source': {
    'es': 'Fuente',
    'fr': 'Source',
    'zh': '来源',
    'hi': 'स्रोत',
    'ar': 'المصدر',
  },
  'Add ingredients to basket': {
    'es': 'Añadir ingredientes a la cesta',
    'fr': 'Ajouter les ingrédients au panier',
    'zh': '将食材加入清单',
    'hi': 'सामग्री सूची में जोड़ें',
    'ar': 'أضف المكونات إلى السلة',
  },
  'Shopping basket': {
    'es': 'Lista de compras',
    'fr': 'Panier de courses',
    'zh': '购物清单',
    'hi': 'खरीदारी सूची',
    'ar': 'سلة التسوق',
  },
  'Clear': {
    'es': 'Vaciar',
    'fr': 'Vider',
    'zh': '清空',
    'hi': 'खाली करें',
    'ar': 'مسح',
  },
  'Add ingredients from a recipe to see them here.': {
    'es': 'Añade ingredientes de una receta para verlos aquí.',
    'fr': 'Ajoutez des ingrédients depuis une recette pour les voir ici.',
    'zh': '从食谱添加食材后，它们会显示在这里。',
    'hi': 'यहाँ देखने के लिए रेसिपी से सामग्री जोड़ें।',
    'ar': 'أضف مكونات من وصفة لتظهر هنا.',
  },
  'Recipe data by TheMealDB · nutrition values are not supplied for every recipe.':
      {
    'es':
        'Datos de TheMealDB · algunas recetas no incluyen valores nutricionales.',
    'fr':
        'Données TheMealDB · les valeurs nutritionnelles ne sont pas toujours disponibles.',
    'zh': '食谱来自 TheMealDB · 部分食谱未提供营养数据。',
    'hi': 'TheMealDB का डेटा · हर रेसिपी में पोषण जानकारी नहीं होती।',
    'ar': 'بيانات TheMealDB · قد لا تتوفر القيم الغذائية لكل وصفة.',
  },
  'Edit serving': {
    'es': 'Editar porción',
    'fr': 'Modifier la portion',
    'zh': '编辑份量',
    'hi': 'मात्रा बदलें',
    'ar': 'تعديل الحصة',
  },
  'Adjust the amount. Calories and macros scale with it.': {
    'es': 'Ajusta la cantidad; las calorías y macros se recalculan.',
    'fr': 'Modifiez la quantité : calories et macros seront recalculées.',
    'zh': '调整份量后，热量和营养素会按比例更新。',
    'hi': 'मात्रा बदलें; कैलोरी और मैक्रो उसी अनुपात में बदलेंगे।',
    'ar': 'عدّل الكمية وستتغير السعرات والعناصر الغذائية معها.',
  },
  'Amount': {
    'es': 'Cantidad',
    'fr': 'Quantité',
    'zh': '数量',
    'hi': 'मात्रा',
    'ar': 'الكمية',
  },
  'Unit': {
    'es': 'Unidad',
    'fr': 'Unité',
    'zh': '单位',
    'hi': 'इकाई',
    'ar': 'الوحدة',
  },
  'Approximate weight': {
    'es': 'Peso aproximado',
    'fr': 'Poids approximatif',
    'zh': '估计重量',
    'hi': 'अनुमानित वज़न',
    'ar': 'الوزن التقريبي',
  },
  'Save changes': {
    'es': 'Guardar cambios',
    'fr': 'Enregistrer',
    'zh': '保存更改',
    'hi': 'बदलाव सहेजें',
    'ar': 'حفظ التغييرات',
  },
  'Could not save the serving change.': {
    'es': 'No se pudo guardar la porción.',
    'fr': 'Impossible d’enregistrer la portion.',
    'zh': '无法保存份量更改。',
    'hi': 'मात्रा में बदलाव सहेजा नहीं जा सका।',
    'ar': 'تعذر حفظ تغيير الحصة.',
  },
  'Eggs': {'es': 'Huevos', 'fr': 'Œufs', 'zh': '鸡蛋', 'hi': 'अंडे', 'ar': 'بيض'},
  'Pieces': {
    'es': 'Unidades',
    'fr': 'Pièces',
    'zh': '个/块',
    'hi': 'टुकड़े',
    'ar': 'قطع',
  },
  'Serving': {
    'es': 'Porción',
    'fr': 'Portion',
    'zh': '份',
    'hi': 'सर्विंग',
    'ar': 'حصة',
  },
  'Cup': {'es': 'Taza', 'fr': 'Tasse', 'zh': '杯', 'hi': 'कप', 'ar': 'كوب'},
  'No food logged yet.': {
    'es': 'Aún no hay alimentos registrados.',
    'fr': 'Aucun aliment enregistré.',
    'zh': '还没有记录食物。',
    'hi': 'अभी कोई खाना दर्ज नहीं है।',
    'ar': 'لم يتم تسجيل طعام بعد.',
  },
  'No meals recorded for this day.': {
    'es': 'No hay comidas registradas este día.',
    'fr': 'Aucun repas enregistré ce jour-là.',
    'zh': '当天没有记录餐食。',
    'hi': 'इस दिन कोई भोजन दर्ज नहीं है।',
    'ar': 'لا توجد وجبات مسجلة لهذا اليوم.',
  },
  'Chicken': {
    'es': 'Pollo',
    'fr': 'Poulet',
    'zh': '鸡肉',
    'hi': 'चिकन',
    'ar': 'دجاج',
  },
  'Seafood': {
    'es': 'Mariscos',
    'fr': 'Fruits de mer',
    'zh': '海鲜',
    'hi': 'समुद्री भोजन',
    'ar': 'مأكولات بحرية',
  },
  'My Favorites': {
    'es': 'Mis favoritos',
    'fr': 'Mes favoris',
    'zh': '我的收藏',
    'hi': 'मेरे पसंदीदा',
    'ar': 'مفضلاتي',
  },
  'Recipe translation is unavailable; showing the original text.': {
    'es': 'La traducción no está disponible; se muestra el texto original.',
    'fr': 'Traduction indisponible ; le texte original est affiché.',
    'zh': '暂时无法翻译，当前显示原文。',
    'hi': 'अनुवाद उपलब्ध नहीं है; मूल सामग्री दिखाई जा रही है।',
    'ar': 'الترجمة غير متاحة؛ يتم عرض النص الأصلي.',
  },
  'Translation unavailable; showing the original.': {
    'es': 'Traducción no disponible; se muestra el original.',
    'fr': 'Traduction indisponible ; affichage de l’original.',
    'zh': '暂时无法翻译，正在显示原文。',
    'hi': 'अनुवाद उपलब्ध नहीं; मूल सामग्री दिखाई जा रही है।',
    'ar': 'الترجمة غير متاحة؛ يتم عرض النص الأصلي.',
  },
  'Recipe instructions provided by TheMealDB. Nutrition information may not be available.':
      {
    'es':
        'Instrucciones de TheMealDB. Puede que no haya información nutricional.',
    'fr':
        'Instructions de TheMealDB. Les informations nutritionnelles peuvent manquer.',
    'zh': '烹饪说明来自 TheMealDB。营养信息可能暂缺。',
    'hi': 'निर्देश TheMealDB से हैं। पोषण जानकारी उपलब्ध न भी हो सकती है।',
    'ar': 'تعليمات TheMealDB. قد لا تتوفر معلومات التغذية.',
  },
  'Tablespoons': {
    'es': 'Cucharadas',
    'fr': 'Cuillères à soupe',
    'zh': '汤匙',
    'hi': 'बड़े चम्मच',
    'ar': 'ملاعق كبيرة',
  },
  'Teaspoons': {
    'es': 'Cucharaditas',
    'fr': 'Cuillères à café',
    'zh': '茶匙',
    'hi': 'छोटे चम्मच',
    'ar': 'ملاعق صغيرة',
  },
  'American': {
    'es': 'Estadounidense',
    'fr': 'Américaine',
    'zh': '美国',
    'hi': 'अमेरिकी',
    'ar': 'أمريكي',
  },
  'British': {
    'es': 'Británica',
    'fr': 'Britannique',
    'zh': '英国',
    'hi': 'ब्रिटिश',
    'ar': 'بريطاني',
  },
  'Canadian': {
    'es': 'Canadiense',
    'fr': 'Canadienne',
    'zh': '加拿大',
    'hi': 'कनाडाई',
    'ar': 'كندي',
  },
  'Chinese': {
    'es': 'China',
    'fr': 'Chinoise',
    'zh': '中国',
    'hi': 'चीनी',
    'ar': 'صيني',
  },
  'Croatian': {
    'es': 'Croata',
    'fr': 'Croate',
    'zh': '克罗地亚',
    'hi': 'क्रोएशियाई',
    'ar': 'كرواتي',
  },
  'Dutch': {
    'es': 'Neerlandesa',
    'fr': 'Néerlandaise',
    'zh': '荷兰',
    'hi': 'डच',
    'ar': 'هولندي',
  },
  'Egyptian': {
    'es': 'Egipcia',
    'fr': 'Égyptienne',
    'zh': '埃及',
    'hi': 'मिस्री',
    'ar': 'مصري',
  },
  'Filipino': {
    'es': 'Filipina',
    'fr': 'Philippine',
    'zh': '菲律宾',
    'hi': 'फ़िलिपीनो',
    'ar': 'فلبيني',
  },
  'French': {
    'es': 'Francesa',
    'fr': 'Française',
    'zh': '法国',
    'hi': 'फ़्रांसीसी',
    'ar': 'فرنسي',
  },
  'Greek': {
    'es': 'Griega',
    'fr': 'Grecque',
    'zh': '希腊',
    'hi': 'यूनानी',
    'ar': 'يوناني',
  },
  'Indian': {
    'es': 'India',
    'fr': 'Indienne',
    'zh': '印度',
    'hi': 'भारतीय',
    'ar': 'هندي',
  },
  'Irish': {
    'es': 'Irlandesa',
    'fr': 'Irlandaise',
    'zh': '爱尔兰',
    'hi': 'आयरिश',
    'ar': 'أيرلندي',
  },
  'Italian': {
    'es': 'Italiana',
    'fr': 'Italienne',
    'zh': '意大利',
    'hi': 'इतालवी',
    'ar': 'إيطالي',
  },
  'Jamaican': {
    'es': 'Jamaiquina',
    'fr': 'Jamaïcaine',
    'zh': '牙买加',
    'hi': 'जमैका',
    'ar': 'جامايكي',
  },
  'Japanese': {
    'es': 'Japonesa',
    'fr': 'Japonaise',
    'zh': '日本',
    'hi': 'जापानी',
    'ar': 'ياباني',
  },
  'Kenyan': {
    'es': 'Keniana',
    'fr': 'Kényane',
    'zh': '肯尼亚',
    'hi': 'केन्याई',
    'ar': 'كيني',
  },
  'Malaysian': {
    'es': 'Malasia',
    'fr': 'Malaisienne',
    'zh': '马来西亚',
    'hi': 'मलेशियाई',
    'ar': 'ماليزي',
  },
  'Mexican': {
    'es': 'Mexicana',
    'fr': 'Mexicaine',
    'zh': '墨西哥',
    'hi': 'मैक्सिकन',
    'ar': 'مكسيكي',
  },
  'Moroccan': {
    'es': 'Marroquí',
    'fr': 'Marocaine',
    'zh': '摩洛哥',
    'hi': 'मोरक्को',
    'ar': 'مغربي',
  },
  'Polish': {
    'es': 'Polaca',
    'fr': 'Polonaise',
    'zh': '波兰',
    'hi': 'पोलिश',
    'ar': 'بولندي',
  },
  'Portuguese': {
    'es': 'Portuguesa',
    'fr': 'Portugaise',
    'zh': '葡萄牙',
    'hi': 'पुर्तगाली',
    'ar': 'برتغالي',
  },
  'Russian': {
    'es': 'Rusa',
    'fr': 'Russe',
    'zh': '俄罗斯',
    'hi': 'रूसी',
    'ar': 'روسي',
  },
  'Spanish': {
    'es': 'Española',
    'fr': 'Espagnole',
    'zh': '西班牙',
    'hi': 'स्पेनिश',
    'ar': 'إسباني',
  },
  'Thai': {
    'es': 'Tailandesa',
    'fr': 'Thaïlandaise',
    'zh': '泰国',
    'hi': 'थाई',
    'ar': 'تايلاندي',
  },
  'Tunisian': {
    'es': 'Tunecina',
    'fr': 'Tunisienne',
    'zh': '突尼斯',
    'hi': 'ट्यूनीशियाई',
    'ar': 'تونسي',
  },
  'Turkish': {
    'es': 'Turca',
    'fr': 'Turque',
    'zh': '土耳其',
    'hi': 'तुर्की',
    'ar': 'تركي',
  },
  'Ukrainian': {
    'es': 'Ucraniana',
    'fr': 'Ukrainienne',
    'zh': '乌克兰',
    'hi': 'यूक्रेनी',
    'ar': 'أوكراني',
  },
  'Vietnamese': {
    'es': 'Vietnamita',
    'fr': 'Vietnamienne',
    'zh': '越南',
    'hi': 'वियतनामी',
    'ar': 'فيتنامي',
  },
  'Could not reach the recipe catalog. Check your internet connection.': {
    'es': 'No se pudo conectar al catálogo. Comprueba tu conexión a Internet.',
    'fr':
        'Impossible de joindre le catalogue. Vérifiez votre connexion Internet.',
    'zh': '无法连接食谱目录，请检查网络连接。',
    'hi': 'रेसिपी सूची से कनेक्ट नहीं हो सका। इंटरनेट कनेक्शन जाँचें।',
    'ar': 'تعذر الوصول إلى قائمة الوصفات. تحقق من اتصال الإنترنت.',
  },
  'Could not load these recipes. Try again.': {
    'es': 'No se pudieron cargar estas recetas. Inténtalo de nuevo.',
    'fr': 'Impossible de charger ces recettes. Réessayez.',
    'zh': '无法加载这些食谱，请重试。',
    'hi': 'ये रेसिपी लोड नहीं हो सकीं। फिर कोशिश करें।',
    'ar': 'تعذر تحميل هذه الوصفات. حاول مرة أخرى.',
  },
  'Could not load this category. Try again.': {
    'es': 'No se pudo cargar esta categoría. Inténtalo de nuevo.',
    'fr': 'Impossible de charger cette catégorie. Réessayez.',
    'zh': '无法加载此类别，请重试。',
    'hi': 'यह श्रेणी लोड नहीं हो सकी। फिर कोशिश करें।',
    'ar': 'تعذر تحميل هذه الفئة. حاول مرة أخرى.',
  },
  'Online search is temporarily unavailable.': {
    'es': 'La búsqueda en línea no está disponible temporalmente.',
    'fr': 'La recherche en ligne est temporairement indisponible.',
    'zh': '在线搜索暂时不可用。',
    'hi': 'ऑनलाइन खोज अभी उपलब्ध नहीं है।',
    'ar': 'البحث عبر الإنترنت غير متاح مؤقتًا.',
  },
  'Account & goals': {
    'es': 'Cuenta y objetivos',
    'fr': 'Compte et objectifs',
    'zh': '账户与目标',
    'hi': 'खाता और लक्ष्य',
    'ar': 'الحساب والأهداف'
  },
  'Weight progress': {
    'es': 'Progreso del peso',
    'fr': 'Évolution du poids',
    'zh': '体重进度',
    'hi': 'वज़न की प्रगति',
    'ar': 'تقدم الوزن'
  },
  'Update': {
    'es': 'Actualizar',
    'fr': 'Mettre à jour',
    'zh': '更新',
    'hi': 'अपडेट करें',
    'ar': 'تحديث'
  },
  'Add your first weight to follow progress': {
    'es': 'Añade tu primer peso para seguir tu progreso',
    'fr': 'Ajoutez votre premier poids pour suivre vos progrès',
    'zh': '添加首次体重，开始追踪进度',
    'hi': 'प्रगति देखने के लिए अपना पहला वज़न जोड़ें',
    'ar': 'أضف وزنك الأول لمتابعة تقدمك'
  },
  'entries': {
    'es': 'registros',
    'fr': 'entrées',
    'zh': '次记录',
    'hi': 'प्रविष्टियाँ',
    'ar': 'إدخالات'
  },
  'Previous': {
    'es': 'Anterior',
    'fr': 'Précédent',
    'zh': '上次',
    'hi': 'पिछला',
    'ar': 'السابق'
  },
  'Weight is saved on this device.': {
    'es': 'El peso se guarda en este dispositivo.',
    'fr': 'Le poids est enregistré sur cet appareil.',
    'zh': '体重数据保存在此设备上。',
    'hi': 'वज़न इस डिवाइस पर सेव होता है।',
    'ar': 'يُحفظ الوزن على هذا الجهاز.'
  },
  'Daily goal': {
    'es': 'Objetivo diario',
    'fr': 'Objectif quotidien',
    'zh': '每日目标',
    'hi': 'दैनिक लक्ष्य',
    'ar': 'الهدف اليومي'
  },
  'Edit': {
    'es': 'Editar',
    'fr': 'Modifier',
    'zh': '编辑',
    'hi': 'बदलें',
    'ar': 'تعديل'
  },
  'Nutrition goals': {
    'es': 'Objetivos nutricionales',
    'fr': 'Objectifs nutritionnels',
    'zh': '营养目标',
    'hi': 'पोषण लक्ष्य',
    'ar': 'أهداف التغذية'
  },
  'Overview': {
    'es': 'Resumen',
    'fr': 'Aperçu',
    'zh': '概览',
    'hi': 'अवलोकन',
    'ar': 'نظرة عامة'
  },
  'Notifications, units and privacy': {
    'es': 'Notificaciones, unidades y privacidad',
    'fr': 'Notifications, unités et confidentialité',
    'zh': '通知、单位和隐私',
    'hi': 'सूचनाएँ, इकाइयाँ और गोपनीयता',
    'ar': 'الإشعارات والوحدات والخصوصية'
  },
  'About YakurtLife': {
    'es': 'Acerca de YakurtLife',
    'fr': 'À propos de YakurtLife',
    'zh': '关于 YakurtLife',
    'hi': 'YakurtLife के बारे में',
    'ar': 'حول YakurtLife'
  },
  'Your nutrition companion': {
    'es': 'Tu compañero de nutrición',
    'fr': 'Votre compagnon nutrition',
    'zh': '你的营养助手',
    'hi': 'आपका पोषण साथी',
    'ar': 'رفيقك الغذائي'
  },
  'Sign out on this device': {
    'es': 'Cerrar sesión en este dispositivo',
    'fr': 'Se déconnecter de cet appareil',
    'zh': '退出此设备上的账号',
    'hi': 'इस डिवाइस से साइन आउट करें',
    'ar': 'تسجيل الخروج من هذا الجهاز'
  },
  'Update weight': {
    'es': 'Actualizar peso',
    'fr': 'Mettre à jour le poids',
    'zh': '更新体重',
    'hi': 'वज़न अपडेट करें',
    'ar': 'تحديث الوزن'
  },
  'Calorie goal': {
    'es': 'Objetivo de calorías',
    'fr': 'Objectif calorique',
    'zh': '卡路里目标',
    'hi': 'कैलोरी लक्ष्य',
    'ar': 'هدف السعرات'
  },
  'Daily calories': {
    'es': 'Calorías diarias',
    'fr': 'Calories quotidiennes',
    'zh': '每日卡路里',
    'hi': 'दैनिक कैलोरी',
    'ar': 'السعرات اليومية'
  },
  'Sign out?': {
    'es': '¿Cerrar sesión?',
    'fr': 'Se déconnecter ?',
    'zh': '要退出登录吗？',
    'hi': 'साइन आउट करें?',
    'ar': 'هل تريد تسجيل الخروج؟'
  },
  'You can sign in again with Google any time.': {
    'es': 'Puedes volver a iniciar sesión con Google cuando quieras.',
    'fr': 'Vous pourrez vous reconnecter avec Google à tout moment.',
    'zh': '你可以随时重新使用 Google 登录。',
    'hi': 'आप कभी भी Google से फिर साइन इन कर सकते हैं।',
    'ar': 'يمكنك تسجيل الدخول مجددًا باستخدام Google في أي وقت.'
  },
  'Stay': {
    'es': 'Quedarme',
    'fr': 'Rester',
    'zh': '留下',
    'hi': 'रुकें',
    'ar': 'البقاء'
  },
  'Build healthy habits together': {
    'es': 'Creemos hábitos saludables juntos',
    'fr': 'Créons ensemble de bonnes habitudes',
    'zh': '一起养成健康习惯',
    'hi': 'मिलकर स्वस्थ आदतें बनाएँ',
    'ar': 'لننشئ عادات صحية معًا'
  },
  'Invite a friend to follow your goals': {
    'es': 'Invita a un amigo a seguir tus objetivos',
    'fr': 'Invitez un ami à suivre vos objectifs',
    'zh': '邀请朋友一起追踪目标',
    'hi': 'अपने लक्ष्यों के लिए किसी मित्र को आमंत्रित करें',
    'ar': 'ادعُ صديقًا لمتابعة أهدافك'
  },
  'Invite copied': {
    'es': 'Invitación copiada',
    'fr': 'Invitation copiée',
    'zh': '邀请已复制',
    'hi': 'निमंत्रण कॉपी किया गया',
    'ar': 'تم نسخ الدعوة'
  },
  'Invite': {
    'es': 'Invitar',
    'fr': 'Inviter',
    'zh': '邀请',
    'hi': 'आमंत्रित करें',
    'ar': 'دعوة'
  },
  'YakurtLife account': {
    'es': 'Cuenta de YakurtLife',
    'fr': 'Compte YakurtLife',
    'zh': 'YakurtLife 账号',
    'hi': 'YakurtLife खाता',
    'ar': 'حساب YakurtLife'
  },
  'Google connected': {
    'es': 'Google conectado',
    'fr': 'Google connecté',
    'zh': '已连接 Google',
    'hi': 'Google जुड़ा हुआ है',
    'ar': 'Google متصل'
  },
  'Energy': {
    'es': 'Energía',
    'fr': 'Énergie',
    'zh': '能量',
    'hi': 'ऊर्जा',
    'ar': 'الطاقة'
  },
  'kcal / day': {
    'es': 'kcal / día',
    'fr': 'kcal / jour',
    'zh': '千卡 / 天',
    'hi': 'किलो कैलोरी / दिन',
    'ar': 'سعرة / يوم'
  },
  'Foods logged': {
    'es': 'Alimentos registrados',
    'fr': 'Aliments enregistrés',
    'zh': '已记录食物',
    'hi': 'लॉग किए गए भोजन',
    'ar': 'الأطعمة المسجلة'
  },
  'Kcal today': {
    'es': 'Kcal hoy',
    'fr': 'Kcal aujourd’hui',
    'zh': '今日千卡',
    'hi': 'आज की कैलोरी',
    'ar': 'سعرات اليوم'
  },
  'steps': {'es': 'pasos', 'fr': 'pas', 'zh': '步', 'hi': 'कदम', 'ar': 'خطوات'},
  'kcal burned': {
    'es': 'kcal quemadas',
    'fr': 'kcal brûlées',
    'zh': '消耗千卡',
    'hi': 'कैलोरी बर्न',
    'ar': 'سعرة محروقة'
  },
  'Food diary': {
    'es': 'Diario de alimentos',
    'fr': 'Journal alimentaire',
    'zh': '饮食日志',
    'hi': 'भोजन डायरी',
    'ar': 'سجل الطعام'
  },
  'foods': {
    'es': 'alimentos',
    'fr': 'aliments',
    'zh': '种食物',
    'hi': 'खाद्य पदार्थ',
    'ar': 'أطعمة'
  },
  'Weight goal': {
    'es': 'Objetivo de peso',
    'fr': 'Objectif de poids',
    'zh': '体重目标',
    'hi': 'वज़न लक्ष्य',
    'ar': 'هدف الوزن'
  },
  'Discover YakurtLife Pro': {
    'es': 'Descubre YakurtLife Pro',
    'fr': 'Découvrez YakurtLife Pro',
    'zh': '了解 YakurtLife Pro',
    'hi': 'YakurtLife Pro देखें',
    'ar': 'اكتشف YakurtLife Pro'
  },
  'Plans and recipes made for you': {
    'es': 'Planes y recetas para ti',
    'fr': 'Des plans et recettes pour vous',
    'zh': '为你打造的计划和食谱',
    'hi': 'आपके लिए योजनाएँ और रेसिपी',
    'ar': 'خطط ووصفات تناسبك'
  },
  'No food logged today yet': {
    'es': 'Aún no has registrado alimentos hoy',
    'fr': 'Aucun aliment enregistré aujourd’hui',
    'zh': '今天还没有记录食物',
    'hi': 'आज अभी तक कोई भोजन लॉग नहीं किया',
    'ar': 'لم تسجل طعامًا اليوم بعد'
  },
  'No food logged on this day': {
    'es': 'No hay alimentos registrados este día',
    'fr': 'Aucun aliment enregistré ce jour-là',
    'zh': '这一天没有记录食物',
    'hi': 'इस दिन कोई भोजन लॉग नहीं किया गया',
    'ar': 'لم يتم تسجيل طعام في هذا اليوم'
  },
  'Tap + in Nutrition to log your first meal.': {
    'es': 'Toca + en Nutrición para registrar tu primera comida.',
    'fr': 'Touchez + dans Nutrition pour enregistrer votre premier repas.',
    'zh': '点按营养页面中的 + 记录第一餐。',
    'hi': 'पहला भोजन लॉग करने के लिए पोषण में + दबाएँ।',
    'ar': 'اضغط على + في التغذية لتسجيل وجبتك الأولى.'
  },
  'Streak & diamonds': {
    'es': 'Racha y diamantes',
    'fr': 'Série et diamants',
    'zh': '连续记录与钻石',
    'hi': 'स्ट्रीक और हीरे',
    'ar': 'السلسلة والماس'
  },
  'Your next milestone': {
    'es': 'Tu próximo hito',
    'fr': 'Votre prochain objectif',
    'zh': '下一个里程碑',
    'hi': 'आपका अगला पड़ाव',
    'ar': 'إنجازك التالي'
  },
  'This week': {
    'es': 'Esta semana',
    'fr': 'Cette semaine',
    'zh': '本周',
    'hi': 'इस सप्ताह',
    'ar': 'هذا الأسبوع'
  },
  'Today’s diamond chests': {
    'es': 'Cofres de diamantes de hoy',
    'fr': 'Coffres de diamants du jour',
    'zh': '今日钻石宝箱',
    'hi': 'आज के डायमंड चेस्ट',
    'ar': 'صناديق الماس اليوم'
  },
  'Streak shop': {
    'es': 'Tienda de rachas',
    'fr': 'Boutique des séries',
    'zh': '连续记录商店',
    'hi': 'स्ट्रीक शॉप',
    'ar': 'متجر السلسلة'
  },
  'day streak': {
    'es': 'días seguidos',
    'fr': 'jours consécutifs',
    'zh': '天连续记录',
    'hi': 'दिन की स्ट्रीक',
    'ar': 'أيام متتالية'
  },
  'Longest streak': {
    'es': 'Racha más larga',
    'fr': 'Plus longue série',
    'zh': '最长连续记录',
    'hi': 'सबसे लंबी स्ट्रीक',
    'ar': 'أطول سلسلة'
  },
  'days': {'es': 'días', 'fr': 'jours', 'zh': '天', 'hi': 'दिन', 'ar': 'أيام'},
  'Log breakfast, lunch or dinner to unlock a chest. Claim it to save your diamonds.':
      {
    'es':
        'Registra el desayuno, almuerzo o cena para abrir un cofre. Reclámalo para guardar tus diamantes.',
    'fr':
        'Enregistrez le petit-déjeuner, le déjeuner ou le dîner pour ouvrir un coffre. Réclamez-le pour conserver vos diamants.',
    'zh': '记录早餐、午餐或晚餐即可解锁宝箱。点击领取以保存钻石。',
    'hi':
        'चेस्ट खोलने के लिए नाश्ता, दोपहर या रात का खाना लॉग करें। हीरे पाने के लिए दावा करें।',
    'ar': 'سجل الإفطار أو الغداء أو العشاء لفتح صندوق. استلمه لحفظ الماسات.'
  },
  'Morning Boost Chest': {
    'es': 'Cofre de energía matutina',
    'fr': 'Coffre énergie du matin',
    'zh': '晨间活力宝箱',
    'hi': 'सुबह की ऊर्जा चेस्ट',
    'ar': 'صندوق نشاط الصباح'
  },
  'Midday Balance Chest': {
    'es': 'Cofre de equilibrio del mediodía',
    'fr': 'Coffre équilibre de midi',
    'zh': '午间平衡宝箱',
    'hi': 'दोपहर संतुलन चेस्ट',
    'ar': 'صندوق توازن منتصف اليوم'
  },
  'Evening Energy Chest': {
    'es': 'Cofre de energía nocturna',
    'fr': 'Coffre énergie du soir',
    'zh': '晚间活力宝箱',
    'hi': 'शाम की ऊर्जा चेस्ट',
    'ar': 'صندوق طاقة المساء'
  },
  'Log breakfast to unlock.': {
    'es': 'Registra el desayuno para desbloquearlo.',
    'fr': 'Enregistrez le petit-déjeuner pour le débloquer.',
    'zh': '记录早餐即可解锁。',
    'hi': 'अनलॉक करने के लिए नाश्ता लॉग करें।',
    'ar': 'سجل الإفطار لفتحه.'
  },
  'Log lunch or a snack to unlock.': {
    'es': 'Registra el almuerzo o un tentempié para desbloquearlo.',
    'fr': 'Enregistrez le déjeuner ou une collation pour le débloquer.',
    'zh': '记录午餐或加餐即可解锁。',
    'hi': 'अनलॉक करने के लिए दोपहर का खाना या स्नैक लॉग करें।',
    'ar': 'سجل الغداء أو وجبة خفيفة لفتحه.'
  },
  'Log dinner to unlock.': {
    'es': 'Registra la cena para desbloquearlo.',
    'fr': 'Enregistrez le dîner pour le débloquer.',
    'zh': '记录晚餐即可解锁。',
    'hi': 'अनलॉक करने के लिए रात का खाना लॉग करें।',
    'ar': 'سجل العشاء لفتحه.'
  },
  'Claimed · 5 diamonds': {
    'es': 'Reclamado · 5 diamantes',
    'fr': 'Récupéré · 5 diamants',
    'zh': '已领取 · 5 颗钻石',
    'hi': 'दावा किया · 5 हीरे',
    'ar': 'تم الاستلام · ٥ ماسات'
  },
  'Claim 5 diamonds': {
    'es': 'Reclamar 5 diamantes',
    'fr': 'Récupérer 5 diamants',
    'zh': '领取 5 颗钻石',
    'hi': '5 हीरे पाएँ',
    'ar': 'استلم ٥ ماسات'
  },
  'Collected': {
    'es': 'Recogido',
    'fr': 'Collecté',
    'zh': '已收集',
    'hi': 'एकत्र किया',
    'ar': 'تم الجمع'
  },
  'Locked': {
    'es': 'Bloqueado',
    'fr': 'Verrouillé',
    'zh': '未解锁',
    'hi': 'लॉक है',
    'ar': 'مقفل'
  },
  'Streak shield': {
    'es': 'Escudo de racha',
    'fr': 'Bouclier de série',
    'zh': '连续记录护盾',
    'hi': 'स्ट्रीक शील्ड',
    'ar': 'درع السلسلة'
  },
  'Protect your streak through one missed day.': {
    'es': 'Protege tu racha si te saltas un día.',
    'fr': 'Protège votre série après une journée manquée.',
    'zh': '漏记一天时保护你的连续记录。',
    'hi': 'एक दिन छूटने पर अपनी स्ट्रीक बचाएँ।',
    'ar': 'احمِ سلسلتك عند تفويت يوم واحد.'
  },
  'Owned': {
    'es': 'En posesión',
    'fr': 'Possédés',
    'zh': '持有',
    'hi': 'मौजूद',
    'ar': 'المملوك'
  },
  'Get': {
    'es': 'Obtener',
    'fr': 'Obtenir',
    'zh': '获取',
    'hi': 'पाएँ',
    'ar': 'احصل'
  },
  'A little more support for your goals': {
    'es': 'Un poco más de apoyo para tus objetivos',
    'fr': 'Un peu plus de soutien pour vos objectifs',
    'zh': '为你的目标再添一份助力',
    'hi': 'आपके लक्ष्यों के लिए थोड़ा और सहारा',
    'ar': 'مزيد من الدعم لأهدافك'
  },
  'Simple nutrition tracking, with more room to grow.': {
    'es': 'Control nutricional sencillo y más espacio para avanzar.',
    'fr': 'Un suivi nutritionnel simple pour progresser davantage.',
    'zh': '轻松记录营养，陪伴习惯成长。',
    'hi': 'आसान पोषण ट्रैकिंग और आगे बढ़ने की अधिक गुंजाइश।',
    'ar': 'تتبع بسيط للتغذية ومساحة أكبر للتقدم.'
  },
  'Monthly plan': {
    'es': 'Plan mensual',
    'fr': 'Offre mensuelle',
    'zh': '月度方案',
    'hi': 'मासिक योजना',
    'ar': 'الخطة الشهرية'
  },
  'Cancel anytime': {
    'es': 'Cancela cuando quieras',
    'fr': 'Résiliation à tout moment',
    'zh': '可随时取消',
    'hi': 'कभी भी रद्द करें',
    'ar': 'يمكن الإلغاء في أي وقت'
  },
  '/ month': {
    'es': '/ mes',
    'fr': '/ mois',
    'zh': '/ 月',
    'hi': '/ माह',
    'ar': '/ شهر'
  },
  '30 AI food scans each day': {
    'es': '30 análisis de comida con IA al día',
    'fr': '30 analyses de repas par IA par jour',
    'zh': '每天 30 次 AI 食物分析',
    'hi': 'हर दिन 30 AI भोजन स्कैन',
    'ar': '٣٠ تحليلًا للطعام بالذكاء الاصطناعي يوميًا'
  },
  'Recipes in your language': {
    'es': 'Recetas en tu idioma',
    'fr': 'Recettes dans votre langue',
    'zh': '以你的语言查看食谱',
    'hi': 'अपनी भाषा में रेसिपी',
    'ar': 'وصفات بلغتك'
  },
  'Keep translations and nutrition guidance together.': {
    'es': 'Traducciones y consejos nutricionales en un solo lugar.',
    'fr': 'Traductions et conseils nutritionnels réunis.',
    'zh': '翻译和营养建议一目了然。',
    'hi': 'अनुवाद और पोषण मार्गदर्शन एक जगह।',
    'ar': 'اجمع الترجمات وإرشادات التغذية في مكان واحد.'
  },
  'Restore across devices': {
    'es': 'Restaurar en otros dispositivos',
    'fr': 'Restaurer sur vos appareils',
    'zh': '在其他设备恢复订阅',
    'hi': 'अन्य डिवाइस पर बहाल करें',
    'ar': 'استعد الاشتراك على أجهزتك الأخرى'
  },
  'Pro follows your YakurtLife account.': {
    'es': 'Pro está vinculado a tu cuenta de YakurtLife.',
    'fr': 'Pro est associé à votre compte YakurtLife.',
    'zh': 'Pro 权益与你的 YakurtLife 账号关联。',
    'hi': 'Pro आपके YakurtLife खाते से जुड़ा है।',
    'ar': 'يرتبط Pro بحساب YakurtLife الخاص بك.'
  },
  'The subscription is not available yet. It must be created in Play Console and installed from a Play testing track.':
      {
    'es':
        'La suscripción aún no está disponible. Créala en Play Console e instala la app desde una pista de prueba de Play.',
    'fr':
        'L’abonnement n’est pas encore disponible. Créez-le dans Play Console et installez l’application depuis un canal de test Play.',
    'zh': '订阅暂不可用。请先在 Play Console 创建，并通过 Play 测试渠道安装应用。',
    'hi':
        'सदस्यता अभी उपलब्ध नहीं है। इसे Play Console में बनाएँ और Play टेस्ट ट्रैक से ऐप इंस्टॉल करें।',
    'ar':
        'الاشتراك غير متاح بعد. أنشئه في Play Console وثبّت التطبيق من مسار اختبار Play.'
  },
  'Google Play billing is unavailable on this device.': {
    'es': 'Google Play Billing no está disponible en este dispositivo.',
    'fr': 'Google Play Billing est indisponible sur cet appareil.',
    'zh': '此设备无法使用 Google Play 结算。',
    'hi': 'इस डिवाइस पर Google Play बिलिंग उपलब्ध नहीं है।',
    'ar': 'فواتير Google Play غير متاحة على هذا الجهاز.'
  },
  '3 day milestone': {
    'es': 'Hito de 3 días',
    'fr': 'Objectif de 3 jours',
    'zh': '连续 3 天里程碑',
    'hi': '3 दिन का पड़ाव',
    'ar': 'إنجاز ٣ أيام'
  },
  '7 day milestone': {
    'es': 'Hito de 7 días',
    'fr': 'Objectif de 7 jours',
    'zh': '连续 7 天里程碑',
    'hi': '7 दिन का पड़ाव',
    'ar': 'إنجاز ٧ أيام'
  },
  '14 day milestone': {
    'es': 'Hito de 14 días',
    'fr': 'Objectif de 14 jours',
    'zh': '连续 14 天里程碑',
    'hi': '14 दिन का पड़ाव',
    'ar': 'إنجاز ١٤ يومًا'
  },
  '30 day milestone': {
    'es': 'Hito de 30 días',
    'fr': 'Objectif de 30 jours',
    'zh': '连续 30 天里程碑',
    'hi': '30 दिन का पड़ाव',
    'ar': 'إنجاز ٣٠ يومًا'
  },
  '60 day milestone': {
    'es': 'Hito de 60 días',
    'fr': 'Objectif de 60 jours',
    'zh': '连续 60 天里程碑',
    'hi': '60 दिन का पड़ाव',
    'ar': 'إنجاز ٦٠ يومًا'
  },
  '100 day milestone': {
    'es': 'Hito de 100 días',
    'fr': 'Objectif de 100 jours',
    'zh': '连续 100 天里程碑',
    'hi': '100 दिन का पड़ाव',
    'ar': 'إنجاز ١٠٠ يوم'
  },
  'Reach 3 days to earn 10 diamonds': {
    'es': 'Alcanza 3 días y gana 10 diamantes',
    'fr': 'Atteignez 3 jours et gagnez 10 diamants',
    'zh': '连续记录 3 天可获得 10 颗钻石',
    'hi': '3 दिन पूरे करें और 10 हीरे पाएँ',
    'ar': 'أكمل ٣ أيام لتحصل على ١٠ ماسات'
  },
  'Reach 7 days to earn 25 diamonds': {
    'es': 'Alcanza 7 días y gana 25 diamantes',
    'fr': 'Atteignez 7 jours et gagnez 25 diamants',
    'zh': '连续记录 7 天可获得 25 颗钻石',
    'hi': '7 दिन पूरे करें और 25 हीरे पाएँ',
    'ar': 'أكمل ٧ أيام لتحصل على ٢٥ ماسة'
  },
  'Reach 14 days to earn 50 diamonds': {
    'es': 'Alcanza 14 días y gana 50 diamantes',
    'fr': 'Atteignez 14 jours et gagnez 50 diamants',
    'zh': '连续记录 14 天可获得 50 颗钻石',
    'hi': '14 दिन पूरे करें और 50 हीरे पाएँ',
    'ar': 'أكمل ١٤ يومًا لتحصل على ٥٠ ماسة'
  },
  'Reach 30 days to earn 100 diamonds': {
    'es': 'Alcanza 30 días y gana 100 diamantes',
    'fr': 'Atteignez 30 jours et gagnez 100 diamants',
    'zh': '连续记录 30 天可获得 100 颗钻石',
    'hi': '30 दिन पूरे करें और 100 हीरे पाएँ',
    'ar': 'أكمل ٣٠ يومًا لتحصل على ١٠٠ ماسة'
  },
  'Reach 60 days to earn 200 diamonds': {
    'es': 'Alcanza 60 días y gana 200 diamantes',
    'fr': 'Atteignez 60 jours et gagnez 200 diamants',
    'zh': '连续记录 60 天可获得 200 颗钻石',
    'hi': '60 दिन पूरे करें और 200 हीरे पाएँ',
    'ar': 'أكمل ٦٠ يومًا لتحصل على ٢٠٠ ماسة'
  },
  'Reach 100 days to earn 400 diamonds': {
    'es': 'Alcanza 100 días y gana 400 diamantes',
    'fr': 'Atteignez 100 jours et gagnez 400 diamants',
    'zh': '连续记录 100 天可获得 400 颗钻石',
    'hi': '100 दिन पूरे करें और 400 हीरे पाएँ',
    'ar': 'أكمل ١٠٠ يوم لتحصل على ٤٠٠ ماسة'
  },
  'Track a food to keep your streak alive!': {
    'es': 'Registra un alimento para mantener tu racha.',
    'fr': 'Enregistrez un aliment pour préserver votre série.',
    'zh': '记录一道食物，保持连续记录！',
    'hi': 'स्ट्रीक बनाए रखने के लिए भोजन लॉग करें!',
    'ar': 'سجل طعامًا لتحافظ على سلسلتك!'
  },
  'You logged food today — keep it going!': {
    'es': 'Ya registraste comida hoy. ¡Sigue así!',
    'fr': 'Vous avez enregistré un repas aujourd’hui. Continuez !',
    'zh': '今天已记录食物，继续保持！',
    'hi': 'आज भोजन लॉग कर लिया — जारी रखें!',
    'ar': 'سجلت طعامًا اليوم — واصل!'
  },
  'Come back tomorrow for another flame.': {
    'es': 'Vuelve mañana para sumar otro día.',
    'fr': 'Revenez demain pour ajouter un jour.',
    'zh': '明天再来点亮下一朵火焰。',
    'hi': 'एक और दिन जोड़ने के लिए कल वापस आएँ।',
    'ar': 'عد غدًا لإضافة يوم آخر.'
  },
  'One food entry a day keeps your flame glowing.': {
    'es': 'Registra un alimento al día para mantener viva la llama.',
    'fr': 'Enregistrez un aliment par jour pour garder la flamme allumée.',
    'zh': '每天记录一份食物，让火焰持续燃烧。',
    'hi': 'लौ जलती रखने के लिए रोज़ एक भोजन लॉग करें।',
    'ar': 'سجل طعامًا كل يوم لتبقى الشعلة متقدة.'
  },
  '5 diamonds added to your shop balance!': {
    'es': '¡Se añadieron 5 diamantes a tu saldo!',
    'fr': '5 diamants ont été ajoutés à votre solde !',
    'zh': '已将 5 颗钻石加入余额！',
    'hi': 'आपके बैलेंस में 5 हीरे जोड़े गए!',
    'ar': 'تمت إضافة ٥ ماسات إلى رصيدك!'
  },
  'Streak shield added to your inventory.': {
    'es': 'El escudo de racha se añadió a tu inventario.',
    'fr': 'Le bouclier de série a été ajouté à votre inventaire.',
    'zh': '连续记录护盾已加入库存。',
    'hi': 'स्ट्रीक शील्ड आपके इन्वेंट्री में जोड़ी गई।',
    'ar': 'تمت إضافة درع السلسلة إلى مخزونك.'
  },
  'You can keep up to 2 shields.': {
    'es': 'Puedes tener hasta 2 escudos.',
    'fr': 'Vous pouvez conserver jusqu’à 2 boucliers.',
    'zh': '最多可持有 2 个护盾。',
    'hi': 'आप अधिकतम 2 शील्ड रख सकते हैं।',
    'ar': 'يمكنك الاحتفاظ بدرعين كحد أقصى.'
  },
  'You need 60 diamonds to get a shield.': {
    'es': 'Necesitas 60 diamantes para obtener un escudo.',
    'fr': 'Il vous faut 60 diamants pour obtenir un bouclier.',
    'zh': '需要 60 颗钻石才能兑换护盾。',
    'hi': 'शील्ड पाने के लिए 60 हीरे चाहिए।',
    'ar': 'تحتاج إلى ٦٠ ماسة للحصول على درع.'
  },
  'Rewards are saved on this device. A shield is a one-day streak save and is used automatically after one missed day.':
      {
    'es':
        'Las recompensas se guardan en este dispositivo. El escudo protege tu racha durante un día perdido y se usa automáticamente.',
    'fr':
        'Les récompenses sont enregistrées sur cet appareil. Le bouclier protège votre série après un jour manqué et s’utilise automatiquement.',
    'zh': '奖励保存在此设备上。护盾会在漏记一天时自动使用，保护连续记录。',
    'hi':
        'इनाम इस डिवाइस पर सेव होते हैं। एक दिन छूटने पर शील्ड अपने आप स्ट्रीक बचाती है।',
    'ar':
        'تُحفظ المكافآت على هذا الجهاز. يحمي الدرع سلسلتك تلقائيًا عند تفويت يوم واحد.'
  },
  'Target price. Google Play will show your local price when billing is set up.':
      {
    'es':
        'Precio previsto. Google Play mostrará el precio local al configurar los pagos.',
    'fr':
        'Prix indicatif. Google Play affichera votre prix local une fois le paiement configuré.',
    'zh': '目标价格。设置付款后，Google Play 会显示当地价格。',
    'hi':
        'लक्षित मूल्य। बिलिंग सेटअप के बाद Google Play स्थानीय मूल्य दिखाएगा।',
    'ar': 'السعر المستهدف. سيعرض Google Play سعرك المحلي بعد إعداد الفوترة.'
  },
  'Free includes': {
    'es': 'El plan gratuito incluye',
    'fr': 'L’offre gratuite comprend',
    'zh': '免费版包含',
    'hi': 'मुफ़्त में शामिल हैं',
    'ar': 'تتضمن الخطة المجانية'
  },
  'scans per day': {
    'es': 'análisis al día',
    'fr': 'analyses par jour',
    'zh': '次分析 / 天',
    'hi': 'स्कैन प्रतिदिन',
    'ar': 'عمليات تحليل يوميًا'
  },
  'Cancel': {
    'es': 'Cancelar',
    'fr': 'Annuler',
    'zh': '取消',
    'hi': 'रद्द करें',
    'ar': 'إلغاء'
  },
  'Save': {
    'es': 'Guardar',
    'fr': 'Enregistrer',
    'zh': '保存',
    'hi': 'सहेजें',
    'ar': 'حفظ'
  },
  'Sign out': {
    'es': 'Cerrar sesión',
    'fr': 'Se déconnecter',
    'zh': '退出登录',
    'hi': 'साइन आउट करें',
    'ar': 'تسجيل الخروج'
  },
  'Yesterday': {
    'es': 'Ayer',
    'fr': 'Hier',
    'zh': '昨天',
    'hi': 'कल',
    'ar': 'أمس'
  },
  'Pro is active': {
    'es': 'Pro está activo',
    'fr': 'Pro est actif',
    'zh': 'Pro 已启用',
    'hi': 'Pro सक्रिय है',
    'ar': 'Pro نشط'
  },
  'Subscription verified': {
    'es': 'Suscripción verificada',
    'fr': 'Abonnement vérifié',
    'zh': '订阅已验证',
    'hi': 'सदस्यता सत्यापित',
    'ar': 'تم التحقق من الاشتراك'
  },
  'Restore purchases': {
    'es': 'Restaurar compras',
    'fr': 'Restaurer les achats',
    'zh': '恢复购买',
    'hi': 'खरीदारी बहाल करें',
    'ar': 'استعادة المشتريات'
  },
};
