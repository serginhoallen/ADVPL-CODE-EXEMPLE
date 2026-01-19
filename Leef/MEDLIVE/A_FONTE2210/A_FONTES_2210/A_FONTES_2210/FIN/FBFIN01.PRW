//Bibliotecas
//Bibliotecas
#Include "Protheus.ch"
#Include "TBIConn.ch"
#Include "Colors.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
/*/{Protheus.doc} FBFIN01
Função para validar conteudo de um campo texto e seus caracteres
@author Paulo Roberto Soares
@since 10/04/2018
@version 1.0
@param cString, character, valor do campo a ser avaliado
@return ${return}, ${return_desc
ription}
@example
(examples)
@see (links_or_references)
/*/
#DEFINE IMP_SPOOL 2

#DEFINE VBOX       080
#DEFINE VSPACE     008
#DEFINE HSPACE     010
#DEFINE SAYVSPACE  008
#DEFINE SAYHSPACE  008
#DEFINE HMARGEM    030
#DEFINE VMARGEM    030
#DEFINE MAXITEM    022                                                // Máximo de produtos para a primeira página
#DEFINE MAXITEMP2  049                                                // Máximo de produtos para a pagina 2 em diante
#DEFINE MAXITEMP2F 069                                                // Máximo de produtos para a página 2 em diante quando a página não possui informações complementares
#DEFINE MAXITEMP3  025                                                // Máximo de produtos para a pagina 2 em diante (caso utilize a opção de impressao em verso) - Tratamento implementado para atender a legislacao que determina que a segunda pagina de ocupar 50%.
#DEFINE MAXITEMC   038                                                // Máxima de caracteres por linha de produtos/serviços
#DEFINE MAXMENLIN  090                                                // Máximo de caracteres por linha de dados adicionais
#DEFINE MAXMSG     013                                                // Máximo de dados adicionais por página
#DEFINE MAXVALORC  009                                                // Máximo de caracteres por linha de valores numéricos
User Function FBFIN01()
	Local aArea     := GetArea()
	Local _aCampos:={'TR_OK','F2_DOC','F2_SERIE','E1_VENCTO','F2_CLIENTE','F2_LOJA','A1_NOME','A1_CGC','A1_EMAIL','F2_VALBRUT'}
	Local cIdent    := ""
	Local cArquivo  := ""
	lOCAL nx:=0
	Local oDanfe    := Nil
	Local lEnd      := .F.
	lOCAL cReturn
	Local nTamNota  := TamSX3('F2_DOC')[1]
	Local nTamSerie := TamSX3('F2_SERIE')[1]
	//Declarar variáveis locais
	Local oColumn
	Local aCampos	:= {}
	Local aColumns	:= {}
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local dDtaDe
	Local dDtaAte
	Local cCnpj:=" "
	Local cNome:=' '
	Local cNota:=' '
	Local lMarcar   	:= .F.
	Local aSeek   := {}
	Private PixelX
	Private PixelY
	Private nConsNeg
	Private nConsTex
	Private oRetNF
	Private nColAux
	Private bNfMail:= {||  MsAguarde({|| fNfMail('2')},"Aguarde","Aguarde a finalização do processamento...") }
	Private bNfMailAbrir:= {||  MsAguarde({|| fNfMail('1')},"Aguarde","Aguarde a finalização do processamento...") }
	//Declarar variáveis privadas
	Private oBrowse 	:= Nil
	Private cCadastro 	:= "Notas Clientes"
	Private aRotina	 	:= Menudef() //Se for criar menus via MenuDef

	If !Pergunte('FBFIN01',.T.)
		Return
	Endif
	dDtaDe:=DTOS(MV_PAR04)
	dDtaAte:=DTOS(MV_PAR05)
	cCnpj:=AllTrim(MV_PAR02)
	cNome:=AllTrim(MV_PAR01)
	cNota=AllTrim(MV_PAR03)
	For Nx=1 to Len(_aCampos)
		//Criar a tabela temporária
		If _aCampos[nX]='TR_OK'

			AAdd(aCampos,{"TR_OK"  	,"C",002,0}) //Este campo será usado para marcar/desmarcar
		ELSE
			AAdd(aCampos,{AllTrim(_aCampos[nX]),GetSx3Cache(AllTrim(_aCampos[nX]),"X3_TIPO"),GetSx3Cache(AllTrim(_aCampos[nX]),"X3_TAMANHO"),GetSx3Cache(AllTrim(_aCampos[nX]),"X3_DECIMAL")}) //Este campo será usado para marcar/desmarcar

		Endif
	Next Nx
	//Se o alias estiver aberto, fechar para evitar erros com alias aberto
	If (Select("TRB") >0)
		dbSelectArea("TRB")
		TRB->(dbCloseArea ())
	Endif

	//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
	cArqTrb   := CriaTrab(aCampos,.T.)

	//Criar indices
	cIndice1 := Alltrim(CriaTrab(,.F.))
	cIndice2 := cIndice1


	cIndice1 := Left(cIndice1,5) + Right(cIndice1,2) + "A"
	

	//Se indice existir excluir
	If File(cIndice1+OrdBagExt())
		FErase(cIndice1+OrdBagExt())
	EndIf

	//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível
	dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)

	//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
	IndRegua("TRB", cIndice1, "F2_DOC"	,,, "Indice Nome...")


	//Fecha todos os índices da área de trabalho corrente.
	dbClearIndex()

	//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.
	dbSetIndex(cIndice1+OrdBagExt())



	if SELECT("_SF2")>0
		dbselectarea("_SF2")
		_SF2->(DbCloseArea())
	endif
	cQuery := " SELECT TOP  50 * FROM  SF2010 AS SF2"
	cQuery += " INNER JOIN SA1010 AS SA1 ON "
	cQuery += " SUBSTRING(SF2.F2_FILIAL ,1,2)=SA1.A1_FILIAL"
	cQuery += " AND SA1.A1_COD=SF2.F2_CLIENTE"
	cQuery += " AND SA1.A1_LOJA=SF2.F2_LOJA"
	cQuery += " INNER JOIN SE1010 AS SE1 ON "
	cQuery += " SE1.E1_NUM=SF2.F2_DOC"
	cQuery += " AND SE1.E1_FILIAL=SF2.F2_FILIAL"
	cQuery += " AND SE1.E1_CLIENTE=SF2.F2_CLIENTE"
	cQuery += " AND SE1.E1_LOJA=SF2.F2_LOJA"
	cQuery += " WHERE SF2.F2_FILIAL ='" + xFilial("SF2") + "' "
	cQuery += " AND SE1.E1_SALDO>0"
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "


	If !Empty(cNome)
		cQuery += " AND (UPPER(SA1.A1_NOME)  Like UPPER('%"+ cNome + "%') "
	EndIf
	If !Empty(cNome)
		cQuery += " OR UPPER(SA1.A1_NREDUZ)  Like UPPER('%"+ cNome + "%'))"
	EndIf
	If !Empty(cCnpj)
		cQuery += " AND SA1.A1_CGC  Like '%"+ cCnpj + "%' "
	EndIf
	If !Empty(dDtaDe)
		cQuery += " AND SE1.E1_VENCTO >='"+ dDtaDe + "' "
	EndIf
	If !Empty(dDtaAte)
		cQuery += " AND SE1.E1_VENCTO <='"+ dDtaAte + "' "
	EndIf
	If !Empty(cNota)
		cQuery += " AND SF2.F2_DOC ='"+ cNota + "' "
	EndIf

	TCQUERY cQuery NEW ALIAS "_SF2"
	If _SF2->(!Eof())
		while _SF2->(! eof())
			If RecLock("TRB",.t.)
				For nx:=1 to Len(_aCampos)
					If _aCampos[nX]='TR_OK'
						TRB->TR_OK    := "  "
					else
						If  _acampos[nx] =="E1_VENCTO"
							&("TRB->"+ _acampos[nx]) := SToD(&("_SF2->"+ _acampos[nx]))
						Else
							&("TRB->"+ _acampos[nx]) := &("_SF2->"+ _acampos[nx])
						EndIf
					EndIf
				Next nx
				MsUnLock()
			Endif
			_SF2->(dbSkip())
		EndDo

	else
		FWAlertInfo("Não encontamos dados para a pesquisa." , "ATENÇÃO")	
	EndIf

	TRB->(DbGoTop())

	If TRB->(!Eof())
		//Irei criar a pesquisa que será apresentada na tela
		aAdd(aSeek,{"Nota Fiscal"	,{{"","C",009,0,"Nota Fiscal"	,"@!"}} } )
		//Agora iremos usar a classe FWMarkBrowse
		oBrowse:= FWMarkBrowse():New()
		oBrowse:SetDescription(cCadastro) //Titulo da Janela
		//oBrowse:SetParam(bKeyF12) // Seta tecla F12
		oBrowse:SetAlias("TRB") //Indica o alias da tabela que será utilizada no Browse
		oBrowse:SetFieldMark("TR_OK") //Indica o campo que deverá ser atualizado com a marca no registro
		oBrowse:oBrowse:SetDBFFilter(.T.)
		oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização do filtro no Browse
		oBrowse:oBrowse:SetFixedBrowse(.T.)
		oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
		oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
		oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
		oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
		oBrowse:oBrowse:SetFilterDefault("") //Indica o filtro padrão do Browse



		For Nx=1 to Len(_aCampos)
			//Criar a tabela temporária
			If !_aCampos[nX]='TR_OK'
				oBrowse:SetColumns(MCFG006TIT(AllTrim(_aCampos[nX])	;
					,GetSx3Cache(AllTrim(_aCampos[nX]),"X3_TITULO");
					,nX;
					,GetSx3Cache(AllTrim(_aCampos[nX]),"X3_PICTURE");
					,0;
					,GetSx3Cache(AllTrim(_aCampos[nX]),"X3_TAMANHO") ;
					,GetSx3Cache(AllTrim(_aCampos[nX]),"X3_DECIMAL") ))
			Endif
		Next Nx
		//oBrowse:AddButton("Legenda"			, { || MCFG006LEG()},,,, .F., 2 )
		//Indica o Code-Block executado no clique do header da coluna de marca/desmarca
		oBrowse:bAllMark := { || MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)  }

		//Método de ativação da classe
		oBrowse:Activate()

		oBrowse:oBrowse:Setfocus() //Seta o foco na grade
	Else
		Return
	EndIf

	//Limpar o arquivo temporário
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		TRB->(DbCloseArea())
	Endif
	RestArea( aArea )
