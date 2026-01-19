#include "Totvs.ch"
#include "FwMvcDef.ch"
#Include "XmlXFun.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

//  Colunas Array itens da NF (aItem) utilizado na funcao LFNfeImp 
#Define 	P_D1_PEDIDO	12
#Define 	P_D1_ITEMPC 13
//  Versoes suportada por esse importador 
#Define 	CNFVERSAO		"4.00"	//-- Maior versão compatibilizada em 05/04/2018
#Define 	CCTVERSAO		"3.00"	//-- Maior versão compatibilizada
//  Indices do Array de dados a serem gravados na SA5 - GRV006 
#Define CABEC 1
#Define ITENS 2
//  Posições Campos no aHeader
#Define P_X3_TITULO  01 //-- Título
#Define P_X3_CAMPO   02 //-- Campo
#Define P_X3_PICTURE 03 //-- Picture
#Define P_X3_TAMANHO 04 //-- Tamanho
#Define P_X3_DECIMAL 05 //-- Decimal
#Define P_X3_VALID   06 //-- Validação
#Define P_X3_USADO   07 //-- Usado
#Define P_X3_TIPO    08 //-- Tipo
#Define P_X3_F3      09 //-- Consulta Padrão - F3
#Define P_X3_CONTEXT 10 //-- Contexto

User Function XMLeef
	Local  cMsgMT140 := ''
	private lAuto		:= .F. //( ValType(aParam) = "A" ) // Quando for Schedule
// ***** Variaveis da Tabela Temporaria /
	Private oTable as object
	Private aFields as array
	Private nConnect as numeric
	Private lCloseConnect as logical
	Private PcAlias as char
	Private I_PcAlias as char
	Private cTableName as char
	Private cAreaQuery as char
	Private cQuerySQL as char
// ************ LEEF ************************/
	Private aHoBrw2 := {}
	Private	cMarca := "OK"
	private cArqXML := ''
	cFilAnt := FWPesqSM0("M0_FILIAL")
	aRet :={cEmpAnt,cFilAnt}
	cArqXML:= PegArq()
	if ChkFldXml(cArqXML)
		//if CHKCNPJXML(cArqXML,cEmpAnt,cFilAnt)
		cCodEmp:=cEmpAnt
		cCodFil:=cFilAnt
		if !(Empty(cCodEmp))  .and.  !(Empty(cCodFil))
			_aParametros := {cCodEmp,cCodFil,cArqXML,lAuto}
			MsgRun( OemToAnsi("Aguarde. Incluindo Pre-Nota ..."),"Processando",{ || cMsgMT140:=U_LeefXML(_aParametros) })
			if Len(cMsgMT140) >0
				MsgAlert(cMsgMT140 , "Retorno da Importação XML")
			endif
		endif
		// endif
	endif
Return

Static Function Vericnpj(cArqXML,_cEmpresa ,_cFilial,cAccKey)
	Local lOk:=.t.
	Local oFile
	local oXML
	Local cErro :=''
	Local oDest
	Local oDestPfPj
	Local cLog:=''
	Local aSM0Data1 := FWSM0Util():GetSM0Data( _cEmpresa ,_cFilial , { "M0_CGC" } ) //Retorna o M0_CODFIL do grupo 99 e filial 01
	Local cXcnpj:=aSM0Data1[1][2]
	c_cXml :='' 
	oFile := FWFileReader():New(cArqXML)
	if (oFile:Open())
		while (oFile:hasLine())
			c_cXml+=oFile:GetLine()
		end
	else
		cLog+= "Arquivo: " + cArqXML + CRLF
		cLog+= "Nao foi possivel abrir o arquivo." + CRLF
		cLog+= "Erro: "+ cValToChar( FError() ) + CRLF
		lOk := .F.
	endif
	oFile:Close()
	if lOk
		oXML := xmlParser(c_cXml, "_", @cErro, "")
		If !Empty(cErro)
			cLog+= "Arquivo: " + cArqXML + CRLF
			cLog+= "Nao foi possivel Ler o arquivo XML."+ CRLF
			cLog+= "Erro: "+ cValToChar( cErro ) + CRLF
			cLog+= "Problema com o arquivo XML. Verifique:"+ CRLF
			lOk := .F.
		EndIf
	EndIf
	if !(lOk)
		MsgAlert(cLog, "Problemas no XML")
	else
		lOkDe:=.T.
		oDest := oXML:_NFEPROC:_NFE:_INFNFE:_DEST
		//  a função LFTagVld somente valida se existe a TAG(parametro 2) no Obj(paramtro 1)
		LFTagVld( oDest, {"_CNPJ"}, @lOkDe, "AND")
		oDestPfPj := Iif( lOkDe, oDest:_CNPJ, oDest:_CPF )

		cCnpjXml:=AllTrim(oDestPfPj:TEXT)
		if alltrim(cXcnpj) <> Alltrim(cCnpjXml)
			MsgAlert( "XML com o CNPJ Divergente da Empresa/Filial da Account ID " +CRLF +;
				"Cnpj do XML = "+cCnpjXml + CRLF +;
				"Account ID: "+cAccKey+ CRLF + ;
				"Empresa: "+ _cEmpresa + CRLF +;
				"Filial : "+ _cFilial + CRLF +;
				"CNPJ   : "+ cXcnpj , "Divergencia de CNPJ")
			lOk:=.F.
		endif
	endif
	FreeObj(oXML)
	FreeObj(oDest)
	FreeObj(oDestPfPj)
