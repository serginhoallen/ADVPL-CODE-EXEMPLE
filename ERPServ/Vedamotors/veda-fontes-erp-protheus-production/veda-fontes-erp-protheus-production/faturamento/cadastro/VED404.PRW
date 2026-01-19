#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

User Function VED404()

	fbtnImpExc()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED404  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotImpExc.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnImpExc()
	*****************************
	Aviso("Importa็ใo de dados - Catแlogo","Ao criar a planilha coloque a primeira coluna com c๓digo do produto e com o cabe็alho chamado 'CODIGO', a segunda coluna com a descri็ใo do produto no site chamada 'SITE' e a terceira coluna com a descri็ใo extra e chamada 'EXTRA'. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV .",{"Ok"})

	MsgRun("Aguarde, importanto D.Site e D.Extra..",,{|| fImpExcel()} )

    //Aviso("Importa็ใo","Importa็ใo concluํda com sucesso!",{"Ok"})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED404  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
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
	Local nQtdReg:=0
	Local nItem

	aRecnos:=fLeArqu()
	aProds:={}
	If len(aRecnos)>0

		SB5->(DBSetOrder(1))

		SB1->(DBSetOrder(1))
		/// Valida็ใo dos dados importados

		while (i<=len(aRecnos).and.(lOK=.T.))

			//If !SB1->(DBSeek(xFilial("SB1")+PADR(aRecnos[i][1],15)))

			If (!fConProdut(aRecnos[i][1]))
				Alert("Por favor, verifique o c๓digo "+aRecnos[i][1]+" do produto da linha "+cValToChar(i)+", pois o c๓digo nใo ้ vแlido.")
				lOK:=.F.
			Else
				nItem:=Ascan(aProds,aRecnos[i][1])
				If nItem<>0
					Alert("Verifique a linha "+cValToChar(i)+" do arquivo, a linha possui um c๓digo ("+aRecnos[i][1]+") de produto jแ informado anteriormente neste mesmo arquivo.")
					lOK:=.F.
				Endif
			Endif
			
			If(Len(aRecnos[i])=3)
				aadd(aProds,{aRecnos[i][1],aRecnos[i][2],aRecnos[i][3]})
			Else
				aadd(aProds,{aRecnos[i][1],aRecnos[i][2]})
			EndIf

			i+=1
		EndDo
	
	If (lOK)
			nQtdReg:=fUpdateSB5(aProds)
			Aviso("Importa็ใo","Produtos importados com sucesso! "+AllTrim(STR(nQtdReg))+" foram afetados. ",{"Ok"})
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
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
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
ฑฑบPrograma  VED404  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     Update de registros na tabela SB5010.                 		   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdateSB5(aItens)

	Local i:=1
    Local cUpdate:=""
    Local nStatusDel:=0

	while (i<= Len(aItens))
		cUpdate:=""
        cUpdate+=" UPDATE "
        cUpdate+=" 	"+RetSqlName("SB5")+" "
        cUpdate+=" SET "
        
        If(Len(aItens[i])=3)
			cUpdate+=" 	B5_DSCSITE = CONVERT(VARBINARY(1024), '"+StrTran(aItens[i][2],"'","''")+"'), "
			cUpdate+=" 	B5_DSCEXTR = CONVERT(VARBINARY(1024), '"+StrTran(aItens[i][3],"'","''")+"') "
		ElseIf(Len(aItens[i])=2)
			cUpdate+=" 	B5_DSCSITE = CONVERT(VARBINARY(1024), '"+StrTran(aItens[i][2],"'","''")+"') "
		EndIf
        
		cUpdate+=" WHERE "
        cUpdate+=" 	D_E_L_E_T_<>'*' "
        cUpdate+=" 	AND "
        cUpdate+=" 	B5_FILIAL='"+xFilial("SB5")+"' "
        cUpdate+=" 	AND "
        cUpdate+=" 	B5_COD='"+aItens[i][1]+"' "

        nStatusDel := TCSqlExec(cUpdate)

        if (nStatusDel < 0)
            conout("ERRO VED404 fUpdateSB5: " + TCSQLError())
        endif
	
		i+=1

	EndDo

Return i

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED404  บAutor  ณWillian Wamser    บ Data ณ  30/06/2020      บฑฑ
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
		//cLinha := AllTrim(Upper(FT_FREADLN()))  //lendo a linha
		cLinha := AllTrim(FT_FREADLN())  //lendo a linha

		aLinha := StrTokArr(cLinha,";")

		aadd(aRecnos,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aRecnos
