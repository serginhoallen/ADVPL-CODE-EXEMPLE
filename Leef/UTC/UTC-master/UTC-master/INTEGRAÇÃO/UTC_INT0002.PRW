#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#INCLUDE "TOTVS.CH"
#include "tryexception.ch"
User Function UTC_INT2() //U_exemplo1()
	Local aButtons := {}
	Local aSize           := {}
	Local aaCampos  	:= {"CODIGO"} //Variável contendo o campo editável no Grid
	Local aBotoes	:= {}         //Variável onde será incluido o botão para a legenda
	Private oLista                    //Declarando o objeto do browser
	Private aCabecalho  := {}         //Variavel que montará o aHeader do grid
	Private aColsEx 	:= {}         //Variável que receberá os dados

	//Declarando os objetos de cores para usar na coluna de status do grid
	Private oVerde  	:= LoadBitmap( GetResources(), "BR_VERDE")
	Private oAzul  	    := LoadBitmap( GetResources(), "BR_AZUL")
	Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO")
	Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO")
	Private _cServInt:=""

	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	aSize := MsAdvSize()

	DEFINE MSDIALOG oDlg TITLE "INTEGRAÇÃO DOS TITULOS A RECEBER" From 0,0 TO 800,300 Pixel STYLE nOR( WS_VISIBLE, WS_POPUP )
	oDlg:lMaximized := .T. //Maximizar a janela
	//DEFINE MSDIALOG oDlg TITLE "INTEGRAÇÃO DOS TITULOS" FROM 000, 000  TO 600, 800  PIXEL
	oDlg:lMaximized := .T.
	//chamar a função que cria a estrutura do aHeader
	CriaCabec()

	//Monta o browser com inclusão, remoção e atualização
	oLista := MsNewGetDados():New( 053, 078, 415, 775, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aACampos,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aCabecalho, aColsEx)

	//Carregar os itens que irão compor o conteudo do grid
	Carregar()

	//Alinho o grid para ocupar todo o meu formulário
	oLista:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	//Ao abrir a janela o cursor está posicionado no meu objeto
	oLista:oBrowse:SetFocus()

	//Crio o menu que irá aparece no botão Ações relacionadas
	aadd(aBotoes,{"NG_ICO_LEGENDA", {||Legenda()},"Legenda","Legenda"})

	EnchoiceBar(oDlg, {|| U_FPAGAR() }, {|| oDlg:End() },,aBotoes)


	ACTIVATE MSDIALOG oDlg CENTERED
Return

Static Function CriaCabec()
	Aadd(aCabecalho, {;
	"",;//X3Titulo()
	"IMAGEM",;  //X3_CAMPO
	"@BMP",;		//X3_PICTURE
	3,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	".F.",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"V",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	"",;			//X3_WHEN
	"V"})			//
	Aadd(aCabecalho, {;
	"FILIAL",;//X3Titulo()
	"E1_FILIAL",;  //X3_CAMPO
	"@!",;		//X3_PICTURE
	4,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
	"NUMERO TITULO",;//X3Titulo()
	"E1_NUM",;  //X3_CAMPO
	"@!",;		//X3_PICTURE
	9,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
	"NOME FORNECEDOR",;	//X3Titulo()
	"E1_NOMCLI",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	50,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;		//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
	"DATA EMISSÃO",;	//X3Titulo()
	"E1_EMISSAO",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	15,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
	"VALOR",;	//X3Titulo()
	"E1_VALOR",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	15,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aCabecalho, {;
	"IMPORT",;	//X3Titulo()
	"IMPORT",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	1,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN



Return

Static Function Carregar()
	Local cQry   := ""                 // guarda a query
	Local cBDProd := u_dbIntegracao()     // comunicação com BD SQL Server
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado
	Local _nTcConn                    // Conectar
LOcal i
	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }

	Local cQry2:=""
	Local nHndERP := AdvConnection()
	Local aProdutos := {}

	TRYEXCEPTION USING bError
	cDir:=U_CriarPasta(cDirLoc)
	DEL()
	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++INICIO++++++++++++++++++++++++++++++++++"+  _cCRLF
	TCCONTYPE("TCPIP")      // definido o tipo de conexão que será utilizado
	_nTcConn := TcLink(cBDProd,cIPBD) // obtendo retorno da conexão com o MySql

	If (_nTcConn < 0 )// teste de conexão
		Alert ("Erro de conexão!")
		_cLogInt+= "Erro de conexão!"
	Else
		_cLogInt+= "conexã OK "
		// query para buscar um cliente no MySql
		cQry := "SELECT E1_FILIAL"
		cQry += " ,E1_NUM"
		cQry += " ,E1_NOMCLI"
		cQry += " ,E1_EMISSAO"
		cQry += " ,E1_VALOR"
		cQry += " ,IMPORT"
		cQry += " FROM CONTASRECEBER"
		cQry += " WHERE IMPORT <> 'S'"


		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cQry +  _cCRLF
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.)
		While !TCL->(EOF())

			MsgRun("Atualizando itens  , Aguarde..." + ALLTRIM(TCL->E1_NUM)  ,"",{|| CursorWait(),  TCL->E1_NUM , CursorArrow()})

			aadd(aProdutos,{TCL->E1_FILIAL,TCL->E1_NUM,TCL->E1_NOMCLI,TCL->E1_EMISSAO,TCL->E1_VALOR,TCL->IMPORT})

			_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
			_cLogInt+=  _cCRLF
			TCL->(dbSkip())
		Enddo
		TCL->(DbCloseArea())

		For i := 1 to len(aProdutos)

			if(aProdutos[i,6]=="S")
				// aadd(aColsEx,{oVerde,StrZero(i,3),aProdutos[i,3],aProdutos[i,1],aProdutos[i,2],.F.})
				aadd(aColsEx,{oVerde,aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],.F.})
			Elseif(aProdutos[i,6]=="N" .OR. aProdutos[i,6]=="P")
				aadd(aColsEx,{oAmarelo,aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],,.F.})
			Elseif(aProdutos[i,6]=="E")
				aadd(aColsEx,{oVermelho,aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],.F.})
			Else
				aadd(aColsEx,{oAzul,aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],.F.})
			Endif
		Next

		//Setar array do aCols do Objeto.
		oLista:SetArray(aColsEx,.T.)

		//Atualizo as informações no grid
		oLista:Refresh()
	EndIf

	CATCHEXCEPTION USING oError
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_RECEBER" + ".txt", _cLogInt)

	ENDEXCEPTION
	TCSETCONN(_nTcConn)

	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_RECEBER" + ".txt", _cLogInt)
