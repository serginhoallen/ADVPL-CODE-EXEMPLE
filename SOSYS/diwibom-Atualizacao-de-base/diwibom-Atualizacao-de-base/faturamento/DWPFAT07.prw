#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SHELL.CH"

#DEFINE  ENTER CHR(13)+CHR(10) 

//Programa para realização de exportação de notas para SERD.
User Function DWPFAT07()
	
	Local cQuery 		:= ""
	Local aRet   		:= {}
	Local nCount		:= 0
	Local aFiles		:= {}
	Local _lSerd		:= .F.
	Local _cMoti		:= ""
	Private cLocExp     := "\exp_xml\"
	Private cArqName    := ""
	Private aRelat   	:= {}
	Private cPerg		:= PADR("DWPFAT07",LEN(SX1->X1_GRUPO))
	cAliasTMP := GetNextAlias()
	_validPerg()
	
	If Pergunte(cPerg,.T.)
	
		cQuery := " SELECT DISTINCT D2_CLIENTE, D2_LOJA, A1_NOME, A1_CGC, A1_GRPVEN, F2_VEND1, D2_DOC, D2_SERIE, D2_EMISSAO, F2_CTRBONI, F2_DESPROM, BM_SERD " + ENTER
		cQuery += " FROM " + RetSQLTab("SD2") + ENTER
		cQuery += " LEFT JOIN " + RetSQLTab("SF2") + " ON F2_FILIAL = D2_FILIAL " + ENTER
		cQuery += "									  AND F2_DOC = D2_DOC " + ENTER					
		cQuery += " LEFT JOIN " + RetSQLTab("SA1") + " ON A1_COD = D2_CLIENTE " + ENTER
		cQuery += "									  AND A1_LOJA = D2_LOJA " + ENTER
		cQuery += " LEFT JOIN " + RetSQLTab("SBM") + " ON BM_GRUPO = D2_GRUPO " + ENTER 
		cQuery += " WHERE SD2.D_E_L_E_T_ = '' AND SF2.D_E_L_E_T_ = '' " + ENTER
		cQuery += "   AND SA1.D_E_L_E_T_ = '' AND SBM.D_E_L_E_T_ = '' " + ENTER
		//20200227 - Agora vai ser tratado no while
		//cQuery += "   AND ((F2_CTRBONI <> '' OR F2_DESPROM = 'S') OR (BM_SERD = 'S' AND A1_GRPVEN <> '')) " + ENTER
		cQuery += "   AND BM_SERD = 'S'  " + ENTER
		cQuery += "   AND D2_DOC BETWEEN '"+mv_par01+"' and '"+mv_par02+"' " + ENTER
		cQuery += "   AND D2_SERIE BETWEEN '"+mv_par03+"'  and '"+mv_par04+"' " + ENTER
		cQuery += "   AND D2_EMISSAO BETWEEN '"+DTOS(mv_par05)+"' and '"+DTOS(mv_par06)+"' " + ENTER
		If !Empty(mv_par08) .OR. !Empty(mv_par09) 
			cQuery += "   AND A1_GRPVEN BETWEEN '"+mv_par08+"' and '"+mv_par09+"' " + ENTER
		EndIf
		cQuery += " ORDER BY D2_EMISSAO, D2_DOC "
		
		TCQuery cQuery New Alias nQryCount
     
		ProcRegua(RecCount())

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.F.)
		DbSelectArea(cAliasTMP)
		
		Do While !(cAliasTMP)->(Eof())
		
			//20200305 - Desativado para buscar todas notas
			/*If alltrim((cAliasTMP)->F2_CTRBONI) = ''
				
				cTmpAlias := GetNextAlias()
				
				_sQuery := " SELECT F2_DOC "
				_sQuery += "   FROM "+RetSqlName("SF2")+" SF2"
				_sQuery += "   WHERE SF2.F2_FILIAL     = '"+xfilial("SF2")+"' "
				_sQuery += "    AND SF2.D_E_L_E_T_ = '' "				
				_sQuery += "    AND SF2.F2_EMISSAO = '" + (cAliasTMP)->D2_EMISSAO + "'"
				_sQuery += "    AND SF2.F2_CLIENTE = '" + (cAliasTMP)->D2_CLIENTE + "'"
				_sQuery += "    AND SF2.F2_LOJA = '" + (cAliasTMP)->D2_LOJA + "'"
				_sQuery += "    AND SF2.F2_CTRBONI <> '' "
			
				DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias, .F., .T.)				
				DbSelectArea(cTmpAlias)
				DBGOTOP()
				
				If (cTmpAlias)->(Eof())
					(cTmpAlias)->(DbCloseArea())
					(cAliasTMP)->(DbSkip())
					Loop
				Else
					(cTmpAlias)->(DbCloseArea())	
				EndIf				
				
			Endif

			DbSelectArea(cAliasTMP)*/ 
			
			_lSerd	:= .F.
			_cMoti	:= ""
			IncProc("Restricoes Venda Produto X Cliente... " + (cAliasTMP)->D2_DOC)
			If !Empty((cAliasTMP)->F2_CTRBONI) 
			   	//Pesquisa vencimento da bonificação
				DbSelectArea("SZR")
			  	DbSetOrder(2)
				If DbSeek(xFilial("SZR")+(cAliasTMP)->D2_CLIENTE+(cAliasTMP)->D2_LOJA+(cAliasTMP)->F2_CTRBONI)
					If SZR->ZR_PARTDT < 100 //exceção, se a bonificação for 100% da Diwibom, não manda
						_lSerd	:= .T.
						_cMoti	:= SZR->ZR_MOTIVO   
					Endif 
				Endif		                      
			Elseif (cAliasTMP)->F2_DESPROM == 'S'
				_lSerd	:= .T.					
			Endif
			
			If !Empty((cAliasTMP)->BM_SERD) .and. (cAliasTMP)->BM_SERD == 'S'
				_lSerd	:= .T.
			EndIf
			
			If _lSerd 
			
				aRet := U_ExportAss(xFilial("SD2") , (cAliasTMP)->D2_SERIE , (cAliasTMP)->D2_DOC , (cAliasTMP)->D2_CLIENTE , (cAliasTMP)->D2_LOJA, (cAliasTMP)->A1_CGC, (cAliasTMP)->D2_EMISSAO)
				
				aRegNt := {STOD((cAliasTMP)->D2_EMISSAO), ;
							(cAliasTMP)->D2_SERIE, ;
							(cAliasTMP)->D2_DOC, ;
							(cAliasTMP)->D2_CLIENTE, ;
							(cAliasTMP)->D2_LOJA, ;
							(cAliasTMP)->A1_NOME,;
							(cAliasTMP)->A1_GRPVEN,;
							(cAliasTMP)->F2_VEND1,;
							(cAliasTMP)->F2_CTRBONI,;
							_cMoti} 
					
				If Len(aRet) > 0 .and. !Empty(aRet[2]) //Encontrou
					aADD(aRegNt, "Sim")
					//cia pasta temporária para gravar
					MakeDir(cLocExp)
					cArqName := aRet[2]
					_nHdl = fCreate(cLocExp+cArqName, 0)
					fWrite(_nHdl, aRet[1])
					fClose(_nHdl)
					aADD(aRegNt, cArqName)
					nCount++				
				Else
					aADD(aRegNt, "Nao")
					MsgAlert("Problemas ao recuperar xml da nota "+(cAliasTMP)->D2_DOC, "Xml")
				Endif
	
				//registra numero da nota no array de controle
				If aRegNt[11] == "Sim"
					aadd(aRelat , aRegNt)		
					aadd(aFiles , "\exp_xml\"+aRegNt[12])
				EndIf 	
			EndIf
			(cAliasTMP)->(DbSkip())
		EndDo
		
		Processa({|| GeraCSV()},"Gerando planilha...", "Gerando planilha...",.F.)

		nret := FZip("\exp_xml\serd" + DToS(DDatabase) + ".zip",aFiles,"\exp_xml\")
		if nret ==0			
			cNFs := ""
			
			For i := 1 to Len(aRelat)
				 cNFs += aRelat[i,3]		 
				 If i < Len(aRelat)
				 	cNFs += ", "
				 EndIf
			Next i
			
			If mv_par10== 2 .OR. mv_par10 == 1
				If !Empty(mv_par07)
					U_TSendMail(mv_par07,""   , "Xml Nf-e Serd", "Segue em anexo XML referente as NFes " + cNfs ,/*Porta*/ , "\exp_xml\serd" + DToS(DDatabase) + ".zip")
					U_TSendMail(mv_par07,""   , "Planilha Nf-e Serd", "Segue em anexo planilha referente as NFes exportadas ",/*Porta*/ , "\exp_xml\serd" + DToS(DDatabase) + ".csv")
				Else
					MsgAlert("E-mail de destino não informado", "E-mail")
				Endif	
			Endif
			
			if mv_par10== 3 .OR. mv_par10 == 1
				if  !Empty(mv_par11)
					//Winexec("cmd /c copy " + nCaminho+ cLocExp+cArqName + " " + alltrim(mv_par11))
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + ".zip",alltrim(mv_par11), .F.)
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + "_1.csv",alltrim(mv_par11), .F.)
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + "_2.csv",alltrim(mv_par11), .F.)
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + "_3.csv",alltrim(mv_par11), .F.)
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + "_4.csv",alltrim(mv_par11), .F.)
					CPYS2T("\exp_xml\serd" + DToS(DDatabase) + "_5.csv",alltrim(mv_par11), .F.)
				else
					MsgAlert("Caminho para salvar arquivo não definido nos parâmetros", "Caminho")
				endif
			endif
		Else
			MsgAlert("Falha na geração dos arquivos","Aviso!")
		EndIf
		(cAliasTMP)->(DbCloseArea())
	Endif
