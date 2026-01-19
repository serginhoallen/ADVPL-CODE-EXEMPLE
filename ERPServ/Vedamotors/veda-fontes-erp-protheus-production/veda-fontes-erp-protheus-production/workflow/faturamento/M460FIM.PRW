#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM460FIMบ Autor ณ Adriano                  บ Data ณ  14/03/03บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de entrada ap๓s a grava็ใo da nota fiscal de saida   บฑฑ
ฑฑบ          ณ onde serแ enviado workflow de confirma็ใo de faturamento   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Faturamento                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function M460FIM
*********************
Local aSave := SaveArea1({"SF2"})
Local i
Conout("Chamada M460FIM gera็ใo NF "+FunName()+"  "+Time())

fGrDados()

//ATUALIZA GRUPO DE TRIBUTACAO
cQuery:="UPDATE "+RetSqlName("SD2")+" SET D2_GRTRIB = B1_GRTRIB FROM "+RetSqlName("SD2")+" D2, "+RetSqlName("SB1")+" B1 "
cQuery+="WHERE D2_FILIAL = '"+xFilial("SD2")+"' AND B1_FILIAL= '"+xFilial("SB1")+"' AND D2_COD = B1_COD AND D2.D_E_L_E_T_ <> '*' AND B1.D_E_L_E_T_ <> '*' AND D2_DOC = '"+SF2->F2_DOC+"' AND D2_SERIE = '"+SF2->F2_SERIE+"' "  /// Corre็ใo Fabricio 21/11/2017
TCSqlExec(cQuery)

// Tratamento de faturas no wf de aviso de faturamento
_lFat := .F.