Return
Static function Legenda()
	Local aLegenda := {}
	AADD(aLegenda,{"BR_AMARELO"     ,"   IMPORTANDO" })
	AADD(aLegenda,{"BR_AZUL"    	,"   ERRO NÃO TRATADO" })
	AADD(aLegenda,{"BR_VERDE"    	,"   CONCLUIDO" })
	AADD(aLegenda,{"BR_VERMELHO" 	,"   ERRO" })

	BrwLegenda("Legenda", "Legenda", aLegenda)
Return Nil

USER FUNCTION FPAGAR

	Local cQry   := ""                 // guarda a query
	Local cBDProd := u_dbIntegracao()     // comunicação com BD SQL Server
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado
	Local _nTcConn                    // Conectar

	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }

	Local cQry2:=""
	Local nHndERP := AdvConnection()
	Local aProdutos := {}
	Local cComando :=""
	local i
	Private cDir:=""
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)

	TRYEXCEPTION USING bError
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++INICIO++++++++++++++++++++++++++++++++++"+  _cCRLF
	TCCONTYPE("TCPIP")      // definido o tipo de conexão que será utilizado
	_nTcConn := TcLink(cBDProd,cIPBD) // obtendo retorno da conexão com o MySql

	If (_nTcConn < 0 )// teste de conexão
		Alert ("Erro de conexão!")
		_cLogInt+= "Erro de conexão!"
	Else
		_cLogInt+= "conexã OK "
		// query para buscar um cliente no MySql
		cQry := "SELECT E1_FILIAL"
		cQry += " ,E1_PREFIXO"
		cQry += " ,E1_NATUREZ"
		cQry += " ,E1_NUM"
		cQry += " ,E1_PARCELA"
		cQry += " ,E1_TIPO"
		cQry += " ,E1_CLIENTE"
		cQry += " ,E1_LOJA"
		cQry += " ,E1_EMISSAO"
		cQry += " ,IMPORT"
		cQry += " FROM CONTASRECEBER"
		cQry += " WHERE IMPORT <> 'S'"

		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cQry +  _cCRLF
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.)
		While !TCL->(EOF())

			MsgRun("Atualizando itens  , Aguarde..." + ALLTRIM(TCL->E1_NUM)  ,"",{|| CursorWait(),  "" , CursorArrow()})

			aadd(aProdutos,{TCL->E1_FILIAL,TCL->E1_PREFIXO,TCL->E1_NATUREZ,TCL->E1_NUM,TCL->E1_PARCELA,TCL->E1_TIPO,TCL->E1_CLIENTE,TCL->E1_LOJA,TCL->E1_EMISSAO,TCL->IMPORT,"N"})
			_cLogInt+= TCL->E1_FILIAL + " - " + TCL->E1_PREFIXO + " - " + TCL->E1_NATUREZ + " - " +  TCL->E1_NUM + " - " +  TCL->E1_PARCELA+ " - " +  TCL->E1_TIPO + " - " + TCL->E1_CLIENTE + " - " + TCL->E1_LOJA + " - " + TCL->E1_EMISSAO +  _cCRLF
			_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
			_cLogInt+=  _cCRLF
			TCL->(dbSkip())
		Enddo
		TCL->(DbCloseArea())
		For i := 1 to len(aProdutos)
			aProdutos[i,10]:= VAlEXIST(aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],aProdutos[i,7],aProdutos[i,8],aProdutos[i,9])
		Next
	EndIf

	For i := 1 to len(aProdutos)
		//	aProdutos[i,10]:= U_VAlEXIST(aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],aProdutos[i,7],aProdutos[i,8],aProdutos[i,9])
		cComando := "UPDATE CONTASRECEBER SET R_E_C_N_O_ = 0, IMPORT ='"+ aProdutos[i,10] + "'"
		cComando += " WHERE E1_FILIAL = '"+ aProdutos[i,1] + "'"
		cComando += " AND E1_PREFIXO = '"+ aProdutos[i,2]  + "'"
		cComando += " AND E1_NATUREZ = '" + aProdutos[i,3] + "'"
		cComando += " AND E1_NUM = '"+ aProdutos[i,4]  + "'"
		//cComando += " AND E1_PARCELA = '"+ aProdutos[i,5] + "'"
		cComando += " AND E1_TIPO = '"+ aProdutos[i,6] +"'"
		cComando += " AND E1_CLIENTE = '"+aProdutos[i,7]+"'"
		cComando += " AND E1_LOJA = '"+aProdutos[i,8]+"'"
		cComando += " AND E1_EMISSAO = '"+aProdutos[i,9]+"'"
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++cComando++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cComando +  _cCRLF
		TCCONTYPE("TCPIP")
		_nTcConn := TcLink(cBDProd,cIPBD)
		IF _nTcConn < 0
			CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR")
			RETURN
		ENDIF
		TCSETCONN(_nTcConn)
		TCSQLEXEC(cComando)
		TCUnLink(_nTcConn)
	Next

	//// AJUSTA E1_EMISS1
	MsgRun("Atualizando data da contabilização  , Aguarde..."    ,"",{|| CursorWait(),  "Aguarde", CursorArrow()})

	cComando := "UPDATE CONTASRECEBER SET IMPORT='N' FROM CONTASRECEBER AS I"
	cComando += " LEFT JOIN SE1010  AS P ON RTRIM(P.E1_FILIAL) = RTRIM(I.E1_FILIAL)
	cComando += " AND RTRIM(P.E1_PREFIXO) = RTRIM(I.E1_PREFIXO)"
	cComando += " AND RTRIM(P.E1_NUM) = RTRIM(I.E1_NUM)"
	// cComando += " AND RTRIM(P.E1_PARCELA) = RTRIM(I.E1_PARCELA)"
	cComando += " AND RTRIM(P.E1_TIPO) = RTRIM(I.E1_TIPO)"
	cComando += " AND RTRIM(P.E1_CLIENTE) = RTRIM(I.E1_CLIENTE)"
	cComando += " AND RTRIM(P.E1_LOJA) = RTRIM(I.E1_LOJA)"
	cComando += " AND P.D_E_L_E_T_ = ''"
	cComando += " WHERE IMPORT ='S' AND P.E1_NUM IS NULL AND I.E1_EMISSAO >=CONVERT(VARCHAR(8),(DATEADD(MONTH,-3,GETDATE())),112)"

	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++cComando++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= cComando +  _cCRLF
	TCCONTYPE("TCPIP")
	_nTcConn := TcLink(cBDProd,cIPBD)
	IF _nTcConn < 0
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR")
		RETURN
	ENDIF
	TCSETCONN(_nTcConn)
	TCSQLEXEC(cComando)
	TCUnLink(_nTcConn)


	///////// AJUSTA E





	CATCHEXCEPTION USING oError
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO_UTC_INT0001-CONTAS_RECEBER" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn)
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_RECEBER-VALTITU" + ".txt", _cLogInt)
	MsgRun("Aguarde...","",{|| CursorWait(),  U_FB102FIN(), CursorArrow()})
	MsgAlert("AJUSTES CONCLUIDOS COM SUCESSO ")
	GetdRefresh()
