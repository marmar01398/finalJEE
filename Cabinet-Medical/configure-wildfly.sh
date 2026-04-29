#!/bin/bash
# =====================================================
# Script de configuration de la datasource WildFly
# Cabinet Médical - JEE Application
# =====================================================
# USAGE :
#   1. Démarrez WildFly : $WILDFLY_HOME/bin/standalone.sh
#   2. Téléchargez mysql-connector-j-8.x.x.jar
#   3. Exécutez ce script : ./configure-wildfly.sh

WILDFLY_HOME="${WILDFLY_HOME:-/opt/wildfly}"
JBOSS_CLI="$WILDFLY_HOME/bin/jboss-cli.sh"
MYSQL_JAR="mysql-connector-j-8.3.0.jar"

echo "==================================================="
echo "  Configuration WildFly - Cabinet Médical"
echo "==================================================="

# Vérifications
if [ ! -f "$MYSQL_JAR" ]; then
    echo "❌ Fichier $MYSQL_JAR introuvable !"
    echo "   Téléchargez-le depuis: https://dev.mysql.com/downloads/connector/j/"
    exit 1
fi

echo "📦 Ajout du driver MySQL..."
$JBOSS_CLI --connect --command="module add \
  --name=com.mysql \
  --resources=$MYSQL_JAR \
  --dependencies=javax.api,javax.transaction.api"

echo "🔌 Enregistrement du driver JDBC..."
$JBOSS_CLI --connect --command="/subsystem=datasources/jdbc-driver=mysql:add(\
  driver-name=mysql,\
  driver-module-name=com.mysql,\
  driver-class-name=com.mysql.cj.jdbc.Driver)"

echo "💾 Création de la datasource..."
$JBOSS_CLI --connect --command="data-source add \
  --name=CabinetMedicalDS \
  --jndi-name=java:/CabinetMedicalDS \
  --driver-name=mysql \
  --connection-url=jdbc:mysql://localhost:3306/cabinet_medical?useSSL=false\&serverTimezone=UTC \
  --user-name=root \
  --password=root \
  --valid-connection-checker-class-name=org.jboss.jca.adapters.jdbc.extensions.mysql.MySQLValidConnectionChecker \
  --background-validation=true"

echo ""
echo "✅ Configuration terminée !"
echo "   Redémarrez WildFly pour appliquer les changements."