//Posicionando SF2
DbSelectArea("SF2")
if SF2->F2_TIPO = 'N'  .and. Funname()<>"VEDTRAFL"  .and. FunName()<>"VEDTRAF2" //se o tipo for 'N' executa o Workflow
	cNota     := SF2->F2_DOC
	cSerie    := SF2->F2_SERIE
	cRepres   := SF2->F2_VEND1
	cCodcli   := SF2->F2_CLIENTE
	cLojacli  := SF2->F2_LOJA
	nValorIPI := SF2->F2_VALIPI
	nValFat   := SF2->F2_VALFAT
	aPed := {}
	aItens := {}
	aRes := {}
	aFat := {}
	DbSelectArea("SA1")
	DbSetOrder(1)
	eEmailcli    := ""
	cEmailRepres := ""
	
	if DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,.T.)
		cEmailcli := SA1->A1_EMAIL
	end
	
	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+cRepres,.T.)
	cEmailRepres := SA3->A3_EMAIL
	if !empty(cEmailRepres) .OR. !empty(cEmailcli)
		
		aItens := {}
		
		//Carrega Itens Faturados
		DbSelectArea("SD2")
		DbSetOrder(3)
		DbSeek(xFilial("SD2")+cNota+cSerie,.T.)
		//variแveis de totalizacao
		nAcres  := 0
		nIpi    := 0
		nSeguro	:= 0
		nFrete  := 0
		nDesp   := 0
		nMerc   := 0
		nIcmR	:= 0
		nTotg   := 0
		While SD2->D2_DOC = cNota .AND. SD2->D2_SERIE = cSerie
			DbSelectArea("SC6")
			DbSetOrder(1)
			if DbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV,.T.)
				dEntrega := SC6->C6_ENTREG+2
			endif
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SD2->D2_COD)
			
			DbSelectArea("SC6")
			DbSetOrder(1)
			if DbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV,.T.)
				cPedcli := SC6->C6_PEDCLI
			else
				cPedcli := ""
			endif
			
			aAdd(aItens, {SD2->D2_ITEM, ALLTRIM(SD2->D2_COD),ALLTRIM(SB1->B1_DESC), SD2->D2_UM, TRANSFORM(SD2->D2_QUANT,"@E 999,999.99"), TRANSFORM(SD2->D2_PRCVEN,"@E 999,999.99"), TRANSFORM(SD2->D2_TOTAL,"@E 99,999,999.99"), cPedcli, dEntrega})
			
			// Registra pedido aglutinado na nota
			If !Empty(SD2->D2_PEDIDO)
				bPEx := .F.
				If Len(aPed) > 0
					For i:= 1 To Len(aPed)
						If aPed[i,1] = SD2->D2_PEDIDO
							bPEx := .T.
							Exit
						EndIf
					Next
				EndIf
				If !bPEx
					aAdd(aPed, {SD2->D2_PEDIDO})
				EndIf
			EndIf
			
			nAcres   += SD2->D2_VALACRS
			nIpi     += SD2->D2_VALIPI
			nSeguro  += SD2->D2_SEGURO
			nFrete   += SD2->D2_VALFRE
			nDesp    += SD2->D2_DESPESA
			nMerc    += (ROUND(SD2->D2_PRCVEN,2) * SD2->D2_QUANT)
			nIcmR	 += SD2->D2_ICMSRET
			DbSelectArea("SD2")
			DbSkip()
		End
		
		// Verifica itens residuais dos pedidos aglutinados na nota fiscal
		For i:= 1 To Len(aPed)
			cPedNF := aPed[i, 1]
			DbSelectArea("SC6")
			DbSetOrder(1)
			DbSeek(xFilial("SC6")+cPedNF,.T.)
			While xFilial("SC6")+SC6->C6_NUM == xFilial("SC6")+cPedNF
				If Empty(SC6->C6_BLQ) .and. SC6->C6_QTDVEN > SC6->C6_QTDENT
					dEntrega := SC6->C6_ENTREG+2
					DbSelectArea("SB1")
					DbSetOrder(1)
					DbSeek(xFilial("SB1")+SC6->C6_PRODUTO , .t.)
					
					aAdd(aRes, {SC6->C6_ITEM, ALLTRIM(SC6->C6_PRODUTO), ALLTRIM(SB1->B1_DESC), SC6->C6_UM, TRANSFORM(SC6->C6_QTDVEN - SC6->C6_QTDENT,"@E 999,999.99"), TRANSFORM(SC6->C6_PRCVEN,"@E 999,999.99"), TRANSFORM(SC6->C6_VALOR,"@E 99,999,999.99"), SC6->C6_PEDCLI, dEntrega})
					
				EndIf
				SC6->(dbSkip())
			end
		Next
		
		// Carrega duplicatas faturadas
		DbSelectArea("SE1")
		DbSetOrder(1)
		DbSeek(xFilial("SE1")+cSerie+cNota,.T.)
		While SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_NUM = cNota .AND. SE1->E1_PREFIXO = cSerie
			aAdd(aFat, {SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_VENCREA, SE1->E1_VALOR})
			SE1->(dbSkip())
		End
		
		// Preenche faturas para 3 colunas
		While Mod(Len(aFat), 3) > 0
			aAdd(aFat, {"", "", SToD(""), 0})
		End
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,.T.)
		cNomecli := SA1->A1_NOME
		
		cProcess := "105002"
		cStatus  := "105002"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Confirmacao de Faturamento"))
		If Len(aFat) > 0 .And. _lFat
			If Len(aRes) > 0
				oProcess:NewTask(cStatus,"\WORKFLOW\CONFIRMAFATDUPRES.HTM")
			Else
				oProcess:NewTask(cStatus,"\WORKFLOW\CONFIRMAFATDUP.HTM")
			EndIf
		Else
			If Len(aRes) > 0
				oProcess:NewTask(cStatus,"\WORKFLOW\CONFIRMAFATRES.HTM")
			Else
				oProcess:NewTask(cStatus,"\WORKFLOW\CONFIRMAFAT.HTM")
			EndIf
		EndIf
		RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo de Importacao de Orcamento","WorkFlow")
		oProcess:cSubject := "Confirmacao de Faturamento"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		//Topo do Pedido
		oHtml:ValByName("TOPNOTA",cNota+"/"+cSerie)
		
		//Preenchendo cabe็alho da Confirma็ใo
		//oHtml:ValByName("NOTA",cNota+"/"+cSerie)
		oHtml:ValByName("CLIENTE",SA1->A1_COD+"/"+SA1->A1_LOJA+" - " +SA1->A1_NOME)
		oHtml:ValByName("END",SA1->A1_END)
		oHtml:ValByName("CIDADE",SA1->A1_MUN+" / " + SA1->A1_EST)
		oHtml:ValByName("CNPJ",SA1->A1_CGC)
		oHtml:ValByName("EMISSAO",SF2->F2_EMISSAO)
		DbSelectArea("SE4")
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+SF2->F2_COND,.T.)
		oHtml:ValByName("CONDICAO",SE4->E4_DESCRI)
		
		DbSelectArea("SA4")
		DbSetOrder(1)
		if DbSeek(xFilial("SA4")+SF2->F2_TRANSP,.T.)
			oHtml:ValByName("TRANSPORTADORA",SA4->A4_NOME)
		else
			oHtml:ValByName("TRANSPORTADORA","")
		endif
		
		//Preenchendo itens
		For i:= 1 To Len(aItens)
			
			AAdd((oHtml:ValByName("IT.ITEM")) ,aItens[i, 1])
			AAdd((oHtml:ValByName("IT.CODIGO" )),aItens[i, 2])
			AAdd((oHtml:ValByName("IT.DESCRICAO" )) ,aItens[i, 3])
			AAdd((oHtml:ValByName("IT.UM" )) ,aItens[i, 4])
			AAdd((oHtml:ValByName("IT.QTDE" )) ,aItens[i, 5])
			AAdd((oHtml:ValByName("IT.VLRUNIT" )) ,aItens[i, 6])
			AAdd((oHtml:ValByName("IT.TOTAL" )) ,aItens[i, 7])
			AAdd((oHtml:ValByName("IT.PEDCLI" )),aItens[i, 8])
			AAdd((oHtml:ValByName("IT.ENTREGA" )),aItens[i, 9])
			
		Next
		
		If Len(aRes) > 0
			For i:= 1 To Len(aRes)
				
				AAdd((oHtml:ValByName("INF.ITEM")) ,aRes[i, 1])
				AAdd((oHtml:ValByName("INF.CODIGO" )),aRes[i, 2])
				AAdd((oHtml:ValByName("INF.DESCRICAO" )) ,aRes[i, 3])
				AAdd((oHtml:ValByName("INF.UM" )) ,aRes[i, 4])
				AAdd((oHtml:ValByName("INF.QTDE" )) ,aRes[i, 5])
				AAdd((oHtml:ValByName("INF.VLRUNIT" )) ,aRes[i, 6])
				AAdd((oHtml:ValByName("INF.TOTAL" )) ,aRes[i, 7])
				AAdd((oHtml:ValByName("INF.PEDCLI" )),aRes[i, 8])
				AAdd((oHtml:ValByName("INF.ENTREGA" )),aRes[i, 9])
				
			Next
		EndIf
		
		If Len(aFat) > 0 .And. _lFat
			_cFatHTM := ''
			
			_cFatHTM += '<table border="0" cellspacing="0" width="100%">'
			_cFatHTM += '<tr><td>'
			_cFatHTM += '<table border="0" cellspacing="0" width="100%">'
			_cFatHTM += '  <tr>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Numero</b></font></td>'
			_cFatHTM += '    <td width="5%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Parcela</b></font></td>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>	Vencimento</b></font></td>'
			_cFatHTM += '    <td width="12%" align="right" bgcolor="#000000"><font face="Arial" size="2" color="#FFFFFF"><b>Valor</b></font></td>'
			_cFatHTM += '  </tr>'
			
			For i := 1 To Len(aFat) Step 3
				
				_cFatHTM += '  <tr>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 1]+'</font></b></td>'
				_cFatHTM += '    <td width="5%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 2]+'</font></b></td>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+DToC(aFat[i, 3])+'</font></b></td>'
				_cFatHTM += '    <td width="12%" bgcolor="#162672" align="right"><b><font face="Arial" size="1" color="#FFFF99">'+Transform(aFat[i, 4], "@E 99,999,999.99")+'</font></b></td>'
				_cFatHTM += '  </tr>'
				
			Next
			
			_cFatHTM += '</table>'
			_cFatHTM += '</td>'
			_cFatHTM += '<td>'
			_cFatHTM += '<table border="0" cellspacing="0" width="100%">'
			_cFatHTM += '  <tr>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Numero</b></font></td>'
			_cFatHTM += '    <td width="5%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Parcela</b></font></td>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Vencimento</b></font></td>'
			_cFatHTM += '    <td width="12%" align="right" bgcolor="#000000"><font face="Arial" size="2" color="#FFFFFF"><b>Valor</b></font></td>'
			_cFatHTM += '  </tr>'
			
			For i := 2 To Len(aFat) Step 3
				
				_cFatHTM += '  <tr>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 1]+'</font></b></td>'
				_cFatHTM += '    <td width="5%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 2]+'</font></b></td>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+DToC(aFat[i, 3])+'</font></b></td>'
				_cFatHTM += '    <td width="12%" bgcolor="#162672" align="right"><b><font face="Arial" size="1" color="#FFFF99">'+Transform(aFat[i, 4], "@E 99,999,999.99")+'</font></b></td>'
				_cFatHTM += '  </tr>'
				
			Next
			
			_cFatHTM += '</table>'
			_cFatHTM += '</td>'
			_cFatHTM += '<td>'
			_cFatHTM += '<table border="0" cellspacing="0" width="100%">'
			_cFatHTM += '  <tr>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Numero</b></font></td>'
			_cFatHTM += '    <td width="5%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Parcela</b></font></td>'
			_cFatHTM += '    <td width="8%" bgcolor="#000000" align="center"><font face="Arial" size="2" color="#FFFFFF"><b>Vencimento</b></font></td>'
			_cFatHTM += '    <td width="12%" align="right" bgcolor="#000000"><font face="Arial" size="2" color="#FFFFFF"><b>Valor</b></font></td>'
			_cFatHTM += '  </tr>'
			
			For i := 3 To Len(aFat) Step 3
				
				_cFatHTM += '  <tr>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 1]+'</font></b></td>'
				_cFatHTM += '    <td width="5%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+aFat[i, 2]+'</font></b></td>'
				_cFatHTM += '    <td width="8%" bgcolor="#162672" align="center"><b><font face="Arial" size="1" color="#FFFF99">'+DToC(aFat[i, 3])+'</font></b></td>'
				_cFatHTM += '    <td width="12%" bgcolor="#162672" align="right"><b><font face="Arial" size="1" color="#FFFF99">'+Transform(aFat[i, 4], "@E 99,999,999.99")+'</font></b></td>'
				_cFatHTM += '  </tr>'
				
			Next
			
			_cFatHTM += '</table>'
			_cFatHTM += '</td></tr>'
			_cFatHTM += '</table>'
			
			oHtml:ValByName("FATURAS",_cFatHTM)
			
		EndIf
		
		// caso haja valor de ICMS Retido, soma ao total
		If nIcmR > 0
			nTotg := (nMerc+nSeguro+nFrete+nDesp+nIpi+nIcmR)
		Else
			nTotg := (nMerc+nSeguro+nFrete+nDesp+nIpi)
		EndIf
		// caso o total seja menor que o valor discriminado na NF, utiliza este valor da NF
		If nValFat > 0 .and. nTotg <= nValFat
			nTotg := nValFat
		EndIf
		oHtml:ValByName("TOTMERCADORIA",TRANSFORM(nMerc,"@E 99,999,999.99"))
		oHtml:ValByName("FRETE",TRANSFORM(nFrete,"@E 99,999,999.99"))
		oHtml:ValByName("SEGURO",TRANSFORM(nSeguro,"@E 99,999,999.99"))
		oHtml:ValByName("DESPESAS",TRANSFORM(nDesp,"@E 99,999,999.99"))
		oHtml:ValByName("IPI",TRANSFORM(nIpi,"@E 99,999,999.99"))
		oHtml:ValByName("TOTALGERAL",TRANSFORM(nTotg,"@E 99,999,999.99"))
		//Posicionando no Representante
		cEmail := ""
		if !empty(cEmailRepres) .AND. !empty(cEmailcli)
			cEmail := alltrim(cEmailRepres) + ";" + alltrim(cEmailcli)
		else
			if !empty(cEmailRepres)
				cEmail := alltrim(cEmailRepres)
			else
				cEmail := alltrim(cEmailcli)
			end
		end
		/*    //montando link do rodap้ para acessar pend๊ncias dos cliente
		cLink := ""
		cLink += "<a href='http://200.247.135.10/intravedamotors/pendenciascli.asp?cod="+cCodcli
		cLink += "&loja="+cLojacli+"&nome="+cNomeCli+"'>Clique aqui para verificar se ficaram produtos pendentes</a>"
		//fim da montagem do link
		oHtml:ValByName("LINK",cLink)
		*/
		
		If "CE7"$UPPER(AllTrim(GetEnvServer())).or."TESTE"$UPPER(AllTrim(GetEnvServer()))
			cEmail := "cpd@vedamotors.com.br"
		Endif
		
		oProcess:cTo := cEmail
		
		Conout("Enviado email de Confirmacao de Faturamento.")
		//RastreiaWF(oProcess:fProcessID+'.'+oProcess:fTaskID,oProcess:fProcCode,'101000','Processo de Importacao de Orcamento!')

		oProcess:Start()

		U_VDGRAVLG("FATURAMENTO",cEmail, "Confirmacao de Faturamento "+cNota ,"","I")

		/// MsgBox("Workflow de Confirmacao de Faturamento enviado para: " + cEmail,"Workflow","INFO")
	endif
