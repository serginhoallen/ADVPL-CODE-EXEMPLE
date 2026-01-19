#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#INCLUDE "TOTVS.CH"
#include "tryexception.ch"
User Function UTC_INT1()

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
	aSize := MsAdvSize()   

	DEFINE MSDIALOG oDlg TITLE "INTEGRAÇÃO DOS TITULOS" From 0,0 TO 800,300 Pixel STYLE nOR( WS_VISIBLE, WS_POPUP )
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

	EnchoiceBar(oDlg, {|| U_VALTITU() }, {|| oDlg:End() },,aBotoes)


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
	"E2_FILIAL",;  //X3_CAMPO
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
	"E2_NUM",;  //X3_CAMPO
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
	"E2_NOMFOR",;  	//X3_CAMPO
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
	"E2_EMISSAO",;  	//X3_CAMPO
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
	"E2_VALOR",;  	//X3_CAMPO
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
	Local cDir:=""
	Local cDirLoc:=""
	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError:=""
	Local _cLogInt := ""
	Local _cCRLF 	   := Chr(13) + Chr(10)
	Local cQry2:=""
	Local nHndERP := AdvConnection()
	Local aProdutos := {}
LOcal i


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
		cQry := "SELECT E2_FILIAL"
		cQry += " ,E2_NUM"
		cQry += " ,E2_NOMFOR"
		cQry += " ,E2_EMISSAO"
		cQry += " ,E2_VALOR"
		cQry += " ,IMPORT"
		cQry += " FROM CNTPAGAR"
		cQry += " WHERE IMPORT <> 'S'"
		cQry += " UNION ALL  SELECT"
		cQry += " P.E2_FILIAL  AS E2_FILIAL ,"
		cQry += " P.E2_NUM     AS E2_NUM    ,"
		cQry += " P.E2_NOMFOR  AS E2_NOMFOR ,"
		cQry += " P.E2_EMISSAO AS E2_EMISSAO,"
		cQry += " P.E2_VALOR   AS E2_VALOR  ,"
		cQry += " 'N'          AS IMPORT"
		cQry += " FROM"
		cQry += " [IntegracaoServer].dbo.CNTPAGAR AS I"
		cQry += " LEFT JOIN"
		cQry += " [PROTHEUS_PRODUCAO].dbo.SE2010 AS P"
		cQry += " ON"
		cQry += " RTRIM(P.E2_FILIAL)  = RTRIM(I.E2_FILIAL)"
		cQry += " AND     RTRIM(P.E2_PREFIXO) = RTRIM(I.E2_PREFIXO)"
		cQry += " AND     RTRIM(P.E2_NUM)     = RTRIM(I.E2_NUM)"
		cQry += " AND     RTRIM(P.E2_PARCELA) = RTRIM(I.E2_PARCELA)"
		cQry += " AND     RTRIM(P.E2_TIPO)    = RTRIM(I.E2_TIPO)"
		cQry += " AND     RTRIM(P.E2_FORNECE) = RTRIM(I.E2_FORNECE)"
		cQry += " AND     RTRIM(P.E2_LOJA)    = RTRIM(I.E2_LOJA)"
		cQry += " AND     P.D_E_L_E_T_        = ''"
		cQry += " WHERE"
		cQry += " IMPORT         ='S'" 
		cQry += " AND     P.E2_NUM IS NULL"
		cQry += " AND     P.D_E_L_E_T_=''"
		cQry += " AND     I.E2_EMISSAO  >=CONVERT(VARCHAR(8),(DATEADD(MONTH,-3,GETDATE())),112)"




		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= cQry +  _cCRLF 
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.) 
		While !TCL->(EOF())

			MsgRun("Atualizando itens  , Aguarde..." + ALLTRIM(TCL->E2_NUM)  ,"",{|| CursorWait(),  TCL->E2_NUM , CursorArrow()})

			aadd(aProdutos,{TCL->E2_FILIAL,TCL->E2_NUM,TCL->E2_NOMFOR,TCL->E2_EMISSAO,TCL->E2_VALOR,TCL->IMPORT})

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
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)

	ENDEXCEPTION
	TCSETCONN(_nTcConn) 
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)
Return
Static function Legenda()
	Local aLegenda := {}
	AADD(aLegenda,{"BR_AMARELO"     ,"   IMPORTANDO" })
	AADD(aLegenda,{"BR_AZUL"    	,"   ERRO NÃO TRATADO" })
	AADD(aLegenda,{"BR_VERDE"    	,"   CONCLUIDO" })
	AADD(aLegenda,{"BR_VERMELHO" 	,"   ERRO" })

	BrwLegenda("Legenda", "Legenda", aLegenda)
