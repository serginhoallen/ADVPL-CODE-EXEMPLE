#include "Totvs.ch"
#include "FwMvcDef.ch"
#Include "XmlXFun.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
/* Colunas Array itens da NF (aItem) utilizado na funcao LFNfeImp */
#Define 	P_D1_PEDIDO	12
#Define 	P_D1_ITEMPC 13
/* Versoes suportada por esse importador */
#Define 	CNFVERSAO		"4.00"	//-- Maior versão compatibilizada em 05/04/2018
#Define 	CCTVERSAO		"3.00"	//-- Maior versão compatibilizada
/* Indices do Array de dados a serem gravados na SA5 - GRV006 */
#Define CABEC 1
#Define ITENS 2
/* Posições Campos no aHeader */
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
/***** Variaveis da Tabela Temporaria ****/
	Private oTable as object
	Private aFields as array
	Private nConnect as numeric
	Private lCloseConnect as logical
	Private PcAlias as char
	Private I_PcAlias as char
	Private cTableName as char
	Private cAreaQuery as char
	Private cQuerySQL as char
/************ LEEF ************************/
	Private aHoBrw2 := {}
	Private	cMarca := "OK"
	private cArqXML := ''



	//dbSelectArea('SM0')
	//cRecSM0 := SM0->(recno())
	//SM0->( dbSetOrder(1) )
	//SM0->( dbGoTop() )
	//while !SM0->(eof()) .and. SM0->M0_CODIGO == cEmpAnt // .and. left(SM0->M0_CGC,8) <> '11048206' //-- Exceto TransGP
	//	dbSelectArea('SM0')
	//	dbSkip()
	//endDo
	//SM0->( dbGoTo(cRecSM0) )
	cFilAnt := FWPesqSM0("M0_FILIAL")
	cArqXML:= PegArq()
	if !(empty(cArqXML))
		aRetAcc	:= XPegaAcID(cArqXML)
		cCodEmp:=aRetAcc[1]
		cCodFil:=aRetAcc[2]
		if !(Empty(cCodEmp))  .and.  !(Empty(cCodFil))
			_aParametros := {cCodEmp,cCodFil,cArqXML,lAuto}
			conout("### STARTJOB -  INICIANDO GRAVACAO XML DA NOTA NA EMPRESA "+cCodEmp+ " Filial:"+cCodFil + " DENTRO DO WHILE" )
			//MsgRun( OemToAnsi("Aguarde. Incluindo Pre-Nota ..."),"Processando",{ || cMsgMT140:=StartJob("U_LeefXML",GetEnvServer(),.T.,_aParametros) })

			MsgRun( OemToAnsi("Aguarde. Incluindo Pre-Nota ..."),"Processando",{ || U_LeefXML(_aParametros) })

			// cMsgRet:=StartJob("U_LeefXML",GetEnvServer(),.T.,_aParametros)
			conout("### STARTJOB -  FINALIZANDO GRAVACAO XML DA NOTA NA EMPRESA "+cCodEmp+ " Filial:"+cCodFil + " DENTRO DO WHILE" )
			if Len(cMsgMT140) >0
				MsgAlert(cMsgMT140 , "Retorno da Importação XML")
			endif
		endif
	endif
Return

static Function PegArq()
	Local cTipo		:= 'Arquivos .xml |*.xml'
	Local cNewArq	:= cGetFile( cTipo , 'Selecione o arquivo' )
	IF Empty( cNewArq )
		Return
	EndIf
Return(cNewArq)

