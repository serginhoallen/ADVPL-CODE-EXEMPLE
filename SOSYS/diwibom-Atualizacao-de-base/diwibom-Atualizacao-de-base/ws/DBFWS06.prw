#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "MNTR780.ch"

WSRESTFUL os_historico DESCRIPTION "Classe para Historico das O.S."

WSDATA count AS INTEGER
WSDATA startIndex AS INTEGER


WSMETHOD GET DESCRIPTION "Historico O.S." WSSYNTAX "/os_historico || /os_historico/{id}"
WSMETHOD POST DESCRIPTION "Inclusão/alteração de O.S. " WSSYNTAX "/os_historico/{id}"


END WSRESTFUL

WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE os_historico

	Private dtrealini,dtrealfim,dtprelini,dtprelfim
	Private hrealini,hrealfim,hrprlini,hrprlfim
	Private aInsumos := {}

	::SetContentType("application/json")

	If LEN( ::aURLParms ) > 0

		conout("::aURLParms[1] " + ::aURLParms[1] )
		if ::aURLParms[1] $ "os" // parametro OS

			cCodBem := ""
			DbSelectArea("STJ")
			If DbSeek(xFilial("STJ")+CVALTOCHAR(::aURLParms[2]))
				cCodBem := STJ->TJ_CODBEM
			EndIf
			Conout("Busca por os")
			/*
			SELECT TJ_FILIAL, TJ_ORDEM, TJ_PLANO, T4_NOME,
				   UPPER(CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), TJ_OBSERVA))) AS TJ_OBSERVA, 
			       CASE WHEN TJ_TERCEIR = '1' THEN 'NÃO' ELSE 'SIM' END TJ_TERCEIR, 
			       SUBSTRING(TJ_DTORIGI, 1,4) + '-' + SUBSTRING(TJ_DTORIGI, 5,2) + '-' + SUBSTRING(TJ_DTORIGI, 7,2) TJ_DTORIGI, 
			       SUBSTRING(TJ_DTMPINI, 1,4) + '-' + SUBSTRING(TJ_DTMPINI, 5,2) + '-' + SUBSTRING(TJ_DTMPINI, 7,2) TJ_DTMPINI, 
			       SUBSTRING(TJ_DTMPFIM, 1,4) + '-' + SUBSTRING(TJ_DTMPFIM, 5,2) + '-' + SUBSTRING(TJ_DTMPFIM, 7,2) TJ_DTMPFIM,
			       TJ_HOMPINI, TJ_HOMPFIM
			FROM STJ010 STJ
			LEFT JOIN ST4010 ST4
			   ON T4_SERVICO = TJ_SERVICO           
			WHERE STJ.D_E_L_E_T_ = '' AND ST4.D_E_L_E_T_ = ''
			  AND TJ_CODBEM = '650453'
			ORDER BY TJ_ORDEM	*/
			//BUSCA POR DATA
			cTmpAlias := GetNextAlias()
			sQry := ""
			sQry += " SELECT TJ_FILIAL, TJ_ORDEM, TJ_PLANO, T4_NOME, "
			sQry += "	     UPPER(CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), TJ_OBSERVA))) AS TJ_OBSERVA, "
			sQry += "        CASE WHEN TJ_TERCEIR = '1' THEN 'NAO' ELSE 'SIM' END TJ_TERCEIR, "
			sQry += "        SUBSTRING(TJ_DTORIGI, 1,4) + '-' + SUBSTRING(TJ_DTORIGI, 5,2) + '-' + SUBSTRING(TJ_DTORIGI, 7,2) TJ_DTORIGI, " 
			sQry += "        SUBSTRING(TJ_DTMPINI, 1,4) + '-' + SUBSTRING(TJ_DTMPINI, 5,2) + '-' + SUBSTRING(TJ_DTMPINI, 7,2) TJ_DTMPINI, "
			sQry += "        SUBSTRING(TJ_DTMPFIM, 1,4) + '-' + SUBSTRING(TJ_DTMPFIM, 5,2) + '-' + SUBSTRING(TJ_DTMPFIM, 7,2) TJ_DTMPFIM, "
			sQry += "        TJ_HOMPINI, TJ_HOMPFIM "
			sQry += " FROM " + RetSQLTab("STJ")
			sQry += " LEFT JOIN " + RetSQLTab("ST4")
			sQry += "   ON T4_SERVICO = TJ_SERVICO "  
			sQry += " WHERE STJ.D_E_L_E_T_ = '' AND ST4.D_E_L_E_T_ = '' "
			sQry += "   AND TJ_CODBEM = '"+ cCodBem +"'"
			sQry += " ORDER BY TJ_ORDEM "

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cTmpAlias,.F.,.T.)


			Count to _nRec
			(cTmpAlias)->(dbgoTop())

			//conout(_nRec)
			//conout(sQry)
			If _nRec > 0

				DEFAULT ::startIndex := 1

				//conout(::startIndex)
				::SetResponse('[')
				i:=1
				Do While !(cTmpAlias)->(EOF())


					If i > ::startIndex
						::SetResponse(',')
					EndIf

					sJson := MontaJson() //usa alias e monta retorno em Json

					::SetResponse( sJson )

					(cTmpAlias)->(DbSkip())
					i++
				Enddo
				::SetResponse(']')
			Else
				::SetResponse('{"cod_erro":111, "desc_erro":"NAO ENCONTRADO HISTORICO PARA O BEM"}')
			Endif
		Endif

	ELSE
		::SetResponse('{"cod_erro":110, "desc_erro":"BEM NAO INFORMADO PARA BUSCA DO HISTORICO"}')
	ENDIF

