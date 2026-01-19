#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Programa:		MT410BRW
Autor:          Carlos Eduardo
Data:           19/06/08
Descricao:     	Adicionar rotinas na tela de pedido de venda
Responsavel:	Adriana
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT410BRW
Local lLibGer	:=U_hasGroup("000010",.T.)
Local lLibDtEnt	:=U_hasGroup("000014",.T.)
Local aListaGru:={}

Aadd(aRotina,{"Alt. Dados","U_VED130()",0,2})
Aadd(aRotina,{"Impressao","U_C2VD001()",0,2})
Aadd(aRotina,{"Imp.Residuo Cliente","U_C2VD003()",0,2})
Aadd(aRotina,{"Relibera Pedido","U_VDLibMnu()",0,2})

AADD(aListaGru, "000021") //CONS CONTAS RECEBER PEDIDO  
AADD(aListaGru, "000000") //ADMINISTRADORES

//Verifico se o usuário é Administrador ou do grupo da permissão para acessar esta função.
If(U_fGrupUsu(RetCodUsr(),aListaGru))
	Aadd(aRotina,{"Provisionamento","U_VED335()",0,2})
EndIf

If lLibGer
	Aadd(aRotina,{"Libera Desc.Gerencial","U_VDLibGer()",0,2})
Endif

If lLibGer
	Aadd(aRotina,{"Libera Data de Entrega","U_VDLibEnt()",0,2})
Endif