Endif
RestArea1(aSave)

///If Aviso("Transmissใo NF","Deseja transmitir a NF "+SF2->F2_DOC+"?",{"Sim","Nao"})==1

//If !("TESTE"$UPPER(AllTrim(GetEnvServer()))) //// Nใo transmite NF em ambientes de TESTE
//AutoNfeEnv(cEmpAnt,SF2->F2_FILIAL,"0","1",SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC)

validaAutoNfe( "1", cEmpAnt, SF2->F2_FILIAL, SF2->F2_SERIE,10,3,.T. )
//	validaAutoNfe( "1", cEmpAnt, cFilAnt, cSerie,10,3,.T. )						
						
//Endif

///Endif

//Parametros AutoNfeEnv :
//cEmpresa,
//cFilial,
//cEspera,
//cAmbiente (1=producao,2=Homologacao)
//cSerie
//cDoc.Inicial
//cDoc.Final

RestArea1(aSave)

U_RaNccCli(SF2->F2_CLIENTE,SF2->F2_LOJA,SF2->F2_COND)

U_VED440(SF2->F2_DOC)

If(SuperGetMV("VD449ATIVO",.F.,"/C/D/"))
	MsgRun("Aguarde, enviando packing list..",,{||U_VED449(SF2->F2_DOC)} )
