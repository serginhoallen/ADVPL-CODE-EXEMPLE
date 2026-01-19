#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TBICONN.CH" 
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include "rwmake.ch"
User Function FISTRFNFE()
// ****
// Leef - Assis 16/08/19   - Chamado 43507 criado
// Leef - Machado 19/01/22 - Chamado 58660 alteração.
// Leef - Assis 28/03/22   - Chamado 60108 criado
/*
   aRotina_FISTRFNFE[7][1] -> C (    5) [DANFE]
          aRotina_FISTRFNFE[7][2] -> ARRAY (    2) [...]
               aRotina_FISTRFNFE[7][2][1] -> ARRAY (    4) [...]
                    aRotina_FISTRFNFE[7][2][1][1] -> C (   11) [Imp. Padrão]
                    aRotina_FISTRFNFE[7][2][1][2] -> C (   11) [SpedDanfe()]
                    aRotina_FISTRFNFE[7][2][1][3] -> N (   15) [         0.0000]
                    aRotina_FISTRFNFE[7][2][1][4] -> N (   15) [         3.0000]
               aRotina_FISTRFNFE[7][2][2] -> ARRAY (    4) [...]
                    aRotina_FISTRFNFE[7][2][2][1] -> C (   13) [Imp. Etiqueta]
                    aRotina_FISTRFNFE[7][2][2][2] -> C (   12) [SpedDnfEtq()]
                    aRotina_FISTRFNFE[7][2][2][3] -> N (   15) [         0.0000]
                    aRotina_FISTRFNFE[7][2][2][4] -> N (   15) [         3.0000]
*/
Local _xaRotina:=aRotina
Local xxx := 1
For xxx:=1 to len(_xaRotina)
    if "DANFE"$Upper(_xaRotina[xxx,1])
	      aMenuDanfe:=_xaRotina[xxx,2]
		  AADD(aMenuDanfe,{"(e)Boleto",'U_NFEBOL()',0,3})
		  _xaRotina[xxx,2]:=aMenuDanfe
	endif
Next
aadd(aRotina,{'Preview DANFE','u_DfePrw()',0,2,0,NIL})
aRotina:=_xaRotina
Return Nil              

User Function NFEBOL()
Local lSaidaLeef:= .F.   // Leef - Assis(160819)- Variavel para definir se tem registro na SE1(C.R.)
Local _xDoc:=""
Local _xSer:=""
Local _xFil := xFilial("SF2")
aArea:= getarea()
Pergunte("NFSIGW",.F.)
_xDoc:=MV_PAR01
_xSer:=MV_PAR03
SF2->(DbsetOrder(1))
SF2->(dbseek(xFilial("SF2") + _xDoc + _xSer))
SE1->(DbsetOrder(1))
SE1->(dbseek(xFilial("SE1") + _xSer + _xDoc))
Do While xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM == _xFil +_xSer + _xDoc .And. !(SE1->(Eof()))
	ConOut("#Leef-console# FISTRFNFE - Gerou SE1 - "+ SE1->E1_NUM)
	lSaidaLeef:= .T.  // Leef - Assis(10/09/19) - Tem Registro na SE1.
	SE1->(dbSkip())
EndDo
if lSaidaLeef
   u_LfGrvNN(lSaidaLeef,.T.,.T.,.F.) // fonte encontra-se no PE_M460FIM.PRW
else
   Alert("Não há Titulo para NF/Serie = "+ SF2->F2_DOC+"/"+SF2->F2_SERIE+"  da Filial "+SF2->F2_FILIAL)
end if
RestArea(aArea)
return
