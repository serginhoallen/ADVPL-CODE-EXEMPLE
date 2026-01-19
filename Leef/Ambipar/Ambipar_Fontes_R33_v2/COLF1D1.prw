#include 'protheus.ch'
#include 'parmtype.ch'

user function COLF1D1()
	Local aCab := PARAMIXB[1]
	Local aItens := PARAMIXB[2]
	Local aRet := {}
	Local nItens := 0
	Local aAreaSB1 := SB1->(GetArea())
	Local aAreaSDT := SDT->(GetArea())
	Local aAreaSDS := SDS->(GetArea())
	Local cProd := ''
	Local cFilCab := ''
	Local cFilCab1 := ''
	Local cForn := ''
	Local cLoja := ''
	local cDoc := ''
	Local cSerie := ''
	Local cItem := ''
	
	//Customizações do cliente
	cFilCab 	:= PadR( substr(aCab[1][2],1,2), TamSX3('B1_FILIAL')[1] )
	cFilCab1	:= aCab[1][2]
	cForn 		:= aCab[7][2]
	cLoja 		:= aCab[8][2]
	cDoc 		:= aCab[4][2]
	cSerie 		:= aCab[5][2]
	
	SDS->(dbSetOrder(1))
	if SDS->(msSeek(cFilCab1+cDoc+cSerie+cForn+cLoja))
		aadd (aCab, {'F1_ZZCHAMA', SDS->DS_ZZCHAMA, NIL})
	endif 
	
	For nItens := 1 to len(aItens)
		cItem := fGetItem(nItens,4)
		SDT->(dbSetOrder(8))
		if SDT->(msSeek(cFilCab1+cForn+cLoja+cDoc+cSerie+cItem))
		   aadd (aItens[nItens] , {'D1_ZZOBS' , ALLTRIM(SDT->DT_ZOBS) + ' Cod.Bem: ' + alltrim(SDT->DT_ZCODBEM) , NIL })
		   aadd (aItens[nItens] , {'D1_CC' , SDT->DT_ZCC , NIL})
		   aadd (aItens[nItens] , {'D1_ITEMCTA' , SDT->DT_ZITCA , NIL})
		   aadd (aItens[nItens] , {'D1_CLVL' , SDT->DT_ZCLVL , NIL})
		endif
	
		cProd := alltrim(aItens[nItens][2][2])
		SB1->(dbSetOrder(1))
		if SB1->(MsSeek(cFilCab+cProd))
		   aadd (aItens[nItens] , {'D1_ZZGRUPO' , SB1->B1_ZZGRUCT , NIL })
		endif
	next nItens

	aRet := {aCab,aItens}
	
	RestArea(aAreaSB1)
	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
Return aRet

Static Function fGetItem(nITEM,nTAMANHO)
	Local 	cRet		:=	''
	Local	i			:= 	0
	
	cRet := alltrim(str(nITEM))
	
	for i:=1 to nTAMANHO-len(cRet)
		cRet := '0' + cRet 
	next i
Return(cRet)

