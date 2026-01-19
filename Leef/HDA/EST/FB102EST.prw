#include "totvs.ch"
#Include "protheus.ch"
#Include "topconn.ch"
#Include "rwmake.ch"
#Include "fileio.ch"

/*/{Protheus.doc} FB102EST
Gera impressão da etiqueta de transporte.
@type function
@author Bruno Silva
@since 22/11/2016
@version 1.0
@param _cNf, ${param_type}, Numero da NF de saida
@param _cSerie, ${param_type}, Serie na NF de saida
@param _nVolumes, ${param_type}, Quantidade de volumes (Etiquetas que serao impressas)
@param _lReimp, ${param_type}, Define se e uma reimpressao.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB102EST(_cNf, _cSerie, _nVolumes,_lReimp)
	Processa({ || _102EST(_cNf, _cSerie, _nVolumes,_lReimp)}, "Aguarde...", "Imprimindo" )
Return

Static Function _102EST(_cNf, _cSerie, _nVolumes,_lReimp)	
	Local aArea := GetArea()	
	Local _nHdl     := 0   // "Handle" para arquivo		
	Local _cCmd := ""
	Local lClose := .F.
	Local nI	
	Local _cTitulo := "Impressão Etiqueta de Transporte"
	Local lContinua := .T.
	Local cModEtq := "T"  // L=Lote Normal;P=Lote Pequena;A=Prod. Acabado;T=Transporte
	Local nTent
	Local cIpNum		
	Local cPasta 
	
	Private cEnt	  := CHR(13) + CHR(10)
	Private _cComando := ""	
	Private cPerg   := PADR("FB102EST", LEN(SX1->X1_GRUPO), " ")
	
	Default _lReimp := .T.
	
	If _nVolumes == 0
		Alert("Volume informado incorretamente.")
		Return
	EndIf
	
	// Se for reimpressao (Chamado pelo Menu) abre tela para informar a NF e serie 
	If _lReimp
		lContinua := .F.
		ValidPerg()
		While ! lClose .And. Pergunte(cPerg,.T.,_cTitulo)
			dbSelectArea("SF2")
			SF2->(dbSetOrder(1))
			If SF2->(dbSeek(xFilial("SF2") + MV_PAR01 + MV_PAR02))
				If MV_PAR03 > 0
					If ! Empty(SF2->F2_CHVNFE)
						RecLock("SF2",.F.)
						SF2->F2_VOLUME1 := MV_PAR03
						MsUnlock()
						_cNf      := SF2->F2_DOC 
						_cSerie   := SF2->F2_SERIE
						_nVolumes := MV_PAR03
						lClose := .T.
						lContinua := .T.
					Else	
						Alert("Chave da NF não encontrada, verifique se a mesma foi transmitida.")
					EndIf	
				Else	
					Alert("Volume não informado para esta Nota.")
				EndIf	
			Else
				Alert("O número do Documento/Série informado não foi encontrado.")
			EndIf		
		EndDo	
	EndIf
	
	If lContinua .and. _nVolumes > 0
		// Para esta impressao de etiqueta, foi necessario gerar o arquivo já com as imagens,
		// na sequencia coloco as linhas que gerarao as informações dinamicas.
			
		// Posiciona no cliente
		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))	
		SA1->(dbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA))
		// Posiciona na transportadora
		dbSelectArea("SA4")
		SA4->(dbSetOrder(1))
		SA4->(dbSeek(xFilial("SA4") + SF2->F2_TRANSP))	
		ProcRegua(_nVolumes)	
		
		cIpNum  := StrTran(Right(Alltrim(GetClientIP()),3),".","") //ultimos digitos do IP local		
		cPasta  := cIpNum
		// Cria pasta no servidor
		If ! ExistDir( "\BAT\ETQ_TRANSP\" + cIpNum )
			MakeDir( "\BAT\ETQ_TRANSP\" + cIpNum )
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\ETQ_TRANSP\fb102est.bat", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\ETQ_TRANSP\"+cIpNum+"\fb102est.bat")		
		EndIf
		
		For nI := 1 To _nVolumes
			IncProc("Imprimindo... "+ cValToChar(nI)+" de "+ cValToChar(_nVolumes))			
			// Exclui e inclui arquivo base para impressao			
					
			ferase("\BAT\ETQ_TRANSP\"+ cIpNum+"\FB102EST.TMP")			
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\OK\FB102EST.TMP", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\ETQ_TRANSP\"+cIpNum+"\FB102EST.TMP")
			Sleep(100)//Sleep(GetMV("FB_ETQTP2I"))									
			
			nTent := 0
			nHandle := 0
			nHandle := fOpen("\BAT\ETQ_TRANSP\"+cIpNum+"\FB102EST.TMP" , FO_READWRITE + FO_SHARED )
			
			While nHandle == -1 .And. nTent < 50
				nHandle := fOpen("\BAT\ETQ_TRANSP\"+cIpNum+"\FB102EST.TMP" , FO_READWRITE + FO_SHARED )
				Sleep(100)
				nTent ++				
			EndDo																								
			If nHandle == -1
				Alert("Arquivo de impressão não encontrado: '\BAT\ETQ_TRANSP\"+cIpNum+"\FB102EST.TMP'")
			Else	
				//Sleep(500)					    			   				
				FSeek(nHandle, 0,FS_END)         // Posiciona no fim do arquivo
				
				/*
				A722,343,2,3,1,1,N,"HDA IND E COM DE COMPONENTES ELETRONICOS LTDA ME"
				LO5,317,757,1
				A525,313,2,2,1,1,N,"Dados do Destinatário"				
				A763,291,2,3,1,1,N,"NOME DO CLIENTE SA"
				A761,263,2,2,1,1,N,"Endereço.:"
				A635,263,2,2,1,1,N,"RUI BARBOSA No 1020"
				A761,244,2,2,1,1,N,"Bairro...:"
				A636,244,2,2,1,1,N,"DISTRITO INDUSTRIAL"
				A761,225,2,2,1,1,N,"CEP......:"
				A635,224,2,2,1,1,N,"00000-000"
				A761,205,2,2,1,1,N,"Cidade...:"
				A635,205,2,2,1,1,N,"JOINVILLE-SC"				
				A761,178,2,2,1,1,N,"Transp...:"
				A635,178,2,2,1,1,N,"NOME DA TRANSPORTADORA LTDA"
				A761,157,2,2,1,1,N,"No Pedido:"
				A636,157,2,2,1,1,N,"000078/000079"				
				A180,131,2,2,1,1,N,"Volume:"
				A180,111,2,3,1,1,N,"1/3"
				A760,131,2,2,1,1,N,"Nota/Série:"
				A761,110,2,3,1,1,N,"000000090 - 1"				
				B763,81,2,1,2,6,39,B,"43161011496607000120550010000000181009199993"				
				P1
				*/	   		
			   	FWrite(nHandle, 'A722,343,2,3,1,1,N,"' + Alltrim(SM0->M0_NOMECOM) + '"'+ cEnt) // NOME REMETENTE	   				 	   				   				   			
				FWrite(nHandle, 'LO5,317,757,1'+ cEnt) // Linha horizontal				
				FWrite(nHandle, 'A525,313,2,2,1,1,N,"Dados do Destinatário"'+ cEnt) // INFORMACAO FIXA
					
				FWrite(nHandle, 'A763,291,2,3,1,1,N,"' + Alltrim(SA1->A1_NOME) + '"'+ cEnt) // NOME CLIENTE
				FWrite(nHandle, 'A761,263,2,2,1,1,N,"Endereço.:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A635,263,2,2,1,1,N,"' + Alltrim(SA1->A1_END) + '"'+ cEnt) // ENDERECO					
				FWrite(nHandle, 'A761,244,2,2,1,1,N,"Bairro...:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A636,244,2,2,1,1,N,"' + Alltrim(SA1->A1_BAIRRO) + '"'+ cEnt) // BAIRRO				
				FWrite(nHandle, 'A761,225,2,2,1,1,N,"CEP......:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A635,224,2,2,1,1,N,"' + Alltrim(SA1->A1_CEP) + '"'+ cEnt) // CEP				
				FWrite(nHandle, 'A761,205,2,2,1,1,N,"Cidade...:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A635,205,2,2,1,1,N,"' + Alltrim(SA1->A1_MUN) +'/'+ SA1->A1_EST + '"'+ cEnt) // CIDADE				
				FWrite(nHandle, 'A761,178,2,2,1,1,N,"Transp...:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A635,178,2,2,1,1,N,"' + Alltrim(SA4->A4_NOME) + '"'+ cEnt) // TRASNPORT.				
				FWrite(nHandle, 'A761,157,2,2,1,1,N,"No Pedido:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A636,157,2,2,1,1,N,"' + fBuscaPeds(_cNf,_cSerie) + '"'+ cEnt) // Pedidos de Venda				
				FWrite(nHandle, 'A180,131,2,2,1,1,N,"Volume:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A180,111,2,3,1,1,N,"' + cValToChar(nI)+"/"+ cValToChar(_nVolumes) + '"'+ cEnt) // VOLUME				
				FWrite(nHandle, 'A760,131,2,2,1,1,N,"Nota/Série:"'+ cEnt) // INFORMACAO FIXA								
				FWrite(nHandle, 'A761,110,2,3,1,1,N,"' + Alltrim(_cNf) +'/'+ Alltrim(_cSerie) + '"'+ cEnt) // NF / SERIE				
				FWrite(nHandle, 'B763,81,2,1,2,6,39,B,"' + Alltrim(SF2->F2_CHVNFE) + '"'+ cEnt) // BARCODE DA CHAVE NFE								
				FWrite(nHandle, 'P1' + cEnt)	   			
			 	fClose(nHandle)			 			 							
															
				
				//_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\ETQ_TRANSP\FB102EST.bat " + U_FBZEBIMP(cModEtq,.F.)  //"\\192.168.10.53\TLP2844"
				_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\ETQ_TRANSP\"+ cIpNum+"\FB102EST.bat " + cIpNum +" "+ U_FBZEBIMP(cModEtq,.F.)  //"\\192.168.10.53\TLP2844"
				//        \\192.168.10.20\bat\img\FB101EST.bat \\192.168.10.53\TLP2844"
								
				WinExec(_cCmd)
				MemoWrite("C:\TEMP\Winexec102EST.txt", _cCmd)
				Sleep(2000)	
								
			EndIf
		Next nI		
	EndIf		
	
	RestArea(aArea)
