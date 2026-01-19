#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#include "Protheus.ch"
#INCLUDE "mata110.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEApr  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte de execução da aprovação/rejeição de Solicitação de   ¦¦¦
¦¦¦Compras   														      ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fEApr(cAlias,nReg,nOpcx,gwOp)
	local gwConfirma := 0
	Local aArea			:= GetArea()
	Local aSizeAut		:= MsAdvSize(,.F.)
	Local oDlg
	Local oGet
	Local lPrjCni := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local cSolic 		:= ""
	Local oSolic
	Local oTpOP
	Local aObjects		:= {}
	Local aInfo 		:= {}
	Local aPosGet		:= {}
	Local aPosObj		:= {}
	Local oSize 		:= nil
	Local aBut110		:= {}
	Local aButtonUsr    := {}
	Local aBtnBack		:= {}
	Local aPosObjPE     := {}
	Local lNaturez      := ""
	Local nBack         := NIL
	Local cFilEnt       := ""
	Local nX            := 1
	Local lGspInUseM 	:= If(Type('lGspInUse')=='L', lGspInUse, .F.)
	Local lMt110Get     := ExistBlock("MT110GET")
	Local lMt110TEL     := ExistBlock("MT110TEL")
	Local lTpOp 		:= SuperGetMV("MV_TPOPDOC",.F.,.F.)
	Local lGrade	    := MaGrade()
	Local aHeadSCX		:= {}
	Local aCposGrd		:= {}
	Local lAtivaDRP		:= GetNewPar("MV_LJDRP",.F.)			// Parâmetro para ativação de DRP Neogrid
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)

	PRIVATE dA110Data 	:= ""
	PRIVATE cCodNatu	:= ""
	PRIVATE cCCusto     := ""
	PRIVATE cUnidReq    := ""
	PRIVATE cCodCompr   := ""
	PRIVATE cA110Num    := ""
	PRIVATE cTpOP		:= ""
	PRIVATE aRotina		:= MenuDef()
	PRIVATE aHeader   	:= {}
	PRIVATE aCols 		:= {}
	PRIVATE aRatAFG     := {}
	Private aHdrAFG		:= {}
	PRIVATE bPMSDlgSC	:= {||PmsDlgSC(2,ca110Num)}

	PRIVATE cDescTp 	:= ""
	PRIVATE cReqSol	    := "" 
	PRIVATE cCusto	    := "" 
	PRIVATE cNumCT	    := "" 
	PRIVATE cNumRev	    := "" 
	PRIVATE cDRP			:= ""

	PRIVATE oGrade	  := MsMatGrade():New('oGrade',,"C1_QUANT",,"A110GValid()",,;
	{ 	{"C1_QUANT" ,.T., {{"C1_QTSEGUM",{|| ConvUm(AllTrim(oGrade:GetNameProd(,nLinha,nColuna)),aCols[nLinha][nColuna],0,2) } }} },;
	{"C1_ITEM",NIL,NIL},;
	{"C1_DATPRF",NIL,NIL},;
	{"C1_QTSEGUM",.T., {{"C1_QUANT",{|| ConvUm(AllTrim(oGrade:GetNameProd(,nLinha,nColuna)),0,aCols[nLinha][nColuna],1) }}} } })

	if	!lRAprSC
		Aviso("Rotina Desativada","Por favor verifique o parametro MV_XAPRSC, rotina desativada.",{"Ok"},2)
		return 
	endif

	cAlias := "SC1"

	cSolic 		:= SC1->C1_SOLICIT
	lNaturez      := ( SC1->(FieldPos("C1_NATUREZ") ) > 0 .And. cPaisLoc <> "BRA")
	cFilEnt       := SC1->C1_FILENT
	cCodNatu	:= IIf(lNaturez,SC1->C1_NATUREZ,"")
	dA110Data 	:= SC1->C1_EMISSAO
	cCCusto     := SC1->C1_CC
	cUnidReq    := SC1->C1_UNIDREQ
	cCodCompr   := SC1->C1_CODCOMP
	cA110Num    := SC1->C1_NUM
	cTpOP		:= If(Empty(SC1->C1_TPOP),"F",SC1->C1_TPOP)

	cDescTp 	:= iif (lPrjCni, Posicione("COL",1,xFilial("COL")+SC1->C1_XTIPOSC,"COL_DESC"),'')
	cReqSol	    := iif (lPrjCni, SC1->C1_XSOL   , '') 
	cCusto	    := iif (lPrjCni, SC1->C1_CC     , '') 
	cNumCT	    := iif (lPrjCni, SC1->C1_XNUMCT , '') 
	cNumRev	    := iif (lPrjCni, SC1->C1_XNUMREV, '') 
	cDRP			:= IIf(SC1->C1_ORIGEM = "LOJA7033","SIM","NAO")  //Sim#Não


	aColsSCX	 	:= {} //Inicializando Variável Static
	If lPrjCni                         
		cTpSC := SC1->C1_XTIPOSC 
	EndIf

	If Type( "N" ) == "N"
		nBack := N
	EndIf

	If SC1->C1_TIPO == 2
		Help(" ",1,"A113TIPO")
		RestArea(aArea)
		Return
	EndIf

	If u_gwSCMonta(2,,,nOpcX)

		aCols := aColsGrade(oGrade, aCols, aHeader, "C1_PRODUTO", "C1_ITEM", "C1_ITEMGRD")

		N := 1

		If IntePms()		// Se usa PMS integrado com o ERP
			aBut110 := {{'PROJETPMS',{||Eval(bPmsDlgSC)},STR0028 + " - <F10>" ,STR0054}}

		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botao para consultar Historico do Produto               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aBut110,{"S4WB005N",{|| A110ComView() },STR0065,STR0066 })  //Historico de Produtos

		If !AtIsRotina("A110TRACK")
			AAdd(aBut110  ,{ "bmpord1", {|| u_gw110Track() }, OemToAnsi(STR0029), OemToAnsi(STR0037) } )  // "System Tracker"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botao para exportar dados para EXCEL                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If RemoteType() == 1
			aAdd(aBut110 ,{PmsBExcel()[1],{|| DlgToExcel({{"CABECALHO","",{RetTitle("C1_NUM") ,RetTitle("C1_SOLICIT"),RetTitle("C1_EMISSAO"),RetTitle("C1_FILENT")},{cA110Num,cSolic ,dA110Data,cFilEnt}},{"GETDADOS","",aHeader,aCols}})},PmsBExcel()[2],PmsBExcel()[3]})
		EndIf

		If SuperGetMv("MV_APRSCEC",.F.,.F.)
			Aadd(aBut110,{"S4WB005N",{|| a120Posic(cAlias,nReg,nOpcX,"SC")},OemToAnsi(STR0110), OemToAnsi(STR0111)})
		Endif

		aAdd(aBut110,{'S4WB013N',{|| u_gw110RatCC(aHeadSCX,aColsSCX,.F.)},STR0082,STR0083}) //"Rateio por Item da Solicitação"##"Rateio"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array contendo as registros do SCX ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A110AcoSCX(@aHeadSCX,@aColsSCX)

		If ( ExistBlock("MA110BAR") )
			aButtonUsr := ExecBlock("MA110BAR",.F.,.F.,{nOpcx})
			If ( ValType(aButtonUsr) == "A" )
				For nX := 1 To Len(aButtonUsr)
					Aadd(aBut110,aClone(aButtonUsr[nX]))
				Next nX
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada criado para configurar botoes da enchoicebar        ³
		//³ Este PE foi criado porque o PE acima (MA110BAR) nao permite manipular³
		//³ botoes da enchoicebar.                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock( "MA110BUT" )
			aBtnBack := aClone(aBut110)
			aBut110 := ExecBlock( "MA110BUT", .F., .F., { nOpcx, aBut110 } )
			If ValType( aBut110 ) # "A"
				aBut110 := aClone(aBtnBack)
			EndIf
		EndIf

		If IntePMS() .And. (!Type("l110Auto") == "L" .Or. !l110Auto)
			SetKey(VK_F10, {|| Eval(bPmsDlgSC)})
		EndIf

		aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 2, 2 }

		DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0011)+' - '+OemToAnsi(STR0007) From aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL		//"Solicita‡„o de Compras"
		oSize := FwDefSize():New(.T.,,,oDlg)

		if	lPrjCni	
			oSize:AddObject('HEADER',100,65,.T.,.F.)
		ElseIf (!lGspInUse .AND. !__lPyme .AND. lNaturez) .OR. lTpOp
			oSize:AddObject('HEADER',100,55,.T.,.F.)//Definição antiga do dimensionamento
		Else
			oSize:AddObject('HEADER',100,30,.T.,.F.)
		EndIf       

		oSize:AddObject('GRID'  ,100,10,.T.,.T.)

		oSize:aMargins 	:= { 3, 3, 3, 3 }
		oSize:Process()	


		aAdd(aPosObj,{oSize:GetDimension('HEADER', 'LININI'),oSize:GetDimension('HEADER', 'COLINI'),oSize:GetDimension('HEADER', 'LINEND'),oSize:GetDimension('HEADER', 'COLEND')})
		aAdd(aPosObj,{oSize:GetDimension('GRID'  , 'LININI'),oSize:GetDimension('GRID'  , 'COLINI'),oSize:GetDimension('GRID'  , 'LINEND'),oSize:GetDimension('GRID'  , 'COLEND')})

		If lNaturez     			
			if lPrjCni
				aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,{{10,35,100,135,205,255},{10,45,105,145,225,265,175,210,235,260}})
			Else
				aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,{{10,35,100,135,205,255},{10,35,105,145,225,265,167,203,245,270}})
			EndIf					
		Else
			aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,{{10,35,100,135,205,255},{10,35,105,145,225,265,210,255}})
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para Alterar as cordenas da dialog de SCs    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMt110Get
			aPosObj := If(ValType(aPosObjPE:=ExecBlock("MT110GET",.F.,.F.,{aPosObj,nOpcx}))== "A",aPosObjPE,aPosObj)
		Endif

		// Para a CNI nao precisa da borda, pois como novos campos sao criados via PE, fica desposicionado.
		IF !lPrjCni
			@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL ""  OF oDlg PIXEL
		ENDIF

		@ aPosObj[1,1]+3,aPosGet[1,1] 	SAY OemToAnsi(STR0012) of oDlg PIXEL SIZE 20,09	//"&N£mero"
		@ aPosObj[1,1]+2,aPosGet[1,2] 	MSGET cA110Num  	Picture PesqPict("SC1","C1_NUM") When .F. of oDlg PIXEL SIZE 20,10

		If lAtivaDRP	//Importado via DRP
			@ aPosObj[1][1]+3,aPosGet[1,1]+110 SAY   "DRP?"   OF oDlg PIXEL SIZE 060,006             // "DRP?"
			@ aPosObj[1][1]+2,aPosGet[1,2]+80 MSGET oGetMoeda VAR cDRP ;
			PICTURE PesqPict("SC1","C1_DRPIMP") WHEN .F. PIXEL SIZE 20,10 OF oDlg
		EndIf

		@ aPosObj[1,1]+3,aPosGet[1,3] 	SAY OemToAnsi(STR0013) of oDlg PIXEL SIZE 31,9	//"&Solicitante"
		@ aPosObj[1,1]+2,aPosGet[1,4] 	MSGET oSolic VAR cSolic	Picture PesqPict("SC1","C1_SOLICIT") When .F. SIZE 80,10 of oDlg PIXEL

		@ aPosObj[1,1]+3,aPosGet[1,5] 	SAY OemToAnsi(STR0014) of oDlg PIXEL SIZE 45,9 //"&Data de Emiss„o"
		@ aPosObj[1,1]+2,aPosGet[1,6] 	MSGET dA110Data  	Picture PesqPict("SC1","C1_EMISSAO") When .F. SIZE 45,10 of oDlg PIXEL

		If !lGspInUseM
			If ! __lPyme
				@ aPosObj[1,1]+17,aPosGet[2,1] 	SAY OemToAnsi(STR0016) of oDlg PIXEL		//"&Unid. Requis."
				@ aPosObj[1,1]+16,aPosGet[2,2]	MSGET cUnidReq  	Picture PesqPict("SC1","C1_UNIDREQ") 	When .F. of oDlg PIXEL

				@ aPosObj[1,1]+17,aPosGet[2,3] 	SAY OemToAnsi(STR0017)	of oDlg PIXEL	//"&Cod. Comprador"
				@ aPosObj[1,1]+16,aPosGet[2,4]	MSGET cCodCompr 	Picture PesqPict("SC1","C1_CODCOMP")	When .F. of oDlg PIXEL
			EndIf


			If lNaturez
				@ aPosObj[1,1]+17,aPosGet[2,7]  SAY OemToAnsi(STR0030) OF oDlg PIXEL SIZE 050,015 //"Filial p/ Entrega"
				If FWModeAccess("SC7") == "E"                                                      
					if lPrjCni
						@ aPosObj[1,1]+16,aPosGet[2,8]  MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
						Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 019,006
					Else
						@ aPosObj[1,1]+16,aPosGet[2,8]  MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
						Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 058,006
					EndIf

					@ aPosObj[1,1]+17,aPosGet[2,9]  SAY Alltrim(RetTitle("C1_NATUREZ"))	 Of oDlg PIXEL	SIZE 45,10	//"&Cod. Comprador"
					@ aPosObj[1,1]+16,aPosGet[2,10] MSGET cCodNatu F3 CpoRetF3("C1_NATUREZ") Picture PesqPict("SC1","C1_NATUREZ") When .F. Of oDlg PIXEL SIZE 50,10
				Else
					@ aPosObj[1,1]+16,aPosGet[2,8]  MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
					Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 020,006			
					@ aPosObj[1,1]+17,aPosGet[2,9]  SAY Alltrim(RetTitle("C1_NATUREZ"))	 Of oDlg PIXEL	SIZE 45,10	//"&Cod. Comprador"
					@ aPosObj[1,1]+16,aPosGet[2,10] MSGET cCodNatu F3 CpoRetF3("C1_NATUREZ") Picture PesqPict("SC1","C1_NATUREZ") When .F. Of oDlg PIXEL SIZE 50,10					
				EndIf
			Else
				@ aPosObj[1,1]+17,aPosGet[2,7] SAY OemToAnsi(STR0030) OF oDlg PIXEL SIZE 050,015 //"Filial p/ Entrega" 

				if lPrjCni
					@ aPosObj[1,1]+16,aPosGet[2,8] MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
					Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 019,006
				Else
					@ aPosObj[1,1]+16,aPosGet[2,8] MSGET cFilEnt     PICTURE PesqPict("SC1","C1_FILENT") F3 CpoRetF3('C1_FILENT');
					Valid CheckSX3("C1_FILENT",cFilEnt) WHEN .F. OF oDlg PIXEL SIZE 062,006
				EndIf

			EndIf

		EndIf

		If lTpOp
			@ aPosObj[1,1]+30,aPosGet[2,1] SAY Alltrim(RetTitle("C1_TPOP")) Of oDlg PIXEL		//Firme ou previsto C1_TPOP		
			@ aPosObj[1,1]+30,aPosGet[2,2] COMBOBOX oTpOP VAR cTpOp ITEMS StrTokArr(x3cbox(),';') When .F. SIZE 100,10 Of oDlg PIXEL	
		EndIf

		if lPrjCni


			@ 42,aPosGet[1,1]  SAY OemToAnsi("Tipo doc.") OF oDlg PIXEL SIZE 038,006  //"Tipo doc."
			@ 41,aPosGet[1,2]  MSGET cTpSC  PICTURE PesqPict("SC1","C1_XTIPOSC") WHEN .F.  OF oDlg PIXEL SIZE 80,10   

			@ 42,aPosGet[1,3]  SAY OemToAnsi("Desc. Tipo doc.") OF oDlg PIXEL SIZE 038,006  //"Desc. Tipo doc."
			@ 41,aPosGet[1,4]  MSGET cDescTp WHEN .F. OF oDlg PIXEL SIZE 80,10


			@ 42,aPosGet[1,5]  SAY OemToAnsi("Requisitante SC") OF oDlg PIXEL SIZE 038,006  //"Requisitante SC"
			@ 41,aPosGet[1,6]  MSGET cReqSol  WHEN .F.  OF oDlg PIXEL SIZE 80,10   

			@ 56,aPosGet[1,1]  SAY OemToAnsi("Centro de Custo") OF oDlg PIXEL SIZE 045,006  //"Centro de Custo"
			@ 55,aPosGet[1,2]  MSGET cCusto  WHEN .F.  OF oDlg PIXEL SIZE 80,10 

			@ 56,aPosGet[1,3]  SAY OemToAnsi("Num. Contrato") OF oDlg PIXEL SIZE 038,006  //"Num. Contrato"
			@ 55,aPosGet[1,4]  MSGET cNumCt  WHEN .F.  OF oDlg PIXEL SIZE 80,10 

			@ 56,aPosGet[1,5]  SAY OemToAnsi("Revisao Ct.") OF oDlg PIXEL SIZE 038,006  //"Revisao Ct."
			@ 55,aPosGet[1,6]  MSGET cNumRev  WHEN .F.  OF oDlg PIXEL SIZE 80,10 

		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para manipular os Gets da Dialog da SC.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMt110TEL
			ExecBlock("MT110TEL",.F.,.F.,{@oDlg, aPosGet, nOpcx, nReg} )
		EndIf          

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Criacao da Area da MsGetDados do SC   ³	
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGrade .And. FunName() == 'MATA110'
			oGet := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],4,,,"",,{"C1_QUANT","C1_DATPRF"},,,,,,,,,)
		Else
			oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"allwaystrue()","allwaystrue()",/*""*/,/*.F.*/,{"C1_QUANT", "C1_QTSEGUM"})
		EndIf

		cCadastro	:= OemtoAnsi(STR0011)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| gwConfirma := 1, oDlg:End()},{||oDlg:End()},, aBut110)

	EndIf


	if gwConfirma == 1
		fEscApr(gwOp)
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura o conteudo de N                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType( nBack ) == "N"
		N := nBack
	EndIf

	If IntePMS() .And. (!Type("l110Auto") == "L" .Or. !l110Auto)
		SetKey(VK_F10, Nil)
	EndIf

	RestArea(aArea)
