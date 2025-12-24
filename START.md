# ⚡ DÉMARRAGE RAPIDE - Commandes à Copier-Coller

## 🛑 ÉTAPE 0: Nettoyer les processus existants

**Ouvrez PowerShell en tant qu'administrateur** et exécutez:

```powershell
Get-Process -Name java -ErrorAction SilentlyContinue | Stop-Process -Force
```

Attendez 5 secondes, puis vérifiez qu'aucun port n'est utilisé:

```powershell
netstat -ano | findstr "9998 8761 8088 8081 8082 8083 4200"
```

Si cette commande ne retourne RIEN, c'est bon! Passez à l'étape suivante.

---

## 📋 DÉMARRAGE DES SERVICES

### ✅ ORDRE OBLIGATOIRE:

**Ouvrez 6 terminaux PowerShell normaux** (pas administrateur, pas IntelliJ)

### 🔵 Terminal 1 - Discovery Service (EUREKA) - LE PLUS IMPORTANT!

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\discovery-service
mvn spring-boot:run
```

**⏱️ ATTENDEZ** de voir cette ligne:
```
Started DiscoveryServiceApplication in X.XXX seconds
```

**✅ VÉRIFIEZ**: Ouvrez http://localhost:8761 dans votre navigateur
- Vous devez voir le dashboard Eureka
- Il doit afficher "Instances currently registered with Eureka"

---

### 🟢 Terminal 2 - Config Service

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\config-service
mvn spring-boot:run
```

**⏱️ ATTENDEZ** de voir:
```
Started ConfigServiceApplication in X.XXX seconds
```

---

### 🟡 Terminal 3 - Gateway Service

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\gatewey-service
mvn spring-boot:run
```

**⏱️ ATTENDEZ** de voir:
```
Started GateweyServiceApplication in X.XXX seconds
```

---

### 🟣 Terminal 4 - Customer Service

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\customer-service
mvn spring-boot:run
```

---

### 🟠 Terminal 5 - Inventory Service

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\inventory-service
mvn spring-boot:run
```

---

### 🔴 Terminal 6 - Billing Service

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\billing-service
mvn spring-boot:run
```

---

## ⏰ ATTENDEZ 2 MINUTES

Laissez tous les services démarrer et s'enregistrer dans Eureka.

**Vérifiez Eureka Dashboard**: http://localhost:8761

Vous devez voir ces 5 services:
- CONFIG-SERVICE
- GATEWAY-SERVICE
- CUSTOMER-SERVICE
- INVENTORY-SERVICE
- BILLING-SERVICE

---

## 🎨 Terminal 7 - Frontend Angular

**SEULEMENT après que tous les services backend soient UP dans Eureka!**

```powershell
cd c:\Users\user\Downloads\micro-services-app-main\frontend
npm start
```

**⏱️ ATTENDEZ** de voir:
```
** Angular Live Development Server is listening on localhost:4200 **
```

---

## 🌐 OUVRIR L'APPLICATION

Ouvrez votre navigateur: **http://localhost:4200**

Vous devriez voir l'interface avec:
- Navigation "Clients" et "Produits"
- Données chargées depuis les microservices

---

## 🚨 EN CAS DE PROBLÈME

### Erreur "Port already in use"

```powershell
# Trouver le processus qui utilise le port (exemple pour 9998)
netstat -ano | findstr "9998"

# Tuer le processus (remplacez XXXX par le PID affiché)
taskkill /F /PID XXXX
```

### Service ne démarre pas

1. Vérifiez que Discovery Service (8761) est démarré EN PREMIER
2. Attendez 30 secondes entre chaque service
3. Vérifiez les logs pour voir les erreurs

### Frontend ne charge pas les données

1. Ouvrez http://localhost:8761 - tous les services doivent être UP
2. Ouvrez la console du navigateur (F12) - vérifiez les erreurs
3. Testez l'API directement: http://localhost:8088/CUSTOMER-SERVICE/customers

---

## 📊 RÉSUMÉ DES PORTS

| Service | Port | URL |
|---------|------|-----|
| Discovery (Eureka) | 8761 | http://localhost:8761 |
| Config Service | 9998 | http://localhost:9998 |
| Gateway | 8088 | http://localhost:8088 |
| Customer Service | 8081 | - |
| Inventory Service | 8082 | - |
| Billing Service | 8083 | - |
| Frontend Angular | 4200 | http://localhost:4200 |

---

## ✅ CHECKLIST

- [ ] Arrêter tous les processus Java
- [ ] Vérifier qu'aucun port n'est utilisé
- [ ] Démarrer Discovery Service (8761) et vérifier le dashboard
- [ ] Démarrer Config Service (9998)
- [ ] Démarrer Gateway Service (8088)
- [ ] Démarrer Customer, Inventory, Billing Services
- [ ] Vérifier Eureka Dashboard - 5 services UP
- [ ] Démarrer Frontend Angular (4200)
- [ ] Ouvrir http://localhost:4200 et tester

**Temps total: ~5 minutes** ⏱️
