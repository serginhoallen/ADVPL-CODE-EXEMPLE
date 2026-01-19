#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS  บAutor  ณMicrosiga           บ Data ณ  08/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE ap๓s grava็ใo do pedido de venda fora da transa็ใo      บฑฑ
ฑฑบ          ณ para complementar campos especํficos                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function M410STTS()
************************

	MsgRun("Aguarde, analisando dados do pedido..",,{||fProcessa()})

Return

Static Function fProcessa()

	Local aSave		:=SaveArea1({"SC5","SC6","SC9","SB2"})
	Local nOpc 		:=0
	Local lLibCad	:=SuperGetMV("VD_LIBPVCA",.F.,.T.)
	Local lLibCad	:=SuperGetMV("VD_LIBPVCA",.F.,.T.)
	Local lUsrCanLib:= U_HasGroup("000008",.T.)
	Local aItensPend:={}
	Local lBlqGer	:=.F.
	Local cPedido	:=SC5->C5_NUM
	Local lLibGer	:=U_hasGroup("000010",.T.)
	Local cCdCliente:=SC5->C5_CLIENTE
	Local cLjCliente:=SC5->C5_LOJACLI
	Local aRtLimCred:={}
	Local cRetMemObs:=""
	Local nOper:=PARAMIXB[1]
	Local lMrkPedAlt:=SuperGetMV("VD_MKPDAL",.F.,"/C/D/")
	
	MSUnlockAll()

	if inclui .OR. altera
		U_FSUBT(SC5->C5_NUM)
	endif

	MSUnlockAll()

	/*C2 Consultoria - novo tratamento da tabela de separacao - 24/07/2014 */
	if altera .OR. (!inclui .and. !altera)  //se alteracao ou exclusao
		//Deleta SZL
		cQry:="DELETE FROM "+RetSqlName("SZL")+" WHERE ZL_FILIAL = '"+xFilial("SZL")+"' AND ZL_PEDIDO = '"+SC5->C5_NUM+"' AND ZL_LIB = '1' "
		TCSQLExec(cQry)
	endif
	/* Fim */

	/// Inicio tratamento Fabricio Cargnin (CE7 Consultoria) (Automatiza็ใo do processo de libera็ใo do pedido de vendas)

	RestArea1(aSave)  /// Reposiciona registros iniciais


	If lUsrCanLib.and. FUNNAME()=="MATA410" .and. lLibCad .And. (INCLUI.OR.ALTERA)

		If(inadimplen()) //Valida se o cliente inadimplente ou com contas a receber em atraso.
			aRtLimCred:=fValLimCre(cCdCliente,cLjCliente)

			If(aRtLimCred[1][1]) //Limite de cr้dito passou?

				nOpc:=Aviso("Libera็ใo Pedido","Deseja liberar o pedido de venda "+SC5->C5_NUM+ "?",{"Liberar","Rest.Cr้dito","Nใo Liberar"})
				
				If nOpc==1 .or. nOpc==2
					
					//// Bloqueio desconto Gerencial
					If (Empty(SC5->C5_VDBLGER).and.Empty(SC5->C5_VDDTLBG) ) .or. (!Empty(SC5->C5_VDBLGER) .and. Empty(SC5->C5_VDDTLBG))
						lBlqGer:=fVerDescGer(SC5->C5_NUM)
					Endif
					
					////
					If !lBlqGer
						U_VDLibePV(nOpc==1,.F.)
						aItensPend:=U_fVerPend(SC5->C5_NUM)
						If len(aItensPend)>0
							U_VEDX121E(SC5->C5_NUM, aItensPend,.T.)
						Endif
						
						MSUnlockAll()
						
						U_VDVerSC9(cPedido,.T.)  /// Grava็ใo status do pedido no campo C5_VDLIBOK
						
						/// Final tratamento Fabricio Cargnin (CE7 Consultoria)
						
					Endif
					If(nOpc==2) 
						
						fTlObsCred(SC5->C5_NUM)

					EndIf

				Endif
			Else

				nOpc:=Aviso("Limite de cr้dito excedido","O limite de cr้dito foi excedido, o que voc๊ deseja fazer?"+Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"Valor em contas a receber: "+TRANSFORM(aRtLimCred[1][2],"@E 999,999,999.99")+Chr(13)+Chr(10)+;
				"Valor de pedidos em aberto: "+TRANSFORM(aRtLimCred[1][3],"@E 999,999,999.99")+Chr(13)+Chr(10)+;
				"Valor total: "+TRANSFORM((aRtLimCred[1][2]+aRtLimCred[1][3]),"@E 999,999,999.99")+Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"OBS: O valor do pedido "+SC5->C5_NUM+" esta incluso.",;		
				{"Rest.Cr้dito","Nใo Liberar"},2)

				If nOpc==1 //.or. nOpc==2
					
					cRetMemObs:=fTlObsCred(SC5->C5_NUM)
					fWfResCred(aRtLimCred,cRetMemObs,SC5->C5_CLIENTE,C5_LOJACLI,SC5->C5_NUM)
					
					//// Bloqueio desconto Gerencial
					If (Empty(SC5->C5_VDBLGER).and.Empty(SC5->C5_VDDTLBG) ) .or. (!Empty(SC5->C5_VDBLGER) .and. Empty(SC5->C5_VDDTLBG))
						lBlqGer:=fVerDescGer(SC5->C5_NUM)
					Endif
					
					////
					If !lBlqGer
						U_VDLibePV(.F.,.F.)
						aItensPend:=U_fVerPend(SC5->C5_NUM)
						If len(aItensPend)>0
							U_VEDX121E(SC5->C5_NUM, aItensPend,.T.)
						Endif
						
						MSUnlockAll()
						
						U_VDVerSC9(cPedido,.T.)  /// Grava็ใo status do pedido no campo C5_VDLIBOK
						
						/// Final tratamento Fabricio Cargnin (CE7 Consultoria)
						
					Endif
				Endif

			EndIf

			RestArea1(aSave)
		EndIf
	Endif

	If(inclui .OR. altera)
		U_VED323PR(SC5->C5_EMISSAO,SC5->C5_EMISSAO,cPedido,cPedido)
	EndIf

	If(lMrkPedAlt)
		If((nOper=3) .OR. (nOper=4) .OR. (nOper=5))
			If(nOper=5)
				U_C5MrkAlt(cPedido,'2')
			Else
				U_C5MrkAlt(cPedido,'1')
			EndIf
		EndIF
	ElseIf((lMrkPedAlt=.F.) .and. (nOper=3))
		U_C5MrkAlt(cPedido,'0')
	EndIF

	/*3 - Inclusใo
	4 - Altera็ใo
	5 - Exclusใo
	6 - C๓pia*/

	/*If(nOper=3 .or. nOper=4 .or. nOper=6) // se for inclusao, alteracao ou copia.
		U_VED381()//chamada do fonte para recalcular os impostos e salvar na Z31.
	EndIF*/

