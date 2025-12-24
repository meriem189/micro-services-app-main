# Application Microservices - Guide de Démarrage

## 📋 Vue d'ensemble

Cette application est composée de plusieurs microservices Spring Boot et d'un frontend Angular :

### Services Backend (Spring Boot)
- **Config Service** (port 9998) - Gestion centralisée de la configuration
- **Discovery Service** (port 8761) - Eureka Server pour la découverte de services
- **Gateway Service** (port 8088) - API Gateway avec CORS configuré
- **Customer Service** (port 8081) - Gestion des clients
- **Inventory Service** (port 8082) - Gestion des produits
- **Billing Service** (port 8083) - Gestion de la facturation

### Frontend
- **Angular Application** (port 4200) - Interface utilisateur moderne

## 🚀 Démarrage Rapide

### Option 1: Script Automatique (Recommandé)

Exécutez simplement le script PowerShell qui démarre tous les services dans le bon ordre :

```powershell
.\start-all.ps1
```

Le script va :
1. Démarrer tous les microservices dans l'ordre correct
2. Attendre que chaque service soit prêt
3. Démarrer le frontend Angular

### Option 2: Démarrage Manuel

Si vous préférez démarrer les services manuellement, suivez cet ordre :

#### 1. Config Service
```powershell
cd config-service
mvn spring-boot:run
```
Attendez que le service démarre (environ 15 secondes)

#### 2. Discovery Service
```powershell
cd discovery-service
mvn spring-boot:run
```
Attendez que le service démarre (environ 20 secondes)

#### 3. Gateway Service
```powershell
cd gatewey-service
mvn spring-boot:run
```
Attendez que le service démarre (environ 15 secondes)

#### 4. Microservices (en parallèle)
```powershell
# Terminal 1
cd customer-service
mvn spring-boot:run

# Terminal 2
cd inventory-service
mvn spring-boot:run

# Terminal 3
cd billing-service
mvn spring-boot:run
```

#### 5. Frontend Angular
```powershell
cd frontend
npm start
```

## 🌐 URLs Importantes

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:4200 | Interface utilisateur Angular |
| **Eureka Dashboard** | http://localhost:8761 | Tableau de bord des services enregistrés |
| **Gateway** | http://localhost:8088 | Point d'entrée API |
| **Config Service** | http://localhost:9998 | Service de configuration |
| **Customer API** | http://localhost:8088/CUSTOMER-SERVICE/customers | API Clients via Gateway |
| **Product API** | http://localhost:8088/INVENTORY-SERVICE/products | API Produits via Gateway |

## 📝 Modifications Effectuées

### Ports Modifiés
- ✅ Discovery Service: 8760 → **8761** (port standard Eureka)
- ✅ Inventory Service: 8080 → **8082** (résolution conflit de port)
- ✅ Config Service: 9999 → **9998** (résolution conflit de port)

### Configuration CORS
- ✅ CORS déjà configuré dans le Gateway pour accepter les requêtes du frontend (localhost:4200)

### Frontend Angular
- ✅ Nouveau frontend Angular créé avec composants modernes
- ✅ Services configurés pour communiquer via le Gateway
- ✅ Design moderne avec gradients et animations
- ✅ Composants Clients et Produits

## 🎨 Fonctionnalités du Frontend

### Page Clients
- Affichage de tous les clients
- Cartes avec design gradient violet
- Informations: nom, email, ID
- Gestion des états de chargement et d'erreur

### Page Produits
- Catalogue de produits
- Affichage du prix, quantité en stock
- Indicateurs de stock (En stock / Stock faible / Rupture de stock)
- Design moderne avec icônes

## 🔍 Vérification

### 1. Vérifier Eureka Dashboard
Ouvrez http://localhost:8761 et vérifiez que tous les services sont enregistrés :
- GATEWAY-SERVICE
- CUSTOMER-SERVICE
- INVENTORY-SERVICE
- BILLING-SERVICE

### 2. Tester les APIs
```powershell
# Tester l'API Customers
curl http://localhost:8088/CUSTOMER-SERVICE/customers

# Tester l'API Products
curl http://localhost:8088/INVENTORY-SERVICE/products
```

### 3. Tester le Frontend
1. Ouvrez http://localhost:4200
2. Naviguez entre "Clients" et "Produits"
3. Vérifiez que les données s'affichent correctement

## ⚠️ Dépannage

### Les services ne démarrent pas
- Vérifiez que les ports ne sont pas déjà utilisés
- Assurez-vous que Java et Maven sont installés
- Vérifiez les logs de chaque service

### Le frontend ne se connecte pas au backend
- Vérifiez que le Gateway est démarré (port 8088)
- Vérifiez que tous les services sont enregistrés dans Eureka
- Ouvrez la console du navigateur pour voir les erreurs

### Erreur CORS
- Le CORS est déjà configuré dans `gatewey-service/src/main/java/net/meriem/gateweyservice/config/CorsConfig.java`
- Vérifiez que le Gateway est bien démarré

## 📦 Prérequis

- Java 17 ou supérieur
- Maven 3.6+
- Node.js 18+ et npm
- Git

## 🛠️ Technologies Utilisées

### Backend
- Spring Boot 3.x
- Spring Cloud (Config, Eureka, Gateway)
- Spring Data JPA
- H2 Database
- Lombok

### Frontend
- Angular 17
- TypeScript
- RxJS
- CSS3 avec animations modernes

## 📄 Structure du Projet

```
micro-services-app-main/
├── config-service/          # Service de configuration
├── discovery-service/       # Eureka Server
├── gatewey-service/        # API Gateway
├── customer-service/       # Service Clients
├── inventory-service/      # Service Produits
├── billing-service/        # Service Facturation
├── frontend/               # Application Angular
├── config-repo/            # Configuration Git
└── start-all.ps1          # Script de démarrage
```

## 🎯 Prochaines Étapes

1. Démarrez l'application avec `.\start-all.ps1`
2. Attendez 1-2 minutes que tous les services s'enregistrent
3. Ouvrez http://localhost:4200 pour voir l'interface
4. Explorez les pages Clients et Produits

Bon développement ! 🚀