Static Function PegaAcID(cDesc)
	local nx := 1
	Local lSaiOk := .F.
	Local lInverte 	:= .F.
	Private cAccKey := Space(TamSX3('Z3_CODIGO')[1])
	Private aRet :={'','','Não encontrada o AccontID','NO Account ID' ,"NoAccId"}
	SetPrvt("oDlg2","oSay1","oGet1")
	oDlg2      := MSDialog():New( 100,229,221,656,"Busca Account ID do produto " + cDesc,,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Informe o Account ID:"},oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
	oGet1      := TGet():New( 016,004,{|u| If(PCount()>0,cAccKey:=u,cAccKey)},oDlg2,060,008,X3Picture('Z3_CODIGO'),{|| MsgRun( OemToAnsi("Validando AccountID"),"Validando... " +cAccKey ,{ || u_vldACCID(cAccKey,.T.) })},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ3","cAccKey",,,,)
	oBtn1      := TButton():New( 032,004,"OK",oDlg2,{|| lSaiOk:=.T., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 032,044,"Sair ",oDlg2,{|| cAccKey:='',lSaiOk:=.F., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oDlg2:Activate(,,,.T.)
	if lSaiOk
		MsgRun( OemToAnsi("Validando XML x AccountID X Empresa X  Produtos  ..."),"Processando",{ || aRet:=AccIDeC(cAccKey) })
		
		if len(aRet)>5
			//   BLOCO PARA ENVIAR O ARQUIVO PARA ROOTPATH DO PROTHEUS
			/*
			cImportar  := '\xml\01-importar\'	//-- Pasta para leitura dos XMLs - Fixado na Implantação
			cImportado := '\xml\02-importado\'	//-- Pasta para guarda dos XMLs importados
			cRejeitado := '\xml\03-rejeitado\'	//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cImportar + "."))
				makeDir(cImportar)
			endIf
			//-- Pasta para guarda dos XMLs importados
			if !(file(cImportado + "."))
				makeDir(cImportado)
			endIf
			//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cRejeitado + "."))
				makeDir(cRejeitado)
			endIf
			// Verifico se a barra foi preenchida
			cImportar := IIf( Right( Trim( cImportar ), 1 ) <> "\", Trim( cImportar ) + "\", Trim( cImportar ) )
			//-- Cria a estrutura de pastas no diretorio para a unidade
			if !(file(cImportar + "."))
				makeDir(cImportar)
			endIf
			//-- Pasta para guarda dos XMLs importados
			if !(file(cImportado + "."))
				makeDir(cImportado)
			endIf
			//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cRejeitado + "."))
				makeDir(cRejeitado)
			endIf
			SplitPath( cArqXML, @cDrive, @cDir, @cNome, @cExt )
			c_cXml := cImportar + cNome + cExt
			cArqDestino :=c_cXml
			if !(empty(cArqXML))
				lRetCpy:=__CopyFile( cArqXML, cArqDestino )
			endif
			*/
			// FIM DO BLOCO
			aRet[6] := cAccKey
			cProdu:=aRet[6]

			cXemp:=aRet[1]
			if len(aRet[4]) > 1
				cQry := " SELECT SB1.B1_COD,B1_DESC "
				cQry += " FROM  SB1"+cXemp+"0 SB1 "
				cQry += " WHERE SB1.B1_OPERD = '"+cProdu+"' "
				If Select("TSB1") <> 0
					DBSelectArea("TSB1")
					TSB1->( DBCloseArea() )
				endif
				TCQUERY cQry NEW ALIAS "TSB1"
				aKmp :={"B1_COD","B1_DESC"}
				aInd :={{"B1_COD"},{"B1_DESC"}}
				aCampos:={}
				aHoBrw2:={}
				Aadd(aHoBrw2,{"OK"       ,,"X","@!'"})
				Aadd(aHoBrw2,{"B1_COD"  	,,"Cod.Produto",PesqPict('SB1',"B1_COD")})
				Aadd(aHoBrw2,{"B1_DESC"     ,,"Descrição"    ,PesqPict('SB1',"B1_DESC")})
				aAdd(aCampos,{"OK", "C", 2 ,0})
				For nx:=1 to len(aKmp)
					nTamCmp := TamSx3(aKmp[nx])[1]
					nDecCmp := TamSx3(aKmp[nx])[2]
					aAdd(aCampos,{ aKmp[nx], TamSx3(aKmp[nx])[3] , nTamCmp ,nDecCmp})
				Next nx
				PcAlias:=LfNwTb(aCampos,aInd)
				FillTmp(aCampos)
/*

	Private oMark  := NIL
	Private cMark  := GetMark()
	Local lInverte 	:= .F.

			oMark := MsSelect():New("MTRB","OK","",aCpos,@lInverte,@cMark,{10,5,_oDlg:nClientHeight / 2 - 45, _oDlg:nClientWidth / 2 - 20},,,,,aCores)
			oMark:bMark := {|| _MarkTRB() }
			@ (_oDlg:nClientHeight / 2 - 35), 090  BUTTON "Imprimir"   SIZE 60, 14 ACTION Processa({|| IniciaBol() }) OBJECT oBtnConf
			@ (_oDlg:nClientHeight / 2 - 35), 170  BUTTON "(Des)Marca"   SIZE 60, 14 ACTION Processa({|| _Markall() }) OBJECT oBtnConf


Static Function _MarkTRB()
	RecLock("MTRB",.F.)
	If Marked("OK")
		MTRB->OK := cMark
	Else
		MTRB->OK := ""
	Endif
	MsUnLock()
	oMark:oBrowse:Refresh()
Return()

Static Function _MarkAll()
	MTRB->(dbGoTop())
	While MTRB->(!EoF())
		RecLock("MTRB",.F.)
		If !Marked("OK")
			MTRB->OK := cMark
		Else
			MTRB->OK := ""
		Endif
		MsUnLock()
		MTRB->(dbSkip())
	Enddo
	MTRB->(dbGoTop())
	oMark:oBrowse:Refresh()
Return()


*/


				oDlg1:= MSDialog():New( 142,235,577,1055,"Tela Escolha Produto",,,.F.,,,,,,.T.,,,.T. )
				oBrw2:= MsSelect():New( PcAlias,"OK","",aHoBrw2,@lInverte,@cMarca,{004,004,210,350},,,)
				oBrw2:bMark := { || ( fGetMkA(), oBrw2:oBrowse:Refresh() ) }
				//oBrw2:oBrowse:lHasMark := .T.
				//oBrw2:oBrowse:lCanAllMark := .F.
				oDlg1:Activate(,,,.T.,/*{||msgstop('validou!'),.T.}*/,,{||/*msgstop('Acumulando dados'),,msgstop('Terminou o acumulo')*/,lfRefresh()} )
				DbSelectArea(PcAlias)
				(PcAlias)->(DbGotop())
				While (PcAlias)->(!Eof())
					if ((PcAlias)->(OK) <> '  ')
						aRet[4] :=(PcAlias)->(B1_COD)
					endif
					(PcAlias)->(dBskip())
				enddo
				fTabTem("PcAlias",oTable)
			else
				cd:=aRet[4,1]
				sleep(500)
				aRet[4] :=cd
			endif
		endif
	endif

Return(aRet)



Static Function XPegaAcID(cArqXML)
	Local cDrive, cDir, cNome, cExt
	local lRetCpy:=.F.
	local cImportar := ""
	local cImportado:= ""
	local cRejeitado:= ""
	Private aRet :={cEmpAnt,cFilAnt}
	
			//   BLOCO PARA ENVIAR O ARQUIVO PARA ROOTPATH DO PROTHEUS

			cImportar  := '\xml\01-importar\'	//-- Pasta para leitura dos XMLs - Fixado na Implantação
			cImportado := '\xml\02-importado\'	//-- Pasta para guarda dos XMLs importados
			cRejeitado := '\xml\03-rejeitado\'	//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cImportar + "."))
				makeDir(cImportar)
			endIf
			//-- Pasta para guarda dos XMLs importados
			if !(file(cImportado + "."))
				makeDir(cImportado)
			endIf
			//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cRejeitado + "."))
				makeDir(cRejeitado)
			endIf
			// Verifico se a barra foi preenchida
			cImportar := IIf( Right( Trim( cImportar ), 1 ) <> "\", Trim( cImportar ) + "\", Trim( cImportar ) )
			//-- Cria a estrutura de pastas no diretorio para a unidade
			if !(file(cImportar + "."))
				makeDir(cImportar)
			endIf
			//-- Pasta para guarda dos XMLs importados
			if !(file(cImportado + "."))
				makeDir(cImportado)
			endIf
			//-- Pasta para armazenar XMLs rejeitados na importação
			if !(file(cRejeitado + "."))
				makeDir(cRejeitado)
			endIf
			SplitPath( cArqXML, @cDrive, @cDir, @cNome, @cExt )
			c_cXml := cImportar + cNome + cExt
			cArqDestino :=c_cXml
			if !(empty(cArqXML))
				lRetCpy:=__CopyFile( cArqXML, cArqDestino )
			endif
	

Return(aRet)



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
		cAccKey:=''
		Return(.f.)
	endif
	cProdu := TSZ3->Z3_OPERD
	if Empty(cProdu)
		TSZ3->( DBCloseArea() )
		MsgAlert("Campo Z3_OPERD VAZIO - SEM PRODUTO ! ", "Problemas ao Procurar AccountID: "+vlcAccKey)
		cAccKey:=''
		return(.F.)
	endif
	TSZ3->( DBCloseArea() )
	cXfil:= cFilAnt
	cXemp:= cEmpAnt
	/*
	FOR nE:=1 to Len(aEmp)
		cQry := " SELECT SZ2.Z2_FILIAL "
		cQry += " FROM SZ2"+aEmp[nE]+"0 SZ2 "
		cQry += " WHERE SZ2.Z2_EC10 = '"+vlcAccKey+"' AND SZ2.D_E_L_E_T_=' '"
		If Select("TECE") <> 0
			DBSelectArea("TECE")
			TECE->( DBCloseArea() )
		endif
		TCQUERY cQry NEW ALIAS "TECE"
		dbSelectArea("TECE")
		if !(TECE->(eof()))
			cXemp:=aEmp[nE]
			cXfil:=TECE->Z2_FILIAL
		endif
	Next nE
	TECE->( DBCloseArea() )
	if Empty(cXemp) 
		MsgAlert("Não foi possivel encontrar AccountID nas Empresas(SZ2) "+CRLF+"Mas existe na SZ3(Esta tabela não é por empresa diferente da Z2)", "Problemas ao Procurar AccountID: "+vlcAccKey)
		cAccKey:=''
		Return(.F.)
	endif
	*/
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
		TSB1->( DBCloseArea() )
		MsgAlert("Não foi possivel encontra na tabela SB1"+cXemp+"0 o B1_OPERD = "+cProdu+" !", "Problemas ao Procurar AccountID: "+vlcAccKey)
		Return(.F.)
	endif
	TSB1->( DBCloseArea() )
	if lCnpj
		lRetorna:=Vericnpj(cArqXML,cXemp,cXfil,vlcAccKey)
		if !(lRetorna)
			cAccKey:=''
		endif
	endif
Return lRetorna




Static Function Vericnpj(cArqXML,_cEmpresa ,_cFilial,cAccKey)
	Local lOk:=.t.
	Local oFile
	local oXML
	Local cErro :=''
	Local oDest
	Local oDestPfPj
//local nXml := 0
	Local cLog:=''
	Local aSM0Data1 := FWSM0Util():GetSM0Data( _cEmpresa ,_cFilial , { "M0_CGC" } ) //Retorna o M0_CODFIL do grupo 99 e filial 01
	Local cXcnpj:=aSM0Data1[1][2]
/*	If ( nXml := fOpen( cArqXML, 0 ) ) < 0
		cLog+= "Arquivo: " + cArqXML + CRLF 
		cLog+= "Nao foi possivel abrir o arquivo." + CRLF 
		cLog+= "Erro: "+ cValToChar( FError() ) + CRLF 
		lOk := .F.
	Else
	*/
	c_cXml :='' // fReadStr(nXml,cArqXML)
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
	cProdu := TSZ3->Z3_OPERD
	if Empty(cProdu)
		TSZ3->( DBCloseArea() )
		MsgAlert("Não foi possivel encontrar Z3_OPERD, ele estyá vazio na Tabela SZ3", "Problemas ao Procurar AccountID: "+vlcAccKey)
		return({'','','Não encontrada o AccontID','Account ID = ' + vlcAccKey,vlcAccKey})
	endif
	TSZ3->( DBCloseArea() )
	cXfil:=''
	cXemp:= ''
	/*
	FOR nE:=1 to Len(aEmp)
		cQry := " SELECT SZ2.Z2_FILIAL "
		cQry += " FROM SZ2"+aEmp[nE]+"0 SZ2 "
		cQry += " WHERE SZ2.Z2_EC10 = '"+vlcAccKey+"' AND SZ2.D_E_L_E_T_=' '"
		If Select("TECE") <> 0
			DBSelectArea("TECE")
			TECE->( DBCloseArea() )
		endif
		TCQUERY cQry NEW ALIAS "TECE"
		dbSelectArea("TECE")
		if !(TECE->(eof()))
			cXemp:=aEmp[nE]
			cXfil:=TECE->Z2_FILIAL
		endif
	Next nE
	TECE->( DBCloseArea() )
	if Empty(cXemp) 
		MsgAlert("Não foi possivel encontrar AccountID na Tabela SZ2", "Problemas ao Procurar AccountID: "+vlcAccKey)
		return({'','','Não encontrada o AccontID','Account ID = ' + vlcAccKey,vlcAccKey})
	endif
	*/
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
	TSB1->( DBCloseArea() )
Return({cXemp,cXfil,cXcli,aProdu,vlcAccKey,cProdu})

User Function LeefXML(paramixb)
	Local _cEmpresa := paramixb[1] // Usar o paramixb
	Local _cFilial  := paramixb[2]
	Local cXml     	:= paramixb[3]
	
	Local lAuto 	:= paramixb[4]
	local aLog	:= {}
	local aTab	:= {"SA2","SA5","SB1","SF1","SD1","SC7"}
	local nX		:= 0
	local nI		:= 0
	local aNfe	:= {}
//	local aCte	:= {}
	Local oFile
	local oXML
	//  Local oEstXml
	local lOk			:= .F.
	//local lBaixaMail	:= .f. //SuperGetMV( aMvParam[AMVP_04], .F., .F. ) //-- Desativado na Implantação CorpEm
	//local nXml		:= 0
	local nIt			:= 0
	local cErro		:= ""
	Local cDrive, cDir, cNome, cExt
	local cImportar := ""
	local cImportado:= ""
	local cRejeitado:= ""
	local cTipo		:= ""
	local cVersao	:= ""
	local aArq		:= {}
//	local aObj_Xml	:= {}
//	local aMail		:= {}
	local aTag		:= {}
	private lProcessa   := .t.
	private cAccIDRet	:= ""
	private aProduto    := {}
	private aDiret		:= {}	// Diretorios utilizado na importacao por schedule
	private aCpoEsp		:= {}	// Campos tabela especifica
	private aXml		:= {}	// Arquivos xml
	private cURL		:= ""	// Url para conexão com a SEFAZ
	private cAliasEsp	:= ""	// Alias da tabela especifica
	private cAliasCte	:= ""	// Alias da tabela de amarração - Cte de venda x NF de saida
	private cForLoj		:= ""
	private cProduto	:= ""
	private cTesVenda	:= ""
	private cTesCompra  := ""
	private cOper		:= ""
	private cCondPgto	:= ""
	private c_cXml		:= ''
	private nTipoTES	:= 0
	private nBuscaPC	:= 0
	private lConChv 	:= .F.	// Se consulta a chave na SEFAZ
	private lNFeNat		:= .F.	// Se .T. o preenchimento do campo A2_NATUREZ sera obrigatorio
	private nPosD1_QUANT	:= 0
	private nPosD1_VUNIT	:= 0
	private nPosD1_TOTAL	:= 0
	private nPosQtde		:= 0
	private aSM0      := {}
	private cIdProc   := ''
	private cMsgMT := ''
//	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial
	//RPCSetType(3)
	//If RpcSetEnv( _cEmpresa,_cFilial,,,"COM","MATA140",aTab,,,,)
		aSM0Data1 := FWSM0Util():GetSM0Data( _cEmpresa ,_cFilial , { "M0_CGC" } ) //Retorna o M0_CODFIL do grupo 99 e filial 01
		aSM0 :={ aSM0Data1[1][2], _cEmpresa, _cFilial }
		cImportar  := '\xml\01-importar\'	//-- Pasta para leitura dos XMLs - Fixado na Implantação CorpEm
		cImportado := '\xml\02-importado\'	//-- Pasta para guarda dos XMLs importados
		cRejeitado := '\xml\03-rejeitado\'	//-- Pasta para armazenar XMLs rejeitados na importação
		//-- Cria a estrutura de pastas principal no rootpath
		//-- Pasta para leitura dos XMLs - Fixado na Implantação CorpEm
		if !(file(cImportar + "."))
			makeDir(cImportar)
		endIf
		//-- Pasta para guarda dos XMLs importados
		if !(file(cImportado + "."))
			makeDir(cImportado)
		endIf
		//-- Pasta para armazenar XMLs rejeitados na importação
		if !(file(cRejeitado + "."))
			makeDir(cRejeitado)
		endIf
		// cImportar  += cFilAnt+'\'	//-- Pasta da Unidade - Fixado na Implantação CorpEm
		// cImportado += cFilAnt+'\'	//-- Pasta da Unidade - Fixado na Implantação CorpEm
		// cRejeitado += cFilAnt+'\'	//-- Pasta da Unidade - Fixado na Implantação CorpEm
		// Verifico se a barra foi preenchida
		cImportar := IIf( Right( Trim( cImportar ), 1 ) <> "\", Trim( cImportar ) + "\", Trim( cImportar ) )
		//-- Cria a estrutura de pastas no diretorio para a unidade
		//-- Pasta para leitura dos XMLs - Fixado na Implantação CorpEm
		if !(file(cImportar + "."))
			makeDir(cImportar)
		endIf
		//-- Pasta para guarda dos XMLs importados
		if !(file(cImportado + "."))
			makeDir(cImportado)
		endIf
		//-- Pasta para armazenar XMLs rejeitados na importação
		if !(file(cRejeitado + "."))
			makeDir(cRejeitado)
		endIf
		If !lAuto
			//  cImportar := AllTrim( MV_PAR01 )
			//-- Verifico se a barra foi preenchida
			cImportar := IIf( Right( Trim( cImportar ), 1 ) <> "\", Trim( cImportar ) + "\", Trim( cImportar ) )
		EndIf
		aAdd( aDiret, cImportar )
		aAdd( aDiret, cImportado )
		aAdd( aDiret, cRejeitado )
		cArquivo:=cXml
		if Empty(cXml)
			c_cXml := cImportar + "*.XML"
		else
			SplitPath( cXml, @cDrive, @cDir, @cNome, @cExt )
			c_cXml := cImportar + cNome + cExt
/*
			cArqDestino :=c_cXml
			if !(empty(cArquivo))
			//
				lRetCpy:=__CopyFile( cArquivo, cArqDestino )
			endif
*/

        /* Retorno
        cDrive // Resultado: "c:"
        cDir   // Resultado: "\path\"
        cNome  // Resultado: "arquivo"        cExt   // Resultado: ".ext"
        */    
		endif
		aArq := directory( lower(c_cXml) )
		If !lAuto
			ProcRegua( Len( aArq ) )
		EndIf
		For nX := 1 To Len( aArq )
			If !lAuto
				IncProc()
			EndIf
			lOk := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//  Verifica se ha XML a processar    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			c_cXml :='' // fReadStr(nXml,cArqXML)

			oFile := FWFileReader():New(cImportar+aArq[nX,1])
			if (oFile:Open())
				while (oFile:hasLine())
					c_cXml+=oFile:GetLine()
				end
			else
				aAdd(aLog, "Arquivo: " + cImportar + aArq[nX,1] )
				aAdd(aLog, "Nao foi possivel abrir o arquivo." )
				aAdd(aLog, "Erro: "+ cValToChar( FError() ) )
				lOk := .F.
			endif
			oFile:Close()
			if lOk
//		c_cXml := fReadStr(nXml,aArq[nX,2])
				oXML := xmlParser(c_cXml, "_", @cErro, "")
//		fClose(nXml)
				If !Empty(cErro)
					aAdd(aLog, "Arquivo: " + cImportar + aArq[nX,1])
					aAdd(aLog, "Nao foi possivel Ler o arquivo XML." )
					aAdd(aLog, "Erro: "+ cValToChar( cErro ) )
					aAdd(aLog, "Problema com o arquivo XML. Verifique:")
					aAdd(aLog, "- Estrutura do arquivo XML.")
					aAdd(aLog, "- Documento cancelado ou inutilizado.")
					aAdd(aLog, "- Versao do arquivo nao suportada por esse importador. Suporte CT-e/NF-e até: " + CCTVERSAO +"/"+ CNFVERSAO)
					aAdd(aLog, "- ID:12001")
					lOk := .F.
				EndIf
			EndIf
			If lOk
				aTag := {}
				aAdd( aTag, "_CTEPROC" )
				LFTagVld( oXml, aTag, @lOk, "AND")
				cTipo := ""
				If lOk
					cTipo := "CTE"
				Else
					aTag := {}
					aAdd( aTag, "_NFEPROC" )
					LFTagVld( oXml, aTag, @lOk, "AND")
					If lOk
						cTipo := "NFE"
					EndIf
				EndIf
				If lOk
					If cTipo = "CTE"
						aTag := {}
						aAdd( aTag, "_CTE" )
						aAdd( aTag, "_PROTCTE" )
						LFTagVld( oXml:_CTEPROC, aTag, @lOk, "AND")
						If lOk
							aTag := {}
							aAdd( aTag, "_INFCTE" )
							LFTagVld( oXml:_CTEPROC:_CTE, aTag, @lOk, "AND")
							If lOk
								aTag := {}
								aAdd( aTag, "_IDE" )
								aAdd( aTag, "_EMIT" )
								aAdd( aTag, "_REM" )
								aAdd( aTag, "_DEST" )
								aAdd( aTag, "_VPREST" )
								aAdd( aTag, "_VERSAO" )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE, aTag, @lOk, "AND")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_INFPROT" )
								LFTagVld( oXml:_CTEPROC:_PROTCTE, aTag, @lOk, "AND")
							EndIf
						EndIf
						If lOk
							cVersao := oXml:_CTEPROC:_CTE:_INFCTE:_VERSAO:TEXT
							If cVersao > CCTVERSAO // 2.00
								lOk := .F.
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_NCT" )
								aAdd( aTag, "_SERIE" )
								aAdd( aTag, "_DHEMI" )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_IDE, aTag, @lOk, "AND")
								if lOk
									aTag := {}
									aAdd( aTag, "_TOMA03" )
									aAdd( aTag, "_TOMA3" )
									aAdd( aTag, "_TOMA4" )
									LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_IDE, aTag, @lOk, "OR")
								endIf
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_CNPJ" )
								aAdd( aTag, "_CPF" )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_EMIT, aTag, @lOk, "OR")
								If lOk
									aTag := {}
									aAdd( aTag, "_XNOME" )
									LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_EMIT, aTag, @lOk, "AND")
								EndIf
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_CNPJ" )
								aAdd( aTag, "_CPF"  )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_REM, aTag, @lOk, "OR")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_CNPJ" )
								aAdd( aTag, "_CPF" )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_DEST, aTag, @lOk, "OR")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_VTPREST" )
								LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_VPREST, aTag, @lOk, "AND")
							EndIf
						EndIf
					ElseIf cTipo = "NFE"
						aTag := {}
						aAdd( aTag, "_NFE" )
						aAdd( aTag, "_PROTNFE" )
						LFTagVld( oXml:_NFEPROC, aTag, @lOk, "AND")
						If lOk
							aTag := {}
							aAdd( aTag, "_INFNFE" )
							LFTagVld( oXml:_NFEPROC:_NFE, aTag, @lOk, "AND")
							If lOk
								aTag := {}
								aAdd( aTag, "_IDE" )
								aAdd( aTag, "_EMIT" )
								aAdd( aTag, "_DEST" )
								aAdd( aTag, "_DET" )
								aAdd( aTag, "_VERSAO" )
								LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE, aTag, @lOk, "AND")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_INFPROT" )
								LFTagVld( oXml:_NFEPROC:_PROTNFE, aTag, @lOk, "AND")
							EndIf
						EndIf
						If lOk
							cVersao := oXml:_NFEPROC:_NFE:_INFNFE:_VERSAO:TEXT
							If cVersao > CNFVERSAO // 4.00 -- 06/04/2018
								lOk := .F.
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_NNF" )
								aAdd( aTag, "_SERIE" )
								aAdd( aTag, "_CUF" )
								aAdd( aTag, IIf( cVersao < '2.00', "_DEMI", "_DHEMI" ) )	//-- 4.00 05/04/2018
