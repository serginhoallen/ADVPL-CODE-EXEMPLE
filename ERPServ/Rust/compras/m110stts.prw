#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ M110STTS ºAutor  ³Cesar Chena         º Data ³  01/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada na inclusao de Solicitacao de Compras     º±±
±±º          ³ para inclusao de dados adicionais                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function M110STTS()
                                         
oDlg := NIL                   
_cObserv   := ""	//Descricao do memo	
aArea      := GetArea() 
cAlias    := Alias()
nOrder    := Indexord()
nRecno    := Recno()
lRet      := .T.

If SM0->M0_CODIGO != "01"
     Return
Endif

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

	_cNumSol  := CA110NUM  			//M->C1_NUM  // Numero da SC
	_cProjeto := space(50)           // Cliente/Projeto
	_cLocentr := space(50)           // Local de Entrega
	_dDtEntOb := Ctod("")     	     // Data de Entrega dos Produtos na Obra
	_cTipVend := space(7)            // Tipo da Venda (1=Rust,2=Resinar)
	_aTipVend := {"Rust","Resinar"}  // Tipo da Venda (1=Rust,2=Resinar)
	_cTransp  := space(50)           // Transportadora
	_cTipoSC  := ""                  // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	_aTipoSC  := {"Total","Parcial","Adicional"}           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	cTitulo   := OemToAnsi("Dados Adicionais da Solicitação de Compra")

	//Criacao da interface

	DEFINE DIALOG oDlg FROM 110,120 TO 550,790 TITLE cTitulo OF oDlg PIXEL
	//	@ 005,010 TO 080,150 LABEL "" OF oDlg PIXEL
	
//	@ 110,120 To 550,790 Dialog oDlg Title OemToAnsi("Dados Adicionais da Solicitação de Compra")
	
	@ 005,005 To 0217,330 Title OemToAnsi("Informe os dados abaixo:")
	
	@ 020,015 Say OemToAnsi("Sol.compra número:")   Size 70,8 PIXEL
	@ 019,070 Say _cNumSol   Size 35,8  PIXEL
	
	@ 035,015 Say OemToAnsi("Projeto/obra:")     Size 70,8  PIXEL
	@ 034,070 Get _cProjeto  Size 180,10  PIXEL Picture "@!"
	
	@ 050,015 Say OemToAnsi("Local de entrega:") Size 70,8  PIXEL
	@ 049,070 Get _cLocentr  Size 180,10  PIXEL Picture "@!"
	
	@ 065,015 Say OemToAnsi("Data de entrega:") Size 75,8  PIXEL
	@ 064,070 Get _dDtEntOb  Size 76,10  PIXEL Picture "@D"
   	
	@ 080,015 Say OemToAnsi("Empresa vendedora:") Size 75,8  PIXEL
	@ 079,070 ComboBox _cTipVend Items _aTipVend Size 80,08 PIXEL

	@ 095,015 Say OemToAnsi("Transportadora:") Size 70,8 PIXEL
	@ 094,070 Get _cTransp  Size 180,10  PIXEL Picture "@!"

	@ 110,015 Say OemToAnsi("Tipo de solicitação:") Size 75,8  PIXEL
	@ 109,070 ComboBox _cTipoSC Items _aTipoSC Size 80,08 PIXEL

	@ 125,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
	@ 124,070 GET _oObserv VAR _cObserv OF oDlg MEMO SIZE 250,70 Pixel

	// Botoes
	@ 200,255 BmpButton Type 1 Action (GravaSZ6(),SZ6Sai())
	@ 200,290 BmpButton Type 2 Action (SZ6Sai())

	// Ativa Dialog
	Activate Dialog oDlg Centered