Return

/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author user
	@since 25/01/2022
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function inadimplen()
	
	Local cMensagem:=""
	Local aDados:={}
	Local  lRet:=.T.
	Local cPedido:=""

	cPedido:=AllTrim(SC5->C5_NUM)
	
	If (PARAMIXB[1]=3 .OR. PARAMIXB[1]=6)  ///Inclusใo

		If(SuperGetMV("VDVDCATIVO",.F.,"/C/D/")) //Ativar valida็ใo	
		//Chamo a fun็ใo U_ConValDv que ela consulta no cadastro de contas a receber se o cliente tem titulos a receber em aberto, se tiver algum eu encerro o processo.
			if(U_ConValDv(SC5->C5_CLIENTE,SC5->C5_LOJACLI))
				cMensagem:=cMensagem+"Pedido: "+cPedido+" - Cliente: "+(replace(M->C5_CLIENTE,' ','')+" "+SC5->C5_LOJACLI)+Chr(13)+Chr(10)
				aadd(aDados,{SC5->C5_CLIENTE,SC5->C5_LOJACLI})
				alert("Por favor, verifique os contas a receber em aberto com atraso do cliente do pedido "+cPedido+", entre em contato sobre esta situa็ใo com o responsแvel do setor financeiro, o pedido nใo serแ liberado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
				U_VED436(aDados,"Informamos que inseriram o pedido "+cPedido+", com o cliente abaixo que estแ em d้bito com a Vedamotors. Por favor, verifique os contas a receber. O pedido nใo serแ liberado.","Novo Pedido "+cPedido+" - Cliente com debito",.F.)
				lRet:=.F.
			endIf
		EndIf
		If(lRet)
			If(SuperGetMV("VDVDIATIVO",.F.,"/C/D/")) //Ativar valida็ใo
				If U_fConInad(SC5->C5_CLIENTE,SC5->C5_LOJACLI)
					
					cMensagem:=cMensagem+"Pedido: "+cPedido+" - Cliente: "+(replace(M->C5_CLIENTE,' ','')+" "+SC5->C5_LOJACLI)+Chr(13)+Chr(10)
					alert("Por favor, verifique o cadastro do cliente do pedido "+cPedido+" que foi criado, ele se encontra como inadimplente, entre em contato sobre esta situa็ใo com o responsแvel do setor financeiro,o pedido nใo serแ liberado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
					aadd(aDados,{SC5->C5_CLIENTE,SC5->C5_LOJACLI})
					U_VED312(aDados,"Informamos que inseriram o pedido "+cPedido+" com o cliente marcado como inadimplente. Por favor, verifique este cadastro de cliente. O pedido nใo serแ liberado.","Novo Pedido "+cPedido+" - Cliente inadimplente",.F.)
					lRet:=.F.
				EndIf
			EndIf			
		EndIf	
	EndIf

	If PARAMIXB[1]=4  ///altera็ใo

		If(SuperGetMV("VDVDCATIVO",.F.,"/C/D/")) //Ativar valida็ใo	
		//Chamo a fun็ใo U_ConValDv que ela consulta no cadastro de contas a receber se o cliente tem titulos a receber em aberto, se tiver algum eu encerro o processo.
			if(U_ConValDv(SC5->C5_CLIENTE,SC5->C5_LOJACLI))
				cMensagem:=cMensagem+"Pedido: "+cPedido+" - Cliente: "+(replace(SC5->C5_CLIENTE,' ','')+" "+SC5->C5_LOJACLI)+Chr(13)+Chr(10)
				aadd(aDados,{SC5->C5_NUM,SC5->C5_CLIENTE,SC5->C5_LOJACLI})
				alert("Por favor, verifique os contas a receber em aberto com atraso do cliente do pedido "+cPedido+" que foi alterado, entre em contato sobre esta situa็ใo com o responsแvel do setor financeiro, o pedido nใo serแ liberado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
				U_VED436(aDados,"Informamos que alteraram o pedido "+cPedido+", com cliente em d้bito com a Vedamotors. Por favor, verifique os contas a receber. O pedido nใo serแ liberado.","Alteracao do pedido "+cPedido+" - Cliente com debito",.T.)
				lRet:=.F.
			endIf
		EndIf
		If(lRet)
			If(SuperGetMV("VDVDIATIVO",.F.,"/C/D/")) //Ativar valida็ใo
				If U_fConInad(SC5->C5_CLIENTE,SC5->C5_LOJACLI)
					
					cMensagem:=cMensagem+"Pedido: "+cPedido+" - Cliente: "+(replace(SC5->C5_CLIENTE,' ','')+" "+SC5->C5_LOJACLI)+Chr(13)+Chr(10)
					alert("Por favor, verifique o cadastro do cliente do pedido "+cPedido+" que voc๊ alterou, ele se encontra como inadimplente, entre em contato sobre esta situa็ใo com o responsแvel do setor financeiro, o pedido nใo serแ liberado."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
					aadd(aDados,{SC5->C5_NUM,SC5->C5_CLIENTE,SC5->C5_LOJACLI})
					U_VED312(aDados,"Informamos que alteraram o pedido "+cPedido+", com cliente marcado como inadimplente. Por favor, verifique este cadastro. O pedido nใo serแ liberado.","Alteracao do pedido "+SC5->C5_NUM+" - Cliente inadimplente",.T.)
					lRet:=.F.
				EndIf
			EndIf
		EndIf
	EndIf
	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS  บAutor  ณ                    บ Data ณ  		      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FSUBT(nPedido)

nVSub := TESIMP(nPedido)

grvICM(nVSub)

Return

Static Function grvICM(nVlLoc)

Reclock("SC5", .F.)
SC5->C5_ICMRET := nVlLoc
MsUnlock()

Return

User Function OBSTST()

RPCSetEnv("01","01","","","","",{"SC5","SC6"})

U_FSUBT("053741")

Return

Static Function TESIMP(nPedido)

aArea		:= GetArea()
aAreaSA1	:= SA1->(GetArea())
nRecOri   	:= 0
nItem     	:= 0

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+nPedido)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa a funcao fiscal                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MaFisSave()
MaFisEnd()
MaFisIni(Iif(Empty(SC5->C5_CLIENT),SC5->C5_CLIENTE,SC5->C5_CLIENT),;// 1-Codigo Cliente/Fornecedor
SC5->C5_LOJAENT,;		// 2-Loja do Cliente/Fornecedor
IIf(SC5->C5_TIPO$'DB',"F","C"),;				// 3-C:Cliente , F:Fornecedor
SC5->C5_TIPO,;				// 4-Tipo da NF
SC5->C5_TIPOCLI,;		// 5-Tipo do Cliente/Fornecedor
Nil,;
Nil,;
Nil,;
Nil,;
"MATA461")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAgrega os itens para a funcao fiscal         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek(xFilial("SC6")+nPedido)

While SC6->(!EOF()) .AND. SC6->C6_NUM = nPedido
	nQtdPeso := 0
	nItem++
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona Registros                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cProduto  := SC6->C6_PRODUTO
	nPQtdVen  := SC6->C6_QTDVEN
	nPIdentB6 := SC6->C6_IDENTB6
	nPNfOri   := SC6->C6_NFORI
	nPSerOri  := SC6->C6_SERIORI
	nPItemOri := SC6->C6_ITEMORI
	nPLocal   := SC6->C6_LOCAL
	nPTES     := SC6->C6_TES
	nPTotal   := SC6->C6_VALOR
	nPPrUnit  := SC6->C6_PRUNIT
	nPValDesc := SC6->C6_VALDESC
	nPDtEntr  := SC6->C6_ENTREG
	nPPrcVen  := SC6->C6_PRCVEN
	
	MatGrdPrRf(@cProduto)
	
	if !Empty(nPIdentB6)
		SD1->(dbSetOrder(4))
		If SD1->(MSSeek(xFilial("SD1")+nPIdentB6))
			nRecOri := SD1->(Recno())
		EndIf
	ElseIf !Empty(nPNfOri) .And. !Empty(nPItemOri)
		SD1->(dbSetOrder(1))
		If SD1->(MSSeek(xFilial("SD1")+nPNfOri+nPSerOri+SC5->C5_CLIENTE+SC5->C5_LOJACLI+cProduto+nPItemOri))
			nRecOri := SD1->(Recno())
		EndIf
	EndIf
	SB2->(dbSetOrder(1))
	SB2->(MsSeek(xFilial("SB2")+SB1->B1_COD+nPLocal))
	SF4->(dbSetOrder(1))
	SF4->(MsSeek(xFilial("SF4")+nPTES))
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCalcula o preco de lista                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nValMerc  := nPTotal
	nPrcLista := nPPrUnit
	If ( nPrcLista == 0 )
		nPrcLista := NoRound(nValMerc/nPQtdVen,TamSX3("C6_PRCVEN")[2])
	EndIf
	nAcresFin := A410Arred(nPPrcVen*SC5->C5_ACRSFIN/100,"D2_PRCVEN")
	nValMerc  += A410Arred(nPQtdVen*nAcresFin,"D2_TOTAL")
	nDesconto := a410Arred(nPrcLista*nPQtdVen,"D2_DESCON")-nValMerc
	nDesconto := IIf(nDesconto==0,nPValDesc,nDesconto)
	nDesconto := Max(0,nDesconto)
	nPrcLista += nAcresFin
	nValMerc  += nDesconto
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica a data de entrega para as duplicatasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dDataCnd  := SC5->C5_EMISSAO
	If ( dDataCnd > nPDtEntr .And. !Empty(nPDtEntr) )
		dDataCnd := nPDtEntr
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAgrega os itens para a funcao fiscal         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	MaFisAdd(cProduto,;   	// 1-Codigo do Produto ( Obrigatorio )
	nPTES,;	   	// 2-Codigo do TES ( Opcional )
	nPQtdVen,;  	// 3-Quantidade ( Obrigatorio )
	nPrcLista,;		  	// 4-Preco Unitario ( Obrigatorio )
	nDesconto,; 	// 5-Valor do Desconto ( Opcional )
	"",;	   			// 6-Numero da NF Original ( Devolucao/Benef )
	"",;				// 7-Serie da NF Original ( Devolucao/Benef )
	nRecOri,;					// 8-RecNo da NF Original no arq SD1/SD2
	0,;					// 9-Valor do Frete do Item ( Opcional )
	0,;					// 10-Valor da Despesa do item ( Opcional )
	0,;					// 11-Valor do Seguro do item ( Opcional )
	0,;					// 12-Valor do Frete Autonomo ( Opcional )
	nValMerc,;			// 13-Valor da Mercadoria ( Obrigatorio )
	0)					// 14-Valor da Embalagem ( Opiconal )
	
	SC6->(dbSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a tela de exibicao dos valores fiscais ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nValSol:=MaFisRet(,"NF_VALSOL")
MaFisEnd()
MaFisRestore()

RestArea(aAreaSA1)
RestArea(aArea)

Return(nValSol)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS  บAutor  ณFabricio Cargnin    บ Data ณ  08/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a libera็ใo comercial do pedido                     บฑฑ
ฑฑบ          ณlParam1=Define se libera cr้dito manualmente. Quando FALSO  บฑฑ
ฑฑบ          ณ        realiza a libera็ใo avalianado o cr้dito automatico  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDLibePV(lLibCred,lEstorna,lRelibera,cMensagem)
*************************************************************
Default cMensagem:="Liberando Pedido..."

MsgRun(cMensagem, "Aguarde...", {|| fLibera(lLibCred,lEstorna,lRelibera) })

Return

Static Function fLibera(lLibCred,lEstorna,lRelibera)
****************************************************
Local lLiber	:= .F. //// Libera quantidade do pedido de vendas  (MV_PAR01 MATA440)
Local lTransf	:= .F. //// Nใo transfere locais na libera็ใo (MV_PAR02 MATA440)
Local lLiberOk	:= .F. //// Retorno se libera็ใo foi processada com sucesso
Local lEstLib	:= .T. ///  Realiza estorno de libera็๕es jแ existentes
Local lCredLib	:= .T. ///  Realiza avalia็ใo de credito
Local nVlrCred	:= 0
Local cEmailGer :=U_fEmailGRP("000014")
Local cEmailCred:=""
Local lEntregOK :=.F.

Default lLibCred:= .T. ///  Nใo libera o cr้dito
Default lRelibera:=.T.
Private _lVD_BLQCR	:=lLibCred   /// Utilizado na fun็ใo MAAVCRPR para for็ar o bloqueio de Cr้dito independente da condi็ใo do cliente

///Begin Transaction


If(AllTrim(SuperGetMV("M410STTSEC",.F.,"/C/D/"))<>"")
	cEmailCred:=AllTrim(SuperGetMV("M410STTSEC",.F.,"/C/D/"))
Else
	cEmailCred:="financeiro3@vedamotors.com.br"
EndIf

SC6->(dbSetOrder(1))

If SC6->(dbSeek(SC5->(C5_FILIAL + C5_NUM) ))
	
	If lEstorna
		While SC6->(C6_FILIAL+C6_NUM)==SC5->(C5_FILIAL + C5_NUM).and.SC6->(!Eof())
			SC9->(DBSetOrder(1))
			If SC9->(DBSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM)))
				While SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM)==SC6->(C6_FILIAL+C6_NUM+C6_ITEM).and. SC9->(!Eof())
					If Empty(SC9->C9_NFISCAL)
						SC9->(A460Estorna(/*lMata410*/,/*lAtuEmp*/,@nVlrCred))
					Endif
					SC9->(DBSkip())
				End
			Endif
			MSUnlockAll()
			SC6->(DBSkip())
		End
	Endif
	
	If lRelibera
		SC6->(dbSeek(SC5->(C5_FILIAL + C5_NUM) ))
		
		While SC6->(C6_FILIAL+C6_NUM)==SC5->(C5_FILIAL + C5_NUM).and.SC6->(!Eof())
			Reclock("SC6",.F.)
			SC6->C6_QTDLIB:=MAX(SC6->C6_QTDVEN-SC6->C6_QTDEMP-SC6->C6_QTDENT,0)
			SC6->(MSUnlock())
			SC6->(DBSkip())
		End
		
		MaAvLibPed(SC5->C5_NUM,lLiber,lTransf,@lLiberOk,,,lEstLib,lCredLib)
	Endif
	
Endif

If lRelibera
	If lLiberOk
		SC6->(MaLiberOk({ SC5->C5_NUM } , .F.))  /// Atualiza o Status do pedido no Browse
	Else
		///DisarmTransaction()
		Aviso("Libera็ใo com Problemas","Nใo foi possivel liberar o pedido de vendas. Favor liberar o pedido novamente!",{"Volta"})
	End
Endif
///End Transaction

If lLiberOk
	Aviso("Libera็ใo OK","Pedido liberado com sucesso!",{"OK"})
Endif

If !lLibCred /// Envia e-mail para gerente de vendas
	SA1->(DBSetOrder(1))
	SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
	U_VDEnvMail("O pedido "+SC5->C5_NUM+" aguarda sua aprova็ใo de credito. "+chr(13)+chr(10)+"Cliente: "+SA1->A1_NOME,	"Pedido pendente credito "+SC5->C5_NUM,cEmailCred,,,"APROVCREDITO")
	//U_VDEnvMail("O pedido "+SC5->C5_NUM+" aguarda sua aprova็ใo de credito. "+chr(13)+chr(10)+"Cliente: "+SA1->A1_NOME,	"Pedido pendente credito "+SC5->C5_NUM,"raissa@vedamotors.com.br",,,"APROVCREDITO")
Endif

If !Empty(SC5->C5_ENTLIB).and.Empty(SC5->C5_VDBLGER)

	cQuery:=" SELECT TOP 1 C9_PEDIDO FROM "+RetSqlTab("SC9")
	cQuery+=" WHERE "+RetSqlFil("SC9")
	cQuery+=" 	AND C9_PEDIDO='"+SC5->C5_NUM+"' "
	cQuery+=" 	AND C9_BLCRED=' ' "
	cQuery+=" 	AND "+RetSqlDel("SC9")
	
	If Select("TMPSC9") <> 0
		TMPSC9->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC9",.T.,.F.)
	
	If TMPSC9->(!Eof())  //// Pedido estแ bloqueado por Entrega e estแ com itens liberados credito

		dbSelectARea("SA1")
		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)) //ADICIONADO PARA PEGAR O NOME CORRETO DO CLIENTE. WILLIAN WAMSER

		U_VDEnvMail("O pedido "+SC5->C5_NUM+" aguarda sua aprova็ใo da entrega fora do padrใo. "+chr(13)+chr(10)+"Cliente: "+SA1->A1_NOME,	"Pedido pendente de libera็ใo de entrega "+SC5->C5_NUM,cEmailGer,,,"APROVENTREGA")
    Endif
