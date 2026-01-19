#include "protheus.ch"
#include "topconn.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED366 บ Autor ณ Willian Wamser        บ Data ณ  06/11/20  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte criado para importar os produtos de uma planilha     บฑฑ
ฑฑบ          ณ CSV e gerando um novo pedido de compra, conforme os dados  บฑฑ
ฑฑบ          ณ dos parโmetros e planilha.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED366()

	Local aCabecalho:={}
	Local cPerg	:= 'VED366'
	
	fAjusteSx1(cPerg)
	If(Pergunte(cPerg,.T.))
		
		If(Empty(mv_par01) .or. mv_par01=='')
			Aviso("Importa็ใo de Produtos - Excel","Por favor, preencha o campo fornecedor.",{"Ok"})
			U_VED366()
		ElseIf(Empty(mv_par02) .or. mv_par02=='')
			Aviso("Importa็ใo de Produtos - Excel","Por favor, preencha o campo loja.",{"Ok"})
			U_VED366()
		ElseIf(!U_fConForn(mv_par01,mv_par02))
			Aviso("Importa็ใo de Produtos - Excel","O fornecedor mencionado nใo ้ valido. Por favor, verifique.",{"Ok"})
			U_VED366()
		ElseIf(Empty(mv_par03) .or. mv_par03=='')
			Aviso("Importa็ใo de Produtos - Excel","Por favor, preencha o campo condi็ใo de pagamento.",{"Ok"})
			U_VED366()
		ElseIf(!U_fCsConPg(mv_par03))
			Aviso("Importa็ใo de Produtos - Excel","A condi็ใo de pagamento mencionada nใo ้ vแlida. Por favor, verifique.",{"Ok"})
			U_VED366()
		ElseIf(Empty(mv_par04) .or. (mv_par04<>1 .AND. mv_par04<>2 .AND. mv_par04<>5 .AND. mv_par04<>6 .AND. mv_par04<>7 .AND. mv_par04<>8))
			Aviso("Importa็ใo de Produtos - Excel","Por favor, preencha o campo moeda com uma moeda vแlida.",{"Ok"})
			U_VED366()
		Else

			Aviso("Importa็ใo de Produtos - Excel","Ao criar a planilha coloque a primeira coluna como c๓digo do produto e com o cabe็alho chamado 'Produto', a segunda coluna coloque a quantidade necessแria e com o cabe็alho chamado 'Qtde', poderแ ser criada uma terceira coluna com o nome 'Valor', caso desejar importar o valor, mas se nใo colocar ela, certifique que esse produto esta mencionado na tabela de pre็o que irแ usar. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV .",{"Ok"})        

			//Alimenta aCabecalho com os dados do cabe็alho.
			
			AAdd(aCabecalho,mv_par01)
			AAdd(aCabecalho,mv_par02)
			AAdd(aCabecalho,mv_par03)
			AAdd(aCabecalho,mv_par04)
						
			MsgRun("Aguarde, importando produtos para o PC..",,{|| fImpExcel(aCabecalho)})

		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED366      บAutor  Willian Wamser    บ Data ณ  09/11/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria็ใo dos parโmetros dentro da SX1.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusteSx1(cPerg)
	**********************************

	U_xPutSx1(cPerg,"01","Fornecedor"		,"","","mv_ch1","C",6,0,1,"C","","FOR","","","mv_par01","","","","","","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"02","Loja"		    	,"","","mv_ch2","C",2,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"03","Cond. Pagamento"	,"","","mv_ch3","C",3,0,1,"C","","SE4VED","","","mv_par03","","","","","","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"04","Moeda"		    ,"","","mv_ch4","N",2,0,1,"C","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Sim"},{"Nao"})
            
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED366  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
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
	Local lRetorno:={}

	aRecnos:=fLeArqu()
	aProds:={}
	If len(aRecnos)>0

		DA1->(DBSetOrder(1))

		SB1->(DBSetOrder(1))
		/// Valida็ใo dos dados importados

		while (i<=len(aRecnos).and.(lOK=.T.))
			
			If (!U_ConsProd(aRecnos[i][1]))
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
				aadd(aProds,{aRecnos[i][1],Val(StrTran(aRecnos[i][2],",",".")),Val(StrTran(aRecnos[i][3],",","."))})
			Else
				aadd(aProds,{aRecnos[i][1],Val(StrTran(aRecnos[i][2],",","."))})
			EndIf

			i+=1
		EndDo

		If (lOK)

				lRetorno:=fInsereSC7(aProds,aCabecalho)
				If(!lRetorno[1][1])
					Aviso("Importa็ใo de Produtos - Excel","Produtos importados com sucesso! Pedido gerado ้ "+lRetorno[1][2],{"Ok"})
					
					DbSelectArea("SC7")
					dbSetOrder(1)
					DbSeek(xFilial("SC7")+lRetorno[1][2])
			 
					Mata121("Pedido de compra - Editar",,4)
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
ฑฑบPrograma  VED366  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerenciar a inser็ใo na tabela SC7.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUnction fInsereSC7(aProds,aCabecalho)

	Local aCabec := {}
	Local aItens := {}
	Local aLinha := {}
	Local i:=1
	Local cPC:=""
	Local nPrcCom:=0
	Local lErro:=.F.
	Local aRetorno:={}
	Local nTxMoeda:=0
	Local dDataAtual:=dDataBase
	Local cTabPre:=""
	Local cItem:="0001"
	Local nPrcUltCom:=0
	//Local nPreco:=0
	
	PRIVATE lMsErroAuto := .F.

	Public cXObsAux := Space(500)

	cPC:=cValToChar(GetSxeNum("SC7"))
	ConfirmSX8("SC7")

	aadd(aCabec,{"C7_NUM" ,cPC})
	aadd(aCabec,{"C7_EMISSAO" ,dDataAtual})
	aadd(aCabec,{"C7_FORNECE" ,aCabecalho[1]})
	aadd(aCabec,{"C7_LOJA" ,aCabecalho[2]})
	aadd(aCabec,{"C7_COND" ,aCabecalho[3]})
	aadd(aCabec,{"C7_MOEDA" ,aCabecalho[4]})
	
	nTxMoeda:=RecMoeda(dDataAtual,aCabecalho[4])
	aadd(aCabec,{"C7_TXMOEDA",nTxMoeda})
	
	aadd(aCabec,{"C7_FILENT" ,xFilial("SC7")})
	aadd(aCabec,{"C7_FILIAL" ,xFilial("SC7")})

	aadd(aCabec,{"C7_FRETE"   		,0})
	aadd(aCabec,{"C7_DESPESA" 		,0})
	aadd(aCabec,{"C7_SEGURO"  		,0})
	aadd(aCabec,{"C7_DESC1"   		,0})
	aadd(aCabec,{"C7_DESC2"   		,0})
	aadd(aCabec,{"C7_DESC3"   		,0})
	aadd(aCabec,{"C7_MSG"     		,""})
	aadd(aCabec,{"C7_REAJUST" 		,""})
	aadd(aCabec,{"C7_OBSCOM" 		,""})

	aCabec:=FWVetByDic( aCabec, 'SC7' )

	while (i<=Len(aProds))

		aLinha := {}
		
		Aadd(aLinha,{"C7_ITEM"			, cItem /*cValToChar(i)*/     	,Nil})
		Aadd(aLinha,{"C7_PRODUTO"		,aProds[i][1]	   	,Nil})
		Aadd(aLinha,{"C7_QUANT" 		,aProds[i][2]		,Nil})

		if(Len(AllTrim(aProds[i][1]))<15)
			aProds[i][1]:=aProds[i][1]+space(15-Len(aProds[i][1]))
		EndIf

		cTabPre:=fRetTabPre(dDataAtual,aCabecalho[1],aCabecalho[2],aProds[i][1],aCabecalho[4])			
		nPrcCom := MaTabPrCom(cTabPre,aProds[i][1],aProds[i][2],aCabecalho[1],aCabecalho[2],aCabecalho[4],dDataAtual,,0)
		
		if nPrcCom>0
			
			//nPreco:=xMoeda(nPrcCom,1,aCabecalho[4],dDataAtual,4)
			Aadd(aLinha,{"C7_PRECO"			,nPrcCom			,Nil})

		ElseIf(Len(aProds[i])=3)
			
			If(aProds[i][3]>0)
				
				//nPreco:=xMoeda(aProds[i][3],1,aCabecalho[4],dDataAtual,4)
				Aadd(aLinha,{"C7_PRECO"			,aProds[i][3]	,Nil})

			Else
				//Aviso("Importa็ใo de Produtos - Excel","Produto "+aProds[i][1]+" esta com o valor valor 0 na planilha. Por favor, verifique ",{"Ok"})
				//lErro:=.T.
				//EXIT
				nPrcUltCom:=fPrcUltCom(aProds[i][1])
				If(nPrcUltCom>0)
					Aadd(aLinha,{"C7_PRECO"			,nPrcUltCom	,Nil})
				Else
					//Aadd(aLinha,{"C7_PRECO"			,0.01	,Nil})
					Aviso("Importa็ใo de Produtos - Excel"," Nใo foi encontrado pre็o para o produto "+aProds[i][1]+". Por favor, verifique ",{"Ok"})
					lErro:=.T.
					EXIT
				EndIf
			EndIf

		Else
			//Aviso("Importa็ใo de Produtos - Excel","Produto "+aProds[i][1]+" nใo tem a coluna de valor na planilha. Por favor, verifique ",{"Ok"})	
			//lErro:=.T.
			//EXIT
			
			nPrcUltCom:=fPrcUltCom(aProds[i][1])
			If(nPrcUltCom>0)
				Aadd(aLinha,{"C7_PRECO"			,nPrcUltCom	,Nil})
			Else
				//Aadd(aLinha,{"C7_PRECO"			,0.01	,Nil})
				Aviso("Importa็ใo de Produtos - Excel"," Nใo foi encontrado pre็o para o produto "+aProds[i][1]+". Por favor, verifique ",{"Ok"})
				lErro:=.T.
				EXIT
			EndIf

		EndIF
		
		Aadd(aLinha,{"C7_DATPRF"    	,DATE()  			,Nil})
		Aadd(aLinha,{"C7_ORIGEM"		,"VED366"    		,Nil})
		Aadd(aLinha,{"C7_CONAPRO"	   	,"L"         		,Nil})
		Aadd(aLinha,{"C7_MTANALI"	   	,"00"         		,Nil})

		aLinha:=FWVetByDic( aLinha, 'SC7' )

		aadd(aItens,aLinha)

		i+=1
		cItem:=Soma1(cItem)
	EndDo
	If (!lErro)
		MsExecAuto({|v,x,y,z|Mata120(v,x,y,z)},1,aCabec,aItens,3)

		If !lMsErroAuto
			ConOut("Incluido PC: "+cPC)
		Else
			ConOut("Erro na inclusao!")
			MostraErro()
		EndIf
	EndIf
	AAdd(aRetorno,{lErro,cPC})
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED366  บAutor  ณWillian Wamser    บ Data ณ  16/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o pre็o da ultima compra do produto.                 ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPrcUltCom(cCodProd)

	Local cQuery:=""
	Local nRetorno:=0

	cQuery+="	SELECT	"
	cQuery+="	 B1_UPRC	"
	cQuery+="	FROM	"
	cQuery+="	 "+RetSqlName("SB1")+"	"
	cQuery+="	WHERE	"
	cQuery+="	 D_E_L_E_T_<>'*'	"
	cQuery+="	 AND	"
	cQuery+="	 B1_COD='"+cCodProd+"'	"
	cQuery+="	 AND	"
	cQuery+="	 B1_FILIAL='"+xFilial("SB1")+"'	"
	cQuery+="	 AND	"
	cQuery+="	 B1_MSBLQL<>'1'	"

	If Select("QRYUPRC") <> 0
		QRYUPRC->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYUPRC"

	If(QRYUPRC->(!Eof()))
		nRetorno:=QRYUPRC->B1_UPRC
	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED366  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a tabela de pre็o que foi encontrada.		          ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetTabPre(dData,cForn,cLjForn,cProduto,nMoeda)
	
	Local cQuery:=""
	Local cRetorno:=""

	cQuery+=" SELECT TOP 1 "
	cQuery+=" 	AIB.AIB_CODTAB "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("AIB")+" AIB "
	cQuery+=" INNER JOIN "+RetSqlName("AIA")+" AIA ON  "
	cQuery+=" 	AIA.AIA_CODFOR ='"+cForn+"'AND AIA.AIA_LOJFOR='"+cLjForn+"' "
	cQuery+=" 	AND AIA.D_E_L_E_T_<>'*' AND AIA.AIA_FILIAL='"+xFilial("AIA")+"'  "
	cQuery+=" 	AND ((CAST(AIA.AIA_DATDE AS DATE)<=CAST('"+DtoC(dData)+"' AS DATE) "
	cQuery+=" 	AND  CAST(AIA.AIA_DATATE AS DATE)>=CAST('"+DtoC(dData)+"' AS DATE)) OR (CAST(AIA.AIA_DATDE AS DATE) <= CAST('"+DtoC(dData)+"' AS DATE) AND AIA.AIA_DATATE='')) "
	cQuery+=" 	AND AIA.AIA_CODTAB=AIB.AIB_CODTAB "
	cQuery+=" WHERE "
	cQuery+=" 	AIB.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	AIB.AIB_FILIAL='"+xFilial("AIB")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	AIB.AIB_DATVIG<=CAST('"+DtoC(dData)+"' AS DATE) "
	cQuery+=" 	AND "
	cQuery+=" 	AIB.AIB_CODPRO IN ('"+cProduto+"') "
	cQuery+=" 	AND "
	cQuery+=" 	AIB.AIB_MOEDA="+cValToChar(nMoeda)+" "

	If Select("QRYTABPRE") <> 0
		QRYTABPRE->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYTABPRE"

	If(QRYTABPRE->(!Eof()))
		cRetorno:=QRYTABPRE->AIB_CODTAB
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED366  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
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