Return	


/*/{Protheus.doc} fBuscaPeds
Função auxiliar que retorna os númetos dos pedidos de venda do NF.
@type function
@author Bruno Silva
@since 22/11/2016
@version 1.0
@param _cNf, ${param_type}, Numero da NF Saída
@param _cSerie, ${param_type}, Serie da NF Saída
@return ${return}, Pedidos
@example
(examples)
@see (links_or_references)
/*/
Static Function fBuscaPeds(_cNf,_cSerie)

	Local cPedidos := ""
	Local cQry
	Local aRet := {}	
	Local nX
	
	cQry := " SELECT DISTINCT(D2_PEDIDO) AS D2_PEDIDO "
	cQry += " FROM "+ RetSQLName("SD2") +" SD2 "
	cQry += " WHERE D_E_L_E_T_ = '' "
	cQry += " AND D2_FILIAL = '"+ xFilial("SD2") +"' "
	cQry += " AND D2_DOC = '"+ _cNf +"' "
	cQry += " AND D2_SERIE = '"+ _cSerie +"' "
	cQry += " ORDER BY D2_PEDIDO "
	
	aRet := U_Qry2Array(cQry)
	
	For nX := 1 To Len(aRet)
		cPedidos += Alltrim(aRet[nX,1]) + '/'
	Next nX
	
	If SubStr(cPedidos,Len(cPedidos),1) == '/'
		cPedidos := SubStr(cPedidos,1,Len(cPedidos)-1)
	EndIf

Return cPedidos

/*/{Protheus.doc} ValidPerg
Funcao que faz a manutenção das perguntas no arquivo SX1.
@type function
@author totvs.servico
@since 22/11/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Nota Fiscal " , "" , "",  "mv_ch1", "C", Len(SF2->F2_DOC)        ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SF22"    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Serie "       , "" , "",  "mv_ch2", "C", Len(SF2->F2_SERIE)      ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})		
	AADD (_aRegs, {cPerg, "03"  , "Volumes "     , "" , "",  "mv_ch3", "N", 4                       ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})	
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Selecione o número da NF de Saida.      ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Selecione a série da NF de Saida.       ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Informe a quantidade de volumes.        ", "                                        ", "                                        "}})	

	SX1->(DbSetOrder(1))
	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next
	
Return