RETURN

Static function VAlEXIST(E1_FILIAL,E1_PREFIXO,E1_NATUREZ,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_EMISSAO )
	Local cQry   := ""                 // guarda a query
	Local cBDProd := U_dbIntegracao()     // comunicação com BD SQL Server
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado
	Local _nTcConn                    // Conectar

	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }

	Local cQry2:=""
	Local nHndERP := AdvConnection()
	Local aProdutos := {}
	Local nRet:=0
	Local cRet:="N"
	TRYEXCEPTION USING bError
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++INICIO++++++++++++++++++++++++++++++++++"+  _cCRLF
	TCCONTYPE("TCPIP")      // definido o tipo de conexão que será utilizado
	_nTcConn := TcLink(cBDProd,cIPBD) // obtendo retorno da conexão com o MySql

	If (_nTcConn < 0 )// teste de conexão
		Alert ("Erro de conexão!")
		_cLogInt+= "Erro de conexão!"
	Else
		_cLogInt+= "conexã OK "
		// query para buscar um cliente no MySql
		cQry :="SELECT COUNT(*)  AS CONTADOR"
		cQry += " FROM SE1010 AS P"
		cQry += " WHERE P.D_E_L_E_T_ = ''"
		cQry += " AND P.E1_FILIAL = '"+ E1_FILIAL + "'"
		cQry += " AND P.E1_PREFIXO = '"+ E1_PREFIXO  + "'"
		cQry += " AND P.E1_NATUREZ = '" + E1_NATUREZ + "'"
		cQry += " AND P.E1_NUM = '"+ E1_NUM  + "'"
		//cQry += " AND P.E1_PARCELA = '"+ E1_PARCELA + "'"
		cQry += " AND P.E1_TIPO = '"+ E1_TIPO +"'"
		cQry += " AND P.E1_CLIENTE = '"+E1_CLIENTE+"'"
		cQry += " AND P.E1_LOJA = '"+E1_LOJA+"'"
		cQry += " AND P.E1_EMISSAO = '"+E1_EMISSAO+"'"
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cQry +  _cCRLF
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.)
		While !TCL->(EOF())

			nRet:= 	TCL->CONTADOR

			TCL->(dbSkip())
		Enddo
		TCL->(DbCloseArea())
	EndIf
	If nRet > 0
		cRet:="S"
	Else
		cRet:="N"
	EndIf
	CATCHEXCEPTION USING oError
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO UTC_INT0001-CONTAS_RECEBER" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn)


