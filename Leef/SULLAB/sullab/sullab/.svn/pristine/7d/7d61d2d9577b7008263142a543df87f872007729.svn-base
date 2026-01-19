#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

#DEFINE CRLF Chr(13) + Chr(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SREPLICA     ºAutor  ³ Cristiano Oliveira º Data ³ 08/2019 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPrincipal ³ REPLICADOR                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPE's      ³ MT010INC - PRODUTOS                                        º±±
±±º          ³ MA035INC - GRUPOS                                          º±±
±±º          ³ CT020TOK - CONTA CONTABIL                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SULLAB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT010INC()
	U_SREPLICA("SB1", "INC")
Return(Nil)

//===========================================================================

User Function MT010ALT()
	U_SREPLICA("SB1", "ALT")
Return(Nil)

//===========================================================================

User Function MA035INC() 
	U_SREPLICA("SBM", "INC")
Return(Nil)

//===========================================================================

User Function CT020TOK() 
	U_SREPLICA("CT1", "IAE")
Return(Nil)

//===========================================================================

User Function SREPLICA(cAlias, cOper)

	Local aArea     := GetArea()
	Local aAreaTab  := (cAlias)->(GetArea())
	Local cSvFilAnt := cFilAnt
	Local cSvEmpAnt := cEmpAnt
	Local cSvArqTab := cArqTab
	Local cModo     := "C"    
	Local cNewAls   := GetNextAlias()
	Local aCampos   := {}    
	Local aConteud  := {}
	Local cMsg      := ""
	Local lExec     := .F.
	
	Local nX		:= 0

	/*                    
	If cOper == "INC" .AND. INCLUI
	lExec := .T.                         
	EndIf

	If cOper == "ALT" .AND. ALTERA
	lExec := .T.                         
	EndIf
	*/

	If INCLUI
		cOper := "INC"
	ElseIf ALTERA
		cOper := "ALT"
	ElseIf EXCLUI
		cOper := "EXC"    	
	EndIf

	// OPERACAO PERMITIDA PARA EXECUCAO	
	If lExec

		// EXECUTA REPLICADOR SOMENTE PELA SULLAB - MATRIZ
		If cEmpAnt == "01" .AND. cSvFilAnt == "0101"

			// COPIA OS CAMPOS EM MEMORIA PARA ARRAY
			/*dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek(cAlias)
			While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == cAlias
				// #27373 Adicionada valida??o para os campos B1_PRV1 e B1_COMIS, para n?o entrar na c?pia. Mauro - Solutio. 26/06/2020.
				If X3Usado( SX3->X3_CAMPO ) .AND. SX3->X3_CONTEXT != "V" .And. SX3->X3_CAMPO != "B1_PRV1" .And. SX3->X3_CAMPO != "B1_COMIS"

			aAdd( aCampos, SX3->X3_CAMPO )
			aAdd( aConteud, M->&(SX3->X3_CAMPO) )            

			EndIf

			SX3->( dbSkip() )
			End*/  

			//SX3
			_cSX3 	:= GetNextAlias()
			OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
			lOpen := Select(_cSX3) > 0
			If (lOpen)
				dbSelectArea(_cSX3)
				(_cSX3)->(dbSetOrder(1)) 
				(_cSX3)->(dbSeek(cAlias))
				While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == cAlias )
					If X3Usado( &("(_cSX3)->X3_CAMPO") ) .AND. &("(_cSX3)->X3_CONTEXT") != "V"
						aAdd( aCampos, &("(_cSX3)->X3_CAMPO") )
						aAdd( aConteud, M->&(&("(_cSX3)->X3_CAMPO")) ) //aAdd( aConteud, M->&(SX3->X3_CAMPO) )            
					EndIf
					(_cSX3)->(DBSkip())
				EndDo
			Endif
			(_cSX3)->(dbCloseArea())


			// REPLICA SULLAB - ITAJAI
			// OPERACAO - INCLUSAO, ALTERACAO OU EXCLUSAO
			If cOper == "INC"

				RecLock(cAlias, .T.)   
				&(cAlias + "->" + (SUBSTRING(cAlias, 2, 2) + "_FILIAL")) := "0102"
				For nX := 1 To Len(aCampos)
					&(aCampos[nX]) := aConteud[nX]
				Next nX					
				MsUnlock() 	

				cMsg := "[I] REGISTRO REPLICADO PARA: 01.02 - SULLAB.ITAJAI" + CRLF

			ElseIf cOper == "ALT"

				dbSelectArea(cAlias)
				dbSetOrder(1)
				dbSeek("0102" + aConteud[1])					

				RecLock(cAlias, .F.)   
				For nX := 1 To Len(aCampos)
					&(aCampos[nX]) := aConteud[nX]
				Next nX					
				MsUnlock() 				

				cMsg := "[A] REGISTRO REPLICADO PARA: 01.02 - SULLAB.ITAJAI" + CRLF

			EndIf

			// DIEX
			IF EmpOpenFile(cAlias, cAlias, 1, .T., "03", @cModo)

				// REPLICA DIEX - MATRIZ
				// OPERACAO - INCLUSAO, ALTERACAO OU EXCLUSAO
				If cOper == "INC"

					RecLock(cAlias,.T.)

					&(cAlias + "->" + (SUBSTRING(cAlias, 2, 2) + "_FILIAL")) := "0301"
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX

					MsUnlock() 	

					cMsg += "[I] REGISTRO REPLICADO PARA: 03.01 - DIEX.MATRIZ" + CRLF

				ElseIf cOper == "ALT"			

					dbSelectArea(cAlias)
					dbSetOrder(1)
					dbSeek("0301" + aConteud[1])					

					RecLock(cAlias, .F.)   
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX					
					MsUnlock() 				

					cMsg += "[A] REGISTRO REPLICADO PARA: 03.01 - DIEX.MATRIZ" + CRLF

				EndIf

				// REPLICA DIEX - FILIAL BH                        
				// OPERACAO - INCLUSAO, ALTERACAO OU EXCLUSAO
				If cOper == "INC"
					RecLock(cAlias,.T.)

					&(cAlias + "->" + (SUBSTRING(cAlias, 2, 2) + "_FILIAL")) := "0302"
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX

					MsUnlock()

					cMsg += "[I] REGISTRO REPLICADO PARA: 03.02 - DIEX.FILIAL BH" + CRLF

				ElseIf cOper == "ALT"			

					dbSelectArea(cAlias)
					dbSetOrder(1)
					dbSeek("0302" + aConteud[1])					

					RecLock(cAlias, .F.)   
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX					
					MsUnlock() 				

					cMsg += "[A] REGISTRO REPLICADO PARA: 03.02 - DIEX.FILIAL BH" + CRLF

				EndIf

				//			cMsg += "REGISTRO REPLICADO PARA: 03.01 - DIEX.MATRIZ" + CRLF
				//			cMsg += "REGISTRO REPLICADO PARA: 03.02 - DIEX.FILIAL BH" + CRLF


			EndIF

			// GENETICA
			IF EmpOpenFile(cAlias, cAlias, 1, .T., "04", @cModo)

				// REPLICA GENETICA - MATRIZ
				// OPERACAO - INCLUSAO, ALTERACAO OU EXCLUSAO
				If cOper == "INC"

					RecLock(cAlias,.T.)

					&(cAlias + "->" + (SUBSTRING(cAlias, 2, 2) + "_FILIAL")) := "0401"
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX

					MsUnlock() 	

					cMsg += "[I] REGISTRO REPLICADO PARA: 04.01 - GENETICA.MATRIZ" + CRLF

				ElseIf cOper == "ALT"			

					dbSelectArea(cAlias)
					dbSetOrder(1)
					dbSeek("0401" + aConteud[1])					

					RecLock(cAlias, .F.)   
					For nX := 1 To Len(aCampos)
						&(aCampos[nX]) := aConteud[nX]
					Next nX					
					MsUnlock() 				

					cMsg += "[A] REGISTRO REPLICADO PARA: 04.01 - GENETICA.MATRIZ" + CRLF

				EndIf

				/*
				RecLock(cAlias,.T.)

				&(cAlias + "->" + (SUBSTRING(cAlias, 2, 2) + "_FILIAL")) := "0401"
				For nX := 1 To Len(aCampos)
				&(aCampos[nX]) := aConteud[nX]
				Next nX

				MsUnlock() 	

				cMsg += "[I] REGISTRO REPLICADO PARA: 04.01 - GENETICA.MATRIZ" + CRLF
				*/	

			EndIF

			// SULLAB
			EmpOpenFile(cAlias, cAlias, 1, .T., "01", @cModo)

			// RESTAURA OS DADOS DE ENTRADA
			/*
			cFilAnt := cSvFilAnt
			cEmpAnt := cSvEmpAnt
			cArqTab := cSvArqTab
			ChkFile( cAlias ) // RESTAURA O SB1 NA EMPRESA ATUAL
			*/

			MSGINFO(cMsg)

		EndIf	

	EndIf

	// RESTAURA OS PONTEIROS DAS TABELAS
	RestArea( aAreaTab )
	RestArea( aArea )

	// oMBrowse:Refresh()

Return( NIL )

// RetFullName() 
// Ver se existe a necessidade de se estar abrindo a Tabela da outra empresa. 
// Pode ocorrer da Tabela ser compartilhada entre empresas.
User Function EqualTable(cAlias1, cEmp1, cAlias2, cEmp2) 

	Local cTableEmp1 := RetFullName(cAlias1,cEmp1)
	Local cTableEmp2 := RetFullName(cAlias2,cEmp2)

Return( ( cTableEmp1 == cTableEmp2 ) )