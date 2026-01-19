#include "rwmake.ch"     
#include "topconn.ch"

User Function fFecBh()

Local nOpca 		:= 0
Local aRegs			:= {}
Local cPerg 		:= Substr("2364ECBH"+Space(10),1,10) 
Local aSays			:= {}
Local aButtons		:= {}
Private aSld__		:= {}
Private aQtdP_		:= {}
Private aQtdD_		:= {}
Private cFilz 	 	:= ""
Private cCompz 	 	:= ""
Private lAbortPrint := .F.
Private cFilSRA   	:= ""
Private cCompPg  	:= ""
Private dDtaIni_ 	:= ""
Private dDtaFim_ 	:= ""
Private lSeg__	 	:= .T.
Private cCompFec_   := AllTrim(GetMv("MV_XFECBH"))

cCadastro := OemToAnsi("Fechamento - Banco de Horas Konecta") 

Aadd(aRegs,{cPerg,"01","Filial :","","","mv_che","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Competencia :","","","mv_che","C",006,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Fechamento - Banco de Horas Konecta" ) )  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		
		cFilz 	 := AllTrim(mv_par01)
		cCompz 	 := AllTrim(mv_par02)

		//If Empty(cFilz) .or. Empty(cCompz)
		If Empty(cCompz)
			Alert("Parametros invalidos !")
			Return
		EndIf

		If Val(Substr(cCompz,1,2)) = 01 .And. Val(Substr(cCompFec_,1,2)) <> 12
			Alert("Competencia ja fechada !")
			Return

		ElseIf Val(Substr(cCompz,1,2)) <= Val(Substr(cCompFec_,1,2)) .And. Val(Substr(cCompFec_,1,2)) <> 12
			Alert("Competencia ja fechada !")
			Return

		EndIf

		//Carregando periodos de fechamento
		fVfPBh() 

		//Carregando Saldos da Competencia Anterior
		If Substr(cCompz,1,2) <> "01" 
			fVrfSZH()
		Endif

		If !lSeg__
			Alert("Perido de fechamento nao cadastrado !")
			Return
		EndIf


		MsAguarde({|lEnd| fGerY__(@lEnd)},"Fechamento !","Executando o fechamento...",.T.)

		If Len(aSld__) > 0 
			MsAguarde({|lEnd| gvRgSZI(@lEnd)},"Gravando Registros !","Executando o fechamento...",.T.)

			MsAguarde({|lEnd| fGrSZh(@lEnd)},"Executando !","Atualizando Saldos...",.T.)

			//Atualizando parametro de fechamento de competencia
			PutMv( "MV_XFECBH", cCompz ) 
		Else
			Aviso("Concluido","Lancamentos do BH1 nao localizados !",{"OK"}) 
		EndIf

		Aviso("Concluido","Rotina concluida !",{"OK"}) 
Endif



Return Nil

Static Function fGerY__(lEnd)

Local cUpd__	 := ""

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI "  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = '' "
cQuery_ += " AND SPI.PI_TIPBX = '' "

//cQuery_ += " AND SRA.RA_FILIAL = '06' "
//cQuery_ += " AND SRA.RA_MAT IN ('032972') "

cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaFim_ + "' " 
If !EMPTY( cFilz )
	cQuery_ += " AND SPI.PI_FILIAL = '" + cFilz + "' "
EndIf
cQuery_ += " AND SRA.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SPI.D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY SPI.PI_FILIAL, SPI.PI_MAT, SPI.PI_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 
		aADd(aSld__,{ARQTRB->RA_FILIAL,ARQTRB->RA_MAT, ARQTRB->PI_DATA, ARQTRB->PI_PD, ARQTRB->PI_CC, fConvHr( ARQTRB->PI_QUANT,'D'), fConvHr( ARQTRB->PI_QUANTV,'D') })			
ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

//DANDO BAIXA NO SPI DOS REGISTROS MOVIDOS PARA A SZI
If Len(aSld__) > 0 
	cUpd__	 := ""
	cUpd__	 := "UPDATE " + RETSQLNAME("SPI") 
	cUpd__	 += " SET PI_TIPBX = 'S' "
	cUpd__	 += " ,PI_STATUS = 'B' "
	cUpd__	 += " ,PI_DTBAIX = '" + DtoS(date()) + "' "
	cUpd__	 += "WHERE PI_DATA >= '" + dDtaIni_ + "' " 
	cUpd__ 	 += "AND PI_DATA <= '" + dDtaFim_ + "' " 
	If !EMPTY( cFilz )
		cUpd__ 	 += "AND PI_FILIAL = '" + cFilz + "' "
	EndIf
	cUpd__ 	 += "AND PI_STATUS = ' ' "
	cUpd__ 	 += "AND PI_DTBAIX = ' ' "
	cUpd__ 	 += "AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__) //- AKI TEM QUE VOLTAR PARA QUE O SISTEMA FLAG COMO FECHADO
EndIf

Return

Static Function gvRgSZI(lEnd)

Local nxn		:= 0 
Local cDscx		:= ""

dbSelectArea("SZI")
dbSetorder(1)
dbGoTop()

For nxn := 1 To Len(aSld__) 

	cDscx := ""
	cDscx := GETADVFVAL("SP9","P9_DESC",XFILIAL("SP9") + AllTrim(aSld__[nxn,4]))

	If !(SZI->(dbSeek(aSld__[nxn,1] + aSld__[nxn,2] + aSld__[nxn,3] )))
		SZI->(RecLock("SZI",.T.))
	Else	
		SZI->(RecLock("SZI",.F.))
	EndIf

		SZI->ZI_FILIAL 	:= aSld__[nxn,1]
		SZI->ZI_MAT 	:= aSld__[nxn,2]
		SZI->ZI_DATA	:= StoD(aSld__[nxn,3])
		SZI->ZI_PD		:= aSld__[nxn,4]
		SZI->ZI_CC		:= aSld__[nxn,5] 
		SZI->ZI_QUANT	:= aSld__[nxn,6] 
		SZI->ZI_QUANTV	:= aSld__[nxn,7] 
		SZI->ZI_COMP	:= cCompz
		SZI->ZI_COMPPG	:= cCompPg
		SZI->ZI_DESC	:= cDscx
		
		SZI->(MsUnLock()) 

Next

Return

Static Function fGrSZh(lEnd)

Local cQuery_ 	:= ""
Local nSldP		:= 0 
Local nSldD		:= 0 
Local nSldD2 	:= 0
Local nSldT		:= 0
Local nPos__ 	:= 0
Local nQtdx		:= 0 
Local cCompx	:= ""
Local cUpdz		:= ""
Local cTpSld	:= ""
Local lJOk_ 	:= .F.

cQuery_ := "SELECT ZI_FILIAL, ZI_MAT, ZI_CC, ZI_COMP, ZI_COMPPG FROM " + RETSQLNAME("SZI")+" SZI "  
cQuery_ += " WHERE SZI.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SZI.ZI_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SZI.ZI_DATA <= '" + dDtaFim_ + "' " 

If !EMPTY( cFilz )
	cQuery_ += " AND SZI.ZI_FILIAL = '" + cFilz + "' "
EndIf

cQuery_ += " GROUP BY ZI_FILIAL, ZI_MAT, ZI_CC, ZI_COMP, ZI_COMPPG "
cQuery_ += " ORDER BY SZI.ZI_FILIAL, SZI.ZI_MAT "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTR") > 0
	dbSelectArea("ARQTR")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTR" 
                                                                     
DBSelectArea("ARQTR") 
dbGoTop()          
While !ARQTR->(EOF()) 

	//PutMv( "MV_XBHERR", ARQTR->ZI_FILIAL + ARQTR->ZI_MAT ) 

	nSldP  := 0 
	nSldD  := 0
	nSldT  := 0 
	nSldD2 := 0 
	lJOk_  := .F.

	U_fSldBch(ARQTR->ZI_FILIAL, ARQTR->ZI_MAT, ARQTR->ZI_COMP, @nSldP, @nSldD, @nSldT, "1", @cTpSld )

	If !(SZH->(dbSeek(ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + (dDtaIni_+ dDtaFim_) )))
		SZH->(RecLock("SZH",.T.))
	Else	
		SZH->(RecLock("SZH",.F.))
	EndIf

		SZH->ZH_FILIAL 	:= ARQTR->ZI_FILIAL
		SZH->ZH_MAT 	:= ARQTR->ZI_MAT
		SZH->ZH_PER		:= (dDtaIni_+ dDtaFim_)
		SZH->ZH_CC		:= ARQTR->ZI_CC
		SZH->ZH_COMP	:= ARQTR->ZI_COMP
		SZH->ZH_COMPPG	:= ARQTR->ZI_COMPPG
		SZH->ZH_STATUS	:= "1"

		If cTpSld == "1" //SALDO POSITIVO
			SZH->ZH_QTDSLDP	:= nSldT
		Else
			SZH->ZH_QTDSLDN	:= nSldT
		EndIf

			//QUANDO EU TENHO SOMENTE SALDO POSITIVO EU PERCORRO AS COMPETENCIA ANTERIORES PARA SABER SE TEM ALGO NEGATIVO PARA ABATER
			If nSldP > 0

				SZH->ZH_QUANTP	:= nSldP
				SZH->ZH_QTDORIP := nSldP

				cCompx := ""
				nPos__ := 0
				nQtdx  := 0
	     		If (nPos__ := ASCAN(aQtdD_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
					nQtdx := aQtdD_[nPos__,3]
					cCompx:= aQtdD_[nPos__,4]
				EndIf

				If nQtdx > 0 

					//CONDICAO: SE A QUANTIDADE DE DESCONTOS E SUPERIOR A QUANTIDADE DE CREDITOS QUE ENCONTROU EM COMPETENCIA ANTERIOR
					If nQtdx > nSldP
					
						nQtdx 			:= Round((nQtdx - nSldP),2)
						nSldP			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
						SZH->ZH_QUANTP	:= 0

						//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
						If  nQtdx = 0
							aQtdP_[nPos__,3] := 0
							aQtdP_[nPos__,5] := "1" 
						Endif

						cUpdz := ""
						cUpdz := "UPDATE " + RETSQLNAME("SZH")
						cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
						cUpdz += " WHERE D_E_L_E_T_ <> '*' "
						cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
						cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
						cUpdz += " AND ZH_COMP = '" + cCompx + "' "
						TcSqlExec(cUpdz)
					
					ElseIf nSldP > nQtdx

						nSldP	:= Round((nSldP - nQtdx),2)
						nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
						
						If  nQtdx = 0
							aQtdD_[nPos__,3] := 0
							aQtdD_[nPos__,5] := "1" 
						Endif

						cUpdz := ""
						cUpdz := "UPDATE " + RETSQLNAME("SZH")
						cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
						cUpdz += " WHERE D_E_L_E_T_ <> '*' "
						cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
						cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
						cUpdz += " AND ZH_COMP = '" + cCompx + "' "
						TcSqlExec(cUpdz)

						If nSldP > 0 

							cCompx := ""
							nPos__ := 0
							nQtdx  := 0
							If (nPos__ := ASCAN(aQtdD_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
								nQtdx := aQtdD_[nPos__,3]
								cCompx:= aQtdD_[nPos__,4]
							EndIf

							If nQtdx > 0 
								If nSldP > nQtdx
									nSldP	:= Round((nSldP - nQtdx),2)
									nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
									
									If  nQtdx = 0
										aQtdD_[nPos__,3] := 0
										aQtdD_[nPos__,5] := "1" 
									Endif

									cUpdz := ""
									cUpdz := "UPDATE " + RETSQLNAME("SZH")
									cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
									cUpdz += " WHERE D_E_L_E_T_ <> '*' "
									cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
									cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
									cUpdz += " AND ZH_COMP = '" + cCompx + "' "
									TcSqlExec(cUpdz)

								Else
								
									nQtdx 			:= Round((nQtdx - nSldP),2)
									nSldP			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
									SZH->ZH_QUANTP	:= 0

									//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
									If  nQtdx = 0
										aQtdP_[nPos__,3] := 0
										aQtdP_[nPos__,5] := "1" 
									Endif

									cUpdz := ""
									cUpdz := "UPDATE " + RETSQLNAME("SZH")
									cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
									cUpdz += " WHERE D_E_L_E_T_ <> '*' "
									cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
									cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
									cUpdz += " AND ZH_COMP = '" + cCompx + "' "
									TcSqlExec(cUpdz)
								EndIf
							Else
								SZH->ZH_QUANTP	:= nSldP
								lJOk_	:= .T.
							EndIf

							If nSldP > 0 

								cCompx := ""
								nPos__ := 0
								nQtdx  := 0
								If (nPos__ := ASCAN(aQtdD_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
									nQtdx := aQtdD_[nPos__,3]
									cCompx:= aQtdD_[nPos__,4]
								EndIf

								If nQtdx > 0 
									If nSldP > nQtdx
										nSldP	:= Round((nSldP - nQtdx),2)
										nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
										
										If  nQtdx = 0
											aQtdD_[nPos__,3] := 0
											aQtdD_[nPos__,5] := "1" 
										Endif

										cUpdz := ""
										cUpdz := "UPDATE " + RETSQLNAME("SZH")
										cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
										cUpdz += " WHERE D_E_L_E_T_ <> '*' "
										cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
										cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
										cUpdz += " AND ZH_COMP = '" + cCompx + "' "
										TcSqlExec(cUpdz)

									Else
									
										nQtdx 			:= Round((nQtdx - nSldP),2)
										nSldP			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
										SZH->ZH_QUANTP	:= 0

										//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
										If  nQtdx = 0
											aQtdP_[nPos__,3] := 0
											aQtdP_[nPos__,5] := "1" 
										Endif

										cUpdz := ""
										cUpdz := "UPDATE " + RETSQLNAME("SZH")
										cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
										cUpdz += " WHERE D_E_L_E_T_ <> '*' "
										cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
										cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
										cUpdz += " AND ZH_COMP = '" + cCompx + "' "
										TcSqlExec(cUpdz)
									EndIf
								Else
									SZH->ZH_QUANTP	:= nSldP
									lJOk_	:= .T.
								EndIf
							EndIf

							If nSldP > 0 .and. !lJOk_

								cCompx := ""
								nPos__ := 0
								nQtdx  := 0
								If (nPos__ := ASCAN(aQtdD_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
									nQtdx := aQtdD_[nPos__,3]
									cCompx:= aQtdD_[nPos__,4]
								EndIf

								If nQtdx > 0 
									If nSldP > nQtdx
										nSldP	:= Round((nSldP - nQtdx),2)
										nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
										
										If  nQtdx = 0
											aQtdD_[nPos__,3] := 0
											aQtdD_[nPos__,5] := "1" 
										Endif

										cUpdz := ""
										cUpdz := "UPDATE " + RETSQLNAME("SZH")
										cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
										cUpdz += " WHERE D_E_L_E_T_ <> '*' "
										cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
										cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
										cUpdz += " AND ZH_COMP = '" + cCompx + "' "
										TcSqlExec(cUpdz)

									Else
									
										nQtdx 			:= Round((nQtdx - nSldP),2)
										nSldP			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
										SZH->ZH_QUANTP	:= 0

										//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
										If  nQtdx = 0
											aQtdP_[nPos__,3] := 0
											aQtdP_[nPos__,5] := "1" 
										Endif

										cUpdz := ""
										cUpdz := "UPDATE " + RETSQLNAME("SZH")
										cUpdz += " SET ZH_QUANTN = " + AllTrim(Str(nQtdx))
										cUpdz += " WHERE D_E_L_E_T_ <> '*' "
										cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
										cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
										cUpdz += " AND ZH_COMP = '" + cCompx + "' "
										TcSqlExec(cUpdz)
									EndIf
								Else
									SZH->ZH_QUANTP	:= nSldP
								EndIf
							EndIf

						EndIf
					
					EndIf
				else

					//ESTA CONDICAO SOMENTE SERA UTILIZADA QUANDO NAO EXISTE SALDO NEGATIVO ANTERIOR
					//POREM NA COMPETENCIA ATUAL O SALDO DEVEDOR E MAIOR QUE O CREDOR
					//PORTANTO SERA FEITO O ABATIMENTO DENTRO DO PROPRIO MES
					If nSldD > nSldP .and. nSldP > 0 
						
						nSldD := (nSldD - nSldP)
						SZH->ZH_QUANTP	:= 0

						//ESTA VARIAVEL SERA UTILIZADA SOMENTE PARA MANTER O SALDO ORIGINAL DE DEBITO ANTES DE 
						//ABATER O CREDITO DO MES
						nSldD2 := nSldP
						nSldP  := 0 

					EndIf
				EndIf

			EndIf

			If 	nSldD > 0	

				//GRAVANDO A QUANTIDADE DE DESCONTO DA COMPETENCIA - QTD ORIGINAL
				SZH->ZH_QTDORIN := (nSldD + nSldD2)

				cCompx := ""
				nPos__ := 0
				nQtdx  := 0
	     		If (nPos__ := ASCAN(aQtdP_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
					nQtdx := aQtdP_[nPos__,3]
					cCompx:= aQtdP_[nPos__,4]
				EndIf

				If nQtdx > 0 

					//CONDICAO: SE A QUANTIDADE DE DESCONTOS E SUPERIOR A QUANTIDADE DE CREDITOS QUE ENCONTROU EM COMPETENCIA ANTERIOR
					If nQtdx > nSldD
					
						nQtdx 			:= Round((nQtdx - nSldD),2)
						nSldD			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
						SZH->ZH_QUANTN	:= nSldD 

						//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
						If  nQtdx = 0
							aQtdP_[nPos__,3] := 0
							aQtdP_[nPos__,5] := "1" 
						Endif

						cUpdz := ""
						cUpdz := "UPDATE " + RETSQLNAME("SZH")
						cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
						cUpdz += " WHERE D_E_L_E_T_ <> '*' "
						cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
						cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
						cUpdz += " AND ZH_COMP = '" + cCompx + "' "
						TcSqlExec(cUpdz)						

					ElseIf nSldD > nQtdx

						nSldD	:= Round((nSldD - nQtdx),2)
						nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
						
						If  nQtdx = 0
							aQtdP_[nPos__,3] := 0
							aQtdP_[nPos__,5] := "1" 
						Endif

						cUpdz := ""
						cUpdz := "UPDATE " + RETSQLNAME("SZH")
						cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
						cUpdz += " WHERE D_E_L_E_T_ <> '*' "
						cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
						cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
						cUpdz += " AND ZH_COMP = '" + cCompx + "' "
						TcSqlExec(cUpdz)

						If nSldD > 0 
						
							cCompx := ""
							nPos__ := 0
							nQtdx  := 0
							If (nPos__ := ASCAN(aQtdP_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
								nQtdx := aQtdP_[nPos__,3]
								cCompx:= aQtdP_[nPos__,4]
							EndIf

							If nQtdx > 0 

								If nQtdx > nSldD
						
									nQtdx 			:= Round((nQtdx - nSldD),2)
									nSldD			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
									SZH->ZH_QUANTN	:= nSldD 

									//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
									If  nQtdx = 0
										aQtdP_[nPos__,3] := 0
										aQtdP_[nPos__,5] := "1" 
									Endif

									cUpdz := ""
									cUpdz := "UPDATE " + RETSQLNAME("SZH")
									cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
									cUpdz += " WHERE D_E_L_E_T_ <> '*' "
									cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
									cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
									cUpdz += " AND ZH_COMP = '" + cCompx + "' "
									TcSqlExec(cUpdz)
								
								ElseIf nSldD > nQtdx

										nSldD	:= Round((nSldD - nQtdx),2)
										nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
										
										If  nQtdx = 0
											aQtdP_[nPos__,3] := 0
											aQtdP_[nPos__,5] := "1" 
										Endif

										cUpdz := ""
										cUpdz := "UPDATE " + RETSQLNAME("SZH")
										cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
										cUpdz += " WHERE D_E_L_E_T_ <> '*' "
										cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
										cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
										cUpdz += " AND ZH_COMP = '" + cCompx + "' "
										TcSqlExec(cUpdz)

										If nSldD > 0 
						
											cCompx := ""
											nPos__ := 0
											nQtdx  := 0
											If (nPos__ := ASCAN(aQtdP_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
												nQtdx := aQtdP_[nPos__,3]
												cCompx:= aQtdP_[nPos__,4]
											EndIf

											If nQtdx > 0 

												If nQtdx > nSldD
										
													nQtdx 			:= Round((nQtdx - nSldD),2)
													nSldD			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
													SZH->ZH_QUANTN	:= nSldD 

													//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
													If  nQtdx = 0
														aQtdP_[nPos__,3] := 0
														aQtdP_[nPos__,5] := "1" 
													Endif

													cUpdz := ""
													cUpdz := "UPDATE " + RETSQLNAME("SZH")
													cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
													cUpdz += " WHERE D_E_L_E_T_ <> '*' "
													cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
													cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
													cUpdz += " AND ZH_COMP = '" + cCompx + "' "
													TcSqlExec(cUpdz)
													
												ElseIf nSldD > nQtdx

													nSldD	:= Round((nSldD - nQtdx),2)
													nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
													
													If  nQtdx = 0
														aQtdP_[nPos__,3] := 0
														aQtdP_[nPos__,5] := "1" 
													Endif

													cUpdz := ""
													cUpdz := "UPDATE " + RETSQLNAME("SZH")
													cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
													cUpdz += " WHERE D_E_L_E_T_ <> '*' "
													cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
													cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
													cUpdz += " AND ZH_COMP = '" + cCompx + "' "
													TcSqlExec(cUpdz)
												EndIf
										

												If nSldD > 0 
					
													cCompx := ""
													nPos__ := 0
													nQtdx  := 0
													If (nPos__ := ASCAN(aQtdP_,{|x| x[1] + x[2] + X[5] == ARQTR->ZI_FILIAL + ARQTR->ZI_MAT + "0" })) > 0 
														nQtdx := aQtdP_[nPos__,3]
														cCompx:= aQtdP_[nPos__,4]
													EndIf

													If nQtdx > 0 

														If nQtdx > nSldD
												
															nQtdx 			:= Round((nQtdx - nSldD),2)
															nSldD			:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
															SZH->ZH_QUANTN	:= nSldD 

															//ALTERANDO NO ARRAY POIS A QUANTIDADE JA FOI UTILIZADA EM SUA TOTALIDADE
															If  nQtdx = 0
																aQtdP_[nPos__,3] := 0
																aQtdP_[nPos__,5] := "1" 
															Endif

															cUpdz := ""
															cUpdz := "UPDATE " + RETSQLNAME("SZH")
															cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
															cUpdz += " WHERE D_E_L_E_T_ <> '*' "
															cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
															cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
															cUpdz += " AND ZH_COMP = '" + cCompx + "' "
															TcSqlExec(cUpdz)
															
																											
														ElseIf nSldD > nQtdx

															nSldD	:= Round((nSldD - nQtdx),2)
															nQtdx	:= 0 //ZERANDO A QUANTIDADE DE DESCONTO, POIS FOI ABATIDO
															
															If  nQtdx = 0
																aQtdP_[nPos__,3] := 0
																aQtdP_[nPos__,5] := "1" 
															Endif

															cUpdz := ""
															cUpdz := "UPDATE " + RETSQLNAME("SZH")
															cUpdz += " SET ZH_QUANTP = " + AllTrim(Str(nQtdx))
															cUpdz += " WHERE D_E_L_E_T_ <> '*' "
															cUpdz += " AND ZH_FILIAL = '" + ARQTR->ZI_FILIAL + "' "
															cUpdz += " AND ZH_MAT = '" + ARQTR->ZI_MAT + "' "
															cUpdz += " AND ZH_COMP = '" + cCompx + "' "
															TcSqlExec(cUpdz)
														EndIf
														SZH->ZH_QUANTN  := nSldD
													EndIf
											else
												SZH->ZH_QUANTN  := nSldD	
											EndIf	
												else
												SZH->ZH_QUANTN  := nSldD	
											EndIf
										EndIf
								EndIf
								
							//COMO NAO EXISTE SALDO POSITIVO NO MES ANTERIOR - SERA REALIZADO O ABATIMENTO DENTRO DO PROPRIO MES
							ElseIf nSldP > nSldD 
						
								SZH->ZH_QUANTP	:= (nSldP - nSldD)

								nSldD := 0 
								SZH->ZH_QUANTN  := 0 
							
							ElseIf nSldD > nSldP								

								SZH->ZH_QUANTN := (nSldD - nSldP)

								nSldP := 0 
								SZH->ZH_QUANTP	:= 0 
							EndIf

						EndIf
				
					EndIf

				//COMO NAO EXISTE SALDO POSITIVO NO MES ANTERIOR - SERA REALIZADO O ABATIMENTO DENTRO DO PROPRIO MES
				ElseIf nSldP > nSldD 
		
					SZH->ZH_QUANTP	:= (nSldP - nSldD)

					nSldD := 0 
					SZH->ZH_QUANTN  := 0 
				
				ElseIf nSldD > nSldP

					SZH->ZH_QUANTN := (nSldD - nSldP)

					nSldP := 0 
					SZH->ZH_QUANTP	:= 0 
					
				EndIf
			Endif
		
		SZH->(MsUnLock()) 

ARQTR->(dbSkip())
EndDo

If Select("ARQTR") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTR")
    dbCloseArea()
EndIf 


Return

Static Function fVfPBh() 

dbSelectArea("RCC")
If	dbSeek(xFilial("RCC") + "U777") 
		While !EOF() .And. RCC->RCC_CODIGO == 'U777' 
			//IF RCC->RCC_FIL == cFilz .And. Substr(RCC->RCC_CONTEU,1,6) == cCompz
			IF Substr(RCC->RCC_CONTEU,1,6) == cCompz
				dDtaIni_ := Substr(RCC->RCC_CONTEU,7,8)
				dDtaFim_ := Substr(RCC->RCC_CONTEU,15,8)
				cCompPg  := AllTrim(Substr(RCC->RCC_CONTEU,23,6))
			Endif
			Dbskip()
		EndDo
Endif

If Empty(dDtaIni_) .Or. Empty(dDtaFim_)
	lSeg__ := .F.
ENDIF

Return

Static Function fVrfSZH()

Local cQrySZH := ""

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_QUANTP > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_COMP <> '" + cCompz + "' "
cQrySZH += " AND SZH.ZH_STATUS = '1' "
cQrySZH += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT, SZH.ZH_COMP "
cQrySZH := CHANGEQUERY(cQrySZH)                  
                                   
If Select("ARQTSZH") > 0
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf

TCQUERY cQrySZH NEW ALIAS "ARQTSZH" 
                                                                     
DBSelectArea("ARQTSZH") 
dbGoTop()          
While !ARQTSZH->(EOF()) 
		aADd(aQtdP_,{	ARQTSZH->ZH_FILIAL,;
						ARQTSZH->ZH_MAT,;
						ARQTSZH->ZH_QUANTP,;
						ARQTSZH->ZH_COMP,;
						"0"})
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

cQrySZH := " "
cQrySZH := " SELECT * FROM " + RETSQLNAME("SZH") + " SZH "
cQrySZH += " WHERE D_E_L_E_T_ <> '*' "
cQrySZH += " AND SZH.ZH_QUANTN > 0 " //TRATANDO OS CASOS DE HORAS POSITIVAS
cQrySZH += " AND SZH.ZH_COMP <> '" + cCompz + "' "
cQrySZH += " AND SZH.ZH_STATUS = '1' "
cQrySZH += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT, SZH.ZH_COMP "
cQrySZH := CHANGEQUERY(cQrySZH)                  
                                   
If Select("ARQTSZH") > 0
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf

TCQUERY cQrySZH NEW ALIAS "ARQTSZH" 
                                                                     
DBSelectArea("ARQTSZH") 
dbGoTop()          
While !ARQTSZH->(EOF()) 
		aADd(aQtdD_,{	ARQTSZH->ZH_FILIAL,;
						ARQTSZH->ZH_MAT,;
						ARQTSZH->ZH_QUANTN,;
						ARQTSZH->ZH_COMP,;
						"0"})
ARQTSZH->(dbSkip())
EndDo

If Select("ARQTSZH") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTSZH")
    dbCloseArea()
EndIf 

Return

Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