RETURN cRet

Static function DEL()
	Local cQry   := ""                 // guarda a query
	Local cBDProd := U_dbIntegracao()     // comunicação com BD SQL Server
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado
	Local _nTcConn                    // Conectar

	Local bError := { |oError| MyError( oError ) }
	Local  oError:= ""

	Local cQry2:=""
	Local aProdutos := {}
	Local nRet:=0
	Local cRet:="N"
	TRYEXCEPTION USING bError
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++INICIO++++++++++++++++++++++++++++++++++"+  _cCRLF
	TCCONTYPE("TCPIP")      // definido o tipo de conexão que será utilizado
	_nTcConn := TcLink(cBDProd,cIPBD) // obtendo retorno da conexão com o MySql

	If (_nTcConn < 0 )// teste de conexão
		Alert ("Erro de conexão!")
		_cLogInt+= "Erro de conexão!"
	Else
		_cLogInt+= "conexã OK "
		// query para buscar um cliente no MySql

		cQry := "DELETE CNTPAGAR  FROM CONTASRECEBER AS I"
		cQry += " INNER JOIN [PROTHEUS_PRODUCAO].dbo.SE1010  AS P ON RTRIM(P.E1_FILIAL) = RTRIM(I.E1_FILIAL)"
		cQry +="  AND RTRIM(P.E1_PREFIXO) = RTRIM(I.E1_PREFIXO)"
		cQry += " AND RTRIM(P.E1_NUM) = RTRIM(I.E1_NUM)"
		//cQry += " AND RTRIM(P.E1_PARCELA) = RTRIM(I.E1_PARCELA)"
		cQry +="  AND RTRIM(P.E1_TIPO) = RTRIM(I.E1_TIPO)"
		cQry += " AND RTRIM(P.E1_CLIENTE) = RTRIM(I.E1_CLIENTE)"
		cQry += " AND RTRIM(P.E1_LOJA) = RTRIM(I.E1_LOJA)"
		cQry += " AND P.D_E_L_E_T_ = '*'"
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cQry +  _cCRLF

	EndIf

	CATCHEXCEPTION USING oError
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO DEL_CONTAS_PAGAR" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn)

