#include "protheus.ch"
#include "topconn.ch"
#include "msobject.ch"
#include "rwmake.ch"

#define EXCLUI_BORDERO 	 1
#define RESTAURA_BORDERO 2  

/**
 * Manutenção dos Boletos Bancários
 *
 * Autor :	Victor Hugo - Totvs Campinas
 * Data	 :	19/06/12
 */
user function ManBoletos()
	
	Local cTabBrw 			:= "ZB6"

	private oBol			:= BoletosProtheus():new()
				                	
	private cCadastro   	:= "Manutenção de Boletos Bancários"
	
	private bGerarPdf		:= {|| gerarPdf()}
	private bEmail			:= {|| gerarPdf(.T.)}
	private bAtualizar		:= {|| atualizar()}
	private bDelTitulo		:= {|| delTitulo()}               
	private bRestTitulo		:= {|| restTitulo()}
	private bDelBordero		:= {|| manBordero(EXCLUI_BORDERO)}	
	private bRestBordero	:= {|| manBordero(RESTAURA_BORDERO)}
	
	private aRotina 		:= menuDef()		  		

	If !oBol:chkLicenca()
		Return	
	EndIf
	
	dbSelectArea(cTabBrw)
	dbSetOrder(1)
	MBrowse(6, 1, 22, 75, cTabBrw)
	
	(cTabBrw)->(dbCloseArea())
		
return                                            

/**
 * Montagem do Array com as Opcoes do Browse
 */   
static function menuDef()	
	
	local aExcluir   := {{"Titulo","Eval(bDelTitulo)",0,4},;
            			 {"Bordero","Eval(bDelBordero)",0,3} }
	
	local aRestaurar := {{"Titulo","Eval(bRestTitulo)",0,4},;
            			 {"Bordero","Eval(bRestBordero)",0,3} }
				
	local aOpcoes := {	{"Pesquisar","AxPesqui",0,1},;
            			{"Visualizar","AxVisual",0,2},;
            			{"Gerar PDF","Eval(bGerarPdf)",0,2},;
            			{"E-mail","Eval(bEmail)",0,2},;	
            			{"Excluir",aExcluir,0,2},;
            			{"Atualizar","Eval(bAtualizar)",0,3},;
            			{"Restaurar",aRestaurar,0,3} }
             
return aOpcoes 

/**
 * Geração de PDF ou Envio por E-mail
 */   
static function gerarPdf(lEmail)			
	
	local lOk		:= .T.
	local cEmail	:= ""
	local cDir		:= ""
	local aPdfs		:= {}  
	local cBanco	:= ZB6->ZB6_BANCO
	local cAgencia	:= ZB6->ZB6_AGEN
	local cConta	:= ZB6->ZB6_CONTA
	local cSubConta	:= ZB6->ZB6_SUBCON
	local cPrefixo  := ZB6->ZB6_PREFIX
	local cNumero   := ZB6->ZB6_NUM
	local cParcela  := ZB6->ZB6_PARC
	local cTipo     := ZB6->ZB6_TIPO	
	local cIdTitulo	:= cPrefixo+cNumero+cParcela+cTipo 
	default lEmail	:= .F.                                                             		
		
	if (lOk := oBol:isBoletoOk(cPrefixo, cNumero, cParcela, cTipo))	
		oBol:setConfiguracao(cBanco, cAgencia, cConta, cSubConta)
		oBol:setTitulos({{cPrefixo,cNumero,cParcela,cTipo}})
		if lEmail			
			cEmail := oBol:getEmail(cPrefixo, cNumero, cParcela, cTipo)
			if Empty(cEmail)
				MsgBox("Nenhum e-mail definido para o cliente do Título "+cIdTitulo, "Atenção", "ALERT") 				
			elseIf MsgBox("Confirma envio do arquivo por e-mail ?"+CRLF+CRLF+;
					  	  "Título: "+cIdTitulo+CRLF+;
					  	  "E-mail: "+AllTrim(cEmail), "Atenção", "YESNO") 
				oBol:enviaEmail()
			endIf	
		else
			cDir := oBol:getDirPdf()  
			if !Empty(cDir)
				aPdfs := oBol:geraPdf(cDir)
				if (Len(aPdfs) > 0)
					MsgBox("Arquivo PDF gerado com sucesso em "+AllTrim(cDir), "Aviso", "INFO") 
				else
					oFun:ShowHelp(cCadastro, "Nenhum PDF foi gerado", "Contate o administrador do sistema")
				endIf
			endIf
		endIf	
	endIf 		
		
