#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณTesGaia   ณ Autor ณ Julio Jacovenko       ณ Data ณ19/08/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLocacao   ณ Fab. de Software ณContato ณ jacovenko@microsigars.com.br   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAplicacao ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista Resp.ณ  Data  ณ Bops ณ Manutencao Efetuada                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function TelLeiTanque(coque,aTabela)
// Variaveis Locais da Funcao
Local oGet1
Local oGet2
Local oGet3             



// Variaveis da Funcao de Controle e GertArea/RestArea
Local _aArea   		:= {}
Local _aAlias  		:= {}

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

Private nqtdapu:=0
Private nqtddif:=0
Private oSay1
Private oSay2                   
Private oSay3
Private oSay4
Private cMOdo:=cOque
Private oDlg

Private cGet1	 := Space(15)
Private cGet2	 := Space(02)
Private nGet3	 := 0
Private cCodSis  :=''
Private cDescPro :=''

 


Private aZFA:={}
Private aZFA:={ZFA_FILIAL,;
          ZFA_DTALEI,;
          ZFA_ARMAZE,;   //ZFA_ARMAZEM,;
          ZFA_DESARM,;
          ZFA_CODIGO,;
          ZFA_DESPRO,;
          ZFA_QTDLID,;
          ZFA_QTDAPU,;
          ZFA_QTDDIF,;
          ZFA_CODSIS,;
          ZFA_DTAGRV,;
          ZFA_USRGRV,;
          ZFA_DTAALT,;
          ZFA_USRALT,;
          ZFA_DATAVA} 



/////////////////////////////////////ESTA ROTINA SO TRABALHA NESTES MODOS///////////////////
if cMODO=='I'
   //ALERT("INCLUSAO")
   cTEXTOCAB:="IPS - Cadastro Leitura de Tanques - INCLUSAO "
   nQTDAPU:="Qtd.Apurada"
   nQTDDIF:="Dif.Apurada"
ElseIf cMODO=='A'       
   
   IF aZFA[15]<>CTOD("  /  /  ")
	   cTEXTOCAB:="IPS - Cadastro Leitura de Tanques - ALTERACAO - Vencido:"+DTOC(aZFA[15])
   ELSE                                                               
	   cTEXTOCAB:="IPS - Cadastro Leitura de Tanques - ALTERACAO"
   ENDIF

   //ALERT("ALTERACAO")
   ALERT(LEN(aZFA))
   cGet1:=aZFA[5]
   cGet2:=aZFA[3]   
   nGet3:=aZFA[7]  
   nQTDAPU:=ZFA_QTDAPU
   nQTDDIF:=ZFA_QTDDIF
Else
   ALERT("....CHAMADA INVALIDA...")
   RETURN NIL   
EndIf                




//DEFINE MSDIALOG oDlg TITLE cTEXTOCAB FROM C(178),C(181) TO C(548),C(967) PIXEL
DEFINE MSDIALOG oDlg TITLE "IPS - Cadastro Leitura de Tanques" FROM C(178),C(181) TO C(548),C(833) PIXEL
                         
// Defina aqui a chamada dos Aliases para o GetArea
CtrlArea(1,@_aArea,@_aAlias,{"ZFA","SB1","SB2","ZZ1"}) // GetArea



	@ C(013),C(005) Say "Cod.Produto:" Size C(034),C(007) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(013),C(042) MsGet oGet1 Var cGet1 F3 "SB1B" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(013),C(108) Say oSAY3 PROMPT Posicione("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC") Size C(146),C(008) COLOR CLR_BLACK PICTURE "@!" PIXEL OF oDlg
	@ C(025),C(055) MsGet oGet2 Var cGet2 F3 "ZZ1" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(026),C(005) Say "Armazem/Tanque:" Size C(045),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(026),C(122) Say oSAY4 PROMPT Posicione("ZZ1",1,XFILIAL("ZZ1")+cGet2,"ZZ1_DESCRI")Size C(144),C(008) COLOR CLR_BLACK PICTURE "@!" PIXEL OF oDlg
	@ C(041),C(032) MsGet oGet3 Var nGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 999,999,999.99" PIXEL OF oDlg
	@ C(042),C(005) Say "Qtd.Lida:" Size C(023),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(042),C(100) Say "Qtd.Apurada:" Size C(032),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(042),C(136) Say "Qtd.Apurada" Size C(033),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(043),C(174) Say "Dif.Apurada:" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(043),C(214) Say "Dif.Apurada" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg


	@ C(042),C(136) SAY oSay1 VAR nQTDAPU  Size C(031),C(008) COLOR CLR_BLACK PICTURE "@E 9,999,999.99" PIXEL OF oDlg
	@ C(043),C(214) SAY oSay2 VAR nQTDDIF  Size C(031),C(008) COLOR CLR_BLACK PICTURE "@E 9,999,999.99" PIXEL OF oDlg

	//@ C(042),C(136) SAY oSay1 PROMPT nQTDAPU  Size C(031),C(008) COLOR CLR_BLACK PICTURE "@E 999,999,999.99" PIXEL OF oDlg
	//@ C(043),C(214) SAY oSay2 PROMPT nQTDDIF  Size C(031),C(008) COLOR CLR_BLACK PICTURE "@E 999,999,999.99" PIXEL OF oDlg


