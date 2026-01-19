#include "rwmake.ch"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED481 บAutor Willian Wamserณ      บ Data ณ  24/11/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte para habilitar/desabilitar campos de desconto mix     บฑฑ
ฑฑบDesc.     ณ(C5_DESC6) na SC5.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function VED481()

	Local i:=1
	Local j:=1 
	Local cCodUsu:=RetCodUsr()
	Local lAchou := .F.
	Local aGrupoUsu:= {}
	Local aLista := {}
    Local cLista:=""
	
    cLista:=AllTrim(SuperGetMV("VD481GRUPO",.F.,"/C/D/"))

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