Return Nil

USER function VALTITU()

	Local cQry   := ""                 // guarda a query 
	Local cBDProd := u_dbIntegracao()     // comunicação com BD SQL Server 
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado 
	Local _nTcConn                    // Conectar 
	Local cDir:=""
	Local cDirLoc:=""
	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError :=""
	Local _cLogInt := ""
	Local _cCRLF := Chr(13) + Chr(10)
	Local cQry2:=""
	Local aProdutos := {}
	Local nHndERP := AdvConnection()
Local i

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
		cQry := "SELECT E2_FILIAL"
		cQry += " ,E2_PREFIXO"
		cQry += " ,E2_NATUREZ"
		cQry += " ,E2_NUM"
		cQry += " ,E2_PARCELA"
		cQry += " ,E2_TIPO"
		cQry += " ,E2_FORNECE"
		cQry += " ,E2_LOJA"
		cQry += " ,E2_EMISSAO"
		cQry += " ,IMPORT"
		cQry += " FROM CNTPAGAR"
		cQry += " WHERE IMPORT <> 'S'"

		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= cQry +  _cCRLF 
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.) 
		While !TCL->(EOF())

			MsgRun("Atualizando itens  , Aguarde..." + ALLTRIM(TCL->E2_NUM)  ,"",{|| CursorWait(),  TCL->E2_NUM , CursorArrow()})

			aadd(aProdutos,{TCL->E2_FILIAL,TCL->E2_PREFIXO,TCL->E2_NATUREZ,TCL->E2_NUM,TCL->E2_PARCELA,TCL->E2_TIPO,TCL->E2_FORNECE,TCL->E2_LOJA,TCL->E2_EMISSAO,TCL->IMPORT,"N"})

			_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
			_cLogInt+=  _cCRLF 
			TCL->(dbSkip())
		Enddo
		TCL->(DbCloseArea())
		For i := 1 to len(aProdutos)
			aProdutos[i,10]:= VAlEXIST(aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],aProdutos[i,7],aProdutos[i,8],aProdutos[i,9])
			MsgRun("Atualizando itens  , Aguarde..." + aProdutos[i,4]  ,"",{|| CursorWait(),  aProdutos[i,4], CursorArrow()})
		Next
	EndIf

	For i := 1 to len(aProdutos)
		MsgRun("Atualizando itens  , Aguarde..." + aProdutos[i,4]  ,"",{|| CursorWait(),  aProdutos[i,4], CursorArrow()})
		//	aProdutos[i,10]:= U_VAlEXIST(aProdutos[i,1],aProdutos[i,2],aProdutos[i,3],aProdutos[i,4],aProdutos[i,5],aProdutos[i,6],aProdutos[i,7],aProdutos[i,8],aProdutos[i,9])
		cComando := "UPDATE CNTPAGAR SET IMPORT ='"+ aProdutos[i,10] + "'" 
		cComando += " WHERE E2_FILIAL = '"+ aProdutos[i,1] + "'"
		cComando += " AND E2_PREFIXO = '"+ aProdutos[i,2]  + "'"
		cComando += " AND E2_NATUREZ = '" + aProdutos[i,3] + "'"
		cComando += " AND E2_NUM = '"+ aProdutos[i,4]  + "'"
		cComando += " AND E2_PARCELA = '"+ aProdutos[i,5] + "'"
		cComando += " AND E2_TIPO = '"+ aProdutos[i,6] +"'"
		cComando += " AND E2_FORNECE = '"+aProdutos[i,7]+"'"
		cComando += " AND E2_LOJA = '"+aProdutos[i,8]+"'"
		cComando += " AND E2_EMISSAO = '"+aProdutos[i,9]+"'"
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

	//// AJUSTA E2_EMISS1
	MsgRun("Atualizando data da contabilização  , Aguarde..."    ,"",{|| CursorWait(),  "Aguarde", CursorArrow()})

	cComando := "UPDATE [IntegracaoServer].dbo.CNTPAGAR SET IMPORT='N' FROM [IntegracaoServer].dbo.CNTPAGAR AS I"
	cComando += " LEFT JOIN [PROTHEUS_PRODUCAO].dbo.SE2010  AS P ON RTRIM(P.E2_FILIAL) = RTRIM(I.E2_FILIAL)
	cComando += " AND RTRIM(P.E2_PREFIXO) = RTRIM(I.E2_PREFIXO)"
	cComando += " AND RTRIM(P.E2_NUM) = RTRIM(I.E2_NUM)"
	cComando += " AND RTRIM(P.E2_PARCELA) = RTRIM(I.E2_PARCELA)"
	cComando += " AND RTRIM(P.E2_TIPO) = RTRIM(I.E2_TIPO)"
	cComando += " AND RTRIM(P.E2_FORNECE) = RTRIM(I.E2_FORNECE)"
	cComando += " AND RTRIM(P.E2_LOJA) = RTRIM(I.E2_LOJA)"
	cComando += " AND P.D_E_L_E_T_ = ''"
	cComando += " WHERE IMPORT ='S' AND P.E2_NUM IS NULL AND I.E2_EMISSAO >=CONVERT(VARCHAR(8),(DATEADD(MONTH,-3,GETDATE())),112)"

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
	// 

	cBDProd := U_dbProtheus()     // comunicação com BD SQL Server 
	cIPBD    := u_Server_DB()
	//// AJUSTA E2_EMISS1

	MsgRun("Atualizando data da contabilização  , Aguarde..."    ,"",{|| CursorWait(),  "Aguarde", CursorArrow()})

	cComando := "UPDATE SE2010 SET E2_EMIS1=E2_EMISSAO WHERE E2_EMIS1 >E2_EMISSAO and E2_LA ='' AND D_E_L_E_T_='' AND E2_VALLIQ =0 and E2_EMISSAO>=CONVERT(VARCHAR(8),(DATEADD(MONTH,-3,GETDATE())),112)"

	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
	_cLogInt+= "++++++++++++++++++++++++++++++cComando++++++++++++++++++++++++++++++++++"+  _cCRLF 
	//	_cLogInt+= cComando +  _cCRLF 
	TCCONTYPE("TCPIP") 

	_nTcConn := TcLink(cBDProd,cIPBD) 
	tcSetConn( nHndERP )
	IF _nTcConn < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR")
		_cLogInt+= "Não foi possivel conectar ao ..." +  _cCRLF  
		RETURN 
	ENDIF 
	TCSETCONN(_nTcConn)
	TCSQLEXEC(cComando)    
	TCUnLink(_nTcConn)  
	// 




	CATCHEXCEPTION USING oError

	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO_UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn) 
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "UTC_INT0001-CONTAS_PAGAR-VALTITU" + ".txt", _cLogInt)
	MsgRun("Aguarde...","",{|| CursorWait(),  U_FB102FIN(), CursorArrow()})
	MsgAlert("AJUSTES CONCLUIDOS COM SUCESSO ")
	GetdRefresh()