EndIf

Conout("FINAL Chamada M460FIM gera็ใo NF "+FunName()+"  "+Time())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM460FIM   บAutor  ณMicrosiga           บ Data ณ  29/09/31   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que repassa os pedidos da nota gerada para a fun็ใo บฑฑ
ฑฑบ          ณ que valida se o pedido tem itens com divergencia de FCI.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fEmaDifFci(cDoc)

	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	D2_PEDIDO "
	cQuery+=" FROM "
	cQuery+=" 	"+retSqlName("SD2")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	D2_DOC='"+cDoc+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D2_FILIAL='"+xFilial("SD2")+"' "
	cQuery+=" GROUP BY  "
	cQuery+=" 	D2_PEDIDO "
	cQuery+=" ORDER BY "
	cQuery+=" 	D2_PEDIDO "

	If Select("QRYM460FIM") <> 0
		QRYM460FIM->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYM460FIM"

	If(QRYM460FIM->(!Eof()))
		While (QRYM460FIM->(!Eof()))
            
			U_VED440(QRYM460FIM->D2_PEDIDO,cDoc)

			QRYM460FIM->(Dbskip())

		EndDo
	EndIf
Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM460FIM   บAutor  ณMicrosiga           บ Data ณ  08/26/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGrDados()
**************************
Local aSave		:=SaveArea1({"SF2","SD2","SC5","SC6","SC9"})
Local cQryUpd	:=""
Local aPedidos  :={}
Local c
Local cMenNF	:=" "
Local nPesol	:=0
Local nPesoB	:=0
Local aPedZ06	:={}

