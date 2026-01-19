#INCLUDE "PROTHEUS.CH" 
  

User Function FC010LIST()
   Local aCols := paramixb
  
   Aadd(aCols,{"Saldo Disponível",TRansform((SA1->A1_LC - (SA1->A1_SALDUP + SA1->A1_SALPEDL)),"@E 999,999,999.99"),""," ","",""})             
   
Return aCols
