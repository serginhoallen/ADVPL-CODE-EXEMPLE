#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT450FIM  ºAutor  ³Fabricio Cargnin    º Data ³  08/04/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE na liberação manual de credito do pedido                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function MT450FIM
**********************
Local cPedido 	:= ParamIxb[1]
Local aArea   	:= GetArea()
Local aAreaSC5  := SC5->(getArea())
Local cQuebra	:=chr(13)+chr(10)
Local cEmailGer :=U_fEmailGRP("000014")

SC5->(dbSetOrder(1))

If SC5->(dbSeek(xFilial('SC5') + cPedido))
	Reclock("SC5",.F.)
	SC5->C5_VDUSRCR:=cUserName
	SC5->C5_VDCUSCR:=RetCodUsr()
	SC5->C5_VDOBSCR:=Alltrim(SC5->C5_VDOBSCR)+cQuebra+cUserName+"("+DTOC(DDATABASE)+") Liberado Manualmente"
	SC5->(MSUnlock()) 
	
	
	If !Empty(SC5->C5_ENTLIB).and.Empty(SC5->C5_VDBLGER)

		cQuery:=" SELECT TOP 1 C9_PEDIDO FROM "+RetSqlTab("SC9")
		cQuery+=" WHERE "+RetSqlFil("SC9")
		cQuery+=" 	AND C9_PEDIDO='"+SC5->C5_NUM+"' "
		cQuery+=" 	AND C9_BLCRED=' ' "
		cQuery+=" 	AND "+RetSqlDel("SC9")
		
		If Select("TMPSC9") <> 0
			TMPSC9->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC9",.T.,.F.)
		
		If TMPSC9->(!Eof())  //// Pedido está bloqueado por Entrega e está com itens liberados credito
 			U_VDEnvMail("O pedido "+SC5->C5_NUM+" aguarda sua aprovação da entrega fora do padrão. "+chr(13)+chr(10)+"Cliente: "+SA1->A1_NOME,	"Pedido pendente de liberação de entrega "+SC5->C5_NUM,cEmailGer,,,"APROVENTREGA")
	    Endif
	Else
		U_fVerUPCP(SC5->C5_NUM)
    Endif


Endif

	

RestArea(aArea)
RestArea(aAreaSC5)

Return
