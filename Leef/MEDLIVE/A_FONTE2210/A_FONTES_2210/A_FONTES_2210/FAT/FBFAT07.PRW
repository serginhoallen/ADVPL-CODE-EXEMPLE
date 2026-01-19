//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "TBIConn.ch"
#Include 'TOPCONN.CH'
//Variáveis Estáticas
/*/{Protheus.doc} FBFAT07
Função para cadastros
@author Paulo Soares
@since 25/05/2022
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FBCNT04()
    @obs Os campos chave usado entre cabeçalho e grid são:
/*/
User Function FBFAT07()
	Local lRet:=.F.
	If Pergunte('FBFAT07',.T.)
		If Empty(MV_PAR01).OR. Empty(MV_PAR02)
			FWAlertInfo("Informe os filtros de data." ,  "ATENÇÃO")
			Return nil
		Endif
		If Empty(MV_PAR03)
			FWAlertInfo("Informe os filtros de local." ,  "ATENÇÃO")
			Return nil
		Endif
	Endif
	If !ExistDir(Alltrim(MV_PAR03))
		FWAlertInfo("Diretorio não existe." ,  "ATENÇÃO")
		Return nil
	EndIf
	Processa({|| lRet:=fFat07()}, "Filtrando...")

	If lRet
		FWAlertSuccess("Intervalo de datas processado com sucesso.", "Sucesso")
	else
		FWAlertInfo("Atenção, não encontramos resgistros para o filtro aplicado." ,  "ATENÇÃO")
	Endif




Return nil

