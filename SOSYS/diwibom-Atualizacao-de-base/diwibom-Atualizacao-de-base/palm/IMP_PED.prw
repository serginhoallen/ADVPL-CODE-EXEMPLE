#INCLUDE "AP5MAIL.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIMP_IND   บAutor  ณJose Luis Vergani   บ Data ณ  30/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma que realiza a importacao dos pedidos de venda rea- บฑฑ
ฑฑบ          ณlizados pelos vendedores                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para empresa Diwibom Ltda.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ Utilizacao                                                 บฑฑ
ฑฑบ_cVendedorณ Codigo do vendedor referente a importacao                  บฑฑ
ฑฑบ_cSequen  ณ Sequencia que define o arquivo a ser importado             บฑฑ
ฑฑบ_aArqTrb  ณ Array com relacao de arquivos temporarios                  บฑฑ
ฑฑบ_cDir     ณ Endereco dos arquivos a serem importados                   บฑฑ
ฑฑบ_lImpPed  ณ Variavel booleana que define se o relatorio sera impresso  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function Imp_Ped(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpPed)

Local _aArea 	  := GetArea()
Local _aAreaTmp  := {}
Local _aAreaTmp2 := {}
Local _aAreaTmp3 := {}
Local _aAreaTmp4 := {}
Local _aAreaTrbF := {}
Local _aAreaTrbG := {}

Local _aAreaQry  := {}
Local _aAreaQry1 := {}
Local _aAreaQry2 := {}
Local _aAreaQry3 := {}
Local _aAreaQry4 := {}
Local _aFatInfo  := {}
Local _aFinInfo  := {}

_lErro := .f.
aPedRej  := {}
_xEvan   := 0
_cContr  := ""
_cNumSC5 := ""

cArqTrb00 := GetNextAlias()
cArqTrb15 := GetNextAlias()
cArqTrb16 := GetNextAlias()

//Cria arquivo temporario para a gravacao das informacoes importadas
u_ArqTrb ("Cria", cArqTrb00, {{"P01","C",006,0},;  // NUMERO DO PEDIDO
									   {"P02","C",006,0},;  // CODIGO DO CLIENTE
									   {"P03","C",002,0},;  // LOJA DO CLIENTE
									   {"P04","C",040,0},;  // NOME DO CLIENTE
									   {"P05","C",001,0},;  // TIPO DO PEDIDO (1=VENDA/BONIFICACAO; 2=INDENIZACAO; 3=CONTAGEM; 4=BONIFICACAO)
									   {"P06","D",008,0},;  // DIA DA VISITA
									   {"P07","C",005,0},;  // HORA DA VISITA
									   {"P08","C",120,0},;  // MENSAGEM PARA O FATURAMENTO
									   {"P09","N",014,2},;  // TOTAL DE VOLUMES DO PEDIDO
									   {"P10","N",014,2}},; // PESO TOTAL DO PEDIDO
                              {"P01"},;            // INDICE -> NUMERO DO PEDIDO
                              _aArqTrb)

//Cria Arquivo Trabalho - Cabecalho de PediDos
u_ArqTrb ("Cria", cArqTrb15, {{"PED01","C",008,0},;   // CODIGO DO CLIENTE
							         {"PED02","C",006,0},;   // NUMERO DO PEDIDO
									   {"PED03","C",008,0},;   // DATA DO PEDIDO
									   {"PED04","C",015,0},;   // NUMERO DA ORDEM DE COMPRA DO CLIENTE 
									   {"PED05","C",120,0},;   // OBSERVACAO PARA A NOTA FISCAL
									   {"PED06","C",004,0},;   // HORARIO DE INICIO DO PEDIDO 
									   {"PED07","C",004,0},;   // HORARIO DE TERMINO DO PEDIDO
									   {"PED08","C",001,0},;   // IDENTIFICACAO DA OPERACAO 1=VENDA/BONIFICACAO;2=INDENIZACAO;3=CONTAGEM;4=BONIFICACAO
									   {"PED09","C",008,0},;   // VALOR DA INDENIZACAO
									   {"PED10","C",003,0},;   // CODIGO DA LISTA DE PRECO
									   {"PED11","C",001,0},;   // DIA DA SEMANA (1=DOMINGO;2=SEGUNDA;3=TERCA;4=QUARTA;5=QUINTA;6=SEXTA;7=SABADO)	
									   {"PED12","C",001,0},;   // CODIGO DO ROTEIRO
									   {"PED13","C",120,0}},;  // MENSAGEM PARA O FATURAMENTO
                          	   {"PED02"}, ;            // INDICE -> NUMERO DO PEDIDO
                          	   _aArqTrb)

_cArquivo   := _cDir+"\PED"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	DbSelectArea(cArqTrb15)
	AppEnd From &_cArquivo SDF
   fErase(_cArquivo)
EndIf

//Cria Arquivo Trabalho - Itens Do PediDos
u_ArqTrb ("Cria", cArqTrb16, {{"ITEM01","C",006,0},;  // NUMERO DO PEDIDO
									   {"ITEM02","C",006,0},;  // CODIGO DO PRODUTO
									   {"ITEM03","C",014,0},;  // QUANTIDADE
									   {"ITEM04","C",014,0},;  // QUANTIDADE BONIFICADA
									   {"ITEM05","C",007,0},;  // PRECO DE VENDA
									   {"ITEM06","C",004,0},;  // PERCENTUAL DE DESCONTO
									   {"ITEM07","C",007,0},;  // VALOR DA SUBSTITUICAO TRIBUTARIA
									   {"ITEM08","C",004,0},;  // PERC. DE DESCONTO POR SUB-GRUPO
									   {"ITEM09","C",004,0},;  // PERC. DE DESCONTO POR GRUPO
									   {"ITEM10","C",004,0},;  // PERC. DE DESCONTO POR GRUPO DE CLIENTES
									   {"ITEM11","C",014,0},;  // ESTOQUE DO PRODUTO
									   {"ITEM12","C",010,0}},; // SENHA DIGITADA
	                           {"ITEM01"},;
	                           _aArqTrb)

_cArquivo   := _cDir+"\ITEM"+Alltrim(_cVEndeDor)+"."+_cSequen
If File(alltrim(_cArquivo))
	DbSelectArea(cArqTrb16)
	AppEnd From &_cArquivo SDF
   fErase(_cArquivo)