//							aAdd( aTag, IIf( cVersao < CNFVERSAO, "_DEMI", "_DHEMI" ) )
								LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_IDE, aTag, @lOk, "AND")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_CNPJ" )
								LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DEST, aTag, @lOk, "AND")
							EndIf
							If lOk
								aTag := {}
								aAdd( aTag, "_CNPJ" )
								aAdd( aTag, "_CPF" )
								LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_EMIT, aTag, @lOk, "OR")
							EndIf
							If lOk
								If ( lOk := ValType( XmlChildEx( oXml:_NFEPROC:_NFE:_INFNFE, "_DET") ) == "O" )
									aTag := {}
									aAdd( aTag, "_PROD" )
									LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET, aTag, @lOk, "AND")
									If lOk
										aTag := {}
										aAdd( aTag, "_QCOM"	)
										aAdd( aTag, "_VUNCOM"	)
										aAdd( aTag, "_CPROD"	)
										aAdd( aTag, "_XPROD"	)
										LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET:_PROD, aTag, @lOk, "AND")
									EndIf
								ElseIf	 ( lOk := ValType( XmlChildEx( oXml:_NFEPROC:_NFE:_INFNFE, "_DET") ) == "A" )
									For nIt := 1 To Len( oXml:_NFEPROC:_NFE:_INFNFE:_DET )
										aTag := {}
										aAdd( aTag, "_PROD" )
										LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET[nIt], aTag, @lOk, "AND")
										If lOk
											aTag := {}
											aAdd( aTag, "_QCOM" )
											aAdd( aTag, "_VUNCOM" )
											aAdd( aTag, "_CPROD" )
											aAdd( aTag, "_XPROD" )
											LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET[nIt]:_PROD, aTag, @lOk, "AND")
										EndIf
										If !lOk
											Exit
										EndIf
									Next nIt
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				If lOk
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//  Array private com os xmls
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd(aXml, { 	cImportar + aArq[nX,1],; 	// 1 Pasta + Arquivo
					oXml,;					// 2 Objeto XML
					c_cXml,;					// 3 String XML
					cTipo,; 				// 4 Tipo de arquivo (CTE ou NFE)
					cVersao;
						} )				// 5 Versao do arquivo XML
				Else
					aAdd(aLog, "Arquivo: " + aArq[nX,1])
					aAdd(aLog, "Problema com o arquivo XML. Verifique:")
					aAdd(aLog, "- Estrutura do arquivo XML.")
					aAdd(aLog, "- Documento cancelado ou inutilizado.")
					aAdd(aLog, "- Versao do arquivo nao suportada por esse importador. Suporte CT-e/NF-e até: " + CCTVERSAO +"/"+ CNFVERSAO)
					aAdd(aLog, "- ID:13001")
					f006GrvLog( 'A', '', '', '', '', cTipo, '', c_cXml, aArq[nX,1], aLog )
				EndIf
			EndIf
		Next
		if Len(aXml) > 0
			// Incluir
			if aScan( aXml, {|x| x[4] = "CTE"} ) == 0 //CTE Ausente na lista
				LFNfeImp(aXml,lAuto)
				//elseIf aScan( aXml, {|x| x[4] = "NFE"} ) == 0 //NFE Ausente na lista
				//	LFCteImp(aXml)
			else//Há NFE e CTE na lista
				//------------------------------
				// Separa os arquivos NFE e CTE
				//------------------------------
				for nI := 1 to len(aXml)
					if aXml[nI,4] == "NFE"
						aAdd( aNfe, aXml[nI] )
					endIf
					//if aXml[nI,4] == "CTE"
					//	aAdd( aCte, aXml[nI] )
					//endIf
				next nI
				//--------------------------------------------
				// Armazena os Logs para cada um dos arquivos
				//--------------------------------------------
				LFNfeImp(aNfe,lAuto)
				//LFCteImp(aCte)
			endIf
		endIf
	//	RpcClearEnv()
	//else
	//	RpcClearEnv()
	//	MsgAlert("Não foi possivel abrir Empresa ", "Problemas ao acessar Empresa")
	//endif
Return(cMsgMT)


Static Function LFNfeImp(aXml,lAuto)
	local oInfP
	local oIden
	local oEmit
	local oDest
	local oItNf
	local oDestPfPj
	local oTrans
//	local oVolume
	local oTransporta
	local nI			:= 0
	local nX			:= 0
	local nIt			:= 0
	local nDoc			:= 0
	local nQtdVol		:= 0
	local nPICM			:= 0
	local nMostraTela	:= 0
	local nPesoL		:= 0
	local nPesoB		:= 0
	local aCab		:= {}
	local aItem		:= {}
	local aItens	:= {}
	//local aPedido	:= {}
	//local aItemAux	:= {}
	local aLog		:= {}
//	local aIdxLog	:= {}
	local aNotFMsg	:= {}
	local aMsg		:= {}
	local aConChv	:= {}
	local aVolumes	:= {}
	local cTipoNf	:= "N"
	local cTesOri	:= ""
	local cTesDev	:= ""
	//local cNfOri	:= ""
	//local cNfSerOri := ""
	//local cNfIteOri := ""
	local cQuery    := ""
	//	local cQryTmp	:= GetNextAlias()
	//local cTab		:= ""
	//local cTexto		:= ""
	local cCodFor 	:= ""
	local cLojFor 	:= ""
	local cEstFor	:= ""
	local cDoc		:= ""
	local cSerie		:= ""
	local cChvNfe	:= ""
	local cUmNfe		:= ""
	local cCnpj		:= ""
	//local cPedido	:= ""
	//	local cItem		:= ""
	local cModFrete	:= ""
	local cEspXML	:= ""
	local cPesoL	:= ""
	local cPesoB	:= ""
	local cTransPfPj:= ""
	local cTranspCod:= ""
//	local lNfe		:= .F.
	local lFornec	:= .F.
