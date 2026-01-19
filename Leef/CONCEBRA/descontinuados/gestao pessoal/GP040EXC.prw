#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GP040EXC  ºAutor  ³ Diego Bueno         º Data ³  22/08/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Este ponto de entrada é utilizado para o usuário definir   º±±
±±º          ³ se deve ou não excluir a rescisão. Deve retornar .T. para  º±±
±±º          ³ não permitir a exclusão ou .F. para permitir a exclusão.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra - Evitar duplicidade de pagamento.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
User Function GP040EXC()
Local lRetorno := .F.
Local aArea    := GetArea()
Local aAreaRC1 := RC1->(GetArea())
Local aAreaSE2 := SE2->(GetArea())

DbSelectArea("RC1")
if ! RC1->(DBOrderNickname("RC1_MAT")) // RC1_FILIAL+RC1_MAT+RC1_TIPO+RC1_COMPET                                                                                                                           
	MsgStop("ERRO: Indíce RC1_MAT não encontrada na tabela de Titulos da Folha (RC1). Reportar ao T.I.","Encerra Medição") 
	lRetorno := .T.
endif

if RC1->(DbSeek( SRA->( RA_FILIAL + RA_MAT  + "RES" ),.F.))
	
	While ! RC1->(EOF()) .And. RC1->(RC1_FILIAL+RC1_MAT+RC1_TIPO) == SRA->( RA_FILIAL + RA_MAT  + "RES" )	
				
				DbSelectArea("SE2")
				SE2->(DbSetOrder(1))
				if SE2->(DbSeek( xFilial("SE2") + RC1->RC1_PREFIX + RC1->RC1_NUMTIT + SPACE(TamSx3("E2_PARCELA")[1]) + RC1->RC1_TIPO ))

					MsgInfo("Título já gerado no Contas à Pagar com Prefixo " + AllTrim(RC1->RC1_PREFIX) + " e Numero "+AllTrim(RC1->RC1_NUMTIT)+" por este cálculo de Rescisao! Solicitar ao Departamento Financeiro a exclusão.","TITULO GERADO") 
					lRetorno := .T.  // .T. BLOQUEIA
					exit
				
				endif
		
		RC1->(DbSkip())
	End

endif

RestArea(aAreaRC1)
RestArea(aAreaSE2)
RestArea(aArea) 

RETURN(lRetorno)
*/