return


static function  fEscApr(gwOp)
	local aAreaSC1 := SC1->(getArea())
	local gwFilial := SC1->C1_FILIAL
	local gwNum := SC1->C1_NUM
	local aRet := {}
	local lRet := .F.
	local gwJust := ""
	local lJust := GetMv("MV_XSCJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	
	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))
	SC1->(DbGoTop())

	//Justificativa para rejeicao
	if gwOp == 2
		aRet := fJustificativa()
		if !Empty(aRet)
			lRet := aRet[1]
			gwJust := aRet[2]
		endif
		if !lRet
			restArea(aAreaSC1)
			return
		endif
	endif


	if SC1->(DbSeek(gwFilial+gwNum))
		Begin Transaction
			while !SC1->(EoF()) .and. SC1->(C1_FILIAL + C1_NUM) == gwFilial+gwNum
				RecLock("SC1",.F.)

				SC1->C1_XDTAPV := Date()
				SC1->C1_XHRAPV := Time()

				if gwOp == 1
					SC1->C1_XSTAP := "0"
					fEApv(gwFilial,gwNum,gwOp)
				elseif gwOp == 2
					if lJust
						SC1->C1_XRJUS := alltrim(gwJust)
					endif
					SC1->C1_XSTAP := "2"
					fEApv(gwFilial,gwNum,gwOp)
				endif
				SC1->(MsUnlock())

				SC1->(DbSkip())
			enddo
		End Transaction
	endif
	restArea(aAreaSC1)
