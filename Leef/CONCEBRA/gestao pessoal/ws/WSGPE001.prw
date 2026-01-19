#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ WsGpe001 ณ Autor ณ Diego Bueno           ณ Data ณ 03/04/18 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLocacao   ณ GWAYA            ณContato ณ diego@gwaya.com                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Integracao Protheus x Woli.                                ณฑฑ
ฑฑณ          ณ                                      			          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                      				                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ NIL                                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAplicacao ณ SIGAGPE                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMenu      ณ Miscelanea / Especificos / Integracao WOLI                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ TRIUNFO CONCEBRA                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista Resp.ณ  Data  ณ Bops ณ Manutencao Efetuada                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

#DEFINE CARGO           '1'
#DEFINE HIERARQUIA      '2'
#DEFINE ALUNO           '3'
#DEFINE DESATIVAALUNO   '4'
#DEFINE CURSOS          '5'
#DEFINE LOGS            '6'
#DEFINE ALUNOINDIVIDUAL '7'

User Function WsGpe001

	Local aCores    := {{ "ZW_STATUS",'ENABLE'}, {"!ZW_STATUS",'DISABLE'} }

	local lWLAtivo := getmv("MV_XWLATI",,.F.)

	Private cCadastro := "Integracao WOLI"

	Private aRotina   := { {"Pesquisar","AxPesqui",0,1} ,;
	{"Visualizar","AxVisual",0,2} ,;
	{"Autenticar","Processa( {|| u_fToken(.T.) }, 'Aguarde', 'Auth',.F.)",0,3} ,;
	{"Fun็๕es","Processa( {|| u_fWLCargos() }, 'Aguarde', 'Enviando cadastro de Fun็๕es...',.F.)",0,3} ,;
	{"Cadastra Alunos","Processa( {|| u_fWLAlunos() }, 'Aguarde', 'Enviando informa็๕es do Funcionarios...',.F.)",0,3} ,;  
	{"Matricula Aluno","Processa( {|| u_WsGpe01D() }, 'Aguarde', 'Matriculando aluno...' + SRA->RA_MAT + ' - ' + AllTrim(SRA->RA_NOME)  ,.F.)",0,3},;   
	{"Desativa Aluno","Processa( {|| u_WsGpe01G() }, 'Aguarde', 'Desativando aluno...' + SRA->RA_MAT + ' - ' + AllTrim(SRA->RA_NOME)  ,.F.)",0,3} ,;
	{"Sincronizar Cursos","Processa( {|| u_WsGpe01E() }, 'Aguarde', 'Obtendo Cursos Disponiveis...',.F.)",0,3} ,;
	{"Consulta Logs","Processa( {|| u_WsGpe01F() }, 'Aguarde', 'Obtendo Logs do erro ...',.F.)",0,3} }                                                               
	/*{"Hierarquia","Processa( {|| u_WsGpe01B() }, 'Aguarde', 'Enviando informa็๕es da Empresa...',.F.)",0,3} */

	Private cDelFunc := ".F." // Validacao para a exclusao. Pode-se utilizar ExecBlock
	Private cString := "SZW"

	if lWLAtivo
		Aviso("Rotina Desabilitada!","Nova versao da integracao WOLI ja esta em producao por favor utilizar novas rotinas.",{"Fechar"},1)
		return
	endif

	dbSelectArea(cString)
	dbSetOrder(1)
	mBrowse( 6,1,22,75,cString,,,,,,aCores )