Else
	lEntregOK:=.T.
Endif

If lEntregOK.and.lLibCred
	U_fVerUPCP(SC5->C5_NUM)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS  บAutor  ณFabricio Cargnin    บ Data ณ  06/19/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se foi concedido desconto gerencial para o pedido  บฑฑ
ฑฑบ          ณe bloqueia caso usuแrio nใo tenha acesso a liberar          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerDescGer(cPedido)
************************************
Local lBlq		:=.F.
Local cQuery	:=""
Local cObs:=""
Local cEmail:=""

cQuery:=" SELECT TOP 1 C6_NUM FROM "+RetSqlTab("SC6")
cQuery+=" WHERE "+RetSqlFil("SC6")
cQuery+=" 	AND C6_NUM='"+cPedido+"' "
cQuery+=" 	AND C6_VDDESGR<>0 "
cQuery+=" 	AND "+RetSqlDel("SC6")

If Select("TMPSC6") <> 0
	TMPSC6->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPSC6",.T.,.F.)

If TMPSC6->(!Eof())
	lBlq:=.T.
	If Empty(SC5->C5_VDBLGER)
		Reclock("SC5",.F.)
		SC5->C5_VDBLGER:=DDATABASE
		SC5->(MSunlock())

		dbSelectARea("SA1")
		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)) //ADICIONADO PARA PEGAR O NOME CORRETO DO CLIENTE. WILLIAN WAMSER

		If(AllTrim(SuperGetMV("M410STTSEG",.F.,"/C/D/"))<>"")
			cEmail:=AllTrim(SuperGetMV("M410STTSEG",.F.,"/C/D/"))
		Else
			cEmail:="elton.macaneiro@vedamotors.com.br"
		EndIf

		U_VDEnvMail("O pedido "+SC5->C5_NUM+" aguarda sua aprova็ใo de desconto GERENCIAL. "+chr(13)+chr(10)+"Cliente: "+SA1->A1_NOME+chr(13)+chr(10)+chr(13)+chr(10)+"Observa็ใo: "+SC5->C5_MENPED,"Pedido com DESCONTO GERENCIAL "+SC5->C5_NUM,cEmail,,,"APROVDESCGER")
	
	Endif
	
	If !Isblind().and. FUNNAME()<>"IMPPED"
		Aviso("Lib.Desconto Gerencial","Pedido com desconto gerencial! Favor solicitar a libera็ใo da Gerencia Comercial!",{"OK"})
	Endif