return lOk

/**
 * Atualização dos Boletos
 */   
static function atualizar()
	
	local cLoad		:= "AtuBoletos"
	
	local aParamBox	:= {}
	local aRet		:= {}  
	
	local lCanSave	:= .T.
	local lUserSave := .T.
	local lCentered := .T. 
	
	aAdd(aParamBox, {1,"Banco",Space(Len(SE1->E1_PORTADO)),"","","ZB1BOL","",30,.T.})	
	aAdd(aParamBox, {1,"Agencia",Space(Len(SE1->E1_AGEDEP)),"","","","",40,.T.})
	aAdd(aParamBox, {1,"Conta",Space(Len(SE1->E1_CONTA)),"","","","",50,.T.})
	aAdd(aParamBox, {1,"Sub Conta",Space(Len(SE1->E1_ZZSUBCO)),"","","","",30,.T.})
	aAdd(aParamBox, {1,"Emissão De",CtoD(""),"","","","",60,.T.})
	aAdd(aParamBox, {1,"Emissão Ate",CtoD(""),"","","","",60,.T.})
	aAdd(aParamBox, {1,"Bordero De",Space(Len(SE1->E1_NUMBOR)),"","","","",40,.F.})
	aAdd(aParamBox, {1,"Bordero Ate",Space(Len(SE1->E1_NUMBOR)),"","","","",40,.F.})
	
	while ParamBox(aParamBox, "Parâmetros", @aRet, {|| MsgBox("Confirma Atualização ?", "Atenção", "YESNO") }, , lCentered, , , , cLoad, lCanSave, lUserSave)
		Processa({|| procAtual() }, "Aguarde", "Atualizando Boletos ...") 
	endDo
	
return

/**
 * Processamento da Atualização dos Boletos
 */   
static function procAtual()
	
	local nRegs		:= 0	
	local oFun		:= AdvplFun():new()	
	local cQuery	:= getQryAtual()
	local cAlias	:= oFun:procQuery(cQuery)
	
	dbSelectArea(cAlias)
	count to nRegs
	ProcRegua(nRegs)
	
	if (nRegs == 0)
		oFun:showHelp("Atenção", "Nenhum registro encontrado", "Verifique os parâmetros informados") 
	endIf
	
	(cAlias)->(dbGoTop())
	while !(cAlias)->(eof())
		
		oBol:gravaBoleto((cAlias)->RECSE1)
		
		IncProc()
		(cAlias)->(dbSkip())
	endDo
	
	(cAlias)->(dbCloseArea())
	
	MsgBox(AllTrim(Str(nRegs))+" boleto(s) atualizado(s)", "Processamento Concluído", "INFO") 
	
return

/**
 * Retorna a Query de Atualização de Boletos
 */   
static function getQryAtual()
	
	local cQuery 	:= ""
	local cBanco 	:= MV_PAR01
	local cAgencia	:= MV_PAR02
	local cConta	:= MV_PAR03
	local cSubConta	:= MV_PAR04
	local dDataDe	:= MV_PAR05
	local dDataAte	:= MV_PAR06
	local cBordDe	:= MV_PAR07
	local cBordAte	:= MV_PAR08
	
	cQuery += " SELECT R_E_C_N_O_ RECSE1 "
	cQuery += " FROM "+RetSqlName("SE1")
	cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' AND E1_PORTADO = '"+cBanco+"' AND E1_AGEDEP = '"+cAgencia+"' AND "
	cQuery += " 	  E1_CONTA = '"+cConta+"' AND E1_ZZSUBCO = '"+cSubConta+"' AND  "
	cQuery += "		  E1_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND "
	cQuery += "		  E1_NUMBOR BETWEEN '"+cBordDe+"' AND '"+cBordAte+"' AND "
	cQuery += "		  RTrim(E1_NUMBCO) <> '' AND RTrim(E1_ZZDVNN) <> '' AND D_E_L_E_T_ = ' ' "	
	
return cQuery


/**
 * Exclusão do Boleto do Titulo Posicionado
 */   
