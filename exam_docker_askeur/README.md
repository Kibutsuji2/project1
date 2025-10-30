
Examen Docker - FastAPI Sentiment Analysis


Objectif :
---------

On construit et exécute des tests Docker pour s’assurer que l’API authentifie correctement les utilisateurs, contrôle leurs permissions et renvoie des résultats fiables pour l’analyse de sentiment
 ``` (http://localhost:8080/docs) ```

Structure :
-----------

 
Dossiers de tests :
-------------------

authentication/    --->  vérifie l’identité

authorization/     --->  vérifie les droits d’accès

content/           --->  vérifie les résultats de l’API

Rôle des tests :
----------------

Authentication     --->  Vérifie username/password via /permissions (200 si valide, 403 sinon).

Authorization      --->  Vérifie les droits sur /v1/sentiment et /v2/sentiment (qui peut accéder à quelle version).

Content            --->  Vérifie que les phrases renvoient le bon score de sentiment (positif ou négatif).


docker-compose.yml ---> Lance l’API et les tests

setup.sh --->  Construit les images Docker et lance le pipeline


 ```bash
  chmod +x setup.sh
./setup.sh
 ```
logs/api_test.log --->  Résultats des tests


 ```bash
cat logs/api_test.log
 ```