Return

Static Function GeraCSV()

	Local _cStr			:= ""
	Local _cStr2			:= ""
	Local _cStr3			:= ""
	Local _cStr4			:= ""
	Local _cStr5			:= ""
	
	_cStr := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	_cStr2 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	_cStr3 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	_cStr4 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	_cStr5 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	
	//_cStr2 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	
	//_cStr3 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	
	//_cStr4 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	
	//_cStr5 := 'Cód. Cliente; Razão Social; Grupo Cli; Vendedor; Nota Fiscal; Data Emissão; Cód. Prod; Descrição; Bonificação; Motivo' + ENTER
	
	ProcRegua(Len(aRelat))
	
	For i := 1 to Len(aRelat)	
		Incproc("Gerando planilha...")
		DbSelectArea("SD2")
		DbSetOrder(3)
		DbSeek(xFilial("SD2") + aRelat[i,3] + aRelat[i,2] + aRelat[i,4] + aRelat[i,5])
		Do While !SD2->(Eof()) .AND. SD2->D2_DOC == aRelat[i,3] .AND. SD2->D2_SERIE == aRelat[i,2]
		
			If len(_cStr) <= 1400000
				_cStr += aRelat[i,4] + ";"
				_cStr += aRelat[i,6] + ";"
				_cStr += aRelat[i,7] + ";"
				_cStr += aRelat[i,8] + ";"
				_cStr += aRelat[i,3] + ";"
				_cStr += DToS(aRelat[i,1]) + ";" 
				_cStr += SD2->D2_COD + ";"
				_cStr += SD2->D2_DESCRI + ";"
				_cStr += aRelat[i,9] + ";" 
				_cStr += aRelat[i,10] + ";" + ENTER
			elseIf len(_cStr2) <= 1400000
				_cStr2 += aRelat[i,4] + ";"
				_cStr2 += aRelat[i,6] + ";"
				_cStr2 += aRelat[i,7] + ";"
				_cStr2 += aRelat[i,8] + ";"
				_cStr2 += aRelat[i,3] + ";"
				_cStr2 += DToS(aRelat[i,1]) + ";" 
				_cStr2 += SD2->D2_COD + ";"
				_cStr2 += SD2->D2_DESCRI + ";"
				_cStr2 += aRelat[i,9] + ";" 
				_cStr2 += aRelat[i,10] + ";" + ENTER					
			elseIf len(_cStr3) <= 1400000
				_cStr3 += aRelat[i,4] + ";"
				_cStr3 += aRelat[i,6] + ";"
				_cStr3 += aRelat[i,7] + ";"
				_cStr3 += aRelat[i,8] + ";"
				_cStr3 += aRelat[i,3] + ";"
				_cStr3 += DToS(aRelat[i,1]) + ";" 
				_cStr3 += SD2->D2_COD + ";"
				_cStr3 += SD2->D2_DESCRI + ";"
				_cStr3 += aRelat[i,9] + ";" 
				_cStr3 += aRelat[i,10] + ";" + ENTER					
			elseIf len(_cStr4) <= 1400000
				_cStr4 += aRelat[i,4] + ";"
				_cStr4 += aRelat[i,6] + ";"
				_cStr4 += aRelat[i,7] + ";"
				_cStr4 += aRelat[i,8] + ";"
				_cStr4 += aRelat[i,3] + ";"
				_cStr4 += DToS(aRelat[i,1]) + ";" 
				_cStr4 += SD2->D2_COD + ";"
				_cStr4 += SD2->D2_DESCRI + ";"
				_cStr4 += aRelat[i,9] + ";" 
				_cStr4 += aRelat[i,10] + ";" + ENTER					
			else
				_cStr5 += aRelat[i,4] + ";"
				_cStr5 += aRelat[i,6] + ";"
				_cStr5 += aRelat[i,7] + ";"
				_cStr5 += aRelat[i,8] + ";"
				_cStr5 += aRelat[i,3] + ";"
				_cStr5 += DToS(aRelat[i,1]) + ";" 
				_cStr5 += SD2->D2_COD + ";"
				_cStr5 += SD2->D2_DESCRI + ";"
				_cStr5 += aRelat[i,9] + ";" 
				_cStr5 += aRelat[i,10] + ";" + ENTER					
			Endif
			SD2->(DbSkip())
		EndDo
	Next i
	
	MemoWrite("\exp_xml\serd" + DToS(DDatabase) + "_1.csv", _cStr)
	
	If len(_cStr2) > 150
	  MemoWrite("\exp_xml\serd" + DToS(DDatabase) + "_2.csv", _cStr2)
	Endif
	If len(_cStr3) > 150	
	  MemoWrite("\exp_xml\serd" + DToS(DDatabase) + "_3.csv", _cStr3)
	Endif
	If len(_cStr4) > 150
	  MemoWrite("\exp_xml\serd" + DToS(DDatabase) + "_4.csv", _cStr4)
	Endif
	If len(_cStr5) > 150	
	  MemoWrite("\exp_xml\serd" + DToS(DDatabase) + "_5.csv", _cStr5)
	Endif
	
Return

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Nota de             ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate            ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Serie de            ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Serie ate           ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {05, "Emissao de          ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {06, "Emissao ate         ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {07, "E-mail a enviar     ?", "C", 30, 0,  "",   "   ", {},                           ""})
	//aadd (_aRegsPerg, {08, "Apenas TTS?         ?", "C", 30, 0,  "",   "   ", {"Sim", "Nao"},                           ""})
	aadd (_aRegsPerg, {08, "Grupo Cliente de    ?", "C", 06, 0,  "",   "ACY", {},                           ""})
	aadd (_aRegsPerg, {09, "Grupo Cliente Ate   ?", "C", 06, 0,  "",   "ACY", {},                           ""})
	//aadd (_aRegsPerg, {11, "Cod Tabela TTS      ?", "C", 03, 0,  "",   "DA0", {},                           ""})
	aadd (_aRegsPerg, {10, "Opções de envio     :", "C", 30, 0,  "",   "   ", {"Email + Salvar", "Email", "Salvar"},                           ""})
	aadd (_aRegsPerg, {11, "Caminho para salvar :", "C", 30, 0,  "",   "DIR", {},                           ""})
	U_ValPerg (cPerg, _aRegsPerg)
Return