SC9->(DBSetOrder(1))
SD2->(DBSetOrder(3))
SC5->(DBSetOrder(1))

SD2->(DBSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE)))
SC5->(DBSeek(xFilial("SC5")+SD2->D2_PEDIDO))

Reclock("SF2",.F.)
SF2->F2_REDESP:=SC5->C5_REDESP
SF2->(MSUnlock())

While SD2->(!Eof()) .and. SD2->(D2_DOC+D2_SERIE)==SF2->(F2_DOC+F2_SERIE)
	
	If aScan(aPedidos,SD2->D2_PEDIDO)==0
		aadd(aPedidos,SD2->D2_PEDIDO)
		
		SC9->(DBSeek(xFilial("SC9")+SD2->(D2_PEDIDO)))
		SC5->(DBSeek(xFilial("SC9")+SD2->(D2_PEDIDO)))
		
		nPesoL+=SC5->C5_PESOL
		nPesoB+=SC5->C5_PBRUTO
		
		If !(AllTrim(SC5->C5_MENNOTA) $ SF2->F2_MENNOTA) .and. !(AllTrim(SC5->C5_MENNOTA) $ cMenNF)
			cMenNF+=AllTrim(SC5->C5_MENNOTA)+" "
		Endif
		
		While SC9->(!Eof()).and.SC9->(C9_FILIAL+C9_PEDIDO)== SD2->(D2_FILIAL+D2_PEDIDO)  //// PE na marca็ใo dos itens do pedido de vendas para gravar status do pedido como Faturado (Caso item esteja bloqueado no estoque tamb้m considera como faturado)
			If SC9->C9_VDEXPST<>"F" .and. !Empty(SC9->C9_BLEST).and.SC9->C9_NFISCAL==SF2->F2_DOC.and.SC9->C9_SERIENF==SF2->F2_SERIE
				Reclock("SC9",.F.)
				SC9->C9_VDEXPST:="F"
				SC9->(MSUnlock())
			Endif
			SC9->(DBSkip())
		End
		
	Endif
	
	SD2->(DBSkip())
	
