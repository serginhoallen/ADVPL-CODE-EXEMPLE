#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A      บAutor  Willian Wamser    บ Data ณ  19/11/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de provis๓rio de pedido de compras.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED373A()
	********************
	Local aHdrItem:={}
	Local cPerg	:= 'VED373A'

	Private oDlg
	Private oMarkItem
	Private aColsItem:={}
	Private lReadOnly:=.T.

	fAjusteSx1(cPerg)
	If(Pergunte(cPerg,.T.))
		oMainWnd:ReadClientCoords()
		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Pedidos de compra do fornecedor"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.

		//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

        /*oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,30,,)
        oPnlCab:Align := CONTROL_ALIGN_TOP*/

        oPnlCorpo := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,500,,)
        oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

        oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
        oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

        aHdrItem := fHeader()

        //oPnlCab
            
        //oPnlCorpo

            //Grade itens
            aColsItem:=fgetDados(2)
            oMarkItem :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{'E2_VENCTO'}*/,,5000,,,,oPnlCorpo,aHdrItem,aColsItem)
            oMarkItem:oBrowse:blDblClick := {|| fDbClkItem()}
            oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			oMarkItem:oBrowse:bHeaderClick := {|oMarkItem,nCol| fOrdoMrk(nCol)}  	
        
        //oPnlRodape
            oBotAtuali:= TButton():New(01,02,"&Atualizar",oPnlRodape,{|| fbtnAtuali()},55,16,,,,.T.)
            oBotAtuali:= TButton():New(01,59,"&At. Parโmetros",oPnlRodape,{|| fgetDados(1)},55,16,,,,.T.)
            oBotMarDes:= TButton():New(01,116,"&Marca/Desmarca",oPnlRodape,{|| fbtnMarDes()},55,16,,,,.T.)
            oBotVisual:= TButton():New(01,173,"&Visualizar"     ,oPnlRodape,{|| MsgRun("Aguarde, carregando visualiza็ใo do pedido de compra..",,{|| fbtnVisual()})},55,16,,,,.T.)
            oBotEmail:= TButton():New(01,230,"&Enviar E-mail"	,oPnlRodape,{|| fBtnEmail()},55,16,,,,.T.)  
                   
        Activate msDialog oDlg Centered 
	EndIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A    บAutor  Willian Wamser    บ Data ณ  23/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD373ALG()

	Local aSituacoes := {}

	aAdd(aSituacoes,{"BR_VERMELHO"  	,OemToAnsi("Enviado e-mail.")})
	aAdd(aSituacoes,{"BR_VERDE" 	,OemToAnsi("Nใo enviado e-mail.")})

	BrwLegenda("Pedidos de compra do fornecedor","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A  บAutor  ณWillian Wamser    บ Data ณ  20/11/2020     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnEmail()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosPC	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "C7_NUM"})
	Local i:=1
	Local aPedidos:={}
	Local cEmailAdic:=""
	
	Local dParam1:=date()
	Local dParam2:=date()
	Local dParam3:=date()
	Local dParam4:=date()
	Local cParam5:=""
	Local cParam6:=""
	Local cParam7:=""
	Local cParam8:=""
	Local nParam9:=0
	
	aPedidos:=oMarkItem:aCols

	If(fExistMark())
		If(Aviso("Pedidos de compra do fornecedor","Deseja realmente enviar e-mail aos fornecedores dos pedidos selecionados?",{"Sim","Nใo"})=1)
			If(Aviso("Pedidos de compra do fornecedor","Deseja enviar o pedido de compra para mais algum e-mail?",{"Sim","Nใo"})=1)
				cEmailAdic:=AllTrim(fEmailAdic())
			EndIf
				While(i<=Len(aPedidos))
					If((aPedidos[i][nPosFLAG] == "LBOK"))
						
						dParam1:=mv_par01
						dParam2:=mv_par02
						dParam3:=mv_par03
						dParam4:=mv_par04
						cParam5:=mv_par05
						cParam6:=mv_par06
						cParam7:=mv_par07
						cParam8:=mv_par08
						nParam9:=mv_par09

						MsgRun("Aguarde, enviando e-mail referente ao PC "+aPedidos[i][nPosPC]+"..",,{||U_VED373(aPedidos[i][nPosPC],cEmailAdic)})

						mv_par01:=dParam1
						mv_par02:=dParam2
						mv_par03:=dParam3
						mv_par04:=dParam4
						mv_par05:=cParam5
						mv_par06:=cParam6
						mv_par07:=cParam7
						mv_par08:=cParam8
						mv_par09:=nParam9

					EndIf
					i+=1
				EndDo
			
			Aviso("Pedidos de compra do fornecedor","E-mails enviados com sucesso!",{"Ok"})
			fgetDados(0)
		Else
			If(Aviso("Pedidos de compra do fornecedor","Deseja marcar como e-mail enviado?",{"Sim","Nใo"})=1)
				While(i<=Len(aPedidos))
					If((aPedidos[i][nPosFLAG] == "LBOK"))
						MsgRun("Aguarde, marcando e-mail como enviado | PC "+aPedidos[i][nPosPC]+"..",,{||fSC7EmaIgn(aPedidos[i][nPosPC])})
					EndIf
					i+=1
				EndDo
				fgetDados(0)
			Else
				Aviso("Pedidos de compra do fornecedor","Opera็ใo abortada.",{"Ok"})
			EndIf
		EndIf
	Else
		Aviso("Pedidos de compra do fornecedor","Por favor, marque pelo menos um pedido de compra para poder enviar e-mail.",{"Ok"})
	EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A    บAutor  Willian Wamser    บ Data ณ  26/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para alimentar o campo C7_EVEMAIL como       บฑฑ
ฑฑบDesc.     ณ ignorado.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSC7EmaIgn(cPC)
	
	Local cQueryUpd:=""

	cQueryUpd+=" UPDATE "
	cQueryUpd+=" 	"+RetSqlName("SC7")+" "
	cQueryUpd+=" SET "
	cQueryUpd+=" 	C7_ENVIO=-1 "
	cQueryUpd+=" WHERE "
	cQueryUpd+=" 	C7_FILIAL='"+xFilial("SC7")+"' "
	cQueryUpd+=" 	AND "
	cQueryUpd+=" 	D_E_L_E_T_<>'*' "
	cQueryUpd+=" 	AND "
	cQueryUpd+=" 	C7_NUM='"+cPC+"' "
		
	nStatusDel := TCSqlExec(cQueryUpd)

	if (nStatusDel < 0)
		//conout("TCSQLError(): " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  23/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkProj. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEmailAdic()
	**************************
	Local cEmail:= Space(250)

	oMainWnd:ReadClientCoords()
	oJanPesq:= msDialog():New(0,0,057,365,"E-mail",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oPesquisa := TGet():New(10,5,bSetGet(cEmail),oJanPesq,145,14,,,,,,,,.T.,,,{||.T.})
	oBotao := TButton():New(10,150,"&Adicicionar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	
Return cEmail

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A    บAutor  Willian Wamser    บ Data ณ  20/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado 	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExistMark()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkItem:aCols) .and. lAchou=.F.)

		If((oMarkItem:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A  บAutor  ณWillian Wamser    บ Data ณ  20/11/2020     บฑฑ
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
	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkItem:aCols)

		If(oMarkItem:aCols[i][nPosFLAG]="LBOK")
			oMarkItem:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkItem:aCols[i][nPosFLAG]="LBNO")
			oMarkItem:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A    บAutor  Willian Wamser    บ Data ณ  20/11/2020   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkItem.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkItem()

	Local nPosStatus:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If oMarkItem:oBrowse:nColPos == nPosStatus
		VD373ALG()
	Else
		fMrkItem()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A    บAutor  Willian Wamser    บ Data ณ  20/11/2020   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkItem.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItem()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If oMarkItem:aCols[oMarkItem:nAt][nPosFLAG] == "LBNO"
		oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBOK" // MARCADO
	Else
		oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBNO"
	EndIf

	oMarkItem:oBrowse:Refresh()
	oDlg:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotVisual.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisual()

	Local nPosPC:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "C7_NUM"})
	
	Local dParam1:=date()
	Local dParam2:=date()
	Local dParam3:=date()
	Local dParam4:=date()
	Local cParam5:=""
	Local cParam6:=""
	Local cParam7:=""
	Local cParam8:=""
	Local nParam9:=0

	If(oMarkItem:nat>0)
	
		dParam1:=mv_par01
		dParam2:=mv_par02
		dParam3:=mv_par03
		dParam4:=mv_par04
		cParam5:=mv_par05
		cParam6:=mv_par06
		cParam7:=mv_par07
		cParam8:=mv_par08
		nParam9:=mv_par09

		DBSelectArea("SC7")
		DbSetOrder(1)
		DbSeek(xFilial("SC7")+oMarkItem:aCols[oMarkItem:nAt][nPosPC])

		Mata121("Pedido de compra - Visualiza็ใo",,2)
        
      	mv_par01:=dParam1
		mv_par02:=dParam2
		mv_par03:=dParam3
		mv_par04:=dParam4
		mv_par05:=cParam5
		mv_par06:=cParam6
		mv_par07:=cParam7
		mv_par08:=cParam8
		mv_par09:=nParam9

	Else
		Aviso("Hist๓rico de Projeto","Por favor, selecione uma linha para abrir o hist๓rico de projeto desejada.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotPadrao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAtuali()

	MsgRun("Aguarde, atualizando os dados dos pedidos..",,{||fgetDados(0)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED373A     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkItem                                            บฑฑ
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

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

	/*
	SX3->(dbSeek("C7_NUM"))
	Aadd(aHdr,{"Nr PC" , SX3->X3_CAMPO , SX3->X3_PICTURE , 10  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_NUM", 4,"Nr PC")

	/*
	SX3->(dbSeek("C7_EMISSAO"))
	Aadd(aHdr,{"Dt. Emissใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_EMISSAO", 4,"Dt. Emissใo")

	/*
	SX3->(dbSeek("C7_FORNECE"))
	Aadd(aHdr,{"Fornecedor" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_FORNECE", 4,"Fornecedor")

	/*
	SX3->(dbSeek("C7_LOJA"))
	Aadd(aHdr,{"Loja" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_LOJA", 4,"Loja")

	/*
	SX3->(dbSeek("A2_NOME"))
	Aadd(aHdr,{"Nome" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "A2_NOME", 4,"Nome")

	/*
	SX3->(dbSeek("A2_CGC"))
	Aadd(aHdr,{"CNPJ/CPF" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "A2_CGC", 4,"CNPJ/CPF")

	/*
	SX3->(dbSeek("C7_CONTATO"))
	Aadd(aHdr,{"Contato" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_CONTATO", 4,"Contato")

	/*
	SX3->(dbSeek("A2_MUN"))
	Aadd(aHdr,{"Municํpio" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "A2_MUN", 4,"Municํpio")

	/*
	SX3->(dbSeek("A2_EST"))
	Aadd(aHdr,{"UF" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "A2_EST", 4,"UF")

	/*
	SX3->(dbSeek("A2_CEP"))
	Aadd(aHdr,{"CEP" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "A2_CEP", 4,"CEP")

	/*
	SX3->(dbSeek("C7_COND"))
	Aadd(aHdr,{"Cond. Pag." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "C7_COND", 4,"Cond. Pag.")

	Aadd(aHdr,{"Moeda","MOEDA", "" , 15 , 0,"",.F.,"","","","" ,"","","",""})

	Aadd(aHdr,{"Tipo Frete","TIPO_FRETE", "" , 20 , 0,"",.F.,"","","","" ,"","","",""})
                
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373A      บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 e Z17010.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDados(nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cFlag:="LBNO"
	Local cLegenda:=""

    If nOpcao=1
		Pergunte("VED373A",.T.)
    Endif
	
	cQuery+=" SELECT "
	cQuery+="   C7_NUM, "
	cQuery+="   C7_FORNECE, "
	cQuery+="   C7_LOJA, "
	cQuery+="   A2.A2_NOME, "
	cQuery+="   C7_CONTATO, "
	cQuery+="   A2_MUN, "
	cQuery+="   A2_EST, "
	cQuery+="   A2_CEP, "
	cQuery+="   A2_CGC, "
	cQuery+="   C7_COND, "
	cQuery+="   C7_EMISSAO, "
	cQuery+="   CASE  "
	cQuery+="     WHEN C7_MOEDA = '1' THEN 'REAL' "
	cQuery+="     WHEN C7_MOEDA = '2' THEN 'DOLAR' "
	cQuery+="     WHEN C7_MOEDA = '3' THEN 'UFRI' "
	cQuery+="     WHEN C7_MOEDA = '5' THEN 'EURO' "
	cQuery+="     WHEN C7_MOEDA = '6' THEN 'RMB' "
	cQuery+="     WHEN C7_MOEDA = '7' THEN 'FRANCO SUIวOS' "
	cQuery+="     WHEN C7_MOEDA = '8' THEN 'IENE' "
	cQuery+="   END AS MOEDA, "
	cQuery+="   CASE  "
	cQuery+="     WHEN C7_TPFRETE = 'C' THEN 'CIF'  "
	cQuery+="     WHEN C7_TPFRETE = 'F' THEN 'FOB'  "
	cQuery+="     WHEN C7_TPFRETE = 'T' THEN 'POR CONTA DE TERCEIROS'  "
	cQuery+="     WHEN C7_TPFRETE = 'R' THEN 'POR CONTA DO REMETENTE'  "
	cQuery+="     WHEN C7_TPFRETE = 'D' THEN 'POR CONTA DO DESTINATมRIO'  "
	cQuery+="     WHEN C7_TPFRETE = 'S' THEN 'SEM FRETE'  "
	cQuery+="     ELSE ''  "
	cQuery+="   END TIPO_FRETE,  "
	cQuery+="   SUM(C7_TOTAL) *((SUM(C7_IPI)/ 100) + 1.0) TOTAL_IMPOSTOS, "
    cQuery+="   E4_DESCRI,  "
	cQuery+="   C7_ENVIO  "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("SC7")+" C7 "
	cQuery+=" INNER JOIN "+RetSqlName("SA2")+" A2 ON A2_COD = C7.C7_FORNECE "
	cQuery+=" 	AND A2.A2_LOJA = C7.C7_LOJA "
	cQuery+=" 	AND A2.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND A2.A2_FILIAL = '' "
    cQuery+="   LEFT OUTER JOIN "+RetSqlName("SE4")+" E4 ON E4_CODIGO = C7_COND "
	cQuery+="   AND E4.D_E_L_E_T_ = ' ' "
	cQuery+="   AND E4_FILIAL = '"+xFilial("SE4")+"' "
	cQuery+=" WHERE "
	cQuery+="   C7.D_E_L_E_T_<>'*' "
	cQuery+="   AND "
	cQuery+="   C7.C7_CONAPRO = 'L' "
	cQuery+="   AND "
	cQuery+="   C7.C7_FORNECE BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
	cQuery+="   AND "
	cQuery+="   C7.C7_LOJA BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
	cQuery+="   AND "
	cQuery+="   C7.C7_FILIAL='"+xFilial("SC7")+"' "
	cQuery+="   AND "
	cQuery+="   C7.C7_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
	cQuery+="   AND "
	cQuery+="   C7.C7_DATPRF BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	
	If(mv_par09=2)
		cQuery+="   AND "
		cQuery+="   C7.C7_ENVIO=0"
	EndIf
	
	cQuery+=" GROUP BY  "
	cQuery+="   C7_NUM,  "
	cQuery+="   C7_FORNECE, "
	cQuery+="   C7_LOJA,  "
	cQuery+="   A2.A2_NOME,  "
	cQuery+="   C7_CONTATO,  "
	cQuery+="   A2_MUN,  "
	cQuery+="   A2_EST,  "
	cQuery+="   A2_CEP,  "
	cQuery+="   A2_CGC,  "
	cQuery+="   C7_COND,  "
	cQuery+="   C7_NUM,  "
	cQuery+="   C7_EMISSAO,  "
	cQuery+="   C7_MOEDA, "
	cQuery+="   C7_TPFRETE, "
    cQuery+="   E4_DESCRI, "
	cQuery+="   C7_ENVIO "
    cQuery+=" ORDER BY C7_NUM "

	If Select("QRYSC7") <> 0
		QRYSC7->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSC7"

	While QRYSC7->(!Eof())
	
		cLegenda:= Iif(QRYSC7->C7_ENVIO=0,"BR_VERDE","BR_VERMELHO")

		aadd(aItens,{cFlag,cLegenda,QRYSC7->C7_NUM,STOD(QRYSC7->C7_EMISSAO),QRYSC7->C7_FORNECE,QRYSC7->C7_LOJA,QRYSC7->A2_NOME,QRYSC7->A2_CGC,QRYSC7->C7_CONTATO,QRYSC7->A2_MUN,QRYSC7->A2_EST,QRYSC7->A2_CEP,QRYSC7->C7_COND+" - "+QRYSC7->E4_DESCRI,QRYSC7->MOEDA,QRYSC7->TIPO_FRETE/*,QRYSC7->TOTAL_IMPOSTOS*/,.F.})

		QRYSC7->(Dbskip())
	EndDo

	If nOpcao=1 .OR. nOpcao=0   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkItem:aCols:={}
			oMarkItem:aCols:=aItens
			oMarkItem:oBrowse:Refresh()
		Else
			oMarkItem:aCols:={}
			oMarkItem:oBrowse:Refresh()
		EndIf
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  02/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oMarkItem.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdoMrk(nCol)

	nPosOk:=gdFieldPos("OK" ,oMarkItem:aHeader)
	nPosStatus:=gdFieldPos("STATUS" ,oMarkItem:aHeader)
	nPosStatu2:=gdFieldPos("C7_NUM" ,oMarkItem:aHeader)
	nPosSeq:=gdFieldPos("C7_EMISSAO" ,oMarkItem:aHeader)
	nPosOp:=gdFieldPos("C7_FORNECE" ,oMarkItem:aHeader)
	nPosOperac:=gdFieldPos("C7_LOJA" ,oMarkItem:aHeader)
	nPosProd:=gdFieldPos("A2_NOME" ,oMarkItem:aHeader)
	nPosQuant:=gdFieldPos("A2_CGC" ,oMarkItem:aHeader)
	nPosSldDis:=gdFieldPos("C7_CONTATO" ,oMarkItem:aHeader)
	nPosSld30:=gdFieldPos("A2_MUN" ,oMarkItem:aHeader)
	nPosCodCar:=gdFieldPos("A2_EST" ,oMarkItem:aHeader)
	nPosDesCar:=gdFieldPos("A2_CEP" ,oMarkItem:aHeader)
	nPosTmpPro:=gdFieldPos("C7_COND" ,oMarkItem:aHeader)
	nPosDtPro:=gdFieldPos("MOEDA" ,oMarkItem:aHeader)
	nPosNomCli:=gdFieldPos("TIPO_FRETE" ,oMarkItem:aHeader)
		
 	If(nCol=nPosOk).or.(nCol=nPosStatus)
		Alert("Nใo ้ possivel ordenar por esta coluna.")
	//ElseIf(nCol=nPosSeq).or.(nCol=nPosOp) /*.or. (nCol=nPosQuant) .or.(nCol=nPosSldDis).or.(nCol=nPosSld30)*/ 
	//	aArray:=aSort( oMarkItem:aCols,,,{|x,y| val(StrTran(StrTran(cvaltochar(x[nCol]),".",""),",",".")) < val(StrTran(StrTran(cvaltochar(y[nCol]),".",""),",","."))})
	//	oMarkItem:setArray(aArray)
 	//	oMarkItem:oBrowse:Refresh()
	Else
		aArray:=aSort( oMarkItem:aCols,,,{|x,y| x[nCol] < y[nCol]})
		oMarkItem:setArray(aArray)
 		oMarkItem:oBrowse:Refresh()
	EndIf

Return

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Dt. Emissใo Inicial"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Emissใo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Emissใo Final"  	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Emissใo Final"},{""},{""})
	U_XPutSx1(cPerg,"03","Dt. Entrega Inicial"	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dt. Entrega Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Entrega Final"  	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dt. Entrega Final"},{""},{""})
	U_XPutSx1(cPerg,"05","Fornecedor de"		,"","","mv_ch5","C",6,0,1,"G","","SA2","","","mv_par05","","","","","","","","","","","","","","","","",{"Fornecedor de"},{""},{""})
	U_XPutSx1(cPerg,"06","Fornecedor ate"		,"","","mv_ch6","C",6,0,1,"G","","SA2","","","mv_par06","","","","","","","","","","","","","","","","",{"Fornecedor ate"},{""},{""})
	U_XPutSx1(cPerg,"07","Loja de"  			,"","","mv_ch7","C",2,0,1,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",{"Loja de"},{""},{""})
	U_XPutSx1(cPerg,"08","Loja ate"  			,"","","mv_ch8","C",2,0,1,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",{"Loja at้"},{""},{""})
	U_XPutSx1(cPerg,"09","Apenas Pendentes"		,"","","mv_ch9","N",1,0,1,"C","","","","","mv_par09","Nao","","","","Sim","","","","","","","","","","","",{"Sim"},{"Nao"})
Return