/*
	// Cria Componentes Padroes do Sistema
	@ C(013),C(005) Say "Cod.Prod.:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(013),C(032) MsGet oGet1 Var cGet1 F3 "SB1B" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(013),C(098) Say Posicione("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC") Size C(146),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(025),C(032) MsGet oGet2 Var cGet2 F3 "ZZ1" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(026),C(005) Say "Armazem:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(026),C(098) Say "Descri็ใo do Armazem" Size C(144),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(041),C(032) MsGet oGet3 Var nGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 999,999,999.99" PIXEL OF oDlg
	@ C(042),C(005) Say "Qtd.Lida:" Size C(023),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(042),C(099) Say "Qtd.Apurada" Size C(034),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(042),C(144) Say "Dif.Apurada" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg
*/






	DEFINE SBUTTON FROM C(162),C(084) TYPE 1 ENABLE OF oDlg Action(FGRAVAR(),FLIMPA()) //oDlg:End() )
    DEFINE SBUTTON FROM C(162),C(170) TYPE 2 ENABLE OF oDlg Action(oDlg:End())	
	//DEFINE SBUTTON FROM C(162),C(249) TYPE 2 ENABLE OF oDlg Action(oDlg:End())

	//Cria ExecBlocks dos Componentes Padroes do Sistema
                                   

	oGet3:bValid     := {|| fValida(cGet1,cGet2,nGet3)}




CtrlArea(2,_aArea,_aAlias) // RestArea

ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ   C()   ณ Autores ณ Norbert/Ernani/Mansano ณ Data ณ10/05/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Funcao responsavel por manter o Layout independente da       ณฑฑ
ฑฑณ           ณ resolucao horizontal do Monitor do Usuario.                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		nTam *= 0.8
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
		nTam *= 1
	Else	// Resolucao 1024x768 e acima
		nTam *= 1.28
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTratamento para tema "Flat"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf
	EndIf
Return Int(nTam)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CtrlArea บ Autor ณRicardo Mansano     บ Data ณ 18/05/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออุออออออออัอออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบLocacao   ณ Fab.Tradicional  ณContato ณ mansano@microsiga.com.br       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออฯออออออออฯออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDescricao ณ Static Function auxiliar no GetArea e ResArea retornando   บฑฑ
ฑฑบ          ณ o ponteiro nos Aliases descritos na chamada da Funcao.     บฑฑ
ฑฑบ          ณ Exemplo:                                                   บฑฑ
ฑฑบ          ณ Local _aArea  := {} // Array que contera o GetArea         บฑฑ
ฑฑบ          ณ Local _aAlias := {} // Array que contera o                 บฑฑ
ฑฑบ          ณ                     // Alias(), IndexOrd(), Recno()        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ // Chama a Funcao como GetArea                             บฑฑ
ฑฑบ          ณ P_CtrlArea(1,@_aArea,@_aAlias,{"SL1","SL2","SL4"})         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ // Chama a Funcao como RestArea                            บฑฑ
ฑฑบ          ณ P_CtrlArea(2,_aArea,_aAlias)                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nTipo   = 1=GetArea / 2=RestArea                           บฑฑ
ฑฑบ          ณ _aArea  = Array passado por referencia que contera GetArea บฑฑ
ฑฑบ          ณ _aAlias = Array passado por referencia que contera         บฑฑ
ฑฑบ          ณ           {Alias(), IndexOrd(), Recno()}                   บฑฑ
ฑฑบ          ณ _aArqs  = Array com Aliases que se deseja Salvar o GetArea บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAplicacao ณ Generica.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CtrlArea(_nTipo,_aArea,_aAlias,_aArqs)
Local _nN
	// Tipo 1 = GetArea()
	If _nTipo == 1
		_aArea   := GetArea()
		For _nN  := 1 To Len(_aArqs)
			DbSelectArea(_aArqs[_nN])
			AAdd(_aAlias,{ Alias(), IndexOrd(), Recno()})
		Next
	// Tipo 2 = RestArea()
	Else
		For _nN := 1 To Len(_aAlias)
			DbSelectArea(_aAlias[_nN,1])
			DbSetOrder(_aAlias[_nN,2])
			DbGoto(_aAlias[_nN,3])
		Next
		RestArea(_aArea)
	Endif
