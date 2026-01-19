// Funcao utilizada para entrada dos certificados de qualidade.

#include "rwmake.ch"
//?#include "protheus.ch"

User Function SF1100I

LOCAL cCB01   := ""
LOCAL cCB02   := ""
LOCAL cCB03   := ""
LOCAL cTit01  := ""    
LOCAL cOpcoes := ""     
LOCAL cTit02  := ""
LOCAL oBos

LOCAL aComb01 := {}
LOCAL aComb02 := {}
LOCAL aComb03 := {}
                                                 
_aAreaAtu := GetArea()

//If SM0->M0_CODIGO=="01"  
dbSelectarea("SX3") ; dbSetOrder(2)
dbSeek("CD5_VTRANS")
cTit01  := X3TITULO()
cOpcoes := AllTrim(X3CBOX())

while .t.        

  npontvirg := at(";",cOpcoes)                      
  if npontvirg > 0
	  aadd(aComb01, left(cOpcoes,npontvirg -1 ) )
	  cOpcoes := substr(cOpcoes,npontvirg+1,len(cOpcoes)-npontvirg) 
  elseif npontvirg == 0 .and. len(cOpcoes) > 0
	  aadd(aComb01, cOpcoes)  
	  exit
  else
      exit
  endif
  
end 
cOpcoes := ""
dbSeek("CD5_INTERM")
cTit02  := X3TITULO()
cOpcoes := X3CBOX()  
while .t.        

  npontvirg := at(";",cOpcoes)                      
  if npontvirg > 0
	  aadd(aComb02, left(cOpcoes,npontvirg -1 ) )
	  cOpcoes := substr(cOpcoes,npontvirg+1,len(cOpcoes)-npontvirg) 
  elseif npontvirg == 0 .and. len(cOpcoes) > 0
	  aadd(aComb02, cOpcoes)  
	  exit
  else
      exit
  endif
  
end 
cOpcoes := ""
dbSeek("CD5_TPIMP")
cTit03  := X3TITULO()
cOpcoes := X3CBOX()  
while .t.        

  npontvirg := at(";",cOpcoes)                      
  if npontvirg > 0
	  aadd(aComb03, left(cOpcoes,npontvirg -1 ) )
	  cOpcoes := substr(cOpcoes,npontvirg+1,len(cOpcoes)-npontvirg) 
  elseif npontvirg == 0 .and. len(cOpcoes) > 0
	  aadd(aComb03, cOpcoes)  
	  exit
  else
      exit
  endif
  
end 

@ 200,001 To 540,750 Dialog oDlg Title "Calculo dos Impostos da Importacao"
@ 003,018 TO 150,320
@ 005,023 SAY "Numero da DI ?"
@ 015,023 SAY "Data da DI ?"
@ 025,023 SAY "Obs ?"
@ 035,023 SAY "Peso Liquido ?"
@ 045,023 SAY "Peso Bruto ?"
@ 055,023 SAY "Volume ?"
@ 065,023 SAY "Especie ?"
@ 075,023 SAY "Marca ?"
@ 085,023 SAY "Transportador ?"
@ 095,023 SAY "II ?"     
@ 0105,023 SAY cTit01
@ 0115,023 SAY cTit02
@ 0125,023 SAY cTit03

_cDI		:=  Space(10)
_dDI		:=  dDataBase
_cOBS		:= Space(100)
_nPesoL		:= 0.00
_nPesoB		:= 0.00
_nVolume	:= 0
_cEspecie	:= Space(20)
_cMarca		:= Space(20)
_cTransp	:= Space(6)
_nII    	:= 0

@ 05,100 get _cDI	   PICTURE "@!"  SIZE 50,50  	 Object _oGet
@ 15,100 get _dDI	   PICTURE "@D"  SIZE 80,30  	 Object _oGet
@ 25,100 get _cOBS	   PICTURE "@!"   				 Object _oGet
@ 35,100 get _nPesoL   PICTURE "@E 999,999,999.999"  Object _oGet
@ 45,100 get _nPesoB   PICTURE "@E 999,999,999.999"  Object _oGet
@ 55,100 get _nVolume  PICTURE "@E 999,999"   		 Object _oGet
@ 65,100 get _cEspecie PICTURE "@!"   				 Object _oGet
@ 75,100 get _cMarca   PICTURE "@!"   				 Object _oGet
@ 85,100 get _cTransp  F3 'SA4' PICTURE "@!"         Object _oGet
@ 95,100 get _nII      PICTURE "@E 999,999,999.999"  Object _oGet      

