#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB104PCP ºAutor ³Claudio H. Ferreira	   ³Data ³  25.11.15  º±±
±±³Unidade   ³ TRS              ³ Contato ³claudio.henrique@totvs.com.br  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Estorna apontamento, altera empenhos e finaliza OP          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB104PCP(cQuery3,cDB)
	Local 	_cDatabase := cDB + "EMPENHOS"
	Private _cServInt := ""
	
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		ConOut("##Iniciando processo de importação de pedidos de venda - FB102EST")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'PCP'  TABLES 'SC5,SC6'

		If GetMV("MV_BASEINT") == "P"
			nHdl := U__Sem101FAT("EMP_PROD")
			If nHdl == 0
				ConOut(" EMPENHOS - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif

			_cServInt := "IntegracaoServer.dbo."
		Else
			nHdl := U__Sem101FAT("EMP_PROT")
			If nHdl == 0
				ConOut(" EMPENHOS - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif
		
			_cServInt := "IntegracaoServer_Prototipo.dbo."
		EndIf
		
		_ajustaEmp(cQuery3)
	Else
		If GetMV("MV_BASEINT") == "P"
			nHdl := U__Sem101FAT("EMP_PROD")
			If nHdl == 0
				ConOut(" EMPENHOS - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif
			_cServInt := "IntegracaoServer.dbo."
		Else
			nHdl := U__Sem101FAT("EMP_PROT")
			If nHdl == 0
				ConOut(" EMPENHOS - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif
			_cServInt := "IntegracaoServer_Prototipo.dbo."
		EndIf
		
		_ajustaEmp(cQuery3)
	EndIf

	If nHdl > 0
		CONOUT("LIBEROU")
		U__Sem101FAT(nHdl)
		nHdl := 0
	Endif


Return

Static Function _ajustaEmp(cQuery3)
	Local _aArea     := getArea()
	Local _lRet      := .T.
	Local _nOpc      := 0
	Local _nCampo    := 0
	Local _aMata380  := {}
	Local _aMata380I := {}
	Local _lMudou	 := .F.
	Local _cFilNxt   := cFilAnt

	_aMata380 := {}
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery3), "NTRB", .F., .T.)
	
	MemoWrite("C:\temp\FB104PCP.txt", cQuery3)

	NTRB->(dbGoTop())
	
	While(!NTRB->(EoF()))
	
		BEGIN TRANSACTION
			
			cFilAnt := NTRB->FILIAL
						
			_lMLAPP = .F.
						
			SD4->(dbSetOrder(2))
						
			SD4->(xFilial("SD4") + NTRB->OP + NTRB->COD + NTRB->LOCAL)
						
			If SD4->(dbSeek( xFilial("SD4") + NTRB->OP + NTRB->COD + NTRB->LOCAL ))
							
				For _nCampo = 1 to SD4->(FCount())
							
					AADD (_aMata380, {SD4->(FieldName(_nCampo)), SD4->(FieldGet(_nCampo)), NIL})
							
				Next
							
				BEGIN TRANSACTION
									
					lMsHelpAuto := .F.  // se .T. direciona as mensagens de help
					lMsErroAuto := .F.  // necessario a criacao
							
					dbSelectArea ("SD4")
							
					msExecAuto ({|x,y|MATA380(x,y)},_aMata380, 5)
							
					If lMsErroAuto
								
						MsgAlert("Houve erro no ajuste dos empenhos desta OP. Verifique na tela seguinte.", ProcName())
						MostraErro()
						MsgAlert("Lembre-se de ajustar os empenhos pelas vias normais do sistema.", ProcName())
								
						_lRet := .F.
						DisarmTransaction()
					Endif
							
							
				END TRANSACTION
							
				// Restaura indice por que a rotina automatica usa o indice 1
				If _lRet			
					SD4->(dbSetOrder(2))  // D4_FILIAL + D4_OP + D4_COD + D4_LOCAL
							
					_aMata380I := {}
								
					//Vincular o empenho para a OP encontrada
								
					AADD(_aMata380I, {"D4_OP",      NTRB->D4_OP,     NIL})
					AADD(_aMata380I, {"D4_COD",     NTRB->D4_COD,     NIL})
					AADD(_aMata380I, {"D4_LOCAL",   NTRB->D4_LOCAL,     NIL})
					AADD(_aMata380I, {"D4_DATA",    NTRB->D4_DATA,     NIL})
					AADD(_aMata380I, {"D4_QTDEORI", NTRB->D4_QTDEORI,     NIL})
					AADD(_aMata380I, {"D4_QUANT",   NTRB->D4_QUANT,     NIL})
					AADD(_aMata380I, {"D4_HQTDUTI", 0,   NIL})
					AADD(_aMata380I, {"D4_LOTECTL", PADR("OP"+SubStr(NTRB->D4_LOTECTL,3,6),10),    NIL})
								
					lMsErroAuto := .F.
												
					msExecAuto ({|x,y|MATA380(x,y)},_aMata380I, 3)
								
					If lMsErroAuto
								
						MsgAlert("Houve erro no ajuste dos empenhos desta OP. Verifique na tela seguinte.", ProcName())
						MostraErro()
						MsgAlert("Lembre-se de ajustar os empenhos pelas vias normais do sistema.", ProcName())
						DisarmTransaction()
						
						cQuery := "UPDATE " + _cDatabase + " SET IMPORT = 'E' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND D4_FILIAL = '" + NTRB->D4_FILIAL  + "' "					
						cQuery += "  AND D4_OP = '" + NTRB->D4_OP  + "' "	
						cQuery += "  AND D4_COD = '" + NTRB->D4_COD  + "' "	
						cQuery += "  AND D4_LOCAL = '" + NTRB->D4_LOCAL  + "' "						
						cQuery += "  AND IMPORT = 'N' "	
						TCSQLExec (cQuery)	
									
					Else			
						cQuery := "UPDATE " + _cDatabase + " SET IMPORT = 'S' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND D4_FILIAL = '" + NTRB->D4_FILIAL  + "' "					
						cQuery += "  AND D4_OP = '" + NTRB->D4_OP  + "' "	
						cQuery += "  AND D4_COD = '" + NTRB->D4_COD  + "' "	
						cQuery += "  AND D4_LOCAL = '" + NTRB->D4_LOCAL  + "' "						
						cQuery += "  AND IMPORT = 'N' "	
						TCSQLExec (cQuery)	
												
					Endif
				EndIf	
			Else
				_aMata380I := {}
				AADD(_aMata380I, {"D4_OP",      NTRB->D4_OP,     NIL})
				AADD(_aMata380I, {"D4_COD",     NTRB->D4_COD,     NIL})
				AADD(_aMata380I, {"D4_LOCAL",   NTRB->D4_LOCAL,     NIL})
				AADD(_aMata380I, {"D4_DATA",    StoD(NTRB->D4_DATA),          NIL})
				AADD(_aMata380I, {"D4_QTDEORI", NTRB->D4_QTDEORI,       NIL})
				AADD(_aMata380I, {"D4_QUANT",   NTRB->D4_QUANT,       NIL})
				AADD(_aMata380I, {"D4_HQTDUTI", 0,   NIL})
				AADD(_aMata380I, {"D4_LOTECTL", PADR("OP"+SubStr(NTRB->D4_LOTECTL,3,6),10),    NIL})
							
				lMsErroAuto := .F.
											
				msExecAuto ({|x,y|MATA380(x,y)},_aMata380I, 3)
							
				If lMsErroAuto
							
					MsgAlert("Houve erro no ajuste dos empenhos desta OP. Verifique na tela seguinte.", ProcName())
					MostraErro()
					MsgAlert("Lembre-se de ajustar os empenhos pelas vias normais do sistema.", ProcName())
								
					DisarmTransaction()
					
					cQuery := "UPDATE " + _cDatabase + " SET IMPORT = 'E' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND D4_FILIAL = '" + NTRB->D4_FILIAL  + "' "					
					cQuery += "  AND D4_OP = '" + NTRB->D4_OP  + "' "	
					cQuery += "  AND D4_COD = '" + NTRB->D4_COD  + "' "	
					cQuery += "  AND D4_LOCAL = '" + NTRB->D4_LOCAL  + "' "						
					cQuery += "  AND IMPORT = 'N' "	
					TCSQLExec (cQuery)	
				
				Else
					cQuery := "UPDATE " + _cDatabase + " SET IMPORT = 'S' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND D4_FILIAL = '" + NTRB->D4_FILIAL  + "' "					
					cQuery += "  AND D4_OP = '" + NTRB->D4_OP  + "' "	
					cQuery += "  AND D4_COD = '" + NTRB->D4_COD  + "' "	
					cQuery += "  AND D4_LOCAL = '" + NTRB->D4_LOCAL  + "' "						
					cQuery += "  AND IMPORT = 'N' "	
					TCSQLExec (cQuery)	
																		
				Endif
							
			Endif
		END TRANSACTION
		NTRB->(dbSkip())
	EndDo
	
Return