End

If Len(cMenNF)>1
	Reclock("SF2",.F.)
	SF2->F2_MENNOTA:=Alltrim(SF2->F2_MENNOTA)+cMenNF
	SF2->(MSUnlock())
Endif

Reclock("SF2",.F.)
SF2->F2_PBRUTO:=nPesoB
SF2->F2_PLIQUI:=nPesoL


If !isBlind()
	SF2->F2_VDUSER:=cUserName
Else
	SC9->(DBSetOrder(6)) ///Serie NF + NF
	If SC9->(DBSeek(xFilial("SC9")+SF2->(F2_SERIE+F2_DOC)))
		ZF2->(DBSetOrder(1))
		If ZF2->(DBSeek(xFilial("ZF2")+SC9->C9_SEQFAT))
			SF2->F2_VDUSER:=ZF2->ZF2_USER
		Endif
	Endif
Endif
SF2->(MSUnlock())

If FUNNAME()<>"MATA310"  .and. Funname()<>"VEDTRAFL" .and. FunName()<>"VEDTRAF2"/// Transferencia entre filiais


	/// Registra a nota fiscal nos registros de separa็ใo de pedidos
	/// Conforme verificado com Expedi็ใo, tudo que estแ liberado na Z06 ้ enviado para nota atual
	
	For c:=1 to len(aPedidos)
		
		cQryUpd:=" UPDATE "+RetSqlName("Z06")+" SET Z06_NF = '"+SF2->F2_DOC+"',  Z06_SERIE = '"+SF2->F2_SERIE+"' "
		cQryUpd+=" FROM "+RetSqlName("Z06")+","+RetSqlName("SC9")
		cQryUpd+=" WHERE Z06_FILIAL = '"+xFilial("Z06")+"' AND Z06_PEDIDO = '"+aPedidos[c]+"' AND Z06_STATUS = 'L' AND Z06_NF='  ' AND "+RetSqlName("Z06")+".D_E_L_E_T_<>'*' "
		cQryUpd+=" 	AND C9_FILIAL = '"+xFilial("SC9")+"' AND C9_PEDIDO=Z06_PEDIDO AND C9_NFISCAL ='"+SF2->F2_DOC+"' AND C9_SERIENF = '"+SF2->F2_SERIE+"' AND C9_PRODUTO=Z06_PRODUT AND "+RetSqlName("SC9")+".D_E_L_E_T_<>'*' "
		
		TCSQLExec(cQryUpd)
				
	Next c
	
	RestArea1(aSave)
	
	//Chamada para rotina de impressao de etiqueta
	/*  Retirado de uso em 05/09/2018 
	If FunName()<>"VEDJBFAT" .and.!IsBlind()
		U_C2FATG01()
	Endif
	*/
	RestArea1(aSave)
	
	If FunName()<>"VED172" .AND.FunName()<>"VEDJBFAT" .and.!IsBlind().AND. FunName()<>"U_VDImpF1" .AND. FunName()<>"VDIMPF1"
		U_C2VD003(.F.)
	Endif
	

Endif

RestArea1(aSave)
If SF2->F2_CLIENTE='005720' .and. cEmpAnt<>"99"  //// SERVITEC Integra็ใo com Filial 99
///	VDIntSer(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
	U_VDIntSer("01","99","01", "01",SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA)
Endif

RestArea1(aSave)

Return


User function TESTE56()

SF2->(DBSetOrder(1))
SF2->(DBSeek(xFilial("SF2")+"102838   "))

If SF2->F2_CLIENTE='005720' //// SERVITEC Integra็ใo com Filial 99
///	VDIntSer(cEmpOri,cEmpDes,cFilOri, cFilDes,cNumNF,cSerNF,cCliente,cLoja)
	U_VDIntSer("01","99","01", "01",SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA)
Endif

Return