STATIC Function fFat07()
	Local lRet:=.F.
	Local aArq:={}
	Local nx:=0
	LOCAL nPos :=0
	Local cEnter := CHR(13)+CHR(10)
	Local cMes:=' '
	Local cAno:=' '
	Local cDia:=' '
	Local nAtual := 0
	Local nTotal := 0
	//Local cCodCd := ''  //Código CD 04 caracter Código do CD (informado pela IQVIA)
	//Local cDataTrans:= '' //Data da Transacao 08 caracter Data da Compra “ddmmaaaa”
	//Local cCnpjComprador :=' ' //CNPJ Comprador 14 caracter CNPJ do Comprador
	//Local cSubcanal:=' '
	//Local cUfComprador :=' ' // UF comprador 02 caracter UF do comprador(Ex.: “SP”)
	//Local codProduto :=' ' //Código produto 13 caracter Código do produto no seu cadastro (completar com zeros a esquerda)
	//Local cNomeProduto:=' ' //Nome do produto/ apresentação 70 caracter Descrição completa do produto (ex: LIPITOR TABL F.COATE 10mg x 30)
	//Local cQuantidade:='' // 08 caracter Quantidade da ocorrência (completar com zeros a esquerda)
	//Local cPrecoVenda:=''
	/*Preço venda 10 caracter Valor Unitario de venda – valor efetivamente pago pelo cliente, já com descontos aplicados e ICMS de substituição
	incluso (quando aplicável) Excluir vírgula Ex.: R$100,00 = 0000010000 (preencher com zeros a esquerda)*/
	//Local cAliqICMS:=' '// Alíquota de ICMS 04 caracter Excluir vírgula Ex.: 18,00% = 1800 (preencher com zeros a esquerda)
	//Local cVlIcms :=' ' // Valor do ICMS 10 caracter Excluir vírgula Ex.: R$18,00 = 0000001800 (preencher com zeros a
	///local cVlIcmsSub :=' ' //Valor ICMS de substituição 10 caracter Excluir vírgula Ex.: R$18,00 = 0000001800 (preencher com zeros a esquerda
	Local cQuery:=' '
	Local cTexto:=' '
	Local cNomeArq:=' '
	Local cCodIqvia:=''
	Local cSubcanal:=' '
	lOCAL cSub:=' '
	cQuery +=" SELECT * FROM " + RetSqlName('SF2') + " AS SF2 INNER JOIN " + RetSqlName('SD2') + "   AS SD2 ON"
	cQuery +=" SF2.F2_FILIAL =SD2.D2_FILIAL"
	cQuery +=" AND SF2.F2_DOC =SD2.D2_DOC"
	cQuery +=" WHERE  SF2.D_E_L_E_T_ =' '"
	cQuery +=" AND SD2.D_E_L_E_T_ =' '"
	cQuery +=" AND SF2.F2_TIPO ='N'"
	cQuery +=" AND SF2.F2_EMISSAO >='" +  DTOS(MV_PAR01) + "'"
	cQuery +=" AND SF2.F2_EMISSAO <='" +  DTOS(MV_PAR02) + "'"

	If SELECT("QRY")>0
		dbselectarea("QRY")
		QRY->(DbCloseArea())
	Endif
	TcQuery cQuery New Alias "QRY"
	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	ProcRegua(nTotal)

	//Percorre todos os registros da query
	QRY->(DbGoTop())
	While QRY->(!Eof())

		lRet:=.T.
		cTexto:=''
		cTexto+= IIF(QRY->F2_FILIAL='0101','4292','4293') //Local cCodCd := ''  //Código CD 04 caracter Código do CD (informado pela IQVIA)
		cTexto+=QRY->F2_EMISSAO//Local cDataTrans:= '' //Data da Transacao 08 caracter Data da Compra “ddmmaaaa”
		cTexto+=posicione("SA1",1,xFilial('SA1')+QRY->F2_CLIENTE+QRY->F2_LOJA,"A1_CGC") //Local cCnpjComprador :=' ' //CNPJ Comprador 14 caracter CNPJ do Comprador
		cSub:=Rtrim(posicione("SA1",1,xFilial('SA1')+QRY->F2_CLIENTE+QRY->F2_LOJA,"A1_SATIV2"))
		cSubcanal:=Posicione("SX5",1,xFilial("SX5")+'T3'+ cSub,"X5_DESCRI")
		If cSubcanal='FARMACIA'
			cTexto+=' 1' //Local cSubcanal:=' '
		ElseIf cSubcanal='FARMACIAS BN'
			cTexto+='41' //Local cSubcanal:=' '
		ElseIf cSubcanal='ORGAOS PUBLICOS'
			cTexto+='12' //Local cSubcanal:=' '
		ElseIf cSubcanal='HOSPITAL, GOVERNO E NAO LUCRAT'
			cTexto+='22' //Local cSubcanal:=' '
		ElseIf cSubcanal='HOSPITAL'
			cTexto+='32' //Local cSubcanal:=' '
		ElseIf cSubcanal='CLINICAS'
			cTexto+='42' //Local cSubcanal:=' '
		ElseIf cSubcanal='ASSISTENCIA MEDICA'
			cTexto+='53' //Local cSubcanal:=' '
		ElseIf cSubcanal='COMERCIO ATACADISTA'
			cTexto+='73' //Local cSubcanal:=' '
		else
			cTexto+='63' //Local cSubcanal:=' '
		EndIf

		cTexto+=QRY->F2_EST //Local cUfComprador :=' ' // UF comprador 02 caracter UF do comprador(Ex.: “SP”)
		cTexto+=fomatarValor(QRY->D2_COD,13) //Local codProduto :=' ' //Código produto 13 caracter Código do produto no seu cadastro (completar com zeros a esquerda)
		cTexto+=PADL(posicione("SB1",1,xFilial('SB1')+QRY->D2_COD,"B1_DESC"),70) //Local cNomeProduto:=' ' //Nome do produto/ apresentação 70 caracter Descrição completa do produto (ex: LIPITOR TABL F.COATE 10mg x 30)
		cTexto+=fomatarValor(QRY->D2_QUANT,8) //Local cQuantidade:='' // 08 caracter Quantidade da ocorrência (completar com zeros a esquerda)
		cTexto+=fomatarValor(QRY->D2_PRCVEN,10) //Local cPrecoVenda:=''
		/*Preço venda 10 caracter Valor Unitario de venda – valor efetivamente pago pelo cliente, já com descontos aplicados e ICMS de substituição
		incluso (quando aplicável) Excluir vírgula Ex.: R$100,00 = 0000010000 (preencher com zeros a esquerda)*/
		cTexto+= fomatarValor(QRY->D2_PICM,4) //Local cAliqICMS:=' '// Alíquota de ICMS 04 caracter Excluir vírgula Ex.: 18,00% = 1800 (preencher com zeros a esquerda)
		cTexto+=fomatarValor(QRY->D2_VALICM,10) //Local cVlIcms :=' ' // Valor do ICMS 10 caracter Excluir vírgula Ex.: R$18,00 = 0000001800 (preencher com zeros a
		cTexto+= fomatarValor(QRY->D2_ICMSRET,10) ///local cVlIcmsSub :=' ' //Valor ICMS de substituição 10 caracter Excluir vírgula Ex.: R$18,00 = 0000001800 (preencher com zeros a esquerda
		cTexto+= 'N' + cEnter
		cMes:='M'+SubStr(QRY->F2_EMISSAO, 5, 2)
		cAno:='Y' +SubStr(QRY->F2_EMISSAO, 1, 4)
		cDia:='.D'+SubStr(QRY->F2_EMISSAO, 7, 2)
		cCodIqvia:=If(QRY->F2_FILIAL='0101','4292','4293')
		if (nPos:=aScan( aArq, {|x| x[1] == 'PM'+cCodIqvia+cMes+cAno +cDia } )) == 0
			aadd(aArq,{'PM'+cCodIqvia+cMes+cAno +cDia,cTexto})
		Else
			aArq[nPos][2]+=cTexto
		endif
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		QRY->(dbSkip())
	Enddo
	For nx:=1 To Len(aArq)
		cNomeArq:=RTRIM(MV_PAR03) +if(Right(RTRIM(MV_PAR03),1)='\','','\')+aArq[nx][1]
		MemoWrite(cNomeArq, aArq[nx][2])
	Next


Return lRet
Static Function fomatarValor(nValor,nTamanho)
	Local cValor

	If VALTYPE(nValor)='N'
		cValor:=CValToChar(nValor)
	else
		cValor:=nValor
	EndIf
	cValor:=LTRIM(RTRIM(cValor))
	cValor:=STRTRAN(cValor,".","")
	cValor:=PADL(cValor,nTamanho,"0")
Return cValor
