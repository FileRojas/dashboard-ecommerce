# 📊 Dashboard de Performance Ecommerce – 2025
Proyecto de análisis y visualización de performance Ecommerce utilizando **MySQL** como base de datos y **Power BI** para el modelado y la visualización.

![Dashboard](images/dashboard-final.jpeg)

---
## 🎯 Objetivo
Analizar el desempeño de un Ecommerce durante 2025, enfocándose en:
- Ventas netas
- Margen bruto
- Sesiones, órdenes y tasa de conversión
- Evolución temporal y segmentación por cliente y categoría
---
## 🗄️ Datos
- Base de datos en **MySQL**
- Consultas realizadas en **MySQL Workbench** ([ver queries](https://github.com/FileRojas/dashboard-ecommerce/blob/main/SQL/analisis_exploratorio.sql))
- Datos simulados con estructura realista de Ecommerce
Tablas principales:
- órdenes, items_orden, productos, clientes, sesiones, devoluciones
---
## 🧱 Modelo y transformación
- Modelo en **esquema estrella**
- Tabla calendario creada en **DAX**
- Relaciones activas e inactivas (activadas con `USERELATIONSHIP`)
- Limpieza y transformación de datos en **Power Query**
---
## 📈 KPIs y visualizaciones
**KPIs**
- Ventas Netas  
- Margen Bruto %  
- Tasa de Conversión  
**Gráficos**
- Ventas Netas por mes
- Margen Bruto % por mes
- Sesiones y Órdenes Completed por mes
  Todos los indicadores responden a filtros de:
- Año
- Mes
- Cliente
- Categoría
---
## 🛠️ Herramientas
- MySQL / MySQL Workbench  
- Power BI  
- SQL (joins, agregaciones, consultas analíticas)  
- DAX (medidas, calendario, USERELATIONSHIP)
---
👤 **Autor:** Jose Rojas  

📊 **Perfil:** Analista de Datos / Business Intelligence  



