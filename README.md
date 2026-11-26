# 🌳 L'Arbre de la Reconnaissance (version en ligne, temps réel)

Site statique (un seul `index.html`) publié sur **GitHub Pages**, avec **Supabase** (gratuit) pour stocker les feuilles et les diffuser en direct.

## Fonctionnement
1. Un visiteur dépose une feuille (motif de gratitude, 280 caractères max).
2. Elle est enregistrée dans Supabase et **apparaît immédiatement sur l'arbre de tous les visiteurs connectés** (animation + message « X vient de déposer une feuille »).
3. Une feuille inappropriée se retire en supprimant sa ligne dans Supabase : elle disparaît elle aussi en direct.

## Mise en ligne

### 1. Supabase (≈ 5 min)
1. Créer un projet sur supabase.com.
2. **SQL Editor** : coller `supabase.sql`, puis **Run** (crée la table, les règles de sécurité et active le temps réel).
3. **Project Settings > API** : copier l'**URL** et la clé **anon public**.
4. Les coller dans `index.html` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`).
   La clé *anon* est publique par conception : la sécurité repose sur les règles RLS. Ne jamais publier la clé `service_role`.

### 2. GitHub Pages
1. Créer un dépôt, y envoyer `index.html` et `README.md`.
2. **Settings > Pages** : *Deploy from a branch*, `main`, `/ (root)`.
3. Site disponible à `https://<utilisateur>.github.io/<dépôt>/`.

### 3. Test du temps réel
Ouvrir le site dans deux fenêtres, déposer une feuille dans l'une : elle apparaît dans l'autre sans recharger. Le point vert en haut indique la connexion en direct.

## Si la page ne s'affiche pas sur GitHub Pages
1. Le fichier doit s'appeler exactement `index.html` et se trouver **à la racine** du dépôt (pas dans un sous-dossier, pas `index.html.txt`).
2. **Settings > Pages** : *Deploy from a branch*, branche `main`, dossier `/ (root)`. Attendre 1 à 2 minutes ; un bandeau « Your site is live » apparaît.
3. Onglet **Actions** : le déploiement « pages build and deployment » doit être vert.
4. Adresse à utiliser : `https://<utilisateur>.github.io/<nom-du-dépôt>/` (avec le nom du dépôt). Actualiser avec Ctrl+F5.
5. Dépôt privé : GitHub Pages exige un compte payant, sinon rendre le dépôt public.
6. Page blanche : ouvrir la console (F12) et lire le message d'erreur.

## Mode projection (écran de salle)
- Bouton **🖥️ Mode projection** sur la page, ou lien direct `https://<utilisateur>.github.io/<dépôt>/?projection` (à ouvrir sur l'ordinateur relié au vidéoprojecteur, puis cliquer sur **⛶ Plein écran**).
- Affiche l'arbre en grand, un message mis en avant (la feuille est entourée d'un halo doré), et un **QR code** pour que l'assistance dépose sa feuille avec son téléphone.
- Les nouvelles feuilles passent en priorité à l'écran ; sinon les messages défilent toutes les 7 secondes.
- Les boutons discrets en haut à droite permettent de quitter ou de passer en plein écran.

## Mode démo
Avec `SUPABASE_URL` vide, le site fonctionne localement : les feuilles sont partagées entre les onglets du même navigateur seulement (pratique pour tester l'effet temps réel).

## Capacité et limites
- Plan gratuit Supabase : environ 200 connexions temps réel simultanées. Pour une grande assemblée, passer au plan Pro ou limiter le direct aux écrans de projection.
- L'arbre affiche au maximum 400 feuilles (`MAX_LEAVES`).
- Protections : longueur limitée côté base, champ piège anti-robots, délai de 30 s entre deux dépôts, texte inséré sans HTML.
- Publication immédiate = risque de contenu indésirable. Si besoin : modération préalable (voir `supabase.sql`) ou captcha (Cloudflare Turnstile).

## Pistes
QR code vers le site, mode « écran de projection » plein écran, thème de saison.
