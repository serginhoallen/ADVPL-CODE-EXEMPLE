#INCLUDE "FONT.CH"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "msole.ch"
#INCLUDE "TBICONN.ch"
#INCLUDE "TOPCONN.CH"
//#include "MNTA295.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VED130   º Autor ³ Carlos Eduardo     º Data ³  19/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Alteracaode dados da ordem de produção                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  

User Function VED134

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aSizeAut	 := {}

Private cPerg   := "SC2"

Private aObjects :={},aPosObj  :={}
Private aSize    :=MsAdvSize()
Private aInfo    :={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
AADD(aObjects,{100,020,.T.,.F.,.F.})
AADD(aObjects,{100,100,.T.,.T.,.F.})
aPosObj:=MsObjSize(aInfo,aObjects)
aSizeAut	:= MsAdvSize(,.F.,100)	  


// Carrega dados da Ordem de produção
cNumOP 	:= SC2->C2_NUM
aSit	:= {"U=SUSPENSA","N=NORMAL"}
cSit    := SC2->C2_SIT
cPedVen	:= SC2->C2_PEDV2
cClient	:= SC2->C2_CLIENT2
cNomCli	:= SC2->C2_NOMCLI 
cLocal  := SC2->C2_LOCAL
DataBas := ctod("  /  /  ")
DBASEAT := ctod("  /  /  ")

/*cSIT := SC2->C2_CLIENTEcLoja := SC2->C2_LOJACLIcDesCli := cVend := SC5->C5_VEND1cDesVend := Posicione("SA3", 1, xFilial("SA3")+cVend, "A3_NOME")nComis := SC5->C5_COMIS1cTransp := SC5->C5_TRANSPcDesTrans := Posicione("SA4", 1, xFilial("SA4")+cTransp, "A4_NOME")cRedesp := SC5->C5_REDESPcDesRedes := Posicione("SA4", 1, xFilial("SA4")+cRedesp, "A4_NOME")nVlFrete := SC5->C5_FRETEcTpFrete := SC5->C5_TPFRETEaTpFrete := cMsgPad := SC5->C5_MENPAD   cMsgNF := SC5->C5_MENNOTA cMsgPed := SC5->C5_MENPED  nPBruto := SC5->C5_PBRUTO  nPesoL := SC5->C5_PESOL   nVolume1 := SC5->C5_VOLUME1 
cEspecie1 := SC5->C5_ESPECI1 */
    
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 0,0 TO (aSize[4]/15),(aSize[3]/5) OF oMainWnd
	DEFINE FONT oFnt NAME "Arial" Size 10,10 
	@ 020,110 SAY "Ordem Producao: " SIZE 60,10 OF oDlg PIXEL
	@ 020,155 MSGET cNumOP WHEN .F. SIZE  50,10 OF oDlg PIXEL  

	@ 035,110 SAY "Pedido: "  SIZE 60,10 OF oDlg PIXEL
	@ 035,155 MSGET cPedVen F3 "SC5" VALID fValPed("T") SIZE 50,10 OF oDlg PIXEL
	
	@ 050,110 SAY "Cliente: "  SIZE 60,10 OF oDlg PIXEL
	@ 050,155 MSGET cClient F3 "SA1" VALID fValPed("T") SIZE 50,10 OF oDlg PIXEL
	@ 050,220 MSGET cNomCli WHEN .T. SIZE 180,10 OF oDlg PIXEL  

	@ 065,110 SAY "Situação: "  SIZE 100,10 OF oDlg PIXEL
	@ 065,155 MSCOMBOBOX oSit VAR cSit ITEMS aSit Size 60,10 OF oDlg PIXEL 
	
	@ 065,220 SAY "Local: "  SIZE 100,10 OF oDlg PIXEL
	@ 065,290 GET cLocal Size 60,10 OF oDlg PIXEL 

	clocal:= SubStr(clocal,1,2)
	
	@ 080,110 Say "Data de Producao "     Size 044,008  COLOR CLR_HBLUE
	@ 080,155 Get DataBas     Size 066,010  //VALID ValidDaBs ( DataBas, @DataBas)         Size 066,010 

	
	@ 130,005 BUTTON "Ok" SIZE 40,10  OF oDlg PIXEL ACTION fGravar() 
	@ 130,050 BUTTON "Sair" SIZE 40,10 OF oDlg PIXEL ACTION oDlg:End()
 	ACTIVATE DIALOG oDlg CENTERED	                                ¸

Return
//Valida Pedido
Static Function fValPed()
	If Empty(cPedVen)
		cClient := ""
		Return .T.
	EndIf

	dbSelectArea("SC5")    
	dbSetOrder(1)
	dbGoTop()
	If !dbseek(xFilial("SC5")+cPedVen)
		Alert("Pedido não cadastrado")
		Return .F.
	EndIf
	cClient := SC5->C5_CLIENTE
	cLoja   := SC5->C5_LOJACLI
	cNomCli := Posicione("SA1", 1, xFilial("SA1")+cClient+cLoja, "A1_NOME")
    
Return .T.  

Static Function fGravar()               

cQuery := ''
cQuery += " UPDATE  "+retSqlName("SC2")
cQuery += " SET  C2_DTPRO 	= '"+dtos(Databas)+"' "
cQuery += ", C2_SIT 			= '"+cSit+"' "
cQuery += ", C2_PEDV2 		= '"+cPedVen+"' "
cQuery += ", C2_CLIENT2 		= '"+cClient+"' "
cQuery += ", C2_NOMCLI 		= '"+cNomCli+"' "
cQuery += " WHERE C2_NUM 	= '"+cNumOP+"' "
cQuery += " AND C2_LOCAL 	= '"+cLocal+"' "               
cQuery += " AND C2_FILIAL	= '"+XFILIAL("SC2")+"' "
cQuery += " AND D_E_L_E_T_ 	= '' "

TCSQLEXEC(cQuery)

oDlg:End()  
 
Return                   

Static Function ValidDaBs ( DataBas, DbaseAt)         

Local lRet		:= .T.
dBaseAt := ctod("  /  /  ")
@ 031,051 Get Dbaseat              Size 066,010
dBaseAt := DataBas + 364
@ 031,051 Get Dbaseat              Size 066,010
Return( lRet )


