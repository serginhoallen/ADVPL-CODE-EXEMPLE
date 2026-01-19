#include "Protheus.ch"
#include "Rwmake.ch"
#include "TbIconn.ch"
#include "TopConn.ch"
#INCLUDE "TOPCONN.CH"
#include "Fileio.ch"

Static cTitWebSrv := "WebService - Síntese"

User Function FS105WS(xParam,lMSG,oWSSNT)
	Local  aTRB     := getArea()
	Local   nHdl         := 0
	Private aErrorWF   := {}
	Private aParamWS   := {}
	Private lAuto      := .T.
	Private cXml       := ""
	Private aParam     := {}
	Private lMensag    := .T.
	Private cCodCot:= ""
	Default lMsg        := .T.
	lMensag := lMsg
	// -- PREPARA AMBIENTE PARA SCHEDULE
	// u_lfconout("",3)  // inicia log para upload de respostas
	if Valtype(xParam) == "A"
		RpcSetType(3)
		RpcSetEnv(XParam[1],XParam[2],,,"FAT")
		Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
		// -- validacao de semaforo
		//nHdl := u_Sem006Apoio("dowload_cotacoes_respostas_apoio"+xParam[1])
		IF nHdl == 0
			u_lfCONOUT("upload de respostas cotacoes APOIO ja em uso")
			u_lfconout(,0) // desliga log de processo
			RpcClearEnv()
			Return
		endif
	elseif Valtype(xParam) == "C"
		cCodCot := xParam
	endif
	// -- seleciona alias de cabecalho de cota
	dbselectarea("SZ7")
	dbSetOrder(2)
	// -- seleciona alias de item de cotacao
	dbselectarea("SZ8")
	dbSetOrder(2)
	dbgotop()
	if !empty(cCodCot)
		lAuto := .F.
	endif
	///
	///   FAZER CONSUMO WSOBTERCLIENT .
	///

	if U_VLDWSS(@oWSSNT)
		dbselectarea('SZ7')
		dbSetOrder(2) // FILIAL+COD
		if !lAuto
			u_lfCONOUT("modo resposta unica")
			if SZ7->(msSeek( xFilial("SZ7")+cCodCot))
				// -- alteracao
				if SZ7->Z7_UPLOAD == "S"
					// -- caso seja alteracao de resposta
					if SZ7->(!EMPTY(Z7_DTALTER) .and. !EMPTY(Z7_HRALTER))
						u_lfCONOUT("Alteracao da cotacao "+sz7->z7_codbion)
					else
						u_lfCONOUT("Resposta para cotacao "+sz7->z7_codbion)
					endif
				else
					u_lfCONOUT("Resposta para cotacao "+sz7->z7_codbion)
				endif
				if SZ7->Z7_STATUS == "3"
					// ######################################################################
					// ### AJUSTE SINTESE _ ASSIS 03/2023
					// ######################################################################
					// AJUSTE PARA DEIXAR CAIXA PRETA
					enviaws(@oWSSNT)
				endIf
			endIf
		else
			u_lfCONOUT("modo resposta automatica")
			// -- seleciona cotacoes aptas para resposta automatica
			cQuery := "SELECT *"+ CRLF
			cQuery += " FROM " + retSQLTab('SZ7')+ CRLF
			cQuery += " WHERE "+ RetSqlCond('SZ7')+ CRLF
			cQuery += " AND (Z7_UPLOAD='S' OR Z7_STATUS='3')"+ CRLF
			cQuery += " AND Z7_ORIGEM='S'"
			// -- cria arquivo fisico da tabela de cotacoes
			TCQUERY cQuery NEW ALIAS "COT"
			COT->(dbgotop())
			//SZ7->(dbgotop())
			While !COT->( EOF())
				// -- posiciona na cotacao correspondente
				COT->(dbGoTo(COT->R_E_C_N_O_))
				// -- alteracao
				if SZ7->Z7_UPLOAD == "S"
					// -- caso seja alteracao de resposta
					if !EMPTY(SZ7->Z7_DTALTER) .and. !EMPTY(SZ7->Z7_HRALTER)
						u_lfCONOUT("Alteracao da cotacao "+sz7->z7_codbion)
					else
						u_lfCONOUT("Resposta para cotacao "+sz7->z7_codbion)
					endif
				else
					u_lfCONOUT("Resposta para cotacao "+sz7->z7_codbion)
				endif
				if SZ7->Z7_STATUS == "3"
					// ######################################################################
					// ### AJUSTE SINTESE _ ASSIS 03/2023
					// ######################################################################
					// AJUSTE PARA DEIXAR CAIXA PRETA
					enviaws(@oWSSNT)
				endIf
				COT->(dbSkip())
			EndDo
		endIf
		// -- caso ocorra erro no percurso, enviará e-mail
		if len(aErrorWF)>0
			wfError(aErrorWF)
		endIf
		If nHdl > 0
			u_Sem006(nHdl)
			nHdl := 0
		Endif
		RestArea(aTRB)
		// -- PREPARA AMBIENTE PARA SER
		if Valtype(xParam) == "A"
			RpcClearEnv()
		endif
		u_lfCONOUT("FIM")
		u_lfconout(,0) // desliga log de processo
	else
		FWAlertError("Problemas , Operação não foi executada ", cTitWebSrv )
	endif
Return Nil


