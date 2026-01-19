
#include 'totvs.ch'
#include 'restful.ch'
#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TOPCONN.ch'
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.Ch"

user function CONRH(campo)

local aRest:=getarea()
Local cConta:=""

//IIF(POSICIONE("CTT",1,xFilial("CTT")+SRZ->RZ_CC,"CTT_XADMPR")=="1",SRV->RV_XDEBADM,SRV->RV_CTDEB)  

//FORÇO POSICIONE NA SRV

dbselectarea("SRV")
SRV->(Msseek(xFilial("SRV")+SRZ->RZ_PD))
dBSELECTAREA("CTT")
CTT->(Msseek(xfilial("CTT")+SRZ->RZ_CC))

if campo=="M->CT5_DEBITO"
   //força posicionamento na CTT
   
 
    if SRZ->RZ_VAL > 0
       if CTT->CTT_XADMPR='1'
         cConta:= SRV->RV_XDEBADM
       else
         cConta:= SRV->RV_CTDEB
       endif 
   else
       cConta:=SRV->RV_CTCRE
   endif 
elseif campo=="M->CT5_CREDIT"

   if SRZ->RZ_VAL > 0
      cConta:=SRV->RV_CTCRE
   else
      if CTT->CTT_XADMPR='1'
         cConta:=SRV->RV_XDEBADM
      else
         cConta:=SRV->RV_CTDEB
      endif
   endif

endif 

Restarea(aRest)
return cConta
