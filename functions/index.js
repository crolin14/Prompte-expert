const functions = require('firebase-functions');
const admin = require('firebase-admin');
const { appCheck } = require('firebase-admin/app-check');

// Initialiser Firebase Admin
admin.initializeApp();

// Middleware App Check pour protéger les fonctions
const appCheckAssertion = async (req, res, next) => {
  const appCheckToken = req.body.appCheckToken;
  
  if (!appCheckToken) {
    console.error('App Check token manquant');
    res.status(401).json({ error: 'App Check token requis' });
    return;
  }

  try {
    // Vérifier le token App Check
    const appCheckClaims = await appCheck.verifyToken(appCheckToken);
    
    if (!appCheckClaims) {
      console.error('App Check token invalide');
      res.status(401).json({ error: 'App Check token invalide' });
      return;
    }

    // Ajouter les claims App Check à la requête
    req.appCheckClaims = appCheckClaims;
    next();
  } catch (error) {
    console.error('Erreur vérification App Check:', error);
    res.status(401).json({ error: 'App Check verification échouée' });
  }
};

// Fonction de génération de prompt avec App Check
exports.generatePrompt = functions.https.onRequest(async (req, res) => {
  // Appliquer le middleware App Check
  await appCheckAssertion(req, res, async () => {
    try {
      const { category, expertise, tags, context, constraints } = req.body;
      
      // Log la requête avec App Check
      console.log(`Génération prompt - Category: ${category}, Expertise: ${expertise}`);
      
      // Logique de génération (simplifiée pour l'exemple)
      const promptTemplate = getPromptTemplate(category, expertise);
      const generatedPrompt = buildPrompt(promptTemplate, context, tags, constraints);
      
      res.json({
        success: true,
        prompt: generatedPrompt,
        metadata: {
          category,
          expertise,
          tags,
          generatedAt: new Date().toISOString(),
          appCheckVerified: true
        }
      });
    } catch (error) {
      console.error('Erreur génération prompt:', error);
      res.status(500).json({ error: 'Erreur génération prompt' });
    }
  });
});

// Fonction d'analyse de prompt avec App Check
exports.analyzePrompt = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { prompt, analysisType } = req.body;
      
      console.log(`Analyse prompt - Type: ${analysisType}`);
      
      // Logique d'analyse (simplifiée)
      const analysis = analyzePromptContent(prompt, analysisType);
      
      res.json({
        success: true,
        analysis,
        metadata: {
          analysisType,
          analyzedAt: new Date().toISOString(),
          appCheckVerified: true
        }
      });
    } catch (error) {
      console.error('Erreur analyse prompt:', error);
      res.status(500).json({ error: 'Erreur analyse prompt' });
    }
  });
});

// Fonction de sauvegarde de template avec App Check
exports.savePromptTemplate = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { title, content, category, jobType, tags, isPremium } = req.body;
      
      console.log(`Sauvegarde template - Title: ${title}`);
      
      // Générer un ID unique
      const templateId = admin.firestore().collection('promptTemplates').doc().id;
      
      // Sauvegarder dans Firestore
      await admin.firestore().collection('promptTemplates').doc(templateId).set({
        title,
        content,
        category,
        jobType,
        tags,
        isPremium: isPremium || false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        appCheckVerified: true
      });
      
      res.json({
        success: true,
        templateId,
        message: 'Template sauvegardé avec succès'
      });
    } catch (error) {
      console.error('Erreur sauvegarde template:', error);
      res.status(500).json({ error: 'Erreur sauvegarde template' });
    }
  });
});

// Fonction pour obtenir les templates populaires avec App Check
exports.getPopularTemplates = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { category, limit = 10 } = req.body;
      
      console.log(`Récupération templates populaires - Category: ${category}`);
      
      let query = admin.firestore().collection('promptTemplates')
        .where('isPublic', '==', true)
        .orderBy('usageCount', 'desc')
        .limit(limit);
      
      if (category) {
        query = query.where('category', '==', category);
      }
      
      const snapshot = await query.get();
      const templates = snapshot.docs.map(doc => ({
        id: doc.id,
        ...doc.data()
      }));
      
      res.json({
        success: true,
        templates,
        metadata: {
          count: templates.length,
          category: category || 'all',
          appCheckVerified: true
        }
      });
    } catch (error) {
      console.error('Erreur récupération templates:', error);
      res.status(500).json({ error: 'Erreur récupération templates' });
    }
  });
});