Return Nil


STATIC FUNCTION fValida(cCOD,cARM,nLei)
Local cLocPad:=CARM
Local Ddata:=DDataBase
Local aQtd:={} 
Public nqtdapu
Public nqtddif



//Processa( { || U_FT0009_C() }, OemToAnsi(" Processando..." ))   
NESTOQUE:=U_VEEST(cCOD,cLocPad,DTOC(dData))
NDIF    :=u_DifApur(nLei,nEstoque)

aadd(aQtd,{nestoque,ndif})

nqtdapu:=aQTD[1][1]
nqtddif:=aQTD[1][2]

	//@ C(042),C(099) oSay1 PROMPT NQTDDIF Size C(034),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(042),C(144) oSay1 PROMPT NQTDAPU Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg
oSay1:SETtext(NQTDAPU) 

IF NQTDDIF<=0
	oSay2:SETCOLOR(CLR_RED) ///IMPRIME EM VERMELHO
	oSay2:SETtext(NQTDDIF)
ELSE
	oSay2:SETCOLOR(CLR_BLACK)  ///IMPRIME EM PRETO
	oSay2:SETtext(NQTDDIF)
ENDIF

oSAY1:Refresh()
oSAY2:Refresh()

cCODSIS:=''

IF NQTDAPU==0
   ///AQUI TRATO CODIGO DO SISTEMA....
   ///BUSCA NO B2 QUAL PRODUTO TEM APONTADO PARA O ALMOX
   cAREA:=GetArea()      
   
   /*
   cQuery:=""
   cQUERY:=cQuery+"SELECT B2_FILIAL,B2_COD,B2_LOCAL FROM SB2990 "
   cQUERY:=cQuery+"WHERE B2_LOCAL='"+CLOCPAD+"' AND "
   cQUERY:=cQuery+"B2_FILIAL='"+XFILIAL("SB2")+"' AND D_E_L_E_T_<>'*'"
     
   cQuery := ChangeQuery(cQuery)
   cTrab := "TRB1"
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTrab,.T.,.T.)
   //TCSetField('TRB1','G1_QUANT' ,'N',13,4)
   */
   
  BEGINSQL ALIAS 'TRB1'
	SELECT B2_FILIAL,B2_COD,B2_LOCAL FROM %table:SB2% SB2
	WHERE
	B2_FILIAL=%xfilial:SB2% AND
	B2_LOCAL=%exp:cLOCPAD% AND
	SB2.D_E_L_E_T_ <> '*' 
  ENDSQL    
   
   
   
   DBSELECTAREA("TRB1")
   DBGOTOP()
   DO WHILE !EOF()
      cCODSIS:=TRB1->B2_COD
      TRB1->(DBSKIP())
   ENDDO                                   
   
   DBSELECTAREA("TRB1")
   DBCLOSEAREA()
   
   RESTAREA(cAREA)
   
   IF CCODSIS='' //.OR. CCODSIS==CCOD         
      ALERT("NAO ENCONTROU CODIGO SISTEMA PARA O ARMAZEM "+CLOCPAD)
   ELSE                                                            
      ALERT("PARA O ARMAZEM APONTADO : "+CLOCPAD+"  ENCONTREI O CODIGO: "+CCODSIS)
   ENDIF
   ///
