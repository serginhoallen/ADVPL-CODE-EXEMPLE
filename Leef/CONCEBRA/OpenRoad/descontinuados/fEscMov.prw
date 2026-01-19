#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fFundoFix  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que escreve os movimentos bancarios via ExecAuto 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

/*
gwOp 3 Movimento Pagar
gwOp 4 Movimento Receber
*/
user function fEscMov(gwPrefixo,gwBco,gwAge,gwCto,gwNatu,gwHist,gwValor,gwDoc,gwOp)
	local lRet := .T.

	local gwTpTran  := "R$"
	local gwDtIn := date()
	local gwHrIn := time()

	local 	gwNumCh := ""
	local	gwMovDoc := ""

	local gwTipo := ""

	default gwDoc := u_fNumMov(gwPrefixo,gwBco,gwAge,gwCto,gwOp)

	/*Escrita do Log Principal*/
	u_GwLog("\openroad\OP001.log","Inicio do fEscMov")

	if gwOp == 3
		gwTipo := " Pagar "
		gwNumCh := gwDoc
	elseif gwOp == 4
		gwTipo := " Receber "
		gwMovDoc := gwDoc
	endif

	gwNatOri  := '101101' //Arrecadacao dinheiro

	aFINA100 := {;
	{"E5_PREFIXO"   ,gwPrefixo                   ,Nil},;
	{"E5_NUMERO"    ,gwDoc                   ,Nil},;
	{"E5_NUMCHEQ"   ,gwNumCh                   ,Nil},;
	{"E5_DOCUMEN" 	,gwMovDoc                  ,Nil},;
	{"E5_DATA"      ,gwEmissao                    ,Nil},;  //Data de Emissao variavel publica veja OP001
	{"E5_MOEDA"     ,gwTpTran                            ,Nil},;
	{"E5_VALOR"     ,gwValor                            ,Nil},;
	{"E5_NATUREZ"   ,gwNatu		                ,Nil},;
	{"E5_BANCO"     ,gwBco                      ,Nil},;
	{"E5_AGENCIA"   ,gwAge                      ,Nil},;
	{"E5_CONTA"     ,gwCto                      ,Nil},;
	{"E5_BENEF"     ,gwHist    ,Nil},;
	{"E5_HISTOR"    ,gwHist       ,Nil},;
	{"E5_XDTCON"	, gwDtCont			, NIL },; 	//Data contabil variavel publica veja OP001
	{"E5_XDTINP"	, gwDtIn			, NIL },; 	//Data inpu
	{"E5_XHRINP"	, gwHrIn			, NIL },;	//Hora input
	{"E5_XDTGER"   	, gwDtGeracao		, NIL },; 	//Data Geracao OpenRoad variavel publica veja OP001
	{"E5_XHRGER"   	, gwHrGeracao		, NIL }}  	//Hora Geracao OpenRoad variavel publica veja OP001


	MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,gwOp)

	If lMsErroAuto

		cEvento := '992'
		cError := "Segue log do erro em anexo."
		cAssunto := "Erro ao executar movimento bancario no sistema"

		cPath   := "\openroad\"
		cNomeArq  := "ErrorLog-dtIn_"+DtoS(date())+'-'+strtran(time(),':','-')+".txt"
		MostraErro(cPath, cNomeArq)

		cFile := cPath + cNomeArq

		U_fEmail(cAssunto,cError,cFile,cEvento)

		cError := "992 - Erro ao executar movimento bancario log enviado para responsavel por email"
		u_GwLog("\openroad\OP001.log","Finalizado fEscMov com erro")
		return .F.
	Else
		u_GwLog("\openroad\OP001.log","Gravacao do movimento bancario Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwDoc)+ " Valor: "+cValtoChar(gwValor)+" Tipo: "+alltrim(gwTipo)+" realizado com sucesso.")
	Endif

	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fEscMov com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fEscMov com erro")
	endif
return lRet

