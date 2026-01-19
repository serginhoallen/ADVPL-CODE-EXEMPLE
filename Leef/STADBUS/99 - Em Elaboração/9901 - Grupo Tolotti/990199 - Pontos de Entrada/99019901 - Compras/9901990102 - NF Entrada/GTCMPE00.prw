
#Include "Protheus.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³				ºAutor	³Dario Jr		º Data ³	16/05/18	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-COMPRAS-PONTOS DE ENTRADA - 00				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	PONTOS DE ENTRADA DO MÓDULO COMPRAS							º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGACOM - DOCUMENTO DE ENTRADA					º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	MT107C	 - MATA103 - A100F4()								º±±
±±º			³	MT107D	 - MATA103											º±±
±±º			³	MT103IP2 - MATA103											º±±
±±º			³																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

/////////////////////////////////////////////////////////////////////////////
//	ESTE P.E. ADICIONA ITENS (CABEÇALHO) NA CONSULTA F4 (PED COM)
User Function MT100C7C

aDet := ParamIxb

    Aadd(	aDet, RetTitle("C7_OP"		))
    Aadd(	aDet, RetTitle("C7_CONTA"	))
    Aadd(	aDet, RetTitle("C7_CC"		))
    Aadd(	aDet, RetTitle("C7_TES"		))

Return(aDet)

/////////////////////////////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////////////
//	ESTE P.E. ADICIONA ITENS (PARA CADA LINHA) NA CONSULTA F4 (PED COM)
User Function MT100C7D

aDet := ParamIxb

    Aadd(	aDet, SC7->C7_OP	)
    Aadd(	aDet, SC7->C7_CONTA	)
    Aadd(	aDet, SC7->C7_CC	)
    Aadd(	aDet, SC7->C7_TES	)

Return(aDet)
/////////////////////////////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////////////
//	ESTE P.E. EFETUA AJUSTE NO ACOLS APÓS O VÍNCULO COM PEDIDO DE COMPRA
User Function MT103IP2
   // ponto comentado em 18/08/20 - dario+machado
   //Local nItm	:=	PARAMIXB[1]
   //Local nPDesc	:=	aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SDESCRI" 	})
   //Local nPNmOp	:=	aScan(aHeader,{|x| Alltrim(x[02]) == "D1_OP" 		})
   //aCols[ nItm,nPDesc] :=	SC7->C7_DESCRI
   //aCols[ nItm,nPNmOp] :=	SC7->C7_OP
Return
/////////////////////////////////////////////////////////////////////////////