Return NIL

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01A       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envia Fun็๕es da Concebra para WOLI.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01A
	Local oWsWoli   := WSWoli():New()
	Local cResposta := '' 
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local oCargo    
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)

	if ! Pergunte("WSGPE01A",.T.)
		Return
	endif

	DbSelectArea("SRJ")
	SRJ->(DbSetOrder(1))
	SRJ->(DbGoTop())
	SRJ->(DbSeek(xFilial("SRJ") + mv_par01,.T. ))
	While  ! SRJ->(EOF()) .And. SRJ->RJ_FUNCAO >= mv_par01 .And. SRJ->RJ_FUNCAO <= mv_par02

		cCargo := SRJ->RJ_FUNCAO

		oCargo  			  := JsonObject():new()
		oCargo["cod_externo"] := AllTrim(SRJ->RJ_FUNCAO)
		oCargo["nome_cargo"]  := AllTrim(SRJ->RJ_DESC)
		oCargo["abreviatura"] := AllTrim(Posicione("SQ3",1,xFilial("SQ3") + SRJ->RJ_CARGO,"Q3_DESCSUM" ))	
		cEnvio := oCargo:toJson() 		  
		//	MemoWrite("C:\temp\cargo.txt",oWsWoli:ccargo)	
		FreeObj(oCargo)

		oWsWoli:ccargo := cEnvio
		If oWsWoli:importacaoCargo()
			lOk  	  := .T.
			cResposta := oWsWoli:cimportacaoCargoResult 
		Else
			lOk  	  := .F.
			cResposta := GetWSCError()
		Endif

		u_WsGpeGrava( CARGO, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat )

		SRJ->(DbSkip())
	End

	FreeObj(oWsWoli)