return

static function fEApv(gwFilial,gwNum,gwOp)
	local cCC  := ""
	local cBcc := ""
	local cEoL := chr(13)+chr(10)

	local cEmails := {}
	local xCount := 1

	local gwUsr := RetCodUsr()
	local gwNome :=  UsrFullName(gwUsr) 
	local gwEmail := alltrim(UsrRetMail(gwUsr)) 
	local gwAprov := ""

	local cFile := ""
	local cBody := ""

	local gwCodAp := ""

	local cEvento := "889"
	local aAreaSC1 := SC1->(getArea())
	local gwSolic := ""
	local gwEmailSC := ""

	local gwJust := ""
	
	local lJust := GetMv("MV_XSCJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	
	aAdd(cEmails,gwEmail)

	SC1->(DbGoTop())

	if gwOp == 1
		cAssunto := "Aprovacao de Solicitacao de Compras"

		DbSelectArea("SX5")
		SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_

		if SX5->(DbSeek(xFilial("SX5") + 'E3' + cEvento))
			cDescEvent := SX5->X5_DESCRI
		endif

		DbSelectArea("SAN")
		SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

		if SAN->(DbSeek(xFilial("SAN") + cEvento ))  


			while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + cEvento
				aAdd(cEmails,AllTrim(UsrRetMail(SAN->AN_USER)))
				SAN->(DbSkip())
			enddo
		endif

	elseif gwOp == 2
		cAssunto := "Rejeicao de Solicitacao de Compras"
	endif



	if SC1->(DbSeek(gwFilial+ gwNum))

		gwAprov := SC1->C1_XAPSC
		
		if lJust
			gwJust :=  alltrim(SC1->C1_XRJUS)
		endif
		
		DbSelectArea("SAK")
		SAK->(DbSetOrder(1))//AK_FILIAL, AK_COD, R_E_C_N_O_, D_E_L_E_T_
		SAK->(DbGoTop())

		//Adicionar e-mail do solicitante
		gwSolic := SC1->C1_USER
		gwEmailSC := UsrRetMail(SC1->C1_USER)
		aAdd(cEmails,gwEmailSC)

		if SAK->(DbSeek(xFilial("SAK")+ gwAprov))
			gwCodAp := SAK->AK_USER
			gwEmailAp := alltrim(UsrRetMail(gwCodAp)) 
			aAdd(cEmails,gwEmailAp)
		endif

		cBody	 := " <html> "
		cBody	 += " <head> "
		cBody	 += " <meta charset='utf-8'> "
		cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "
		cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "
		cBody	 += " <title>Simple Theme</title> "
		cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "
		cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "
		cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "
		cBody	 += " <!--[if lt IE 9]> "
		cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "
		cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "
		cBody	 += "     <![endif]--> "
		cBody += '<style>'
		cBody += 'table, th, td {'
		cBody += 'border: 1px solid black;'
		cBody += 'border-collapse: collapse;'
		cBody += '} '
		cBody += 'th, td { '
		cBody += 'padding: 5px; '
		cBody += '} '
		cBody += '</style> '		
		cBody	 += " </head> "
		cBody	 += " <body> "
		cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
		cBody	 += " <p> " + cAssunto + " </p> 
		cBody	 += " </div > " 
		cBody	 += " <div class='container' > "
		cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
		cBody	 += "       <table width='623' border='0'> "
		cBody	 += "         <tbody> "
		cBody	 += "           <tr> "
		cBody	 += "            <td width='159'>Solicitacao:</td> "
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + alltrim(SC1->C1_NUM)+" </b></td> "
		cBody	 += "            <td width='159'>Data de Aprovacao:</td> "
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + DtoC(Date())+" </b></td> "
		cBody	 += "        	</tr> "	
		cBody	 += "            <td>Usuario Inclusão: </td> "
		cBody	 += "            <td><b>" + alltrim(gwUsr) + "</b></td> "  
		cBody	 += "            <td>Nome Usuario: </td> "
		cBody	 += "            <td><b>" + alltrim(gwNome) + "</b></td> " 
		cBody	 += "           </tr> "
		cBody	 += "        	</tr> "	
		cBody	 += "            <td>Aprovador: </td> "
		cBody	 += "            <td><b>" + alltrim(gwAprov) + "</b></td> "  
		cBody	 += "            <td>Nome Aprovador: </td> "
		cBody	 += "            <td><b>" + alltrim(UsrFullName(gwCodAp)) + "</b></td> " 
		cBody	 += "           </tr> "
		if gwOp == 2
			cBody	 += "           <tr> "
			cBody	 += "            <td width='159'>Justificativa:</td> "
			cBody	 += "            <td><b>" + alltrim(gwJust) + "</b></td> "  
			cBody	 += "           </tr> "
		endif

		while !SC1->(EoF()) .AND. SC1->(C1_FILIAL + C1_NUM) == (gwFilial+ gwNum)
			cBody	 += "           <tr> "
			cBody	 += "            <td>Item: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_ITEM)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Produto: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_PRODUTO)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "            <td>Descricao: </td> "
			cBody	 += "            <td><b>" + alltrim(POSICIONE("SB1",1,xFilial("SB1")+SC1->C1_PRODUTO,"B1_DESC"))  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Quantidade: </td> "
			cBody	 += "            <td><b>" + cValtoChar(SC1->C1_QUANT) + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "            <td>Observacao: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_OBS)  + "</b></td> " //Retorna a Data Inclusao	
			cBody	 += "           </tr> "
			SC1->(DbSkip())
		enddo
	endif


	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "


	lPrimeiro := .T.
	for xCount := 1 to len (cEmails)
		if !lPrimeiro
			cCC += ';'
		endif
		cCC += cEmails[xCount] 
		lPrimeiro := .F.
	next xCount 

	u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)
	restArea(aAreaSC1)
