#include "rwmake.ch"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED321.PRW บAutor Willian Wamserณ      บ Data ณ  24/02/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para habilitar/desabilitar campo SRA_SALARIO		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function VED321()
	Local i:=1
	Local j:=1 
	Local cCodUsu:=RetCodUsr()
	Local lAchou := .F.
	Local aGrupoUsu:= {}
	Local aLista := {}
	
	aGrupoUsu:= UsrRetGrp(cCodUsu)

	AADD(aLista, "000000") //ADMINISTRADORES
	AADD(aLista, "000019") //ALTERA SALARIO
	//AADD(aLista, "000008") //OUTRO GRUPO PARA TESTE
	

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

Return lAchou