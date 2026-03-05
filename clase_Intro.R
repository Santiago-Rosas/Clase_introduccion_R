#-----------------------------------------------------------
# Título: Introduccón a R  
# Autor: Santiago Rosas 
# Fecha: 28-02-2026
# Descripción:
#   Este script es para entender los comandos básicos de R  
# Versión: 1.0
# -----------------------------------------------------------


#----------------------------Comandos básicos----------------------------------

getwd() #Muestra en consola el directorio de trabajo con el que estamos trabajando.


setwd() #fijar un  directorio de trabajo, fijando en la ruta que se indica.

dir() #Muestra las carpetas y archivos que hay en el directorio de trabajo.

history() # Muestra el historial de comandos ejecutados.

help("getwd") #ayuda para cualquier función de R base 

ls() #Muestra el listado de objetos que tenemos en el directorio de trabajo.

rm() #: Borra el objeto indicado del directorio de trabajo.


#-------------------------------Operaciones básicas en R---------------------------- 
#suma 
4+2
#resta
6-3
#multiplicación
5*2
#División
8/2
#operaciones combinadas  
(8+2)/(2*5) 

#--------------------------Operadores comparativos-----------------------------
#mayor que:
4>5
#menor que:
6<8
#Igual que:
5==5
#Diferente de:
3!=3

#--------------------------Objetos de R----------------------------------------

#Valor:                                             
X <- 10
X
#Vector: 
V <- c(1, 2, 3, 4)
V
#Matriz: 
M <- matrix(1:6, nrow = 2)
M

#operaciones
O <- 2*4/2
O

#-------------Tipos de datos en R-------------------------------------------------- 

#Datos numéricos enteros y decimales 
Entero <- 8 
Decimal <- 3.4
Positivo <- 10
Negativo <- -20 

class(Decimal)

##datos tipo texto o character 

char<-"manzana"
text<-"vamos a caminar & %"
nuneric_char<- "1" 
class(nuneric_char)

###datos de tipo lógico

#FUMAS 
Fumador<- FALSE
Deprimido<-TRUE
class(Fumador)


###variables categóricas 

riesgo <- factor(c("bajo", "alto"))
levels(riesgo)
class(riesgo)

###Funciones de conversión:  
numero<-2
conversion_character<-as.character(numero)
class(conversion_character)

texto_num<-"3"
conversion_num<-as.numeric(texto_num)
class(conversion_num)

texto<-c("chico","mediano","grande")
text_factor<-as.factor(texto)
class(text_factor)

#-----------------------------Estrucutura de datos en R------------------------


#Vectores
V_numero <- c(5, 4, 7, 8)
V_numero
v_character <- c("Perro", "gato", "plantita" )
v_character
str(V_numero)
#Matrix
M_numbers <- matrix(1:20, nrow = 4, ncol = 5)
M_numbers

M_character<-matrix(c("casa","perro","sala","alberca","coche", "sillon"),  nrow = 2) 
M_character


###Data frame 

Df<- data.frame(
  ID = c(1, 2, 3, 4),
  Nombre = c("Ana", "Luis", "Carlos", "Marta"),
  Edad = c(23, 30, 28, 35),
  Ciudad = c("México", "Lima", "Bogotá", "Madrid"),
  fumador=c(TRUE,FALSE,TRUE,FALSE) 
)
Df
##lista

L<-list(Df,V_numero,M_character)
L

#------------------------instalación de paqueterías y carga de paqueterías---------------- 
#instalar 
install.packages("ggplot2")
##cargar paquetería en nuestro entorno
library("ggplot2")
#Podemos hacer un vector para instalar varios paquetes desde una sola linea de comando 
install.packages(c("dplyr","tidyverse","data.table")) 
library("tidyverse")
library("dplyr")
library("data.table")

#-----------------------Carga de datos y primeras gráficas----------------------------------------------------
##descarga de https://github.com/datasciencedojo/datasets/blob/master/titanic.csv

titanic_df<-read.csv("titanic.csv", sep = ",",header = TRUE)

titanic_df

#para ver la estructura de tus datos 
str(titanic_df)

#estadísticas básicas de cada columna o varibale
summary(titanic_df) 


#-------------Gráficas con ggplo2-----------------------------------------------------

###primero nos aseguramos de que ggplot2 esté cargado
library("ggplot2")

##gráfica de barras
ggplot(titanic_df, aes(x = Sex)) + geom_bar(fill="purple")

##gráfica boxplot
ggplot(titanic_df, aes(x = Sex, y = Age)) + geom_boxplot(fill="salmon")

##gráfica scatter plot
ggplot(titanic_df, aes(x = Age, y = Fare)) +geom_point()