Return(.T.)
//Função para marcar/desmarcar todos os registros do grid
Static Function MCFG6Invert(cMarca,lMarcar)
	Local cAliasSF2 := 'TRB'
	Local aAreaSF2  := (cAliasSF2)->( GetArea() )
	dbSelectArea(cAliasSF2)
	(cAliasSF2)->( dbGoTop() )
	While !(cAliasSF2)->( Eof() )
		RecLock( (cAliasSF2), .F. )
		(cAliasSF2)->TR_OK := IIf( lMarcar, cMarca, '  ' )
		MsUnlock()
		(cAliasSF2)->( dbSkip() )
	EndDo

	RestArea( aAreaSF2 )
Return .T.

//Função para criar as colunas do grid
Static Function MCFG006TIT(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local nx:=0
	Local bData 	:= {||}
	Default nAlign 	:= 1
	Default nSize 	:= 20
	Default nDecimal:= 0
	Default nArrData:= 0

	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&amp;("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
	EndIf

    /* Array da coluna
    [n][01] Título da coluna
    [n][02] Code-Block de carga dos dados
    [n][03] Tipo de dados
    [n][04] Máscara
    [n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
    [n][06] Tamanho
    [n][07] Decimal
    [n][08] Indica se permite a edição
    [n][09] Code-Block de validação da coluna após a edição
    [n][10] Indica se exibe imagem
    [n][11] Code-Block de execução do duplo clique
    [n][12] Variável a ser utilizada na edição (ReadVar)
    [n][13] Code-Block de execução do clique no header
    [n][14] Indica se a coluna está deletada
    [n][15] Indica se a coluna será exibida nos detalhes do Browse
    [n][16] Opções de carga dos dados (Ex: 1=Sim, 2=Não)
    */
	aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}


Return

User Function zSpedXML(cDocumento, cSerie, cArqXML, lMostra)
	Local aAreaxml        := GetArea()
	Local cURLTss      := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local oWebServ
	Local cIdEnt       := RetIdEnti()
	Local cTextoXML    := ""
	Local oFileXML
	Default cDocumento := ""
	Default cSerie     := ""
	Default cArqXML    := GetTempPath()+"arquivo_"+cSerie+cDocumento+".xml"
	Default lMostra    := .F.

	//Se tiver documento
	If !Empty(cDocumento)
		cDocumento := PadR(cDocumento, TamSX3('F2_DOC')[1])
		cSerie     := PadR(cSerie,     TamSX3('F2_SERIE')[1])

		//Instancia a conexão com o WebService do TSS
		oWebServ:= WSNFeSBRA():New()
		oWebServ:cUSERTOKEN        := "TOTVS"
		oWebServ:cID_ENT           := cIdEnt
		oWebServ:oWSNFEID          := NFESBRA_NFES2():New()
		oWebServ:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aAdd(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		aTail(oWebServ:oWSNFEID:oWSNotas:oWSNFESID2):cID := (cSerie+cDocumento)
		oWebServ:nDIASPARAEXCLUSAO := 0
		oWebServ:_URL              := AllTrim(cURLTss)+"/NFeSBRA.apw"

		//Se tiver notas
		If oWebServ:RetornaNotas()

			//Se tiver dados
			If Len(oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0

				//Se tiver sido cancelada
				If oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA != Nil
					cTextoXML := oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML

					//Senão, pega o xml normal (foi alterado abaixo conforme dica do Jorge Alberto)
				Else
					cTextoXML := '<?xml version="1.0" encoding="UTF-8"?>'
					cTextoXML += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
					cTextoXML += oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
					cTextoXML += oWebServ:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXMLPROT
					cTextoXML += '</nfeProc>'
				EndIf

				//Gera o arquivo
				oFileXML := FWFileWriter():New(cArqXML, .T.)
				oFileXML:SetEncodeUTF8(.T.)
				oFileXML:Create()
				oFileXML:Write(cTextoXML)
				oFileXML:Close()

				//Se for para mostrar, será mostrado um aviso com o conteúdo
				If lMostra
					Aviso("zSpedXML", cTextoXML, {"Ok"}, 3)
				EndIf

				//Caso não encontre as notas, mostra mensagem
			Else
				//conout("zSpedXML > Verificar parâmetros, documento e série não encontrados ("+cDocumento+"/"+cSerie+")...")

				If lMostra
					Aviso("zSpedXML", "Verificar parâmetros, documento e série não encontrados ("+cDocumento+"/"+cSerie+")...", {"Ok"}, 3)
				EndIf
			EndIf

			//Senão, houve erros na classe
		Else
			//conout("zSpedXML > "+IIf(Empty(GetWscError(3)), GetWscError(1), GetWscError(3))+"...")

			If lMostra
				Aviso("zSpedXML", IIf(Empty(GetWscError(3)), GetWscError(1), GetWscError(3)), {"Ok"}, 3)
			EndIf
		EndIf
	EndIf
	RestArea(aAreaxml)
Return
Static Function _getVec(_cObs, _nTam)

	//Local _aMsg := {}
	Local _i    := 0

	_cObs := StrTran(_cObs, " ", ";")
	Do While At(";;", _cObs) != 0
		_cObs := StrTran(_cObs, ";;", ";")
	EndDo

	_aObs := {}
	Do While Len(_cObs) > 0
		If At(";", _cObs) != 0
			AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
			_cObs := Stuff(_cObs, 1, At(";", _cObs), "")
		Else
			AADD(_aObs, AllTrim(_cObs))
			_cObs := ""
		EndIf
	EndDo

	_cObs := ""
	For _i := 1 To Len(_aObs)
		If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
			AADD(_aMsg, Padr(_cObs,_nTam))
			_cObs := _aObs[_i] + " "
		Else
			_cObs := _cObs + _aObs[_i] + " "
		EndIf
	Next _i

	If AllTrim(_cObs) != ""
		AADD(_aMsg, Padr(_cObs,_nTam))
	EndIf

Return //_aMsg
Static Function MenuDef()
	Local aRot := {}

	ADD OPTION aRot TITLE "Enviar NF. E-mail" ACTION "Eval(bNfMail)"  OPERATION 6 ACCESS 0
	ADD OPTION aRot TITLE "Abrir NF." ACTION "Eval(bNfMailAbrir)"  OPERATION 6 ACCESS 0

	//ADD OPTION aRot TITLE "Legenda"     	ACTION ""  OPERATION 6 ACCESS 0

Return(Aclone(aRot))


Static Function fNfMail(cAbrirArq)
	Local aAreaMail        := GetArea()
	Local nx:=0
	Local cNota
	Local cSerie
	Local cPasta  := GetTempPath()
	Local  _cCc:=" "
	Local _cBCC:=" "
	Local nCont:=0
	Local _aAnexo:={}
	Local _cPara:='psoares@medlive.com.br'
	Local _cMsg:=" Ola, em anexo nota fiscal e boleto solicitado."
	Local  _lAudit :=.F.
	Local nTamNota  := TamSX3('F2_DOC')[1]
	Local nTamSerie := TamSX3('F2_SERIE')[1]
//***********************
// Implementação Totvs RS
//***********************
	Private _nMFix1	:= SuperGetMV("FB_MFIXNF1", ,"")
	Private _nMFix2	:= SuperGetMV("FB_MFIXNF2", ,"")
	Private _nMFix3	:= SuperGetMV("FB_MFIXNF3", ,"")
	Private _nMFix4	:= SuperGetMV("FB_MFIXNF4", ,"")
	Private _nMFix5	:= SuperGetMV("FB_MFIXNF5", ,"")
	Private _nNrMsg	:= 0
	Private _aMsg   := {}
	Private _lImpDetBol := .T.
	Default cReturn := ""
	DEFAULT cAbrirArq:='1'
	TRB->( DbSetOrder(1) )
	TRB->( DbGoTop() )
	nCont:=0
	While !TRB->(Eof())
		If !Empty(TRB->TR_OK) //Se diferente de vazio, é porque foi marcado
			nCont++
			_nNrMsg:=0
			cNota   := AllTrim(TRB->F2_DOC)
			cSerie  := AllTrim(TRB->F2_SERIE)
			_cPara:=AllTrim(TRB->A1_EMAIL)
			IF !Empty(_nMFix1)
				_nNrMsg++
			endif
			IF !Empty(_nMFix2)
				_nNrMsg++
			endif
			IF !Empty(_nMFix3)
				_nNrMsg++
			endif
			IF !Empty(_nMFix4)
				_nNrMsg++
			endif

			// -- primeiro parametro é a apresentação da mensagem

			for nx := 1 to _nNrMsg
				_getVec(&("_nMFix"+cValtoChar(nX)),MAXMENLIN)
			next nx

			_nNrMsg := len(_aMsg)


			//Se existir nota
			If ! Empty(cNota)
				cPasta  := GetTempPath()
				//Pega o IDENT da empresa
				cIdent := RetIdEnti()
				//Se o último caracter da pasta não for barra, será barra para integridade
				If SubStr(cPasta, Len(cPasta), 1) != "\"
					cPasta += "\"
				EndIf
				//Gera o XML da Nota
				cArquivo := cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")
				u_zSpedXML(cNota, cSerie, cPasta + cArquivo  + ".xml", .F.)

				//Define as perguntas da DANFE
				Pergunte("NFSIGW",.F.)
				MV_PAR01 := PadR(cNota,  nTamNota)     //Nota Inicial
				MV_PAR02 := PadR(cNota,  nTamNota)     //Nota Final
				MV_PAR03 := PadR(cSerie, nTamSerie)    //Série da Nota
				MV_PAR04 := 2                          //NF de Saida
				MV_PAR05 := 1                          //Frente e Verso = Sim
				MV_PAR06 := 2                          //DANFE simplificado = Nao
				MV_PAR07 := CTOD(" / / ")
				MV_PAR08 := CTOD(" / / ")
				//Cria a Danfe
				oDanfe := FWMSPrinter():New(cArquivo, IMP_PDF, .F., , .T.)
				//Propriedades da DANFE
				oDanfe:SetResolution(78)
				oDanfe:SetPortrait()
				oDanfe:SetPaperSize(DMPAPER_A4)
				oDanfe:SetMargin(60, 60, 60, 60)
				//Força a impressão em PDF
				oDanfe:nDevice  := 6
				oDanfe:cPathPDF := cPasta
				oDanfe:lServer  := .F.
				oDanfe:lViewPDF := .F.
				//Variáveis obrigatórias da DANFE (pode colocar outras abaixo)
				PixelX    := oDanfe:nLogPixelX()
				PixelY    := oDanfe:nLogPixelY()
				nConsNeg  := 0.4
				nConsTex  := 0.5
				oRetNF    := Nil
				nColAux   := 0
				SF2->(DbSetOrder(1))
				SF2->(DBSeek(xFilial("SF2") + PadR(cNota,  nTamNota) + PadR(cSerie, nTamSerie)))

				//U_PrtNfeSef(cIdEnt,,,@oDanfe,nil,@cReturn)
				//Chamando a impressão da danfe no RDMAKE
				//RptStatus({|lEnd| StaticCall(DANFEII, DanfeProc, @oDanfe, @lEnd, cIdent, , ,.F.)}, "Imprimindo Danfe..." + cNota)
				RptStatus({|lEnd| u_dnfprc(@oDanfe, @lEnd, cIdent, , ,.F.)}, "Imprimindo Danfe..." + cNota)
				oDanfe:Print()

			EndIf
			_aAnexo:={}
			__CopyFile(cPasta + cArquivo+ ".xml", '\temp\'+ cArquivo + ".xml")
			__CopyFile(cPasta + cArquivo+ ".pdf", '\temp\'+ cArquivo+ ".pdf")
			aAdd(_aAnexo, '\temp\'+ cArquivo  + ".xml")
			aAdd(_aAnexo, '\temp\'+ cArquivo  + ".pdf")
			If cAbrirArq!='1'
				If !Pergunte('FBFIN01EMA',.T.)
					Return
				Endif
				If !Empty(MV_PAR01)
					_cCc:=MV_PAR01
				EndIf
				If MV_PAR02=1
					_cPara:=MV_PAR01
					_cCc:=' '
				EndIf
				U_FBEMAIL(_cPara, _cCc, _cBCC, 'Nota fiscal ' + cNota, _aAnexo, _cMsg, _lAudit)

			ELSE
				ShellExecute("open", cArquivo+ ".pdf", "", cPasta, 1)
			EndIf
		Endif
		TRB->( dbSkip() )
	EndDo



	if nCont == 0
		Alert("Selecione pelo menos uma nota!")
		return
	Endif
	RestArea(aAreaMail)
Return