static function enviaws(oWSSNT)
	// ######################################################################
	// ### AJUSTE SINTESE _ ASSIS 03/2023
	// ######################################################################
	// DEIXAR CAIXA PRETA
	Local lGeraEmail := .F.
	Local nStatus    := -1
	if empty(SZ7->Z7_ULTERR)
		reclock("SZ7",.F.)
		SZ7->Z7_ULTERR := time()
		SZ7->Z7_DTERR  := date()
		MsUnlock()
	endif
	// -- gera xml para todas as cotacoes pendentes de upload.
	c_Xml := U_FS110FAT(SZ7->Z7_COD,oWSSNT:clogin)
	oWSSNT:cxml :=c_Xml
	if len(alltrim(oWSSNT:cxml)) > 0
		oWSSNT:EnviarOfr()
		if (oWSSNT:lOperacaoOK )
			nStatus  := 0
		endif	
		if nStatus < 0
			cMsg     := alltrim(oWSSNT:cErro)
			if !lAuto .and. lMensag
				FWAlertWarning(cMsg, cTitWebSrv + " - Resposta - Enviar Oferta " )
				if "resposta para alterar"$cMsg
					if MsgNoYes("Deseja Reenviar como PRIMEIRA RESPOSTA ?", "Primeira Resposta Não Localizada no Site")
						Reclock("SZ7",.F.)
						SZ7->Z7_STATUS := '3'
						SZ7->Z7_DTALTER:= ctod("")
						SZ7->Z7_HRALTER:= ""
						SZ7->Z7_UPLOAD := ''
						msUnlock()
						FWAlertWarning("Repita o envio.", cTitWebSrv+ "  Resposta - Enviar Oferta " )
					endif
				endif
				//-----------------------------------
			endif
			if lGeraEmail
				// -- adiciona erro a lista de erros
				aAdd(aErrorWF,{SZ7->Z7_CODBION,cData,cMsg})
				// -- guarda a ocorrencia do ultimo erro com a cotacao
				reclock("SZ7",.F.)
				SZ7->Z7_ULTERR := time()
				SZ7->Z7_DTERR  := date()
				MsUnlock()
			endIf
		elseif nStatus == 0
			cMsg := " Não Foi executado nenhuma operação, Conexao OK, mas os dados retornoados não podem serrem tratados"
			FWAlertWarning(cMsg, cTitWebSrv+" - Resposta - Enviar Oferta " )
		elseif nStatus > 0
			if !lAuto .and. lMensag
				FWAlertInfo("Cotação respondida com sucesso!",  cTitWebSrv+ " Resposta - Enviar Oferta ")
			endIf
			// -- muda status da cotacao
			Reclock("SZ7",.F.)
			SZ7->Z7_STATUS := '4'
			SZ7->Z7_DTALTER:= date()
			SZ7->Z7_HRALTER:= time()
			SZ7->Z7_UPLOAD := 'S'
			msUnlock()
		EndCase
	endif
return




// -- funcao para envio de worwflow quando houver erro de ws
static function wfError(aErrorWF)
	Local cDescri  := "Gera email de erro de resposta de cotacao"
	Local cEmail  := 'ti@medlive.com.br; cmachado@medlive.com.br'
	Local cSubject := "Erro no Upload de Cotação"
	Local oProcess := Nil
	Local oHTML    := Nil
	local _nx      :=0
	local aItens   :={}
	SetPrvt("oFont1","oDlg1","oLBox1","oBtn1")
	// -- inicia processo que ira gerar email automatico
	oProcess := TWFProcess():New( "FB105WS", cDescri)
	oProcess:NewTask(cDescri , "\workflow\Fontes\FB105WS.htm" )
	// -- preenche dados de email a ser enviado
	oProcess:cSubject := cSubject
	oHTML :=oProcess:oHTML
	oHtml:ValByName( "cTitulo",EncodeUTF8(cSubject))
	// -- percorre array de erros para compor a grade de erros
	for _nX:= 1 to len(aErrorWF)
		aAdd( ( oHTML:ValByName( "t1.1" ) ), EncodeUTF8(aErrorWF[_nX,1]) )                   // 10    codbion
		aAdd( ( oHTML:ValByName( "t1.2" ) ), EncodeUTF8(SZ7->Z7_COD) )   // 6     cod totvs
		aAdd( ( oHTML:ValByName( "t1.3" ) ), EncodeUTF8(aErrorWF[_nX,2]) )                   // 8/10  data
		aAdd( ( oHTML:ValByName( "t1.4" ) ), EncodeUTF8(aErrorWF[_nX,3]) )                   // LIVRE erro
	next _nX
	// -- envia email
	oProcess:cTo := cEmail  //Coloque aqui o destinatario do Email.
	cID := oProcess:Start("\workflow\copia")
	oProcess:Free()
	//**************************************************
	if !isblind()
		aItens:={padl('Apoio',len(aErrorWF[1,1]                ))+" | "+;
			padl('Totvs'  ,len(SZ7->Z7_COD))+" | "+;
			padl('Data'   ,len(aErrorWF[1,2]                ))+" | "+;
			padl('Erro'   ,len(aErrorWF[1,3]                ))}
		for _nX:= 1 to len(aErrorWF)
			aadd(aItens,aErrorWF[_nX,1]+" | "+SZ7->Z7_COD+" | "+aErrorWF[_nX,2]+" | "+aErrorWF[_nX,3])
		next _nX
		oFont1     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
		oDlg1      := MSDialog():New( 092,232,564,918,"Erro na transmissão APOIO",,,.F.,,,,,,.T.,,,.T. )
		oLBox1     := TListBox():New( 004,004,,aItens,328,204,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,oFont1,"",,,,,,, )
		oBtn1      := TButton():New( 212,144,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
		oDlg1:Activate(,,,.T.)
	endif
	//**************************************************
return nil

