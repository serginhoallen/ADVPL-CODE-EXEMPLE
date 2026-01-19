#include "protheus.ch"
#include "topconn.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED495 บ Autor ณ Willian Wamser        บ Data ณ  24/09/2024  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte criado para importar os produtos de uma planilha     บฑฑ
ฑฑบ          ณ CSV e gerando uma nova solicita็ใo de compra, conforme     บฑฑ
ฑฑบ          ณ os dados dos parโmetros e planilha.          			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED495()

	Local aCabecalho:={}

	Aviso("Importa็ใo de Produtos - Excel","Ao criar a planilha coloque a primeira coluna como c๓digo do produto e com o cabe็alho chamado 'Produto', a segunda coluna coloque a quantidade necessแria e com o cabe็alho chamado 'Qtde'. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV .",{"Ok"})

	MsgRun("Aguarde, criando a nova Solicita็ใo de Compra..",,{|| fImpExcel(aCabecalho)})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED495  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados que vieram da planilha.                         ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpExcel(aCabecalho)
	**************************
	Local aRecnos:={}
	Local lOK:=.T.
	Local i:=2
	Local nItem
	Local aRetorno:={}

	aRecnos:=fLeArqu()
	aProds:={}
	If len(aRecnos)>0

		DA1->(DBSetOrder(1))

		SB1->(DBSetOrder(1))
		
		while (i<=len(aRecnos).and.(lOK=.T.))

			If (!U_ConsProd(aRecnos[i][1]))
				Alert("Por favor, verifique o c๓digo "+aRecnos[i][1]+" de produto do item da linha "+cValToChar(i)+", o c๓digo nใo ้ vแlido.")
				lOK:=.F.
			Else
				nItem:=Ascan(aProds,aRecnos[i][1])
				If nItem<>0
					Alert("Verifique a linha "+cValToChar(i)+" do arquivo, a linha possui um c๓digo ("+aRecnos[i][1]+") de produto jแ informado anteriormente neste mesmo arquivo.")
					lOK:=.F.
				Endif
			Endif

			If(Len(aRecnos[i])=2)
				aadd(aProds,{aRecnos[i][1],Val(StrTran(aRecnos[i][2],",","."))})
			EndIf
			
			i+=1
		EndDo

		If (lOK)
				aRetorno:=U_IMATA110(aProds)
				If(aRetorno[1])
					Aviso("Importa็ใo de Produtos - Excel","Produtos importados com sucesso! Solicita็ใo de compra gerada ้ "+aRetorno[2]+".",{"Ok"})
					
					DbSelectArea("SC1")
					dbSetOrder(1)
					DbSeek(xFilial("SC1")+aRetorno[2])
			 
					MATA110("Solicita็ใo de Compra - Editar",,4)
				Else
					Aviso("Importa็ใo de Produtos - Excel","Opera็ใo abortada!",{"Ok"})
				EndIf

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
ฑฑบPrograma  VED495  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados da planilha e retorna.          ฑฑ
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

/*/{Protheus.doc} IMATA110
	(Fum็ใo criada para inserir registro na rotina MATA110 via EXECAUTO)
	@type  Static Function
	@author Willian Wamser
	@since 25/09/2024
	@version 1.0.0
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@see (https://tdn.totvs.com/pages/releaseview.action?pageId=318605213)
/*/

User Function IMATA110(aListaItem)

	Local aCabSC := {}
	Local aItensSC := {}
	Local aLinhaC1 := {}
	Local nX := 0
	Local cDoc := ""
	Local aProduto:={}

	Local lAuxInclui := .T.

	Private lMsHelpAuto := .T.
	PRIVATE lMsErroAuto := .F.

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//| Verificacao do ambiente para teste |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SC1")
	DbSelectArea("SB1")
	DbSetOrder(1)


	ConOut(OemToAnsi("Inicio: ")+Time())
	
	aCabSC := {}
	aItensSC := {}

	If lAuxInclui
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Verifica numero da SC |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cDoc := GetSXENum("SC1","C1_NUM")
		SC1->(dbSetOrder(1))
		While SC1->(dbSeek(xFilial("SC1")+cDoc))
			ConfirmSX8()
			cDoc := GetSXENum("SC1","C1_NUM")
		EndDo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Monta cabecalho |
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		aadd(aCabSC,{"C1_NUM" ,cDoc})
		aadd(aCabSC,{"C1_SOLICIT",UsrRetName(RetCodUsr())})
		aadd(aCabSC,{"C1_EMISSAO",dDataBase})

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Monta itens |
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		ConOut(OemToAnsi("Inclusao de SC com 2 itens"))
		For nX := 1 To Len(aListaItem)
			aProduto:={}
			aProduto:=U_ConsuSB1(aListaItem[nx][1])

			aLinhaC1 := {}
			aadd(aLinhaC1,{"C1_ITEM" ,StrZero(nx,len(SC1->C1_ITEM)),Nil})
			aadd(aLinhaC1,{"C1_PRODUTO",aListaItem[nx][1],Nil})
			aadd(aLinhaC1,{"C1_QUANT" ,aListaItem[nx][2] ,Nil})
			aadd(aLinhaC1,{"C1_CC" ,aProduto[1][9] ,Nil})
			aadd(aLinhaC1,{"C1_CONTA" ,aProduto[1][10] ,Nil})
			aadd(aItensSC,aLinhaC1)
		Next nX

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Teste de Inclusao - Execu็ใo Rotina Automแtica |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		MSExecAuto({|a,b,c| mata110(a,b,c)},aCabSC,aItensSC,3)
		If !lMsErroAuto
			ConOut(OemToAnsi("Incluido com sucesso! Solicita็ใo de Compra: ")+cDoc)
		Else
			ConOut(OemToAnsi("Erro na inclusao!")+cDoc)
			MostraErro()
		EndIf
	EndIf

	ConOut(OemToAnsi("Fim : ")+Time())
	
Return({!lMsErroAuto,cDoc})