// Fonction de signalement de prompt avec App Check
exports.reportPrompt = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { promptId, reason, reporterId } = req.body;
      
      console.log(`Signalement prompt - ID: ${promptId}, Reason: ${reason}`);
      
      // Sauvegarder le signalement
      await admin.firestore().collection('promptReports').add({
        promptId,
        reason,
        reporterId,
        reportedAt: admin.firestore.FieldValue.serverTimestamp(),
        appCheckVerified: true
      });
      
      res.json({
        success: true,
        message: 'Prompt signalé avec succès'
      });
    } catch (error) {
      console.error('Erreur signalement prompt:', error);
      res.status(500).json({ error: 'Erreur signalement prompt' });
    }
  });
});

// Fonction statistiques utilisateur avec App Check
exports.getUserStats = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { userId } = req.body;
      
      console.log(`Statistiques utilisateur - ID: ${userId}`);
      
      // Récupérer les statistiques depuis Firestore
      const userDoc = await admin.firestore().collection('users').doc(userId).get();
      const userData = userDoc.data();
      
      if (!userData) {
        return res.status(404).json({ error: 'Utilisateur non trouvé' });
      }
      
      const stats = {
        promptsCreated: userData.promptsCreated || 0,
        promptsUsed: userData.promptsUsed || 0,
        favoriteTags: userData.favoriteTags || [],
        joinDate: userData.joinDate,
        lastActive: userData.lastActive,
        appCheckVerified: true
      };
      
      res.json({
        success: true,
        stats
      });
    } catch (error) {
      console.error('Erreur statistiques utilisateur:', error);
      res.status(500).json({ error: 'Erreur statistiques utilisateur' });
    }
  });
});

// Fonction mise à jour préférences avec App Check
exports.updateUserPreferences = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { userId, preferences } = req.body;
      
      console.log(`Mise à jour préférences - ID: ${userId}`);
      
      await admin.firestore().collection('users').doc(userId).update({
        preferences: preferences,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        appCheckVerified: true
      });
      
      res.json({
        success: true,
        message: 'Préférences mises à jour'
      });
    } catch (error) {
      console.error('Erreur mise à jour préférences:', error);
      res.status(500).json({ error: 'Erreur mise à jour préférences' });
    }
  });
});

// Fonction export données utilisateur avec App Check
exports.exportUserData = functions.https.onRequest(async (req, res) => {
  await appCheckAssertion(req, res, async () => {
    try {
      const { userId, includePrompts, includeHistory, includePreferences } = req.body;
      
      console.log(`Export données utilisateur - ID: ${userId}`);
      
      const userDoc = await admin.firestore().collection('users').doc(userId).get();
      const userData = userDoc.data();
      
      if (!userData) {
        return res.status(404).json({ error: 'Utilisateur non trouvé' });
      }
      
      const exportData = {
        userId,
        exportedAt: new Date().toISOString(),
        appCheckVerified: true
      };
      
      // Inclure les données demandées
      if (includePrompts) {
        const promptsSnapshot = await admin.firestore()
          .collection('prompts')
          .where('userId', '==', userId)
          .get();
        
        exportData.prompts = promptsSnapshot.docs.map(doc => ({
          id: doc.id,
          ...doc.data()
        }));
      }
      
      if (includeHistory) {
        exportData.history = userData.history || [];
      }
      
      if (includePreferences) {
        exportData.preferences = userData.preferences || {};
      }
      
      res.json({
        success: true,
        data: exportData
      });
    } catch (error) {
      console.error('Erreur export données:', error);
      res.status(500).json({ error: 'Erreur export données' });
    }
  });
});