return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Fabio Alves Silva     ³ Data ³06/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
	Local lGspInUseM 	:= If(Type('lGspInUse')=='L', lGspInUse, .F.)
	Local lPrjCni 	:= If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)

	PRIVATE aRotina	:= {}

	// ALTERADO PARA SIGAGSP
	aAdd(aRotina, {OemToAnsi(STR0006),"PesqBrw"    , 0 , 1, 0, .F.})		//"Pesquisar"
	aAdd(aRotina, {OemToAnsi(STR0007),"A110Visual" , 0 , 2, 0, nil})		//"Visualizar"
	aAdd(aRotina, {OemToAnsi(STR0008),"A110Inclui" , 0 , 3, 113, nil})		//"Incluir"
	aAdd(aRotina, {OemToAnsi(STR0009),"A110Altera" , 0 , 4, 4, nil}) 	//"Alterar"
	aAdd(aRotina, {OemToAnsi(STR0022),"A110Impri"  , 0 , 4, 0, nil})		//"Imprimir"
	aAdd(aRotina, {OemToAnsi(STR0010),"A110Deleta" , 0 , 5, 5, nil})	   //"Excluir"

	if lPrjCni /*
	If !lGspInUseM
	aAdd(aRotina, {OemToAnsi(STR0032),"A110Aprov"  , 0 , 7, 0, nil})	//"Aprovacao"
	EndIf*/
	Else
		If !lGspInUseM
			aAdd(aRotina, {OemToAnsi(STR0032),"A110Aprov"  , 0 , 7, 0, nil})	//"Aprovacao"
		EndIf
	EndIf    

	aAdd(aRotina, {OemToAnsi(STR0036),"A110Copia"  , 0 , 9, 113, nil})		//"Copia"
	aAdd(aRotina, {OemToAnsi(STR0023),"A110Legenda", 0 , 2, 0, .F.})		//"Legenda"
	aAdd(aRotina, {OemToAnsi(STR0049),"A110Cancela", 0 , 6, 0, nil})		//"Cancelamento SCs"
	If !__lPyme
		AAdd( aRotina, {OemToAnsi(STR0061), "MsDocument", 0, 4, 0, nil} )	//"Conhecimento"
	EndIf

	if lPrjCni
		aAdd(aRotina, {OemToAnsi("Gera Contrato"),"A110GeraGCT", 0 , 6, 0, nil})		//"Gera Contrato" 
		aAdd(aRotina, {OemToAnsi("Exclui Contrato"),"A110ExclGCT", 0 , 6, 0, nil})		//"Exclui Contrato"

		// 23/05/2011 - Inclusao da opcao log Processos no vetor aRotina 
		aAdd(aRotina, {OemToAnsi("Log dos Processos"),"COMA100" , 0 , 2, 0, nil})			//"Log Historico"

		//Caio.Santos -  01/03/2012 - Rotina p/ classificar SC incluida via SA
		aAdd(aRotina, {"Classificar","A110Classif",0,4,4,Nil})
	EndIf

	aAdd(aRotina, {STR0096,"MAComCent", 0 , 6, 0, nil})		//"Compra Centralizada"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MTA110MNU")
		ExecBlock("MTA110MNU",.F.,.F.)
	EndIf