Return .T.

Static Function MontaJson()

	Local sJson   :=''
	Local mObs    := (cTmpAlias)->TJ_OBSERVA
	Local cDataC  := (cTmpAlias)->TJ_DTORIGI
	Local cDataI  := (cTmpAlias)->TJ_DTMPINI
	LOcal cDataF  := (cTmpAlias)->TJ_DTMPFIM

	mObs := STRTRAN(mObs,chr(13)+chr(10),' ') // definido com Paulo que seriam removidos os "ENTER"
	mObs := STRTRAN(mObs,'"',"'") //20180201 - Aspas duplas estava dando problema no JSON

	//Conout("OBS Depois: "+mObs)

	mObs := FwCutOff(mObs,.T.)

	sJson 	+='{'
	sJson 	+='"filial": "'+ALLTRIM((cTmpAlias)->TJ_FILIAL ) +'",' 	
	sJson 	+='"os_id": "'+ALLTRIM( (cTmpAlias)->TJ_ORDEM ) +'",' 	
	sJson 	+='"data": "'+ cDataC +'",'								
	sJson 	+='"plano": "'+ALLTRIM((cTmpAlias)->TJ_PLANO ) +'",'        
	sJson 	+='"servico": "'+ALLTRIM( (cTmpAlias)->T4_NOME ) +'",'      
	sJson 	+='"dtinicio": "'+ cDataI +'",'          				
	sJson 	+='"hrinicio": "'+ALLTRIM( (cTmpAlias)->TJ_HOMPINI ) +'",'  
	sJson 	+='"dtfim": "'+ cDataF  +'",'		            		
	sJson 	+='"hrfim": "'+ALLTRIM( (cTmpAlias)->TJ_HOMPINI ) +'",'     
	sJson 	+='"terceiro": "'+Alltrim((cTmpAlias)->TJ_TERCEIR) +'",'    
	sJson 	+='"obs": "'+Alltrim(mObs) +'"'                 			
	sJson	+= BuscaTarefa()
	sJson 	+='}'
	
	If AT(',}', sJson) > 0
		sJson := StrTran(sJson,',}','}')
	EndIf
	
Return sJson