Aadd(aRotina,{"Hist. Obs. de Crédito","U_VDObsCre()",0,2})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³MT410BRW     ºAutor  Willian Wamser    º Data ³  09/06/21    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que cria uma tela para visualizar a observação      º±±
±±ºDesc.     ³ referente ao campo C5_VDOBSCR. 							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VDObsCre()

	Private oDlgObs
	
	Private cMemObs:=""
	Private lCkxCoord:=.F.
		
	cMemObs:=SC5->C5_VDOBSCR

	oDlgObs := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Hist. Observação de Crédito"),,,.F.,/*DS_MODALFRAME*//*remove BOTÃO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgObs:lMaximized := .F.
	oDlgObs:lEscClose  := .T.

	//Painéis
		oPnlTot := TPanel():New(nil,nil,,oDlgObs,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
		//oPnlTot:Align := 
		
		oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
		oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
		oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
		oMemoObs := tMultiget():new(05,05,bSetGet(cMemObs),oPnlCab,292,92,,,,,,.T.,,,,,,.T.,,,,,,'Motivo',1)
		
	//Botões
		oBotOk   := TButton():New(106,242,"&Ok",oPnlCab,{|| Close(oDlgObs) },55,16,,,,.T.)
		
	Activate msDialog oDlgObs Centered 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410BRW  ºAutor  ³Fabricio Cargnin    º Data ³  08/24/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada no menu da reliberação de pedido de vendas          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function VDLibMnu()
************************
Local lUsrCanLib:= U_HasGroup("000008",.T.)
Local cQuery
Local nOpcVeda
Local aArea:=GetArea()
Local aAreaSC5:=SC5->(GetArea())


If !Empty(SC5->C5_VDBLGER).and.Empty(SC5->C5_VDDTLBG) 
	Aviso("Lib.Desconto Gerencial","Pedido com desconto gerencial! Favor solicitar a liberação da Gerencia Comercial!",{"OK"})
Else
	cQuery:="	SELECT TOP 1 C9_PEDIDO FROM "+RetSqlTab("SC9")
	cQuery+="			WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+SC5->C5_NUM+"' AND D_E_L_E_T_<>'*' AND C9_NFISCAL=' ' AND C9_VDEXPST<>' ' AND C9_VDEXPST<>'F'"
	
	If Select("QRYCOMP") <> 0
		QRYCOMP->(dbCloseArea())
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYCOMP"
	
	If QRYCOMP->(!Eof())
		Aviso("Alteracao Bloqueada","Este pedido já está em processo de separação na expedição. Solicite liberação pelo departamento de expedição para proceder a alteração!",{"Volta"})
	ElseIf lUsrCanLib
		nOpcVeda:=Aviso("Liberação Pedido","Deseja liberar o pedido de venda "+SC5->C5_NUM+ "?",{"Liberar","Rest.Crédito","Não Liberar"})
		U_VDLibePV(nOpcVeda==1,.T.,nOpcVeda<>3, If(nOpcVeda==3,"Cancelando Liberacao...","Liberando Pedido..."))  //// M410STTS
	Endif

	QRYCOMP->(dbCloseArea())
	
Endif

RestArea(aAreaSC5)
RestArea(aArea)

Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410BRW  ºAutor  ³Fabricio Cargnin    º Data ³  06/19/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Liberacao de desconto gerencial                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VDLibGer()
************************
Local mVDObsGer:=SC5->C5_VDOBGER
Local nDiasMeta:=SuperGetMV("VD_ENTMETA",.F.,2)
Local nQtdPcs	:=U_VD410PCB(SC5->C5_NUM)
Private lRet:=.F.

/// Gerenciamento de datas limites de entrega

dDateMax:=u_fVDCalcP(SC5->C5_NUM,.F.,.T.,SC5->C5_CLIENTE,SC5->C5_LOJACLI,,nQtdPcs)

If dDateMax>SC5->C5_ENTREG
   lRet:=u_fVDPenEnt(dDateMax, SC5->C5_NUM,.F.)
Else
	lRet:=.T.
	Reclock("SC5",.F.)
	SC5->C5_ENTMAX:=dDateMax
	SC5->C5_ENTMETA:=DDATABASE+U_fVDDiaUt(DDATABASE, nDiasMeta)  
	SC5->C5_ENTLIB:=" "
	SC5->(MSUnlock())
Endif

/// Final gerenciamento de datas de entrega 

If lRet

	@ 0,0 TO 166,380 DIALOG oDlgVDCred TITLE "Liberacao Desconto Gerencial - Pedido "+SC5->C5_NUM
	@ 05,05 get mVDObsGer SIZE 180,50 MEMO  WHEN .T.
	@ 64,05 BMPBUTTON TYPE 1 ACTION fGravaOBS(mVDObsGer,1)
	@ 64,35 BMPBUTTON TYPE 2 ACTION fGravaOBS(mVDObsGer,2)
	
	ACTIVATE DIALOG oDlgVDCred CENTER
	
Endif

Return
                                                         

Static Function fGravaOBS(mVDObsGer,nOpcao)
******************************************
Local lUsrCanLib:= U_HasGroup("000008",.T.)
Local cPedido	:=SC5->C5_NUM

Reclock("SC5",.F.)
SC5->C5_VDOBGER:=mVDObsGer
If nOpcao==1
	SC5->C5_VDDTLBG:=DDATABASE
Endif
SC5->(MSUnlock())

Close(oDlgVDCred)

If lUsrCanLib  .and. nOpcao==1

	U_VDLibePV(.T.,.F.)
	aItensPend:=U_fVerPend(SC5->C5_NUM)
	If len(aItensPend)>0
		U_VEDX121E(SC5->C5_NUM, aItensPend,.T.)
	Endif

Endif

MSUnlockAll()

U_VDVerSC9(cPedido,.T.)  /// Gravação status do pedido no campo C5_VDLIBOK


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410BRW  ºAutor  ³Fabricio Cargnin    º Data ³  10/25/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Liberação de data de entrega                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VDLibEnt()
************************
Local cCadastro :="Liberação de Data de Entrega para PCP"
Local aSize    	:=MsAdvSize()
Local aSizeAut	:= MsAdvSize(,.F.,100)
Local mVDObsEnt:=SC5->C5_ENTOBS
Local cPed 		:= SC5->C5_NUM
Local cCli 		:= SC5->C5_CLIENTE
Local cLoja 	:= SC5->C5_LOJACLI
Local cDesCli 	:= Posicione("SA1", 1, xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI, "A1_NOME")
Local dDatEnt	:= SC5->C5_ENTREG

Private oDlgVDEnt
Private lRet:=.F.

DEFINE MSDIALOG oDlgVDEnt TITLE cCadastro FROM 0,0 TO (aSize[4]/15),(aSize[3]/10) OF oMainWnd

@ 030,005 SAY "Pedido: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,045 MSGET cPed WHEN .F. SIZE  60,10 OF oDlgVDEnt PIXEL
@ 030,110 SAY "Cliente: "  SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,155 MSGET cCli WHEN .F. SIZE 50,10 OF oDlgVDEnt PIXEL
@ 030,206 MSGET cLoja WHEN .F. SIZE 10,10 OF oDlgVDEnt PIXEL
@ 030,222 MSGET cDesCli WHEN .F. SIZE 150,10 OF oDlgVDEnt PIXEL
@ 045,005 SAY "Dt.de Entrega: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 045,045 MSGET dDatEnt WHEN .F. SIZE 60,10 OF oDlgVDEnt PIXEL

@ 060,005 GET mVDObsEnt SIZE 370,150 MEMO  WHEN .T.

@ 215,05 BMPBUTTON TYPE 1 ACTION fLibera(mVDObsEnt)
@ 215,35 BMPBUTTON TYPE 2 ACTION Close(oDlgVDEnt)

ACTIVATE DIALOG oDlgVDEnt CENTER

Return lRet


Static Function fLibera(mVDObsEnt)
**********************************

	
Reclock("SC5",.F.)
SC5->C5_ENTOBS:=mVDObsEnt
SC5->C5_ENTLIB:=" "
SC5->(MSUnlock())

Close(oDlgVDEnt)	

Return