static function delTitulo()
	
	oBol:delBoleto(ZB6->ZB6_PREFIX, ZB6->ZB6_NUM, ZB6->ZB6_PARC, ZB6->ZB6_TIPO)
	
return

/**
 * Restauração do Boleto do Titulo Posicionado
 */   
static function restTitulo()
	
	if oBol:restBoleto(ZB6->ZB6_PREFIX, ZB6->ZB6_NUM, ZB6->ZB6_PARC, ZB6->ZB6_TIPO)
		MsgBox("Boleto restaurado", "Aviso", "INFO") 
	endIf
	
return

/**
 * Restauração ou Exclusao dos Boletos de Borderos
 */   
static function manBordero(nOpcao)
	
	local cLoad		:= "ManBoletos"
	local cOperacao	:= if(nOpcao == EXCLUI_BORDERO, "Exclusão", "Restauração") 
		
	local aParamBox	:= {}
	local aRet		:= {}  
	
	local lCanSave	:= .T.
	local lUserSave := .T.
	local lCentered := .T. 
	
	aAdd(aParamBox, {1,"Bordero De",Space(Len(SE1->E1_NUMBOR)),"","","","",40,.F.})
	aAdd(aParamBox, {1,"Bordero Ate",Space(Len(SE1->E1_NUMBOR)),"","","","",40,.F.})
	
	while ParamBox(aParamBox, "Parâmetros", @aRet, {|| MsgBox("Confirma "+cOperacao+" dos Boletos ?", "Atenção", "YESNO") }, , lCentered, , , , cLoad, lCanSave, lUserSave)
		Processa({|| procManBord(nOpcao) }, "Aguarde", "Processando "+cOperacao+" de Boletos ...") 
	endDo
	
return

/**
 * Processamento da Restauração / Exclusão dos Boletos
 */   
static function procManBord(nOpcao)
	
	local nRegs		:= 0
	local nProc		:= 0
	local lShowMsg	:= .F.
	local oFun		:= AdvplFun():new()	
	local cQuery	:= getQryManBord()
	local cAlias	:= oFun:procQuery(cQuery)
	local cOperacao	:= if(nOpcao == EXCLUI_BORDERO, "excluido", "restaurado") 
	
	dbSelectArea(cAlias)
	count to nRegs	
	ProcRegua(nRegs)
	
	if (nRegs == 0)
		oFun:showHelp("Atenção", "Nenhum registro encontrado", "Verifique os parâmetros informados") 
	endIf
	
	(cAlias)->(dbGoTop())
	while !(cAlias)->(eof())
		
		if (nOpcao == EXCLUI_BORDERO)
			if oBol:delBoleto((cAlias)->E1_PREFIXO, (cAlias)->E1_NUM, (cAlias)->E1_PARCELA, (cAlias)->E1_TIPO, lShowMsg)
				nProc++
			endIf		
		elseIf (nOpcao == RESTAURA_BORDERO)		
			if oBol:restBoleto((cAlias)->E1_PREFIXO, (cAlias)->E1_NUM, (cAlias)->E1_PARCELA, (cAlias)->E1_TIPO, lShowMsg)
				nProc++
			endIf
		endIf	
		
		IncProc()
		(cAlias)->(dbSkip())
	endDo
	
	(cAlias)->(dbCloseArea())
	
	MsgBox(AllTrim(Str(nProc))+" boleto(s) "+cOperacao+"(s)", "Processamento Concluído", "INFO") 
	
return

/**
 * Retorna a Query de Restauração / Exclusão de Boletos
 */   
static function getQryManBord()
	
	local cQuery 	:= ""
	local cBordDe	:= MV_PAR01
	local cBordAte	:= MV_PAR02
	
	cQuery += " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "
	cQuery += " FROM "+RetSqlName("SE1")+" SE1 "
	cQuery += "		INNER JOIN "+RetSqlName("ZB6")+" ZB6 ON "
	cQuery += "			ZB6_FILIAL = E1_FILIAL AND ZB6_PREFIX = E1_PREFIXO AND ZB6_NUM = E1_NUM AND	"
	cQuery += "			ZB6_PARC = E1_PARCELA AND ZB6_TIPO = E1_TIPO AND "
	cQuery += "		  	ZB6_NUMBOR BETWEEN '"+cBordDe+"' AND '"+cBordAte+"' AND ZB6.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' AND SE1.D_E_L_E_T_ = ' ' "	
	
return cQuery