Static Function BuscaTarefa()
	Local cTarefa := ""
	Local cT5Sequen	:= Space(TAMSX3("T5_SEQUENC")[1])

	aTarefa := {}
	ZERADATA()
	dbSelectArea("STL")
	dbSetOrder(01)
	If DbSeek(xFilial("STL")+(cTmpAlias)->TJ_ORDEM+(cTmpAlias)->TJ_PLANO)
		While !Eof() .And. xFilial("STL") == stl->tl_filial .And.;
		stl->tl_ordem == (cTmpAlias)->TJ_ORDEM .And.;
		stl->tl_plano == (cTmpAlias)->TJ_PLANO

			NGDBAREAORDE("STJ",01)
			If DbSeek(xFilial("STJ") + STL->TL_ORDEM + STL->TL_PLANO)
				NGDBAREAORDE("ST5",01)
				If DbSeek(xFilial("ST5")+STJ->TJ_CODBEM+STJ->TJ_SERVICO+STJ->TJ_SEQRELA+STL->TL_TAREFA)
					cT5Sequen := cValToChar(STRZERO(T5_SEQUENC,TAMSX3("T5_SEQUENC")[1]))
				EndIf
			EndIf

			nPos := aScan(aTarefa, {|x| x[1] == STL->TL_TAREFA})
			If nPos > 0
				aTarefa[nPos][2]	:= dtrealini
				aTarefa[nPos][3]	:= dtrealfim
				aTarefa[nPos][4]	:= hrealini
				aTarefa[nPos][5]	:= hrealfim
				aTarefa[nPos][6]	:= dtprelini
				aTarefa[nPos][7]	:= dtprelfim
				aTarefa[nPos][8]	:= hrprlini
				aTarefa[nPos][9]	:= hrprlfim
				aTarefa[nPos][12] := cT5Sequen
			Else
				AAdd(aTarefa,{STL->TL_TAREFA,dtrealini,dtrealfim,hrealini,hrealfim,;
				dtprelini,dtprelfim,hrprlini,hrprlfim,{0,0,0} ,{0,0,0}, cT5Sequen})
			EndIf

			dbSelectArea("STL")
			dbSkip()
		End While
	EndIf

	If len(aTarefa) > 0
		For x := 1 To Len(aTarefa)
			cTarefa += ',"tarefa": "' + AllTrim(aTarefa[x][1]) + " - " + MNTR780IT(stj->tj_plano,;
			stj->tj_codbem+stj->tj_servico+stj->tj_seqrela,;
			aTarefa[x,1]) + '"'
	
			dbSelectArea("STL")
			dbSetOrder(01)
			If DbSeek(xFilial("STL")+(cTmpAlias)->TJ_ORDEM+(cTmpAlias)->TJ_PLANO+aTarefa[x][1])
				cTarefa += ',"insumo":[' //20181206
				Do While !Eof() .And. xFilial("STL") == stl->tl_filial .And.;
				stl->tl_ordem  == (cTmpAlias)->TJ_ORDEM  .And.;
				stl->tl_plano  == (cTmpAlias)->TJ_PLANO  .And.;
				aTarefa[x][1]  == stl->tl_tarefa
	
					ntarefa  := stl->tl_tarefa
					ntiporeg := stl->tl_tiporeg
	
					vNomeI := NGNOMINSUM(stl->tl_tiporeg,stl->tl_codigo,28)
					//cTarefa += ',"insumo": "' + SubStr(vNomeI[1,1],1,4) + " " + AllTrim(STL->TL_CODIGO) + " " + AllTrim(vNomeI[1,2]) + '",'
	
					dbSelectArea("STL")
					nproduto := stl->tl_codigo
					While !Eof() .And. xFilial("STL") == stl->tl_filial .And.;
					stl->tl_ordem == (cTmpAlias)->TJ_ORDEM   .And.;
					stl->tl_plano == (cTmpAlias)->TJ_PLANO   .And.;
					ntarefa       == stl->tl_tarefa  .And.;
					ntiporeg      == stl->tl_tiporeg .And.;
					nproduto      == stl->tl_codigo
						
						//20181206
						//cTarefa += '{"nome":"' + SubStr(vNomeI[1,1],1,4) + " " + AllTrim(STL->TL_CODIGO) + " " + AllTrim(vNomeI[1,2]) + '",'
						If ntiporeg == "M" //se for mão de obra leva o nome do técnico e o produto em branco
							cTarefa += '{"produto":"",'
							cTarefa += '"tecnico":"' + SubStr(vNomeI[1,1],1,4) + " " + AllTrim(STL->TL_CODIGO) + " " + AllTrim(vNomeI[1,2]) + '",'							
						Else //caso contrário leva o produto e o técnico em branco
							cTarefa += '{"produto":"' + SubStr(vNomeI[1,1],1,4) + " " + AllTrim(STL->TL_CODIGO) + " " + AllTrim(vNomeI[1,2]) + '",'
							cTarefa += '"tecnico":"",'
						EndIf
						
						vVETHORAS := NGTQUATINS(STL->TL_CODIGO,STL->TL_TIPOREG,STL->TL_USACALE,;
						STL->TL_QUANTID,STL->TL_TIPOHOR,STL->TL_DTINICI,;
						STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE)
						nHorasDec := vVETHORAS[1]
						nQTDHORAS := vVETHORAS[2]
	
						cTarefa += '"sequencia": "' + stl->tl_seqrela + '",'
						cTarefa += '"qtd. rec.": "' + CValtoChar(stl->tl_quanrec) + '",'
						cTarefa += '"quan": "' + CValtoChar(nQTDHORAS) + '",' 
						cTarefa += '"un": "' + AllTrim(stl->tl_unidade) + '",' 
						cTarefa += '"dest": "' + stl->tl_destino + '",'
						cTarefa += '"exec": "' 
	
						//cTemGar := Space(1)
						//cTemGar := If(STL->TL_GARANTI = "S",'*',cTemGar)
	
						//cTarefa += cTemGar + '",'
	
						cTipI	:= If(Alltrim(stl->tl_seqrela) = "0","P","R")
	
						cTarefa += cTipI + '",'
	
						ddtini	:= DToS(STL->TL_DTINICI)
						ddtini	:= SUBSTR(ddtini, 1,4) + '-' + SUBSTR(ddtini, 5,2) + '-' + SUBSTR(ddtini, 7,2)
						ddtfim	:= DToS(STL->TL_DTFIM)
						ddtfim	:= SUBSTR(ddtfim, 1,4) + '-' + SUBSTR(ddtfim, 5,2) + '-' + SUBSTR(ddtfim, 7,2)
	
						cTarefa += '"dtini": "' + ddtini + '",'          				
						cTarefa += '"hrini": "' + stl->tl_hoinici + '",'  
						cTarefa += '"dtfim": "' + ddtfim  + '",'		            		
						cTarefa += '"hrfim": "' + stl->tl_hofim + '",'     		
	/*
						If stl->tl_tiporeg <> "P"
							cTarefa += '"tempo": "' + stl->tl_hofim + '",'     
							vDHM := fQuantDHM(nHorasDec)
							cTarefa += CValtoChar(vDHM[1]) + ":" 
							cTarefa += CValtoChar(If(Empty(vDHM[2]),"00",If(vDHM[2] < 10,Strzero(vDHM[2],2),vDHM[2]))) + ":"
							cTarefa += CValtoChar(If(Empty(vDHM[3]),"00",If(vDHM[3] < 10,Strzero(vDHM[3],2),vDHM[3]))) + ":"
						EndIf
	*/					
						//IMPRIME OBSERVACAO DO INSUMO
						obstarefa := STL->TL_OBSERVA	
						obstarefa := STRTRAN(obstarefa,chr(13)+chr(10),' ') // definido com Paulo que seriam removidos os "ENTER"	
						obstarefa := STRTRAN(obstarefa,'"',"'") //20180201 - Aspas duplas estava dando problema no JSON
						obstarefa := FwCutOff(obstarefa,.T.)	
				
						//cTarefa += '"obs_tarefa": "' + (obstarefa) + '",'
						cTarefa += '"obs_tarefa": "' + (obstarefa) + '"'
						cTarefa += '}]'
						
						If AT('}]{"produto"', cTarefa) > 0
							cTarefa := StrTran(cTarefa,'}]{"produto"','},{"produto"')
						EndIf
						
						dbSelectArea("STL")
						dbSkip()
					End
	
				EndDo
			EndIf
		Next x
	Else
		cTarefa += ',"tarefa": "",'
		//cTarefa += '"insumo": "",'
		cTarefa += '"insumo":['
		cTarefa += '{"produto": "","tecnico":"",'
		cTarefa += '"sequencia": "",'
		cTarefa += '"qtd. rec.": "",'
		cTarefa += '"quan": "",' 
		cTarefa += '"un": "",' 
		cTarefa += '"dest": "",'
		cTarefa += '"exec": "",' 
		cTarefa += '"dtini": "",'          				
		cTarefa += '"hrini": "",'  
		cTarefa += '"dtfim": "",'		            		
		cTarefa += '"hrfim": "",' 
		//cTarefa += '"obs_tarefa": "",'		
		cTarefa += '"obs_tarefa": ""}],'
	EndIf
	
	If AT(',,', cTarefa) > 0
		cTarefa := StrTran(cTarefa,',,',',')
	EndIf
	
Return cTarefa

Static Function ZERADATA()
	Store CtoD("  /  /    ") To dtrealini,dtrealfim,dtprelini,dtprelfim
	Store Space(5)           To hrealini,hrealfim,hrprlini,hrprlfim
	aInsumos := {}
Return .T.

Static Function MNTR780IT(vCplano,vPreCh,cVTar)
	If Trim(cVTar) == "0"
		cNOMTAR := STR0041
	Else
		If lUSATAR
			lCORRET := If(Val(vCplano) = 0,.t.,.f.)
			cNOMTAR := NGNOMETAR(vPreCh,cVTar)
		Else
			cNOMTAR := NGSEEK("ST5",vPreCh+cVTar,1,"T5_DESCRIC")
		EndIf
	Endif
Return cNOMTAR

Static Function fQuantDHM(nQtdade)
	Local nHORT, nDIAF, nRESD, nHORF, nMINF

	nHORT := nQtdade * 60
	nDIAF := Int(nHORT/1440)
	nRESD := nHORT - (nDIAF * 1440)
	nHORF := Int(nRESD/60)
	nMINF := Round(nRESD - (nHORF * 60),0)

Return {nDIAF,nHORF,nMINF}