Elseif ALTERA

	_cNumSol  := SC1->C1_NUM         // Numero da SC

	DbSelectArea("SZ6")
	DbSetOrder(1)
	IF dbseek(xfilial("SZ6")+_cNumSol)

		_cProjeto := SZ6->Z6_PROJETO     // Cliente/Projeto
		_cLocentr := SZ6->Z6_LOCENTR     // Local de Entrega
		_dDtEntOb := SZ6->Z6_DTENTOB     // Data de Entrega dos Produtos na Obra
		_cTipVend := SZ6->Z6_TIPVEND     // Tipo da Venda (1=Rust,2=Resinar)
		If _cTipVend = "1"
			_aTipVend := {"Rust","Resinar"} 
		Elseif _cTipVend = "2"
			_aTipVend := {"Resinar","Rust"} 		
		Endif
		_cTransp  := SZ6->Z6_TRANSP      // Transportadora
		_cTipoSC  := SZ6->Z6_TIPOSC      // Tipo da SC (T=Total,P=Parcial,A=Adicional)
    	If _cTipoSC = "T"
			_aTipoSC  := {"Total","Parcial","Adicional"}  
		Elseif _cTipoSC = "P"
			_aTipoSC  := {"Parcial","Total","Adicional"}  
		Elseif _cTipoSC = "A"
			_aTipoSC  := {"Adicional","Total","Parcial"}  
		Endif
		_cObserv  := MSMM(SZ6->Z6_OBSERV,,,,3)    // Observacao	
	
		cTitulo   := OemToAnsi("Dados Adicionais da Solicitação de Compra")
	
		//Criacao da interface
	
		DEFINE DIALOG oDlg FROM 110,120 TO 550,790 TITLE cTitulo OF oDlg PIXEL
		
		@ 005,005 To 0217,330 Title OemToAnsi("Informe os dados abaixo:")
		
		@ 020,015 Say OemToAnsi("Sol.compra número:")   Size 70,8 PIXEL
		@ 019,070 Say _cNumSol   Size 35,8  PIXEL
		
		@ 035,015 Say OemToAnsi("Projeto/obra:")     Size 70,8  PIXEL
		@ 034,070 Get _cProjeto  Size 180,10  PIXEL Picture "@!"
	
		@ 050,015 Say OemToAnsi("Local de entrega:") Size 70,8  PIXEL
		@ 049,070 Get _cLocentr  Size 180,10  PIXEL Picture "@!"
	
		@ 065,015 Say OemToAnsi("Data de entrega:") Size 75,8  PIXEL
		@ 064,070 Get _dDtEntOb  Size 76,10  PIXEL Picture "@D"
	   	
		@ 080,015 Say OemToAnsi("Empresa vendedora:") Size 75,8  PIXEL
		@ 079,070 ComboBox _cTipVend Items _aTipVend Size 80,08 PIXEL
	
		@ 095,015 Say OemToAnsi("Transportadora:") Size 70,8 PIXEL
		@ 094,070 Get _cTransp  Size 180,10  PIXEL Picture "@!"
	
		@ 110,015 Say OemToAnsi("Tipo de solicitação:") Size 75,8  PIXEL
		@ 109,070 ComboBox _cTipoSC Items _aTipoSC Size 80,08 PIXEL
	
		@ 125,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
		@ 124,070 GET _oObserv VAR _cObserv OF oDlg MEMO SIZE 250,70 Pixel
	
		// Botoes
		@ 200,255 BmpButton Type 1 Action (GravaSZ6(),SZ6Sai())
		@ 200,290 BmpButton Type 2 Action (SZ6Sai())

		// Ativa Dialog
		Activate Dialog oDlg Centered
	
	Endif

Elseif !INCLUI .AND. !ALTERA

	_cNumSol  := SC1->C1_NUM  // Numero da SC

	DbSelectArea("SZ6")
	IF dbseek(xfilial("SZ6")+_cNumSol)

		//msgstop("Exclui "+SC1->C1_NUM)

		RECLOCK("SZ6",.F.)
		// DELETA OBSERVACAO MEMO
		SZ6->(dbDelete())
		MSMM(_cNumSol,,,,2)
		MSUNLOCK()
	endif

Endif

Return(NIL)


Static Function GravaSZ6

DBSELECTAREA("SZ6")
DBSETORDER(1)
If INCLUI
	IF !dbseek(xfilial("SZ6")+_cNumSol)
		RECLOCK("SZ6",.t.)
		SZ6->Z6_FILIAL  := xFilial("SZ6")
		SZ6->Z6_NUM     := _cNumSol
		SZ6->Z6_PROJETO := 	_cProjeto
		SZ6->Z6_LOCENTR := _cLocentr
		SZ6->Z6_DTENTOB := _dDtEntOb
		SZ6->Z6_TIPVEND := iif(_cTipVend="Rust","1","2")
		SZ6->Z6_TRANSP  := _cTransp
		SZ6->Z6_TIPOSC  := _cTipoSC
		MSMM(_cNumSol,,,_cObserv,1,,,"SZ6","Z6_OBSERV")                     
//		MSMM(AD8->AD8_CODMEM,,,aCols[nCntFor][nPMemo],1,,,"AD8","AD8_CODMEM")		
		MSUNLOCK()
	endif
ElseIf ALTERA
	IF dbseek(xfilial("SZ6")+_cNumSol)
		RECLOCK("SZ6",.F.)   
		SZ6->Z6_PROJETO := 	_cProjeto
		SZ6->Z6_LOCENTR := _cLocentr
		SZ6->Z6_DTENTOB := _dDtEntOb
		SZ6->Z6_TIPVEND := iif(_cTipVend="Rust","1","2")
		SZ6->Z6_TRANSP  := _cTransp
		SZ6->Z6_TIPOSC  := _cTipoSC
		MSMM(_cNumSol,,,_cObserv,1,,,"SZ6","Z6_OBSERV")
		MSUNLOCK()
	endif
endif

Return

Static Function SZ6Sai
                 
Close(oDlg)                        
RestArea(aArea)
Dbselectarea(cAlias)
Dbsetorder(nOrder)
Dbgoto(nRecno)
                 
Return(NIL)