Return(aRotina)


static function fJustificativa()
	local lRet := .T.
	local lJust := GetMv("MV_XSCJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	Local oButton2
	Local oButton3
	Local oGet2
	Local oSay2

	local aRet := {}
	local gwJust := ""

	Private cGet1 := Space(60)

	Static oDlg

	if !lJust
		return .T.
	endif 

	DEFINE MSDIALOG oDlg TITLE "Justificativa rejeicao de Solicitacao de Compras" FROM 000, 000  TO 300, 500 COLORS 0, 16777215 PIXEL

	@ 041, 024 SAY oSay2 PROMPT "Por favor informar a justificativa:" SIZE 053, 015 OF oDlg COLORS 0, 16777215 PIXEL
	@ 041, 084 MSGET oGet2 VAR cGet1 SIZE 145, 027 OF oDlg COLORS 0, 16777215 PIXEL
	@ 116, 044 BUTTON oButton3 PROMPT "Ok" SIZE 035, 012 OF oDlg PIXEL ACTION aRet := fOk()
	@ 116, 179 BUTTON oButton2 PROMPT "Cancelar" SIZE 035, 012 OF oDlg PIXEL ACTION lRet := fCancelar()

	ACTIVATE MSDIALOG oDlg CENTERED

	if !Empty(aRet)
		lRet := aRet[1]
		gwJust := aRet[2]
	endif

return {lRet,gwJust}

static function fOk()
	local lRet := .T.
	local aArea := getArea()
	if empty(cGet1)
		MsgStop("E necessario apresentar uma justificativa para a rejeicao da solicitacao","Informe uma justificativa(fJustificativa)")
		restArea(aArea)
		return .F.
	endif

	oDlg:End()

	restArea(aArea)
return {lRet,cGet1}

static function fCancelar()
	oDlg:End()
return .F.
