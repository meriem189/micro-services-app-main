# Guide de Démarrage - Application Microservices

## ⚠️ IMPORTANT: Arrêter tous les processus Java existants

Avant de démarrer, exécutez cette commande pour arrêter tous les services Java en cours:

```powershell
Get-Process -Name java -ErrorAction SilentlyContinue | Stop-Process -Force
```

## 📋 Ordre de Démarrage - TRÈS IMPORTANT!

Ouvrez **6 terminaux PowerShell** séparés (pas IntelliJ IDEA, utilisez PowerShell directement).

### Terminal 1️⃣ - Discovery Service (EUREKA) - ⚠️ DÉMARRER EN PREMIER!
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\discovery-service
mvn spring-boot:run
```
✅ **Attendez** de voir: `Started DiscoveryServiceApplication` (~20-30 secondes)
✅ **Vérifiez**: Ouvrez http://localhost:8761 - vous devez voir le dashboard Eureka

### Terminal 2️⃣ - Config Service
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\config-service
mvn spring-boot:run
```
✅ **Attendez** de voir: `Started ConfigServiceApplication` (~15-20 secondes)
✅ Les erreurs "Cannot execute request" vont disparaître une fois qu'il s'enregistre dans Eureka

### Terminal 3️⃣ - Gateway Service
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\gatewey-service
mvn spring-boot:run
```
✅ **Attendez** de voir: `Started GateweyServiceApplication` (~15-20 secondes)

### Terminal 4️⃣ - Customer Service
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\customer-service
mvn spring-boot:run
```

### Terminal 5️⃣ - Inventory Service
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\inventory-service
mvn spring-boot:run
```

### Terminal 6️⃣ - Billing Service
```powershell
cd c:\Users\user\Downloads\micro-services-app-main\billing-service
mvn spring-boot:run
```

### Terminal 7️⃣ - Frontend Angular
**Attendez que TOUS les services backend soient démarrés avant de lancer le frontend!**

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\frontend
npm start
```

## 🔍 Vérification

### 1. Vérifier Eureka Dashboard
Ouvrez: **http://localhost:8761**

Vous devriez voir ces services enregistrés:
- CONFIG-SERVICE
- GATEWAY-SERVICE  
- CUSTOMER-SERVICE
- INVENTORY-SERVICE
- BILLING-SERVICE

### 2. Tester le Frontend
Ouvrez: **http://localhost:4200**

Vous devriez voir l'interface avec navigation entre Clients et Produits.

## 🔧 Résolution de Problèmes

### Erreur "Port already in use"
```powershell
# Arrêter tous les processus Java
Get-Process -Name java -ErrorAction SilentlyContinue | Stop-Process -Force

# Vérifier qu'aucun port n'est utilisé
netstat -ano | findstr "9998 8761 8088 8081 8082 8083"
```

### Service ne démarre pas
1. Vérifiez que le Config Service (9998) est démarré EN PREMIER
2. Vérifiez que le Discovery Service (8761) est démarré EN DEUXIÈME
3. Attendez 30 secondes entre chaque démarrage

### Frontend ne se connecte pas
1. Vérifiez que le Gateway (8088) est démarré
2. Vérifiez Eureka Dashboard (http://localhost:8761) - tous les services doivent être UP
3. Ouvrez la console du navigateur (F12) pour voir les erreurs

## 📊 Ports Utilisés

| Service | Port |
|---------|------|
| Config Service | 9998 |
| Discovery Service (Eureka) | 8761 |
| Gateway | 8088 |
| Customer Service | 8081 |
| Inventory Service | 8082 |
| Billing Service | 8083 |
| Frontend Angular | 4200 |

## Ordre critique de Démarrage

1. ⚠️ **Discovery Service (Eureka, port 8761) - PREMIER ET LE PLUS IMPORTANT!**
2. Config Service (port 9998) - DEUXIÈME
3. Gateway Service (port 8088) - TROISIÈME
4. Customer, Inventory, Billing Services (peuvent démarrer en parallèle)
5. Frontend Angular en dernier

## ✅ Checklist de Démarrage

- [ ] Arrêter tous les processus Java existants
- [ ] Démarrer Config Service et attendre "Started"
- [ ] Démarrer Discovery Service et attendre "Started"
- [ ] Démarrer Gateway Service et attendre "Started"
- [ ] Démarrer Customer, Inventory, Billing Services
- [ ] Vérifier Eureka Dashboard (http://localhost:8761)
- [ ] Démarrer Frontend Angular
- [ ] Ouvrir http://localhost:4200

**Temps total de démarrage: ~3-5 minutes**
