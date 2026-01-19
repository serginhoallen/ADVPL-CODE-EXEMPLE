#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TM250XML ºAutor  ³ Experfite          º Data ³  01/Jul/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE para manipulação do XML enviado à REPOM no método       º±±
±±º          ³ EmiteContrato                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Getel Transportes                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TM250XML()
Local cXMLPE  := PARAMIXB[1]
Local aAreas  := {DUD->(GetArea()),;
						DT5->(GetArea()),;
						DUM->(GetArea()),;
						SB1->(GetArea()),;
						SA1->(GetArea()),;
						GetArea() }
Local nPosAux  := 0
Local cTagAbr  := ""
Local cTagFec  := ""
Local cProduto := ""
Local cNCM     := ""
Local cCliDes  := ""
Local cCNPJ    := ""
Local cRazao   := ""
Local lPrdDiv  := .F.

//-- Percorre Documentos da Viagem
DUD->(DbSetOrder(2))
DUD->(DbSeek(xFilial('DUD')+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DTR')+DTR->(DTR_FILORI+DTR_VIAGEM)

	//-- Busca a Ordem de coleta da viagem
	DT5->(DbSetOrder(4)) //-- DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
	If DT5->(DbSeek(xFilial('DT5')+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))

		//-- Guarda o último Destinatário da Viagem para envio
		If !Empty(DT5->(DT5_CLIDES+DT5_LOJDES)) .And. Empty(cCliDes)
			cCliDes := DT5->(DT5_CLIDES+DT5_LOJDES)
		EndIf

		//-- Busca os Produtos da Ordem de Coleta
		DUM->(DbSetOrder(1)) //-- DUM_FILIAL+DUM_FILORI+DUM_NUMSOL+DUM_ITEM
		DUM->(DbSeek(xFilial("DUM")+DT5->DT5_FILORI+DT5->DT5_NUMSOL))
		While DUM->(!Eof()) .And. DUM->DUM_FILIAL + DUM->DUM_FILORI + DUM->DUM_NUMSOL == xFilial("DUM") + DT5->DT5_FILORI + DT5->DT5_NUMSOL
			//-- Caso exista mais de um produto na Ordem de Coleta, não muda o código NCM (que está como 0001 - Fracionado, por padrão)
			If Empty(cProduto) .And. !lPrdDiv
				cProduto := DUM->DUM_CODPRO
			ElseIf !lPrdDiv .And. cProduto != DUM->DUM_CODPRO
				cProduto := "" 
				lPrdDiv := .T.
			EndIf
				
			DUM->(DbSkip())
		EndDo
	EndIf

	DUD->(DbSkip())
EndDo
               
//-- Verifica NCM => antt_ncm_codigo_classificacao_mercadoria
cTagAbr := "<antt_ncm_codigo_classificacao_mercadoria>"
cTagFec := "</antt_ncm_codigo_classificacao_mercadoria>"
If !Empty(cProduto) .And. (nPosAux := At(cTagAbr,cXMLPE)) > 0
	cNCM   := cTagAbr + Substr(Posicione("SB1", 1, xFilial("SB1") + cProduto, "B1_POSIPI"),1,4) + cTagFec
	cXMLPE := Substr(cXMLPE,1,nPosAux-1) + cNCM + Substr(cXMLPE,At(cTagFec,cXMLPE) + Len(cTagFec))

	//-- Verifica Destinatário => carga_destinatario_cpf_cnpj
	cTagAbr := "<carga_destinatario_cpf_cnpj>"
	cTagFec := "</carga_destinatario_cpf_cnpj>"
	If !Empty(cCliDes) 
		cCNPJ  := cTagAbr + Posicione("SA1", 1, xFilial("SA1") + cCliDes, "A1_CGC"  ) + cTagFec
		//-- Se encontrar a TAG, substitui a mesma, senão, a inclui antes da próxima TAG => carga_unidade_codigo
		If (nPosAux := At(cTagAbr,cXMLPE)) > 0
			cXMLPE := Substr(cXMLPE,1,nPosAux-1) + cCNPJ + Substr(cXMLPE,At(cTagFec,cXMLPE) + Len(cTagFec))
		Else
			cTagAbr := "<carga_unidade_codigo>"
			cTagFec := "</carga_unidade_codigo>"
			If (nPosAux := At(cTagAbr,cXMLPE)) > 0
				cXMLPE := Substr(cXMLPE,1,nPosAux-1) + cCNPJ + Substr(cXMLPE,nPosAux)
			EndIf
		EndIf
	EndIf
	
	//-- Verifica Destinatário => carga_destinatario_nome_razao_social
	cTagAbr := "<carga_destinatario_nome_razao_social>"
	cTagFec := "</carga_destinatario_nome_razao_social>"
	If !Empty(cCliDes) 
		cRazao := cTagAbr + Posicione("SA1", 1, xFilial("SA1") + cCliDes, "A1_NOME") + cTagFec
		//-- Se encontrar a TAG, substitui a mesma, senão, a inclui antes da próxima TAG => carga_unidade_codigo
		If (nPosAux := At(cTagAbr,cXMLPE)) > 0
			cXMLPE := Substr(cXMLPE,1,nPosAux-1) + cRazao + Substr(cXMLPE,At(cTagFec,cXMLPE) + Len(cTagFec))
		Else
			cTagAbr := "<carga_unidade_codigo>"
			cTagFec := "</carga_unidade_codigo>"
			If (nPosAux := At(cTagAbr,cXMLPE)) > 0
				cXMLPE := Substr(cXMLPE,1,nPosAux-1) + cRazao + Substr(cXMLPE,nPosAux)
			EndIf
		EndIf
	EndIf
EndIf

//-- Restaura ponteiro dos Aliases
aEval(aAreas,{|xArea| RestArea(xArea) })

Return cXMLPE