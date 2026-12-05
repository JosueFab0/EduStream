EDUSTREAM LMS
MANUAL DE INSTALACIÓN Y EJECUCIÓN
================================

Aplicación web para administrar cursos e inscripciones con almacenamiento en
MySQL. Incluye acceso para profesores y estudiantes.

1. REQUISITOS
-------------
- JDK 11 o superior.
- MySQL Server 8.0 o superior.
- Apache Tomcat 9 (el proyecto utiliza javax.servlet).
- Apache NetBeans con soporte Java Web y Maven.
- Conexión a internet para descargar las dependencias la primera vez.
- MySQL Workbench o el cliente MySQL para ejecutar los archivos SQL.

2. PREPARACIÓN DEL PROYECTO
--------------------------
Descargar y extraer el ZIP del proyecto o clonar el repositorio:
https://github.com/JosueFab0/EduStream

La carpeta raíz debe contener pom.xml y las carpetas src y sql.

3. CREACIÓN DE LA BASE DE DATOS
-------------------------------
1. Iniciar MySQL Server y abrir una conexión administrativa en Workbench.
2. En una instalación nueva, abrir sql/edustream_db.sql y ejecutar el archivo
   completo. Crea edustream_db, sus tablas y datos de demostración, incluidos
   dos profesores y cursos separados para cada uno.
3. Abrir sql/usuario_aplicacion.example.sql, sustituir la contraseña de ejemplo
   por una contraseña propia y ejecutar el archivo. Crea la cuenta
   edustream_app con permisos de lectura y escritura sobre la base.

Para agregar el segundo profesor a una base edustream_db que ya existe, ejecutar
sql/agregar_segundo_profesor.sql. El script agrega la cuenta y sus cursos sin
duplicarlos si se ejecuta de nuevo.

Si ya existe una base con datos, realizar un respaldo y revisar la compatibilidad
antes de ejecutar el script. El script inicial no sustituye una migración.

4. CONFIGURACIÓN DE LA CONEXIÓN
-------------------------------
Crear estas variables de entorno de usuario antes de abrir NetBeans o Tomcat:

EDUSTREAM_DB_URL=jdbc:mysql://localhost:3306/edustream_db?connectionTimeZone=America/Costa_Rica
EDUSTREAM_DB_USER=edustream_app
EDUSTREAM_DB_PASSWORD=contraseña elegida para la cuenta de conexión

En Windows:
1. Buscar "Editar las variables de entorno de esta cuenta".
2. En Variables de usuario, seleccionar Nueva para cada variable.
3. Introducir el nombre y el valor por separado y aceptar los cambios.
4. Cerrar y volver a abrir NetBeans. Reiniciar Tomcat si estaba ejecutándose.

Ajustar host, puerto y nombre de base en la URL si la instalación utiliza otros
valores. La contraseña de MySQL es independiente de las cuentas del sistema.

5. CONFIGURACIÓN DE TOMCAT EN NETBEANS
-------------------------------------
1. Extraer Apache Tomcat 9 en una carpeta fija.
2. Abrir NetBeans y seleccionar Herramientas > Servidores > Agregar servidor.
3. Elegir Apache Tomcat y seleccionar la carpeta que contiene bin, conf y webapps.
4. Si se solicitan credenciales, utilizar las del gestor de Tomcat de esa
   instalación; no corresponden a las credenciales de MySQL.
5. Si la opción de Tomcat no aparece, habilitar el soporte Java Web en los
   complementos de NetBeans.

6. APERTURA Y EJECUCIÓN
----------------------
1. Seleccionar Archivo > Abrir proyecto.
2. Seleccionar la carpeta que contiene pom.xml y abrir el proyecto.
3. Esperar a que Maven descargue las dependencias.
4. Abrir Propiedades del proyecto > Ejecutar.
5. Seleccionar Tomcat 9 y establecer /edustream como ruta de contexto.
6. Comprobar que el proyecto utiliza JDK 11 o superior.
7. Seleccionar Limpiar y construir y esperar a que termine correctamente.
8. Seleccionar Ejecutar.
9. Abrir http://localhost:8080/edustream/ en el navegador.

Ajustar el puerto de la dirección si Tomcat utiliza uno diferente. MySQL Server
debe permanecer iniciado mientras se utiliza la aplicación.

7. EJECUCIÓN SIN NETBEANS
------------------------
Con Maven y el JDK configurados, abrir una terminal en la carpeta del proyecto:

mvn clean verify

Copiar target/edustream.war a la carpeta webapps de Tomcat 9. Iniciar el servidor
con las variables de conexión configuradas. En Windows se puede utilizar
bin/startup.bat; para detenerlo, bin/shutdown.bat.

8. CUENTAS DE DEMOSTRACIÓN
-------------------------
Profesor:
Correo: profe@edustream.com
Contraseña: 123456

Segundo profesor:
Correo: maria@edustream.com
Contraseña: 123456

Estudiante:
Correo: juan@correo.com
Contraseña: 123456

Estas cuentas se crean con los datos iniciales del SQL. Sus contraseñas se
almacenan mediante PBKDF2 y están destinadas a demostración.

9. COMPROBACIÓN DE FUNCIONAMIENTO
---------------------------------
1. Iniciar sesión como profesor y crear un curso.
2. Comprobar que aparece en el listado y que se puede editar.
3. Cerrar sesión e ingresar como estudiante.
4. Inscribirse en el curso y comprobar la inscripción.
5. Reiniciar Tomcat y MySQL, volver a ingresar y comprobar que el curso y la
   inscripción permanecen guardados.
6. Comprobar la cancelación de la inscripción y la eliminación del curso con
   las cuentas correspondientes.

10. PRUEBAS AUTOMATIZADAS
-------------------------
mvn clean verify ejecuta las pruebas de reglas.

La prueba de persistencia requiere una base independiente con nombre terminado
en _test y EDUSTREAM_INTEGRATION=true. Crear esa base a partir de una copia del
SQL con el nombre ajustado, conceder permisos a la cuenta de prueba y configurar
las variables de conexión para esa base antes de ejecutar mvn verify. La prueba
crea registros propios y los elimina al terminar.

11. RESOLUCIÓN DE PROBLEMAS
---------------------------
- Connection refused: comprobar que MySQL está iniciado y revisar host y puerto.
- Access denied: revisar usuario, contraseña y permisos de MySQL.
- Unknown database o tablas inexistentes: revisar la importación del SQL y la URL.
- Public Key Retrieval is not allowed: en una instalación exclusivamente local
  de MySQL sin TLS, añadir &allowPublicKeyRetrieval=true&sslMode=DISABLED a la URL.
  Para conexiones remotas, configurar TLS con certificados.
- Errores de javax.servlet: verificar que se utiliza Tomcat 9.
- Puerto ocupado: revisar el puerto HTTP configurado en Tomcat.
- La página no abre: comprobar que Tomcat está iniciado y el proyecto desplegado.
- Error 403 en un formulario: recargar la página o iniciar sesión nuevamente.
- Error 500: consultar los registros de Tomcat para identificar la causa.

Después de modificar código Java, volver a compilar y desplegar la aplicación.
