#include "rwmake.ch"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED324.PRW บAutor Willian Wamserณ      บ Data ณ  12/03/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para habilitar/desabilitar campos de desconto na SA1  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function VED324()

	Local i:=1
	Local j:=1 
	Local cCodUsu:=RetCodUsr()
	Local lAchou := .F.
	Local aGrupoUsu:= {}
	Local aLista := {}
	Local cLista:=""

	//AADD(aLista, "000020") //DESCONTO CLIENTE
    //AADD(aLista, "000000") //ADMINISTRADORES
    //AADD(aLista, "000008") //ADMINISTRADORES
	
	cLista:=AllTrim(SuperGetMV("VD324GRUPO",.F.,"/C/D/"))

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