RETURN

Static function VAlEXIST(E2_FILIAL,E2_PREFIXO,E2_NATUREZ,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA,E2_EMISSAO )
	Local cQry   := ""                 // guarda a query 
	Local cBDProd := U_dbIntegracao()     // comunicação com BD SQL Server 
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado 
	Local _nTcConn                    // Conectar 
	Local cDir:=""
	Local cDirLoc:=""
	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }
	Local  oError:= ""
	Local _cLogInt := ""
	Local _cCRLF 	   := Chr(13) + Chr(10)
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
		cQry :="SELECT COUNT(*)  AS CONTADOR"
		cQry += " FROM [PROTHEUS_PRODUCAO].dbo.SE2010 AS P"
		cQry += " WHERE P.D_E_L_E_T_ = ''"
		cQry += " AND P.E2_FILIAL = '"+ E2_FILIAL + "'"
		cQry += " AND P.E2_PREFIXO = '"+ E2_PREFIXO  + "'"
		cQry += " AND P.E2_NATUREZ = '" + E2_NATUREZ + "'"
		cQry += " AND P.E2_NUM = '"+ E2_NUM  + "'"
		cQry += " AND P.E2_PARCELA = '"+ E2_PARCELA + "'"
		cQry += " AND P.E2_TIPO = '"+ E2_TIPO +"'"
		cQry += " AND P.E2_FORNECE = '"+E2_FORNECE+"'"
		cQry += " AND P.E2_LOJA = '"+E2_LOJA+"'"
		cQry += " AND P.E2_EMISSAO = '"+E2_EMISSAO+"'"

		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= cQry +  _cCRLF 
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TCL", .F., .T.) 
		While !TCL->(EOF())

			nRet:= 	TCL->CONTADOR
			_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
			_cLogInt+=  _cCRLF 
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
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn) 