Endif


Return lBlq
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS  บAutor  ณFabricio Cargnin    บ Data ณ  13/08/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida็ใo feita para verificar se com essa venda mais os	  บฑฑ
ฑฑบ          ณpedidos abertos e mais o financeiro em aberto batem o limiteบฑฑ
ฑฑบ          ณde cr้dito estipulado no campo A1_VLIMCRE da tabela SA1010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValLimCre(cCdCliente,cLjCliente)

	Local cQuery:=""
	Local cQuery1:=""

	Local nVlLimCred:=0
	Local nVContaRec:=0
	Local nVItPedAbr:=0
	
	Local n:=0
	Local aRetorno:={}

	DBSelectArea("SA1")
	DBSetOrder(1)
	DBSeek(xFilial("SA1")+cCdCliente+cLjCliente)
	nVlLimCred:=SA1->A1_VLIMCRE
	DBCloseArea("SA1")

	If(nVlLimCred>0)

		cQuery+=" SELECT "
		cQuery+=" SUM(E1_SALDO) E1_SALDO "
		cQuery+=" FROM "
		cQuery+=" "+RetSqlName("SE1")+"  "
		cQuery+=" WHERE "
		cQuery+=" E1_CLIENTE = '"+cCdCliente+"' "
		cQuery+=" AND E1_LOJA = '"+cLjCliente+"' "
		cQuery+=" AND E1_SALDO > 0 "
		cQuery+=" AND D_E_L_E_T_<>'*' "
		cQuery+=" AND E1_SITUACA = '1' "
		cQuery+=" AND E1_FILIAL = '"+xFilial("SE1")+"' "

		If Select("QRYSE1") <> 0
			QRYSE1->(dbCloseArea())
		End

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "QRYSE1"

		// nVlLimCred>QRYSE1->E1_SALDO

		nVContaRec:=QRYSE1->E1_SALDO

		cQuery1+=" SELECT "
		cQuery1+=" SUM((C6_VALOR/(C6_QTDVEN)*(C6_QTDVEN-C6_QTDENT))) VALOR "
		cQuery1+=" FROM "
		cQuery1+=" "+RetSqlName("SC6")+" "
		cQuery1+=" WHERE "
		cQuery1+=" C6_CLI = '"+cCdCliente+"' "
		cQuery1+=" AND C6_LOJA = '"+cLjCliente+"' "
		cQuery1+=" AND D_E_L_E_T_<>'*' "
		cQuery1+=" AND C6_FILIAL = '"+xFilial("SC6")+"' "
		cQuery1+=" AND C6_NOTA = ' ' "
		cQuery1+=" AND C6_BLQ <> 'R' "

		If Select("QRYSC6") <> 0
			QRYSC6->(dbCloseArea())
		End

		cQuery1 := ChangeQuery(cQuery1)
		TCQUERY cQuery1 NEW ALIAS "QRYSC6"

		nVItPedAbr:=QRYSC6->VALOR

		If(nVlLimCred>(nVContaRec+nVItPedAbr))
			AAdd(aRetorno,{.T.})
		Else
			AAdd(aRetorno,{.F.,nVContaRec,nVItPedAbr})
		EndIf

	Else
		AAdd(aRetorno,{.T.})
	EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณM410STTS     บAutor  Willian Wamser    บ Data ณ  17/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que cria uma tela para digitar a observa็ใo da SC5  บฑฑ
