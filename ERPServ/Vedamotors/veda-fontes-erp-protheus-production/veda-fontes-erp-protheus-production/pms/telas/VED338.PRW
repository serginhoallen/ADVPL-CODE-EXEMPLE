#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338      บAutor  Willian Wamser    บ Data ณ  19/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para inserir dados na tabela Z16010.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
	nOpc
		1=Pesquisa
		2=Visualiza็ใo
		3=Inclusใo
		4=Altera็ใo
		5=Exclusใo
		6=Altera็ใo sem a permissใo para incluir novas linhas. ษ vแlido apenas para os objetos GetDados e GetDb.
		7=Copia de Pedido (Personalizado)
*/

User Function VED338 (cAlias,nRecno,nOpc)
	********************
	Local aCols:={}
	Local aHeader   	:= {}
	Local cNomeCab:=""
	Local aOpTipo:={}
	Local aOpGruTipo:={}
	Local aOpGruVen:={}
	Local aSetor:={}
	Local aOpStatus:={}
	Local cRecUsu:=""
	Local aListaGru:={}
	Local cCSSButton 	:= "background-color: #32CD32;"
	Local nPosTipo:=0

	Private lReadOnly:=.F.
	Private nOpcao:=nOpc
	Private nRecnoZ15:=nRecno
	Private cIptCdPro:=Space(8)
	Private cIptDesc:=Space(200)
	Private dIptDtIni:=date()
	Private dIptDtPrv
	Private cIptCoord:=Space(6)
	Private cIptDsCoor:=Space(30)
	Private cCbxModel:="0"

	Private cCbxGruTip:="0"
	Private cCbxTipo:="0000"

	Private cCbxGruVen:="000000"
	Private cCbxOrigem:="0"
	Private cCbxMercad:="0"
	Private cCbxSetor:="00"

	Private cCbxStatus:=""
	Private cIptDsProd:=Space(100)
	Private cIptDemand:=0
	Private cIptPrcObj:=0
	Private cIptClient:=Space(6)
	Private cIptLoja:=Space(2)
	Private cIptDsClie:=Space(60)
	Private cMemObs:=''

	Private oDlg
	Private oMark
	Private oCbxTipo
	Private lUsAcTotal:=.F. //Variavel utilizada para ver se o usuแrio logado tem permissใo total na tela atrav้s do parโmetro VD_339ACGR.

	If(At(cValToChar(RetCodUsr()),AllTrim(SuperGetMV("VD_339ACGR",.F.,"/C/D/")))<>0)
		lUsAcTotal:=.T.
	EndIf

	dbSelectArea("Z15")
	dbSelectArea("Z16")
	dbSelectArea("Z17")
	dbSelectArea("Z18")
	dbSelectArea("Z19")
	dbSelectArea("Z20")
	dbSelectArea("Z21")
	DBSelectArea("Z47")

	//Lista de op็๕es do combo box grupo tipo
	aOpGruTipo:=fObtGruTip()
	AAdd(aOpGruTipo,"")

	//Lista de op็๕es do combo box grupo venda
	aOpGruVen:=fObtGruVen()
	AAdd(aOpGruVen,"")

	/*0 - Aberto
	1 - Encerrado
	2 - Cancelado*/

	//Lista de op็๕es do combo box Status
	AAdd(aOpStatus,"0=Aberto")
	AAdd(aOpStatus,"1=Encerrado")
	AAdd(aOpStatus,"2=Cancelado")
	
	If (nOpcao=3)
		cNomeCab:="Inclusใo de novo projeto"
	ElseIf (nOpcao=2)
		cNomeCab:="Visualiza็ใo de projeto"
	ElseIf (nOpcao=4)
		cNomeCab:="Altera็ใo de projeto"
	ElseIf (nOpcao=5)
		cNomeCab:="Exclusใo de projeto"
	ElseIf (nOpcao=7)
		cNomeCab:="Inclusใo de c๓pia de projeto modelo"
	EndIf
	
	If (nOpcao=2 .or.(nOpcao=5))
		lReadOnly:=.T.
	EndIf
	
	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi(cNomeCab),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlRodape:Align := CONTROL_ALIGN_ALLCLIENT
		
		oScroll := TScrollArea():New( oPnlTot,01, 01,200,1000 )
		oScroll:Align := CONTROL_ALIGN_TOP

		oPnlCab := TPanel():New(nil,nil,,/*oPnlTot*/,,.T.,.F.,,,1000,200,,)
		//oPnlCab:Align := CONTROL_ALIGN_TOP
		oScroll:SetFrame( oPnlCab )

	//Campos - 1 linha
		oCbxStatus := TComboBox():New(05,05,bSetGet(cCbxStatus), aOpStatus ,60,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Status',1)
		oCbxStatus:lReadOnly:=.T.
		
		oIptCdPro:= TGet():New(05,67,bSetGet(cIptCdPro),oPnlCab,30,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'C๓d. Projeto',1)
		If (nOpcao=3)
			cIptCdPro:=U_NxZ15Num()//cValToChar(GetSxeNum("Z15","Z15_CODPRO"))
		EndIf

		oIptDscPro:= TGet():New(05,101,bSetGet(cIptDesc),oPnlCab,400,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Desc. Projeto',1)
		
		oIptDtIni:= TGet():New(05,503,bSetGet(dIptDtIni),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,.T.,,,'Data Ini.',1)
				
		oCbxModel := TComboBox():New(05,547,bSetGet(cCbxModel), {"0=Nใo","1=Sim"},35,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Modelo',1)
	If (nOpcao=2.or.(nOpcao=5))
			oCbxModel:lReadOnly:=.T.
	EndIf

		If (nOpcao=3)
			oIptDtPrev:= TGet():New(05,584,bSetGet(dIptDtPrv),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,{||fCngPrvIni()},(lReadOnly),,,,,,,.T.,,,'Prev. Inicio',1)
		Else//(nOpcao=4)
			oIptDtPrev:= TGet():New(05,584,bSetGet(dIptDtPrv),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,{||fCngPrvIni()},(lReadOnly .or. fValEtaEnc(nRecnoZ15)) ,,,,,,,.T.,,,'Prev. Inicio',1)
		EndIf

	//Campos - 2 linha
				
		oIptClient:= TGet():New(30,05,bSetGet(cIptClient),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,/*{|| fCngClient(cIptClient,"01")}*/,lReadOnly,,"SA1CLN",,,,,.T.,,,'Cliente',1)
		oIptLoja:= TGet():New(30,46,bSetGet(cIptLoja),oPnlCab,15,14,,,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Loja',1)
		oIptDcClie:= TGet():New(30,62,bSetGet(cIptDsClie),oPnlCab,300,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome Cliente',1)

		oIptDemand:= TGet():New(30,363,bSetGet(cIptDemand),oPnlCab,70,14,"@E 9999999999.999999",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,lReadOnly,,,,,,,.T.,,,'Demanda Anual',1,,,,.T.)
		oIptPrcObj:= TGet():New(30,434,bSetGet(cIptPrcObj),oPnlCab,70,14,"@E 9999999999.9999",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,lReadOnly,,,,,,,.T.,,,'Prc. Objetivo',1,,,,.T.)

		oIptCoord:= TGet():New(30,505,bSetGet(cIptCoord),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,{|| fCngCoorde(cIptCoord)},lReadOnly,,"AE8",,,,,.T.,,,'Coordenador',1)
		oIptDcCoor:= TGet():New(30,545,bSetGet(cIptDsCoor),oPnlCab,100,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome Coordenador',1)
			
	//Campos - 3 linha
		//LINHA 55 POSIวรO
		
		oCbxTipo := TComboBox():New(55,152,bSetGet(cCbxTipo), aOpTipo ,145,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Tipo',1)

		oCbxGrutip := TComboBox():New(55,05,bSetGet(cCbxGruTip), aOpgruTipo ,145,20,oPnlCab,,{|| fCngGruTip(cCbxGruTip)},,,,.T.,,,,,,,,,,'Grupo Tipo',1)
		
	If (nOpcao=3)
			oCbxGrutip:nAt:=Len(aOpgruTipo)
			oCbxGrutip:Refresh()
	EndIf
		
	If (nOpcao=2.or.(nOpcao=5))
			oCbxGrutip:lReadOnly:=.T.
			oCbxTipo:lReadOnly:=.T.
	EndIf

		oCbxGruven := TComboBox():New(55,299,bSetGet(cCbxGruVen), aOpGruVen ,200,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Grupo Venda',1)

		oCbxMercad := TComboBox():New(55,501,bSetGet(cCbxMercad), {"","0=After Market","1=Ind๚stria","2=Exporta็ใo","3=Athena","4=Diversos"} ,70,20,oPnlCab,,/*{|| fCngGruTip(cCbxGruTip)}*/,,,,.T.,,,,,,,,,,'Mercado',1)

		oCbxOrigem := TComboBox():New(55,573,bSetGet(cCbxOrigem), {"","0=Nacional","1=Importado"} ,60,20,oPnlCab,,/*{|| fCngGruTip(cCbxGruTip)}*/,,,,.T.,,,,,,,,,,'Origem',1)
			
	If (nOpcao=3)
			oCbxGruven:nAt:=Len(aOpGruVen)
			oCbxGruven:Refresh()

			oCbxOrigem:nAt:=1
			oCbxOrigem:Refresh()
			
			oCbxMercad:nAt:=1
			oCbxMercad:Refresh()
					
	EndIf

	If (nOpcao=2.or.(nOpcao=5))
			oCbxGruven:lReadOnly:=.T.
			oCbxOrigem:lReadOnly:=.T.
			oCbxMercad:lReadOnly:=.T.
	EndIf
	//Campos - 4 linha
		//LINHA 80 POSIวรO
		/*AAdd(aSetor,"")
		AAdd(aSetor,"0=COTAวรO E DESENVOLVIMENTO DE JUNTAS")
		AAdd(aSetor,"1=COTAวรO E  DESENVOLVIMENTO DE ELASTิMEROS")
		AAdd(aSetor,"2=COTAวรO E DESENVOLVIMENTO DE ELETROELETRิNICOS FABRICADOS")
		AAdd(aSetor,"3=COTAวรO E DESENVOLVIMENTO DE IMPORTADOS")
		AAdd(aSetor,"4=PROCESSOS")
		AAdd(aSetor,"5=INSTALAวีES INDUSTRIAIS")
		AAdd(aSetor,"6=CORPORATIVO")
		AAdd(aSetor,"7=ATIVIDADES PARA MARKETING")*/
		AAdd(aSetor,"")
		AAdd(aSetor,"1=ENGENHARIA")//NOVOS SETORES
		AAdd(aSetor,"2=COMPRAS")
		AAdd(aSetor,"3=MARKETING")
		AAdd(aSetor,"4=QUALIDADE")
		AAdd(aSetor,"5=VENDAS")
		AAdd(aSetor,"6=CORPORATIVO")
		AAdd(aSetor,"7=CORTE E VINCO")
		AAdd(aSetor,"8=ESTAMPARIA")
		AAdd(aSetor,"9=ELASTOMEROS")
		AAdd(aSetor,"10=ELETROELETRONICOS")
		AAdd(aSetor,"11=EMBALAGEM")
		AAdd(aSetor,"12=PINTURA")
		AAdd(aSetor,"13=LOGISTICA")
		AAdd(aSetor,"14=FISCAL")
		AAdd(aSetor,"15=RH")

		oCbxSetor := TComboBox():New(80,05,bSetGet(cCbxSetor),aSetor,220,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Setor',1)

	If (nOpcao=3)
			oCbxSetor:nAt:=1
			oCbxSetor:Refresh()
	ElseIf (nOpcao=2.or.(nOpcao=5))
			oCbxGruven:lReadOnly:=.T.
			oCbxOrigem:lReadOnly:=.T.
			oCbxMercad:lReadOnly:=.T.
			oCbxSetor:lReadOnly:=.T.
	EndIf
	//Campos - 5 linha
		
		oMemoObs := tMultiget():new(105,05,bSetGet(cMemObs),oPnlCab,657,70/*92*/,,,,,,.T.,,,,,,lReadOnly,,,,,,'Observa็ใo',1)
	//Campos - 6 linha
		
		oBotProdut:= TButton():New(183,05,"Produtos",oPnlCab,{|| fbtnProdut()},55,16,,,,.T.)
		oBotProdut:SetCss(cCSSButton)
		/*If(lReadOnly)
			oBotProdut:Disable()	
EndIf*/

		oBotAnxPrj   := TButton():New(183,62,"&Anexos Projeto",oPnlCab,{|| U_338TlAne(cIptCdPro,"")},55,16,,,,.T.)
		/*If(lReadOnly)
			oBotAnxPrj:Disable()	
EndIf*/

		oBotAnxEtp:= TButton():New(183,119,"&Anexos Etapa",oPnlCab,{|| fbtnAnxEtp()},55,16,,,,.T.)
		/*If(lReadOnly)
			oBotAnxEtp:Disable()	
EndIf*/

		oBotHisPro:= TButton():New(183,176,"Hist. Projeto",oPnlCab,{|| fbtnHisPro()},55,16,,,,.T.)
If(nOpcao=3)
			oBotHisPro:Disable()	
EndIf

		oBotHisEta:= TButton():New(183,233,"Hist. Etapa",oPnlCab,{|| fbtnHisEtp()},55,16,,,,.T.)
If(nOpcao=3)
			oBotHisEta:Disable()	
EndIf

	//Grade Principal
		aHeader := fHeader()
If ((nOpcao=4).or.lReadOnly.or.(nOpcao=7))
			fgetDados(nRecno)
			nPosTipo:=fCngGruTip(cCbxGruTip,cCbxTipo)
			oCbxTipo:nAt:=nPosTipo
			oCbxTipo:Refresh()
			

			AADD(aListaGru, "000000") //ADMINISTRADORES
			
			//Verifico se o usuแrio ้ Administrador ou se tem permissใo total para poder editar/excluir o projeto, se for pode editar/excluir qualquer um.
	If(!U_fGrupUsu(RetCodUsr(),aListaGru) .and. (!lUsAcTotal) .and. (cCbxModel="0"))
			
				cRecUsu:=AllTrim(U_339RcUsu(RetCodUsr()))
				
		If((nOpcao=4) .and. (cRecUsu<>"") .and.(!U_339CsCoo(cIptCdPro))) //Se ta em altera็ใo, usuแrio tem recurso mas nใo ้ o coordenador, fecha o registro.
					Aviso("Altera็ใo de projeto","O recurso do seu usuแrio nใo ้ o coordenador deste projeto, entre em contato com o coordenador do projeto para realizar as altera็๕es que voc๊ necessita.",{"Ok"})
					Return
		EndIf
				
				AADD(aListaGru, "000022") //PERMITE EXCLUIR PROJETOS	
				
		If((nOpcao=5) .and. ((!U_339CsCoo(cIptCdPro)) .and.(!U_fGrupUsu(RetCodUsr(),aListaGru)))) //Se ta em exclusใo, usuแrio tem recurso mas nใo ้ o coordenador, fecha o registro.
					Aviso("Exclusใo de projeto","O recurso do seu usuแrio nใo ้ o coordenador deste projeto ou voc๊ nใo tem permissใo para excluir projetos, entre em contato com o coordenador do projeto para realizar a exclusใo do mesmo.",{"Ok"})
					Return
		EndIf

	EndIf

			aCols:=fgetDadZ17(cIptCdPro)
			//fCngProdut(cIptProd)
			fCngCoorde(cIptCoord)
			fCngClient(cIptClient,cIptLoja)
EndIf
		
If(lReadOnly)
			oMark :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_SEQUEN','Z17_RECURS','Z17_ETAPA','Z17_COSUPR'}*/,,,,,,oPnlRodape,aHeader,aCols)
Else
			oMark :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z17_SEQUEN','Z17_RECURS','Z17_ETAPA','Z17_COSUPR','Z17_SEGSEQ','Z17_DEPAPR','Z17_DTPREN','Z17_DIAUTE'},,,,,,oPnlRodape,aHeader,aCols)
EndIf

If((cCbxStatus=='1') .and.(nOpcao=4))
		Aviso("Altera็ใo de projeto","Nใo ้ possํvel editar um projeto encerrado.",{"Ok"})
		Return
ElseIf((cCbxStatus=='2') .and.(nOpcao=4))
		Aviso("Altera็ใo de projeto","Nใo ้ possํvel editar um projeto cancelado.",{"Ok"})
		Return
EndIf

If (nOpcao=3)
			dIptDtPrv:=date()
EndIf
		
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		Activate msDialog oDlg Centered On Init fRefresh()

Return cIptCdPro

Static Function fValEtaEnc(nRecno)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z17.R_E_C_N_O_ "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
	cQuery+="		INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 			Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.R_E_C_N_O_="+cValToChar(nRecno)+" "
	cQuery+=" WHERE "
	cQuery+="   Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_STATUS=3 "

	If Select("QRYZ17ENC") <> 0
		QRYZ17ENC->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17ENC"

	If(QRYZ17ENC->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*/{Protheus.doc} User Function NxZ15Num
	(Fun็ใo que pega o pr๓ximo n๚mero da sequencia da do campo Z15_CODPRO e verifica se existe na tabela Z15010.
	Caso existir pega outro n๚mero novamamente, at้ pegar um que nใo estแ sendo usado.)
	@type  Function
	@author Willian Wamser
	@since 22/08/2023
	@version 1.0.0
	@return return_var, return_type, return_description
	/*/
User Function NxZ15Num()

	Local cProNumero:=""

	dbselectarea("Z15")
	Z15->(dbSetOrder(1))
	While (.T.)
		cProNumero := cValToChar(GetSxeNum("Z15","Z15_CODPRO")) //GETSXENUM("Z15","Z15_CODPRO")
		If !Z15->(dbSeek(xFilial("Z15") + cProNumero))
			Z15->(rollbackSx8())
			Exit
		Endif
		Z15->(ConfirmSX8())
	Enddo

Return cProNumero

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  20/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnChange do componente 	  บฑฑ
ฑฑบDesc.     ณ oIptDtPrev.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCngPrvIni()
	Local i:=1
	Local nPosPrvIni:=aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z17_DTPREN"})
	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local aSequencia:=fRetSeqOrd(oMark:aCols)
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local lEditar:=.T.

	If(!EMPTY(dIptDtPrv))
		If(Len(oMark:aCols)>0)

			While i<=Len(oMark:aCols)

				If(nOpcao=4)
					lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[i][nPosIdeEta])<>3) //Se nใo for encerrado.
				EndIf

				If(oMark:aCols[i][nPosSegSeq]=='0' .and. lEditar)
					oMark:aCols[i][nPosPrvIni]:= U_ClDtUtil(dIptDtPrv,Val(oMark:aCols[i][nPosDUteEn]))
				EndIf

				i+=1

			EndDo

			If(Len(aSequencia)>0)

				oMark:nat:=aSequencia[1][2] //seleciono a primeira linha com a menor sequencia

				If(nOpcao=4)
					lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[oMark:nat][nPosIdeEta])<>3) //Se nใo for encerrado.
				EndIf
				If(lEditar)
					oMark:aCols[oMark:nat][nPosDtPrEn]:= U_ClDtUtil(dIptDtPrv,Val(oMark:aCols[oMark:nat][nPosDUteEn]))
				EndIf
				fUpdDtPrev(oMark:nat,0)

			EndIf
			oMark:oBrowse:Refresh()
			oMark:Refresh()
			oDlg:Refresh()
		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  10/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pequisar a sequencia menor perante aบฑฑ
ฑฑบDesc.     ณ sequencia repassada via parโmetro.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesSeqMen(aCols,cSequen)

	Local aArray:={}
	Local i:=1
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nSequen:=0
	Local lAchou:=.F.
	Local nLinha:=0

	While(i<=Len(aCols))
		If(Val(aCols[i][nPosSequen])<>0 .and. Val(aCols[i][nPosSequen])>0)
			aaDD(aArray,Val(aCols[i][nPosSequen]))
		EndIf
		i+=1
	EndDo

	aSort(aArray)
	i:=Val(cSequen)

	While(1<=i .and. lAchou=.F.)
		If(i<>Val(cSequen))
			If(ASCAN(aArray, i)<>0)
				nSequen:=i
				lAchou:=.T.
			EndIf
		EndIf
		i-=1
	EndDo

	If(lAchou)
		i:=1
		lAchou:=.F.

		While(i<=Len(aCols) .and. lAchou=.F.)
			If(nSequen=Val(aCols[i][nPosSequen]))
				nLinha:=i
				lAchou:=.T.
			EndIf
			i+=1
		EndDo
	EndIf
Return nLinha

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  13/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnChange do componente 	  บฑฑ
ฑฑบDesc.     ณ oCbxGrutip.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCngGruTip(cCodGruTip,cCodTipo)

	Local cQuery:=""
	Local aItens:={}
	Local nPos:=1
	Local nRetPos:=0

	cQuery+= " SELECT "
	cQuery+= " 	Z21_CODIGO, "
	cQuery+= " 	Z21_DESCRI "
	cQuery+= " FROM "
	cQuery+= " 	"+RetSqlName("Z21")+" Z21 "
	cQuery+= " WHERE "
	cQuery+= " 	D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	Z21_FILIAL='"+xFilial("Z21")+"' "
	cQuery+= " 	AND "
	cQuery+= " 	Z21_GRUPO = '"+cCodGruTip+"' "

	If Select("QRYZ21") <> 0
		QRYZ21->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ21"

	While QRYZ21->(!Eof())


		AAdd(aItens,AllTrim(QRYZ21->Z21_CODIGO)+"="+QRYZ21->Z21_DESCRI)
		If(QRYZ21->Z21_CODIGO==cCodTipo)
			nRetPos:=nPos
		EndIf
		QRYZ21->(DBSkip())
		nPos+=1

	EndDo

	If(QRYZ21->(Eof()))
		AAdd(aItens,"")
	EndIf

	oCbxTipo:SetItems(aItens)
	oCbxTipo:Refresh()

	If(cCodGruTip=='10'.or.cCodGruTip=='11') //COTAวรO E DESENVOLVIMENTO DE PRODUTOS FABRICADOS OU COTAวรO E DESENVOLVIMENTO DE PRODUTOS COMERCIALIZADOS
		cCbxSetor:='1' //ENGENHARIA
	ElseIf(cCodGruTip=='14') //FORNECEDORES
		cCbxSetor:='2'//COMPRAS
	EndIf

Return nRetPos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  03/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotHisPro.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnHisPro()

	Local nPosIdeEta:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})
	/*Local aListaGru:={}	

	AADD(aListaGru, "000000")*/

	If(oMark:nat>0)

		//If(U_339CsCoo(cIptCdPro) .or. U_339RcApr(U_339RcUsu(RetCodUsr())) .or. (U_fGrupUsu(RetCodUsr(),aListaGru)).or. (lUsAcTotal))
		
		If(U_339CEZ19(cIptCdPro,oMark:aCols[oMark:nAt][nPosIdeEta],1))
				U_339HtZ19(,cIptCdPro,1)
		Else
				Aviso("Hist๓rico de Projeto","Este projeto nใo possui nenhum registro de hist๓rico.",{"Ok"})
		EndIf
		/*Else
			Alert("O recurso do seu usuแrio nใo ้ o coordenador deste projeto e nem aprovador de processos para poder ver o hist๓rico completo do projeto.")		
	EndIf*/
	
Else
		Aviso("Hist๓rico de Projeto","Por favor, selecione uma linha para abrir o hist๓rico de projeto desejado.",{"Ok"})
EndIf
			
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotProdut.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnProdut
	fTlProduto(cIptCdPro)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo por criar a tela de produtos do projeto.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlProduto(cCodProj)

	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local cNomeTela:=""
	Local lDesabilit:=.F.

	Private oDlgProdut
	Private lConfirma:=.F.
	Private oMarkProdu

	If(nOpcao=2 .or. nOpcao=5)
		lDesabilit:=.T.
	EndIf

	cNomeTela:="Produtos do Projeto: "+cCodProj

	oMainWnd:ReadClientCoords()
	oDlgProdut := MsDialog():New(1,1,300,600,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgProdut:lMaximized := .F.
	//oDlgProdut:lEscClose:= .T.
	
	oPnlProdut := TPanel():New(nil,nil,,oDlgProdut,,.T.,.F.,,,1,1,,)
	oPnlProdut:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlgProdut,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrProdu()
	aCols:= fgetDadZ20(cCodProj,1)

	If(lDesabilit)
		oMarkProdu :=MsNewGetDados():New(100,100,100,100,/*GD_INSERT+GD_UPDATE+GD_DELETE*/,"AllwaysTrue","AllwaysTrue",,/*{'Z20_PRODUT'}*/,,,,,,oPnlProdut,aHeader,aCols,)
	Else
		oMarkProdu :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z20_PRODUT'},,,,,,oPnlProdut,aHeader,aCols,)
		oMarkProdu:oBrowse:blDblClick := {|| fDbClkProd() }
	EndIf

	oBotMarDes:= TButton():New(001,75,"&Marca/Desmarca",oPnlRodape,{|| fbtnMarDes()},55,16,,,,.T.)
	oBotExcSel:= TButton():New(001,132,"&Excluir Registros",oPnlRodape,{|| fbtnExcSel()},55,16,,,,.T.)
	oBotImpExc:= TButton():New(001,189,"&Imp. Excel",oPnlRodape,{|| fbtnImpExc(cCodProj)},55,16,,,,.T.)
	oBotGravar:= TButton():New(001,246,"&Gravar",oPnlRodape,{|| fbtnGravar(cCodProj)},55,16,,,,.T.)

	If(lDesabilit)
		oBotMarDes:Disable()
		oBotExcSel:Disable()
		oBotImpExc:Disable()
		oBotGravar:Disable()
	EndIf


	oMarkProdu:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	ACTIVATE DIALOG oDlgProdut CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  01/07/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotExcSel.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnExcSel()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkProdu:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While (i<=Len(oMarkProdu:aCols))

		If(oMarkProdu:aCols[i][nPosFLAG]="LBOK")

			If(oMarkProdu:aCols[i][5]=.F.)
				oMarkProdu:aCols[i][5]:=.T.
			ElseIf(oMarkProdu:aCols[i][5]=.T.)
				oMarkProdu:aCols[i][5]:=.F.
			EndIf
		EndIf
		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  01/07/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMarDes()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkProdu:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkProdu:aCols)

		If(oMarkProdu:aCols[i][nPosFLAG]="LBOK")
			oMarkProdu:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkProdu:aCols[i][nPosFLAG]="LBNO")
			oMarkProdu:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotGravar.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGravar(cCodProj)

	Local i:=1
	Local lOk:=.F.
	Local nPosProdut:=gdFieldPos("Z20_PRODUT" ,oMarkProdu:aHeader)

	While i<=len(oMarkProdu:aCols) .and. (lOk=.F.)

		If(oMarkProdu:aCols[i][5]==.F.)

			If(Empty(AllTrim(oMarkProdu:aCols[i][nPosProdut])))
				Alert("Por favor, verifique a linha "+cValToChar(i)+", pois o c๓digo do produto nใo pode zer vazio.")
				lOk:=.T.
			ElseIf (!Empty(AllTrim(oMarkProdu:aCols[i][nPosProdut])) .and.!fConProdut(oMarkProdu:aCols[i][nPosProdut]))
				Alert("Por favor, verifique o c๓digo do produto na linha "+cValToChar(i)+", pois o c๓digo nใo ้ vแlido.")
				lOk:=.T.
			ElseIf(fValGrdPrd())
				lOk:=.T.
			EndIf
		EndIf

		i+=1

	EndDo

	If(!lOk)
		fInsAltZ20(cCodProj)
		Aviso("Produtos - Inserir","Registros salvos com sucesso!",{"Ok"})
		fgetDadZ20(cCodProj,0)
		Close(oDlgProdut)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  01/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se os itens da grade 	  บฑฑ
ฑฑบDesc.     ณ oMarkProdu tem produtos nใo repetidos.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGrdPrd()

	Local i:=1
	Local j:=1
	Local lErro:=.F.
	Local nPosProdut:=gdFieldPos("Z20_PRODUT" ,oMarkProdu:aHeader)

	While i<=len(oMarkProdu:aCols) .and. (lErro=.F.)

		While j<=len(oMarkProdu:aCols) .and. (lErro=.F.)

			If (i<>j .and. (oMarkProdu:aCols[i][5]=.F. .and. oMarkProdu:aCols[j][5]=.F.))

				If(oMarkProdu:aCols[i][nPosProdut]==oMarkProdu:aCols[j][nPosProdut])
					Aviso("Produto","O produto "+AllTrim(oMarkProdu:aCols[i][nPosProdut])+" esta repetido na linha "+cValTochar(i)+" e "+cValToChar(j)+". Por favor, verifique. ",{"Ok"})
					lErro:=.T.
				EndIf

			EndIf

			j+=1

		EndDo

		i+=1
		j:=1

	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  30/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z20010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ20(cCodProj)

	Local i:=1
	Local cQueryUpd:=""
	Local nStatusDel:=0
	Local nPosRecno:=gdFieldPos("RECNOZ20" ,oMarkProdu:aHeader)
	Local nPosProdut:=gdFieldPos("Z20_PRODUT" ,oMarkProdu:aHeader)
	Local cUsuNome:=""

	cUsuNome:=UsrRetName(RetCodUsr())

	while (i<= Len(oMarkProdu:aCols))

		If(oMarkProdu:aCols[i][5]=.F.)

			If(Empty(oMarkProdu:aCols[i][nPosRecno]))

				Reclock("Z20" , .T.)

				Z20->Z20_CODPRO:=cCodProj
				Z20->Z20_PRODUT:=oMarkProdu:aCols[i][nPosProdut]
				Z20->Z20_DTCADA:=Date()
				Z20->Z20_HRCADA:=Time()
				Z20->Z20_NUSUCA:=cUsuNome
				Z20->Z20_DTALTE:=Date()
				Z20->Z20_HRALTE:=Time()
				Z20->Z20_NUSUAL:=cUsuNome
				Z20->Z20_FILIAL:= xFilial("Z17")

				Z20->(MSUnlock())

			ElseIf(!Empty(oMarkProdu:aCols[i][nPosRecno]))

				cQueryUpd+=" UPDATE "
				cQueryUpd+=" 	"+RetSqlName("Z20")+" "
				cQueryUpd+=" SET "
				cQueryUpd+=" 	Z20_PRODUT = '"+oMarkProdu:aCols[i][nPosProdut]+"', "
				cQueryUpd+=" 	Z20_DTALTE ='"+DTOS(Date())+"', "
				cQueryUpd+=" 	Z20_HRALTE='"+Time()+"', "
				cQueryUpd+=" 	Z20_NUSUAL='"+cUsuNome+"' "
				cQueryUpd+=" WHERE "
				cQueryUpd+=" 	R_E_C_N_O_ = '"+cValToChar(oMarkProdu:aCols[i][nPosRecno])+"' "
				cQueryUpd+=" 	AND "
				cQueryUpd+="	D_E_L_E_T_<>'*' "
				cQueryUpd+=" 	AND "
				cQueryUpd+=" 	Z20_FILIAL='"+xFilial("Z20")+"' "

				nStatusDel := TCSqlExec(cQueryUpd)

				if (nStatusDel < 0)
					FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
					//conout("TCSQLError() " + TCSQLError())
				endif

				cQueryUpd:=""
			EndIf
		Else
			If(!Empty(oMarkProdu:aCols[i][nPosRecno]))
				//Exclui item da base
				fExcZ20Rec(oMarkProdu:aCols[i][nPosRecno])
			EndIf
		EndIf

		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  30/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z20. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcZ20Rec(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z20")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z20_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z20_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z20_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z20_FILIAL='"+xFilial("Z20")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkProdu.                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkProd()

	Local nPosCdProd:=gdFieldPos("Z20_PRODUT" ,oMarkProdu:aHeader)

	If oMarkProdu:oBrowse:nColPos <> nPosCdProd
		fMarkProd()
	Else
		oMarkProdu:EditCell(nPosCdProd)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos produtos selecionados no componente     บฑฑ
ฑฑบDesc.     ณ oMarkProdu.									              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMarkProd()

	Local nPosFLAG	:= aScan(oMarkProdu:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If oMarkProdu:aCols[oMarkProdu:nAt][nPosFLAG] == "LBNO"
		oMarkProdu:aCols[oMarkProdu:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMarkProdu:aCols[oMarkProdu:nAt][nPosFLAG]:= "LBNO"
	EndIf

	oMarkProdu:oBrowse:Refresh()
	oDlgProdut:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por monta o Header da grade oMarkProdu.   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fHdrProdu()
	Local aHdr := {}

	//SX3->(DbSetOrder(2))

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	/*
	SX3->(dbSeek("Z20_PRODUT"))
	Aadd(aHdr,{"C๓d. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO, SX3->X3_DECIMAL,"U_VD338APd()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z20_PRODUT",4,"C๓d. Produto",,,,"U_VD338APd()")
	
	/*
	SX3->(dbSeek("B1_DESC"))
	Aadd(aHdr,{"Desc. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 100 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"B1_DESC",4,"Desc. Produto")

	Aadd(aHdr,{"Registro","RECNOZ20", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  30/06/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do produto na oMarkProdu.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338APd()

	Local nPosDsProd:=gdFieldPos("B1_DESC" ,oMarkProdu:aHeader)

	DBSelectArea("SB1")
	DbSetOrder(1)
	DBSeek(xFilial("SB1")+&(READVAR()))

	oMarkProdu:aCols[oMarkProdu:nat][nPosDsProd]:= SB1->B1_DESC

	oMarkProdu:oBrowse:Refresh()
	DBCloseArea("Z20")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por alimentar a grade oMarkProdu.		   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fgetDadZ20(cCodProj,nOpc)

	Local cQuery:=""
	Local aItens:={}

	cQuery+= " SELECT "
	cQuery+= " 		Z20.Z20_PRODUT, "
	cQuery+= " 		SB1.B1_DESC, "
	cQuery+= " 		Z20.R_E_C_N_O_ RECNOZ20 "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z20")+" Z20 "
	cQuery+= " 			INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
	cQuery+= " 				SB1.B1_COD = Z20.Z20_PRODUT AND SB1.B1_FILIAL='' "
	cQuery+= " WHERE "
	cQuery+= " 		Z20.Z20_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z20.Z20_FILIAL='"+xFilial("Z20")+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z20.D_E_L_E_T_<>'*' "
	cQuery+= " ORDER BY Z20.R_E_C_N_O_ "

	If Select("QRYZ20") <> 0
		QRYZ20->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ20"

	While QRYZ20->(!Eof())

		aadd(aItens,{"LBNO",QRYZ20->Z20_PRODUT,QRYZ20->B1_DESC,QRYZ20->RECNOZ20,.F.})

		QRYZ20->(Dbskip())

	End

	If nOpc<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkProdu:aCols:=aItens
			oMarkProdu:oBrowse:Refresh()
			//oMarkProdu:oBrowse:SetBlkBackColor({|| GETCLR(oMarkItem:aCols,oMarkItem:nAt)})
		EndIf
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotImpExc.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnImpExc(cCodProj)
	*****************************
	Local aSave:=GetArea()
	Local aSSB1:=SB1->(GetArea())
	Local aSDA1:=DA1->(GetArea())

	Aviso("Importa็ใo de Produtos - Excel","Ao criar a planilha coloque a primeira coluna como c๓digo do produto e com o cabe็alho chamado 'Produto'. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV .",{"Ok"})

	MsgRun("Aguarde, importando produtos para o projeto..",,{|| fImpExcel(cIptCdPro)} )

	RestArea(aSSB1)
	RestArea(aSDA1)
	RestArea(aSave)

	fgetDadZ20(cCodProj,0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo da tabela de pre็os CSV                  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpExcel(cCodProj)
	**************************
	Local aRecnos:={}
	Local lOK:=.T.
	Local i:=2
	//Local aErros:={}
	Local nItem

	aRecnos:=fLeArqu()
	aProds:={}
	If len(aRecnos)>0

		DA1->(DBSetOrder(1))

		SB1->(DBSetOrder(1))
		/// Valida็ใo dos dados importados

		while (i<=len(aRecnos).and.(lOK=.T.))

			//If !SB1->(DBSeek(xFilial("SB1")+PADR(aRecnos[i][1],15)))

			If (!fConProdut(aRecnos[i][1]))
				Alert("Por favor, verifique o c๓digo "+aRecnos[i][1]+" do produto da linha "+cValToChar(i)+", pois o c๓digo nใo ้ vแlido.")
				lOK:=.F.
			ElseIf(fExProdZ20(cCodProj,aRecnos[i][1]))
				Alert("Por favor, verifique o c๓digo "+aRecnos[i][1]+" do produto da linha "+cValToChar(i)+", este produto jแ existe neste projeto.")
				lOK:=.F.
			Else
				//nItem:=Ascan(aProds,aRecnos[i][1])
				nItem:=aScan(aProds, {|x| AllTrim(Upper(x)) == aRecnos[i][1]})
				//nItem:=U_PsqArray(aProds,1,aRecnos[i][1])
				If nItem<>0
					Alert("Verifique a linha "+cValToChar(i)+" do arquivo, a linha possui um c๓digo ("+aRecnos[i][1]+") de produto jแ informado anteriormente neste mesmo arquivo.")
					nItem:=0
					lOK:=.F.
				Endif
			Endif
			aadd(aProds,aRecnos[i][1])

			i+=1
		EndDo

		/*If !lOK
		lOK:=fListErros(aErros)
	Endif*/

	If (lOK)
			fInsereZ20(cCodProj,aProds)
			Aviso("Imp. Produtos Excel","Produtos importados com sucesso!",{"Ok"})
	Endif
Else
		Alert("Falha na leitura do arquivo CSV!")
		Return .F.
		
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que valida se produto do parametro existe na Z20 para ฑฑ
ฑฑบDesc.     ณo projeto informado.										   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExProdZ20(cCodProj,cProduto)

	Local cQryZ20:=""
	Local lRetorno:=.F.

	cQryZ20 += " SELECT "
	cQryZ20 += " 	R_E_C_N_O_ "
	cQryZ20 += " FROM "
	cQryZ20 += " 	"+RetSqlName("Z20")+" "
	cQryZ20 += " WHERE "
	cQryZ20 += " 	Z20_CODPRO='"+cCodProj+"' "
	cQryZ20 += " 	AND "
	cQryZ20 += " 	Z20_PRODUT='"+cProduto+"' "
	cQryZ20 += " 	AND "
	cQryZ20 += " 	D_E_L_E_T_<>'*' "
	cQryZ20 += " 	AND "
	cQryZ20 += " 	Z20_FILIAL='"+xFilial("Z20")+"' "

	If Select("QRYZ20") <> 0
		QRYZ20->(dbCloseArea())
	End

	cQryZ20 := ChangeQuery(cQryZ20)
	TCQUERY cQryZ20 NEW ALIAS "QRYZ20"

	lRetorno:=QRYZ20->(!Eof())

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere registros na tabela Z20010.                 		   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ20(cCodProj,aItens)

	Local i:=1
	Local cUsuNome:=""
	
	cUsuNome:=UsrRetName(RetCodUsr())

	while (i<= Len(aItens))

		Reclock("Z20" , .T.)

		Z20->Z20_CODPRO:=cCodProj
		Z20->Z20_PRODUT:=aItens[i]
		Z20->Z20_DTCADA:=Date()
		Z20->Z20_HRCADA:=Time()
		Z20->Z20_NUSUCA:=cUsuNome
		Z20->Z20_DTALTE:=Date()
		Z20->Z20_HRALTE:=Time()
		Z20->Z20_NUSUAL:=cUsuNome
		Z20->Z20_FILIAL:= xFilial("Z20")

		Z20->(MSUnlock())

		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo da tabela de pre็os CSV                  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLeArqu()
	*************************

	Local cMascara  := "*.csv"
	Local cTitulo   := "Escolha a planilha CSV"
	Local nMascpad  := 0
	Local cDirini   := "\"
	Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
	Local nOpcoes   := GETF_LOCALHARD
	Local lArvore   := .F. /*.T. = apresenta o แrvore do servidor || .F. = nใo apresenta*/
	Local aLinha
	Local aRecnos	:={}

	targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)

	nHandle:=FT_FUSE(targetDir)  //abrir

	If nHandle==-1
		Aviso("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Voltar"})
		Return aRecnos
	Endif

	FT_FGOTOP() //vai para o topo

	Procregua(FT_FLASTREC())  //quantos registros para ler

	While !FT_FEOF()
		IncProc()

		//Capturar dados
		cLinha := AllTrim(Upper(FT_FREADLN()))  //lendo a linha

		aLinha := StrTokArr(cLinha,";")

		aadd(aRecnos,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aRecnos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  10/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotHisEta.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnHisEtp()

	Local nPosIdeEta:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(oMark:nat>0)
		If(U_339CEZ19(cIptCdPro,oMark:aCols[oMark:nAt][nPosIdeEta],0))
			U_339HtZ19(oMark:aCols[oMark:nat][nPosIdeEta],,0)
		Else
			Aviso("Hist๓rico de Etapa","Este processo nใo possui nenhum registro de hist๓rico.",{"Ok"})
		EndIf
	Else
		Aviso("Hist๓rico de Etapa","Por favor, selecione uma linha para abrir o hist๓rico da etapa desejada.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338      บAutor  Willian Wamser    บ Data ณ  26/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de anexos.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338TlAne(cCodProj,cCodEtapa)

	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local cNomeTela:=""
	
	Private oDlgAnexo
	Private lConfirma:=.F.

	If(cCodEtapa<>"")
		cNomeTela:="Anexo da Etapa: "+cCodEtapa
	Else
		cNomeTela:="Anexo do Projeto: "+cCodProj
	EndIf

	oMainWnd:ReadClientCoords()
	oDlgAnexo := MsDialog():New(1,1,300,600,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAnexo:lMaximized := .F.
	//oDlgAnexo:lEscClose:=.T.

	oPnlAnexo := TPanel():New(nil,nil,,oDlgAnexo,,.T.,.F.,,,1,1,,)
	oPnlAnexo:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlgAnexo,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrAnexo()
	aCols:= fgetDadZ18(cCodProj,cCodEtapa,1)

	oMarkAnexo :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{}*/,,,,,,oPnlAnexo,aHeader,aCols,/*{||U_VD334ALT()}*/)
	oMarkAnexo:oBrowse:blDblClick := {|| fMark() }

	oBotMarDes:= TButton():New(001,02,"&Marca/Desmarca",oPnlRodape,{|| fbtnMaDeAn()},55,16,,,,.T.)
	oBotDwd:= TButton():New(001,59,"&Baixar",oPnlRodape,{|| fbtnDwdAnx(cCodProj)},55,16,,,,.T.)
	oBotExc:= TButton():New(001,116,"&Excluir",oPnlRodape,{|| fbtnExcAnx(cCodProj,cCodEtapa)},55,16,,,,.T.)
	oBotInsert:= TButton():New(001,173,"&Inserir",oPnlRodape,{|| fBtnInsert(cCodProj,cCodEtapa)},55,16,,,,.T.)

	If(FunName()=="MATA010" .or. FunName()=="VED339" .or. FunName()=="VED337") //Verifica se a tela de produto ta aberta
		If(lReadOnly) //Variavel que ้ usada quando a rotina VED339 ้ filtrada por produto.
			oBotExc:Disable()
			oBotInsert:Disable()
		EndIf
	EndIf

	oMarkAnexo:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMarkAnexo:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

	ACTIVATE DIALOG oDlgAnexo CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  04/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes   ฑฑ
ฑฑบDesc.     ณreferente a tela de anexo.								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMaDeAn()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkAnexo:aCols)

		If(oMarkAnexo:aCols[i][nPosFLAG]="LBOK")
			oMarkAnexo:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkAnexo:aCols[i][nPosFLAG]="LBNO")
			oMarkAnexo:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotDwd	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnDwdAnx(cCodProj)

	Local cCamPadrao:="C:\smartclient\"
	Local cCamCompt:=cCamPadrao+"Downloads\anexoprojetos\"+cCodProj+"\"
	Local i:=1
	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local cPosAnexo	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "Z18_CAMANE"})

	If(fconAnxMrk())

		if(!ExistDir(cCamPadrao+"Downloads\",/*uParam2*/,.T.))
			MakeDir(cCamPadrao+"Downloads\",/*uParam2*/,.T.)
		EndIf

		if(!ExistDir(cCamPadrao+"Downloads\anexoprojetos\",/*uParam2*/,.T.))
			MakeDir(cCamPadrao+"Downloads\anexoprojetos\",/*uParam2*/,.T.)
		EndIf
		if(!ExistDir(cCamCompt,/*uParam2*/,.T.))
			MakeDir(cCamCompt,/*uParam2*/,.T.)
		EndIf

		While((i<=Len(oMarkAnexo:aCols)))
			If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
				CpyS2T( oMarkAnexo:aCols[i][cPosAnexo], cCamCompt )
			EndIf
			i+=1
		EndDo

		Aviso("Anexo - Baixar","Anexos baixados com sucesso! Os arquivos baixados estใo em: "+cCamCompt+".",{"Ok"})

		if(ExistDir(cCamCompt,/*uParam2*/,.T.))
			shellExecute("Open", "C:\Windows\explorer.exe", cCamCompt , "C:\", 1) // Abro o explorer com o caminho da pasta do projeto onde foi gravado os arquivos.
		EndIf

	Else
		Aviso("Anexo - Baixar","Por favor, marque pelo menos um anexo para poder baixar.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotExc	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnExcAnx(cCodProj,cCodEtapa)

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosRecno:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	Local i:=1

	If(fconAnxMrk())

		While((i<=Len(oMarkAnexo:aCols)))
			If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
				fExcluiZ18(,oMarkAnexo:aCols[i][nPosRecno])
			EndIf
			i+=1
		EndDo
		Aviso("Anexo - Exclusใo","Anexos excluํdos com sucesso!",{"Ok"})
		fgetDadZ18(cCodProj,cCodEtapa,0)

	Else
		Aviso("Anexo - Exclusใo","Por favor, marque pelo menos um anexo para poder excluir.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se tem anexo marcado no   บฑฑ
ฑฑบDesc.     ณ componente grade oMarkAnexo.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fconAnxMrk()

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While((i<=Len(oMarkAnexo:aCols).and.(lAchou=.F.) ))
		If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
			lAchou:=.T.
		EndIf
		i+=1
	EndDo


Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotInsert บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnInsert(cCodProj,cCodEtapa)

	Local cPastaDest:="/anexoProjetos/"
	Local cPastaRaiz:=cPastaDest+cCodProj+"/"
	Local aArquivos:={}
	Local cRetorno:=""
	Local i:=1

	Aviso("Anexo - Inserir","Por favor, ao inserir anexos remova os acentos e caracteres especiais.",{"Ok"})

	if(!ExistDir(cPastaDest,/*uParam2*/,.T.))
		MakeDir(cPastaDest,/*uParam2*/,.T.)
	EndIf
	if(!ExistDir(cPastaRaiz,/*uParam2*/,.T.))
		MakeDir(cPastaRaiz,/*uParam2*/,.T.)
	EndIf
	aArquivos:=U_SetFile(cPastaRaiz,"Todos Arquivos (*.*)|*.*")
	While (i<=len(aArquivos))

		cRetorno:=fNomeAnexo(aArquivos[i])
		If(!Empty(cRetorno))
			fInsereZ18(cPastaRaiz+cRetorno,cCodProj,cCodEtapa)

		EndIf
		i+=1

	EndDo

	fgetDadZ18(cCodProj,cCodEtapa,0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por extrair nome do anexo do caminho.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fNomeAnexo(cCaminho)
	Local cRetorno:=""

	cRetorno:=SUBSTR(cCaminho,RAT("\",cCaminho)+1,Len(cCaminho))

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkAnexo                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHdrAnexo()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	/*
	SX3->(dbSeek("Z18_CAMANE"))
	Aadd(aHdr,{"Caminho Anexo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z18_CAMANE",4,"Caminho Anexo")

	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos anexos selecionados.				      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMark()

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG] == "LBNO"
		oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG]:= "LBNO"
	EndIf

	oMarkAnexo:oBrowse:Refresh()
	oDlgAnexo:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  26/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z18010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ18(cCodPro,cCodEtapa,nOpcao)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" 	SELECT "
	cQuery+=" 		Z18_CAMANE, "
	cQuery+=" 		R_E_C_N_O_ RECNO "
	cQuery+="	FROM "
	cQuery+=" 		"+RetSqlName("Z18")+" "
	cQuery+=" 	WHERE "
	cQuery+=" 		Z18_CODPRO = '"+cCodPro+"' "

	If(!Empty(cCodEtapa) .AND. cCodEtapa<>"")
		cQuery+=" 		AND "
		//cQuery+=" 		Z18_ETAPA = '"+cCodEtapa+"' "
		cQuery+=" 		Z18_IDEETA = '"+cCodEtapa+"' "
	EndIf

	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z18_FILIAL='"+xFilial("Z18")+"' "

	If Select("QRYZ18") <> 0
		QRYZ18->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ18"

	While QRYZ18->(!Eof())

		aadd(aItens,{"LBNO",QRYZ18->Z18_CAMANE,QRYZ18->RECNO,.F.})

		QRYZ18->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMarkAnexo:aCols:=aItens
		oMarkAnexo:oBrowse:Refresh()

	Endif
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o anexo na tabela Z18010 vinculando com o projeto.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fInsereZ18(cPastaDest,cCodProj,cCodEtapa)

	DBSelectArea("Z18")

	Reclock("Z18" , .T.)

	Z18->Z18_CODPRO:=cCodProj
	Z18->Z18_CAMANE:=cPastaDest
	Z18->Z18_DTCADA:=Date()
	Z18->Z18_HRCADA:=Time()
	Z18->Z18_NUSUCA:=UsrRetName(RetCodUsr())
	Z18->Z18_DTALTE:=Date()
	Z18->Z18_HRALTE:=Time()
	Z18->Z18_NUSUAL:=UsrRetName(RetCodUsr())
	Z18->Z18_FILIAL:= xFilial("Z18")
	If(!Empty(cCodEtapa).and.(cCodEtapa<>""))
		//Z18->Z18_ETAPA:=cCodEtapa
		Z18->Z18_IDEETA:=cCodEtapa
	EndIf

	Z18->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  26/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotAnxEtp บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAnxEtp()

	Local nPosIdeEta	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(oMark:nat>0)
		U_338TlAne(cIptCdPro,oMark:aCols[oMark:nat][nPosIdeEta])
	Else
		Aviso("Anexo Etapa","Por favor, selecione uma linha para abrir os anexos da etapa.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  21/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptCoord        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngCoorde(cCodCoorde)

	DBSelectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+cCodCoorde)
	cIptDsCoor:= AE8->AE8_DESCRI
	DBCloseArea("AE8")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  22/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptClient       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngClient(cCodClient,cLoja)

	DBSelectArea("SA1")
	DbSetOrder(1)
	DBSeek(xFilial("SA1")+cCodClient+cLoja)
	cIptDsClie:= SA1->A1_NOME
	DBCloseArea("SA1")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  19/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo refresh da tela	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fRefresh()

	Local bOk			:= {|| fValGravar() }
	Local bCancel   	:= {|| fBtnCancel() }
	Local aButtons		:= {}

	Aadd( aButtons, {"Alt. Prev. Data", {|| fTlMotAlDt(1)}, "", "Alt. Prev. Data" , {|| .T.}} )

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  22/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo do botใo Cancelar			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnCancel()

	Private nLoop:=0

	If(nOpcao<>7)
		If(nOpcao=3)
			RollBackSx8()
		EndIf
		oDlg:End()
	Else
		If(Aviso("Projeto - C๓pia","Cancelando a c๓pia a exclusใo do registro serแ efetuada, deseja realmente excluir o projeto copiado "+cIptCdPro+"?",{"Sim","Nao"})=1)
			fExcluiZ15(nRecnoZ15)
			Aviso("Projeto - C๓pia","Projeto copiado excluํdo com sucesso!",{"Ok"})
			Close(oDlg)
		EndIf
	EndIf

	nLoop:=0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  20/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	/*
	SX3->(dbSeek("Z17_SEQUEN"))
	Aadd(aHdr,{"Seq." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_SEQUEN",4,"Seq.")

	/*
	SX3->(dbSeek("Z17_ETAPA"))
	Aadd(aHdr,{"C๓d. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD338AEp()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_ETAPA",4,"C๓d. Etapa",,,,"U_VD338AEp()")
	
	/*
	SX3->(dbSeek("Z16_DESCRI"))
	Aadd(aHdr,{"Desc. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z16_DESCRI",4,"Desc. Etapa")

	/*
	SX3->(dbSeek("Z17_RECURS"))
	Aadd(aHdr,{"Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD338ARc()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_RECURS",4,"Recurso",,,,"U_VD338ARc()")
	
	/*
	SX3->(dbSeek("AE8_DESCRI"))
	Aadd(aHdr,{"Nome Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Nome Recurso")

	/*
	SX3->(dbSeek("Z17_COSUPR"))
	Aadd(aHdr,{"Sub. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD338ASp()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_COSUPR",4,"Sub. Projeto",,,,"U_VD338ASp()")
	
	//SX3->(dbSeek("Z15_DESCRI"))
	//Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 50 /*SX3->X3_TAMANHO*/, SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
	U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto",,,,,.F.)

	/*
	SX3->(dbSeek("Z17_DIAUTE"))
	Aadd(aHdr,{"Dias ฺteis Ent." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_VD338ADu()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
	*/
	U_SX3RETRG(aHdr,"Z17_DIAUTE",4,"Dias ฺteis Ent.",,,,"U_VD338ADu()")
	
	/*
	SX3->(dbSeek("Z17_DTPREN"))
	Aadd(aHdr,{"Prev. Entrega" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO   , SX3->X3_DECIMAL,"U_VD338ADp()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
	*/
	U_SX3RETRG(aHdr,"Z17_DTPREN",4,"Prev. Entrega",,,,"U_VD338ADp()")

	/*
	SX3->(dbSeek("Z17_DEPAPR"))
	Aadd(aHdr,{"Dep. Aprova็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"" ,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
	*/
	U_SX3RETRG(aHdr,"Z17_DEPAPR",4,"Dep. Aprova็ใo")

	/*
	SX3->(dbSeek("Z17_SEGSEQ"))
	Aadd(aHdr,{"Segue Sequ๊ncia" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"" ,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
	*/
	U_SX3RETRG(aHdr,"Z17_SEGSEQ",4,"Segue Sequ๊ncia")

	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	/*
	SX3->(dbSeek("Z17_IDENTI"))
	Aadd(aHdr,{"Identificador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_IDENTI",4,"Identificador")
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  21/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo da etapa na oMark.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338AEp()

	Local nPosDsEtp:=gdFieldPos("Z16_DESCRI" ,oMark:aHeader)
	Local nPosCgRec:=gdFieldPos("Z17_RECURS" ,oMark:aHeader)
	Local nPosDsRec:=gdFieldPos("AE8_DESCRI" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosDepApr:=gdFieldPos("Z17_DEPAPR" ,oMark:aHeader)
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local cCodRecurs:=""
	Local nDiaPreEnt:=0
	Local cIdEtapa:=Space(8)

	DBSelectArea("Z16")
	DbSetOrder(1)
	DBSeek(xFilial("Z16")+&(READVAR()))
	nDiaPreEnt:=Z16->Z16_DIAEST
	oMark:aCols[oMark:nat][nPosDsEtp]:= Z16->Z16_DESCRI
	oMark:aCols[oMark:nat][nPosCgRec]:= Z16->Z16_RECURS
	oMark:aCols[oMark:nat][nPosDUteEn]:= cValToChar(nDiaPreEnt)+Space((TAMSX3("Z17_DIAUTE")[1])-Len(cValToChar(nDiaPreEnt)))

	If(oMark:aCols[oMark:nat][nPosSegSeq]=='1' .and. val(oMark:aCols[oMark:nat][nPosSequen])>1)
		oMark:aCols[oMark:nat][nPosDtPrEn]:= U_ClDtUtil(oMark:aCols[fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])][nPosDtPrEn],nDiaPreEnt)
	Else
		oMark:aCols[oMark:nat][nPosDtPrEn]:= U_ClDtUtil(dIptDtPrv,nDiaPreEnt)
	EndIf

	If((!Empty(Z16->Z16_SEQUEN)).and.(Z16->Z16_SEQUEN<>""))
		oMark:aCols[oMark:nat][nPosSequen]:= Z16->Z16_SEQUEN
	EndIf

	cCodRecurs:= Z16->Z16_RECURS
	oMark:oBrowse:Refresh()
	DBCloseArea("Z16")

	DBSelectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+cCodRecurs)
	oMark:aCols[oMark:nat][nPosDsRec]:=AE8->AE8_DESCRI
	oMark:oBrowse:Refresh()
	DBCloseArea("AE8")

	If(Empty(oMark:aCols[oMark:nat][nPosIdeEta]).or.(oMark:aCols[oMark:nat][nPosIdeEta]=""))
		cIdEtapa:= U_grIDZ17()
		 //cValToChar(GetSxeNum("Z17","Z17_IDENTI"))
		 //cIptCdPro+cValToChar(oMark:nat)

		//CONFIRMSX8(.T.)
		oMark:aCols[oMark:nat][nPosIdeEta]:=cIdEtapa
	EndIf

	oMark:aCols[oMark:nat][nPosDepApr]:= "0"
	oMark:aCols[oMark:nat][nPosSegSeq]:= "1"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  01/11/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que obt้m o pr๓ximo numero a ser utilizado como 	  บฑฑ
ฑฑบDesc.     ณ identificador para o registro da Z17 e retorna.		 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function grIDZ17()

	Local cQuery:=""
	Local cId:=""
	Local lAchou:=.F.
	
	cId:=GetSxeNum("Z17","Z17_IDENTI")
	ConfirmSx8()

	While(lAchou=.F.)
		
		cQuery:=""
		cQuery+=" SELECT "
		cQuery+="  Z47_IDENTI "
		cQuery+=" FROM "
		cQuery+="  "+RetSqlName("Z47")+" "
		cQuery+=" WHERE "
		cQuery+="  Z47_IDENTI='"+cId+"' "
		cQuery+="  AND "
		cQuery+="  Z47_FILIAL='"+xFilial("Z47")+"' "

		If Select("QRYZ47ID") <> 0
			QRYZ47ID->(dbCloseArea())
		End

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "QRYZ47ID"

		If QRYZ47ID->(!Eof())
			cId:=GetSxeNum("Z17","Z17_IDENTI")
			ConfirmSx8()
		Else
			lAchou=.T.
		EndIf

	EndDo

	U_InsZ47(cId)

Return cId

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  29/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o c๓digo de identifica็ใo da tabela Z17 na tabela    บฑฑ
ฑฑบDesc.     ณ Z47010 para hist๓rico e consulta.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function InsZ47(cIdenti)

	DBSelectArea("Z47")

	Reclock("Z47" , .T.)

	Z47->Z47_IDENTI:=cIdenti
	Z47->Z47_DTCADA:=Date()
	Z47->Z47_HRCADA:=Time()
	Z47->Z47_NUSUCA:=UsrRetName(RetCodUsr())
	Z47->Z47_DTALTE:=Date()
	Z47->Z47_HRALTE:=Time()
	Z47->Z47_NUSUAL:=UsrRetName(RetCodUsr())
	Z47->Z47_FILIAL:= xFilial("Z47")
	
	Z47->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  18/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna situa็ใo do processo repassado por	  บฑฑ
ฑฑบDesc.     ณ parโmetro da Z17.			 							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetProZ17(cCodProj,cIdeEtapa)

	Local nRetorno:=0

	DbSelectArea("Z17")
	DBSeek(xFilial("Z17")+cCodProj+cIdeEtapa)

	nRetorno:=Z17->Z17_STATUS

	DBCloseArea("Z17")

Return nRetorno

Static Function fnRegOMark()

	Local nRetorno:=0
	Local i:=1
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)

	While(i<=Len(oMark:aCols))
		
		If(oMark:aCols[i][14]=.F. .and. oMark:aCols[i][nPosSegSeq]=='1')
			nRetorno+=1
		EndIf

		i+=1
	EndDo

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  05/08/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo OnChange oMark no campo de dias uteis da entrega.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338ADu()

	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)

	Local lEditar:=.T.

	If(nOpcao=4)
		lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[oMark:nat][nPosIdeEta])<>3) //Se nใo for encerrado.
	EndIf

	If(lEditar)

		If(oMark:aCols[oMark:nat][nPosSegSeq]=='1' .and. val(oMark:aCols[oMark:nat][nPosSequen])>1 .and. fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])>0 )
			oMark:aCols[oMark:nat][nPosDtPrEn]:= U_ClDtUtil(oMark:aCols[fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])][nPosDtPrEn],Val(&(READVAR())))
		Else
			oMark:aCols[oMark:nat][nPosDtPrEn]:= U_ClDtUtil(dIptDtPrv,Val(&(READVAR())))
		EndIf

		fUpdDtPrev(oMark:nat,0)

	ElseIf(!lEditar)
		Aviso("Altera็ใo de projeto","Nใo ้ possํvel editar a data de previsใo de uma etapa jแ encerrada.",{"Ok"})
	EndIf

Return lEditar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  05/08/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo OnChange oMark no campo de data prevista de entrega.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338ADp()

	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local lEditar:=.T.
	//data de previsใo de entrega conforme a quantidade de dias da etapa.

	If(nOpcao=4)
		lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[oMark:nat][nPosIdeEta])<>3) //Se nใo for encerrado.
	EndIf

	If(lEditar)

		If(oMark:aCols[oMark:nat][nPosSegSeq]=='1' .and. val(oMark:aCols[oMark:nat][nPosSequen])>1 .and. fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])>0 /*(fnRegOMark()>1)*/) 

			If((DaySum(oMark:aCols[fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])][nPosDtPrEn],1))>(&(READVAR())))
				oMark:aCols[oMark:nat][nPosDUteEn]:="0"
			Else
				oMark:aCols[oMark:nat][nPosDUteEn]:= cValToChar(U_fDiaUtil(DaySum(oMark:aCols[fPesSeqMen(oMark:aCols,oMark:aCols[oMark:nat][nPosSequen])][nPosDtPrEn],1),&(READVAR())))
			EndIf
		Else

			If( (DaySum(dIptDtPrv,1))>(&(READVAR())) )
				oMark:aCols[oMark:nat][nPosDUteEn]:="0"
			Else
				oMark:aCols[oMark:nat][nPosDUteEn]:= cvalToChar(U_fDiaUtil(DaySum(dIptDtPrv,1),&(READVAR())))
			EndIf
		EndIf
		fUpdDtPrev(oMark:nat,1)
	ElseIf(!lEditar)
		Aviso("Altera็ใo de projeto","Nใo ้ possํvel editar a data de previsใo de uma etapa jแ encerrada.",{"Ok"})
	EndIf

Return lEditar

Static Function fRetSeqOrd(aCols)

	Local i:=1
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local aRetorno:={}

	While(i<=Len(aCols))
		If(Val(aCols[i][nPosSequen])<>0 .and. Val(aCols[i][nPosSequen])>0)
			aaDD(aRetorno,{Val(aCols[i][nPosSequen]),i})
		EndIf
		i+=1
	EndDo

	ASORT(aRetorno, , , { | x,y | x[1] < y[1] } )

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  05/08/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para atualizar as datas de previsใo posterior a linhaบฑฑ
ฑฑบDesc.     ณ repassada no parโmetro.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdDtPrev(nLinha,nOpc)

	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local aSequencia:=fRetSeqOrd(oMark:aCols)
	Local lParar:=.F.
	Local dDataLinha:=Date()
	Local i:=1
	Local lEditar:=.T.

	If(oMark:aCols[oMark:nat][nPosSegSeq]=='1' .and. Val(oMark:aCols[nLinha][nPosSequen])>0)
		nLinha:=fPesSeqMai(oMark:aCols,oMark:aCols[nLinha][nPosSequen])

		While(i<=Len(aSequencia).and. lParar=.F.)
			If(nLinha<>1)

				If(nLinha<>0)

					If(nOpc=1 .and. i=1) //SE FOR ALTERADO POR DATA USA O PRIMEIRO CALCULO PEGANDO VARIAVEL DE MEMORIA
						dDataLinha:=&(READVAR())
					Else
						dDataLinha:=oMark:aCols[fPesSeqMen(oMark:aCols,oMark:aCols[nLinha][nPosSequen])][nPosDtPrEn]
					EndIf

					If(nOpcao=4)
						lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[nLinha][nPosIdeEta])<>3) //Se nใo for encerrado.
					EndIf
					If(lEditar)
						oMark:aCols[nLinha][nPosDtPrEn]:= U_ClDtUtil(dDataLinha,VAL(oMark:aCols[nLinha][nPosDUteEn]))
					EndIf
				EndIf

			ElseIf(nLinha=1)

				If(nOpcao=4)
					lEditar:=(fRetProZ17(cIptCdPro,oMark:aCols[nLinha][nPosIdeEta])<>3) //Se nใo for encerrado.
				EndIf
				If(lEditar)
					oMark:aCols[nLinha][nPosDtPrEn]:= U_ClDtUtil(dIptDtPrv,VAL(oMark:aCols[nLinha][nPosDUteEn]))
				EndIf
			EndIf

			If(nLinha<>aSequencia[Len(aSequencia)][2] .AND.nLinha<>0)
				nLinha:=fPesSeqMai(oMark:aCols,oMark:aCols[nLinha][nPosSequen])

			Else

				lParar=.T.

			EndIf
			i+=1
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  11/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pequisar a sequencia maior perante aบฑฑ
ฑฑบDesc.     ณ sequencia repassada via parโmetro.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesSeqMai(aCols,cSequen)

	Local aArray:={}
	Local i:=1
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nSequen:=0
	Local lAchou:=.F.
	Local nLinha:=0

	While(i<=Len(aCols))
		If(Val(aCols[i][nPosSequen])<>0 .and. Val(aCols[i][nPosSequen])>0 .and. Val(aCols[i][nPosSegSeq])=1)
			aaDD(aArray,Val(aCols[i][nPosSequen]))
		EndIf
		i+=1
	EndDo

	aSort(aArray)

	i:=1

	While(i<=Len(aArray) .and. lAchou=.F.)

		If(aArray[i]>Val(cSequen))

			nSequen:=aArray[i]
			lAchou:=.T.

		EndIf

		i+=1

	EndDo

	i:=1
	lAchou:=.F.

	While(i<=Len(aCols) .and. lAchou=.F.)
		If(nSequen=Val(aCols[i][nPosSequen]).and. Val(aCols[i][nPosSegSeq])=1)
			nLinha:=i
			lAchou:=.T.
		EndIf
		i+=1
	EndDo

Return nLinha

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  02/07/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que calcula a data de previsใo do processo com a    บฑฑ
ฑฑบDesc.     ณ data de previsใo de inicio do projeto e dias estimados.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338CDtPr(dDtPrvIni,cCodEtapa)
	//fCalDtPrev

	Local nDiasEstim:=0
	Local dDtPreProc

	DbSelectArea("Z16")
	DBSetOrder(1)
	DBSeek(xFilial("Z16")+cCodEtapa)
	nDiasEstim:=Z16->Z16_DIAEST
	DbCloseArea("Z16")

	If(!Empty(dDtPrvIni))

		If(nDiasEstim>0)
			dDtPreProc:=DaySum(dDtPrvIni,nDiasEstim)
		Else
			dDtPreProc:=dDtPrvIni
		EndIf
	Else
		dDtPreProc:=""
	EndIf

Return dDtPreProc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  21/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do recurso na oMark.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338ARc()

	Local nPosDsRec:=gdFieldPos("AE8_DESCRI" ,oMark:aHeader)

	DBSelectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+&(READVAR()))
	oMark:aCols[oMark:nat][nPosDsRec]:= AE8->AE8_DESCRI
	oMark:oBrowse:Refresh()
	DBCloseArea("AE8")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  ณWillian Wamser    บ Data ณ  28/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do do sub projeto na oMark.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD338ASp()

	Local nPosDsSP:=gdFieldPos("Z15_DESCRI" ,oMark:aHeader)

	DBSelectArea("Z15")
	DbSetOrder(1)
	DBSeek(xFilial("Z15")+&(READVAR()))
	oMark:aCols[oMark:nat][nPosDsSP]:= Z15->Z15_DESCRI
	oMark:oBrowse:Refresh()
	DBCloseArea("Z15")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo pela valida็ใo dos dados da tela antes de salvar    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGravar()

	Local cCodProj:=cValToChar(U_338RtCdp(cValToChar(nRecnoZ15)))
	Local lAborta:=.F.

	Private nLoop:=0

	If(nOpcao <> 2)//se ta em visualizar nใo fa็o nada e fecho a tela
		If(nOpcao <> 5)
			If (Empty(AllTrim(cIptCdPro)) .or. (AllTrim(cIptCdPro)==""))
				Alert("Por favor, preencha o campo C๓d. Projeto.")
				oIptCdPro:SetFocus()
			ElseIf (Empty(AllTrim(cIptDesc)) .or. (AllTrim(cIptDesc)==""))
				Alert("Por favor, preencha o campo Desc. Projeto.")
				oIptDscPro:SetFocus()
			ElseIf (Empty(dIptDtIni))
				Alert("Por favor, preencha o campo Data Ini.")
				oIptDtIni:SetFocus()
			ElseIf (Empty(AllTrim(cCbxModel)))
				Alert("Por favor, preencha o campo Modelo.")
				oCbxModel:SetFocus()
			ElseIf (Empty(dIptDtPrv))
				Alert("Por favor, preencha o campo Previsใo de Inํcio.")
				oIptDtPrev:SetFocus()
			ElseIf (Empty(AllTrim(cCbxGruTip)))
				Alert("Por favor, preencha o campo Grupo Tipo.")
				oCbxGrutip:SetFocus()
			ElseIf (Empty(AllTrim(cCbxTipo))/*.and. cCbxGruTip<>'8'*/)
				Alert("Por favor, preencha o campo Tipo.")
				oCbxTipo:SetFocus()
			ElseIf (Empty(AllTrim(cCbxGruVen)) .and.(SubStr(cCbxModel,1,1)=="0") .and. (AllTrim(cCbxGruTip)=='10' .or. AllTrim(cCbxGruTip)=='11'))
				Alert("Por favor, preencha o campo Grupo Venda.")
				oCbxGruVen:SetFocus()
			ElseIf (Empty(AllTrim(cCbxMercad)) .and.(SubStr(cCbxModel,1,1)=="0") .and. (AllTrim(cCbxGruTip)=='10' .or. AllTrim(cCbxGruTip)=='11'))
				Alert("Por favor, preencha o campo Mercado.")
				oCbxMercado:SetFocus()
			ElseIf ((AllTrim(cCbxMercad)=='1') .and.(SubStr(cCbxModel,1,1)=="0") .and. (Empty(AllTrim(cIptClient)) .or. cIptClient==''))
				Alert("Por favor, preencha o campo Cliente.")
				oIptClient:SetFocus()
			ElseIf (Empty(AllTrim(cCbxOrigem)) .and.(SubStr(cCbxModel,1,1)=="0") .and. (AllTrim(cCbxGruTip)=='10' .or. AllTrim(cCbxGruTip)=='11'))
				Alert("Por favor, preencha o campo Origem.")
				oCbxOrigem:SetFocus()

			ElseIf (Empty(AllTrim(cCbxSetor)).OR. AllTrim(cCbxSetor)=='')
				Alert("Por favor, preencha o campo Setor.")
				oCbxSetor:SetFocus()
			ElseIf (!fExisteZ20(cIptCdPro).and.(SubStr(cCbxModel,1,1)=="0") .and.(AllTrim(cCbxGruTip)=='4' /*.or. AllTrim(cCbxGruTip)=='10'.or. AllTrim(cCbxGruTip)=='11'*/))
				Alert("Por favor, cadastre pelo menos um produto para este projeto atrav้s do botใo 'Produtos'.")
			ElseIf (fExisteZ20(cIptCdPro) .and.(SubStr(cCbxModel,1,1)=="1"))
				Alert("Quando o projeto ้ modelo nใo pode ter produto vinculado ao projeto. Por favor, exclua o produto atrav้s do botใo 'Produtos'.")
			/*ElseIf (!Empty(AllTrim(cIptProd)) .and.!fConProdut(cIptProd))
				Alert("Por favor, verifique o c๓digo do produto, pois o c๓digo nใo ้ vแlido.")
				oIptProd:SetFocus()*/
			/*ElseIf (Empty(cIptDemand))
				Alert("Por favor, preencha o campo Demanda.")
				oIptDemand:SetFocus()
			ElseIf (cIptDemand<=0)
				Alert("O campo demanda deve ter um valor maior que 0.Por favor, verifique.")
				oIptDemand:SetFocus()*/
			/*ElseIf (Empty(cIptPrcObj))
				Alert("Por favor, preencha o campo pre็o objetivo.")
				oIptPrcObj:SetFocus()
			ElseIf (cIptPrcObj<=0)
				Alert("O campo pre็o objetivo deve ter um valor maior que 0.Por favor, verifique.")
				oIptPrcObj:SetFocus()*/
			
			/*ElseIf (!Empty(AllTrim(cIptCoord)) .and.(SubStr(cCbxModel,1,1)=="1"))
				Alert("Por favor, quando o projeto ้ modelo nใo pode ter o campo coordenador preenchido.")
				oIptCoord:SetFocus()*/	
			ElseIf ((Empty(AllTrim(cIptCoord)) .or. (AllTrim(cIptCoord)=="")) /*.and.(SubStr(cCbxModel,1,1)=="0")*/)
				Alert("Por favor, preencha o campo Coordenador.")
				oIptCoord:SetFocus()
			ElseIf (!U_338CsRec(AllTrim(cIptCoord))/*.and.(SubStr(cCbxModel,1,1)=="0")*/)
				Alert("Por favor, verifique o c๓digo do coordenador, pois o c๓digo nใo ้ vแlido.")
				oIptCoord:SetFocus()	
			ElseIf (!Empty(AllTrim(cIptClient)) .and. !fConClient(cIptClient,cIptLoja))
				Alert("Por favor, verifique o c๓digo do cliente, pois o c๓digo nใo ้ vแlido.")
				oIptClient:SetFocus()
			ElseIf (fValGrade())
				//Fun็ใo fValGrade valida e da o aviso ao usuแrio.
			Else
				If(nOpcao=4)// SE FOR ALTERAวรO DE REGISTRO
					If(VlDtEntAlt(cCodProj))

						If(Aviso("Projeto","Foi identificado que a data de previsใo das etapas foram alteradas. Deseja prosseguir com a altera็ใo?",{"Sim","Nao"})=1)
							Aviso("Projeto","A seguir, informe o motivo da altera็ใo da data de previsใo de entrega da etapa.",{"Ok"})
							fTlMotAlDt(0)//Exige o motivo de altera็ใo de data de previsใo.
						Else
							lAborta:=.T.
						EndIf

					EndIf
				EndIf
				If(!lAborta)
					If(nOpcao = 3)
						MsgRun("Aguarde, gravando o registro..",,{||fInsere()})
						Aviso("Projeto - Inclusใo","Projeto salvo com sucesso!",{"Ok"})
						Close(oDlg)
					ElseIf(nOpcao = 4)
						MsgRun("Aguarde, gravando o registro..",,{||fAltera()})
						Aviso("Projeto - Edi็ใo","Projeto alterado com sucesso!",{"Ok"})
						Close(oDlg)
					ElseIf(nOpcao = 7)
						MsgRun("Aguarde, gravando o registro..",,{||fAltera()})
						Aviso("Projeto - C๓pia","Projeto salvo com sucesso!",{"Ok"})
						Close(oDlg)
					EndIf
				EndIf
			EndIf
		Else
			If(Aviso("Projeto - Exclusใo","Deseja realmente excluir o projeto "+cIptCdPro+"?",{"Sim","Nao"})=1)
				If(fvalSubPro(cCodProj)=.T.)
					If(Aviso("Projeto - Exclusใo","O projeto selecionado cont้m sub projetos nos processos, fazendo isso voc๊ tamb้m irแ excluํr os sub projetos, deseja continuar mesmo assim?",{"Sim","Nao"})=1)
						fExcluiZ15(nRecnoZ15)
						Aviso("Projeto - Exclusใo","Projeto excluํdo com sucesso!",{"Ok"})
						Close(oDlg)
					EndIf
				Else
					fExcluiZ15(nRecnoZ15)
					Aviso("Projeto - Exclusใo","Projeto excluํdo com sucesso!",{"Ok"})
					Close(oDlg)
				Endif
			EndIf
		EndIf
	
	Else
		Close(oDlg)
	EndIf

	nLoop:=0

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo verifica se alguma data de previsใo foi alterada.   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VlDtEntAlt(cProjeto)
	Local cQuery:=""
	Local i:=1
	Local nPosIdenti:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local lRetorno:=.F.

	While (i<=Len(oMark:aCols) .and. lRetorno=.F.)

		cQuery:=" SELECT "
		cQuery+=" 	Z17_DTPREN "
		cQuery+=" FROM "
		cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
		cQuery+=" WHERE "
		cQuery+=" 	D_E_L_E_T_<>'*' "
		cQuery+=" 	AND "
		cQuery+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "
		cQuery+=" 	AND "
		cQuery+=" 	Z17_CODPRO='"+cProjeto+"' "
		cQuery+=" 	AND "
		cQuery+=" 	Z17_IDENTI='"+oMark:aCols[i][nPosIdenti]+"' "
		cQuery+=" ORDER BY  "
		cQuery+=" 	CAST(Z17_SEQUEN AS INT) "

		If Select("QRYZ17DT2") <> 0
			QRYZ17DT2->(dbCloseArea())
		End

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "QRYZ17DT2"

		If(QRYZ17DT2->(!Eof()))
			lRetorno:=(oMark:aCols[i][nPosDtPrEn]<>STOD(QRYZ17DT2->Z17_DTPREN))
		EndIf

		i+=1

	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que cria tela para motivo de altera็ใo de data de   บฑฑ
ฑฑบDesc.     ณ previsใo de entrega.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlMotAlDt(nOpc)

	Private oDlgObs

	Private cMemObsDt:=""
	Private lCkxCoord:=.F.

	If(nOpc=0)
		oMainWnd:ReadClientCoords()
		oDlgMotDt := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Motivo altera็ใo de data de previsใo"),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	Else
		DbSelectArea('Z15')
		Z15->(DbGoTo(nRecnoZ15))
		cMemObsDt:=Z15->Z15_MTALDT
		oMainWnd:ReadClientCoords()
		oDlgMotDt := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Motivo altera็ใo de data de previsใo"),,,.F.,/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
		oDlgMotDt:lEscClose  := .F.
	EndIf

	oDlgMotDt:lMaximized := .F.
	oDlgMotDt:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgMotDt,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	oMemoObsDt := tMultiget():new(05,05,bSetGet(cMemObsDt),oPnlCab,292,92,,,,,,.T.,,,,,,(nOpc=1),,,,,,'Motivo',1)

	//Bot๕es
	If(nOpc=0)
		oBotGrMtDt   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fbtnGrMtDt() },55,16,,,,.T.)
	EndIf

	Activate msDialog oDlgMotDt Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento OnClick do componente oBotGrMtDt.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGrMtDt()
	If(Len(cMemObsDt)<=0)
		Aviso("Motivo altera็ใo de data de previsใo","Por favor, preencha o motivo da altera็ใo da data de previsใo da etapa.",{"Ok"})
	Else
		fGrvMotDt()
		Close(oDlgMotDt)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento OnClick do componente oBotGrMtDt.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGrvMotDt()

	DbSelectArea('Z15')

	Z15->(DbGoTo(nRecnoZ15))

	Reclock("Z15" , .F.)

	Z15->Z15_MTALDT:=Z15->Z15_MTALDT+Chr(13)+Chr(10)+cMemObsDt+" ("+UsrRetName(RetCodUsr())+" - "+DTOC(Date())+" | "+Time()+")"
	Z15->Z15_DTALTE:=Date()
	Z15->Z15_HRALTE:=Time()
	Z15->Z15_NUSUAL:=UsrRetName(RetCodUsr())
	Z15->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  01/07/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que valida se tem algum produto para o projeto 	   ฑฑ
ฑฑบDesc.     ณinformado no parโmetro.									   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExisteZ20(cCodProj)

	Local cQryZ20:=""
	Local lRetorno:=.F.

	cQryZ20 += " SELECT "
	cQryZ20 += " 	R_E_C_N_O_ "
	cQryZ20 += " FROM "
	cQryZ20 += " 	"+RetSqlName("Z20")+" "
	cQryZ20 += " WHERE "
	cQryZ20 += " 	Z20_CODPRO='"+cCodProj+"' "
	cQryZ20 += " 	AND "
	cQryZ20 += " 	D_E_L_E_T_<>'*' "
	cQryZ20 += " 	AND "
	cQryZ20 += " 	Z20_FILIAL='"+xFilial("Z20")+"' "

	If Select("QRYEXIZ20") <> 0
		QRYEXIZ20->(dbCloseArea())
	End

	cQryZ20 := ChangeQuery(cQryZ20)
	TCQUERY cQryZ20 NEW ALIAS "QRYEXIZ20"

	lRetorno:=QRYEXIZ20->(!Eof())

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo de produto realmente existe.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConProdut(cCodProdut)

	Local lRetorno:=.F.

	if(Len(AllTrim(cCodProdut))<15)
		cCodProdut:=cCodProdut+' '
	EndIf

	DBSelectArea("SB1")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("SB1")+cCodProdut)
	DBCloseArea("SB1")


Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo de cliente realmente existe.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConClient(cCodClient,cLoja)

	Local lRetorno:=.F.

	DBSelectArea("SA1")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("SA1")+cCodClient+cLoja)
	DBCloseArea("SA1")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do coordenador realmente existe. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338CsRec(cCodRecurs)

	Local lRetorno:=.F.

	DBSelectArea("AE8")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("AE8")+cCodRecurs)
	DBCloseArea("AE8")


Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do coordenador realmente existe. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConEtapa(cCodEtapa)

	Local lRetorno:=.F.

	DBSelectArea("Z16")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z16")+cCodEtapa)
	DBCloseArea("Z16")


Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do Sub Projeto realmente existe. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConSbProj(cCodSbProj)

	Local lRetorno:=.F.

	DBSelectArea("Z15")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z15")+cCodSbProj)
	DBCloseArea("Z15")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar grade oMark antes de gravar บฑฑ
ฑฑบ			 ณ os dados.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGrade()

	Local i:=1
	Local lErro:=.F.
	Local nPosEtapa:=gdFieldPos("Z17_ETAPA" ,oMark:aHeader)
	Local nPosRecur:=gdFieldPos("Z17_RECURS" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSbProj:=gdFieldPos("Z17_COSUPR" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosDepApr:=gdFieldPos("Z17_DEPAPR" ,oMark:aHeader)

	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)

	If (Len(oMark:aCols)=1 .and. ((oMark:aCols[i][nPosEtapa]="" .or. Empty(oMark:aCols[i][nPosEtapa])).and.(oMark:aCols[i][nPosRecur]="" .or. Empty(oMark:aCols[i][nPosRecur]))))
		//Se tem uma linha apenas e esta sem etapa e recurso nใo faz nada e retorna .F.
	Else
		while ((i<= Len(oMark:aCols)) .and. (lErro=.F.))

			If(oMark:aCols[i][14]=.F.)

				If (oMark:aCols[i][nPosSequen]="" .or. Empty(oMark:aCols[i][nPosSequen])) .and.(oMark:aCols[i][nPosSegSeq]=='1' /*.or. !Empty(oMark:aCols[i][nPosSegSeq])*/)
					lErro:=.T.
					Alert("Por favor, preencha a sequ๊ncia na linha "+cValToChar(i)+" da grade.")
				ElseIf (oMark:aCols[i][nPosSequen]<>"" .and. oMark:aCols[i][nPosSequen]<>" " .and.VAL(oMark:aCols[i][nPosSequen])=0)
					lErro:=.T.
					Alert("Por favor, a sequ๊ncia na linha "+cValToChar(i)+" da grade s๓ pode conter n๚meros.")

				ElseIf (Val(oMark:aCols[i][nPosSequen])<=0 .and. oMark:aCols[i][nPosSegSeq]=="1")
					lErro:=.T.
					Alert("Por favor, a sequ๊ncia na linha "+cValToChar(i)+" da grade nใo pode ser menor ou igual a zero.")

				ElseIf (fValSequen()) //verifico se tem itens com a mesma sequencia na grade
					lErro:=.T.
				ElseIf (oMark:aCols[i][nPosEtapa]="" .or. Empty(oMark:aCols[i][nPosEtapa]))
					lErro:=.T.
					Alert("Por favor, preencha a etapa na linha "+cValToChar(i)+" da grade.")
				ElseIf (!fConEtapa(oMark:aCols[i][nPosEtapa]))
					lErro:=.T.
					Alert("Por favor, verifique o c๓digo da etapa na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
				ElseIf (oMark:aCols[i][nPosRecur]="" .or. Empty(oMark:aCols[i][nPosRecur]))
					lErro:=.T.
					Alert("Por favor, preencha o recurso na linha "+cValToChar(i)+" da grade.")
				ElseIf (!U_338CsRec(oMark:aCols[i][nPosRecur]))
					lErro:=.T.
					Alert("Por favor, verifique o c๓digo do recurso na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
				ElseIf (oMark:aCols[i][nPosSbProj]<>"" .and. !Empty(oMark:aCols[i][nPosSbProj]))

					If(!fConSbProj(oMark:aCols[i][nPosSbProj]))
						lErro:=.T.
						Alert("Por favor, verifique o c๓digo do sub projeto na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
					EndIf
					If((oMark:aCols[i][nPosSbProj]==cIptCdPro) .and. (lErro=.F.))
						lErro:=.T.
						Alert("Por favor, verifique o c๓digo do sub projeto na linha "+cValToChar(i)+" da grade, ele ้ o mesmo c๓digo do projeto que esta sendo cadastrado/alterado.")
					EndIf

				ElseIf (val(oMark:aCols[i][nPosDUteEn])=NIL)
					lErro:=.T.
					Alert("Por favor, preencha o campo dias ๚teis ent. na linha "+cValToChar(i)+" da grade.")

				ElseIf (Val(oMark:aCols[i][nPosDUteEn])<0)
					lErro:=.T.
					Alert("Por favor, o campo dias ๚teis ent. na linha "+cValToChar(i)+" da grade nใo pode ter valor menor que zero.")
				ElseIf(fvaliDtEnt()) //valida a data de entrega de todas as etapas do projeto
					lErro:=.T.
				ElseIf (Empty(oMark:aCols[i][nPosDtPrEn]))
					lErro:=.T.
					Alert("Por favor, preencha o campo data de previsใo de entrega na linha "+cValToChar(i)+" da grade.")

				ElseIf (oMark:aCols[i][nPosDepApr]=="" .or. Empty(oMark:aCols[i][nPosDepApr]))
					lErro:=.T.
					Alert("Por favor, preencha o campo depende de aprova็ใo na linha "+cValToChar(i)+" da grade.")

				ElseIf(oMark:aCols[i][nPosDepApr]=='1' .and. (!fRecAprPro(oMark:aCols[i][nPosRecur])))
					lErro:=.T.
					Alert("Por favor, verifique o c๓digo do recurso na linha "+cValToChar(i)+" da grade, ele nใo possui permissใo para aprovar processos.")
				ElseIf (oMark:aCols[i][nPosSegSeq]=="" .or. Empty(oMark:aCols[i][nPosSegSeq]))
					lErro:=.T.
					Alert("Por favor, preencha o campo segue sequ๊ncia na linha "+cValToChar(i)+" da grade.")
				EndIf
			EndIf

			i+=1

		EndDo
	EndIf
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  05/08/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar a data de previsใo de  	  บฑฑ
ฑฑบDesc.     ณ entrega de cada etapa do projeto.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fvaliDtEnt()
	Local lErro:=.F.
	Local i:=1
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local aArray:={}
	
	If(Z17->Z17_DTCADA>stod("20210820")) //Colocado para nใo precisar corrigir os projetos passados.

		While(i<=Len(oMark:aCols))
			If(Val(oMark:aCols[i][nPosSequen])<>0 .and. Val(oMark:aCols[i][nPosSequen])>0 .and. Val(oMark:aCols[i][nPosSegSeq])=1)
				aaDD(aArray,{Val(oMark:aCols[i][nPosSequen]),oMark:aCols[i][nPosDtPrEn],i})
			EndIf
			i+=1
		EndDo

		ASORT(aArray, , , { | x,y | x[1] < y[1] } )
		i:=1

		While(i<=Len(aArray) .and. lErro=.F.)

			If(i<Len(aArray))

				If(aArray[i][2]>aArray[i+1][2])
					Alert("Por favor, verifique a data de previsใo de entrega na linha "+cValToChar(aArray[i][3])+" da grade, a data nใo pode ser maior do que a data de entrega da pr๓xima etapa.")
					lErro:=.T.
				EndIf

			EndIf
			i+=1
		EndDo

		i:=1

		While(i<=Len(oMark:aCols) .and. lErro=.F.)
			If((DataValida(oMark:aCols[i][nPosDtPrEn],.T.)<>oMark:aCols[i][nPosDtPrEn]) .and. lErro=.F.)
				Alert("Por favor, verifique a data de previsใo de entrega na linha "+cValToChar(i)+" da grade, a data deve ser um dial ๚til.")
				lErro:=.T.
			EndIf

			i+=1

		EndDo
	
	EndIf

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  10/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar a recursividade do sub 	  บฑฑ
ฑฑบDesc.     ณ projetos vinculados uns aos outros.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fConsulRec(cCodProj)

	Local cQuery:=""
	Local aRetorno:={}
	
	cQuery+=" SELECT "
 	cQuery+=" 	Z17_CODPRO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
	cQuery+=" WHERE "
	cQuery+=" 	Z17_COSUPR='"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_FILIAL='' "

	If Select(QRYZ17REC) <> 0
		QRYZ17REC->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ17REC"

	While QRYZ17REC->(!Eof())
	
		AAdd(aRetorno,QRYZ17REC->Z17_CODPRO)
		
		QRYZ17REC->(Dbskip())

	EndDo
Return aRetorno*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  01/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar se o recurso da grade	oMark บฑฑ
ฑฑบDesc.     ณ pode aprovar um processo.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRecAprPro(cRecurso)

	Local lRetorno:=.F.

	DbselectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+cRecurso)
	lRetorno:=(AE8->AE8_APRPRO=="1")
	DbCloseArea("AE8")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar a sequencia da grade entre  บฑฑ
ฑฑบDesc.     ณ os itens.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValSequen()

	Local i:=1
	Local j:=1
	Local lAchou:=.F.
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)

	while ((i<=len(oMark:aCols)) .and. (lAchou=.F.))
		If(oMark:aCols[i][14]=.F. .and. oMark:aCols[i][nPosSegSeq]=='1') //Se nใo for excluido e se seguir sequencia
			while ((j<=len(oMark:aCols)) .and. (lAchou=.F.))
				If(oMark:aCols[j][14]=.F. .and. oMark:aCols[j][nPosSegSeq]=='1')//Se nใo for excluido e se seguir sequencia
					If (i<>j)
						If(Val(AllTrim(oMark:aCols[i][nPosSequen]))=Val(AllTrim(oMark:aCols[j][nPosSequen])))
							Alert("Por favor, verifique a sequ๊ncia da linha "+cValToChar(i)+" e da linha "+cValToChar(j)+" da grade, as duas sใo iguais.")
							lAchou:=.T.
						EndIf
					EndIf
				EndIf

				j+=1
			Enddo
		EndIf
		j:=1
		i+=1
	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z15010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsere()

	If(Reclock("Z15" , .T.))

		Z15->Z15_CODPRO:=cIptCdPro
		Z15->Z15_DESCRI:=cIptDesc
		Z15->Z15_DTINI:=dIptDtIni
		Z15->Z15_COORDE:=cIptCoord
		Z15->Z15_MODELO:=cCbxModel
		Z15->Z15_TIPO:=cCbxTipo
		Z15->Z15_GRPTIP:=cCbxGruTip
		Z15->Z15_OBSERV:=cMemObs
		Z15->Z15_DTCADA:=Date()
		Z15->Z15_HRCADA:=Time()
		Z15->Z15_NUSUCA:=UsrRetName(RetCodUsr())
		Z15->Z15_DTALTE:=Date()
		Z15->Z15_HRALTE:=Time()
		Z15->Z15_NUSUAL:=UsrRetName(RetCodUsr())
		Z15->Z15_FILIAL:= xFilial("Z15")
		Z15->Z15_DEMAND:= cIptDemand
		Z15->Z15_PRCOBJ:= cIptPrcObj
		Z15->Z15_CLIENT:=cIptClient
		Z15->Z15_DTPREV:=dIptDtPrv
		Z15->Z15_LOJACL:=cIptLoja
		Z15->Z15_STATUS:=0
		Z15->Z15_GRUVEN:=cCbxGruVen
		Z15->Z15_ORIGEM:=cCbxOrigem
		Z15->Z15_MERCAD:=cCbxMercad
		Z15->Z15_SETOR:=cCbxSetor

		Z15->(MSUnlock())
		ConfirmSx8()
		fInsAltZ17()
	Else
		RollbackSx8()
	EndIf

	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltera()

	DbSelectArea('Z15')
	Z15->(DbGoTo(nRecnoZ15))

	Reclock("Z15" , .F.)

	Z15->Z15_CODPRO:=cIptCdPro
	Z15->Z15_DESCRI:=cIptDesc
	Z15->Z15_DTINI:=dIptDtIni
	Z15->Z15_DEMAND:= cIptDemand
	Z15->Z15_PRCOBJ:= cIptPrcObj
	Z15->Z15_COORDE:=cIptCoord
	Z15->Z15_MODELO:=cCbxModel
	Z15->Z15_TIPO:=cCbxTipo
	Z15->Z15_GRPTIP:=cCbxGruTip
	Z15->Z15_CLIENT:=cIptClient
	Z15->Z15_DTPREV:=dIptDtPrv
	Z15->Z15_LOJACL:=cIptLoja
	Z15->Z15_OBSERV:=cMemObs
	Z15->Z15_GRUVEN:=cCbxGruVen
	Z15->Z15_ORIGEM:=cCbxOrigem
	Z15->Z15_MERCAD:=cCbxMercad
	Z15->Z15_SETOR:=cCbxSetor
	Z15->Z15_DTALTE:=Date()
	Z15->Z15_HRALTE:=Time()
	Z15->Z15_NUSUAL:=UsrRetName(RetCodUsr())

	//If(Z15->Z15_STATUS<>0)
			/*0 - Aberto
			  1 - Encerrado
			  2 - Cancelado*/
			
			//Z15->Z15_STATUS:=0

	//EndIf

	Z15->(MSUnlock())

	fInsAltZ17()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z17010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ17()

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0
	Local nPosRecno:=gdFieldPos("RECNO" ,oMark:aHeader)
	Local nPosEtapa:=gdFieldPos("Z17_ETAPA" ,oMark:aHeader)
	Local nPosRecur:=gdFieldPos("Z17_RECURS" ,oMark:aHeader)
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMark:aHeader)
	Local nPosSequen:=gdFieldPos("Z17_SEQUEN" ,oMark:aHeader)
	Local nPosCOSUPR:=gdFieldPos("Z17_COSUPR" ,oMark:aHeader)
	Local nPosSegSeq:=gdFieldPos("Z17_SEGSEQ" ,oMark:aHeader)
	Local nPosDepApr:=gdFieldPos("Z17_DEPAPR" ,oMark:aHeader)
	Local nPosDtPrEn:=gdFieldPos("Z17_DTPREN" ,oMark:aHeader)
	Local nPosDUteEn:=gdFieldPos("Z17_DIAUTE" ,oMark:aHeader)
	Local cUsuNome:=""

	cUsuNome:=UsrRetName(RetCodUsr())

	while (i<= Len(oMark:aCols))

		If(oMark:aCols[i][14]=.F.)

			If(Empty(oMark:aCols[i][nPosRecno]))

				Reclock("Z17" , .T.)

				Z17->Z17_SEQUEN:=Iif(Val(oMark:aCols[i][nPosSequen])=0,"",cValToChar(Val(oMark:aCols[i][nPosSequen])))
				Z17->Z17_IDENTI:=oMark:aCols[i][nPosIdeEta]//cValToChar(GetSxeNum("Z17","Z17_IDENTI"))
				Z17->Z17_CODPRO:=cIptCdPro
				Z17->Z17_ETAPA:=oMark:aCols[i][nPosEtapa]
				Z17->Z17_RECURS:=oMark:aCols[i][nPosRecur]
				Z17->Z17_COSUPR:=oMark:aCols[i][nPosCOSUPR]
				Z17->Z17_STATUS:=0
				Z17->Z17_DTCADA:=Date()
				Z17->Z17_HRCADA:=Time()
				Z17->Z17_NUSUCA:=cUsuNome
				Z17->Z17_DTALTE:=Date()
				Z17->Z17_HRALTE:=Time()
				Z17->Z17_NUSUAL:=cUsuNome
				Z17->Z17_FILIAL:= xFilial("Z17")
				Z17->Z17_SEGSEQ:=oMark:aCols[i][nPosSegSeq]
				Z17->Z17_DEPAPR:=oMark:aCols[i][nPosDepApr]
				Z17->Z17_DTPREN:=oMark:aCols[i][nPosDtPrEn]
				Z17->Z17_DIAUTE:=AllTrim(oMark:aCols[i][nPosDUteEn])

				Z17->(MSUnlock())

			ElseIf(!Empty(oMark:aCols[i][nPosRecno]))

				cqueryDel+=" UPDATE "
				cqueryDel+=" "+RetSqlName("Z17")+" "
				cqueryDel+=" SET "
				cqueryDel+=" Z17_SEQUEN = '"+Iif(Val(oMark:aCols[i][nPosSequen])=0,"",cValToChar(Val(oMark:aCols[i][nPosSequen])))+"', "
				cqueryDel+=" Z17_ETAPA = '"+oMark:aCols[i][nPosEtapa]+"', "
				cqueryDel+=" Z17_RECURS='"+oMark:aCols[i][nPosRecur]+"', "
				cqueryDel+=" Z17_COSUPR= '"+oMark:aCols[i][nPosCOSUPR]+"', "
				cqueryDel+=" Z17_SEGSEQ= '"+oMark:aCols[i][nPosSegSeq]+"', "
				cqueryDel+=" Z17_DEPAPR= '"+oMark:aCols[i][nPosDepApr]+"', "
				cqueryDel+=" Z17_DTPREN= '"+DTOS(oMark:aCols[i][nPosDtPrEn])+"', "

				cqueryDel+=" Z17_DIAUTE= '"+AllTrim(oMark:aCols[i][nPosDUteEn])+"', "

				cqueryDel+=" Z17_DTALTE ='"+DTOS(Date())+"', "
				cqueryDel+=" Z17_HRALTE='"+Time()+"', "
				cqueryDel+=" Z17_NUSUAL='"+cUsuNome+"' "
				cqueryDel+=" WHERE "
				cqueryDel+=" R_E_C_N_O_ = '"+cValToChar(oMark:aCols[i][nPosRecno])+"' "
				cqueryDel+=" AND "
				cqueryDel+=" D_E_L_E_T_<>'*' "
				cqueryDel+=" AND "
				cqueryDel+=" Z17_FILIAL='"+xFilial("Z17")+"' "

				nStatusDel := TCSqlExec(cqueryDel)

				if (nStatusDel < 0)
					FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
					//conout("TCSQLError() " + TCSQLError())
				endif

				cqueryDel:=""
			EndIf
		Else
			If(!Empty(oMark:aCols[i][nPosRecno]))
				//Exclui item da base
				fExcluiZ17(oMark:aCols[i][nPosRecno])
				fExcluiZ18(,,oMark:aCols[i][nPosIdeEta])
			EndIf
		EndIf

		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 e Z17010.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDados(nRecno)

	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z15_CODPRO, "
	cQuery+=" 	Z15_DESCRI, "
	cQuery+=" 	Z15_TIPO, "
	cQuery+=" 	ISNULL(CONVERT(VARCHAR(8000),CONVERT(VARBINARY(8000),Z15_OBSERV)),'') AS Z15_OBSERV, "
	cQuery+=" 	Z15_DTINI, "
	cQuery+=" 	Z15_COORDE, "
	cQuery+=" 	Z15_MODELO, "
	cQuery+=" 	Z15_DEMAND, "
	cQuery+=" 	Z15_PRCOBJ, "
	cQuery+=" 	Z15_CLIENT, "
	cQuery+=" 	Z15_LOJACL, "
	cQuery+=" 	Z15_DTPREV, "
	cQuery+=" 	Z15_STATUS, "
	cQuery+=" 	Z15_GRPTIP, "
	cQuery+=" 	Z15_GRUVEN, "
	cQuery+=" 	Z15_ORIGEM, "
	cQuery+=" 	Z15_MERCAD, "
	cQuery+=" 	Z15_SETOR "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" "
	cQuery+=" WHERE "
	cQuery+=" 	R_E_C_N_O_ = '"+cValToChar(nRecno)+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "


	If Select("QRYZ15") <> 0
		QRYZ15->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15"

	IF (QRYZ15->(!Eof()))

		cCbxStatus:= cValToChar(QRYZ15->Z15_STATUS)
		cIptCdPro:=QRYZ15->Z15_CODPRO
		cIptDesc:=QRYZ15->Z15_DESCRI
		dIptDtIni:=STOD(QRYZ15->Z15_DTINI)
		cIptCoord:=QRYZ15->Z15_COORDE
		cCbxModel:=QRYZ15->Z15_MODELO
		cCbxGruTip:=QRYZ15->Z15_GRPTIP
		cCbxTipo:=QRYZ15->Z15_TIPO
		cIptClient:=QRYZ15->Z15_CLIENT
		cIptLoja:=QRYZ15->Z15_LOJACL
		cMemObs:=AllTrim(QRYZ15->Z15_OBSERV)
		dIptDtPrv:=STOD(QRYZ15->Z15_DTPREV)
		If(QRYZ15->Z15_DEMAND>0)
			cIptDemand:=QRYZ15->Z15_DEMAND
		EndIf
		If(QRYZ15->Z15_PRCOBJ>0)
			cIptPrcObj:=QRYZ15->Z15_PRCOBJ
		EndIf
		cCbxGruVen:=QRYZ15->Z15_GRUVEN
		cCbxOrigem:=QRYZ15->Z15_ORIGEM
		cCbxMercad:=QRYZ15->Z15_MERCAD
		cCbxSetor:=QRYZ15->Z15_SETOR
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z17010.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ17(nCodPro)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z17.Z17_ETAPA, "
	cQuery+=" 	Z17.Z17_RECURS, "
	cQuery+=" 	Z17.R_E_C_N_O_ RECNO, "
	cQuery+="	Z16_DESCRI, "
	cQuery+="	AE8_DESCRI, "
	cQuery+="	Z17_IDENTI, "
	cQuery+=" 	Z17.Z17_COSUPR, "
	cQuery+=" 	Z15.Z15_DESCRI, "
	cQuery+=" 	Z17.Z17_SEGSEQ, "
	cQuery+=" 	Z17.Z17_DEPAPR, "
	cQuery+=" 	Z17_DTPREN, "
	cQuery+=" 	Z17_DIAUTE "

	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON "
	cQuery+=" 		Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	LEFT JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_COSUPR AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_CODPRO = '"+nCodPro+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" ORDER BY  CAST (Z17.Z17_SEQUEN AS INT) "


	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17"

	While QRYZ17->(!Eof())

		aadd(aItens,{QRYZ17->Z17_SEQUEN,QRYZ17->Z17_ETAPA,QRYZ17->Z16_DESCRI,QRYZ17->Z17_RECURS,QRYZ17->AE8_DESCRI,QRYZ17->Z17_COSUPR,QRYZ17->Z15_DESCRI,Z17_DIAUTE,STOD(QRYZ17->Z17_DTPREN),QRYZ17->Z17_DEPAPR,QRYZ17->Z17_SEGSEQ,QRYZ17->RECNO,QRYZ17->Z17_IDENTI,.F.})

		QRYZ17->(Dbskip())
	End

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  21/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z15. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ15(nRecno)

	Local cQryDel:=""
	Local cQryDel1:=""
	Local nStatusDel:=0
	Local cCodProAtu:=cValToChar(U_338RtCdp(cValToChar(nRecno)))
	Local cRecno:=""
	Local cCodSubPro:=""
	Local (cNomeQry):="QRYZ17"+cValToChar(nLoop)
	//Local lValidacao:=.F.

	nLoop+=1

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z15")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z15_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z15_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z15_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z15_FILIAL='"+xFilial("Z15")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	Else

		cQryDel1+=" SELECT "
		cQryDel1+="  Z17.R_E_C_N_O_ RECNO, "
		cQryDel1+="  Z17.Z17_COSUPR "
		cQryDel1+=" FROM "
		cQryDel1+=" 	"+RetSqlName("Z17")+" Z17 "
		cQryDel1+=" WHERE "
		cQryDel1+="  Z17.Z17_FILIAL='"+xFilial("Z15")+"' "
		cQryDel1+="  AND "
			/*cQryDel1+="  Z17.D_E_L_E_T_<>'*' "
			cQryDel1+="  AND "*/
			cQryDel1+="  Z17.Z17_CODPRO='"+cCodProAtu+"' "

		If Select((cNomeQry)) <> 0
				((cNomeQry))->(dbCloseArea())
		EndIf

			cQryDel1 := ChangeQuery(cQryDel1)
			TCQUERY cQryDel1 NEW ALIAS ((cNomeQry))

		While(((cNomeQry))->(!Eof()))
					
				cCodSubPro:=((cNomeQry))->Z17_COSUPR
				cRecno:=((cNomeQry))->RECNO

			If(!Empty(cCodSubPro) .AND. cCodSubPro<>"")
					
					fExcluiZ15(U_338RTREC(cCodSubPro))
					
			EndIf
					
				fExcluiZ17(cRecno)
				((cNomeQry))->(DBSkip())	
		EndDo

			fExcluiZ18(cCodProAtu)
			fExcluiZ19(cCodProAtu)
			fExcluiZ20(cCodProAtu)
		
	Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  28/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se o projeto cont้m algum sub projeto.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fvalSubPro(cCodProj)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z17.R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_FILIAL= '"+xFilial("Z17")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_CODPRO='"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_COSUPR<>'' "

	If Select("QRYZ17SPRO") <> 0
		QRYZ17SPRO->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS QRYZ17SPRO

	If(QRYZ17SPRO->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  28/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z19. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ19(cCodProj)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z19")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z19_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z19_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z19_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	Z19_CODPRO='"+cCodProj+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z19_FILIAL='"+xFilial("Z19")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  27/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar o projeto pelo c๓digo do  บฑฑ
ฑฑบDesc.     ณ RECNO e retornar o c๓digo do projeto.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338RtCdp(cRecno)

	Local cQuery:=""
	nRetorno:=0

	cQuery+=" SELECT "
	cQuery+=" 	Z15_CODPRO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" "
	cQuery+=" WHERE "
	cQuery+=" 	R_E_C_N_O_ = '"+cRecno+"' "
	//cQuery+=" 	AND "
	//cQuery+=" 	D_E_L_E_T_<>'*' " //deletado, tirar fora
	cQuery+=" 	AND "
	cQuery+="   Z15_FILIAL='"+xFilial("Z15")+"'


	If Select("QRYZ15CDP") <> 0
		QRYZ15CDP->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15CDP"

	IF (QRYZ15CDP->(!Eof()))

		nRetorno:=QRYZ15CDP->Z15_CODPRO

	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  21/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z15. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ17(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z17")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z17_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z17_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z17_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z18. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ18(cCodProj,nRecno,cCodIdeEta)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z18")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z18_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z18_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z18_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "

	If(!Empty(cCodIdeEta) .and. cCodIdeEta<>"")
		cQryDel+=" 	Z18_IDEETA='"+cCodIdeEta+"' "
	ElseIf(!Empty(nRecno))
		cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	Else
		cQryDel+=" 	Z18_CODPRO='"+cCodProj+"' "
	EndIf

	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z18_FILIAL='"+xFilial("Z18")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  30/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registros na Z20. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ20(cCodProj)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z20")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z20_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z20_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z20_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	Z20_CODPRO='"+cCodProj+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z20_FILIAL='"+xFilial("Z20")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED338", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  18/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar o projeto pelo c๓digo do  บฑฑ
ฑฑบDesc.     ณ projeto e retornar o Recno.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338RTREC(cCodProj)

	Local cQuery:=""
	nRetorno:=0

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" "
	cQuery+=" WHERE "
	cQuery+=" 	Z15_CODPRO = '"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "


	If Select("QRYZ15REC") <> 0
		QRYZ15REC->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15REC"

	IF (QRYZ15REC->(!Eof()))

		nRetorno:=QRYZ15REC->RECNO

	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  18/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por chamar a consulta personalizada.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Z15PZF3()

	//Esta fun็ใo ้ utilizada na consulta especifica no configurador chamada Z15PZF QUE ษ USADA NO CAMPO Z17_COSUPR.

	Local cTitulo		:= "Projetos"
	Local cQuery		:= "" 								//obrigatorio
	Local cAlias		:= "Z15"							//obrigatorio
	Local cCpoChave	:= "Z15_CODPRO" 					//obrigatorio
	Local cTitCampo	:= RetTitle(cCpoChave)			//obrigatorio
	Local cMascara	:= PesqPict(cAlias,cCpoChave)	//obrigatorio
	//Local nTamCpo		:= TamSx3(cCpoChave)[1]
	Local cRetCpo		:= "M->Z17_COSUPR"					//obrigatorio
	Local nColuna		:= 1
	//Local cCodigo		:= M->Z15_COSUPR		//pego o conteudo e levo para minha consulta padrใo
	Local lIncluir		:=.T.
	Local cFonte		:="VED338"
	Local aCamPesq 		:= {"1 - C๓d. Projeto","2 - Descri็ใo"}
	Private bRet 		:= .F.

	//Monto minha consulta, neste caso quero retornar apenas uma coluna, mas poderia inserir outros campos para compor outras colunas no grid, lembrando que nใo posso utilizar um alias para o nome do campo, deixar o nome real.
	//Posso fazer qualquer tipo de consulta, usando INNER, GROUPY BY, UNION's etc..., desde que mantenha o nome dos campos no SELECT.

	cQuery += " SELECT "
	cQuery += " 	Z15_CODPRO, "
	cQuery += " 	REPLACE(RTRIM(LTRIM(Z15_DESCRI)),'''','') Z15_DESCRI "
	cQuery += " FROM "
	cQuery += " 	"+RetSQLName("Z15")+" "
	cQuery += " WHERE "
	cQuery += " 	Z15_FILIAL='"+xFilial("Z15")+"' "
	cQuery += " 	AND "
	cQuery += " 	D_E_L_E_T_<>'*' "
	cQuery += "	 	AND "
	cQuery += " 	Z15_STATUS=0 "
	cQuery += " ORDER BY Z15_CODPRO "

	bRet := U_FiltroF3(cTitulo,cQuery,200,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
Return(bRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  18/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por chamar a consulta personalizada.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Z15PQI2()

	//Esta fun็ใo ้ utilizada na consulta especifica no configurador chamada Z15PZF QUE ษ USADA NO CAMPO Z17_COSUPR.

	Local cTitulo		:= "Projetos"
	Local cQuery		:= "" 								//obrigatorio
	Local cAlias		:= "Z15"							//obrigatorio
	Local cCpoChave		:= "Z15_CODPRO" 					//obrigatorio
	Local cTitCampo		:= RetTitle(cCpoChave)			//obrigatorio
	Local cMascara		:= PesqPict(cAlias,cCpoChave)	//obrigatorio
	//Local nTamCpo		:= TamSx3(cCpoChave)[1]
	Local cRetCpo		:= "M->QI2_CDPROJ"					//obrigatorio
	Local nColuna		:= 1
	//Local cCodigo		:= M->Z15_COSUPR		//pego o conteudo e levo para minha consulta padrใo
	Local lIncluir		:=.T.
	Local cFonte		:="VED338"
	Local aCamPesq 		:= {"1 - C๓d. Projeto","2 - Descri็ใo"}
	Private bRet 		:= .F.

	//Monto minha consulta, neste caso quero retornar apenas uma coluna, mas poderia inserir outros campos para compor outras colunas no grid, lembrando que nใo posso utilizar um alias para o nome do campo, deixar o nome real.
	//Posso fazer qualquer tipo de consulta, usando INNER, GROUPY BY, UNION's etc..., desde que mantenha o nome dos campos no SELECT.

	cQuery += " SELECT "
	cQuery += " 	Z15_CODPRO, "
	cQuery += " 	REPLACE(RTRIM(LTRIM(Z15_DESCRI)),'''','') Z15_DESCRI "
	cQuery += " FROM "
	cQuery += " 	"+RetSQLName("Z15")+" "
	cQuery += " WHERE "
	cQuery += " 	Z15_FILIAL='"+xFilial("Z15")+"' "
	cQuery += " 	AND "
	cQuery += " 	D_E_L_E_T_<>'*' "
	cQuery += "	 	AND "
	cQuery += " 	Z15_STATUS=0 "
	cQuery += "	 	AND "
	cQuery += " 	Z15_MODELO=0 "
	cQuery += " ORDER BY Z15_CODPRO "

	bRet := U_FiltroF3(cTitulo,cQuery,200,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
Return(bRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  13/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alimentar o componente oCbxGrutip.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fObtGruTip()

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+= " SELECT "
	cQuery+= " 	SX5.X5_CHAVE CHAVE, "
	cQuery+= " 	SX5.X5_DESCRI DESCRICAO"
	cQuery+= " FROM "
	cQuery+= " "+RetSQLName("SX5")+" SX5 "
	cQuery+= " WHERE "
	cQuery+= " 	SX5.X5_TABELA = 'ZP' "
	cQuery+= " 	AND "
	cQuery+= " 	SX5.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	SX5.X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery+= " ORDER BY CAST(SX5.X5_CHAVE AS INT)

	If Select("QRYSX5") <> 0
		QRYSX5->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSX5"

	While QRYSX5->(!Eof())
		AAdd(aRetorno,AllTrim(QRYSX5->CHAVE)+"="+QRYSX5->DESCRICAO)
		QRYSX5->(DBSkip())
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  03/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alimentar o componente oCbxGruVen.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fObtGruVen()

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+= " SELECT "
	cQuery+= " 	ZV_GRUPO, "
	cQuery+= " 	ZV_DESC "
	cQuery+= " FROM "
	cQuery+= " 	"+RetSQLName("SZV")+" "
	cQuery+= " WHERE "
	cQuery+= " 	D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	ZV_FILIAL='"+xFilial("SZV")+"' "
	cQuery+= " ORDER BY "
	cQuery+= " 	ZV_GRUPO "

	If Select("QRYSZV") <> 0
		QRYSZV->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSZV"

	While QRYSZV->(!Eof())

		AAdd(aRetorno,AllTrim(QRYSZV->ZV_GRUPO)+"="+AllTrim(QRYSZV->ZV_DESC))
		QRYSZV->(DBSkip())
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  13/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alimentar o campo Z21_CODIGO		  บฑฑ
ฑฑบDesc.     ณ no configurador.											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 338ObGrp()

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+= " SELECT "
	cQuery+= " 	SX5.X5_CHAVE CHAVE, "
	cQuery+= " 	SX5.X5_DESCRI  DESCRICAO"
	cQuery+= " FROM "
	cQuery+= " "+RetSQLName("SX5")+" SX5 "
	cQuery+= " WHERE "
	cQuery+= " 	SX5.X5_TABELA = 'ZP' "
	cQuery+= " 	AND "
	cQuery+= " 	SX5.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	SX5.X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery+= " ORDER BY CAST(SX5.X5_CHAVE AS INT)

	If Select("QRYSX5") <> 0
		QRYSX5->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSX5"

	While QRYSX5->(!Eof())

		cRetorno+=AllTrim(QRYSX5->CHAVE)+"="+AllTrim(QRYSX5->DESCRICAO)+";"
		QRYSX5->(DBSkip())
	EndDo

Return cRetorno