Return


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01B       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envia Hiraquia ( filiais) da Concebra para WOLI.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01B
	Local oWsWoli   := WSWoli():New()
	Local cResposta := '' 
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local oHierarquia    
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)

	DbSelectArea("SM0")
	SM0->(DbSetOrder(1))
	SM0->(DbGoTop())

	ProcRegua(SM0->(Reccount()) )

	While  ! SM0->(EOF())

		IncProc("Processando empresa: " + SM0->M0_CODIGO + SM0->M0_CODFIL + " - " + SM0->M0_NOMECOM)

		cCodEmp := SM0->M0_CODIGO
		cCodFil := SM0->M0_CODFIL

		oHierarquia  		               := JsonObject():new()
		oHierarquia["cnpj"]                := AllTrim(SM0->M0_CGC )
		oHierarquia["razao_social"]        := AllTrim(SM0->M0_NOMECOM )
		oHierarquia["nome_empresa"]        := AllTrim(SM0->M0_NOME )
		oHierarquia["endereco_empresa"]    := AllTrim(SM0->M0_ENDCOB )
		oHierarquia["cidade_empresa"]      := AllTrim(SM0->M0_CIDCOB )
		oHierarquia["estado_empresa"]      := AllTrim(SM0->M0_ESTCOB )
		oHierarquia["telefone_empresa"]    := AllTrim(SM0->M0_TEL )
		oHierarquia["id_empresa_externo"]  := AllTrim(SM0->M0_CODIGO )
		oHierarquia["id_empresa_externo2"] := AllTrim(SM0->M0_CODFIL )
		oHierarquia["Pais"]                := "Brasil"									
		cEnvio := oHierarquia:toJson() 		  
		//	MemoWrite("C:\temp\hierarquia.txt",cEnvio)	
		FreeObj(oHierarquia)

		oWsWoli:chierarquia3 := cEnvio
		If oWsWoli:importacaoHierarquia3()
			lOk  	  := .T.
			cResposta := oWsWoli:cimportacaoHierarquia3Result 
		Else
			lOk  	  := .F.
			cResposta := GetWSCError()
		Endif

		u_WsGpeGrava( HIERARQUIA, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat )

		SM0->(DbSkip())
	End

	FreeObj(oWsWoli)
Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01C       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envia funcionarios da Concebra para WOLI.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01C(cOrigem)
	Local oWsWoli   := WSWoli():New()
	Local cResposta := '' 
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local oAluno  
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cCurso    := ''
	Local cQry      := ''
	Local   cFilialDe  := " "
	Local 	cFilialAte  := " "
	Local	cMatriDe  	:= " "
	Local	cMatriAte   := " "
	Local 	cFuncaoDe  := " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde := " "
	Local	cCCate := " "
	Local 	dDataDe  := StoD("")
	Local 	dDataAte  := StoD("")
	Local 	cSitFol := " ("
	Local 	cCateg   := " ("
	Local cEol      := chr(13)+chr(10)	

	Default cOrigem := ''

	if Empty(cOrigem)		
		if ! Pergunte("WSGPE01C",.T.)
			Return
		endif

		cFilialDe     	:= mv_par01
		cFilialAte    	:= mv_par02
		cMatriDe  	 	:= mv_par03
		cMatriAte   	:= mv_par04
		cFuncaoDe     	:= mv_par05
		cFuncaoAte    	:= mv_par06
		cCcDe			:= mv_par07
		cCcAte			:= mv_par08	
		cDepDe  		:= mv_par09
		cDepAte 		:= mv_par10		
		dDataDe	    	:= mv_par11
		dDataAte	   	:= mv_par12

		For I := 1 To Len(AllTrim(mv_par13))
			cSitFol += "'"+SubSTr(mv_par13,I,1)+"'"
			If I <> Len(AllTrim(mv_par13))
				cSitFol += ","
			EndIf
		Next     
		cSitFol += ")"

		For I := 1 To Len(AllTrim(mv_par14))
			cCateg += "'"+SubSTr(mv_par14,I,1)+"'"
			If I <> Len(AllTrim(mv_par14))
				cCateg += ","
			EndIf
		Next         
		cCateg += ")"

	elseif cOrigem == "GPEA010" // sra esta posicionado

		cFilialDe     	:= SRA->RA_FILIAL
		cFilialAte    	:= SRA->RA_FILIAL
		cMatriDe  	 	:= SRA->RA_MAT
		cMatriAte   	:= SRA->RA_MAT
		cFuncaoDe     	:= "     "
		cFuncaoAte    	:= "ZZZZZZ"
		cCcDe			:= "         "
		cCcAte			:= "ZZZZZZZZZ"
		cDepDe  		:= "      "
		cDepAte 		:= "ZZZZZZ"		
		dDataDe	    	:= SRA->RA_ADMISSA
		dDataAte	   	:= SRA->RA_ADMISSA	
		cSitFol			:= "(' ','A','D','F','T')"
		cCateg			:= "('A','C','D','E','G','H','I','J','M','P','S','T')"

	endif

	cQry+=" SELECT    "+cEOL
	cQry+="  RA_NOME "+cEOL
	cQry+="	,RA_ENDEREC "+cEOL
	cQry+="	,RA_NUMENDE "+cEOL
	cQry+="	,RA_COMPLEM "+cEOL 
	cQry+="	,RA_BAIRRO "+cEOL
	cQry+=" ,RA_MUNICIP "+cEOL
	cQry+="	,RA_ESTADO "+cEOL
	cQry+="	,RA_CEP "+cEOL
	cQry+="	,RA_DDDFONE "+cEOL
	cQry+="	,RA_TELEFON "+cEOL
	cQry+="	,RA_EMAIL2 "+cEOL
	cQry+="	,RA_RG "+cEOL
	cQry+="	,RA_MAT "+cEOL
	cQry+="	,RA_CODFUNC "+cEOL
	cQry+="	,RA_NACIONC "+cEOL
	cQry+="	,RA_FILIAL "+cEOL
	cQry+="	,RA_ADMISSA "+cEOL
	cQry+="	,RA_NASC "+cEOL
	cQry+="	,RA_CIC "+cEOL	
	cQry+=" FROM "+RetSqlName("SRA")+" SRA "+cEOL
	cQry+=" WHERE SRA.D_E_L_E_T_ <> '*' "+cEOL	
	cQry+="		AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="		AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriATE+"'"+cEOL
	cQry+="		AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="		AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="		AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="		AND SRA.RA_DEPTO BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL 	

	if Len(cSitFol) > 4
		cQry+="		AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja nใo filtrar por Situa็ใo?","SITUAวAO NA FOLHA") 
		return
	endif   

	if Len(cCateg) > 4
		cQry+="		AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja nใo filtrar por Categoria?","CATEGORIA") 
		return
	endif		

	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	cQry+="ORDER BY SRA.RA_MAT"

	//MemoWrite("C:\temp\RGPER001.sql",cQry)
	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_NASC","D",8,0)	

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	While  ! TRB->(EOF()) 

		cCodEmp:= cEmpAnt
		cCodFil:= TRB->RA_FILIAL 
		cCargo := TRB->RA_CODFUNC
		cMat   := TRB->RA_MAT

		oAluno                   := JsonObject():new()
		oAluno["nome"]           := SubStr(AllTrim(TRB->RA_NOME),1,250)
		oAluno["endereco"]       := SubStr(AllTrim(TRB->RA_ENDEREC) + "," + AllTrim(TRB->RA_NUMENDE) + ", " +  AllTrim(TRB->RA_COMPLEM),1,250) 
		oAluno["bairro"]         := SubStr(AllTrim(TRB->RA_BAIRRO),1,100)
		oAluno["cidade"]         := SubStr(AllTrim(TRB->RA_MUNICIP),1,50)
		oAluno["estado"]         := SubStr(AllTrim(TRB->RA_ESTADO),1,2)
		oAluno["cep"]            := SubStr(AllTrim(TRB->RA_CEP),1,5)
		oAluno["telefone"]       := SubStr("(" + AllTrim(TRB->RA_DDDFONE) + ") " + AllTrim(TRB->RA_TELEFON),1,25)
		oAluno["email"]          := SubStr(AllTrim(TRB->RA_EMAIL2),1,100)
		oAluno["rg"]             := SubStr(AllTrim(TRB->RA_RG),1,50)
		oAluno["matricula"]      := SubStr(AllTrim(TRB->RA_MAT),1,10)
		oAluno["id_cargo"]       := SubStr(AllTrim(TRB->RA_CODFUNC),1,10)
		oAluno["pais"]           := SubStr(AllTrim(Posicione("CCH",1,xFilial("CCH") + TRB->RA_NACIONC ,"CCH_PAIS" )),1,2)
		oAluno["data_admissao"]  := Dtoc(TRB->RA_ADMISSA)
		oAluno["data_nascimento"]:= DtoC(TRB->RA_NASC)
		oAluno["cpf"]            := SubStr(AllTrim(TRB->RA_CIC),1,11)
		oAluno["id_filial"]      := '813' //AllTrim(SRA->RA_FILIAL)		
		oAluno["cod_regional"]   := "813"
		oAluno["cod_grupo"]      := "813"
		oAluno["deficiencia_id"] := "1"
		oAluno["situacao_id"]    := "1"

		cEnvio := oAluno:toJson() 		  	
		FreeObj(oAluno)

		oWsWoli:cAluno := cEnvio
		//MemoWrite("C:\temp\aluno.txt",cEnvio)
		If oWsWoli:importacaoAluno()
			lOk  	  := .T.
			cResposta := oWsWoli:cimportacaoAlunoResult 
		Else
			lOk  	  := .F.
			cResposta := GetWSCError()
		Endif

		u_WsGpeGrava( ALUNO, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat, cCurso , cOrigem )

		TRB->(DbSkip())

	End

	TRB->(DbCloseArea())
	FreeObj(oWsWoli)

Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01D       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Matricula aluno em algum curso na WOLI.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01D
	Local oWsWoli   := WSWoli():New()
	Local cResposta := ''
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cCurso    := ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)

	if ! Pergunte("WSGPE01D",.T.)
		Return
	endif

	cCurso := mv_par03

	DbSelectArea("SRA")
	SRA->(DbSetOrder(1))
	if SRA->(DbSeek( mv_par01 + mv_par02 ))

		cCodEmp := cEmpAnt
		cCodFil := SRA->RA_FILIAL
		cCargo  := SRA->RA_CODFUNC
		cMat    := SRA->RA_MAT
		cEnvio             := SRA->RA_FILIAL + " - " + SRA->RA_MAT + " " + AllTrim(SRA->RA_NOME) 
		oWsWoli:ccpf         := SRA->RA_CIC
		oWsWoli:nid_curso             := Val(MV_PAR03)
		oWsWoli:ndias_matriculados    := MV_PAR04

		If oWsWoli:matriculaAlunoIndividual()
			lOk  	  := .T.
			cResposta := oWsWoli:cmatriculaAlunoIndividualResult 
		Else
			lOk  	  := .F.
			cResposta := GetWSCError()
		Endif

		u_WsGpeGrava( ALUNOINDIVIDUAL, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat, cCurso, '' )
	else
		MsgInfo("Nao encontrato funcionario com matricula " + mv_par02 + " na filial " + mv_par01)
	endif

	FreeObj(oWsWoli)
Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01E       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtem cursos da WOLI.                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01E
	Local oWsWoli   := WSWoli():New()
	Local cResposta := ''
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)
	Local oDados    := GwJsonObject():New()
	Local aCursos   := {}
	If oWsWoli:getCursos()
		lOk  	  := .T.
		cResposta := oWsWoli:cgetCursosResult 
	Else
		lOk  	  := .F.
		cResposta := GetWSCError()
	Endif

	u_WsGpeGrava( CURSOS, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat )

	// Atualiza cursos na SZY
	cResposta := '"cursos": ' + cResposta
	oDados:Parse( cResposta ,0)           
	aCursos := oDados:GetArray("cursos")  

	For nI := 1 to Len(aCursos)	
		u_fGravaCursos( AllTrim(aCursos[nI]:GetCharac("id_curso")), AllTrim(aCursos[nI]:GetCharac("nome_curso") )  )
	Next

	FreeObj(oWsWoli)
Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01F       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtem LOGS da WOLI.                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01F
	Local oWsWoli   := WSWoli():New()
	Local cResposta := ''
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)

	if ! Pergunte("WSGPE01F",.T.)
		Return
	endif

	cEnvio             := "nid_log : " + Str(mv_par01) 
	oWsWoli:nid_log    := mv_par01//1370650
	oWsWoli:cdt_inicio := '2018-01-00T00:00:00'
	oWsWoli:cdt_fim    := '2049-12-31T23:59:59'

	If oWsWoli:getLogs()
		lOk  	  := .T.
		cResposta := oWsWoli:cgetLogsResult 
	Else
		lOk  	  := .F.
		cResposta := GetWSCError()
	Endif

	u_WsGpeGrava( LOGS, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat )

	FreeObj(oWsWoli)
Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpe01G       บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Desativa aluna na WOLI.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpe01G
	Local oWsWoli   := WSWoli():New()
	Local cResposta := ''
	Local cEnvio    := ''
	Local lOk		:= .F.
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''
	Local cEol      := chr(13)+chr(10)

	if ! Pergunte("WSGPE01G",.T.)
		Return
	endif

	DbSelectArea("SRA")
	SRA->(DbSetOrder(1))
	if SRA->(DbSeek( mv_par01 + mv_par02 ))

		cCodEmp := cEmpAnt
		cCodFil := SRA->RA_FILIAL
		cCargo  := SRA->RA_CODFUNC
		cMat    := SRA->RA_MAT
		cEnvio  := SRA->RA_FILIAL + " - " + SRA->RA_MAT + " " + AllTrim(SRA->RA_NOME) 
		oWsWoli:ccpf    := SRA->RA_CIC

		If oWsWoli:importacaoDesativaAluno()
			lOk  	  := .T.
			cResposta := oWsWoli:cimportacaoDesativaAlunoResult 
		Else
			lOk  	  := .F.
			cResposta := GetWSCError()
		Endif

		u_WsGpeGrava( DESATIVAALUNO, cEnvio, cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat )
	else
		MsgInfo("Nao encontrato funcionario com matricula " + mv_par02 + " na filial " + mv_par01)
	endif

	FreeObj(oWsWoli)
Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  WsGpeGrava     บAutor ณDiego Bueno      บ Data ณ  03/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava dados da integracao WOLI.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function WsGpeGrava( cMetodo, cEnvio ,cResposta, lOk, cCodEmp, cCodFil, cCargo, cMat, cCurso, cOrigem ) 
	Local cEol        := chr(13)+chr(10)
	Local nPosRet     := 0
	Local nCodHttp    := 0
	Default cMetodo   := ''
	Default cResposta := '' 
	Default cEnvio    := ''
	Default cCodEmp   := ''
	Default cCodFil   := ''
	Default cCargo    := ''
	Default cMat      := ''
	Default lOk  	  := .F.
	Default cCurso    := ''
	Default cOrigem   := ''

	nPosRet := At('codigoRetorno',cResposta)
	if nPosRet > 0 
		nPosDoisPontos := At(':',SubStr(cResposta,nPosRet,25) ) + nPosRet
		nPosVirgula    := At(',',SubStr(cResposta,nPosRet,25) ) + nPosRet	
		if nPosDoisPontos > 0 .And. nPosVirgula > 0	
			nCodHttp := Val( SubStr(cResposta,nPosDoisPontos, nPosVirgula - nPosDoisPontos - 1) )
			If ValType(nCodHttp) == 'N' .And. nCodHttp <> 200
				lOk  	  := .F.
			endif
		endif
	Endif

	DbSelectArea("SZW")
	Reclock("SZW",.T.)
	SZW->ZW_FILIAL  := xFilial("SZW")
	SZW->ZW_DATA    := Date()
	SZW->ZW_HORA    := time()
	SZW->ZW_USUARIO := cUserName
	SZW->ZW_METODO  := cMetodo
	SZW->ZW_ENVIO   := cEnvio
	SZW->ZW_RETORNO := cResposta
	SZW->ZW_STATUS  := lOk
	SZW->ZW_CODEMP  := cCodEmp
	SZW->ZW_CODFIL  := cCodFil
	SZW->ZW_CARGO   := cCargo
	SZW->ZW_MAT     := cMat
	SZW->ZW_CURSO   := cCurso 
	SZW->(MsUnlock())

	if cOrigem == "GPEA010"
		if lOk
			MsgInfo("Registro integrado com sucesso!","Integracao WOLI")
		else	
			MsgStop("Ocorreram erros na integra็ao com sistema WOLI!","Integra็ao WOLI")
		endif
	endif

Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  fGravaCursos   บAutor ณDiego Bueno      บ Data ณ  17/04/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava cursos da integracao WOLI.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function fGravaCursos( cCod, cDesc  ) 
	Default cCod    := ''
	Default cDesc   := ''

	DbSelectArea("SZY")
	SZY->(DbSetOrder(1))
	if  ! Empty(cCod) .And. SZY->(DbSeek(xFilial("SZY") + cCod  ))
		Reclock("SZY",.F.)
		SZY->ZY_FILIAL  := xFilial("SZY")
		SZY->ZY_COD    := cCod
		SZY->ZY_DESC    := cDesc
		SZY->ZY_MSBLQL  := '2'
		SZY->(MsUnlock())
	else
		Reclock("SZY",.T.)
		SZY->ZY_FILIAL  := xFilial("SZY")
		SZY->ZY_COD     := cCod
		SZY->ZY_DESC    := cDesc
		SZY->ZY_MSBLQL  := '2'	
		SZY->(MsUnlock())
	endif

Return