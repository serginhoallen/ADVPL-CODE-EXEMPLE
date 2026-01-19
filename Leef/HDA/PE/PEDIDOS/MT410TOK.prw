#include 'totvs.ch'

/*/{Protheus.doc} MT410TOK
Ponto de entrada que valida a gravação do pedido de venda.
@type function
@author Bruno Silva
@since 12/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT410TOK()
	Local lRet := .T.
	Local nOpc := PARAMIXB[1]
	Local dDtEntega
	//	CalcImps()
	// Valida o preenchimento do campo C5_TPFRRED
	If ! Empty(M->C5_REDESP)
		If Empty(M->C5_TPFRRED)
			MsgAlert("Preencha o campo Frt.Redesp.Pg. (Frete Redespacho a Pagar).","ATENÇÃO")
			lRet := .F.
		EndIf
	EndIf	

	//20171127 - A função 'fAltStatus()' estava comentada, retirado comentário para só alterar o status quando retornar true dessa função.  
	If  lRet .And. (INCLUI .Or. (ALTERA .And. fAltStatus())) //.AND. !M->C5_HFINPED $ "O"
		// Valida se volta ou não o pedido para o status '00' ou '01'
		If M->C5_TIPO == "N"
			If fRetStatus() $ "1.4"
				M->C5_HCTRPED := "01" // AP = APROVACAO PENDENTE        
				M->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "01","Z4_DESCRIC")	
				If M->C5_HCTRPED != "01" 
					M->C5_HCTRHIS := M->C5_HCTRHIS + "Alterado para "+ M->C5_HCTRPED +"-"+ Alltrim(Posicione("SZ4",1,xFilial("SZ4") + "1" + "01","Z4_DESCRIC")) +" pelo usuário ("+ Alltrim(__cUserID) +") em '" + DTOC( dDataBase ) + "' "+ Time() +" ;" + CRLF
				Else
					M->C5_HCTRHIS := ""	
				EndIf			
			Else	
				M->C5_HCTRPED := "00" // SS = SEM SITUACAO
				M->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "00","Z4_DESCRIC")
				If M->C5_HCTRPED != "02" 
					M->C5_HCTRHIS := M->C5_HCTRHIS + "Alterado para "+ M->C5_HCTRPED +"-"+ Alltrim(Posicione("SZ4",1,xFilial("SZ4") + "1" + "02","Z4_DESCRIC")) +" pelo usuário ("+ Alltrim(__cUserID) +") em '" + DTOC( dDataBase ) + "' "+ Time() +" ;" + CRLF
				Else
					M->C5_HCTRHIS := ""	
				EndIf
			EndIf			
			M->C5_HMOTREP := ""
			M->C5_HDMOTR  := "" 			
		EndIf	
	EndIf		

	// Valida a data de entrega do pedido de venda
	If lRet .And. Altera .And. M->C5_FECENT != SC5->C5_FECENT
	    IF EMPTY(M->C5_FECENT)     //  MACHADO 14/10/21
		   lRet:=.t.
		else
           lRet := U_fValDtSai(M->C5_FECENT)
		Endif   
	EndIf		

	If Empty(M->C5_HCTRPED)
		//MsgAlert("Entrar em contato com a DWT")
		//lRet := .F.
		If M->C5_TIPO == "N"
			If fRetStatus() $ "1.4"
				M->C5_HCTRPED := "01" // AP = APROVACAO PENDENTE        
				M->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "01","Z4_DESCRIC")	
			Else
				M->C5_HCTRPED := "00" // SS = SEM SITUACAO
				M->C5_HDESSIT := Posicione("SZ4",1,xFilial("SZ4") + "1" + "00","Z4_DESCRIC")
			EndIf
		EndIf
	EndIf 


	dbSelectArea("SC6") 
	SC6->(dbSetOrder(1))
	//20190129 - para ajustar importos com descontos
	If SC6->( MsSeek( xFilial( "SC6" ) + M->C5_NUM ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + M->C5_NUM
			If SC6->C6_VALDESC > 0 .OR. SC6->C6_DESCONT > 0	
				RecLock("SC6", .F.)			
				SC6->C6_HVALDES := SC6->C6_VALDESC									
				SC6->C6_HDESCON := SC6->C6_DESCONT
				SC6->C6_VALDESC := 0								
				SC6->C6_DESCONT := 0
				SC6->C6_PRUNIT := SC6->C6_PRCVEN
				SC6->(MsUnlock())
			Endif
			SC6->( dbSkip() )	
		EndDo			
	Endif
	//CalcImps()
Return lRet

/*/{Protheus.doc} fValDtSai
Valida a data de entrega do pedido de venda. Chamada na validação do campo C5_FECENT, e no PE MT410TOK.
@type function
@author bruno.silva
@since 28/12/2016
@version 1.0
@param dC5FECENT, data, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
IIF(ExisBlock("fValDtSai"),U_fValDtSai(M->C5_FECENT),.T.)
@see (links_or_references)
/*/
User Function fValDtSai(dC5FECENT)	
	Local lValid := .T.	
	Local dDtEntMin := M->C5_EMISSAO + GetMV("FB_ENTRPED") //número de dias mínimo para data de entrega do pedido de venda		

	If INCLUI .Or. (ALTERA .And. M->C5_FECENT != SC5->C5_FECENT)
		dDtEntMin := U_fRetValDt(dDtEntMin,.F.)
		If ! __cUserID $ GetMV("FB_USRDTSA") // Se o usuario não estiver no parametro, valida a data
			If dC5FECENT < dDtEntMin .Or. Empty(dC5FECENT)
				MsgAlert("A Data de Saída informada é inválida. A data mínima que será considerada é "+ DTOC(dDtEntMin) +". Conforme parâmetro FB_ENTRPED.","ATENÇÃO")
				lValid := .F.
			Else
				M->C5_FECENT := U_fRetValDt(dC5FECENT,.T.)
			EndIf
		Else
			M->C5_FECENT := U_fRetValDt(dC5FECENT,.T.)
		EndIf	
	EndIf		 
	Return lValid 

	/*/{Protheus.doc} fC5FECENT
	Incializador padrão do campo C5_FECENT
	@type function
	@author Bruno Silva
	@since 30/12/2016
	@version 1.0
	@return ${return}, ${return_description}
	@example
	(examples)
	@see (links_or_references)
	/*/User Function fC5FECENT()
	Local dDataRet := M->C5_EMISSAO + GetMV("FB_ENTRPED") 		
	dDataRet := U_fRetValDt(dDataRet,.F.)	
	return dDataRet

	/*/{Protheus.doc} fRetValDt
	Valida data, retorna próximo dia útil se a data for sabado, domingo ou feriado
	@type function
	@author Bruno Silva
	@since 30/12/2016
	@version 1.0
	@param _dData, Data, Data a ser validada.
	@param lMsg, Lógico, Se exibe ou não mensagem quando a data for alterada.
	@return ${return}, ${return_description}
	@example
	(examples)
	@see (links_or_references)
	/*/User Function fRetValDt(_dData,lMsg)
	Local dDataVal := IIf(DOW(_dData)=7,_dData+2,_dData)// Se for sábado, pula pra segunda		
	dDataVal := DataValida(_dData,.T.)   // quando for feriado pula pra próximo dia útil
	If lMsg .And. _dData != dDataVal
		MsgAlert("A data informada ("+ DTOC(_dData) +") não é um dia útil, a Data de Saída será alterada para o próximo dia útil ("+ DTOC(dDataVal) +").","Data de Saída")		
	EndIf				
Return dDataVal

/*/{Protheus.doc} fAltStatus
Funcao que verifica que se o pedido teve alteração de algum campo.
@type function
@author totvs.servico
@since 12/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fAltStatus()

	Local aAreaSC6 := SC6->(GetArea())
	Local lValid   := .F. // Flag que determina se houve alteração do pedido
	Local nC6Item  := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_ITEM"   })
	Local nC6Cod   := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_PRODUTO"   })	
	Local nC6Valor := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_VALOR"   })	
	Local nC6Valor := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_VALOR"   })	
	Local nC6Valor := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_VALOR"   })	
	Local nC6Valor := aScan(aHeader,{|x| Alltrim(x[02]) == "C6_VALOR"   })
	Local nI

	If Altera
		If SC5->(C5_CLIENTE + C5_LOJACLI) <> M->(C5_CLIENTE + C5_LOJACLI)
			lValid := .T.
		ElseIf  SC5->C5_CONDPAG <> M->C5_CONDPAG
			lValid := .T.
		ElseIf  SC5->C5_TIPOCLI <> M->C5_TIPOCLI
			lValid := .T.
		ElseIf  SC5->C5_TABELA <> M->C5_TABELA
			lValid := .T.
		ElseIf  SC5->C5_XSTATU <> fRetStatus() //M->C5_XSTATU
			lValid := .T.	
		ElseIf  SC5->C5_HFINPED <> M->C5_HFINPED
			lValid := .T.
		EndIf
	EndIf

	dbSelectArea("SC6")
	SC6->(dbSetOrder(1))
	If SC6->( MsSeek( xFilial( "SC6" ) + M->C5_NUM ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + M->C5_NUM
			If SC6->C6_HVALDES > 0 .OR. SC6->C6_HDESCON > 0	
				RecLock("SC6", .F.)			
				SC6->C6_VALDESC := SC6->C6_HVALDES									
				SC6->C6_DESCONT := SC6->C6_HDESCON
				SC6->C6_PRUNIT := SC6->C6_PRCVEN
				SC6->(MsUnlock())
			Endif
			SC6->( dbSkip() )	
		EndDo			
	Endif

	RestArea(aAreaSC6)

Return lValid


Static Function fRetStatus()
	Local cStatus := "1"
	Local lSair := .F.
	Local nI
	Local nPosStatus := aScan( aHeader, { |x| AllTrim( x[2] ) == "C6_XSTATUS" } )

	For nI := 1 To Len(aCols)			
		If ! lSair
			// Se o item estiver Recusado, grava "Recusado" no cabecalho e sai da rotina
			If aCols[nI,nPosStatus] == "3" 
				cStatus := aCols[nI,nPosStatus]				
				lSair := .T.
			ElseIf aCols[nI,nPosStatus] == "2"
				cStatus := aCols[nI,nPosStatus]
			ElseIf aCols[nI,nPosStatus] == "4" .And. ! cStatus $ "2,3" // Aprovado
				cStatus := aCols[nI,nPosStatus]
			ElseIf aCols[nI,nPosStatus] == "1" .And. cStatus == "1" // Liberado
				cStatus := aCols[nI,nPosStatus]
			EndIf										
		EndIf			
	Next nI

Return cStatus

//20181128
Static Function CalcImp()
	MaFisIni(SC5->C5_CLIENTE,;                   // 01 - Codigo Cliente/Fornecedor
	SC5->C5_LOJACLI,;                        // 02 - Loja do Cliente/Fornecedor
	Iif(SC5->C5_TIPO $ "D;B", "F", "C"),;    // 03 - C:Cliente , F:Fornecedor
	SC5->C5_TIPO,;                           // 04 - Tipo da NF
	SC5->C5_TIPOCLI,;                        // 05 - Tipo do Cliente/Fornecedor
	MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
	,;                                       // 07 - Tipo de complemento
	,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
	"SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	"MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao

	//Enquanto houver itens
	SC6->(DbSeek(FWxFilial('SC6') + SC5->C5_NUM))
	While ! SC6->(EoF()) .And. SC6->C6_NUM == SC5->C5_NUM

		//Adiciona o item nos tratamentos de impostos
		SB1->(DbSeek(FWxFilial("SB1")+SC6->C6_PRODUTO))
		MaFisAdd(SC6->C6_PRODUTO,;    // 01 - Codigo do Produto                    ( Obrigatorio )
		SC6->C6_TES,;             // 02 - Codigo do TES                        ( Opcional )
		SC6->C6_QTDVEN,;          // 03 - Quantidade                           ( Obrigatorio )
		SC6->C6_PRCVEN,;          // 04 - Preco Unitario                       ( Obrigatorio )
		SC6->C6_VALDESC,;         // 05 - Desconto
		SC6->C6_NFORI,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
		SC6->C6_SERIORI,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
		0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
		0,;                       // 09 - Valor do Frete do Item               ( Opcional )
		0,;                       // 10 - Valor da Despesa do item             ( Opcional )
		0,;                       // 11 - Valor do Seguro do item              ( Opcional )
		0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
		SC6->C6_VALOR,;           // 13 - Valor da Mercadoria                  ( Obrigatorio )
		0,;                       // 14 - Valor da Embalagem                   ( Opcional )
		SB1->(RecNo()),;          // 15 - RecNo do SB1
		0)                        // 16 - RecNo do SF4

		MaFisLoad("IT_VALMERC", SC6->C6_VALOR, nItAtu)                
		MaFisAlt("IT_PESO", nQtdPeso, nItAtu)

		SC6->(DbSkip())
	EndDo

Return


Static Function CalcImps()
	//Busca referencias fiscais ("NF_" e ""IT_") no Dicionario de Dados (Sx3)
	Local aRelImp   := MaFisRelImp("MATA410",{"SF2","SD2"})
	//Variaveis para obtencao das posicoes dos campos na GetDados
	Local nPosPrd    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRODUTO"})
	Local nPosTes   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_TES"})
	Local nPosQtVen := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDVEN"})
	Local nPosPrUnt := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRUNIT"})
	Local nPosVDes  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALDESC"})
	Local nPosVlr   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALOR"})
	Local nPosAlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALICMS"})
	Local nPosBsICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICMS"})
	Local nPosVlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICM"})
	Local nPosAlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALIPI"})
	Local nPosBsIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSIPI"})
	Local nPosVlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLIPI"})
	Local nPosBsIss := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSISS"})
	Local nPosVlISS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLISS"})
	Local nPosBsST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICST"})
	Local nPosVlST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICST"})
	Local nPosBsPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSPIS"})
	Local nPosVlPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLPIS"})
	Local nPosBsCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSCOF"})
	Local nPosVlCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLCOF"})

	//Inicia o processo de calculo da MatxFis, gerando um array do Cabecalho do Documento Fisca/
	MaFisIni(  M->C5_CLIENTE,;    // 1-Codigo Cliente/Fornecedor
	M->C5_LOJACLI,;      // 2-Loja do Cliente/Fornecedor
	IIf(M->C5_TIPO $ 'DB', "F", "C"),;  // 3-C:Cliente , F:Fornecedor
	M->C5_TIPO,;        // 4-Tipo da NF
	M->C5_TIPOCLI,;      // 5-Tipo do Cliente/Fornecedor
	aRelImp,;        // 6-Relacao de Impostos que suportados no arquivo
	,;          // 7-Tipo de complemento
	,;          // 8-Permite Incluir Impostos no Rodape .T./.F.
	"SB1",;        // 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	"MATA410")        // 10-Nome da rotina que esta utilizando a funcao
	//Inclui um novo item ao array aNFItem da MatxFis, disparando o calculo das bases e impostos
	If !GDDeleted( n ) //20190715 - Marcos - Verifica se a linha não está deletada
		MaFisAdd(aCols[n][nPosPrd],;         // 1-Codigo do Produto ( Obrigatorio )
		aCols[n][nPosTes],;        // 2-Codigo do TES ( Opcional )
		aCols[n][nPosQtVen],;          // 3-Quantidade ( Obrigatorio )
		aCols[n][nPosPrUnt],;          // 4-Preco Unitario ( Obrigatorio )
		aCols[n][nPosVDes],;          // 5-Valor do Desconto ( Opcional )
		,;                      // 6-Numero da NF Original ( Devolucao/Benef )
		,;                      // 7-Serie da NF Original ( Devolucao/Benef )
		0,;                  // 8-RecNo da NF Original no arq SD1/SD2
		0,;            // 9-Valor do Frete do Item ( Opcional )
		0,;            // 10-Valor da Despesa do item ( Opcional )
		0,;                    // 11-Valor do Seguro do item ( Opcional )
		0,;            // 12-Valor do Frete Autonomo ( Opcional )
		(aCols[n][nPosVlr]+aCols[n][nPosVDes]),;  // 13-Valor da Mercadoria ( Obrigatorio )
		0)            // 14-Valor da Embalagem ( Opcional )
	EndIf
	/*	//Atribui aos campos de aliquotas de ICMS e IPI, os valores de porcentagem do ICMS e IPI
	aCols[n][nPosAlICM] := MaFisRet(1, "IT_ALIQICM")
	aCols[n][nPosAlIPI] := MaFisRet(1, "IT_ALIQIPI")
	//Atribui aos campos de Bases e Valores dos Impostos, os valores de ICMS, ICMS ST e IPI  
	aCols[n][nPosBsICM] := MaFisRet(1, "IT_BASEICM")
	aCols[n][nPosVlICM] := MaFisRet(1, "IT_VALICM")
	aCols[n][nPosBsST]  := MaFisRet(1, "IT_BASESOL")
	aCols[n][nPosVlST]  := MaFisRet(1, "IT_VALSOL")
	aCols[n][nPosBsIPI] := MaFisRet(1, "IT_BASEIPI")
	aCols[n][nPosVlIPI] := MaFisRet(1, "IT_VALIPI")
	//Atribui aos campos de Bases e Valores dos Impostos, os valores de ISS
	aCols[n][nPosBsIss]  := MaFisRet(1, "IT_BASEISS")
	aCols[n][nPosVlISS]  := MaFisRet(1, "IT_VALISS")
	//Atribui aos campos de Bases e Valores dos Impostos, os valores de PIS e COFINS  
	aCols[n][nPosBsPIS] := MaFisRet(1, "IT_BASEPS2")
	aCols[n][nPosVlPIS] := MaFisRet(1, "IT_VALPS2")  
	aCols[n][nPosBsCOF] := MaFisRet(1, "IT_BASECF2")
	aCols[n][nPosVlCOF] := MaFisRet(1, "IT_VALCF2")*/
	//Finaliza o uso da funcao MatxFis, "zerando" os arrays de calculos interno
	MaFisEnd()
Return .T.