//	local lIncEsp 	:= .T.
	local lSimula	:= .F.   // ASSIS TROCA AQUI (era .f.)
	local lOk			:= .F.
	local lIncluiPC		:= .F.	// Determina se ira incluir os dados do PC no MATA140
	//local lOld			:= .F.  // Retorna os PC mais antigos
//	local lExistBlock	:= ExistBlock("F006NXML") 				// Ponto entrada para gravar o documento utilizando reclock
	//local lPcNotFound	:= .F. //Gregory A. 2017-01-13 - Verifica se o pedido a buscado foi encontrado.
	local dDtEmis	:= CToD("//")
	local xVols	   //-- Gregory 2016-10-25 - Array de volumes no frete da transportadora
	local nNfRef
/*
		//-- Verifica se o servidor esta ativo responsavel pela consulta na SEFAZ
		If lConChv
			lConChv := F006IsRead()
		EndIf
*/		
	If !lAuto
		ProcRegua( Len(aXml) )
	EndIf
	For nDoc := 1 To Len( aXml )
		If !lAuto
			IncProc()
		EndIf
		lOk 	:= .F.
		aMsg 	:= {}
		aNotFMsg := {}
		aCab 	:= {}
		aItens	:= {}
		//aIdxLog	:=	{}
		aAdd(aLog, { 	.F.	,;							// 1 Gera Log
		.T.	,;							// 1 TudoOk
		aXml[nDoc,01],;	    // 2 Arquivo
		{}	})							// 3 Array --> Mensagens de erro
		//-------------------------------
		//  Dados documento
		//-------------------------------
		lObjOk := .t.
		if	valType(aXml[nDoc,02]) == "O"
			if	valType(aXml[nDoc,02]:_NFEPROC:_PROTNFE:_INFPROT) == "O"
				oInfP := aXml[nDoc,02]:_NFEPROC:_PROTNFE:_INFPROT
				oIden := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_IDE
				oDest := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DEST
				oEmit := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_EMIT
				oItNf := IIf( ValType(aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET) == "O", {aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET}, aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET )
				oTrans:= aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_TRANSP  // -- Gregory 08/04/2016
			else
				lObjOk := .f.
			endIf
		else
			lObjOk := .f.
		endIf
		if !lObjOk
			aLog := {}
			aAdd(aLog, "Arquivo: " + aXml[nDoc,01])
			aAdd(aLog, "Problema com o arquivo XML. Verifique:")
			aAdd(aLog, "- Estrutura do arquivo XML.")
			aAdd(aLog, "- ID:14001")
			f006GrvLog( 'J', '', '', '', '', aXml[nDoc,4], '', aXml[nDoc,03], aXml[nDoc,01], aLog )
			loop
		endIf
		//-- Armazena o Destinatário como PF ou PJ
		LFTagVld( oDest, {"_CNPJ"}, @lOk, "AND")
		oDestPfPj := Iif( lOk, oDest:_CNPJ, oDest:_CPF )
		cDoc	:= StrZero(Val(oIden:_NNF:TEXT), Len(SF1->F1_DOC))
		cSerie	:= StrZero(Val(oIden:_SERIE:TEXT), Len(SF1->F1_SERIE))
		cChvNfe	:= PadR(oInfP:_CHNFE:TEXT, Len(SF1->F1_CHVNFE))
		//----------------------------------------------------------
		// Validar a chave da NFe
		//----------------------------------------------------------
		If Len(AllTrim(cChvNfe)) > 0 .And. Len(AllTrim(cChvNfe)) < 44
			aAdd(aMsg, "A chave informada e menor que o permitido e impossibilita a consulta na Sefaz.")
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			f006GrvLog( 'B', cDoc, cSerie, '', '', aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
			Loop
		Else
			If lConChv
				aConChv := F006NfeSef(cChvNfe)
				If !aConChv[1] //Se falso, gera log
					aLog[Len(aLog),1] := !aConChv[1] // Gera Log
					aLog[Len(aLog),2] := aConChv[1] // Tudo ok
					aLog[Len(aLog),4] := aConChv[2] //Array msg
					aMsg := aConChv[2] //Array msg
					f006GrvLog( 'B', cDoc, cSerie, '', '', aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				EndIf
			EndIf
		EndIf
			/*
			|------------------------------------------|
			| Validacao de NF-e Devolucao              |
			|------------------------------------------|*/
			If ( lOk := oIden:_FINNFE:TEXT == "4" )
				LFTagVld( oIden, {"_NFREF"}, @lOk, "AND")
				lFornec   := .T.
				cTipoNf   := "D"
			EndIf
			//-- Array Notas referenciadas 
			aNfRef  := {}
			aPrdDev := {}
			If lOk
				if	ValType( oIden:_NFREF ) = 'O'
					oNfRef := { oIden:_NFREF }
				elseIf ValType( oIden:_NFREF ) = 'A'
					oNfRef := oIden:_NFREF
				endIf
				If lOk
					cMsgRef := ''
					cQueryC := ''
					for nNfRef := 1 to len(oNfRef)
						LFTagVld( oNfRef[nNfRef], {"_REFNFE"}, @lOk, "AND")
						if	lOk
							cQueryC := "    AND F2_CHVNFE  =  '" + oNfRef[nNfRef]:_REFNFE:TEXT + "' "
							cMsgRef := "A Chave " + oNfRef[nNfRef]:_REFNFE:TEXT + " de NF de Origem não foi encontrada."
						else
							LFTagVld( oNfRef[nNfRef], {"_REFNF"}, @lOk, "AND")
							if	lOk
								oRefNf := oNfRef[nNfRef]:_REFNF
								aTag := {}
								aAdd( aTag , '_CUF' )
								aAdd( aTag , '_AAMM' )
								aAdd( aTag , '_CNPJ' )
								aAdd( aTag , '_MOD' )
								aAdd( aTag , '_SERIE' )
								aAdd( aTag , '_NNF' )
								LFTagVld( oRefNf, aTag, @lOk, "AND")
								if	lOk
									cSerOrig := strZero(val(oRefNf:_SERIE:TEXT),3)
									cDocOrig := strZero(val(oRefNf:_NNF:TEXT),9)
									cQueryC  := "    AND F2_DOC    =  '" + cDocOrig + "' "
									cQueryC  += "    AND F2_SERIE  =  '" + cSerOrig + "' "
									cMsgRef  := "O Documento: " + cDocOrig+'/'+cSerOrig + " de NF de Origem não foi encontrada."
								endIf
							endIf
							if	!lOk
								aAdd(aMsg, "Sem NF-e Origem Referenciadas")
								aLog[Len(aLog),1] := .T. //Gera Log
								aLog[Len(aLog),2] := .F. //Tudo Ok
								aLog[Len(aLog),4] := aMsg
								f006GrvLog( 'B', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
								Loop
							endIf
						endIf
						if	lOk
							cQuery := " SELECT F2_CHVNFE, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_EST "
							cQuery += "   FROM " + RetSqlName("SF2")
							cQuery += "  WHERE F2_FILIAL  =  '" + xFilial("SF2") + "' "
							if	!empty(cCodFor) .and. !empty(cLojFor)
								cQuery += "    AND F2_CLIENTE =  '" + cCodFor + "' "
								cQuery += "    AND F2_LOJA    =  '" + cLojFor + "' "
							endIf
							cQuery += cQueryC	//-- Query Complementar, conforme XML
							cQuery += "	   AND D_E_L_E_T_ <> '*'"
							cQuery := ChangeQuery( cQuery ) 
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPF2",.F.,.T.)
							TMPF2->( dbGoTop() )
							If TMPF2->( !Eof() )
								aAdd( aNfRef, { TMPF2->F2_DOC, TMPF2->F2_SERIE, TMPF2->F2_CLIENTE, TMPF2->F2_LOJA, TMPF2->F2_EST, TMPF2->F2_CHVNFE } )
							Else
								aAdd(aMsg, cMsgRef)
								aLog[Len(aLog),1] := .T. //Gera Log
								aLog[Len(aLog),2] := .F. //Tudo Ok
								aLog[Len(aLog),4] := aMsg
								TMPF2->( dbCloseArea() )
								f006GrvLog( 'B', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
								Loop
							EndIf
							TMPF2->( dbCloseArea() )
						endIf	//-- lOk
					next nNfRef
				EndIf
			EndIf
			//----------------------------------------------------------
			// Verifica o destinatario
			//----------------------------------------------------------
			If AllTrim(oDestPfPj:TEXT) <> AllTrim(aSM0[1])
				If LFGrpEmp( {oDestPfPj:TEXT} )
					aAdd(aMsg, "Verifique, se esta logado na filial correta.")
					aAdd(aMsg, "CNPJ Documento: " + oDestPfPj:TEXT)
					aAdd(aMsg, "CNPJ Posicionado: " + AllTrim(aSM0[1]))
//		    		MsgAlert(aMsg[1] + CRLF + aMsg[2] + CRLF + aMsg[3] , "Comparação CNPJ XML com da Empresa do AccountID")	
					aLog[Len(aLog),1] := .T. //Gera Log
					aLog[Len(aLog),2] := .F. // Tudo ok
					aLog[Len(aLog),4] := aMsg
					f006GrvLog( 'A', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				Else
					aAdd(aMsg, "Destinatário inválido! Este documento não pertence a você.")
					aAdd(aMsg, "CNPJ: " + oDestPfPj:TEXT)
					aLog[Len(aLog),1] := .T. //Gera Log
					aLog[Len(aLog),2] := .F. // Tudo ok
					aLog[Len(aLog),4] := aMsg
					f006GrvLog( 'A', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				EndIf
			EndIf
			//---------------------------------
			//  Verifica o Fornecedor
			//---------------------------------
			LFTagVld( oEmit, {"_CNPJ"}, @lOk, "AND")
			oEmitPfPj := Iif( lOk, oEmit:_CNPJ, oEmit:_CPF )
			cCnpj := oEmitPfPj:TEXT			
			//-- Preenche os dados do fornecedor para NF tipo Normal
			If cTipoNf == "N" 
				SA2->( dbSetOrder(3) ) // A2_FILIAL + A2_CGC
				If SA2->( dbSeek(xFilial("SA2") + cCnpj ))
					If !Empty(cForLoj)
						If (SA2->A2_COD + SA2->A2_LOJA) != cForLoj
							Loop
						EndIf
					EndIf
					cCodFor := SA2->A2_COD
					cLojFor := SA2->A2_LOJA
					cEstFor := SA2->A2_EST
					lFornec := .T.
				Else
					aAdd(aMsg, "Fornecedor nao Cadastrado.")
					aAdd(aMsg, "CNPJ: " + cCnpj)
					aAdd(aMsg, "Nome: " + oEmit:_xNOME:TEXT)
					aLog[Len(aLog),1] := .T. //Gera Log
					aLog[Len(aLog),2] := .F. // Tudo ok
					aLog[Len(aLog),4] := aMsg
					f006GrvLog( 'C', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				EndIf
			ElseIf cTipoNf = "D"
				SA1->( dbSetOrder(3) ) // A1_FILIAL + A1_CGC
				If SA1->( dbSeek(xFilial("SA1") + cCnpj ))
					cCodFor := SA1->A1_COD
					cLojFor := SA1->A1_LOJA
					cEstFor := SA1->A1_EST
					lFornec := .T.
				Else
					aAdd(aMsg, "Cliente nao Cadastrado.")
					aAdd(aMsg, "CNPJ: " + cCnpj)
					aAdd(aMsg, "Nome: " + oEmit:_xNOME:TEXT)
					aLog[Len(aLog),1] := .T. //Gera Log
					aLog[Len(aLog),2] := .F. // Tudo ok
					aLog[Len(aLog),4] := aMsg
					f006GrvLog( 'C', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				EndIf
			EndIf	
			//----------------------------------------------------------
			// Verifica a tabela IBGE qual o estado correspondente
			//----------------------------------------------------------
			If Empty( Estado( Val(oIden:_CUF:TEXT) )[1] )
				aAdd(aMsg, "Codigo Estado invalido.")
				aAdd(aMsg, "Codigo: " + oIden:_CUF:TEXT)
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'J', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			EndIf
			//-------------------------------------------------------------------------------
			// Pesquisa a Nota no sistema afim de verificar se ja esta cadastrada.
			//-------------------------------------------------------------------------------
			SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
			If SF1->( dbSeek(xFilial("SF1") + cDoc + cSerie + cCodFor + cLojFor ))
				aAdd(aMsg, "Nota Fiscal ja existente.")
				aAdd(aMsg, "Numero: " + cDoc)
				aAdd(aMsg, "Serie: " + cSerie)
				aAdd(aMsg, "Fornecedor: " + cCodFor)
				aAdd(aMsg, "Loja: " + cLojFor)
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'D', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			EndIf
			//-----------------------------------------------------------
			// Data de Emissão da Nota Fiscal.  Formato:AAAA-MM-DD.
			//                                          1234567890
			//                                                   1
			//-----------------------------------------------------------
			If aXml[nDoc,05] < '3.10' //"3.10"
				dDtEmis := CtoD( Substr(oIden:_DEMI:TEXT,9,2) + "/" + Substr(oIden:_DEMI:TEXT,6,2) + "/" + Substr(oIden:_DEMI:TEXT,1,4) )
			Else
				dDtEmis := CtoD( Substr(oIden:_DHEMI:TEXT,9,2) + "/" + Substr(oIden:_DHEMI:TEXT,6,2) + "/" + Substr(oIden:_DHEMI:TEXT,1,4) )
			EndIf
			//------------------------------------------------------------
			// Verificação Mod. de Transp. - Gregory Araujo - 08/04/2016
			//------------------------------------------------------------
			Do Case
				Case Val(oTrans:_MODFRETE:TEXT) = 0   
					cModFrete := "C"		
				Case Val(oTrans:_MODFRETE:TEXT) = 1 
					cModFrete := "F"
				Case Val(oTrans:_MODFRETE:TEXT) = 2 
					cModFrete := "S"
				Case Val(oTrans:_MODFRETE:TEXT) = 9
					cModFrete := "T"
				Otherwise
			EndCase
			//------------------------------------------------------------
			// Verificação de Volume   -- Gregory Araujo -- 25/10/2016
			//------------------------------------------------------------
			LFTagVld( oTrans, {"_VOL"}, @lOk, "AND")
			If lOk
			    aVolumes	:= {}
				xVols := XmlChildEx(oTrans, "_VOL") 
				If Valtype(xVols) == "A"
					For nI := 1 To Len(xVols)
						If nI < 5 //Popula camo de quantidade e espécie apenas até 4 (padrão prothues) 
							LFTagVld( xVols[NI], {"_QVOL"}, @lOk, "AND")
							If lOK
					        	nQtdVol := Val(xVols[nI]:_QVOL:TEXT)
							Else
								nQtdVol := 0
							Endif
							LFTagVld( xVols[NI], {"_ESP"}, @lOk, "AND")
							If lOK
								cEspXML := xVols[nI]:_ESP:TEXT
							Else
								cEspXML := ""
							EndIf
							if	!(empty(cEspXML)) .and. !(empty(nQtdVol)) 
								aAdd(aVolumes, {nQtdVol, cEspXML})
							endIf
						EndIf //nI < 5
						LFTagVld( xVols[NI], {"_PESOL"}, @lOk, "AND")
						If lOK
							nPesoL += Val(xVols[nI]:_PESOL:TEXT)
						Else
							nPesoL += 0
						EndIf
						LFTagVld( xVols[NI], {"_PESOB"}, @lOk, "AND")
						If lOK
							nPesoB += Val(xVols[nI]:_PESOB:TEXT)
						Else
							nPesoB += 0 
						EndIf
					Next nI
			Else 
					LFTagVld( xVols, {"_QVOL"}, @lOk, "AND")
					If lOK
						nQtdVol	:= Val(xVols:_QVOL:TEXT)
					Else
						nQtdVol := 0
					EndIf
					LFTagVld( xVols, {"_ESP"}, @lOk, "AND")
	               	If lOK
						cEspXML	:= xVols:_ESP:TEXT
					Else
						cEspXML := ""
					Endif
					if	!(empty(cEspXML)) .and. !(empty(nQtdVol)) 
						aAdd(aVolumes, {nQtdVol, cEspXML})
					endIf
					LFTagVld( xVols, {"_PESOL"}, @lOk, "AND")
              	 	If lOK
						nPesoL += Val(xVols:_PESOL:TEXT)
					Else
						nPesoL += 0
					EndIf
					LFTagVld( xVols, {"_PESOB"}, @lOk, "AND")
	              	If lOK
						nPesoB += Val(xVols:_PESOB:TEXT)
					Else
						nPesoB += 0 
					EndIf
				Endif 	
				cPesoL := cValToChar(nPesoL)  
				cPesoB := cValToChar(nPesoB)
			EndIf // lOk
			//-------------------------------------------------------------
			// Verificação de Transportadora - Gregory A. - 08/04/2016
			//-------------------------------------------------------------
			LFTagVld( oTrans, {"_TRANSPORTA"}, @lOk, "AND")
			If lOk
				oTransporta := oTrans:_TRANSPORTA
				//-- Gregry A. 25/10/2016
				//------------------------------------------------------------------------------
				// Aqui ira verificar se o transportador possui cpf ou cnpj informado no XML.                                                           
				//------------------------------------------------------------------------------
				LFTagVld( oTransporta, {"_CPF"}, @lOk, "AND")
				If lOk 
					cTransPfPj := oTransporta:_CPF:TEXT
				Else
					LFTagVld( oTransporta, {"_CNPJ"}, @lOk, "AND")
					If lOk 
						cTransPfPj := oTransporta:_CNPJ:TEXT
					EndIf
				EndIf	
				If lOk
					dbSelectArea("SA4")
					dbSetOrder(3)
					dbSeek(xFilial("SA4") + cTransPfPj )
					cTranspCod := SA4->A4_COD
				EndIf
			EndIf //Contém transportadora
			aItOrigem := {}  
			for nIt := 1 to len(oItNf)
				aTag := {}
				aAdd( aTag, "_ICMS" )
				LFTagVld( oItNf[nIt]:_IMPOSTO, aTag, @lOk, "AND")
				nPICM    := 0 // Aliquota ICMS 
				cOrigem  := '' // Origem Produto - XML 
				cProdXml := padR( oItNf[nIt]:_PROD:_CPROD:TEXT , TamSX3("A5_CODPRF")[1] )
				if lOk
					//----------------------------------------------------------------------
					// Verifica as tags de ICMS e adiciona o valor conforme o cód. correto
					//----------------------------------------------------------------------
					aTag := {}
					aAdd( aTag, "_ICMS00" )
					aAdd( aTag, "_ICMS10" )
					aAdd( aTag, "_ICMS20" )
					aAdd( aTag, "_ICMS30" )
					aAdd( aTag, "_ICMS40" )
					aAdd( aTag, "_ICMS51" )
					aAdd( aTag, "_ICMS60" )
					aAdd( aTag, "_ICMS70" )
					aAdd( aTag, "_ICMS90" )
					LFTagVld( oItNf[nIt]:_IMPOSTO:_ICMS, aTag, @lOk, "OR")
					if lOk
						if		valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS00") )      == "O" .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00:_ORIG:TEXT  
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS10") ) == "O" .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10:_ORIG:TEXT  
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS20") ) == "O"  .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20:_ORIG:TEXT
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS30") ) == "O"   .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30:_ORIG:TEXT
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS40") ) == "O"  .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40:_ORIG:TEXT  
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS51") ) == "O"  .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51:_ORIG:TEXT
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS60" ) ) == "O"  .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60:_ORIG:TEXT
	           			elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS70") ) == "O"  .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70:_ORIG:TEXT 
						elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS90") ) == "O" .and.; 
								valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90:_ORIG:TEXT  
						endIf
					endIf
					aAdd( aItOrigem, {cProdXml, cOrigem} )
				else
					aAdd( aItOrigem, {cProdXml, ''} )
				endIf
			next nIt				
			//-------------------------------------------------------------
			// Programa Pre-Nota = MATA140.
			// Montagem Cabecalho Nota Fiscal de Entrada a Classificar.
			//-------------------------------------------------------------
			aAdd(aCab,{"F1_TIPO"		,cTipoNf	,NIL}) 
			aAdd(aCab,{"F1_DOC"			,cDoc		,NIL})
			aAdd(aCab,{"F1_SERIE"		,cSerie		,NIL})
			aAdd(aCab,{"F1_EMISSAO"		,dDtEmis	,NIL})
			aAdd(aCab,{"F1_FORNECE"		,cCodFor	,NIL})
			aAdd(aCab,{"F1_LOJA"		,cLojFor	,NIL})
			aAdd(aCab,{"F1_ESPECIE"		,"SPED"		,NIL})
			aAdd(aCab,{"F1_DTDIGIT"		,dDataBase	,NIL})
			aAdd(aCab,{"F1_EST"			,cEstFor	,NIL})
			aAdd(aCab,{"F1_NFELETR"		,cDoc		,NIL})
			aAdd(aCab,{"F1_EMINFE"		,dDtEmis	,NIL})
			aAdd(aCab,{"F1_CHVNFE"		,cChvNfe	,NIL})
			aAdd(aCab,{"F1_TPFRETE"		,cModFrete	,NIL}) //-- Gregory A. - Atualização 08/04/2016
			aAdd(aCab,{"F1_TRANSP"		,cTranspCod	,NIL}) //-- Gregory A. - Atualização 08/04/2016
			// -- Gregory A. - 26/10/2016 - Atualização para contemplar diversos volumes
			if	!(empty(aVolumes))
				For nI := 1 To Len(aVolumes)
					aAdd(aCab,{"F1_VOLUME"+cValToChar(nI)		,aVolumes[nI][1]		,NIL}) //-- Gregory A. - Atualização 08/04/2016
					aAdd(aCab,{"F1_ESPECI"+cValToChar(nI)		,aVolumes[nI][2]	    ,NIL}) //-- Gregory A. - Atualização 08/04/2016
				Next nI
			endIf
			aAdd(aCab,{"F1_PESOL"		,Val(cPesoL)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
			aAdd(aCab,{"F1_PLIQUI"		,Val(cPesoL)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
			aAdd(aCab,{"F1_PBRUTO"		,Val(cPesoB)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
			aUsado	:= {}
			aMsgAmarr := {}
			For nIt := 1 To Len(oItNf)
				aItem	:= {}  
				aTag := {}
				aAdd( aTag, "_ICMS" )
				LFTagVld( oItNf[nIt]:_IMPOSTO, aTag, @lOk, "AND")
				cOrigem := '' // Origem Produto - XML 
				if lOk
					//----------------------------------------------------------------------
					// Verifica as tags de ICMS e adiciona o valor conforme o cód. correto
					//----------------------------------------------------------------------
					aTag := {}
					aAdd( aTag, "_ICMS00" )
					aAdd( aTag, "_ICMS10" )
					aAdd( aTag, "_ICMS20" )
					aAdd( aTag, "_ICMS30" )
					aAdd( aTag, "_ICMS40" )
					aAdd( aTag, "_ICMS51" )
					aAdd( aTag, "_ICMS60" )
					aAdd( aTag, "_ICMS70" )
					aAdd( aTag, "_ICMS90" )
					LFTagVld( oItNf[nIt]:_IMPOSTO:_ICMS, aTag, @lOk, "OR")
					nPICM   := 0 // Aliquota ICMS 
					cOrigem := '' // Origem Produto - XML 
					If lOk
						If		ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS00") )      == "O" .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00:_ORIG:TEXT  
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS10") ) == "O" .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10:_ORIG:TEXT  
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS20") ) == "O"  .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20:_ORIG:TEXT
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS30") ) == "O"   .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30:_ORIG:TEXT
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS40") ) == "O"  .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40:_ORIG:TEXT  
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS51") ) == "O"  .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51:_ORIG:TEXT
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS60" ) ) == "O"  .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60:_ORIG:TEXT
	           			ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS70") ) == "O"  .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70:_ORIG:TEXT 
						ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS90") ) == "O" .And.; 
								ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90,"_ORIG") ) == "O"
								cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90:_ORIG:TEXT  
						EndIf
					EndIf				
				EndIf				
				nPICM:=0 // Aliquota ICMS //-- Em 04/2018 - Lucas informou que para a Afec não é necessário 
				aTag := {}
				LFTagVld( oItNf[nIt]:_PROD, {"_CEAN"}, @lOk, "AND" )
				if	lOk
					cCodEan := padR( oItNf[nIt]:_PROD:_CEAN:TEXT , TamSX3("B1_CODBAR")[1] )
				else
					cCodEan := ''
				endIf
				nQuant	:= Val(oItNf[nIt]:_PROD:_QCOM:TEXT)
				nVUnit	:= Val(oItNf[nIt]:_PROD:_VUNCOM:TEXT)

                    /*
				if	(nPosSM0 = 0) .or. (nPosSM0 > 0 .and. cOrigem <> '0') 
					if cTipoNf <> "D"
						cTab     := "ZI"
						cTexto   := "Fornecedor"
						cProdXml := padR( oItNf[nIt]:_PROD:_CPROD:TEXT , TamSX3("ZI_CODPRF")[1] )
						cQuery := " SELECT ZI_PRODUTO, '1' ZI_UMNFE " 
						cQuery += " FROM " + retSqlName("SZI") + " SZI "
						cQuery += " WHERE SZI.ZI_FILIAL   =  '" + xFilial("SZI") + "'" 
						cQuery += "   AND SZI.ZI_FORNECE  =  '" + cCodFor  + "'" 
						cQuery += "   AND SZI.ZI_LOJA     =  '" + cLojFor  + "'" 
						cQuery += "   AND SZI.ZI_CODPRF   =  '" + cProdXml + "'" 
						cQuery += "   AND SZI.D_E_L_E_T_  <> '*' "
						cQuery := changeQuery(cQuery)
						dbUseArea(.T.,"TOPCONN",tcGenQry(,,cQuery),cQryTmp,.f.,.t.)
						(cQryTmp)->(dbGoTop())
						if (cQryTmp)->(!eof())
							cCodEan := ''
						endIf	
					else
						cTab := "A7"
						cTexto := "Cliente"
						cQuery := " SELECT A7_PRODUTO, A7_UMNFE"
						cQuery += " FROM " + RetSqlName("SA7")
						cQuery += " WHERE A7_FILIAL  =  '" + xFilial("SA7") + "'"
						cQuery += " AND   A7_CLIENTE =  '" + cCodFor + "'"
						cQuery += " AND   A7_LOJA    =  '" + cLojFor + "'"
						cQuery += " AND   A7_CODCLI  =  '" + PadR( oItNf[nIt]:_PROD:_CPROD:TEXT , TamSX3("A7_CODCLI")[1] ) + "'"
						cQuery += " AND   D_E_L_E_T_ <> '*'"
						cQuery := ChangeQuery(cQuery)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryTmp,.F.,.T.)
						(cQryTmp)->(dbGoTop())
					endIf	
					If (cQryTmp)->(!Eof())
						cProduto := (cQryTmp)->&(cTab + "_PRODUTO")
						cUmNfe	 := (cQryTmp)->&(cTab + "_UMNFE")
					Else
                    // DE-PARA DOS PRODUTOS - e-core - Assis 19:26
						aAdd(aMsgAmarr, "Amarracao Produto x " + cTexto + " nao existente.")
						aAdd(aMsgAmarr, "Produto: "		+ oItNf[nIt]:_PROD:_CPROD:TEXT	)
						aAdd(aMsgAmarr, "Descricao: "	+ oItNf[nIt]:_PROD:_XPROD:TEXT	)
						aAdd(aMsgAmarr, cTexto + ": " 	+ cCodFor)
						aAdd(aMsgAmarr, "Loja: "			+ cLojFor)
						aLog[Len(aLog),1] := .T. //Gera Log
						aLog[Len(aLog),2] := .F. // Tudo ok
						aLog[Len(aLog),4] := aMsgAmarr
						(cQryTmp)->( dbCloseArea() )
						Loop 
					EndIf
					(cQryTmp)->( dbCloseArea() )
                        */
//				else	//-- Intercompany - Cadastro de Produtos compartilhado, não converte código
		cProduto := padR( oItNf[nIt]:_PROD:_CPROD:TEXT , tamSX3("B1_COD")[1] )
		// cProdu veio da SZ3
		aProduto := PegaAcID(oItNf[nIt]:_PROD:_XPROD:TEXT) /// chamar rotina para informar o produto e o ID  JA VOLTO ESTOU AQUI
		cProduto := aProduto[4]
		cAccIDRet:= aProduto[6] 
		cUmNfe	 := '1'
//				endIf
		//-- Verifica se Produto está Bloqueado
		SB1->( dbSeek(xFilial("SB1") + cProduto ) )
		if	SB1->B1_MSBLQL = '1'
			aAdd(aMsg, "Produto Bloqueado para uso!.")
			aAdd(aMsg, "Produto " + cProduto)
			aLog[Len(aLog),1] := .T.
			aLog[Len(aLog),2] := .F.
			aLog[Len(aLog),4] := aMsg
			f006GrvLog( 'G', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
			Loop
		endIf
                /*
				if	cTipoNf = 'D'
					cTesOri   := ''
					cTesDev   := ''
					cNfOri    := ''
					cNfSerOri := ''
					cNfIteOri := ''
					if	len(aNfRef) > 0
						for nNfRef := 1 to len(aNfRef)
							if select("TMPF2") > 0
								TMPF2->(dbCloseArea())
							endIf	
							cQuery := " SELECT SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_ITEM, SD2.D2_COD, SD2.D2_QUANT, SD2.D2_QTDEDEV, SD2.D2_TES "
							cQuery += "   FROM " + retSqlName("SF2") + " SF2, " + retSqlName("SD2") + " SD2 "
							cQuery += "  WHERE SF2.F2_FILIAL  =  '" + xFilial("SF2")   + "' "
							cQuery += "	   AND SF2.F2_DOC     =  '" + aNfRef[nNfRef,1] + "' "
							cQuery += "	   AND SF2.F2_SERIE   =  '" + aNfRef[nNfRef,2] + "' "
							cQuery += "	   AND SF2.F2_CLIENTE =  '" + aNfRef[nNfRef,3] + "' "
							cQuery += "	   AND SF2.F2_LOJA    =  '" + aNfRef[nNfRef,4] + "' "
							cQuery += "	   AND SF2.F2_TIPO    =  'N' "
							cQuery += "	   AND SF2.D_E_L_E_T_ <> '*' "
							cQuery += "	   AND SD2.D2_FILIAL  =  SF2.F2_FILIAL "
							cQuery += "	   AND SD2.D2_SERIE   =  SF2.F2_SERIE "
							cQuery += "	   AND SD2.D2_DOC     =  SF2.F2_DOC "
							cQuery += "	   AND SD2.D2_CLIENTE =  SF2.F2_CLIENTE "
							cQuery += "	   AND SD2.D2_LOJA    =  SF2.F2_LOJA "
							cQuery += "	   AND SD2.D2_TIPO    =  SF2.F2_TIPO "
							cQuery += "	   AND SD2.D2_COD     =  '" + cProduto + "' "
							cQuery += "	   AND SD2.D_E_L_E_T_ <> '*' "
							cQuery := ChangeQuery( cQuery ) 
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPF2",.F.,.T.)
							TMPF2->( dbGoTop() )
							If TMPF2->( !Eof() )
								cTesOri   := TMPF2->D2_TES
								cNfOri    := TMPF2->D2_DOC
								cNfSerOri := TMPF2->D2_SERIE
//								cNfIteOri := TMPF2->D2_ITEM
								TMPF2->( dbCloseArea() )
								exit //-- Encontrou a nota sai 
							EndIf
							TMPF2->( dbCloseArea() )
						next nNfRef
						if	empty(cNfOri) .and. empty(cNfSerOri)
								aAdd(aMsg, "Produto: " + cProduto + " não encontrado nas NF referenciadas.")
								aLog[Len(aLog),1] := .T. //Gera Log
								aLog[Len(aLog),2] := .F. //Tudo Ok
								aLog[Len(aLog),4] := aMsg
								f006GrvLog( 'B', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
								Loop
						endIf
					endIf
				endIf
                */
		SB1->( dbSeek(xFilial("SB1") + cProduto ) )
		//-- Se não for devolução de Vendas
		if	empty(SB1->B1_CODBAR) .and. !empty(cCodEan) .and. cTipoNf = 'N'
			recLock('SB1',.f.)
			SB1->B1_CODBAR := cCodEan
			msUnLock()
		endIf
		if	!empty(cTesOri)
			cTesDev := posicione('SF4',1,xFilial('SF4')+cTesOri,'F4_TESDV')
		endIf
		//----------------------------------------------------------------------
		//                           ATENCAO
		// Ao incluir mais itens no array aItem, eh. necessario alterar
		// os DEFINE no inicio do fonte referente aos campos D1_PEDIDO,
		// D1_ITEMPC, D1_QUANT,  D1_VUNIT.
		//----------------------------------------------------------------------
		aAdd(aItem,{"D1_COD"		,SB1->B1_COD		,NIL})
		aAdd(aItem,{"D1_UM"			,SB1->B1_UM			,NIL})
		aAdd(aItem,{"D1_FORNECE"	,cCodFor			,NIL})
		aAdd(aItem,{"D1_LOJA"	   	,cLojFor			,NIL})
		aAdd(aItem,{"D1_DOC"		,cDoc				,NIL})
		aAdd(aItem,{"D1_SERIE"		,cSerie				,NIL})
		aAdd(aItem,{"D1_EMISSAO"	,dDtEmis			,NIL})
		aAdd(aItem,{"D1_DTDIGIT"	,dDataBase			,NIL})
		aAdd(aItem,{"D1_TIPO"    	,cTipoNf			,NIL})
		aadd(aItem,{"D1_EC10D"		,cAccIDRet			,Nil})
		// aAdd(aItem,{"D1_NFORI"   	,cNfOri				,NIL})
		// aAdd(aItem,{"D1_SERIORI" 	,cNfSerOri			,NIL})
//				aAdd(aItem,{"D1_ITEMORI" 	,cNfIteOri			,NIL})				
		if	!empty(cTesDev)
//					aAdd(aItem,{"D1_TESACLA"   	,cTesDev			,NIL})	
		endIf
		//aAdd(aItem,{"D1_PEDIDO"		,""					,NIL})
		//aAdd(aItem,{"D1_ITEMPC"		,""					,NIL})
		//----------------------------------------------------------------------
		// Aqui ira considerar o campo D1_QUANT quando o campo A5_UMNFE nao
		// considerar os campos D1_SEGUM e D1_QTSEGUM para conversao de qtd
		//----------------------------------------------------------------------
		If cUmNfe <> "2"
			aAdd(aItem,{"D1_QUANT"	,0		   		 	,NIL})
			nPosQtde 	:= aScan( aItem, {|x| x[1] = "D1_QUANT"} )
		Else
			aAdd(aItem,{"D1_SEGUM"	,SB1->B1_SEGUM		,NIL})
			aAdd(aItem,{"D1_QTSEGUM",0		   		 	,NIL})
			nPosQtde 	:= aScan( aItem, {|x| x[1] = "D1_QTSEGUM"} )
		EndIf
//				aAdd(aItem,{"D1_PICM"		,nPICM	 			,NIL})
		aAdd(aItem,{"D1_VUNIT"		,0		         	,NIL})
		aAdd(aItem,{"D1_TOTAL"		,0		         	,NIL})
		nPosD1_VUNIT	:= aScan( aItem, {|x| x[1] = "D1_VUNIT"} )
		nPosD1_TOTAL	:= aScan( aItem, {|x| x[1] = "D1_TOTAL"} )
		LFTagVld( oItNf[nIt]:_PROD, {"_XPED"}, @lOk, "AND" )
		//----------------------------------------------------------------------
		// Inclui o PC se o mesmo existir no XML ou se o parametro
		// TRS_IXML13 permitir que seja buscado na base os PC mais antigos
		//----------------------------------------------------------------------
		//  Bloqueado - Assis
				/*
				lIncluiPC := lOk .Or. lOld
				If lOk // Existe no XML
					cPedido := AllTrim( oItNf[nIt]:_PROD:_XPED:TEXT )
					LFTagVld( oItNf[nIt]:_PROD, {"_NITEMPED"}, @lOk, "AND" )
					cItem := Iif( lOk, StrZero( Val(AllTrim( oItNf[nIt]:_PROD:_NITEMPED:TEXT )),TamSx3("D1_ITEMPC")[1] ), "" )
				EndIf	
				If lIncluiPC
					cQuery := " SELECT C7_NUM,"
					cQuery += " 	   C7_ITEM,"
					cQuery += " 	   C7_QUANT,"
					cQuery += " 	  ( C7_QUANT - ( C7_QUJE + C7_QTDACLA ) ) SALDO"
					cQuery += " FROM " + RetSqlName("SC7")
					cQuery += " WHERE	C7_FILIAL 	= '" + xFilial("SC7") + "'"
					cQuery += " 	AND	C7_ENCER 	= ' '"	//-- Nao Encerrado
					cQuery += " 	AND	C7_CONAPRO	= 'L'"	//-- Aprovado
					cQuery += " 	AND	C7_PRODUTO	= '" + cProduto + "'"
					If !Empty( cPedido )
						cQuery += "AND C7_NUM = '" + cPedido + "'"
					EndIf					
					If nBuscaPC = 1 		// 1 = Fornecedor + Loja
						cQuery += "AND C7_FORNECE = '" + cCodFor + "'"
						cQuery += "AND C7_LOJA    = '" + cLojFor + "'"
					ElseIf nBuscaPC = 2	// 2 = Fornecedor
						cQuery += "AND C7_FORNECE = '" + cCodFor + "'"
					EndIf
					cQuery += "	AND ( C7_QUANT - ( C7_QUJE + C7_QTDACLA ) ) > 0 "
					cQuery += " 	AND	D_E_L_E_T_<> '*' "
					cQuery += " ORDER BY C7_EMISSAO, C7_NUM ASC "
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "PEDIDO", .F., .T. )
					PEDIDO->( dbGoTop() )
					If PEDIDO->( !Eof() )
						aPedido := {}
						While PEDIDO->( !Eof() )
							aAdd( aPedido, {	PEDIDO->C7_NUM	,;	//1 Pedido
												PEDIDO->C7_ITEM	,;	//2 Item
												PEDIDO->SALDO	;	//3 Saldo pedido
											})
							dbSelectArea("PEDIDO")
							dbSkip()
						EndDo
						nSaldoPV := 0
						aEval( aPedido, { |x| nSaldoPV += x[3] } )
						For nX := 1 To Len(aPedido)
							If ( nPosUsado := aScan( aUsado,     {|x| x[1]+x[2] == aPedido[nX,1]+ aPedido[nX,2]} ) ) > 0 .And. Len( aUsado ) > 0
								aPedido[nX,3] -= aUsado[nPosUsado, 3]
								//If aPedido[nX,3] <= 0
								//	lIncluiPC := .F.
								//	Exit
								//EndIf	
							EndIf							
							aItemAux := aClone(aItem)
							If aPedido[nX,3] > 0 // Quando pedido já foi usado
								If aPedido[nX,3] >= nQuant
									aItemAux[P_D1_PEDIDO][2]	:= aPedido[nX,1]
									aItemAux[P_D1_ITEMPC][2]	:= aPedido[nX,2]
									aItemAux[nPosQtde][2]		:= nQuant
									aItemAux[nPosD1_VUNIT][2]	:= nVUnit
									aItemAux[nPosD1_TOTAL][2]	:= ( nQuant * nVUnit )
									aAdd(aItens, aClone(aItemAux))
									aAdd( aUsado, { aPedido[nX,1],aPedido[nX,2],nQuant } )
									Exit
								Else
									aItemAux[P_D1_PEDIDO][2]	:= aPedido[nX,1]
									aItemAux[P_D1_ITEMPC][2]	:= aPedido[nX,2]
									aItemAux[nPosQtde][2]		:= aPedido[nX,3] //nQuant
									aItemAux[nPosD1_VUNIT][2]	:= nVUnit
									aItemAux[nPosD1_TOTAL][2]	:= ( aPedido[nX,3] * nVUnit )
									aAdd(aItens, aClone(aItemAux))
									aAdd( aUsado, { aPedido[nX,1],aPedido[nX,2],aPedido[nX,3] } )
								EndIf							
								nQuant -= aPedido[nX,3]
								If nQuant <= 0
									Exit
								EndIf
							Endif	
						Next nX
						//----------------------------------------------------------------------
						// Soma o valor da diferença de saldos entre os pedidos e o XML no
						// no ultimo item da NF, permitindo a importacao mesmo com
						// divergencia de saldos entre os pedidos e a NF-e.
						//----------------------------------------------------------------------
						If nSaldoPV < Val(oItNf[nIt]:_PROD:_QCOM:TEXT)
							aItemAux[nPosQtde][2]		+= nQuant
							aItemAux[nPosD1_TOTAL][2]	+= ( nQuant * nVUnit )							
							aItens[Len(aItens)] := aClone(aItemAux)						
						EndIf				
					Else
						lIncluiPC := .F.
						If lok
							/*If !lPcNotFound //Primeiro pedido não encontrado
								For nI := 1 to Len(aMsg)
									aAdd(aNotFMsg, aMsg[nI] )
								Next nI
								lPcNotFound := .T.
							EndIf
							aAdd(aMsg, "Pedido informado no XML não encontrado.")
							aAdd(aMsg, "Produto: "+ oItNf[nIt]:_PROD:_CPROD:TEXT)
							aAdd(aMsg, "Pedido: "+ AllTrim(cPedido) )
							aLog[Len(aLog),1] := .T. //Gera Log
							aLog[Len(aLog),2] := .T. // Tudo ok
							aLog[Len(aLog),4] := aMsg
						EndIf
					EndIf //-- PEDIDO->(!Eof())
					PEDIDO->( dbCloseArea() )
					*/
		//Else

		lIncluiPC := .F.
		//EndIf // lIncluiPC
		//----------------------------------------------------------------------
		//  Caso nao haja PC no XML, ou o Parametro TRS_IXML13 esteja .F.,
		//  serao removidos os campos ref. ao PC e os campos D1_QUANT, D1_VUNIT
		//  e D1_TOTAL serao alimentados pelos valores do XML
		//----------------------------------------------------------------------

//				If !lIncluiPC
//					Excluindo do aItem os campos referente ao pedido
//					aDel(aItem,P_D1_PEDIDO)
//					aDel(aItem,( P_D1_ITEMPC - 1 ) )
//					aSize(aItem, ( Len( aItem ) - 2 ) )
//					aItem[( nPosQtde)][2] 	 := nQuant					
//					aItem[( nPosD1_VUNIT)][2] := nVUnit
//					aItem[( nPosD1_TOTAL)][2] := ( nQuant * nVUnit )
//					aAdd(aItens, aClone( aItem ) )				
//				EndIf
		aItem[( nPosQtde)][2] 	 := nQuant
		aItem[( nPosD1_VUNIT)][2] := nVUnit
		aItem[( nPosD1_TOTAL)][2] := ( nQuant * nVUnit )
		aAdd(aItens, aClone( aItem ) )
	Next nIt
	if	len(aMsgAmarr) > 0
		f006GrvLog( 'H', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsgAmarr )
	endIf
	aMsgAmarr := {}
	If !Empty(aNotFMsg)
//		aAdd(aIdxLog, {Len(aLog), aNotFMsg})
	EndIf
//--------------------------------------
// Inclusao pre documento de entrada
//--------------------------------------
	If aLog[Len(aLog),2] //Tudo Ok
		//lAutoErrNoFile := .T.
		lMsErroAuto := .F.
		//lMsHelpAuto	:= .F.

		msExecAuto({|a,b,c,d,e,f| MATA140(a,b,c,d,e,f)}, aCab, aItens, 3, lSimula, nMostraTela )
//				msExecAuto({|a,b,c,d,e,f| MATA140(a,b,c,d,e,f)}, aCab, aItens, 3, lSimula, 1 )
		If lMSErroAuto
			aMsgTmp := GetAutoGRLog()
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsgTmp
			aMsg := {}
//					aAdd(aMsg,'Documento Incluido com sucesso:')
			aAdd(aMsg,'Numero/Serie: ' + cDoc + '/' + cSerie)
			aAdd(aMsg,'Fornecedor/Loja: ' + cCodFor + '/' + cLojFor)
			aAdd(aMsg,'Chave: ' + cChvNfe)
			aAdd(aMsg,'')
			aAdd(aMsg,'Mensagem Rejeição:')
			aAdd(aMsg,'')
			for nX := 1 to len(aMsgTmp)
				aAdd(aMsg,aMsgTmp[nX])
			next nX
		else
			aMsg := {}
			aAdd(aMsg,'Documento Incluido com sucesso:')
			aAdd(aMsg,'Numero/Serie: ' + cDoc + '/' + cSerie)
			aAdd(aMsg,'Fornecedor/Loja: ' + cCodFor + '/' + cLojFor)
			aAdd(aMsg,'Chave: ' + cChvNfe)
		EndIf
		If Empty(SF1->F1_DOC) .And. nMostraTela == 1 .And. !lMSErroAuto
			aAdd( aMsg, "Operacao cancelada pelo usuario." )
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			lMSErroAuto := .T.
		EndIf
		//--
		f006GrvLog( iif( lMSErroAuto,'Z','1'), cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
	EndIf
Next nDoc
If !lFornec .And. Len(aXml) > 0
	aAdd( aMsg, "Nenhum XML foi importado. Verifique os parâmetros informados." )
	aAdd( aLog, { .T., .F., "", aMsg	} )
EndIf
	/*If lPcNotFound
		For nI := 1 to Len(aIdxLog)
			aLog[aIdxLog[nI, 1],1] := .T.
			aLog[aIdxLog[nI, 1],2] := .T.
			aLog[aIdxLog[nI, 1],4] := aIdxLog[nI,2]
		Next nI
	EndIf*/
	if	lAuto
		aLog := {}
	endIf
Return( aLog )
/*/{Protheus.doc} LFTagVld
Executa a Validação das Tag dos XML para importar, Verifica se NF-e Ct-e.
@type function
@version 1.0
@author Daniel Assis
@since 05/05/2022
@param oObj, object, Objeto XML para a analise 
@param aTag, array, Array com as Tags para analisar no XML 
@param lOk, logical, Variavel Lógical para retorno se analise ficou OK ou não.
@param cTipo, Character, Variavel de comparação para ver o tipo de XML
/*/
Static Function LFTagVld(oObj, aTag, lOk, cTipo)
	local nInd
	if	valType(oObj) = 'O'
		If cTipo = 'AND'
			lOk := .T.
			for nInd := 1 to len(aTag)
				if	!( valType( xmlChildEx( oObj, aTag[nInd] ) ) $ 'OA' )
					lOk := .f.
					exit
				endIf
			next nInd
		ElseIf cTipo = 'OR'
			lOk := .F.
			for nInd := 1 to len(aTag)
				if	( valType( xmlChildEx( oObj, aTag[nInd] ) ) $ 'OA' )
					lOk := .t.
					exit
				endIf
			next nInd
		EndIf
	else
		lOk := .f.
	endIf
Return Nil

static function f006GrvLog( cStatus, cDoc, cSerie, cCodFor, cLojFor, cTipoDoc, cChave, cStringXml, cArquivo, aMsg )
	local nZ   := 0
	local cMsg := ''
	local cArq := subStr( cArquivo, rAt("\", cArquivo)+1)
	for nZ := 1 to len(aMsg)
		cMsg += iif(valtype(aMsg[nZ]) == "C" ,cValToChar(aMsg[nZ]),'') + CRLF	
	next nZ
	cMsgMT+=cMsg
	if	!(cStatus $ '1DA')	
    /*
		recLock( 'SZE', .t. )
			SZE->ZE_FILIAL  := xFilial('SZE')
			SZE->ZE_IDPROC  := cIdProc  
			SZE->ZE_DATA    := dDataBase
			SZE->ZE_HORA    := left(time(),5)
			SZE->ZE_STATUS  := cStatus //iif(lOk,'1','2')  
			SZE->ZE_OCORR   := cMsg
			SZE->ZE_USUIMP  := cUserName  
			SZE->ZE_ARQUIVO := cArq
			SZE->ZE_CHAVE   := cChave
			SZE->ZE_TIPO    := cTipoDoc
			if	!empty(cChave)
				SZE->ZE_CNPJ    := subStr(cChave,07,14)
				SZE->ZE_DOC     := subStr(cChave,26,09)
				SZE->ZE_SERIE   := subStr(cChave,23,03)
			endIf
		msUnLock()
        */
endIf
if	(cStatus $ 'DA')
	//-- D - Já Existente
	//-- A - Estrutura Inválida
	//-- Apaga o arquivo da pasta definida no parametro a importar
	fErase( cArquivo )
else
	if	(cStatus = '1')
		//-- Copia o arquivo XML da pasta definida no parametro para pasta de importados
		cArqDestino := allTrim(aDiret[2]) + allTrim(cArq)
	else
		//-- Copia o arquivo XML da pasta definida no parametro para pasta de rejeitados
		cArqDestino := allTrim(aDiret[3]) + allTrim(cArq)
	endIf
	//-- Copia o arquivo XML da pasta destino conforme Status
	copy file cArquivo to cArqDestino
	if	file(cArqDestino)
		//-- Apaga o arquivo da pasta definida no parametro a importar
		fErase( cArquivo )
	else
		__CopyFile( cArquivo, cArqDestino )
		if	file(cArqDestino)
			//-- Apaga o arquivo da pasta definida no parametro a importar
			fErase( cArquivo )
		endIf
	endIf
endIf
return()


Static Function LFGrpEmp(aCnpj)

	local aArea		:= GetArea()
	local aAreaSM0	:= SM0->( GetArea() )
	local lRet		:= .F.
	local nH			:= 0

	For nH := 1 To Len(aCnpj)

		dbSelectArea("SM0")
		dbSetOrder(1)

		SM0->( dbGoTop() )

		While !SM0->( Eof() )

			If SM0->M0_CGC = AllTrim( aCnpj[nH] )
				lRet := .T.
				Exit
			EndIf

			SM0->( dbSkip() )

		EndDo

		If lRet
			Exit
		EndIf

	Next nH
	RestArea( aAreaSM0 )
	RestArea( aArea )

Return( lRet )


Static Function Estado( nEstado )

	local aEstados	:= {}
	local aRetorno	:= {}
	local nScan		:= 0

	// Estado Default ( Rio Grande do Sul )
	Default nEstado := 43

	//Estados conforme IBGE
	aAdd ( aEstados, { 11, "RO" , "RONDONIA"		} ) //01
	aAdd ( aEstados, { 12, "AC" , "ACRE"			} ) //02
	aAdd ( aEstados, { 13, "AM" , "AMAZONAS"		} ) //03
	aAdd ( aEstados, { 14, "RR" , "RORAIMA"		} ) //04
	aAdd ( aEstados, { 15, "PA" , "PARA"			} ) //05
	aAdd ( aEstados, { 16, "AP" , "AMAPA"			} ) //06
	aAdd ( aEstados, { 17, "TO" , "TOCANTINS"	} ) //07
	aAdd ( aEstados, { 21, "MA" , "MARANHAO"		} ) //08
	aAdd ( aEstados, { 22, "PI" , "PIAUI"			} ) //09
	aAdd ( aEstados, { 23, "CE" , "CEARA"			} ) //10
	aAdd ( aEstados, { 24, "RN" , "RONDONIA"		} ) //11
	aAdd ( aEstados, { 25, "PB" , "PARAIBA"		} ) //12
	aAdd ( aEstados, { 26, "PE" , "PERNAMBUCO"	} ) //13
	aAdd ( aEstados, { 27, "AL" , "ALAGOAS"		} ) //14
	aAdd ( aEstados, { 28, "SE" , "SERGIPE"		} ) //15
	aAdd ( aEstados, { 29, "BA" , "BAHIA"			} ) //16
	aAdd ( aEstados, { 31, "MG" , "MINAS GERAIS"	} ) //17
	aAdd ( aEstados, { 32, "ES" , "ESPIRITO SANTO"} ) //18
	aAdd ( aEstados, { 33, "RJ" , "RIO DE JANEIRO"} ) //19
	aAdd ( aEstados, { 35, "SP" , "SAO PAULO"		} ) //20
	aAdd ( aEstados, { 41, "PR" , "PARANA"			} ) //21
	aAdd ( aEstados, { 42, "SC" , "SANTA CATARINA"} ) //22
	aAdd ( aEstados, { 43, "RS" , "RIO GRANDE DO SUL"	} ) //23
	aAdd ( aEstados, { 50, "MS" , "MATO GROSSO DO SUL"} ) //24
	aAdd ( aEstados, { 51, "MT" , "MATO GROSSO"		} ) //25
	aAdd ( aEstados, { 52, "GO" , "GOIAS"				} ) //26
	aAdd ( aEstados, { 53, "DF" , "DISTRITO FEDERAL"	} ) //27

	If ( nScan := aScan ( aEstados, { |X| X[1] == nEstado } ) ) > 0
		aAdd( aRetorno, { aEstados[nScan][2], aEstados[nScan][3] } )
	Else
		aAdd( aRetorno, { "", "" } )
	EndIf

Return( aRetorno )



static Function FillTmp(aCampos)  // Funçao para preencher Tabela temporario com os dados da Query
	Local nPosProduto := 0
	Local CProduto    :=""
	Local ccCampos    :={"B1_COD","B1_DESC"}
	local nx :=1
	TSB1->(DbGoTop())
	While TSB1->(!Eof())
		nPosProduto :=ascan(aCampos,{|x| x[1]=="B1_COD"})
		CProduto:="TSB1->("+aCampos[nPosProduto,1]+")"
		CProduto := &CProduto
		DbSelectArea(PcAlias)
		DbSetOrder(1)
		if !(Dbseek(CProduto) )
			(PcAlias)->(DBAppend())
			(PcAlias)->(OK):= "  "
			For nx:=1 to Len(ccCampos)
				OCampo:="TSB1->("+ccCampos[nx]+")"
				DCampo:="(PcAlias)->("+ccCampos[nx]+")"
				&DCampo:=iif(Alltrim(ccCampos[nx])="B1_DESC",left(&OCampo,15),&OCampo)
			Next nx
			(PcAlias)->(DBCommit())
		endif
		TSB1->(dBskip())
	EndDo
	(PcAlias)->(DbGoTop())
Return Nil


Static function LfNwTb(_LfaCmp,_LfaInd) // Função para criar Tabela temporaria
// _LfaCmp - Parametro array com os Array mutlidimensinal de 4 posições - NOM_CAMPO,TIPO,TAMANHO,DECIMAL
// _LfaInd - Parametro array com os ccampos para indices 
// Esse bloco efetua a conexo com o DBAccess caso a mesma ainda no exista
	Local TmpAlias as char
	Local x:= 0
	Default _LfaInd :={}
	if TCIsConnected()
		nConnect := TCGetConn()
		lCloseConnect := .F.
	else
		nConnect := TCLink()
		lCloseConnect := .T.
	endif
	if nConnect >= 0
		oTable := FWTemporaryTable():New( /*cAlias*/, /*aFields*/)
		aIndices := _LfaInd
		aFields := _LfaCmp
		oTable:SetFields(aFields)
		if Len(aIndices)>0  //Criao dos ndices
			for x:= 1 to  Len(aIndices)
				cIndice:= aIndices[x]
				oTable:AddIndex(strzero(x,2),cIndice )
			Next x
		endif
		oTable:Create()
		TmpAlias := oTable:GetAlias()
	endif
return(TmpAlias)


Static Function fTabTem(xxcAlias,xxoTable)
	(&xxcAlias)->(DBCloseArea())
	xxoTable:Delete()
	if lCloseConnect
		TCUnLink()
	endif
return nil


Static Function fGetMkA()
//	Local lChecado:= .F.
//	Local lFalhou := .F.
	RecLock(PcAlias,.F.)
	If Marked("OK")
		(PcAlias)->(OK) := cMarca
	Else
		(PcAlias)->(OK) := ""
	Endif
	(PcAlias)->(MsUnlock())
Return

static Function lfRefresh()
	DbSelectArea(PcAlias)
	DbGoTop()
	oBrw2:oBrowse:Refresh()
Return(NIL)

Static Function TaNaLista()
	Local cAreaTNL := GetArea()
	Local lTNL     := .F.
	DbSelectArea(PcAlias)
	(PcAlias)->(DbGotop())
	While (PcAlias)->(!Eof())
		if (PcAlias)->(OK)<>space(2)
			lTNL:=.T.
		endif
		(PcAlias)->(DbSkip())
	enddo
	restArea(cAreaTNL )
Return(lTNL)
