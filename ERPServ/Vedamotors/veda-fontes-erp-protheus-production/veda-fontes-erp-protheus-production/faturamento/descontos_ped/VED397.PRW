#include "rwmake.ch"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED397     บAutor Willian Wamserณ      บ Data ณ  02/03/2021  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para habilitar/desabilitar campos de desconto na SC5  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function VED397()
	Local i:=1
	Local j:=1 
	Local cCodUsu:=RetCodUsr()
	Local lAchou := .F.
	Local aGrupoUsu:= {}
	Local aLista := {}
	Local cLista:=""
	
	//AADD(aLista, "000020") //DESCONTO CLIENTE
    //AADD(aLista, "000000") //ADMINISTRADORES

 	cLista:=AllTrim(SuperGetMV("VD397GRUPO",.F.,"/C/D/"))

	If(cLista<>'')
		
		aGrupoUsu:= UsrRetGrp(cCodUsu)
		aLista:=StrTokArr2( cLista, "," )	
		
		While i<=len(aGrupoUsu)
			While j<=len(aLista)
				If alltrim(aGrupoUsu[i])==alltrim(aLista[j])
					lAchou   := .T.
					//break
				EndIf
				j:=j+1
			EndDo
			i:=i+1
			j:=1
		EndDo
	EndIf

Return lAchou
