#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB102PCP บAutor ณClaudio H. Ferreira	   ณData ณ  28/10/15  บฑฑ
ฑฑณUnidade   ณ TRS              ณ Contato ณclaudio.henrique@totvs.com.br  ณฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao de ordem de producao                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB102PCP()
	Private cError      := ""
	Private cDir:=""
	Private cNome:="FB102PCP"
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})


	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()



	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		alert("##Iniciando Processo de gera็ใo de ordem de producao  - FB102PCP")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'PCP'  TABLES 'SF1,SD1,SA1,SA2,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SF2,SD2,SE1,SE2'
		PROCESSA()
	Else
		MsAguarde({|| PROCESSA()}, "Aguarde...", "Processando Registros...")

	EndIf


Return
Static  Function PROCESSA()
	Local cDB
	Local bRet  := .T.
	Local aLogs := {}
	Local aLogA := {}
	Local aMata650 := {}
	Local _nRecno	:= nil
	Local cFilBkp //:= cFilAnt
	Local cErro := ""
	Local cQuery2 := ""
	Local cQuery3 := ""
	Local _cDatabase := ""
	Local aOPsFeitas := {}
	Local nAtual := 0
	Local nTotal := 0
	Local cMailLog := ""



	BEGIN SEQUENCE
		cMailLog := Alltrim(GetMv("MV_MAILPCP"))
		cFilBkp := cFilAnt

		If GetMV("MV_BASEINT") == "P"
			cDB := "IntegracaoServer.dbo."
			nHdl := U__Sem101FAT("Ord_PRod_PROD")
			If nHdl == 0
				alert(" OP - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif
		Else
			cDB := "IntegracaoServer_Prototipo.dbo."
			nHdl := U__Sem101FAT("Ord_PRod_PROT")
			If nHdl == 0
				//alert("OP - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif
		EndIf

		_cDatabase := cDB + "ORDEMPROD"

		cQuery := "SELECT   * FROM "+ cDB + "ORDEMPROD" + " SC2 " + CRLF
		cQuery += " WHERE SC2.D_E_L_E_T_ <> '*' "
		// Alterado, pois a OP sera importada antes das movimentacoes (SD3) - Bruno TRS - 07/03/2016
		cQuery += " AND SC2.IMPORT = 'N' "
		cQuery += " ORDER BY SC2.C2_FILIAL, SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN"
		_cLogInt+="EXECUTANDO CONSULTA NA TABELA ORDEMPROD" + CRLF

		_cLogInt+=cQuery+ CRLF
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "OTRB", .F., .T.)

		nTotal := GETQT(cDB)


		Do While !OTRB->(EoF())

			_nRecno :=  OTRB->R_E_C_N_O_
			_cLogInt+="R_E_C_N_O_ ENCONTRADO " + cValToChar(_nRecno) + CRLF
			// Alterado, pois a OP sera importada antes das movimentacoes (SD3) - Bruno TRS - 07/03/2016
			//If OTRB->IMPORT == "S"
			//	AADD(aOPsFeitas, {OTRB->C2_FILIAL,PADR(OTRB->C2_NUM + OTRB->C2_ITEM + OTRB->C2_SEQUEN,13," ")})
			//Else

			dbSelectArea("SC2")
			SC2->(dbSetOrder(1))

			lMsErroAuto := .F.
			nAtual++

			If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))

			Else
			MsProcTxt("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

			EndIf

			_cLogInt+="Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "..."+ CRLF
			aMata650 := {{'C2_NUM',     OTRB->C2_NUM,		NIL},;
			{'C2_ITEM',     OTRB->C2_ITEM,		NIL},;
			{'C2_SEQUEN',   OTRB->C2_SEQUEN,	NIL},;
			{'C2_PRODUTO',  PADR(OTRB->C2_PRODUTO,15,' '), 	NIL},;
			{'C2_LOCAL',    OTRB->C2_LOCAL, 	NIL},;
			{'C2_QUANT',    OTRB->C2_QUANT,  	NIL},;
			{'C2_UM',	    OTRB->C2_UM,  	    NIL},;
			{'C2_STATUS',	OTRB->C2_STATUS,    NIL},;
			{'C2_DATPRI',   StoD(OTRB->C2_DATPRI),   	NIL},;
			{'C2_EMISSAO',  StoD(OTRB->C2_EMISSAO),   NIL},;
			{'AUTEXPLODE',  "S",        		NIL},;
			{'C2_DATPRF',   CtoD("30/09/"+AllTrim(SubStr(OTRB->C2_EMISSAO,1,4))),  	'.T.'}}
			_cLogInt+="*************************************************************************" + CRLF
			_cLogInt+="C2_ITEM:"   +  cValToChar(OTRB->C2_ITEM) + CRLF
			_cLogInt+="C2_SEQUEN:"   +  cValToChar(OTRB->C2_SEQUEN) + CRLF
			_cLogInt+="C2_PRODUTO:"   +  cValToChar(OTRB->C2_PRODUTO) + CRLF
			_cLogInt+="C2_LOCAL:"   +  cValToChar(OTRB->C2_LOCAL) + CRLF
			_cLogInt+="C2_QUANT:"   +  cValToChar(OTRB->C2_QUANT) + CRLF
			_cLogInt+="C2_EMISSAO:"   + cValToChar( OTRB->C2_EMISSAO) + CRLF
			_cLogInt+="*************************************************************************" + CRLF
			BEGIN TRANSACTION
				cFilAnt := OTRB->C2_FILIAL
				_cLogInt+="MsExecAuto({|x,y| Mata650(x,y)}" + CRLF
				MsExecAuto({|x,y| Mata650(x,y)}, aclone(u_ordAuto(aMata650)), 3)

				If lMsErroAuto
					ConOut("##Iniciando processo de importa็ใo")
					_cLogInt+="##Iniciando processo de importa็ใo" + CRLF
					MostraErro("\LogIntg\","ERRO_fb102pcp.txt")

					FT_FUse()

					If !Empty(AllTrim(cErro))
						_cLogInt+="MsExecAuto ERRO	"+ CRLF
						_cLogInt+=cErro+ CRLF

					EndIf

					DisarmTransaction()



				Else
					AADD(aOPsFeitas, {OTRB->C2_FILIAL,PADR(OTRB->C2_NUM + OTRB->C2_ITEM + OTRB->C2_SEQUEN,13," ")})

				Endif

			END TRANSACTION

			_nRet	:= 0
			Begin Transaction

				If lMsErroAuto
					//ATUALIZAวรO DO FLAG DA TABELA DE INTEGRACAO
					_cLogInt+="ATUALIZAวรO DO FLAG DA TABELA DE INTEGRACAO PARA E" + CRLF

					_nRet := TCSQLEXEC("UPDATE "+_cDatabase+" SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'";
					+" WHERE C2_FILIAL = '" + OTRB->C2_FILIAL + "' AND C2_NUM = '"+ OTRB->C2_NUM+ "' AND C2_ITEM = '" + OTRB->C2_ITEM + "' AND C2_SEQUEN = '" + OTRB->C2_SEQUEN + "' AND IMPORT = 'N' " )
					//	alert('update pra erro')
				Else
					_cLogInt+="ATUALIZAวรO DO FLAG DA TABELA DE INTEGRACAO PARA S " + CRLF
					_nRet := TCSQLEXEC("UPDATE "+_cDatabase+" SET IMPORT = 'S', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'";
					+" WHERE C2_FILIAL = '" + OTRB->C2_FILIAL + "' AND C2_NUM = '"+ OTRB->C2_NUM + "' AND C2_ITEM = '" + OTRB->C2_ITEM + "' AND C2_SEQUEN = '" + OTRB->C2_SEQUEN + "' AND IMPORT = 'N' " )
					//	alert('update pra correto')
				Endif

				if _nRet < 0
					_cLogInt+="ERRO NO UPDATE TABELA DE INTEGRACAO" + CRLF

					DisarmTransaction()



				Endif

			End transaction



			cErro := ""


			OTRB->(dbSkip())

		EndDo

		cFilAnt := cFilBkp





		If Len(aOPsFeitas) > 0
			_cLogInt+="CHAMANDO FUNวรO U_FB103PCP"	+ CRLF

			U_FB103PCP(aOPsFeitas,cDB)
			_cLogInt+="CHAMANDO FUNวรO U_FB105PCP"	+ CRLF
			U_FB105PCP(aOPsFeitas,cDB)

		Else
			aOPsFeitas:={}
			cQuery := ""
			cQuery +=  "SELECT MOVEST.D3_FILIAL, "
			cQuery +=  "SUBSTRING(MOVEST.D3_OP,1,6) as C2_NUM, "
			cQuery +=  "SUBSTRING(MOVEST.D3_OP,7,2) as C2_ITEM, "
			cQuery +=  "SUBSTRING(MOVEST.D3_OP,9,3) as C2_SEQUEN "
			cQuery +=  "from "+ cDB + "MOVEST "
			cQuery +=  "INNER JOIN "+ cDB + "ORDEMPROD "
			cQuery +=  "ON ORDEMPROD.C2_NUM = SUBSTRING(MOVEST.D3_OP,1,6) "
			cQuery +=  "AND ORDEMPROD.C2_ITEM = SUBSTRING(MOVEST.D3_OP,7,2) "
			cQuery +=  "AND ORDEMPROD.C2_SEQUEN = SUBSTRING(MOVEST.D3_OP,9,3) "
			cQuery +=  "AND ORDEMPROD.C2_FILIAL = MOVEST.D3_FILIAL "
			cQuery +=  "INNER JOIN SC2010 "
			cQuery +=  "ON ORDEMPROD.C2_NUM = SC2010.C2_NUM "
			cQuery +=  "AND ORDEMPROD.C2_ITEM = SC2010.C2_ITEM "
			cQuery +=  "AND ORDEMPROD.C2_SEQUEN = SC2010.C2_SEQUEN "
			cQuery +=  "AND ORDEMPROD.C2_FILIAL = SC2010.C2_FILIAL "
			cQuery +=  "AND SC2010.D_E_L_E_T_ = '' "
			cQuery +=  "WHERE MOVEST.IMPORT = 'N' "
			cQuery +=  "AND ORDEMPROD.IMPORT = 'S' "
			cQuery +=  "GROUP BY MOVEST.D3_FILIAL, MOVEST.D3_OP "

			If Select("TMP") > 0
				TMP->(DbCloseArea())

			EndIf
			cQuery := ChangeQuery(cQuery)
			DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.F.,.T.)


			DbSelectArea("TMP")



			While !TMP->(EOF())

				AADD(aOPsFeitas, {TMP->D3_FILIAL,PADR(TMP->C2_NUM + TMP->C2_ITEM + TMP->C2_SEQUEN,13," ")})
				TMP->(dbSkip())

			EndDo

			If Select("TMP") > 0
				TMP->(DbCloseArea())

			EndIf

			U_FB103PCP(aOPsFeitas,cDB)
			_cLogInt+="CHAMANDO FUNวรO U_FB105PCP"	+ CRLF
			U_FB105PCP(aOPsFeitas,cDB)

		EndIf

		If nHdl > 0
			//alert("LIBEROU")
			U__Sem101FAT(nHdl)
			nHdl := 0
		Endif

		ErrorBlock(oLastError)
		RECOVER


		_cLogInt+=_cGravaErr
		_cLogInt+=cErro
		_cLogInt+=cError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return
Static  Function GETQT(cDB)
	Local Ret :=0
	_cDatabase := cDB + "ORDEMPROD"

	cQuery := "SELECT  COUNT(*) AS C FROM "+ cDB + "ORDEMPROD" + " SC2 " + CRLF
	cQuery += " WHERE SC2.D_E_L_E_T_ <> '*' "

	cQuery += " AND SC2.IMPORT = 'N' "
	TCQUERY cQuery new Alias _TRC

	DbSelectArea("_TRC")
	_TRC->(dbgoTop())

	Ret:=_TRC->C

Return	Ret

