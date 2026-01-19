#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA110OK  ºAutor  ³Cesar Chena         º Data ³  01/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada na inclusao de Solicitacao de Compras     º±±
±±º          ³ para inclusao de dados adicionais                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function mta110ok()
                                         
Local oDlg := NIL                       
c_Alias    := Alias()
n_Order    := Indexord()
n_Recno    := Recno()
l_Ret      := .T.

/*  
	AAdd( aObjects, { 0,    25, .T., .F. })
	AAdd( aObjects, { 100, 100, .T., .T. })
	AAdd( aObjects, { 0,    3, .T., .F. })	
	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 2, 2 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,{{10,35,100,135,205,255},{10,45,105,145,225,265,210,255}})
	DEFINE MSDIALOG oDlg TITLE "Solicita‡„o de Compras" From aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL		//"Solicita‡„o de Compras"

	@ 14,aPosGet[1,1] 	SAY "N£mero" of oDlg PIXEL SIZE 20,09	//"&N£mero"
	@ 13,aPosGet[1,2] 	MSGET cA110Num  	Picture PesqPict("SC1","C1_NUM") When .F. of oDlg PIXEL SIZE 20,10

	@ 14,aPosGet[1,3] 	SAY "Solicitante" of oDlg PIXEL SIZE 31,9	//"&Solicitante"
	@ 13,aPosGet[1,4] 	MSGET cSolic  		Picture PesqPict("SC1","C1_SOLICIT") When .F. SIZE 55,10 of oDlg PIXEL

	@ 14,aPosGet[1,5] 	SAY "&Data de Emiss„o" of oDlg PIXEL SIZE 45,9 //"&Data de Emiss„o"
	@ 13,aPosGet[1,6] 	MSGET dA110Data  	Picture PesqPict("SC1","C1_EMISSAO") When .F. SIZE 45,10 of oDlg PIXEL
	If ! __lPyme
		@ 28,aPosGet[2,1] 	SAY "&Unid. Requis." of oDlg PIXEL		//"&Unid. Requis."
		@ 27,aPosGet[2,2]		MSGET cUnidReq  	Picture PesqPict("SC1","C1_UNIDREQ") 	When .F. of oDlg PIXEL

		@ 28,aPosGet[2,3] 	SAY "&Cod. Comprador"	of oDlg PIXEL	//"&Cod. Comprador"
		@ 27,aPosGet[2,4]		MSGET cCodCompr 	Picture PesqPict("SC1","C1_CODCOMP")	When .F. of oDlg PIXEL
	EndIf
	If SC1->(FieldPos("C1_NATUREZ")) > 0
		@ 28,aPosGet[2,5]+38 SAY Alltrim(RetTitle("C1_NATUREZ"))	 Of oDlg PIXEL	SIZE 45,10	//"&Cod. Comprador"
		@ 27,aPosGet[2,6]+18 MSGET cCodNatu F3 CpoRetF3("C1_NATUREZ") Picture PesqPict("SC1","C1_NATUREZ") When .F. Of oDlg PIXEL SIZE 35,10
		@ 28,aPosGet[2,7]-55 SAY "Filial p/ Entrega" OF oDlg PIXEL SIZE 050,015 //"Filial p/ Entrega"
		@ 27,aPosGet[2,8]-66 MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
			Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 019,006
	Else
		@ 28,aPosGet[2,7] SAY "Filial p/ Entrega" OF oDlg PIXEL SIZE 050,015 //"Filial p/ Entrega"
		@ 27,aPosGet[2,8] MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
			Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 019,006
	EndIf
        @ 28,aPosGet[2,9] 	SAY "OBS"	of oDlg PIXEL	//"Observacoes"
		@ 27,aPosGet[2,10]	MSGET cA110obs2	Picture PesqPict("SC1","C1_OBS2")	When .F. of oDlg PIXEL
	oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"A110LinOk","A110TudOk","",.F.)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},, aBut110)
*/

If INCLUI

	_cNumSol  := CA110NUM  //M->C1_NUM  // Numero da SC
	_cProjeto := ""           // Cliente/Projeto
	_cLocentr := ""           // Local de Entrega
	_dDtEntOb := Ctod("")     // Data de Entrega dos Produtos na Obra
	_cObserv  := ""           // Observacao
	_cTipVend := ""           // Tipo da Venda (1=Rust,2=Resinar)
	_aTipVend := {"Rust","Resinar"}           // Tipo da Venda (1=Rust,2=Resinar)
	_cTransp  := ""           // Transportadora
	_cTipoSC  := ""           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	_aTipoSC  := {"Total","Parcial","Adicional"}           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	cTitulo   := OemToAnsi("Complemento de Solicitação de Compra")

	//Criacao da interface

	DEFINE DIALOG oDlg FROM 260,180 TO 550,600 TITLE cTitulo OF oDlg PIXEL
