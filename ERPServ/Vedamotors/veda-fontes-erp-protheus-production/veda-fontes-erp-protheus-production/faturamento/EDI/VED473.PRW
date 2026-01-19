#Include "Protheus.ch"
#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473 บ Autor ณ Willian Wamser        บ Data ณ  26/05/22    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte criado para importar os dados dos pedidos gerados 	  บฑฑ
ฑฑบ          ณ pelo EDI.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED473()

	Local aFiles:={}
	Local i:=1
	Local lErro:=.F.
	Local cCaminho:=""

	Private cCamPenden:=""
	Private cCamEncerr:=""
	//Private CFILANT := xFilial()

	RpcSetType(3)
	RpcSetEnv("01","01",,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automแticas

	cCamPenden:=AllTrim(SuperGetMV("VD473CAMIN",.F.,"/C/D/"))

	If(cCamPenden<>'')

		if(!ExistDir(cCamPenden,/*uParam2*/,.T.))
			MakeDir(cCamPenden,/*uParam2*/,.T.)
		EndIf

		cCamEncerr:=AllTrim(SuperGetMV("VD473CAMEN",.F.,"/C/D/"))
		
		If(cCamEncerr<>'')

			if(!ExistDir(cCamEncerr,/*uParam2*/,.T.))
				MakeDir(cCamEncerr,/*uParam2*/,.T.)
			EndIf
			
			DbSelectArea("Z37")

			Conout("[VED473] - Entrada - Data: "+DTOS(Date())+" | Hora: "+Time())

			ADir(cCamPenden+"\*.txt*", aFiles)

			If(Len(aFiles)>0)
				While(i<=Len(aFiles))

					cCaminho:=cCamPenden+"\"+aFiles[i]
					//MsgRun("Aguarde, importando pedido para o sistema..",,{|| lErro:=fImpTxt(cCaminho,aFiles[i])})
					
					Conout("[VED473] - Entrada da fun็ใo 'fImpTxt'.")
					lErro:=fImpTxt(cCaminho,aFiles[i])
					Conout("[VED473] - Saํda da fun็ใo 'fImpTxt'.")

					If(!lErro)
						If FERASE(AllTrim(cCaminho)) == -1
							Conout('[VED473] - Falha na dele็ใo do Arquivo')
						Else
							Conout('[VED473] - Arquivo deletado com sucesso.')
						Endif
					EndIf
					
					i+=1
				EndDo
			else
				Conout("[VED473] - Nenhum arquivo encontrado.")
			EndIf
		Else
			Conout("[VED473] - Parametro VD473CAMEN esta vazio. Por favor, verifique.")
		EndIf
	Else
		Conout("[VED473] - Parametro VD473CAMIN esta vazio. Por favor, verifique.")
	EndIf
	Conout("[VED473] - Saida - Data: "+DTOS(Date())+" | Hora: "+Time())
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  26/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados que vieram do txt.	                           ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpTxt(cCaminho,cArquivo)
	**************************
	Local aArquivo:={}
	Local aPedido:={}
	Local aItens:={}
	Local lOK:=.T.
	Local i:=1
	Local lErro:=.F.

	Local cCgcClient:=""
	Local cCgcEmpres:=""
	Local cProduto:=""
	Local nQtde:=0

	Local cFilialEmp:="00"
	Local aCliente:={}
	Local aProduto:={}
	Local aMotivo:={}
	Local nQtdeItem:=0
	Local cPedidoCom:=""
	Local cItemCom:=""
	Local dItemDtEnt:=CTOD("01/01/1970")
	Local dPedDtEnt:=CTOD("01/01/2050")
	Local aPedExiste:={}

	aArquivo:=fLeArqu(cCaminho)
	
	If len(aArquivo)>0

		/// Valida็ใo dos dados importados

		while (i<=len(aArquivo).and.(lOK=.T.))

			If(substr(aArquivo[i][1],1,3)=='ITP') //INICIO DA TRANSMISSAO PROCESSO
				
				aadd(aPedido,AllTrim(substr(aArquivo[i][1],9,5))) //Identifica็ใo transa็ใo arquivo
				cCgcClient:=AllTrim(substr(aArquivo[i][1],26,14))
				aCliente:=U_RetSA1CGC(cCgcClient) //Obt้m o cliente do Protheus
				
				/*
					Retorno U_RetSA1CGC:
					1 - A1_COD,
					2 - A1_LOJA,
					3 - A1_NOME,
					4 - A1_DESC1,
					5 - A1_DESC2,
					6 - A1_DESC3,
					7 - A1_TRANSP,
					8 - A1_TIPO,
					9 - A1_VEND,
					10 - A1_COND,
					11 - A1_TABELA,
					12 - A1_TPFRET,
					13 - A1_EMAIL,
					14 - A1_DESC4,
					15 - A1_DESC5,
					16 - A1_DESC6

				*/
								
				If(!Empty(aCliente))

					If(aCliente[1][9]=='' .or. Empty(aCliente[1][9]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Vendedor' vazio no cadastro de cliente.")
						lErro:=.T.
					ElseIf(!vlVendedor(aCliente[1][9]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Vendedor' preenchido com o c๓digo "+aCliente[1][9]+" que ้ invแlido.")
						lErro:=.T.
					EndIf

					If(aCliente[1][10]=='' .or. Empty(aCliente[1][10]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Cond. Pagto' vazio no cadastro de cliente.")
						lErro:=.T.
					ElseIf(!vlCondPag(aCliente[1][10]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Cond. Pagto' preenchido com o c๓digo "+aCliente[1][10]+" que ้ invแlido.")
						lErro:=.T.
					EndIf
					
					If(aCliente[1][11]=='' .or. Empty(aCliente[1][11]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Tabela Pre็o' vazio no cadastro de cliente.")
						lErro:=.T.
					ElseIf(!vlTabPre(aCliente[1][11]))
						aadd(aMotivo,"Linha:"+cValToChar(i)+" | O Cliente "+AllTrim(aCliente[1][1])+" loja "+AllTrim(aCliente[1][2])+" de nome "+AllTrim(aCliente[1][3])+" vinculado a este arquivo estแ com o campo 'Tabela Pre็o' preenchido com o c๓digo "+aCliente[1][11]+" que ้ invแlido.")
						lErro:=.T.
					EndIf

					aadd(aPedido,aCliente)
				Else
					aadd(aMotivo,"Linha:"+cValToChar(i)+" | CNPJ "+cCgcClient+" do cliente nใo foi encontrado na tabela de clientes.")
					lErro:=.T.
				EndIf

				cCgcEmpres:=AllTrim(substr(aArquivo[i][1],40,14))
				cFilialEmp:=U_RetCdFil(cCgcEmpres)

				If(cFilialEmp<>"00")
					aadd(aPedido,cFilialEmp)
				else
					aadd(aMotivo,"Linha:"+cValToChar(i)+" | CNPJ "+cCgcEmpres+" do receptor nใo foi encontrado no Protheus.")
					lErro:=.T.
				EndIf
				
			ElseIf(substr(aArquivo[i][1],1,3)=='PP1') //IDENTIFICACAO GERAL DO PEDIDO
				
				cPedidoCom:=AllTrim(substr(aArquivo[i][1],9,12))
				If(cPedidoCom<>'')
					aadd(aPedido,cPedidoCom)
				EndIf

			ElseIf(substr(aArquivo[i][1],1,3)=='PP2') //IDENTIFICACAO DO ITEM 
				
				nQtdeItem+=1
				cProduto:=AllTrim(substr(aArquivo[i][1],4,29))
				aProduto:=U_ConsuSB1(cProduto)

				/*
					Retorno U_ConsuSB1:
					1 - B1_COD
					2 - B1_DESC
					3 - B1_CUSTD
					4 - B5_CUSNCF
					5 - B1_ORIGEM
					6 - B1_MSBLQL
				*/

				If(!Empty(aProduto))
					
					If(AllTrim(aProduto[1][7])=='1')
						aadd(aMotivo,"Linha:"+cValToChar(i)+" Item:"+cValToChar(nQtdeItem)+" | C๓digo de produto "+cProduto+" se encontra inativo no Protheus.")
						lErro:=.T.
					EndIf
				Else
					aadd(aMotivo,"Linha:"+cValToChar(i)+" Item:"+cValToChar(nQtdeItem)+" | C๓digo de produto "+cProduto+" nใo existe no Protheus.")
					lErro:=.T.
				EndIf
				
				nQtde:=val(AllTrim(substr(aArquivo[i][1],34,9)))
				If(nQtde>0)
					aadd(aProduto,nQtde)
				Else
					aadd(aMotivo,"Linha:"+cValToChar(i)+" Item:"+cValToChar(nQtdeItem)+" | O produto "+cProduto+" tem quantidade menor ou igual a zero.")
					lErro:=.T.
				EndIf

				dItemDtEnt:=stod("20"+AllTrim(substr(aArquivo[i][1],90,6))) //Data de entrega do item
				If(dItemDtEnt>CTOD("01/01/1970"))
					aadd(aProduto,dItemDtEnt)

					If(dItemDtEnt<dPedDtEnt) //Data de entrega do pedido
						dPedDtEnt:=dItemDtEnt
					EndIf

				EndIf				

				cItemCom:=AllTrim(substr(aArquivo[i][1],86,4))
				If(cItemCom<>"")
					aadd(aProduto,cItemCom)

					If(cPedidoCom<>'')
						If(!Empty(aCliente))
							aPedExiste:=fValPedCli(cFilialEmp,cPedidoCom,cItemCom,aCliente)
							If(!Empty(aPedExiste))
								aadd(aMotivo,"Linha:"+cValToChar(i)+" Item:"+cValToChar(nQtdeItem)+" | O produto "+cProduto+" do item "+cItemCom+" do pedido "+cPedidoCom+" do cliente jแ estแ presente no item "+aPedExiste[1][2]+" do pedido "+aPedExiste[1][1]+" do Protheus.")
								lErro:=.T.
							EndIf
						EndIf
					EndIf
				
				EndIf

				If(!lErro)
					aadd(aItens,aProduto)
				EndIf

			ElseIf(substr(aArquivo[i][1],1,3)=='FTP') //TERMINO TRANSMISSAO PROCESSO  
			
			EndIf
			
			i+=1
		EndDo

		If (lErro=.T.)
			msgErro(aPedido[1],aMotivo,cArquivo)
		Else
			/*aPedido:
				1 - ID Transa็ใo
				2 - aCliente [
					1 - A1_COD,
					2 - A1_LOJA,
					3 - A1_NOME,
					4 - A1_DESC1,
					5 - A1_DESC2,
					6 - A1_DESC3,
					7 - A1_TRANSP,
					8 - A1_TIPO,
					9 - A1_VEND,
					10 - A1_COND,
					11 - A1_TABELA
					12 - A1_TPFRET
					13 - A1_EMAIL]
				3 - Filial
				4 - Pedido Cliente
				5 - Data de entrega
			*/

			/*aItens:
				1 - ID Transa็ใo
				2 - aProduto [
					1 - B1_COD
					2 - B1_DESC
					3 - B1_CUSTD
					4 - B5_CUSNCF
					5 - B1_ORIGEM
					6 - B1_MSBLQL
				]
				3 - Quantidade
				4 - Pedido cliente
			*/
			aadd(aPedido,dPedDtEnt)
			lErro:=WSGRPED(aPedido,aItens,cArquivo)

			If(!lErro)
				CriaArq(cCamEncerr,cArquivo,aArquivo)
			EndIf
		Endif
	Else
		Conout("[VED473] - Nenhum conteudo no arquivo.")
	Endif

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  30/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerar Array de dados dos itens do pedido.	       ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

static function WSGRPED(aPedido, aItens,cArquivo)

	Local aArea 		:= GetArea()
	Local aItem     	:= {}
	Local cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )
	Local nItem     := 0
	Local nItens  	:= 0
	local nItemPed	:= 0
	Local nPcDescCp := 0
	Local lErro:=.F.

	Private cPedido 	:= ""
	Private lRetItem  	:= .T.
	Private _cDevol		:= ""
	Private aCab 		:= {}
	Private aItensSC6   := {}

	nPcDescCp:= fDscCpCl(alltrim(aPedido[2][1][10]))

	nItens := Len(aItens)

	For nItem := 1 To nItens

		If !Empty(aItens[nItem][1][1])

			cItemSeq := Soma1(cItemSeq)

			/*aItens:
				1 - ID Transa็ใo
				2 - aProduto [
					1 - B1_COD
					2 - B1_DESC
					3 - B1_CUSTD
					4 - B5_CUSNCF
					5 - B1_ORIGEM
					6 - B1_MSBLQL
				]
				3 - Quantidade
				4 - Pedido cliente
			*/

			//--> Campos fixos
			aAdd( aItem , { "C6_ITEM"  		, cItemSeq      							, NIL } )
			aAdd( aItem , { "C6_PRODUTO"	, AllTRim(aItens[nItem][1][1])				, NIL } )
			aAdd( aItem , { "C6_QTDVEN"  	, aItens[nItem][2]							, NIL } )
			aAdd( aItem , { "C6_DESCONT"  	, 0											, NIL } )
			aAdd( aItem , { "C6_NUMPCOM"  	, aPedido[4]								, NIL } )
			aAdd( aItem , { "C6_PEDCLI"  	, aPedido[4]								, NIL } )
			aAdd( aItem , { "C6_ITEMPC"  	, aItens[nItem][4]							, NIL } )
			aAdd( aItem , { "C6_OPER"	  	, "01"           							, NIL } )
			aAdd( aItem , { "C6_ENTREG"  	, aItens[nItem][3]							, NIL } )
			aAdd( aItem , { "C6_VDDESGR"  	, 0 										, NIL } )
			aAdd( aCab , { "C6_FILIAL"	, aPedido[3]  	 								, Nil } )

			aItem := WsAutoOpc( @aItem , .T. )
			aItem:=FWVetByDic( aItem, 'SC6' )

			aAdd( aItensSC6 , aItem )
			aItem := {}
			nItemPed := nItemPed + 1
		EndIf

	Next nItem

	if len(aItensSC6) > 0
		lErro:=criaPedido(aPedido,aItensSC6,cArquivo)
	endif

	restarea(aArea)

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  30/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerar Array de dados do pedido.	     		   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function criaPedido(aPedido,aItens,cArquivo)

	Local cPedido			:= ""
	Local cCodigoCliente 	:= aPedido[2][1][1]
	Local cLojaCliente 		:= aPedido[2][1][2]
	Local cTipoCliente 		:= aPedido[2][1][8]
	Local _nDesc1			:= 0
	Local _nDesc2			:= 0
	Local _nDesc3			:= 0
	Local _nDesc4			:= 0
	Local _nDesc5			:= 0
	Local _nDesc6			:= 0
	Local cCodTransp		:=aPedido[2][1][7]
	Local lMrkPedAlt:=SuperGetMV("VD_MKPDAL",.F.,"/C/D/")
	Local lErro:=.F.

	Private lMsErroAuto		:= .F.	// Variavel que define que o help deve ser gravado no arquivo de log e que as informacoes estao vindo a partir da rotina automatica
	Private lMsHelpAuto		:= .T.	// Forca a gravacao das informacoes de erro em array para manipulacao da gravacao ao inves de gravar direto no arquivo temporario
	Private lAutoErrNoFile	:= .T.

	aCab 	:= {}

	dbselectarea("SC5")
	SC5->(dbSetOrder(1))
	While (.T.)
		cPedido := GETSXENUM("SC5","C5_NUM")
		If !SC5->(dbSeek(xFilial("SC5") + cPedido))
			SC5->(rollbackSx8())
			Exit
		Endif
		SC5->(ConfirmSX8())
	Enddo

	//Desconto cadastro cliente
	_nDesc1 := aPedido[2][1][4]
	_nDesc2 := aPedido[2][1][5]
	_nDesc3 := aPedido[2][1][6]
	_nDesc4 := aPedido[2][1][14]
	_nDesc5 := aPedido[2][1][15]
	_nDesc6 := aPedido[2][1][16]

	/*aPedido:
				1 - ID Transa็ใo
				2 - aCliente [
					1 - A1_COD,
					2 - A1_LOJA,
					3 - A1_NOME,
					4 - A1_DESC1,
					5 - A1_DESC2,
					6 - A1_DESC3,
					7 - A1_TRANSP,
					8 - A1_TIPO,
					9 - A1_VEND,
					10 - A1_COND,
					11 - A1_TABELA
					12 - A1_TPFRET
					13 - A1_EMAIL
					14 - A1_DESC4,
					15 - A1_DESC5,
					16 - A1_DESC6]
				3 - Filial
				4 - Pedido Cliente
				5 - Data de entrega
	*/

	aAdd( aCab , { "C5_NUM"		, cPedido	      							, NIL } )
	aAdd( aCab , { "C5_EMISSAO"	, date()									, NIL } )
	aAdd( aCab , { "C5_TIPO"	, "N"										, NIL } )
	aAdd( aCab , { "C5_TPFRETE"	, aPedido[2][1][12]							, NIL } )
	aAdd( aCab , { "C5_CLIENTE"	, cCodigoCliente							, NIL } )
	aAdd( aCab , { "C5_LOJACLI"	, cLojaCliente								, NIL } )
	aAdd( aCab , { "C5_CLIENT"	, cCodigoCliente							, NIL } )
	aAdd( aCab , { "C5_LOJAENT"	, cLojaCliente								, NIL } )
	aAdd( aCab , { "C5_TIPOCLI"	, cTipoCliente								, NIL } )
	aAdd( aCab , { "C5_ORIGEM"	, "EDI"	        							, NIL } )
	aAdd( aCab , { "C5_DESC1"	, _nDesc1									, NIL } )
	aAdd( aCab , { "C5_DESC2"	, _nDesc2									, NIL } )
	aAdd( aCab , { "C5_DESC3"	, _nDesc3									, NIL } )
	aAdd( aCab , { "C5_DESC4"	, _nDesc4									, NIL } )
	aAdd( aCab , { "C5_DESC5"	, _nDesc5									, NIL } )
	aAdd( aCab , { "C5_DESC6"	, _nDesc6									, NIL } )
	aAdd( aCab , { "C5_VEND1"	, aPedido[2][1][9]							, NIL } )
	aAdd( aCab , { "C5_TRANSP"	, cCodTransp								, NIL } )
	aAdd( aCab , { "C5_CONDPAG"	, aPedido[2][1][10]						   	, NIL } )
	aAdd( aCab , { "C5_TABELA"	, aPedido[2][1][11]							, NIL } )
	
	If SC5->(FieldPos("C5_IDEDI")) > 0
		aAdd( aCab , { "C5_IDEDI"	, AllTrim(aPedido[1])						, NIL } )	
	EndIf

	aAdd( aCab , { "C5_MENNOTA"	,  "OC: "+AllTrim(aPedido[4])	  	    	, NIL } )
	aAdd( aCab , { "C5_MENPED"	, alltrim("Pedido originado pelo EDI. Transa็ใo: "+AllTrim(aPedido[1]+" | OC: "+AllTrim(aPedido[4]))), NIL } )
	aAdd( aCab , { "C5_PO"	, aPedido[4] 									, NIL } )
	aAdd( aCab , { "C5_ENTREG"  , aPedido[5]								, NIL } )
	aAdd( aCab , { "C5_DTIMPPO"	, Date()       								, Nil } )
	aAdd( aCab , { "C5_HRIMPPO"	, Time()       								, Nil } )
	aAdd( aCab , { "C5_OBSPORT"	, alltrim("Pedido originado pelo EDI. Transa็ใo: "+AllTrim(aPedido[1]+" | OC: "+AllTrim(aPedido[4]))), NIL } )
	aAdd( aCab , { "C5_FILIAL"	, aPedido[3]   								, Nil } )
	If(lMrkPedAlt)
		aAdd( aCab , { "C5_ALTERAD"	, "1"									, NIL } ) // Adicionado campo para dizer que ele foi alterado e necessita ser integrado para o BI
	Else
		aAdd( aCab , { "C5_ALTERAD"	, "0"									, NIL } ) // Adicionado campo para dizer que ele foi alterado e necessita ser integrado para o BI
	EndIf

	aCab := WsAutoOpc( @aCab )

	aCab:=FWVetByDic( aCab, 'SC5' )

	// gera็ใo do pedido de vendas
	if len(aCab) > 0 .and. len(aItens) > 0
		
		conout("[VED473] Inicio - Montando pedido "+cPedido+" - Data: "+DTOS(Date())+" | Hora: "+Time())
		begintran()

		MsExecAuto({|x,y,z|MATA410(x,y,z)},aCab,aItens,3)

		If lMsErroAuto
			aAutoErro := GETAUTOGRLOG()
	
			msgErro(aPedido[1],{alltrim("[VED473] - Erro ao executar a fun็ใo MATA410 [ERRO]:" + ArrTokStr(aAutoErro))},cArquivo)

			lRetItem := .F.
			lErro:=.T.
		else
			MsgSucesso(AllTrim(aPedido[1]),cPedido,cArquivo,aPedido[2][1],aPedido[4])
		EndIF
		endtran()
		conout("[VED473] Fim - Montando pedido "+cPedido+" - Data: "+DTOS(Date())+" | Hora: "+Time())
	else
		if len(aCab) == 0
			_cDevol := oemtoansi("[VED473] Transacao EDI " + AllTrim(aPedido[1]) + " - Problema no cabe็alho do pedido do cliente.")
			conout(_cDevol)
			lRetItem := .F.
			lErro:=.T.
		elseif len(aItens) == 0
			_cDevol :=  oemtoansi("[VED473] Transacao EDI " + AllTrim(aPedido[1]) + " - Problema nos itens do pedido do cliente.")
			conout(_cDevol)
			lRetItem := .F.
			lErro:=.T.
		endif
	endif

return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  30/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para retornar a descri็ใo da condi็ใo de pagamento.   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDscCpCl (cCondPag)
	Local nRetorno:=0

	dbSelectArea("SE4")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SE4")+cCondPag,.T.)

	nRetorno:= SE4->E4_DESCPED

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  30/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para realizar os eventos de aviso de erro de email e  ฑฑ
ฑฑบDesc.     ณimpressใo no arquivo console.log.							   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function msgErro(cTransacao,aMotivo,cArquivo)

	Local aEmailDado:={}
	Local cEmailTitu:=""
	Local cEmail:=""
	Local cMotivo:=""
	Local cMotHTML:=""
	Local i:=1
	Local lEnvEmail:=.F.
	
	If(SuperGetMV("VD473EMLOG",.F.,"/C/D/"))
		lEnvEmail:=SuperGetMV("VD473EMLOG",.F.,"/C/D/")
	EndIf
	
	While(i<=Len(aMotivo))
		cMotivo+=FwNoAccent(aMotivo[i])+chr(10)+chr(13)
		cMotHTML+="<li>"+aMotivo[i]+"</li>"+chr(10)+chr(13)
		i+=1
	EndDo

	Conout("")
	Conout("[VED473] - Arquivo "+cArquivo+" - Transacao "+cTransacao+" - Inconsistencia na integracao")
	Conout("Motivo(s):")
	Conout(cMotivo)
	Conout("")

	If(lEnvEmail)

		If(AllTrim(SuperGetMV("VD473EMERR",.F.,"/C/D/"))<>"")
			cEmail:=AllTrim(SuperGetMV("VD473EMERR",.F.,"/C/D/"))
		Else
			cEmail:="TI@VEDAMOTORS.COM.BR"
		EndIf

		cEmailTitu:="EDI de Pedidos - Transa็ใo "+cTransacao+" - Inconsist๊ncia na integra็ใo"

		AAdd(aEmailDado,{"mensagem","Informamos que a transa็ใo de c๓digo "+cTransacao+" do arquivo "+cArquivo+" teve uma inconsist๊ncia na integra็ใo."})
		AAdd(aEmailDado,{"titulo",AllTrim(cEmailTitu)})	
		AAdd(aEmailDado,{"motivo",AllTrim(cMotHTML)})

	EndIf

	U_WorkFlow(cEmailTitu,cEmail,"WFVD473ERR",aEmailDado)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  30/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para realizar os eventos de aviso de sucesso de email ฑฑ
ฑฑบDesc.     ณ e impressใo no arquivo console.log.						   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MsgSucesso(cTransacao,cPedido,cArquivo,aCliente,aPdCliente)

	Local aEmailDado:={}
	Local cEmailTitu:=""
	Local cEmail:=""
	Local lEnvEmail:=.F.
	
	If(SuperGetMV("VD473EMLOG",.F.,"/C/D/"))
		lEnvEmail:=SuperGetMV("VD473EMLOG",.F.,"/C/D/")
	EndIf
	
	Conout("")
	Conout("[VED473] - Transacao "+cTransacao+" - Transacao de codigo "+cTransacao+" do arquivo "+cArquivo+" foi importada com sucesso gerando o pedido "+cPedido+" no Protheus.")
	Conout("")

	If(lEnvEmail)

		If(AllTrim(SuperGetMV("VD473EMSUC",.F.,"/C/D/"))<>"")
			cEmail:=AllTrim(SuperGetMV("VD473EMSUC",.F.,"/C/D/"))
		Else
			cEmail:="TI@VEDAMOTORS.COM.BR"
		EndIf

		cEmailTitu:="EDI de Pedidos - Transa็ใo "+cTransacao+" - Sucesso na importa็ใo do pedido"

		AAdd(aEmailDado,{"mensagem","Informamos que a transa็ใo de c๓digo "+cTransacao+" do arquivo "+cArquivo+" foi importada com sucesso gerando o pedido "+cPedido+" no Protheus."})
		AAdd(aEmailDado,{"titulo",AllTrim(cEmailTitu)})	

		U_WorkFlow(cEmailTitu,cEmail,"WFVD473SUC",aEmailDado)
	EndIf

	MsgSucClie(cPedido,aPdCliente,aCliente,cArquivo,cTransacao)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  01/06/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para realizar os eventos de aviso de sucesso de email ฑฑ
ฑฑบDesc.     ณ para o cliente.											   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MsgSucClie(cPProtheus,cPCliente,aCliente,cArquivo,cTransacao)

	Local aEmailDado:={}
	Local cEmailTitu:=""
	Local cEmail:=""
	Local lEnvEmail:=.F.

	If(SuperGetMV("VD473ENCLI",.F.,"/C/D/"))
		lEnvEmail:=SuperGetMV("VD473ENCLI",.F.,"/C/D/")
	EndIf
	If(lEnvEmail)
		
		cEmail:=AllTrim(aCliente[13])
		cEmailTitu:="Vedamotors - O seu pedido "+cPCliente+" foi recebido e importado com sucesso."

		AAdd(aEmailDado,{"mensagem","Informamos que o seu pedido de c๓digo "+cPCliente+" foi recebido e importado com sucesso em nosso sistema."})
		AAdd(aEmailDado,{"titulo",AllTrim(cEmailTitu)})	

		U_WorkFlow(cEmailTitu,cEmail,"WFVD473SUC",aEmailDado)

		Conout("")
		Conout("[VED473] - Transacao "+cTransacao+" - Enviado e-mail de sucesso ao cliente para o e-mail "+cEmail+" referente a transacao de codigo "+cTransacao+" do arquivo "+cArquivo+".")
		Conout("")

	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  26/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados do txt e retorna.               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaArq(cPastaDest,cArquivo,aLinhas)
	*************************
	
	Local nHandle := FCREATE(cPastaDest+"\"+UPPER(SUBSTR(cArquivo,1,AT('.',cArquivo)-1))+" - "+StrTran(DTOC(Date()),"/","-")+" - "+StrTran(Time(),":","-")+".txt")
	Local i:=1

	if nHandle = -1
		Conout("")
		conout("[VED473] - Erro ao criar arquivo "+cArquivo+" no diretorio '"+cPastaDest+"'. ferror: " + Str(Ferror()))
		Conout("")
	else
		While(i<=Len(aLinhas))
			FWrite(nHandle, aLinhas[i][1]+CRLF)
			i+=1
		EndDo
		FClose(nHandle)
	
		Conout("")
		conout("[VED473] - Sucesso ao criar o arquivo "+cArquivo+" no diretorio '"+cPastaDest+"'.")
		Conout("")

	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED473  บAutor  ณWillian Wamser    บ Data ณ  26/05/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados do txt e retorna.               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLeArqu(cCaminho)
	*************************

	Local aLinha
	Local aTeste	:={}

	nHandle:=FT_FUSE(cCaminho)  //abrir

	If nHandle==-1
		Conout("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Voltar"})
		Return aTeste
	Endif

	FT_FGOTOP() //vai para o topo

	Procregua(FT_FLASTREC())  //quantos registros para ler

	While !FT_FEOF()
		IncProc()

		//Capturar dados
		cLinha := AllTrim(Upper(FT_FREADLN()))  //lendo a linha

		aLinha := StrTokArr(cLinha,";")

		aadd(aTeste,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aTeste

/*/{Protheus.doc} fValPedCli
	(Fun็ใo que verifica se o item e pedido do cliente jแ se encontram em algum pedido do Protheus.
	Caso ter, retorna em um array os pedidos e itens que se encontram.)
	@type  Static Function
	@author Willian Wamser
	@since 02/06/2022
	@version 1.0
	
	@param cFilialEmp, String, Filial da empresa
	@param cNumPedCli, String, N๚mero pedido do cliente
	@param cItemPdCli, String, N๚mero item pedido do cliente
	@param aCliente, Array, Array com os dados do cliente
	

	@return aRetorno, Array, Array com o c๓digo do pedido e do item do Protheus
/*/

Static Function fValPedCli (cFilialEmp,cNumPedCli,cItemPdCli,aCliente)

	Local cQuery:=""
	Local aRetorno:={}
	
	cQuery+=" SELECT "
	cQuery+="  		C6_NUM, "
	cQuery+="  		C6_ITEM "
	cQuery+=" FROM "
	cQuery+="  		"+RetSqlName("SC6")
	cQuery+=" WHERE "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+="  		C6_NUMPCOM='"+cNumPedCli+"' "
	cQuery+=" 		AND "
	cQuery+="  		C6_ITEMPC='"+cItemPdCli+"' "
	cQuery+="  		AND "
	cQuery+="  		C6_CLI='"+aCliente[1][1]+"' "
	cQuery+="  		AND "
	cQuery+="  		C6_LOJA='"+aCliente[1][2]+"' "
	cQuery+="  		AND "
	cQuery+="  		C6_FILIAL='"+cFilialEmp+"' "
	
	If Select("QRYPEDCLI") <> 0
		QRYPEDCLI->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYPEDCLI"

	While(QRYPEDCLI->(!Eof()))
		
		aadd(aRetorno,{QRYPEDCLI->C6_NUM,QRYPEDCLI->C6_ITEM})

		QRYPEDCLI->(Dbskip())

	EndDo

Return aRetorno

/*/{Protheus.doc} vlVendedor
	(Fun็ใo que retorna se o c๓digo do vendedor repassado existe na tabela SA3010.)
	@type  Static Function
	@author Willian Wamser
	@since 07/06/2022
	@version 1.0
	
	@param cCodigo, String, C๓digo do vendedor	

	@return lRetorno, L๓gico, .T.=Encontrado, .F.=Nใo encontrado
/*/

Static Function vlVendedor(cCodigo)

	Local lRetorno:=.T.

	DbSelectArea("SA3")
	DbSetOrder(1)
	lRetorno:=DbSeek(XFilial("SA3")+cCodigo)

Return lRetorno

/*/{Protheus.doc} vlTabPre
	(Fun็ใo que retorna se o c๓digo da tabela de pre็o repassada existe na tabela DA0010.)
	@type  Static Function
	@author Willian Wamser
	@since 07/06/2022
	@version 1.0
	
	@param cCodigo, String, C๓digo da tabela de pre็o

	@return lRetorno, L๓gico, .T.=Encontrado, .F.=Nใo encontrado
/*/

Static Function vlTabPre(cCodigo)

	Local lRetorno:=.T.

	DbSelectArea("DA0")
	DbSetOrder(1)
	lRetorno:=DbSeek(XFilial("DA0")+cCodigo)

Return lRetorno

/*/{Protheus.doc} vlCondPag
	(Fun็ใo que retorna se o c๓digo da condi็ใo de pagamento repassada existe na tabela SE4010.)
	@type  Static Function
	@author Willian Wamser
	@since 07/06/2022
	@version 1.0
	
	@param cCodigo, String, C๓digo da condi็ใo de pagamento

	@return lRetorno, L๓gico, .T.=Encontrado, .F.=Nใo encontrado
/*/

Static Function vlCondPag(cCodigo)

	Local lRetorno:=.T.

	DbSelectArea("SE4")
	DbSetOrder(1)
	lRetorno:=DbSeek(XFilial("SE4")+cCodigo)

Return lRetorno