ฑฑบDesc.     ณ referente ao campo C5_VDOBSCR. 							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlObsCred(cCodPed)

	Private oDlgObs
	
	Private cMemObs:=""
	Private lCkxCoord:=.F.
		
	oDlgObs := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Restri็ใo de Cr้dito - Motivo"),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgObs:lMaximized := .F.
	oDlgObs:lEscClose  := .F.

	//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlgObs,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
		//oPnlTot:Align := 
		
		oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
		oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
		oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
		oMemoObs := tMultiget():new(05,05,bSetGet(cMemObs),oPnlCab,292,92,,,,,,.T.,,,,,,.F.,,,,,,'Motivo',1)
		
	//Bot๕es
		oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGravar(cCodPed) },55,16,,,,.T.)
		
	Activate msDialog oDlgObs Centered 

Return cMemObs

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณM410STTS     บAutor  Willian Wamser    บ Data ณ  17/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo usada no OnClick do botใo gravar do componente      บฑฑ
ฑฑบDesc.     ณ oBotGravar.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar(cCodPed)
 	
	DbSelectArea("SC5")
	/*DBSetOrder(1)
	DBSeek(xFilial("SC5")+cCodPed)*/

	Reclock("SC5" , .F.)
	
		If(SC5->C5_VDOBSCR=="" .or. Empty(SC5->C5_VDOBSCR))
			SC5->C5_VDOBSCR:= cMemObs+" ("+UsrRetName(RetCodUsr())+" - "+DTOC(Date())+" | "+Time()+")"
		Else
			SC5->C5_VDOBSCR:= SC5->C5_VDOBSCR+Chr(13)+Chr(10)+cMemObs+" ("+UsrRetName(RetCodUsr())+" - "+DTOC(Date())+" | "+Time()+")"
		EndIf

	SC5->(MSUnlock())
	//DBCloseArea("SC5")

	Aviso("Restri็ใo de Cr้dito - Motivo","Restri็ใo de cr้dito efetuada!",{"Ok"})
	oDlgObs:End()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM410STTS    บAutor  Willian Wamser    บ Data ณ  17/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso de restri็ใo de cr้ditoบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfResCred(aRtLimCred,cObs,cCodClient,clojaCli,cCodPed)
	
	Local aDados:={}
	Local cEmails:=AllTrim(SuperGetMV("M410STTSEM",.F.,"/C/D/"))
	
	DbSelectArea("SA1")
	DBSetOrder(1)
	DBSeek(xFilial("SA1")+cCodClient+clojaCli)
	
	AAdd(aDados,{"ccliente",AllTrim(cCodClient+" - "+SA1->A1_NOME)})
	AAdd(aDados,{"cvllimcre",AllTrim(cValToChar(TRANSFORM(SA1->A1_VLIMCRE,"@E 999,999,999.99")))})
	DBCloseArea("SA1")

	AAdd(aDados,{"cvlcontrec",AllTrim(cValToChar(TRANSFORM(aRtLimCred[1][2],"@E 999,999,999.99")))})
	AAdd(aDados,{"cvlpedido",AllTrim(cValToChar(TRANSFORM(aRtLimCred[1][3],"@E 999,999,999.99")))})
	AAdd(aDados,{"cvltotal",AllTrim(cValToChar(TRANSFORM((aRtLimCred[1][2]+aRtLimCred[1][3]),"@E 999,999,999.99")))})
	AAdd(aDados,{"clojacli",AllTrim(clojaCli)})
	AAdd(aDados,{"cobservacao",AllTrim(cObs)})
	AAdd(aDados,{"cpedido",AllTrim(cCodPed)})
	AAdd(aDados,{"cusuario",Lower(AllTrim(UsrRetName(RetCodUsr())))})

	U_WorkFlow("AVISO - Rest. Cr้dito "+AllTrim(cCodPed),cEmails,"WFM410STTS",aDados)
				
Return
