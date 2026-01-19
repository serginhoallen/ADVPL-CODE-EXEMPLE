#Include 'Protheus.ch'
#include "rwmake.ch"
#include "topconn.ch"
#include "colors.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB111FAT  ºAutor  ³Diego Peruzzo       º Data ³  15/06/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Montagem/Desmontagem de Cargas.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//Alterações - 15/09/2015 - Bruno Silva TOTVS RS Serra
//Adicionado campo F2_CARGATR e C9_CARGATR para armazenar transportadora selecionada na montagem.
//Ajustada rotina de desmontagem de carga.

User Function FB202FAT()

	Local _aAreaSC5 	:= SC5->(GetArea())
	Local _aAreaSC6 	:= SC6->(GetArea())
	Local _aAreaSC9 	:= SC9->(GetArea())
	Local _lConf 		:= .F.
	Local _cTitle 		:= ""
	Local _oFont13		:= TFont():New( "Arial",,13,,.F.,,,,,.f. )
	Local _oFont13N	:= TFont():New( "Arial",,13,,.T.,,,,,.f. )
	Local _oFont14		:= TFont():New( "Arial",,14,,.F.,,,,,.f. )
	Local _oFont14N	:= TFont():New( "Arial",,14,,.T.,,,,,.f. )
	Local _aPosObj   	:= {	{002,002,299,013},;
		{017,002,299,216},;
		{235,002,299,014},;
		{002,002,297,214}}
	Local _aItems  	:= {" ","M=Monta Carga","D=Desmonta Carga"}
	Private _oCombo1
	Private _cCombo1 	:= " "
	Private oSay1
	Private oTGet1
	Private _cGet1 	:= Space(06)
	Private oSay2
	Private oTGet2
	Private _cGet2		:= Space(06)
	Private _xPed 		:= {}
	Private _xDel 		:= {}
	Private _xCarga	:= ""
	Private _xTransp	:= ""
	Private _xMonDes	:= ""
	Private _NomeTrans:= ""
	Private _WPESO		:= 0
	Private _WPESOB	:= 0
	Private _xVLMER	:= 0
	Private _FLAG		:= ""
	Private _WQTDE		:= 0
	Private _SALDO		:= 0
	Private _GRV    	:= .F.
	Private _xTpMens	:= ""
	Private _aDados 	:= {}

	DbSelectArea("SC9")

	_aYesFields := {"F2_CHVNFE"}
	aHeadSC5 := U_GeraHead ("SF2",.t.,,_aYesFields,.T.)
	
	_aYesFields := {"C9_NFISCAL","C9_SERIENF","C9_CLIENTE","C9_LOJA","C9_MNOMCLI"}
	aHeadSC52 := U_GeraHead ("SC9",.t.,,_aYesFields,.T.)
	For _xi := 1 to Len(aHeadSC52)
		aADD(aHeadSC5,aClone(aHeadSC52[_xi]))
	next
	/*
	aColsSC5 := u_GeraCols ("SC9", ;  // Alias
							1, ;  // Indice
							xfilial ("SC9"), ;  // Seek inicial
							".f.", ;
							aHeadSC5)  // aHeader
	*/
	//U_ShowArray(aHeadSC5)
	
	aColsSC5 := {{"","","","","","",.F.}}
	
	
	aHeadSC5[GdFieldPos("C9_NFISCAL",aHeadSC5),9] := "SF2VEI"

	DEFINE MSDIALOG _oDlg1 TITLE _cTitle  From 00,00 To 500,600 OF oMainWnd PIXEL

	oPane1 		:= TPanel():New(_aPosObj[1,1],_aPosObj[1,2],"",_oDlg1,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,080),_aPosObj[1,3],_aPosObj[1,4],.F.,.F.)
	_oCombo1 	:= TComboBox():New(001,002,{|u| if(PCount()>0,_cCombo1:=u,_cCombo1 )},_aItems,55,11,oPane1,,{|| _Carrega(oGetDad1) },,,,.T.,,,,,,,,"_cCombo1" )
	oSay1 		:= TSay():New(004,070,{||"Carga:" },oPane1,,_oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
	oTGet1 		:= TGet():New(001,090,{|u| if( Pcount( )>0,_cGet1:=u, _cGet1 )},oPane1,030,009,"@!",{|| _CargaItens(oGetDad1) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,/*"75"*/,"_cGet1",,,, )
	oSay2 		:= TSay():New(004,130,{||"Transportadora:" },oPane1,,_oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
	oTGet2 		:= TGet():New(001,170,{|u| if( Pcount( )>0,_cGet2:=u, _cGet2 )},oPane1,030,009,"@!",{|| ( _NomeTrans := FBuscaCPO("SA4",1,xFilial("SA4") + _cGet2,"A4_NOME"), _oDlg1:Refresh() ) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"SA4","_cGet2",,,, )
	oSay2 		:= TSay():New(004,203,{|| _NomeTrans },oPane1,,_oFont14,,,,.T.,CLR_WHITE,CLR_WHITE,200,10)

	oPane2 		:= TPanel():New(_aPosObj[2,1],_aPosObj[2,2],"",_oDlg1,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,030),_aPosObj[2,3],_aPosObj[2,4],.F.,.F.)
	oGetDad1 	:= MsNewGetDados():New(_aPosObj[4,1],_aPosObj[4,2],_aPosObj[4,4],_aPosObj[4,3],GD_INSERT+GD_UPDATE+GD_DELETE,"U__fb202LinOk(oGetDad1,oGetDad1:oBrowse:nAt)","U__TudOk()",,{"F2_CHVNFE","C9_NFISCAL","C9_SERIENF"},/*freeze*/,,"U__fb202VldPed(oGetDad1,oGetDad1:oBrowse:nAt)",/*superdel*/,/*delok*/,oPane2,aHeadSC5,aColsSC5)
	oGetDad1:oBrowse:bEditCol := { || oGetDad1:oBrowse:GoDown(),oGetDad1:oBrowse:nColPos := 1 }

	oPane3 		:= TPanel():New(_aPosObj[3,1],_aPosObj[3,2],"",_oDlg1,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,080),_aPosObj[3,3],_aPosObj[3,4],.F.,.F.)
	oTButton1 	:= TButton():New( 02, 220, "&OK"			,oPane3,{|| iif (_TdOk(oGetDad1),(_lConf := .T., _oDlg1:End()),nil) },35,10,,,.F.,.T.,.F.,,.F.,,,.F. )
	oTButton2 	:= TButton():New( 02, 260, "&Cancelar"	,oPane3,{|| (_lConf := .F., _oDlg1:End())  						},35,10,,,.F.,.T.,.F.,,.F.,,,.F. )

	oTGet1:Disable()
	oTGet2:Disable()
	oGetDad1:Disable()

	ACTIVATE MSDIALOG _oDlg1 CENTERED

	if _lConf

		_xMonDes := _cCombo1
		IF _cCombo1 == "D"
			_xCarga 	:= _cGet1
		elseif _cCombo1 == "M"
			_xTransp := _cGet2
		endif

		For _i := 1 to Len (oGetDad1:aCols)
			if !empty(oGetDad1:aCols[_i,GdFieldPos("C9_NFISCAL",aHeadSC5)])
				IF !(oGetDad1:aCols[_i,Len(oGetDad1:aCols[_i])])
					aAdd (_xPed,{oGetDad1:aCols[_i,GdFieldPos("C9_NFISCAL",aHeadSC5)],oGetDad1:aCols[_i,GdFieldPos("C9_SERIENF",aHeadSC5)]})
				elseif _cCombo1 == "D"
					aAdd (_xDel,{oGetDad1:aCols[_i,GdFieldPos("C9_NFISCAL",aHeadSC5)],oGetDad1:aCols[_i,GdFieldPos("C9_SERIENF",aHeadSC5)]})
				endif
			endif
		next
	
		IF (Len(_xPed) + Len(_xDel)) > 0
			_Process()
		endif
	
//	Alert (_cCombo1)
//	Alert (_xCarga)
//	Alert (_xTransp)
//	U_ShowArray(_xPed,"Pedidos que serão Gerados.")
//	U_ShowArray(_xDel,"Pedidos que serão retirados da carga.")
	endif

	RestArea(_aAreaSC9)
	RestArea(_aAreaSC6)
	RestArea(_aAreaSC5)
Return


Static Function _TdOk(_oGet)
	Local _lRet 	:= .T.
	Local _cMsg 	:= ""
	Local _aColOrd	:= aClone(_oGet:aCols)

	IF _lRet .and. Empty(_cCombo1)
		_cMsg += "Tipo da Carga deve ser preenchida." + CHR(13)+CHR(10)
		_lRet := .F.
	endif

	IF _lRet .and. _cCombo1 == "M"
		_xx := 0
		For _x := 1 to Len(_oGet:aCols)
			IF !(_oGet:aCols[_x,Len(_oGet:aCols[_x])]) .and. !empty(_oGet:aCols[_x,2])
				_xx++
			endif
		next
		IF _xx == 0
			_cMsg += "Para a montagem da carga, os itens devem ser informados." + CHR(13)+CHR(10)
			_lRet := .F.
		endif
		IF Empty(_cGet2)
			_cMsg += "Para a montagem da carga, a transportadora deve ser informada." + CHR(13)+CHR(10)
			_lRet := .F.
		endif
	endif

	IF _lRet .and. _cCombo1 == "D"
		_xx := 0
		For _x := 1 to Len(_oGet:aCols)
			IF _oGet:aCols[_x,Len(_oGet:aCols[_x])]
				_xx++
			endif
		next
		IF _xx == 0
			_cMsg += "Para a desmontagem da carga, algum item deve ser deletado." + CHR(13)+CHR(10)
			_lRet := .F.
		endif
	endif

	IF _lRet
		aSort (_aColOrd,,,{|x,y| x[1] > y[1] })
		_cPedAnt := ""
		For _i := 1 to Len(_aColOrd)
		//Para verificar se a Linha esta deletada
			IF !GdDeleted( _i , _oGet:aHeader , _aColOrd )
				IF _cPedAnt == _aColOrd[_i,1]
					IF Empty (_cMsg)
						_cMsg := "Pedido(s) não pode(m) estar duplicado(s). " + CHR(13)+CHR(10) + _aColOrd[_i,1]
					else
						_cMsg += CHR(13)+CHR(10) + _aColOrd[_i,1]
					endif
					_lRet := .F.
				endif
				_cPedAnt := _aColOrd[_i,1]
			endif
		next
	endif

	IF !_lRet
		MsgStop(_cMsg)
	endif

Return _lRet

User Function _fb202LinOk(_oGet, _n)
	Local _lRet			:= .T.
	Local cNF		:= GdFieldGet("C9_NFISCAL",_n,.T.,_oGet:aHeader,_oGet:aCols)
	Local cSerie	:= GdFieldGet("C9_SERIENF",_n,.T.,_oGet:aHeader,_oGet:aCols)
	
	_lRet := GDCheckKey( {"C9_NFISCAL","C9_SERIENF"} , 4 , {} , "A NF não pode ser informada mais de uma vez." , .T. )
	
	IF _lRet
		DbSelectArea("SF2")
		DbSetOrder(1)
		IF !SF2->(MsSeek(xFilial("SF2") + cNF + cSerie))
			MsgStop("Nota Fiscal informada não existe.")
			_lRet := .F.
		elseif !Empty(SF2->F2_CARGA)
			MsgStop("Nota Fiscal informada em outra carga.")
			_lRet := .F.
		endif
	endif

Return _lRet



User Function _fb202VldPed(_oGet, _n)
	Local _lRet			:= .T.
	Local cNF		:= GdFieldGet("C9_NFISCAL",_n,.T.,_oGet:aHeader,_oGet:aCols)
	Local cSerie	:= GdFieldGet("C9_SERIENF",_n,.T.,_oGet:aHeader,_oGet:aCols)
	Local cChvNfe	:= GdFieldGet("F2_CHVNFE",_n,.T.,_oGet:aHeader,_oGet:aCols)

	IF !Empty(cChvNfe)
		DbSelectArea("SF2")
		DbOrderNickName("CHVNFE")
		SF2->(MsSeek(xFilial("SF2") + cChvNfe))
	//GdFieldPut( cCampo , xConteudo , nLine , aHeaderPastPar , aColsPastPar , lReadVar )
		GdFieldPut("C9_NFISCAL"		,SF2->F2_DOC    	,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_SERIENF"		,SF2->F2_SERIE   	,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_CLIENTE"		,SF2->F2_CLIENTE	,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_LOJA"		,SF2->F2_LOJA		,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_MNOMCLI"		,FBuscaCPO("SA1",1,xFilial("SA1") + SF2->(F2_CLIENTE+F2_LOJA),"A1_NOME")		,_n,_oGet:aHeader,_oGet:aCols)
	elseIF !empty(cNF+cSerie)
		DbSelectArea("SF2")
		DbSetOrder(1)
		SF2->(MsSeek(xFilial("SF2") + cNF + cSerie))
	//GdFieldPut( cCampo , xConteudo , nLine , aHeaderPastPar , aColsPastPar , lReadVar )
		GdFieldPut("F2_CHVNFE"		,SF2->F2_CHVNFE	,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_CLIENTE"		,SF2->F2_CLIENTE	,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_LOJA"		,SF2->F2_LOJA		,_n,_oGet:aHeader,_oGet:aCols)
		GdFieldPut("C9_MNOMCLI"		,FBuscaCPO("SA1",1,xFilial("SA1") + SF2->(F2_CLIENTE+F2_LOJA),"A1_NOME")		,_n,_oGet:aHeader,_oGet:aCols)
	endif

	oGetDad1:oBrowse:bEditCol :={ || oGetDad1:oBrowse:GoDown(),oGetDad1:oBrowse:nColPos := 1 }

	//_oGet:oBrowse:Refresh()
	//_oDlg1:Refresh()
	IF _lRet
		//oGetDad1:oBrowse:GoDown()
		//oGetDad1:oBrowse:GoBottom()
		//oGetDad1:oBrowse:nAt := Len(oGetDad1:aCols)
		//oGetDad1:oBrowse:nColPos := 1
		//oGetDad1:oBrowse:Refresh()
	endif
Return _lRet


Static Function _Carrega(_oGet)

	oTGet1:Disable()
	oTGet2:Disable()
	_oGet:Disable()

	IF _cCombo1 == "D"
		oTGet1:Enable()
		oTGet2:Disable()
		_oGet:Enable()
	elseif _cCombo1 == "M"
		oTGet1:Disable()
		oTGet2:Enable()
		_oGet:Enable()
	endif

	_cGet1 	:= Space(06)
	_cGet2	:= Space(06)
	aColsSC5 := u_GeraCols ("SC9", ;  // Alias
	1, ;  // Indice
	xfilial ("SC9"), ;  // Seek inicial
	".f.", ;
		aHeadSC5)  // aHeader

	_oGet:aCols := aClone(aColsSC5)
	_oGet:oBrowse:Refresh()
	_oDlg1:Refresh()
Return

Static Function _CargaItens(_oGet)
	Local _aColsTmp := {}

	IF _cCombo1 == "D" .and. !empty(_cGet1)
		_aColsTmp := u_GeraCols ("SC9", ;  // Alias
		5, ;  // Indice
		xfilial ("SC9") + _cGet1, ;  // Seek inicial
		"SC9->C9_FILIAL == '" + xfilial ("SC9") + "' .and. SC9->C9_CARGA == '"+_cGet1+"' " , ;  // While
		aHeadSC5,; // aHeader
		,;	// _lGatilh
		.F.,;	// _lVazia
		,;	// _lLock
		)	// _sCond
	endif
	aColsSC5 := {}
	IF Len(_aColsTmp) == 0
		MsgStop("Carga não existe.")
		aColsSC5 := u_GeraCols ("SC9", ;  // Alias
		1, ;  // Indice
		xfilial ("SC9"), ;  // Seek inicial
		".f.", ;
			aHeadSC5)  // aHeader
	else
		For _i := 1 to Len(_aColsTmp)
			IF aScan(aColsSC5,{|x| x[1] == _aColsTmp[_i,2]}) == 0
				aADD(aColsSC5,{_aColsTmp[_i,1],_aColsTmp[_i,2],_aColsTmp[_i,3],_aColsTmp[_i,4],_aColsTmp[_i,5],FBuscaCPO("SA1",1,xFilial("SA1")+_aColsTmp[_i,4]+_aColsTmp[_i,5],"A1_NOME"),.F.})
			endif
		next
	endif

	_oGet:aCols := aClone(aColsSC5)
	_oGet:oBrowse:Refresh ()
	_oDlg1:Refresh()
Return


Static Function _Process()

	IF _xMonDes == "D"
		Processa ( {|| _ProcDel() },"Processando a desmontagem, aguarde...")
	elseif _xMonDes == "M"
		Processa ( {|| _ProcPed() },"Processando a montagem, aguarde...")
	endif

Return

// Faz a desmontagem dos itens deletados
Static Function _ProcDel()

	ProcRegua(Len(_xDel))

	For _x := 1 to Len(_xDel)
		IncProc("Nota Fiscal: " + _xDel[_x,01] +"/"+ _xDel[_x,02])
		DbSelectArea("SC9")
		DbSetOrder(6)
		MsSeek(xFilial("SC9")+_xDel[_x,02]+_xDel[_x,01])
		Do While !Eof() .and. xFilial("SC9")+_xDel[_x,02]+_xDel[_x,01]==SC9->(C9_FILIAL+C9_SERIENF+C9_NFISCAL)
			If alltrim (SC9->C9_CARGA) == alltrim (_xCarga)
				RecLock("SC9",.F.)
				SC9->C9_CARGA   := ""
				//SC9->C9_TRANSP  := ""
				SC9->C9_CARGATR  := ""
				SC9->C9_MDTCARG  := ctod("")
				SC9->C9_MHRCARG := ""
				//SC9->C9_TIPMEN  := ""
				MsUnlock()
				_Fez := .t.
				
				aadd(_aDados,{SC9->C9_PEDIDO, SC9->C9_ITEM , SC9->C9_PRODUTO,  "",  "", "", SC9->C9_NFISCAL,SC9->C9_SERIENF, SC9->C9_QTDLIB, "Desmonta Carga", CUSERNAME, dDatabase, time() })
			
			EndIf
			SC9->(DbSkip())
		Enddo
		DbSelectArea("SF2")
		DbSetOrder(1)
		If Len(_xDel) > 0
			_xxn2 := _x
			//MsSeek(xFilial("SF2") + _xped[_xxn2,01] + _xped[_xxn2,02] )
			MsSeek(xFilial("SF2") + _xDel[_xxn2,01] + _xDel[_xxn2,02] )
			//While !SF2->(Eof()) .and. xFilial("SF2") + _xped[_xxn2,01] + _xped[_xxn2,02] == SF2->(F2_FILIAL+F2_DOC+F2_SERIE)
			While !SF2->(Eof()) .and. xFilial("SF2") + _xDel[_xxn2,01] + _xDel[_xxn2,02] == SF2->(F2_FILIAL+F2_DOC+F2_SERIE)
			
				RecLock("SF2",.F.)
				SF2->F2_CARGA   := ""
				//SF2->F2_TRANSP  := _xTransp
				SF2->F2_CARGATR  := ""
				SF2->F2_MDTCARG  := ctod("")
				SF2->F2_MHRCARG := ""
				MsUnlock()
				
				SF2->(DbSkip())
			End
		EndIf
		/*If _Fez
			MsgInfo("Carga Desmontada.")
			if Len(_adados) > 0 .AND. ExistBlock( "FB212FAT" )
				u_FB212FAT(_adados)
			endif
		Else
			MsgInfo("Esta Carga não havia sido montada.")
		Endif*/

	next

	// -- REMOVIDO POR ALISSON R TELES
	If _Fez	
		MsgInfo("Carga Desmontada.")
		if Len(_adados) > 0 .AND. ExistBlock( "FB212FAT" )
			u_FB212FAT(_adados)
		endif
	Else
		MsgInfo("Esta Carga não havia sido montada.")
	Endif
Return()

// Faz a Montagem da Carga
Static Function _ProcPed()

	//_xCarga := Soma1 (GetMv("ML_CARGA"))
	//PutMv("ML_CARGA",_xCarga)
	_xCarga:=GETSXENUM('DAK','DAK_COD')    // MACHADO 31/10/21
	ConfirmSX8()

	DbSelectArea("SC9")
	DbSetOrder(5)
	IF DbSeek(xFilial("SC9")+_xCarga)
		MsgStop("Esta carga ("+_xCarga+") já foi utilizada. Contate o Administrador.")
		Return()
	endif

	ProcRegua(Len(_xPed))

	IF MsgYesNo("Confirma Gravacao da Carga nos Pedidos informados ?","ATENÇÃO")
		For _xxn2 := 1 TO Len(_xPed)
		
			IncProc("Nota Fiscal: " + _xped[_xxn2,01] +"/" + _xped[_xxn2,02])
			
			If !Empty(_xped[_xxn2,01])
				DbSelectArea("SC9")
				DbSetOrder(6)
				MsSeek(xFilial("SC9") + _xped[_xxn2,02] + _xped[_xxn2,01] )
				While !SC9->(Eof()) .and. xFilial("SC9") + _xped[_xxn2,02] + _xped[_xxn2,01] == SC9->(C9_FILIAL+C9_SERIENF+C9_NFISCAL)
					RecLock("SC9",.F.)
					SC9->C9_CARGA   := _xCarga
					SC9->C9_MDTCARG := MSDATE()
					SC9->C9_MHRCARG := Left(Time(),5)
					//SC9->C9_TRANSP  := _xTransp
					SC9->C9_CARGATR  := _xTransp
					//
					SC9->C9_FSCRG    := _xCarga
					MsUnlock()
					
					aadd(_aDados,{SC9->C9_PEDIDO, SC9->C9_ITEM , SC9->C9_PRODUTO,  "",  "", _xCarga, SC9->C9_NFISCAL,SC9->C9_SERIENF, SC9->C9_QTDLIB, "Monta Carga", CUSERNAME, dDatabase, time() })
			
					SC9->(DbSkip())
				End
				DbSelectArea("SF2")
				DbSetOrder(1)
				MsSeek(xFilial("SF2") + _xped[_xxn2,01] + _xped[_xxn2,02] )
				While !SF2->(Eof()) .and. xFilial("SF2") + _xped[_xxn2,01] + _xped[_xxn2,02] == SF2->(F2_FILIAL+F2_DOC+F2_SERIE)
					RecLock("SF2",.F.)
					SF2->F2_CARGA   := _xCarga
					SF2->F2_MDTCARG := MSDATE()
					SF2->F2_MHRCARG := Left(Time(),5)
					//SF2->F2_TRANSP  := _xTransp
					SF2->F2_CARGATR  := _xTransp
					MsUnlock()
					
					SF2->(DbSkip())
				End
			EndIf
		next
	Endif

	MsgInfo(	"Carga Nr. "+_xCarga+ " (" + dtoc(Date()) + ") " + " Gerada !" + CHR(13) + CHR(10) )

	if Len(_aDados) > 0 .AND. ExistBlock( "FB212FAT" )
		u_FB212FAT(_aDados)
	endif
		
//	" Peso Total Pedidos ==> "+str(_wPESO,12,3)+"  Peso Com Estoque ==> "+str(_wPESO-_wPESOB,12,3)+chr(13)+chr(10)+;
	//" Valor Total das Mercadorias ==> R$ "+transform(_xVLMER,"@E 999,999,999.99"))

Return()
