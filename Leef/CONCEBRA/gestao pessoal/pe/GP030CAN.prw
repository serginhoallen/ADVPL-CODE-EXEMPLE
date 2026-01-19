#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GP030CAN ºAutor  ³ Diego Bueno         º Data ³  22/08/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ O Ponto e Entrada GP030CAN valida exclusao de ferias caso  º±±
±±º         ³titulo ja baixado no Financeiro. O retorno deve ser lógico   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra - Evitar duplicidade de pagamentos                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function GP030CAN()

Local lRetorno := .T.
Local aArea    := GetArea()
Local aAreaRC1 := RC1->(GetArea())
Local aAreaSE2 := SE2->(GetArea())

DbSelectArea("RC1")
if ! RC1->(DBOrderNickname("RC1_MAT")) // RC1_FILIAL+RC1_MAT+RC1_TIPO+RC1_COMPET                                                                                                                           
	MsgStop("ERRO: Indíce RC1_MAT não encontrada na tabela de Titulos da Folha (RC1). Reportar ao T.I.","Encerra Medição") 
	lRetorno := .F.
endif
if RC1->(DbSeek( SRH->( RH_FILIAL + RH_MAT  + "FER" ),.F.))
	
	While ! RC1->(EOF()) .And. RC1->(RC1_FILIAL+RC1_MAT+RC1_TIPO) == SRH->( RH_FILIAL + RH_MAT  + "FER" )	

		if SubStr(RC1->RC1_COMPET,3,4) == SubStr(DtoS(SRH->RH_DATAINI),1,4) .Or. SubStr(RC1->RC1_COMPET,3,4) == SubStr(DtoS(SRH->RH_DATAFIM),1,4)
				
				DbSelectArea("SE2")
				SE2->(DbSetOrder(1))
				if SE2->(DbSeek( xFilial("SE2") + RC1->RC1_PREFIX + RC1->RC1_NUMTIT + SPACE(TamSx3("E2_PARCELA")[1]) + RC1->RC1_TIPO ))

					MsgInfo("Título já gerado no Contas à Pagar com Prefixo " + AllTrim(RC1->RC1_PREFIX) + " e Numero "+AllTrim(RC1->RC1_NUMTIT)+" por este cálculo de Férias! Solicitar ao Departamento Financeiro a exclusão.","TITULO GERADO") 
					lRetorno := .F.
					exit
				
				endif
		
		endif

		RC1->(DbSkip())
	End

endif

RestArea(aAreaRC1)
RestArea(aAreaSE2)
RestArea(aArea) 

Return(lRetorno)
