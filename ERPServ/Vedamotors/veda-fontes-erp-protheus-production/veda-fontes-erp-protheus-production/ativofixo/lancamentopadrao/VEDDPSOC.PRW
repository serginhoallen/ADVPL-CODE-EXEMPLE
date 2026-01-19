#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDDPSOC  ºAutor  ³Fabricio Cargnin    º Data ³  10/29/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa para cálculo do valor da contabilização para rea-  º±±
±±º          ³valiação societária.                                        º±±
±±º          ³Até a baixa total FISCAL do bem o sistema deve deduzir do   º±±
±±º          ³valor da reavaliacao a depreciação fiscal. Como existem     º±±
±±º          ³dois tipos é necessário fazer o cálculo proporcional para   º±±
±±º          ³os tipos 10 e 16 (N3_TIPO)                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function VEDDPSOC(cTipo)
*****************************
Local nValor	:=0
Local cFilTp	:=SuperGetMV("VD_TPDPSOC",.F.,"'16','10'")
Local cTpMaior  :=SuperGetMV("VD_TPDPSOM",.F.,"16")   /// Preencher sempre este parâmetro com o maior tipo calculado
Local cQuery
Local aCalc		:={}
Local nSoma
Local nPos

If cTipo==cTpMaior //// .and. (SN3->N3_CBASE<>_VEDDPSOCC  .or. _VEDDPSOCI<>SN3->N3_ITEM)
	
	nValor:=SN3->N3_VRDMES1
	
	cQuery:= " SELECT SUM(N3_VRDMES1) N3_VRDMES1  FROM "+RetSqlTab("SN3")+" WHERE "
	cQuery+= " 	 N3_FILIAL='"+xFilial("SN3")+"' AND N3_CBASE='"+SN3->N3_CBASE+"' AND N3_ITEM='"+SN3->N3_ITEM+"'  AND N3_TIPO NOT IN ("+cFilTp+") AND "
	cQuery+= " 	 N3_VRDMES1>0 AND SN3.D_E_L_E_T_<>'*'"
	
	If Select("ATF2")<>0
		DbSelectArea("ATF2")
		DbCloseArea("ATF2")
	Endif
	
	TCQUERY cQuery NEW ALIAS "ATF2"     ///// Depreciação FISCAL do mes

	cQuery:= " SELECT SUM(N3_VRDMES1) N3_VRDMES1 FROM "+RetSqlTab("SN3")+" WHERE "
	cQuery+= " 	 N3_FILIAL='"+xFilial("SN3")+"' AND N3_CBASE='"+SN3->N3_CBASE+"' AND N3_ITEM='"+SN3->N3_ITEM+"' AND N3_TIPO IN ("+cFilTp+") AND "
	cQuery+= " 	 N3_VRDMES1>0 AND SN3.D_E_L_E_T_<>'*'"
	
	If Select("ATF3")<>0
		DbSelectArea("ATF3")
		DbCloseArea("ATF3")
	Endif
	
	TCQUERY cQuery NEW ALIAS "ATF3"  /// Total da Depreciação Reavaliação Societária

        If ATF2->(!Eof())
		nValor:= ATF3->N3_VRDMES1-ATF2->N3_VRDMES1
	Else
		nValor:= SN3->N3_VRDMES1
	Endif

	
Endif

Return nValor       


User function TesteATF()
************************
Local nTipo:="10"
SN3->(DBGoto(5687))

u_VEDDPSOC(nTipo)

Return
