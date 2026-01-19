#include 'protheus.ch'
#include 'tbiconn.ch'
#IFNDEF CRLF
	#DEFINE CRLF ( chr(13)+chr(10) )
#ENDIF
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: MRPSched     || Autor: Luciano Corrêa        || Data: 05/12/12  ||
||-------------------------------------------------------------------------||
|| Descrição: Execução do MRP por agendamento                              ||
||-------------------------------------------------------------------------||
|| Obs: Para otimizar a performance, configure o parâmetro MV_A710THR      ||
||      (tipo numérico), com o número de threads > 1 (conteúdo = 4, por    ||
||      exemplo). O limite máximo corresponde a 20 threads.                ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function MRPSched( aParam )

Local ParamIxb1 := .T.  //-- .T. se a rotina roda em batch, senão .F.
Local ParamIxb2 := {}
//Local aTipo	:= Nil //GetNewPar( 'ES_MRPTPPR', Nil )	// Array contendo Tipos  de produtos a serem considerados (se Nil, assume padrao)
//Local aGrupo	:= Nil //GetNewPar( 'ES_MRPTPGR', Nil )	// Array contendo Grupos de produtos a serem considerados (se Nil, assume padrao)
Local cIni
Local cFim
Private c_Emp    := aParam[1] //Empresa
Private c_Filial := aParam[2] //Filial

//cEmpAnt := '01'
//cFilAnt := '030001'
//cFilAnt := '020001'
//Prepare Environment Empresa cEmpAnt Filial cFilAnt Modulo 'PCP'

Prepare Environment Empresa c_Emp Filial c_Filial Modulo 'PCP'

aAdd(PARAMIXB2,GetNewPar( 'ES_MRPTPER', 1 ))        //-- Tipo de periodo 1=Diario; 2=Semanal; 3=Quinzenal; 4=Mensal; 5=Trimestral; 6=Semestrala
aAdd(PARAMIXB2,GetNewPar( 'ES_MRPQPER', 30 ))       //-- Quantidade de periodos
aAdd(PARAMIXB2,GetNewPar( 'ES_MRPCPV' , .t. ))      //-- Considera Pedidos em Carteiraa
aAdd(PARAMIXB2,{})       							//-- Array contendo Tipos  de produtos a serem considerados   //  (se Nil, assume padrao)
aAdd(PARAMIXB2,{})       							//-- Array contendo Grupos de produtos a serem considerados   //  (se Nil, assume padrao)
aAdd(PARAMIXB2,GetNewPar( 'ES_MRPGERA', .t. ))      //-- Gera/Nao Gera OPs e SCs depois do calculo da necessidade.
aAdd(PARAMIXB2,GetNewPar( 'ES_MRPLOG' , .t. ))      //-- Indica se monta log do MRP
aAdd(PARAMIXB2,"000001")  							//-- Numero da Op Inicial             


//****************************//* Monta a Tabela de Tipos  * //****************************
dbSelectArea("SX5")
dbSeek(xFilial("SX5")+"02")
Do While (X5_FILIAL == xFilial("SX5")) .AND. (X5_TABELA == "02") .and. !Eof()	
	
	cCapital := OemToAnsi(Capital(X5Descri()))	
	AADD(PARAMIXB2[4],{.T.,SubStr(X5_chave,1,2)+" "+cCapital})	
	dbSkip()
EndDo

//****************************//* Monta a Tabela de Grupos * //****************************
dbSelectArea("SBM")
dbSeek(xFilial("SBM"))
AADD(PARAMIXB2[5],{.T.,Criavar("B1_GRUPO",.F.)+" "+"Grupo em Branco"})
Do While (BM_FILIAL == xFilial("SBM")) .AND. !Eof()	

	cCapital := OemToAnsi(Capital(BM_DESC))	
	AADD(PARAMIXB2[5],{.T.,SubStr(BM_GRUPO,1,4)+" "+cCapital})	
	dbSkip()
EndDo  

Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - Iniciando job...' )
Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - cUserName = [' + cUserName + ']' )
Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - GetEnvServer() = [' + GetEnvServer() + ']' )
Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - cEmpAnt = [' + cEmpAnt + ']' )
Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - cFilAnt = [' + cFilAnt + ']' )