EndIf

DbSelectArea(cArqTrb15)
ProcRegua((cArqTrb15)->(RECCOUNT()))

//Importacao Do cabecalho pediDos //SOSYS SษRGIO AQUIII
_aAreaTrbF := GetArea()
DbSelectArea(cArqTrb15)
(cArqTrb15)->(DbGoTop())
Do While !(cArqTrb15)->(EOF())
   
   _cPediDo := (cArqTrb15)->PED02
   
   IncProc("Importando Pedido: "+(cArqTrb15)->PED02)
   
    _aAreaTrbG := GetArea()
	DbSelectArea(cArqTrb16)
	DbSetOrder(1)
	If DbSeek((cArqTrb15)->PED02)
	   
		_cItens   := '00'
		_cRet     := ""
		_dEmissao := dDataBase
		_nQtdLT   := 0.00
		_nQtdDig  := 0.00
		_nQtdSeg  := 0.00
		_nIndeniz := 0.00
		_DiaVisit := STOD((cArqTrb15)->PED03)
		_HorVisit := LEFT((cArqTrb15)->PED07,02)+":"+Right((cArqTrb15)->PED07,02)
		_cCliente := RIGHT((cArqTrb15)->PED01,06)
		nOpc      := 3
		
		//VERIFICA DADOS DO CLIENTE
		_aAreaTmp := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+_cCliente)
			_cLojaCli := SA1->A1_LOJA
			_cNomeCli := SA1->A1_NOME
			_cTipoCli := SA1->A1_TIPO
			_cGrpCli  := SA1->A1_GRPVEN
			_cVend    := SA1->A1_VEND
			_cTabela  := SA1->A1_TABELA
			_cBanco   := SA1->A1_BCO1
			_cCondPgt := SA1->A1_COND
			_cFazCob  := SA1->A1_FAZCOB
			_nDescon  := SA1->A1_DESC
			_cStatus  := SA1->A1_MSBLQL
		Else
		   AADD(_aFatInfo,{_cCliente,_cNumSC5,"O cliente nao esta cadastrado."+CHR(10)+CHR(13)+" PEDIDO NAO IMPORTADO."})
		   (cArqTrb15)->(DbSkip())
		   LOOP
		EndIf
		RestArea(_aAreaTmp)
		
		//CASO O CLIENTE ESTEJA COM STATUS BLOQUEADO IGNORA O PEDIDO DO CLIENTE
		If _cStatus == "1"
		   AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O cliente esta bloqueado."+CHR(10)+CHR(13)+" PEDIDO NAO IMPORTADO."})
		   (cArqTrb15)->(DbSkip())
		   LOOP
		EndIf
		
		//VERIFICA DADOS DA COMISSAO DO VENDEDOR
		_nComiss  := 0
		DbSelectArea("SA3")
		DbSetOrder(1)
		If (DbSeek(xFilial("SA3")+_cVEnd))
		   _nComiss  := SA3->A3_COMIS
		EndIf
		
		//VERIFICA ACRESCIMO FINANCEIRO
		_nAcresc  := 0.00
		DbSelectArea("SE4")
		DbSetOrder(1)
		If (DbSeek(xFilial("SE4")+_cCondPgt))
		   _nAcresc  := SE4->E4_ACRSFIN
		EndIf
		
		//VERIFICA SE O CLIENTE POSSUI INDENIZACOES
		//ACUMULA OS VALORES
		_cRet := ""
		_aAreaQry := GetArea()
		cAliasQ1 := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT SUM(SZB.ZB_SALDO) AS VALOR, "
		_sQuery += "        SZB.ZB_CODIGO AS CODIGO "
		_sQuery += "   FROM "+RetSqlName("SZB")+" SZB"
		_sQuery += "  WHERE SZB.D_E_L_E_T_ = '' "
		_sQuery += "    AND SZB.ZB_CLIENTE = '"+_cCliente+"' "
		_sQuery += "    AND SZB.ZB_SALDO   > 0 "
		//_sQuery += "    AND SZB.ZB_STATUS  = '2' "        // INDENIZACAO LIBERADA
		_sQuery += "    AND SZB.ZB_SITUA  IN ('6','7') "        // INDENIZACAO LIBERADA
		_sQuery += "    AND SZB.ZB_TIPO    = '01' "       // INDENIZACAO MODALIDADE: NA NOTA FISCAL
		_sQuery += "    AND SZB.ZB_RESERV  = ' ' "        // INDENIZACAO RESERVADA = ' '
		_sQuery += " GROUP BY SZB.ZB_CODIGO "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasQ1,.F.,.F.)
		If !(cAliasQ1)->(EOF())  
			Do While !(cAliasQ1)->(EOF())
				_cRet += (cAliasQ1)->CODIGO + "/"
				_nIndeniz += (cAliasQ1)-> VALOR
				//PRE-RESERVA A INDENIZACAO PARA NAO SELECIONAR A MESMA
				_aAreaTmp4 := GetArea()
				DbSelectArea("SZE")
				DbSetOrder(1)
				If DbSeek(xFilial("SZE")+(cAliasQ1)->codigo)
					RecLock("SZE",.F.)
					SZE->ZE_RESERV := "S"
					MsUnlock("SZE")
				EndIf
				RestArea(_aAreaTmp4)
				
				(cAliasQ1)->(dbskip())
			 End Do
		End If
		(cAliasQ1)->(DbCloseArea())
		RestArea(_aAreaQry)
		
		//CASO HAJA INDENIZACOES EM ABERTO, BUSCA
		//CASO CONTRARIO, NAO HA NECESSIDADE DE MAIS UMA PESQUISA
		//If _nIndeniz > 0
			//VERIFICA OS NUMEROS DAS INDENIZACOES
			//_aAreaQry2 := GetArea()
			//cAliasQ2   := GetNextAlias()
			//_sQuery := ""
			//_sQuery := " SELECT SZB.ZB_CODIGO CODIGO"
			//_sQuery += "   FROM "+RetSqlName("SZB")+" SZB"
			//_sQuery += "  WHERE SZB.D_E_L_E_T_ = '' "
			//_sQuery += "    AND SZB.ZB_FILIAL  = '"+xFilial("SZB")+"' "
			//_sQuery += "    AND SZB.ZB_CLIENTE = '"+_cCliente+"' "
			//_sQuery += "    AND SZB.ZB_SALDO   > 0 "
			//_sQuery += "    AND SZB.ZB_STATUS  = '2' "        // INDENIZACAO LIBERADA
			//_sQuery += "    AND SZB.ZB_TIPO    = '01' "       // INDENIZACAO MODALIDADE: NA NOTA FISCAL
			//DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasQ2,.F.,.F.)
			//_cRet := ""
			//If !(cAliasQ2)->(EOF())
			//	Do While !(cAliasQ2)->(EOF())
			//		_cRet += (cAliasQ2)->CODIGO + "/"
			//		//PRE-RESERVA A INDENIZACAO PARA NAO SELECIONAR A MESMA
			//		_aAreaTmp4 := GetArea()
			//		DbSelectArea("SZE")
			//		DbSetOrder(1)
			//		If DbSeek(xFilial("SZE")+(cAliasQ2)->codigo)
			//			RecLock("SZE",.F.)
			//			SZE->ZE_RESERV := "S"
			//			Msunlock("SZE")
			//		EndIf
			//		RestArea(_aAreaTmp4)
			//		(cAliasQ2)->(dbskip())
			//	EndDo
			//EndIf
			//(cAliasQ2)->(DbCloseArea())
			//RestArea(_aAreaQry2)
		//EndIf

		//VERIFICA SALDO EM ABERTO PARA CONTRATOS DE BONIFICACAO
		_cContr := ""
		_salDob := 0
		_aAreaQry3 := GetArea()
		cAliasQ3   := GetNextAlias()
		_sQuery := ""
		_sQuery := "SELECT SZR.ZR_CLIENTE, "
		_sQuery += "       SZR.ZR_CODIGO, "
		_sQuery += "       SUM(SZR.ZR_SALDO) AS SALDO "
		_sQuery += "  FROM "+RetSqlName("SZR")+" SZR "
		_sQuery += " WHERE SZR.D_E_L_E_T_ = '' "
		_sQuery += "   AND SZR.ZR_FILIAL  = '"+xFilial("SRZ")+"' "
		_sQuery += "   AND SZR.ZR_CLIENTE = '"+_cCliente+"' "
		_sQuery += "   AND SZR.ZR_SALDO   > 0 "
		_sQuery += "   AND SZR.ZR_SITUA   IN ('1','3') "
		_sQuery += " GROUP BY SZR.ZR_CLIENTE, "
		_sQuery += "          SZR.ZR_CODIGO "
		_sQuery += " ORDER BY SZR.ZR_CODIGO "
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasQ3,.f.,.f.)
		_salDob := 0
		_cContr := ""
		Do While !(cAliasQ3)->(EOF())
		   _cContr += ALLTRIM((cAliasQ3)->ZR_CODIGO) + " / "
		   _salDob += (cAliasQ3)->SALDO
		   (cAliasQ3)->(DbSkip())
		EndDo
		(cAliasQ3)->(DbCloseArea())
		RestArea(_aAreaQry3)
		
		//VERIFICA SE HA SALDO EM ABERTO
		If _salDob > 0
			AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli, _cNumSC5, "Contrato(s) de bonificacao "+_cContr+" com saldo em aberto: R$ "+Str(_saldob,12,2)+". Verifique."})
		EndIf
		
		//VERIFICA TITULOS VENCIDOS E NAO PAGOS
		_xFlag := 0
		_xCont := 0
		_xVal  := 0
		_aAreaQry4 := GetArea()
		cAliasQ4   := GetNextAlias()
		_sQuery := ""
		_sQuery += " SELECT SE1.E1_SALDO, "
		_sQuery += "        SE1.E1_TIPO, "
		_sQuery += "        SE1.E1_VENCTO, "
		_sQuery += "        SE1.E1_VALOR "
		_sQuery += "   FROM "+RetSqlName("SE1")+" SE1 "
		_sQuery += "  WHERE SE1.D_E_L_E_T_ = '' "
		_sQuery += "    AND SE1.E1_FILIAL  = '"+xFilial("SE1")+"' "
		_sQuery += "    AND SE1.E1_CLIENTE = '"+_cCliente+"' "
		_sQuery += "    AND SE1.E1_LOJA    = '"+_cLojaCli+"' "
		_sQuery += "    AND SE1.E1_SALDO   > 0 "
		_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(_dEmissao)+"' 
		_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
		_sQuery += " ORDER BY E1_VENCTO "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasQ4,.F.,.F.)
		Do While !(cAliasQ4)->(EOF())
			_xVal  += (cAliasQ4)->E1_VALOR
			_xCont ++
			_xFlag := 1
			(cAliasQ4)->(DbSkip())
		EndDo
		(cAliasQ4)->(DbCloseArea())
		RestArea(_aAreaQry4)
		
		//ENVIA MENSAGEM PARA O FINANCEIRO COM PENDENCIAS DE CLIENTES
		If _xFlag == 1
		   AADD(_aFinInfo,{_cPedido,_cCliente+"-"+_cNomeCli,_xCont,_xVal})
		EndIf
		
		_ObsC5:= jPostJson['ObsFaturamento']
		//IMPORTACAO		
		_aAutoSC5 := {}
		_aAutoSC6 := {}
		
		_cNumSC5 := GETSXENUM("SC5", "C5_NUM")
		
		aAdd(_aAutoSC5, {'C5_NUM' 		   , _cNumSC5                   , 	NIL})
		aAdd(_aAutoSC5, {'C5_TIPO' 		, "N"				            , 	NIL})
		aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_TABELA' 	   , _cTabela			        , 	NIL})
		aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVEnd		   	            , 	NIL})
		aAdd(_aAutoSC5, {'C5_COMIS1' 	   , _nComiss			        , 	NIL})
		aAdd(_aAutoSC5, {'C5_DESC1' 	   , _nDescon			        , 	NIL})
		aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _dEmissao			            , 	NIL})
		aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "R"				            , 	NIL}) //C
		If _cFazCob == "S"
		   aAdd(_aAutoSC5, {'C5_DESPESA'   , GetMv("MV_TAXABOL")        , 	NIL})
		Else
		   aAdd(_aAutoSC5, {'C5_DESPESA'   , 0.00                       ,   NIL})
		EndIf
		aAdd(_aAutoSC5, {'C5_MOEDA' 	   , 1					        , 	NIL})
		aAdd(_aAutoSC5, {'C5_PESOL'  	   , 0					        ,	NIL})
		aAdd(_aAutoSC5, {'C5_PBRUTO' 	   , 0					        ,	NIL})
		aAdd(_aAutoSC5, {'C5_ACRSFIN'	   , _nAcresc                   ,   NIL})
		aAdd(_aAutoSC5, {'C5_MENNOTA'    , ALLTRIM(_ObsC5)              , 	NIL})
		aAdd(_aAutoSC5, {'C5_TIPLIB' 	   , "1"				        , 	NIL})
		aAdd(_aAutoSC5, {'C5_TPCARGA'	   , "3"		   		        , 	NIL})
		aAdd(_aAutoSC5, {'C5_DESCONT'	   , _nIndeniz      	        , 	NIL})
		aAdd(_aAutoSC5, {'C5_NUMINDE'	   , _cRet          	        , 	NIL})
		
		_aAutoSC5 := aClone(U_OrdAuto(_aAutoSC5))
		
		//IMPORTACAO DOS ITENS DOS PEDIDOS DE VENDA
		_dpromoc := .F.
		_nItens  := 0
		_nTotIte := 0
		_nTotVol := 0
		DbSelectArea(cArqTrb16)
		Do While !(cArqTrb16)->(EOF()) .And. (cArqTrb16)->ITEM01 == (cArqTrb15)->PED02
			
			_aQuant     := Val((cArqTrb16)->ITEM03)/100
			_aQtBonIf   := Val((cArqTrb16)->ITEM04)/100
			
			//SE O PRODUTO ESTIVER BLOQUEADO, PULA O REGISTRO E CONTINUA A EXECUCAO
			DbSelectArea("SB1")
			DbSetOrder(1)
			If(DbSeek(xFilial("SB1")+((cArqTrb16)->ITEM02+SPACE(15-Len((cArqTrb16)->ITEM02)))))
			   If SB1->B1_MSBLQL == "1"
				   AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O produto: "+(cArqTrb16)->ITEM02+" esta bloqueado. Nao foi importado."})
				   (cArqTrb16)->(DbSkip())
				   LOOP
			   EndIf
			EndIf
			
			//SE O PRODUTO ESTIVER COM ESTOQUE ZERADO OU NEGATIVO, PULA O REGISTRO E CONTINUA A EXECUCAO
			/*DbSelectArea("SB2")
			DbSetOrder(1)
			If(DbSeek(xFilial("SB2")+((cArqTrb16)->ITEM02+SPACE(15-Len((cArqTrb16)->ITEM02))+"01")))
			   If SB2->B2_QATU <= 0
				   AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O produto: "+(cArqTrb16)->ITEM02+" nao possui estoque suficiente para venda. Nao foi importado."})
				   (cArqTrb16)->(DbSkip())
				   LOOP
			   EndIf
			EndIf*/
			
			//PEDIDO DE VENDA NORMAL SEM BONIFICACAO
			If _aQuant > 0  .and. _aQtBonIf == 0
			
				_cItens   := Soma1(_cItens)
				_cProduto := (cArqTrb16)->ITEM02
				_nQuant   := Val((cArqTrb16)->ITEM03)/100
				_nPrUnit  := 0.00
				_nDescont := 0.00
				_nQtdDig  += _nQuant
				_nQtdDisp := 0.00
				_nPesoL   := 0.00
				_nPesoB   := 0.00
				_nQtdLib  := 0.00
				_cCodAlm  := "01"
				_cCf      := ""
				
  				//RECOLHE INFORMACOES DO PRODUTO
				_aAreaTmp:= GetArea()
				DbSelectArea("SB1")
				DbSetOrder(1)
 				If DbSeek(xFilial("SB1")+_cProduto)
					_cCodProd := SB1->B1_COD
					_cNomProd := SB1->B1_DESC
					_cTES     := SB1->B1_TS
					_cUm      := SB1->B1_UM
					_cSegUnM  := SB1->B1_SEGUM
					_cGrupo   := SB1->B1_GRUPO
					_cSubGpo  := SB1->B1_SUBGPO
					If SB1->B1_TIPCONV == "M"
						_nQtdSeg := ( _nQuant * SB1->B1_CONV )
					ElseIf SB1->B1_TIPCONV == "D"
						_nQtdSeg := ( _nQuant / SB1->B1_CONV )
					else
						_nQtdSeg := 0						
					EndIf
					_nQtdLT   := _nQtdLT + _nQtdSeg
					_nPesoL   := SB1->B1_PESO
					_nPesoB   := SB1->B1_PESBRU
				EndIf
				RestArea(_aAreaTmp)
				
 				//VERIFICA DADOS DO TES
 				DbSelectArea("SF4")
 				DbSetOrder(1)
 				If (DbSeek(xFilial('SF4')+_cTES))
				   _cCf := SF4->F4_CF
			    EndIf
				
 				//VERIFICA PRECO UNITARIO NA TABELA DE PRECO ENVIADA
 				DbSelectArea("DA1")
 				DbSetOrder(1)
 				If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
				   _nPrUnit := DA1->DA1_PRCVEN
				EndIf
				
  				//VERIFICA SE EXISTE DESCONTO CADASTRADO
				_nDescont := ExecBlock("ML_DESC",.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
				
				If _nDescont > 0
					_dpromoc := .T.
					_aProm := Clc_Vlr(_cCodProd, ;
					                  _nQuant, ;
					                  _nPrUnit, ;
					                  _cGrupo, ;
					                  _cSubGpo, ;
					                  _cCliente, ;
					                  _cLojaCli,;
					                  _cGrpCli)
				   If Len(_aProm) > 0 
						_nPartK := _aProm[1,1]
						_nPartD := _aProm[1,2]
					EndIf
				EndIf
				
  			    //Busca salDo disponivel Do item
				DbSelectArea("SB2")
				DbSetOrder(1)
				If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
				   _nQtdDisp := SB2->B2_QATU
				EndIf
				
				If _nQtdDisp > 0
					If _nQuant > _nQtdDisp
						_nQtdLib := _nQtdDisp
					Else
						_nQtdLib := _nQuant
					EndIf
				Else
				   _nQtdLib := 0
				EndIf
				
				//ALIMENTA O ARRAY DOS ITENS DOS PEDIDOS
 				_aLinha := {}
				aAdd(_aLinha, {'C6_ITEM' 	, _cItens	  		     , NIL})
				aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		  , NIL})
				aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			  , NIL})
				aAdd(_aLinha, {'C6_UM'      , _cUm				     , NIL})
 				aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			     , NIL})
				aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib 		     , NIL})
				If _nQtdSeg <> 0
					aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			     , NIL})
				EndIf
				aAdd(_aLinha, {'C6_TES'     , _cTES				     , NIL})
				If _nQtdSeg <> 0
					aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			     , NIL})
				EndIf
				aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm 		     , NIL})
				aAdd(_aLinha, {'C6_CF'      , _cCf				     , NIL})
				aAdd(_aLinha, {'C6_CLI'     , _cCliente			  , NIL})
				aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  , NIL})
				aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  , NIL})
				aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			  , NIL})
				aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			     , NIL})
				
				_aLinha := aClone(U_OrdAuto(_aLinha))
				
				aAdd(_aAutoSC6, aClone(_aLinha))
				
				_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
				_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})
				
				_aAutoSC5[_nPBruto,2] += (_nQuant*_nPesoB)
				_aAutoSC5[_nPLiqui,2] += (_nQuant*_nPesoL)
				
				_nItens  := _nItens  + 1
				_nTotIte := _nTotIte + (_nQuant*_nPrUnit)
				_nTotVol := _nTotVol + _nQuant
			
			// Existe quantidade bonIficada apenas	
			ElseIf _aQuant == 0 .and. _aQtBonIf > 0
			
				_cItens := Soma1(_cItens)
				_cProduto := (cArqTrb16)->ITEM02
				_nQtBonIf := Val((cArqTrb16)->ITEM04)/100
				_nQuant   := _nQtBonIf
				_nPrUnit  := 0.00
				_nQtdDig  := _nQtdDig + _nQuant
				_nQtdDisp := 0
				_nQtdLib  := 0
				_cCodAlm  := "01"
				_cCf      := ""
				                                      
				//VerIfica daDos Do produto
				_aAreaTmp := GetArea()
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DbSeek(xFilial("SB1")+_cProduto)
					_cCodProd := SB1->B1_COD
					_cNomProd := SB1->B1_DESC
					_cTES     := "508"
					_cUm      := SB1->B1_UM
					_cSegUnM  := SB1->B1_SEGUM
					_cGrupo   := SB1->B1_GRUPO
					_cSubGpo  := SB1->B1_SUBGPO
					If SB1->B1_TIPCONV == "M"
						_nQtdSeg := ( _nQuant * SB1->B1_CONV )
					ElseIf SB1->B1_TIPCONV == "D"
						_nQtdSeg := ( _nQuant / SB1->B1_CONV )
					else
						_nQtdSeg := 0						
					EndIf
					_nPesoL   := SB1->B1_PESO
					_nPesoB   := SB1->B1_PESBRU
					_nQtdLT   := _nQtdLT + _nQtdSeg
				EndIf
				RestArea(_aAreaTmp)
				
				//Verifica dados do tes
 				DbSelectArea("SF4")
 				DbSetOrder(1)
 				If (DbSeek(xFilial('SF4')+_cTES))
				   _cCf := SF4->F4_CF
			    EndIf
				
 				//VerIfica preco unitario na tabela preco
 				DbSelectArea("DA1")
 				DbSetOrder(1)
 				If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
				   _nPrUnit := DA1->DA1_PRCVEN
				EndIf
				
				//Verifica se existe desconto
				_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
				
				If _nDescont > 0
					_dpromoc := .T.
					_aProm := Clc_Vlr(_cCodProd, ;
					                  _nQuant, ;
					                  _nPrUnit, ;
					                  _cGrupo, ;
					                  _cSubGpo, ;
					                  _cCliente, ;
					                  _cLojaCli,;
					                  _cGrpCli)
				   If Len(_aProm) > 0 
						_nPartK := _aProm[1,1]
						_nPartD := _aProm[1,2]
					EndIf
				EndIf
				
				//Busca salDo disponivel Do item
				DbSelectArea("SB2")
				DbSetOrder(1)
				If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
				   _nQtdDisp := SB2->B2_QATU
				EndIf
				
				If _nQtdDisp > 0
					If _nQuant > _nQtdDisp
						_nQtdLib := _nQtdDisp
					Else
						_nQtdLib := _nQuant
					EndIf
				Else
				   _nQtdLib := 0
				EndIf
				
				_aLinha := {}
				aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		      , NIL})
				aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
				aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
				aAdd(_aLinha, {'C6_UM'      , _cUm				      , NIL})
				aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			      , NIL})
				aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib			   	, NIL})
				If _nQtdSeg <> 0
					aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			   	, NIL})
				EndIf
				aAdd(_aLinha, {'C6_TES'     , _cTES				   	, NIL})
				If _nQtdSeg <> 0
					aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			   	, NIL})
				EndIf
				aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			   	, NIL})
				aAdd(_aLinha, {'C6_CF'      , _cCf				   	, NIL})
				aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
				aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
				aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
				aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			  	, NIL})
				aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			   	, NIL})
				
				_aLinha := aClone(U_OrdAuto(_aLinha))
				
				aAdd(_aAutoSC6, aClone(_aLinha))
				
				_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
				_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})
				
				_aAutoSC5[_nPBruto,2] += ( _nQuant * _nPesoB )
				_aAutoSC5[_nPLiqui,2] += ( _nQuant * _nPesoL )
				
				_nItens  := _nItens + 1
				_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
				_nTotVol := _nTotVol + _nQuant
				
				//Rotina inclusao bonIficacao p/cliente SZZ
				/*
				_aAreaTmp := GetArea()
				_cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
				DbSelectArea("SZZ")
				DbSetOrder(2)
				If !(DbSeek(xFilial("SZZ")+_cCliente+_cLojacli+DTOS(CTOD(_dEmissao))))
					reclock("SZZ",.T.)
					SZZ->ZZ_FILIAL  := xfilial("SZZ")
					SZZ->ZZ_CODIGO  := _cPrxSZZ
					SZZ->ZZ_CLIENTE := _cCliente
					SZZ->ZZ_LOJA    := _cLojacli
					SZZ->ZZ_NOMCLI  := _cNomecli
					SZZ->ZZ_DTBONIf := _dEmissao
					SZZ->ZZ_PEDIDo  := _cNumSC5
					SZZ->ZZ_QTBONIf := _nQuant
					SZZ->ZZ_PRODUTO := _cCodProd
					SZZ->ZZ_NOMPRO  := _cNomProd
					SZZ->ZZ_VALOR   := (_nQuant*_nPrUnit)
					SZZ->ZZ_TES     := _cTes
					MsUnlock("SZZ")
					CONFIRMSX8()
				EndIf
				RestArea(_aAreaTmp)
				*/
			
			// Existe quantidade vEndida e quantidade bonIficada
			ElseIf _aQuant > 0  .And. _aQtBonIf > 0
			
				MsgInfo(" PediDo com quantidade bonificada !"+chr(13)+chr(13)+;
				        " Pedido numero: "+_cNumSC5+chr(13)+chr(13)+;
				        " Cliente: "+_cCliente+" - "+_cNomeCli,"Bonificao + Venda Normal" )
				
				For _x:=1 To 2
				
					_cItens := Soma1(_cItens)
					_cProduto := (cArqTrb16)->ITEM02
					_cCodAlm  := "01"
					If _x==1
						//vEnda normal
						_nQuant   := Val((cArqTrb16)->ITEM03)/100
					Else
						//vEnda com bonIficacao
						_nQtBonIf := Val((cArqTrb16)->ITEM04)/100
						_nQuant   := _nQtBonIf
					EndIf
					_nPrUnit  := 0.00
					_nQtdDig  := _nQtdDig + _nQuant
					
					//VerIfica daDos Do produto
					_aAreaTmp := GetArea()
					DbSelectArea("SB1")
					DbSetOrder(1)
					If DbSeek(xFilial("SB1")+_cProduto)
						_cCodProd := SB1->B1_COD
						_cNomProd := SB1->B1_DESC
						If _x == 1
							// vEnda normal
							_cTES := SB1->B1_TS
						Else
							// vEnda com bonIficacao
							_cTES := "504"
							If SB1->B1_SUBGPO = "66" .or. SB1->B1_SUBGPO = "67"
								_cTES     := "636"
							EndIf 							
						EndIf
						_cUm      := SB1->B1_UM
						_cSegUnM  := SB1->B1_SEGUM
						_cGrupo   := SB1->B1_GRUPO
					   _cSubGpo  := SB1->B1_SUBGPO
						If SB1->B1_TIPCONV == "M"
							_nQtdSeg := ( _nQuant * SB1->B1_CONV )
						ElseIf SB1->B1_TIPCONV == "D"
							_nQtdSeg := ( _nQuant / SB1->B1_CONV )
						else
							_nQtdSeg := 0
						EndIf
					   _nPesoL   := SB1->B1_PESO
						_nPesoB   := SB1->B1_PESBRU
					   _nQtdLT   := _nQtdLT + _nQtdSeg
					EndIf
					RestArea(_aAreaTmp)
					
					//Verifica dados do tes
 					DbSelectArea("SF4")
 					DbSetOrder(1)
 					If (DbSeek(xFilial('SF4')+_cTES))
					   _cCf := SF4->F4_CF
				    EndIf
					
 					//VerIfica preco unitario na tabela preco
 					DbSelectArea(DA1)
 					DbSetOrder(1)
 					If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
					   _nPrUnit := DA1->DA1_PRCVEN
					EndIf
					
					//Verifica se existe desconto
					_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
					
					If _nDescont > 0
						_dpromoc := .T.
						_aProm := Clc_Vlr(_cCodProd, ;
						                  _nQuant, ;
						                  _nPrUnit, ;
						                  _cGrupo, ;
						                  _cSubGpo, ;
						                  _cCliente, ;
						                  _cLojaCli,;
						                  _cGrpCli)
					   If Len(_aProm) > 0 
							_nPartK := _aProm[1,1]
							_nPartD := _aProm[1,2]
						EndIf							
					EndIf
					
					//Busca salDo disponivel Do item
					DbSelectArea("SB2")
					DbSetOrder(1)
					If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
					   _nQtdDisp := SB2->B2_QATU
					EndIf
					
					If _nQtdDisp > 0
						If _nQuant > _nQtdDisp
							_nQtdLib := _nQtdDisp
						Else
							_nQtdLib := _nQuant
						EndIf
					Else
					   _nQtdLib := 0
					EndIf
					
					_aLinha := {}
					aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		   , NIL})
					aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		, NIL})
					aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			, NIL})
					aAdd(_aLinha, {'C6_UM'      , _cUm				   , NIL})
					aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			   , NIL})
					aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLIb			   , NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			   , NIL})
					EndIf
					aAdd(_aLinha, {'C6_TES'     , _cTES				   , NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			   , NIL})
					Endif
					aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			   , NIL})
					aAdd(_aLinha, {'C6_CF'      , _cCf				   , NIL})
					aAdd(_aLinha, {'C6_CLI'     , _cCliente			, NIL})
					aAdd(_aLinha, {'C6_DESCONT' , _nDescont			, NIL})
					aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			, NIL})
					aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			, NIL})
					aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			   , NIL})
					
					_aLinha := aClone(U_OrdAuto(_aLinha))
					
					aAdd(_aAutoSC6, aClone(_aLinha))
					
					_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
					_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})
					
					_aAutoSC5[_nPBruto,2] += ( _nQuant * _nPesoB )
					_aAutoSC5[_nPLiqui,2] += ( _nQuant * _nPesoL )
					
					_nItens  := _nItens + 1
					_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
					_nTotVol := _nTotVol + _nQuant
					
					//If _x == 2
						//Rotina inclusao bonIficacao p/cliente SZZ
						//_aAreaTmp := GetArea()
						//_cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
						//DbSelectArea("SZZ")
						//DbSetOrder(2)
						//If !(DbSeek(xFilial("SZZ")+_cCliente+_cLojacli+DTOS(_dEmissao)))
						//	RecLock("SZZ", .T. )
						//	SZZ->ZZ_FILIAL  := xfilial("SZZ")
						//	SZZ->ZZ_CODIGO  := _cPrxSZZ
						//	SZZ->ZZ_CLIENTE := _cCliente
						//	SZZ->ZZ_LOJA    := _cLojacli
						//	SZZ->ZZ_NOMCLI  := _cNomecli
						//	SZZ->ZZ_DTBONIf := _dEmissao
						//	SZZ->ZZ_PEDIDo  := _cNumSC5
						//	SZZ->ZZ_QTBONIf := _nQuant
						//	SZZ->ZZ_PRODUTO := _cCodProd
						//	SZZ->ZZ_NOMPRO  := _cNomProd
						//	SZZ->ZZ_VALOR   := (_nQuant * _nPrUnit)
						//	SZZ->ZZ_TES     := _cTes
						//	MsUnlock("SZZ")
						//	CONFIRMSX8()
						//EndIf
						//RestArea(_aAreaTmp)
					//EndIf
					
				Next _x
				
				//APLICA AS PROMOCOES
				If _dpromoc
					aAdd(_aAutoSC5, {'C5_PARTBKB' , _nPartK , 	NIL})
					aAdd(_aAutoSC5, {'C5_PARTBDT' , _nPartD , 	NIL})
				EndIf
				
			EndIf
			
			(cArqTrb16)->(DbSkip())
			
		EndDo
		RestArea(_aAreaTrbG)
		
		lMsHelpAuto := .T.
		lMsErroAuto := .F.
            				
		MsExecAuto({|x,y,z|MATA410(x,y,z)}, _aAutoSC5, _aAutoSC6, 3)
		
		//TRATAMENTO PARA DESCONTOS CONCEDIDOS AO CLIENTE, 
		//DESCONTOS PROMOCIONAIS E DESCONTOS DE INDENIZACOES
		//_ultped  := _cNumSC5
		
		//TESTA SE O TOTAL DO PEDIDO E O TOTAL DA INDENIZACAO SAO IGUAIS
		//SE FOR AVISA O FATURAMENTO E BLOQUEIA O PEDIDO
		If _nIndeniz > _nTotIte
			//ENVIA MENSAGEM DE PROBLEMA COM IMPORTACAO DE INDENIZACAO PARA RESPONSAVEL DO FATURAMENTO
			AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O Valor cadastrado da indenizacao no sistema ้ MAIOR que o TOTAL do pedido importado."+CHR(10)+CHR(13)+" Verifique o pedido "+_cNumSC5})
			
			//BLOQUEIA O PEDIDO COM PROBLEMA
			_aAreaTmp := GetArea()
			DbSelectArea("SC5")
			DbSetOrder(1)
			If Dbseek(xFilial("SC5")+_cNumSC5)
				reclock("SC5",.F.)
				SC5->C5_LIBEROK := ""
				MsUnlock("SC5")
			EndIf
			RestArea(_aAreaTmp)
		EndIf
		
		//TRATAMENTO PARA BONIFICACAO E INDENIZACAO DE PRODUTOS
		_aAreaTmp3 := GetArea()
		DbSelectArea("SC5")
		DbSetOrder(1)
		If DbSeek(xFilial("SC5")+_cNumSC5)
		   
		   _aAreaTmp4 := GetArea()
			DbSelectArea("SC6")
			DbSetOrder(1)
			DbSeek(xFilial("SC6")+_cNumSC5)
			Do While !EOF() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cNumSC5
				
			   //NAO APLICA OS DESCONTOS AOS ITENS BONIFICADOS
			   If ALLTRIM(SC6->C6_CF) != "5910"
				
					//DESCONTO - CLIENTE
					If SC5->C5_DESC1 > 0  
						
						_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)
						
						DbSelectArea("SC6")
						Reclock("SC6",.F.)
						SC6->C6_DESCLI := _nVDesCli
						MsUnlock("SC6")

					EndIf
					

					//DESCONTO - CLIENTE - REGRA DE CLIENTE
					If SC5->C5_DESC4 > 0  
																	
						DbSelectArea("SC6")
						Reclock("SC6",.F.)
						SC6->C6_DESCLI := ROUND((C6_QTDVEN*C6_PRUNIT)*SC5->C5_DESC4,2)
						MsUnlock("SC6")

					EndIf
					

					//DESCONTO - PROMOCIONAL
					If SC6->C6_DESCONT > 0
						DbSelectArea("SC6")
						Reclock("SC6",.F.)
						SC6->C6_DESPRM := SC6->C6_VALDESC
						Msunlock("SC6")
					EndIf
					
					//DESCONTO - INDENIZACAO
					If SC5->C5_DESCONT > 0 
						DbSelectArea("SC6")
						Reclock("SC6",.F.)
						SC6->C6_DESIND := Round(SC5->C5_DESCONT/_nItens,2)
						Msunlock("SC6")
					EndIf
               
           	EndIf
				
				DbSelectArea("SC6")
				DbSkip()
				
			End Do
		    RestArea(_aAreaTmp4)
		
		EndIf		
		RestArea(_aAreaTmp3)		
	EndIf
	
	CONFIRMSX8()
	
	//Grava Arquivo Trabalho - p/impressao
	_aAreaTmp4 := GetArea()
	DbSelectArea(cArqTrb00)
	DbSetOrder(1)
	If !(DbSeek((cArqTrb15)->PED01))
		RecLock(cArqTrb00,.T.)
		(cArqTrb00)->P01 := _cNumSC5
		(cArqTrb00)->P02 := _cCliente
		(cArqTrb00)->P03 := _cLojaCli
		(cArqTrb00)->P04 := _cNomeCli
		(cArqTrb00)->P05 := (cArqTrb15)->PED08
		(cArqTrb00)->P06 := _DiaVisit
		(cArqTrb00)->P07 := _HorVisit
      (cArqTrb00)->P08 := ALLTRIM((cArqTrb15)->PED13)
		MsUnlock(cArqTrb00)
	EndIf
	RestArea(_aAreaTmp4)
	
	(cArqTrb15)->(DbSkip())
	