ENDIF



RETURN .T.
          



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFGRAVAR   บAutor  ณMicrosiga           บ Data ณ  08/19/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION FGRAVAR()
Private  cCod:=RETCODUSR()
          
cNome := UsrFullName(cCod) //Retorna o Nome completo do usuแrio
	

//ALERT(XFILIAL("ZFA")+cGET1+DTOS(DDATABASE)+cGET2)

cArea:=GETAREA()  
DBSELECTAREA("ZFA")
IF DBSEEK(XFILIAL("ZFA")+cGET1+DTOS(DDATABASE)+cGET2)  .AND. CMODO=='I'
   ALERT(ALLTRIM(cNome)+", Ja existe leitura deste produto/armazem neste dia"+CHR(13)+;
         "Favor entrar em modo alteracao para efetuar esta leitura."+chr(13)+;
         "Esta a็ใo nใo sera gravada!")
   RETURN .F.
ENDIF
RESTAREA(cAREA)   


DTAALT:=CTOD("  /  /  ")
USRALT:=''

///////QUANDO EXCLUIR, FAZ COMO ALTERACAO
///////MAS NAO INCLUI NENHUM
///////E GRAVA NO CAMPO ZFA_DTAEXL A DATABASE


If cmodo=='I'    
   lmodo:=.T.
   DTAALT:=CTOD("  /  /  ")
   USRALT:=''
elseif cmodo=='A'

      IF aZFA[15]<>CTOD("  /  /  ")
        MSGALERT("ITEM NAO PODE SER GRAVADO (ALTERADO). JA ESTA COM VALIDADE!","CLIQUE EM CANCELAR!!!","JA COM VALIDADE")
        RETURN
      ENDIF  
   lmodo:=.F.
   //Primeiro grava os dados que ja tenha na matriz
   //somente colocando a data de validade com ddatabase
   IF RECLOCK("ZFA",lmodo)
	   ZFA_DTAALT:=DDATABASE
	   ZFA_USRALT:=cNOME
	   ZFA_DATAVA:=DDATABASE
   ENDIF
   MSUNLOCK() 
   lmodo:=.T.
endif



IF RECLOCK("ZFA",lmodo)
   ZFA_FILIAL:=XFILIAL("ZFA")
   ZFA_DTALEI:=DDATABASE         ///VER SE HE ISTO MESMO
   ZFA_ARMAZE:=cGet2
   ZFA_DESARM:=Posicione("ZZ1",1,XFILIAL("ZZ1")+cGet2,"ZZ1_DESCRI") //DESCRICAO DO ARMAZEM
   ZFA_CODIGO:=cGet1
   ZFA_DESPRO:=Posicione("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC")//'DESCRICAO DO PRODUTO'
   ZFA_QTDLID:=nGet3
   ZFA_QTDAPU:=nqtdapu
   ZFA_QTDDIF:=nqtddif
   ZFA_CODSIS:=CCODSIS
   ZFA_DTAGRV:=DDATABASE
   ZFA_USRGRV:=cNome
   ZFA_DTAALT:=DTAALT   //CTOD('  /  /  ')
   ZFA_USRALT:=USRALT
   ZFA_DATAVA:=CTOD('  /  /  ')
EndIf
MsUnlock()





//MSGALERT("..GRAVOU..")

RETURN NIL               



/*
///////////ATENCAO.....
SE O RETORNO DO CALEST FOR IGUAL A ZERO
TENHO QUE BUSCAR QUAL CODIGO ESTA APONTADO PARA AQUELE
ALMOXARIFADO...ONDE BUSCAR TEM QUE VER...
SE NAO ACHAR ALIMENTA O CAMPO COD SISTEMA EM BRANCO, CASO CONTRARIO
GRAVA O CODIGO ACHADO NO CAMPO COD SISTEMA.



*/                           


STATIC FUNCTION FLIMPA()
  cGet1:=SPACE(15)
  cGet2:=SPACE(2)
  nGet3:=0
  oSay1:SETtext('')
  oSay2:SETtext('')
  oSay3:SETtext('')
  oSay4:SETtext('')

  oDlg:Refresh()
  
RETURN .T.