cIni	:= DtoC( Date() ) + ' ' + Time() + ' h'

//MATA710A( lBatch, { nTipoPer, nPeriodos, lPedidos,,, lGeraOpSc, lLogMRP, cNumOpDig } )
MATA710(PARAMIXB1,PARAMIXB2)

Conout( 'MRPSched ' + DtoC( Date() ) + ' ' + Time() + ' h - Finalizando job...' )

cFim	:= DtoC( Date() ) + ' ' + Time() + ' h'

MRPMail( cIni, cFim )

Reset Environment

Return

********************************************************************************
Static Function MRPMail(cIni, cFim)

Local cServer	:= GetMV( 'MV_RELSERV' )
Local cUser		:= GetMV( 'MV_RELACNT' )
Local cPass		:= GetMV( 'MV_RELPSW' )
Local lAuth		:= GetMV( 'MV_RELAUTH' )
//Local cTo		:= GetNewPar( 'ES_MRPMAIL', 'mtarasconi@totvs.com.br;w.cunha@argosguindastes.com.br;e.govea@argosguindastes.com.br;e.krech@argosguindastes.com.br')
Local cTo		:= GetNewPar( 'ES_MRPMAIL', 'w.cunha@argosguindastes.com.br;e.govea@argosguindastes.com.br;e.krech@argosguindastes.com.br')
Local cSubject	:= 'Log de Processamento do MRP'
Local cHtml		:= ''
Local nI
Local lResult	:= .f.
Local cError

cHtml += '<html>' + CRLF

cHtml += '<head>' + CRLF
cHtml += '<title>Log de Processamento do MRP</title>' + CRLF
cHtml += '</head>' + CRLF

cHtml += '<body bgcolor=white text=black >' + CRLF

cHtml += '<h2>MRP executado automaticamente.</h2>' + CRLF
cHtml += '<br></a>' + CRLF
cHtml += '<br>Início: ' + cIni + '</a>' + CRLF
cHtml += '<br>Fim: ' + cFim + '</a>' + CRLF
cHtml += '<br>Usuário: ' + cUserName + '</a>' + CRLF
cHtml += '<br>Ambiente: ' + GetEnvServer() + '</a>' + CRLF
cHtml += '<br>Empresa: ' + cEmpAnt + '</a>' + CRLF
cHtml += '<br>Filial: ' + cFilAnt + '</a>' + CRLF
//cHtml += '<br>Parâmetros:</a>' + CRLF
//For nI := 1 to 30
	
//	cHtml += '<br>mv_par' + StrZero( nI, 2 ) + ': ' + &( 'mv_par' + StrZero( nI, 2 ) ) + '</a>' + CRLF
	
//Next nI
cHtml += '<br></a>' + CRLF
cHtml += '<br>E-mail enviado automaticamente pelo sistema TOTVS Protheus em ' + DtoC( dDataBase ) + ' às ' + Time() + ' h </a>' + CRLF
cHtml += '</body></html>' + CRLF

// conectando-se com o servidor de e-mail
CONNECT SMTP SERVER cServer ACCOUNT cUser PASSWORD cPass RESULT lResult

// fazendo autenticacao 
If lResult .And. lAuth
	
	lResult := MailAuth( cUser, cPass )
	If !lResult
		
		lResult := QADGetMail() // funcao que abre uma janela perguntando o usuario e senha para fazer autenticacao
	EndIf
EndIf

If !lResult
	GET MAIL ERROR cError
	//MsgAlert( 'Erro de Autenticacao no Envio de e-mail: ' + cError, cSubject )
	Conout( 'Erro de Autenticacao no Envio de e-mail: ' + cError )
	Return
EndIf

Conout( 'Send Mail cHtml ' + cHtml )

SEND MAIL FROM cUser TO cTo SUBJECT cSubject BODY cHtml FORMAT TEXT RESULT lResult

If ! lResult
	GET MAIL ERROR cError
	//MsgAlert( 'Erro de Autenticacao no Envio de e-mail: ' + cError, cSubject )
	Conout( 'Erro de Autenticacao no Envio de e-mail: ' + cError )
EndIf

DISCONNECT SMTP SERVER

Return