EndDo

//Envia mensagem para o financeiro
If LEN(_aFinInfo) > 0
   _FinMail(_aFinInfo)
EndIf

//Envia mensagem para o faturamento
If LEN(_aFatInfo) > 0
   _FatMail(_aFatInfo)
EndIf

//CASO HAJA ERRO NA IMPORTACAO
//APRESENTA A TELA APOS O TERMINO DA IMPORTACAO
If (lMsErroAuto)
	MostraErro()
EndIf

RestArea(_aAreaTrbF)

RestArea(_aArea)

_lImpPed := .T.
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณClc_Vlr   บAutor  ณJose Vergani        บ Data ณ  06/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que realiza a pesquisa e o calculo das promocoes e   บฑฑ
ฑฑบ          ณretorna um array com as informacoes.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para a empresa Diwibom                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Clc_Vlr(_cCodProd, _nQuant, _nPrUnit, _cGrupo, _cSubGpo, _cCliente, _cLoja, _cGrpCli)

Local _aAlias   := GetArea()
Local _aAreaTmp := {}
Local _aVals    := {}

Local _nRet    := 0
Local _cValPer := ""

_aAreaTmp := GetArea()
DbSelectArea("SZ3")
DbSetOrder(2)
If DbSeek(xFilial("SZ3")+_cCliente+_cLoja,.f.)
	Do While !eof() .And. _cCliente+_cLoja == SZ3->Z3_CLIENTE+SZ3->Z3_LOJA .And. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .And. SZ3->Z3_FIM >= dDataBase
			If empty(SZ3->Z3_PRODUTO) .And. (SZ3->Z3_GRUPO == _cGrupo .Or. SZ3->Z3_SUBGPO == _cSubGpo)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			ElseIf alltrim(_cCodProd) == alltrim(SZ3->Z3_PRODUTO) .And. Empty(SZ3->Z3_GRUPO+SZ3->Z3_SUBGPO)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			EndIf
		EndIf
		DbSkip()
	EndDo