Return(lOk)


static Function PegArq()
	Local cTipo		:= 'Arquivos .xml |*.xml'
	Local cNewArq	:= cGetFile( cTipo , 'Selecione o arquivo' )
	IF Empty( cNewArq )
		Return
	EndIf
Return(cNewArq)

Static Function PegaAcID(cDesc,cAccIDRet,cProduto)
	Local lSaiOk := .F.
	Private cAccKey := Space(TamSX3('Z3_CODIGO')[1])
	Private aRet :={'','','Não encontrada o AccontID',{} ,cProduto,cAccIDRet}
	if !(empty(cAccIDRet))
		cAccKey:= cAccIDRet
	endif
	SetPrvt("oDlg2","oSay1","oGet1")
	oDlg2      := MSDialog():New( 100,229,221,656, cDesc,,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Account ID :"},oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
	oGet1      := TGet():New( 016,004,{|u| If(PCount()>0,cAccKey:=u,cAccKey)},oDlg2,060,008,X3Picture('Z3_CODIGO'),{|| MsgRun( OemToAnsi("Validando AccountID"),"Validando... " +cAccKey ,{ || u_vldACCID(cAccKey,.F.) })},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ3","cAccKey",,,,)
	oBtn1      := TButton():New( 032,004,"OK",oDlg2,{|| lSaiOk:=.T., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 032,044,"Sair ",oDlg2,{|| cAccKey:='',lSaiOk:=.F., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oDlg2:Activate(,,,.T.)
	if lSaiOk
		cAccIDRet := cAccKey
		cXemp:=cEmpAnt  
		cXfil:= cFilAnt
		cXcli:=left(cAccIDRet,6)
		aRet:={cXemp,cXfil,cXcli,{},cProduto,cAccIDRet}
	endif
Return(aRet)



Static Function ChkFldXml(cArqXML)
	Local cDrive, cDir, cNome, cExt
	local cImportar := ""
	local cImportado:= ""
	local cRejeitado:= ""
	Local cBsFldXML := '\xml'
	local lRetCpy := .F.
	if (empty(cArqXML))
		FwAlertWarning('Arquivo XML vazio !',"Validador do XML")
		return(lRetCpy)
	endif
	//   BLOCO PARA ENVIAR O ARQUIVO PARA ROOTPATH DO PROTHEUS
	cImportar  := cBsFldXML+'\01-importar\'	//-- Pasta para leitura dos XMLs - Fixado na Implantação
	cImportado := cBsFldXML+'\02-importado\'	//-- Pasta para guarda dos XMLs importados
	cRejeitado := cBsFldXML+'\03-rejeitado\'	//-- Pasta para armazenar XMLs rejeitados na importação
	cMsgPasta	:=''
	if !(file(cBsFldXML + "."))
		if !(makeDir(cBsFldXML) == 0)
			cMsgPasta +='Criando Pasta ' +cBsFldXML +'... ERRO '
		endif
	endIf
	if !(file(cImportar + "."))
		if !(makeDir(cImportar) == 0)
			cMsgPasta +='Criando Pasta ' +cImportar +'... ERRO '
		endif
	endIf
	//-- Pasta para guarda dos XMLs importados
	if !(file(cImportado + "."))
		if !(makeDir(cImportado) == 0)
			cMsgPasta +='Criando Pasta ' +cImportado +'... ERRO '
		endif
	endIf
	//-- Pasta para armazenar XMLs rejeitados na importação
	if !(file(cRejeitado + "."))
		if !(makeDir(cRejeitado) == 0)
			cMsgPasta +='Criando Pasta ' +cRejeitado +'... ERRO '
		endif
	endIf
	if !(empty(cMsgPasta))
		FwAlertWarning(cMsgPasta,"Criar pastas")
	endif
	SplitPath( cArqXML, @cDrive, @cDir, @cNome, @cExt )
	c_cXml := cImportar + cNome + cExt
	cArqDestino :=c_cXml
	if !(empty(cArqXML))
		if !(lRetCpy:=__CopyFile( cArqXML, cArqDestino ))
			FwAlertWarning("Não foi possivel gravar o arquivo XML."+ CRLF + "Destino Negado: "+ cArqDestino,"Validador do XML")
		endif
	endif
Return(lRetCpy)


User Function vldACCID(vlcAccKey,lCnpj)
	Local lRetorna := .T.
	Local cProdu 	:= ''
	Local cXemp 	:= ''
	Local cQry 		:= ''
	Default lCnpj := .F.
	if empty(vlcAccKey)
		// MsgAlert("Account Id em Branco", "Problemas ao Procurar AccountID: "+vlcAccKey)
		Return(.t.)
	endif
	cQry := " SELECT Z3_OPERD "
	cQry += " FROM  SZ3010 SZ3 "
	cQry += " WHERE SZ3.Z3_CODIGO = '"+vlcAccKey+"' AND SZ3.D_E_L_E_T_ = ' ' "
	If Select("TSZ3") <> 0
		DBSelectArea("TSZ3")
		TSZ3->( DBCloseArea() )
	endif
	TCQUERY cQry NEW ALIAS "TSZ3"
	dbSelectArea("TSZ3")
	TSZ3->(Dbgotop())
	if TSZ3->(eof())
		TSZ3->( DBCloseArea() )
		MsgAlert("Não foi possivel encontrar AccountID na Tabela SZ3", "Problemas ao Procurar AccountID: "+vlcAccKey)
		Return(.F.)
	endif
	cProdu := TSZ3->Z3_OPERD
	if Empty(cProdu)
//		MsgAlert("Campo Z3_OPERD VAZIO - SEM PRODUTO ! ", "Problemas ao Procurar AccountID: "+vlcAccKey)
	endif
	TSZ3->( DBCloseArea() )
	cXfil:= cFilAnt
	cXemp:= cEmpAnt
	if !(Empty(cProdu))
		cQry := " SELECT SB1.B1_COD,SB1.B1_DESC "
		cQry += " FROM  SB1"+cXemp+"0 SB1 "
		cQry += " WHERE SB1.B1_OPERD = '"+cProdu+"' "
		If Select("TSB1") <> 0
			DBSelectArea("TSB1")
			TSB1->( DBCloseArea() )
		endif
		TCQUERY cQry NEW ALIAS "TSB1"
		dbSelectArea("TSB1")
		if TSB1->(eof())
			//MsgAlert("Não foi possivel encontra na tabela SB1"+cXemp+"0 o B1_OPERD = "+cProdu+" !", "Problemas ao Procurar AccountID: "+vlcAccKey)
		endif
		TSB1->( DBCloseArea() )
	else
//		if !(Empty(cProduto))
//			MsgAlert("Produto Vazio na SZ3(Accounts) porém existe  na Amarração Produto Fornecedor"+CRLF +"Encontrado nesta Amarração o codigo "+cProdu, "Busca de Produto na AccountID: "+vlcAccKey)
//		endif
	endif
	if lCnpj
//		lRetorna:=Vericnpj(cArqXML,cXemp,cXfil,vlcAccKey)
//		if !(lRetorna)
//			cAccKey:=''
//		endif
	endif
Return lRetorna




Static Function CHKCNPJXML(cArqXML,_cEmpresa ,_cFilial)
	Local lOk:=.F.
	Local oFile
	local oXML
	Local cErro :=''
	Local oDest
	Local oDestPfPj
	Local cLog:=''
	Local aSM0Data1 := FWSM0Util():GetSM0Data( cEmpAnt,cFilAnt , { "M0_CGC" } ) //Retorna o M0_CODFIL do grupo 99 e filial 01
	Local cCNPJCHK:=aSM0Data1[1][2]
	Local c_cXml :=''
	if file(cArqXML)
		lOk:=.T.
		oFile := FWFileReader():New(cArqXML)
		if (oFile:Open())
			while (oFile:hasLine())
				c_cXml+=oFile:GetLine()
			end
		else
			cLog+= "Arquivo: " + cArqXML + CRLF
			cLog+= "Nao foi possivel abrir o arquivo." + CRLF
			cLog+= "Erro: "+ cValToChar( FError() ) + CRLF
			lOk := .F.
		endif
		oFile:Close()
		if lOk
			oXML := xmlParser(c_cXml, "_", @cErro, "")
			If !Empty(cErro)
				cLog+= "Arquivo: " + cArqXML + CRLF
				cLog+= "Nao foi possivel Ler o arquivo XML."+ CRLF
				cLog+= "Erro: "+ cValToChar( cErro ) + CRLF
				cLog+= "Problema com o arquivo XML. Verifique:"+ CRLF
				lOk := .F.
				FwAlertWarning(cLog, "Problemas no XML")
			EndIf
			poXML:=oXML
			aObj_Xml := ClassDataArr(poXml)
			If !(Ascan(aObj_Xml,{|x| Upper(x[1]) == "_NFEPROC" }) > 0)
				cLog+= "Problema com o arquivo XML. Verifique:"+CRLF+" Tag _NFEPROC não encontrada"
				lOk := .F.
				FwAlertWarning(cLog, "Problemas no XML")
			EndIf
		endif
		if lOk
			lOkDe:=.T.
			oDest := oXML:_NFEPROC:_NFE:_INFNFE:_DEST
			LFTagVld( oDest, {"_CNPJ"}, @lOkDe, "AND")
			oDestPfPj := Iif( lOkDe, oDest:_CNPJ, oDest:_CPF )
			cCnpjXml:=AllTrim(oDestPfPj:TEXT)
			if alltrim(cCNPJCHK) <> Alltrim(cCnpjXml)
				FwAlertWarning( "XML com o CNPJ Divergente da Empresa/Filial " +CRLF +;
					"Cnpj do XML  : "+cCnpjXml + CRLF +;
					"Empresa      : "+ cEmpAnt + CRLF +;
					"Filial       : "+ cFilAnt + CRLF +;
					"CNPJ         : "+ cCNPJCHK , "Divergencia de CNPJ")
				lOk:=.F.
			endif
		endif
		FreeObj(oXML)
		FreeObj(oDest)
		FreeObj(oDestPfPj)
	endif
Return(lOk)

/*/{Protheus.doc} AccIDeC
Função que retorna a Empresa, Filia e Cliente de um Accont ID, Exclusivo da e-Core
@type function (Static)
@version 1.0
@author Daniel Assis
@since 5/6/2022
@param cAccKey, character, Codigodo Account Id  Ex: 00000-7172
@return Array, Retorna Array com 3 posições contendo Codigo do Empresa (grupo), Filial e Cliente Ret[1]<BR>Ret[1] = '01' Ret[2] = '0101' Ret[3] = '000000'
/*/
static Function  AccIDeC(vlcAccKey)
	Local cXemp,cXfil,cXcli := ''
	Local cProdu := ''
	Local aProdu := {}
	//Local nE:=0
	//Local aEmp		:={"01","02","03","05"}
	cQry := " SELECT Z3_OPERD "
	cQry += " FROM  SZ3010 SZ3 "
	cQry += " WHERE SZ3.Z3_CODIGO = '"+vlcAccKey+"' AND SZ3.D_E_L_E_T_ = ' ' "
	If Select("TSZ3") <> 0
		DBSelectArea("TSZ3")
		TSZ3->( DBCloseArea() )
	endif
	TCQUERY cQry NEW ALIAS "TSZ3"
	dbSelectArea("TSZ3")
	TSZ3->(Dbgotop())
	if TSZ3->(eof())
		MsgAlert("Não foi possivel encontrar AccountID na Tabela SZ3", "Problemas ao Procurar AccountID: "+vlcAccKey)
		return({'','','Não encontrada o AccontID','Account ID = ' + vlcAccKey,vlcAccKey})
	endif
	cProdu := alltrim(TSZ3->Z3_OPERD)
	TSZ3->( DBCloseArea() )
	if !(Empty(cProdu))
//		MsgAlert("Não foi possivel encontrar Z3_OPERD, ele estyá vazio na Tabela SZ3", "Problemas ao Procurar AccountID: "+vlcAccKey)
//	endif
		cXemp:=cEmpAnt  // aEmp[nE]
		cXfil:= cFilAnt
		cXcli:=left(vlcAccKey,6)
		cQry := " SELECT SB1.B1_COD,SB1.B1_DESC "
		cQry += " FROM  SB1"+cXemp+"0 SB1 "
		cQry += " WHERE SB1.B1_OPERD = '"+cProdu+"' "
		If Select("TSB1") <> 0
			DBSelectArea("TSB1")
			TSB1->( DBCloseArea() )
		endif
		TCQUERY cQry NEW ALIAS "TSB1"
		dbSelectArea("TSB1")
		do while !(TSB1->(eof()))
//		aadd(aProdu,{TSB1->B1_COD,TSB1->B1_DESC})
			aadd(aProdu,TSB1->B1_COD)
			TSB1->(DbSkip())
		enddo
		TSB1->( DBCloseArea())
	endif
Return({cXemp,cXfil,cXcli,aProdu,cProdu,vlcAccKey})






Static Function LerXML(cXml)

	Local oXML 		:= TXMLManager():New()
	Local aItemNFx	:= {}
	Local aItens	:= {}
	Local nFolder	:= 0
	Local nItens	:= 0

	Default cXml		:= ""

	If ( ! Empty( cXML ) .And. ( oXML:Read( cXML,,"ISO-8859-1" ) ) )
		//-------------------------------------------------------------------
		// Recupera os menus principais do XML
		//-------------------------------------------------------------------
		aItemNFx := oXML:XPathGetChildArray("/DET")

		For nFolder := 1 To Len(aItemNFx)
			//-------------------------------------------------------------------
			// Recupera os submenus do XML
			//-------------------------------------------------------------------
			aItens := oXML:XPathGetChildArray( aItemNFx[nFolder][2] )

			//-------------------------------------------------------------------
			// Cria menus principais no objeto do menu
			//-------------------------------------------------------------------
//		cMenuItem := oMenu:AddFolder( aItens[1][3], "E" ) //Descrição do Menu principal
//		oMenuItem := oMenu:GetItem( cMenuItem )

			For nItens := 1 To Len(aItens)
				If aItens[nItens][1]   == "Content"
					//-------------------------------------------------------------------
					// monta a string com a expressão da rotina para execução no menu
					//-------------------------------------------------------------------
//				cRotina := CRM290Format(	oXML:XPathGetNodeValue( aItens[nItens][2] + "/Function"  ) ,;
//											oXML:XPathGetNodeValue( aItens[nItens][2] + "/RotName"   ) ,;
//											oXML:XPathGetNodeValue( aItens[nItens][2] + "/Operation" ) ,;
//											oXML:XPathGetNodeValue( aItens[nItens][2] + "/Alias" )	)
					//-------------------------------------------------------------------
					// Coloca rotina no objeto do menu
					//-------------------------------------------------------------------
//				oMenuItem:AddContent( oXML:XPathGetNodeValue( aItens[nItens][2] +"/Description" ), "E", cRotina  )				
				EndIf
			Next nItens

		Next nFolder
	EndIf

	If oXML <> Nil
		FreeObj( oXML )
	EndIf

Return














