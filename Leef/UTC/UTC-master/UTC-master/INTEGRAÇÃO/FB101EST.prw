#Include "Protheus.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#INCLUDE "RWMake.ch"
#INCLUDE "TOTVS.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB101EST    ³        Autor ³MAURICIO DANI      ³ Data ³ 27/10/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ mauricio.dani@totvs.com.br            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±Descrição: Fonte que faz a movimentação de estoque.                            ³±±
±±                                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


User Function FB101EST()

	Local xInfo := {}

	If ('SCHEDULE' $ Upper(Alltrim(GetEnvServer())))
		conout("##Iniciando processo inclusao importacao de movimentos de estoque - FB101EST")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'PCP' TABLES 'SD3'
	EndIf
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
		//nHdl := U__Sem101FAT("TRS_MOVEST_PROD")

		If !LockByName("TRS_MOVEST_PROD_",.F.,.F.,.T.)
			conout(" Movimento - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

	Else


		If !LockByName("TRS_MOVEST_PROD_",.F.,.F.,.T.)
			//nHdl := U__Sem101FAT("TRS_MOVEST_PROT")
			//If nHdl == 0
			conout(" Movimento - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	If ('SCHEDULE' $ Upper(Alltrim(GetEnvServer())))
		fCadMov(xInfo,"A")
	Else
		MsgRun("Efetuando Importações......","",{|| CursorWait(),  fCadMov(xInfo,"M") , CursorArrow()})
	EndIf

	If LockByName("TRS_MOVEST_PROD_",.F.,.F.,.T.)
		UnLockByName("TRS_MOVEST_PROD_",.F.,.F.,.T.)
	EndIf


	/*	If nHdl > 0
	conout("LIBEROU - FB101EST")
	U__Sem101FAT(nHdl)
	nHdl := 0
	Endif*/


Return

Static Function fCadMov(xInfo,cTpInfo)

	Local cMsgErro
	Local cTitle		 :="Erro Mov. Interno"
	Local aCampos   	 := {}
	Local aArea 		 := GetArea()
	Local aReg  := {}
	Local _nX := 0
	Local _nZ := 0
	Local _nY := 0
	Local _cLogInt := ""
	Local _cLogSrt := ""
	Local cNovo := ""
	Local _cCont:=0
	Private _cServInt
	Private lMsErroAuto  := .F.
	Private lMsHelpAuto  := .F.
	Private nHdl

	Private cDir:=""
	Private cNome:="FB101EST"
	Private cDirLoc:=""

	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()



	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
		//nHdl := U__Sem101FAT("Mov_EST_PROD")
		//If nHdl == 0
		If !LockByName("Mov_EST_PROD",.F.,.F.,.T.)
			conout(" MOVIMENTACAO - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

	Else
		If !LockByName("Mov_EST_PROD",.F.,.F.,.T.)
			//nHdl := U__Sem101FAT("Mov_EST_PROT")
			//If nHdl == 0
			conout(" MOVIMENTACAO - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	_cFilBf := cFilAnt
	_cLogInt += "SQL QUE SERA EXECUTADA " + _cCRLF
	_cQuery := " SELECT D3_FILIAL, D3_COD, D3_QUANT, D3_CF , D3_OP, D3_LOCAL, D3_EMISSAO, D3_CC, D3_TM,D3_CUSTO1,D3_DOC,D3_GRUPO,D3_CUSTO2 "
	_cQuery += " FROM [SERVER4]." + _cServInt + "MOVEST SD3 "
	_cQuery += " WHERE SD3.IMPORT = 'N' "
	_cQuery += " AND SD3.D3_OP = '' "
	_cQuery += " ORDER BY SD3.D3_FILIAL "
	_cLogInt += _cQuery + _cCRLF
	xInfo := aClone(U_Qry2Array(_cQuery))

	If ValType(xInfo) == "A"
		conout('Tem informação para integrar - FB101EST ')
		For _nX := 1 to len(xInfo)

			dbSelectArea("SD3")
			SD3->(dbSetOrder(1))

			cFilAnt := 	xInfo[_nX,1]
			If !SB2->(MsSeek( xInfo[_nX,1] + PADR(xInfo[_nX,2],15,' ') + xInfo[_nX,6] ))
				CriaSB2(PADR(xInfo[_nX,2],15,' '), xInfo[_nX,6])
			Endif

			AADD(aReg, {"D3_FILIAL" , xInfo[_nX,1]    				  , NIL})
			AADD(aReg, {"D3_COD"    , PADR(xInfo[_nX,2],15," ")       , NIL})
			AADD(aReg, {"D3_QUANT"  , xInfo[_nX,3]    				  , NIL})
			AADD(aReg, {"D3_CF"     , xInfo[_nX,4]      			  , NIL})
			AADD(aReg, {"D3_OP"     , xInfo[_nX,5]       			  , NIL})
			AADD(aReg, {"D3_LOCAL"  , xInfo[_nX,6]    				  , NIL})
			AADD(aReg, {"D3_EMISSAO", xInfo[_nX,7]  				  , NIL})
			AADD(aReg, {"D3_CC"     , xInfo[_nX,8]       			  , NIL})
			AADD(aReg, {"D3_TM"     , xInfo[_nX,9]            		  , NIL})
			AADD(aReg, {"D3_CUSTO1" , xInfo[_nX,10]		              , NIL})
			AADD(aReg, {"D3_DOC"	, xInfo[_nX,11]                   , NIL})
			AADD(aReg, {"D3_GRUPO"  , xInfo[_nX,12]                   , NIL})
			AADD(aReg, {"D3_CUSTO2" , xInfo[_nX,13]		              , NIL})

			aADD(aCampos,aReg)

			aReg := {}
		Next _nX

		For _nY := 1 to len(aCampos)

			_cLogSrt:=_cLogInt+ _cCRLF
			aReg := aclone(aCampos[_nY])

			lMsErroAuto := .F.
			If cTpInfo == "M"
				lMsHelpAuto := .F.
			Else
				lMsHelpAuto := .T.
			EndIf
			//_cFilBf := cFilAnt
			cFilAnt := 	aReg[1,2]
			/*VALIDAÇÃO 2 - D3_FILIAL+D3_DOC+D3_COD	 */

			cQuery2 := "SELECT COUNT(D3_TM) AS TM FROM SD3010 WHERE D3_DOC='" + aReg[11,2] +"' AND D3_FILIAL='"+ aReg[1,2]+ "' AND D3_TM='"+ aReg[9,2]+ "' AND D3_COD='" + aReg[2,2] + "'"
			If Select("QRY") > 0
				QRY->(DbCloseArea())
			EndIf
			ChangeQuery(cQuery2)
			dbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery2), 'QRY', .F., .T.)

			while !Eof()

				_cCont:=QRY->TM

				dbSkip()

			enddo

			dbCloseArea()

			If _cCont=0
				If ('SCHEDULE' $ Upper(Alltrim(GetEnvServer())))
					MSExecAuto({ |x,y| MATA240(x,y) }, U_OrdAuto(aReg),3)
				Else
					MsgRun("Aguarde o processamento do documento "+ "1", "TRANSEST",{|| CursorWait(), aReg[11,2] ,CursorArrow()})
					MSExecAuto({ |x,y| MATA240(x,y) }, U_OrdAuto(aReg),3)
				EndIf
			Else
				lMsErroAuto := .F.
				_cLogSrt+="O Documento " + aReg[11,2] + " ja existe"+ _cCRLF

			EndIf

			cFilAnt := _cFilBf
			cErro := ""
			If lMsErroAuto
				cQuery := "UPDATE " + _cServInt + "MOVEST SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" "
				cQuery += " WHERE D_E_L_E_T_ <> '*' "
				cQuery += "  AND D3_FILIAL = '" + aReg[1,2]  + "' "
				cQuery += "  AND D3_COD = '" + aReg[2,2]  + "' "
				cQuery += "  AND D3_DOC = '" + aReg[11,2]  + "' "
				cQuery += "  AND D3_TM = '" + aReg[9,2]  + "' "
				TCSQLExec (cQuery)

				_cLogSrt+=cQuery+ _cCRLF
			Else
				cQuery := "UPDATE " + _cServInt + "MOVEST SET IMPORT = 'S', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" "
				cQuery += " WHERE D_E_L_E_T_ <> '*' "
				cQuery += "  AND D3_FILIAL = '" + aReg[1,2]  + "' "
				cQuery += "  AND D3_COD = '" + aReg[2,2]  + "' "
				cQuery += "  AND D3_DOC = '" + aReg[11,2]  + "' "
				cQuery += "  AND D3_TM = '" + aReg[9,2]  + "' "
				TCSQLExec (cQuery)
				_cLogSrt+=cQuery + _cCRLF
			Endif

			_cLogSrt+="************************************************************************************************"+ _cCRLF
			For _nZ := 1 to len(aReg)

				cNovo:=ConvType(aReg[_nZ,2],60,2)

				_cLogSrt+=  aReg[_nZ,1] + " :" + cNovo + _cCRLF
			Next _nZ
			_cLogSrt+="************************************************************************************************"+ _cCRLF
			U_LOGNOVO (cDir,cNome+ aReg[11,2],_cLogSrt)
			_cLogSrt=""
		Next _nY
	EndIf


	RestArea(aArea)
	If LockByName("Mov_EST_PROD",.F.,.F.,.T.)
		UnLockByName("TRS_MOVEST_PROD_",.F.,.F.,.T.)
	EndIf
	/*If nHdl > 0
	conout("LIBEROU -  FB101EST")
	U__Sem101FAT(nHdl)
	nHdl := 0
	Endif*/


	//	ErrorBlock(oLastError)
	//RECOVER
	If _cLogInt<>""
		_cLogInt += _cLogSrt + _cCRLF //+ oLastError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""
	EndIf



//ErrorBlock(oLastError)


Static Function ConvType(xValor,nTam,nDec)

	Local cNovo := ""
	DEFAULT nDec := 0
	DEFAULT nTam := 60
	Do Case
		Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))
		Else
			cNovo := "0"
		EndIf
		Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
		Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf

		cNovo := AllTrim(NoAcento(SubStr(xValor,1,nTam)))
	EndCase
	Return(cNovo)
Return NIL