EndIf
RestArea(_aAreaTmp)

_aAreaTmp2 := GetArea()
DbSelectArea("SZ3")
DbSetOrder(3)
If _nRet == 0 .And. DbSeek(xFilial("SZ3")+_cGrpCli, .F.) .and. !empty(_cGrpCli)
	Do While !eof() .And. _cGrpCli == SZ3->Z3_GRPCLI .And. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase
			If alltrim(_cCodProd) == alltrim(SZ3->Z3_PRODUTO) .and. Empty(SZ3->Z3_GRUPO+SZ3->Z3_SUBGPO)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			ElseIf Empty(SZ3->Z3_PRODUTO) .And. (SZ3->Z3_GRUPO == _cGrupo .Or. SZ3->Z3_SUBGPO == _cSubGpo)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			EndIf
		EndIf
		DbSkip()
	EndDo
EndIf
RestArea(_aAreaTmp2)

AADD(_aVals,{_nPartK,_nPartD})

RestArea(_aAlias)

Return(_aVals)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_FINMAIL  บAutor  ณJose Vergani        บ Data ณ  06/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma que envia mensagem de e-mail para o responsavel do บฑฑ
ฑฑบ          ณdepartamento financeiro com os cliente que estao com titulosบฑฑ
ฑฑบ          ณem aberto para analise no momento da importa็ใo             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para a empresa Diwibom                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _FinMail(_aItens)