RETURN cRet


Static function DEL()
	Local cQry   := ""                 // guarda a query 
	Local cBDProd := U_dbIntegracao()     // comunicação com BD SQL Server 
	Local cIPBD    := u_Server_DB()    // IP do servidor a ser acessado 
	Local _nTcConn                    // Conectar 
	Local cDir:=""
	Local cDirLoc:=""
	Local cComando :=""
	Local bError := { |oError| MyError( oError ) }
	Local  oError:= ""
	Local _cLogInt := ""
	Local _cCRLF 	   := Chr(13) + Chr(10)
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

		cQry := "DELETE [IntegracaoServer].dbo.CNTPAGAR  FROM [IntegracaoServer].dbo.CNTPAGAR AS I"
		cQry += " INNER JOIN [PROTHEUS_PRODUCAO].dbo.SE2010  AS P ON RTRIM(P.E2_FILIAL) = RTRIM(I.E2_FILIAL)"
		cQry +="  AND RTRIM(P.E2_PREFIXO) = RTRIM(I.E2_PREFIXO)"
		cQry += " AND RTRIM(P.E2_NUM) = RTRIM(I.E2_NUM)"
		//cQry += " AND RTRIM(P.E2_PARCELA) = RTRIM(I.E2_PARCELA)"
		cQry +="  AND RTRIM(P.E2_TIPO) = RTRIM(I.E2_TIPO)"
		cQry += " AND RTRIM(P.E2_FORNECE) = RTRIM(I.E2_FORNECE)"
		cQry += " AND RTRIM(P.E2_LOJA) = RTRIM(I.E2_LOJA)"
		cQry += " AND P.D_E_L_E_T_ = '*'"
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF 
		_cLogInt+= cQry +  _cCRLF 
		//Status := TCSqlExec(cQry)

		//if (nStatus < 0)
			//conout("TCSQLError() " + TCSQLError())
		//endif

		TCUnlink()
	EndIf

	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "DEL UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)
	CATCHEXCEPTION USING oError
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ERRO UTC_INT0001-CONTAS_PAGAR" + ".txt", _cLogInt)
	ENDEXCEPTION
	TCSETCONN(_nTcConn) 


RETURN 