@ 105,100 COMBOBOX cCB01 ITEMS aComb01 SIZE 80,50 
@ 115,100 COMBOBOX cCB02 ITEMS aComb02 SIZE 110,50  
@ 125,100 COMBOBOX cCB03 ITEMS aComb03 SIZE 110,50  

ObjectMethod(_oGet,"Refresh()")
@ 155,25 BMPBUTTON TYPE 01 ACTION Altera(cCB01,cCB02,cCB03) 
@ 155,65 BMPBUTTON TYPE 02 ACTION Close(oDlg)

Activate Dialog oDlg Centered

//EndIf                                               ?

Return

Static Function Altera(EcCB01,EcCB02,EcCB03)

Close(oDlg)

dbSelectArea("SF1")

Reclock("SF1",.F.)
SF1->F1_DI     := _cDI
SF1->F1_DTDI   := _dDI
SF1->F1_OBS    := _cOBS
SF1->F1_PLIQUI := _nPesoL
SF1->F1_PBRUTO := _nPesoB
SF1->F1_VOLUME1:= _nVolume
SF1->F1_ESPECI1:= _cEspecie
SF1->F1_MARCA  := _cMarca
SF1->F1_TRANSP := _cTransp
SF1->F1_II     := _nII
MsUnLock()

If SF1->F1_EST == 'EX'
	dbSelectArea("SD1")
	dbSetOrder(1)
	dbSeek(xFilial("SD1")+SF1->(F1_Doc+F1_Serie+F1_Fornece+F1_Loja))

	While !Eof() .And. SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == SF1->(F1_Doc+F1_Serie+F1_Fornece+F1_Loja)
		/*RecLock("SD1",.F.)
			SD1->D1_BASIMP6 := SD1->D1_CVBSPIS
			SD1->D1_VALIMP6 := SD1->D1_CVVLPIS
			SD1->D1_BASIMP5 := SD1->D1_CVBSCOF
			SD1->D1_VALIMP5 := SD1->D1_CVVLCOF
		MsUnLock()
          */
		dbSelectArea("CD5") ; dbSetOrder(4)
		IF dbSeek(xFilial("CD51")+SF1->(F1_Doc+F1_Serie+F1_Fornece+F1_Loja)+SD1->D1_ITEM )
			RecLock("CD5",.F.)
		ELSE  
	  		RecLock("CD5",.T.)
		ENDIF
			CD5->CD5_FILIAL := XFILIAL("CD5")
			CD5->CD5_DOC    := SD1->D1_DOC
			CD5->CD5_SERIE  := SD1->D1_SERIE
			CD5->CD5_ESPEC  := "SPED"
			CD5->CD5_FORNEC := SD1->D1_FORNECE
			CD5->CD5_LOJA   := SD1->D1_LOJA 
				CD5->CD5_LOJEXP   := SD1->D1_LOJA 
				CD5->CD5_LOJFAB   := SD1->D1_LOJA 
			CD5->CD5_TPIMP  := EcCB03
			CD5->CD5_DOCIMP := SF1->F1_DI // SD1->D1_DOC 
			CD5->CD5_BSPIS  := SD1->D1_BASIMP6
			CD5->CD5_ALPIS  := SD1->D1_ALQIMP6
			CD5->CD5_VLPIS  := SD1->D1_VALIMP6
			CD5->CD5_BSCOF  := SD1->D1_BASIMP5
			CD5->CD5_ALCOF  := SD1->D1_ALQIMP5
			CD5->CD5_VLCOF  := SD1->D1_VALIMP5
			CD5->CD5_DTPPIS := SF1->F1_DTDI
			CD5->CD5_DTPCOF := SF1->F1_DTDI
			CD5->CD5_LOCAL  := '0'
			CD5->CD5_NDI    := SF1->F1_DI
			CD5->CD5_LOCDES := 'DIADEMA'
			CD5->CD5_UFDES  := 'SP'
			CD5->CD5_DTDES  := SF1->F1_DTDI
			CD5->CD5_CODEXP := SD1->D1_FORNECE
			CD5->CD5_NADIC  := '001'
			CD5->CD5_SQADIC := StrZero(Val(SD1->D1_ITEM),2)
			CD5->CD5_CODFAB := SD1->D1_FORNECE
			IF SD1->D1_ITEM == '0001'
				CD5->CD5_VLRII  := SF1->F1_II
			ENDIF
			
			CD5->CD5_ITEM   := SD1->D1_ITEM   

			CD5->CD5_VTRANS := EcCB01
			CD5->CD5_INTERM := EcCB02  
			CD5->CD5_DTDI   := SF1->F1_DTDI                                         

		MsUnLock()
 		dbSelectArea("SD1")

		dbSkip()
	End

EndIf

RestArea(_aAreaAtu)

Return