_aArea 	   := GetArea()

oProcess := NIL
oProcess := TWFProcess():New("FINANCEIRO", "ANALISE DE CREDITO DE CLIENTES" )
oProcess:NewTask("Financeiro", "\FONTES\HTML\FINANCEIRO.HTM" )
oProcess:cSubject := "Anแlise de Cr้dito de Clientes"
oHTML := oProcess:oHTML

//CABECALHO
oHtml:ValByName( "xData" , DTOC(DDATABASE) )  //DATA DA IMPORTACAO

//ITENS
For _nX:=1 To Len(_aItens)
	AADD((oHtml:ValByName("IT.XNUMPED"))  , _aItens[_nX, 1] )  //NUMERO DO PEDIDO
	AADD((oHtml:ValByName("IT.XCLIENTE")) , _aItens[_nX, 2] )  //CLIENTE (CODIGO+NOME)
	AADD((oHtml:ValByName("IT.XQTDE"))    , _aItens[_nX, 3] )  //VALOR DO PEDIDO
	AADD((oHtml:ValByName("IT.XVALOR"))   , _aItens[_nX, 4] )  //DATA DO TITULO EM ATRASO
Next _nX

oProcess:cTo := "leandro.guasso@diwibom.com.br;jones.giacomin@diwibom.com.br"
//oProcess:cCC := _xMailCoord
oProcess:Start()

