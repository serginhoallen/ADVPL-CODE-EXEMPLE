#include 'protheus.ch'
#include 'parmtype.ch'

user function XMLENV01()
	Local 	aParam 		:= 	{}
	Local 	aProd 		:= 	PARAMIXB[1] // Dados do produto
	Local 	aDest 		:= 	PARAMIXB[4] // Dados do tomador
	Local 	aNota 		:= 	PARAMIXB[5] // Dados da nota
	Local 	aDupl 		:= 	PARAMIXB[6] // Dados da duplicata
	Local 	aDeduz 		:= 	PARAMIXB[7] // Valores
	Local 	aTotal 		:= 	PARAMIXB[8] // Valor total
	Local 	aISSQN 		:= 	PARAMIXB[9] // Valor dos impostos
	Local 	aAIDF 		:= 	PARAMIXB[10] // Dados tabela AIDF
	Local 	aInterm 	:= 	PARAMIXB[11] // Dados do intermediário
	Local 	aRetido 	:= 	PARAMIXB[12] // Valores retidos
	Local 	aDeducao 	:= 	PARAMIXB[13] // Valores dedução
	Local	aConstr 	:= 	PARAMIXB[14] // Dados construção civil

	Local 	cMensCli 	:= 	PARAMIXB[2] // Mensagem cliente
	Local 	cMensFis 	:= 	PARAMIXB[3] // Mensagem fiscal
	Local 	cNatOper 	:= 	PARAMIXB[15] //Discriminação NF

	Local	aArea		:=	GetArea()
	Local	aAreaSF2	:=	SF2->(GetArea())
	Local   aAreaSD2    :=  SD2->(GetArea())
	Local   aAreaSC5    :=  SC5->(GetArea())

	SF2->(dbSetOrder(1))// F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_FORMUL, R_E_C_N_O_, D_E_L_E_T_
	If SF2->(dbSeek(xFilial("SF2")+aNota[2]+aNota[1]))
		
		//If AllTrim(SM0->M0_CODMUN) == "3550308" // São Paulo
		If AllTrim(SM0->M0_CODMUN) == "3552205" // Sorocaba
			cMensCli += +Chr(13) + Chr(10) + U_AMBMsgCp(SF2->F2_CLIENTE,SF2->F2_LOJA,SF2->F2_DOC,SF2->F2_SERIE)
		ElseIf cFilAnt $ SuperGetMv("ES_MSGRET",.F.,"")
			cNatOper += +Chr(13) + Chr(10) + U_AMBMsgCp(SF2->F2_CLIENTE,SF2->F2_LOJA,SF2->F2_DOC,SF2->F2_SERIE)
		Else
			cMensCli += +Chr(13) + Chr(10) + U_AMBMsgCp(SF2->F2_CLIENTE,SF2->F2_LOJA,SF2->F2_DOC,SF2->F2_SERIE)
		EndIf

		SD2->(dbSetOrder(3))
		SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))

		SC5->(dbSetOrder(1))
		If SC5->(dbSeek(xFilial("SC5")+SD2->D2_PEDIDO)) .AND. !Empty(SC5->C5_ZZMENN3)
			If SuperGetMv("AM_INIBMSG",.F.,.F.)
				cNatOper := SC5->C5_ZZMENN3
			Else
				cNatOper += IIf(!Empty(cNatOper),Chr(13)+Chr(10)," ")+SC5->C5_ZZMENN3
			EndIf
		EndIf
	EndIf

	If AllTrim(SM0->M0_CODMUN) == "3552205" // Sorocaba
		aNota[1] := "NF"
	EndIf

	//aProd[nX][41]:= "SERVICOS DE COLETAS"  // PERSONALIZAR A DESCRICAO DO PRODUTO

	aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aDupl,aDeduz,aTotal,aISSQN,aAIDF,aInterm,aRetido,aDeducao,aConstr,cNatOper}

	RestArea(aAreaSC5)
	RestArea(aAreaSD2)
	RestArea(aAreaSF2)
	RestArea(aArea)

return (aParam)