//	@ 005,010 TO 080,150 LABEL "" OF oDlg PIXEL
	
	@ 110,120 To 490,800 Dialog oDlg Title OemToAnsi("Complemento de Solicitação de Compra")
	
	@ 015,010 To 0225,330 Title OemToAnsi("Informe os dados abaixo:")
	
	@ 025,015 Say OemToAnsi("Número:")   Size 25,8 PIXEL
	@ 025,055 Say _cNumSol   Size 35,8  PIXEL
	
	@ 040,015 Say OemToAnsi("Projeto:")     Size 25,8  PIXEL
	@ 040,055 Get _cProjeto  Size 76,10  PIXEL Picture "@!"
	
	@ 055,015 Say OemToAnsi("Local de entrega:") Size 55,8  PIXEL
	@ 055,055 Get _cLocentr  Size 76,10  PIXEL Picture "@!"
	
	@ 070,015 Say OemToAnsi("Data entrega na Obra:") Size 75,8  PIXEL
	@ 070,055 Get _dDtEntOb  Size 76,10  PIXEL Picture "@D"
   	
	@ 085,015 Say OemToAnsi("Venda por:") Size 75,8  PIXEL
	@ 085,055 ComboBox _cTipVend Items _aTipVend Size 80,08 PIXEL

	@ 100,015 Say OemToAnsi("Tranportadora:") Size 55,8 PIXEL
	@ 100,055 Get _cTransp  Size 76,10  PIXEL Picture "@!"

	@ 115,015 Say OemToAnsi("Tipo de solicitação:") Size 75,8  PIXEL
	@ 115,055 ComboBox _cTipoSC Items _aTipoSC Size 80,08 PIXEL

	@ 130,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
	@ 130,055 Get _cObserv  Size 276,70 PIXEL

	// Botoes
	@ 190,255 BmpButton Type 1 Action (U_GravaSZ6(),Close(oDlg))
	@ 190,290 BmpButton Type 2 Action (U_SZ6Sai(),Close(oDlg))

	// Ativa Dialog
	Activate Dialog oDlg Centered

Elseif ALTERA

Elseif EXCLUI

Elseif

Endif

Return .t.


User Function GravaSZ6

DBSELECTAREA("SZ6")
DBSETORDER(1)
If INCLUI
	IF !dbseek(xfilial("SZ6")+_cNumSol)
		RECLOCK("SZ6",.t.)
		SZ6->Z6_NUM     := _cNumSol
		SZ6->Z6_PROJETO := 	_cProjeto
		SZ6->Z6_LOCENTR := _cLocentr
		SZ6->Z6_DTENTOB := _dDtEntOb
		SZ6->Z6_TIPVEND := _cTipVend
		SZ6->Z6_TRANSP  := _cTransp
		SZ6->Z6_TIPOSC  := _cTipoSC
		MSMM( _cObserv,,,M->Z6_OBSERV,1,,,"SZ6","Z6_OBSERV")	
		MSUNLOCK()
		DBCOMMIT()
	endif
ElseIf ALTERA
	IF dbseek(xfilial("SZ6")+_cNumSol)
		RECLOCK("SZ6",.F.)
		SZ6->Z6_PROJETO := 	_cProjeto
		SZ6->Z6_LOCENTR := _cLocentr
		SZ6->Z6_DTENTOB := _dDtEntOb
		SZ6->Z6_TIPVEND := _cTipVend
		SZ6->Z6_TRANSP  := _cTransp
		SZ6->Z6_TIPOSC  := _cTipoSC
		MSMM( _cObserv,,,M->Z6_OBSERV,1,,,"SZ6","Z6_OBSERV")	
		MSUNLOCK()
		DBCOMMIT()
	endif
ElseIf EXCLUI
	IF dbseek(xfilial("SZ6")+_cNumSol)
		RECLOCK("SZ6",.F.)
		SZ6->(dbDelete())
		MSUNLOCK()
		DBCOMMIT()
	endif
endif

return

User Function SZ6Sai

Dbselectarea(c_Alias)
Dbsetorder(n_Order)
Dbgoto(n_Recno)
                 
Return 