// NOUVELLE FONCTION : Traitement du prompt par l'IA (via OpenRouter)
    // Déclenchée automatiquement quand un document est créé dans "prompts" avec status "pending"
    exports.processAiPrompt = functions.firestore
    .document('users/{userId}/prompts/{promptId}')
    .onCreate(async (snap, context) => {
    const data = snap.data();

    // On ne traite que si le statut est "pending"
    if (data.status !== 'pending') return null;

    const skeleton = data.skeleton;
    const model = data.model || 'z-ai/glm-4.5-air:free';
    const promptId = context.params.promptId;

    console.log(`[processAiPrompt] Traitement du prompt ${promptId} avec le modèle ${model}`);

    try {
      // Récupération de la clé API (doit être configurée dans Firebase)
      // firebase functions:config:set openrouter.key="VOTRE_CLE"
      // OU via process.env.OPENROUTER_API_KEY
      const apiKey = process.env.OPENROUTER_API_KEY || functions.config().openrouter?.key;

      if (!apiKey) {
        throw new Error('Clé API OpenRouter non configurée sur le serveur.');
      }

      // Appel à OpenRouter via l'API standard Fetch (disponible dans Node 18+)
      const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${apiKey}`,
          'Content-Type': 'application/json',
          'HTTP-Referer': 'https://prompt-expert.web.app', // Facultatif
          'X-Title': 'Prompt Expert'
        },
        body: JSON.stringify({
          model: model,
          messages: [
            { role: 'user', content: skeleton }
          ]
        })
      });

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(`OpenRouter API Error: ${response.status} - ${errorText}`);
      }

      const result = await response.json();
      const generatedContent = result.choices[0].message.content;

      console.log(`[processAiPrompt] Succès pour ${promptId}`);

      // Mise à jour de Firestore avec le résultat
      return snap.ref.update({
        result: generatedContent,
        status: 'completed',
        processedAt: admin.firestore.FieldValue.serverTimestamp()
      });

    } catch (error) {
      console.error(`[processAiPrompt] Erreur pour ${promptId}:`, error);

      return snap.ref.update({
        status: 'error',
        errorMessage: error.message,
        processedAt: admin.firestore.FieldValue.serverTimestamp()
      });
    }
    });

    // Fonctions utilitaires
    function getPromptTemplate(category, expertise) {
  const templates = {
    developer: {
      technical: "En tant que développeur {expertise} senior, crée un prompt pour...",
      creative: "Développe un prompt créatif pour {context} avec les technologies {tags}..."
    },
    designer: {
      technical: "En tant que designer {expertise}, conçois un prompt pour...",
      creative: "Crée un brief design pour {context} en utilisant {tags}..."
    }
  };
  
  return templates[category]?.[expertise] || "Génère un prompt pour {context}";
}

function buildPrompt(template, context, tags, constraints) {
  let prompt = template.replace('{context}', context || 'développement web');
  prompt = prompt.replace('{tags}', tags?.join(', ') || '');
  prompt = prompt.replace('{expertise}', constraints?.expertise || 'général');
  
  // Ajouter les contraintes
  if (constraints?.length) {
    prompt += `\n\nContraintes: ${constraints.length === 'short' ? 'Concis' : 'Détaillé'}`;
  }
  
  if (constraints?.style) {
    prompt += `\n\nStyle: ${constraints.style}`;
  }
  
  return prompt;
}

function analyzePromptContent(prompt, analysisType) {
  const analyses = {
    complexity: calculateComplexity(prompt),
    clarity: calculateClarity(prompt),
    keywords: extractKeywords(prompt)
  };
  
  return analyses[analysisType] || { type: analysisType, score: 0.5 };
}

function calculateComplexity(prompt) {
  const words = prompt.split(' ').length;
  const sentences = prompt.split('.').length;
  
  return {
    score: words > 50 ? 'high' : words > 20 ? 'medium' : 'low',
    wordCount: words,
    sentenceCount: sentences
  };
}

function calculateClarity(prompt) {
  // Analyse simple de clarté
  const hasStructure = prompt.includes('Contexte') || prompt.includes('Objectif');
  const specificTerms = (prompt.match(/spécifique|précis|défini/gi) || []).length;
  
  return {
    score: hasStructure && specificTerms > 0 ? 'high' : 'medium',
    hasStructure,
    specificTerms
  };
}

function extractKeywords(prompt) {
  // Extraction simple de mots-clés
  const technicalTerms = ['API', 'base de données', 'interface', 'algorithme', 'framework'];
  const designTerms = ['design', 'interface', 'UX', 'couleurs', 'typographie'];
  
  const keywords = [];
  
  technicalTerms.forEach(term => {
    if (prompt.toLowerCase().includes(term.toLowerCase())) {
      keywords.push({ term, category: 'technical' });
    }
  });
  
  designTerms.forEach(term => {
    if (prompt.toLowerCase().includes(term.toLowerCase())) {
      keywords.push({ term, category: 'design' });
    }
  });
  
  return keywords;
}
