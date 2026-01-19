#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M410ALOK  ºAutor  ³Fabricio Cargnin    º Data ³  06/07/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE na alteração do pedido de vendas para alertar o usuário º±±
±±º          ³da existência de inicio de separação do pedido na expedição º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


**********  IMPORTANTE : Este PE é chamado pelo PE M410VRES na eliminação de resíduo da MATA410 ****************
*/
User function M410ALOK()
************************
	Local lRet:=.T.
	Local cQuery

	cQuery:="	SELECT TOP 1 C9_PEDIDO FROM "+RetSqlTab("SC9")
	cQuery+="			WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+SC5->C5_NUM+"' AND D_E_L_E_T_<>'*' AND C9_NFISCAL=' ' AND C9_VDEXPST<>' ' AND C9_VDEXPST<>'F' "

	If Select("QRYCOMP") <> 0
		QRYCOMP->(dbCloseArea())
	Endif

	TCQUERY cQuery NEW ALIAS "QRYCOMP"

	If QRYCOMP->(!Eof())
		Aviso("Alteracao Bloqueada","Este pedido já está em processo de separação na expedição. Solicite liberação pelo departamento de expedição para proceder a alteração!",{"Volta"})
		lRet:=.F.
	Else
		
		cQuery:="	SELECT TOP 1 C9_PEDIDO FROM "+RetSqlTab("SC9")
		cQuery+="			WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+SC5->C5_NUM+"' AND D_E_L_E_T_<>'*' AND C9_NFISCAL=' ' AND C9_SEQFAT<>' '  "
		
		If Select("QRYCOMP") <> 0
			QRYCOMP->(dbCloseArea())
		Endif
		
		TCQUERY cQuery NEW ALIAS "QRYCOMP"
		
		If QRYCOMP->(!Eof())
			Aviso("Alteracao Bloqueada","Este pedido já está em processo de FATURAMENTO (Em fila de preparação de NF). Aguarde o faturamento para proceder a alteração!",{"Volta"})
			lRet:=.F.
		Else

			cQuery:="	SELECT TOP 1 Z06_PRODUT FROM "+RetSqlTab("Z06")
			cQuery+="	WHERE "+RetSqlFil("Z06")+" AND Z06_PEDIDO='"+SC5->C5_NUM+"' AND D_E_L_E_T_<>'*'  "

			If ALTERA
				cQuery+=" 		AND Z06_NF=' ' AND  NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO=Z06_PEDIDO AND C9_NFISCAL<>' ' AND C9_AGREG=Z06_AGREG AND SC9.D_E_L_E_T_<>'*')"
			Endif
			
			If Select("QRYCOMP") <> 0
				QRYCOMP->(dbCloseArea())
			Endif
			
			TCQUERY cQuery NEW ALIAS "QRYCOMP"
			
			If QRYCOMP->(!Eof())
				
				lRet:=Aviso("Itens já separados","Este pedido já está em processo de separação na expedição. Continuar?",{"Sim","Não"})==1
				
			Endif
			
		Endif
	Endif

	If Select("QRYCOMP") <> 0
		QRYCOMP->(dbCloseArea())
	Endif

	If(ProcName(1)<>"U_M410VRES")
		U_VED461("M410ALOK")
	EndIf
	
Return lRet