oProcess:Free()

RestArea(_aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_FATMAIL  บAutor  ณJose Vergani        บ Data ณ  06/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrograma que envia mensagem de e-mail para o responsavel do บฑฑ
ฑฑบ          ณdepartamento financeiro com os cliente que estao com titulosบฑฑ
ฑฑบ          ณem aberto para analise no momento da importa็ใo             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para a empresa Diwibom                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _FatMail(_aItens)

_aArea 	   := GetArea()

oProcess := NIL
oProcess := TWFProcess():New("FATURAMENTO", "PROBLEMAS NA IMPORTACAO DE PEDIDOS" )
oProcess:NewTask("Faturamento", "\FONTES\HTML\FATURAMENTO.HTM" )
oProcess:cSubject := "Problemas na Importa็ใo de Produtos"
oHTML := oProcess:oHTML

//CABECALHO
oHtml:ValByName( "xData" , DTOC(DDATABASE) )  //DATA DA IMPORTACAO
oHtml:ValByName( "xUser" , ALLTRIM(SUBSTR(cUsername,0,15)) )  //USUARIO

//ITENS
For _nX:=1 To Len(_aItens)
	AADD((oHtml:ValByName("IT.XCLIENTE")) , _aItens[_nX, 1] )  //CLIENTE (CODIGO+NOME)
	AADD((oHtml:ValByName("IT.XPEDIDO"))  , _aItens[_nX, 2] )  //NUMERO DO PEDIDO GRAVADO
	AADD((oHtml:ValByName("IT.XPRBL"))    , _aItens[_nX, 3] )  //PROBLEMA (FINANCEIRO;FATURAMENTO)
Next _nX

oProcess:cTo := "leandro.guasso@diwibom.com.br;jones.giacomin@diwibom.com.br"
//oProcess:cCC := _xMailCoord
oProcess:Start()

oProcess:Free()

RestArea(_aArea)

Return
