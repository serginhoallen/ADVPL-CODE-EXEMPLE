#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function MDFEMENU()
	Local aRotina := ParamIxb[1]
	Aadd(aRotina, { OemtoAnsi("Incluir Veiculo NF-e") ,"U_LFMDFVEI()"	, 0 , 2, 0, nil} )
Return aRotina



// CUSTOMIZADO PLACA DE VEICULO NF ENTRADA QQ  SITUACAO 


User Function LFMDFVEI

	Private cChvNfe     := Space(44)
	Private cVeicu1     := Space(TamSX3("F1_VEICUL1")[1])
	Private cVeicu2     := Space(TamSX3("F1_VEICUL2")[1])
	Private cVeicu3     := Space(TamSX3("F1_VEICUL3")[1])
	Private cCliente    := Space(1)
	Private cCNPJ       := Space(1)
	Private cEndereco   := Space(1)
	Private cNotaSer    := Space(1)
	SetPrvt("oDlg1","oSay1","oSay4","oSay2","oSay3","oSay4","oCliente","oCNPJ","oNotaSer","oEndereco","oChvNfe","oGet1","oGet2")
	SetPrvt("oGet3","oBtn1","oBtn2")
	oDlg1      			:= MSDialog():New( 092,232,333,822,"Inclusão de Veículo em NF-e",,,.F.,,,,,,.T.,,,.T. )
	oSay1      			:= TSay():New( 005,004,{||"Chave NF-e"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay4      			:= TSay():New( 046,005,{||"Veiculo 3"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
	oSay2      			:= TSay():New( 022,005,{||"Veiculo 1:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
	oSay3      			:= TSay():New( 034,005,{||"Veiculo 2"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
	oCliente   			:= TSay():New( 055,004,{||"oCliente"}  ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,280,008)
	oCNPJ      			:= TSay():New( 067,004,{||"oCNPJ"}     ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,008)
	oNotaSer   			:= TSay():New( 078,004,{||"oNotaSer"}  ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,172,008)
	oEndereco  			:= TSay():New( 088,004,{||"oEndereco"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,232,012)
	oChvNfe    			:= TGet():New( 004,036,{|u| If(PCount()>0,cChvNfe:=u,cChvNfe)}  ,oDlg1,240,008,''                     ,{|| Getchvnfe(cChvNfe)}          ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cChvNfe",,)
	oGet1      			:= TGet():New( 020,036,{|u| If(PCount()>0,cVeicu1 :=u,cVeicu1 )},oDlg1,060,008,X3Picture("F1_VEICUL1"),{|| (Vazio() .Or. ExistCpo("DA3"))},CLR_BLACK,CLR_WHITE    ,      ,       ,        ,.T.   ,""      ,        ,     ,.F.     ,.F.     ,       ,.F.      ,.F.      ,""      ,"cVeicu1" ,, )
	oGet2      			:= TGet():New( 032,036,{|u| If(PCount()>0,cVeicu2 :=u,cVeicu2 )},oDlg1,060,008,X3Picture("F1_VEICUL2"),{|| (Vazio() .Or. ExistCpo("DA3"))},CLR_BLACK,CLR_WHITE    ,      ,       ,        ,.T.   ,""      ,        ,     ,.F.     ,.F.     ,       ,.F.      ,.F.      ,""      ,"cVeicu2" ,, )
	oGet3      			:= TGet():New( 043,036,{|u| If(PCount()>0,cVeicu3 :=u,cVeicu3 )},oDlg1,060,008,X3Picture("F1_VEICUL3"),{|| (Vazio() .Or. ExistCpo("DA3"))},CLR_BLACK,CLR_WHITE    ,      ,       ,        ,.T.   ,""      ,        ,     ,.F.     ,.F.     ,       ,.F.      ,.F.      ,""      ,"cVeicu3" ,, )
	oGet1:cF3  			:= CpoRetF3("F1_VEICUL1")
	oGet2:cF3  			:= CpoRetF3("F1_VEICUL2")
	oGet3:cF3  			:= CpoRetF3("F1_VEICUL3")
	oGet1:lReadOnly  	:= .T.
	oGet2:lReadOnly  	:= .T.
	oGet3:lReadOnly  	:= .T.
	oCliente:cCaption   := ''
	oCNPJ:cCaption      := ''
	oNotaSer:cCaption   := ''
	oEndereco:cCaption  := ''
	oBtn1      			:= TButton():New(  080,247,"Gravar",oDlg1,{|| GrvVeiNFe(cChvNfe)},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      			:= TButton():New(  096,247,"Sair"  ,oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
Return

Static Function ResetVei
	oGet1:lReadOnly  := .T.
	oGet2:lReadOnly  := .T.
	oGet3:lReadOnly  := .T.
	oCliente:cCaption   :=''
	oCNPJ:cCaption      :=''
	oNotaSer:cCaption   :=''
	oEndereco:cCaption  :=''
	cVeicu1 := ''
	cVeicu2 := ''
	cVeicu3 := ''
Return

Static Function Getchvnfe(cVarChvNfe,nOPC)
	local lRetVar := .T.
	local aF1area:=Getarea()
	default nOPC := 1
	if  nOPC := 1
		cVeicu1     := space(TamSX3("F1_VEICUL1")[1])
		cVeicu2     := space(TamSX3("F1_VEICUL2")[1])
		cVeicu3     := space(TamSX3("F1_VEICUL3")[1])
	endif
	if empty(cVarChvNfe) .or. len(alltrim(cVarChvNfe))<44
		MsgInfo("Chave NF-e (Entrada) digitada não está completa.", "Atenção")
		cVarChvNfe := ''
		Return(lRetVar)
	endif
	DbSelectarea("SF1")
	SF1->(dbSetOrder(8))
	If SF1->(dbSeek(xFilial("SF1")+cVarChvNfe))
		SA2->(dbSetOrder(1))
		SA2->(Dbseek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA))
		oGet1:lReadOnly  := .F.
		oGet2:lReadOnly  := .F.
		oGet3:lReadOnly  := .F.
		oCliente:cCaption   := "Forncedor : " + alltrim(SA2->A2_NOME)
		oCNPJ:cCaption      := "CNPJ      : " + TRANSFORM(SA2->A2_CGC,X3Picture("A2_CGC"))
		oNotaSer:cCaption   := "Nota/Serie: " + SF1->F1_DOC+" / " + SF1->F1_SERIE
		oEndereco:cCaption  := "Endereço  : " + alltrim(SA2->A2_END)+" - "+alltrim(SA2->A2_MUN)+"-"+SA2->A2_EST
		cVeicu1 := SF1->F1_VEICUL1
		cVeicu2 := SF1->F1_VEICUL2
		cVeicu3 := SF1->F1_VEICUL3
	else
		MsgInfo("Contatar Setor de Compras, Pre-nota não lançada."+ CRLF + " Not Found in (SF1)" + CRLF + "Filial : + " + xfilial('SF1') + " Chave : " + cVarChvNfe, "Atenção")
		cVarChvNfe := ''
	endif
	restarea(aF1area)
Return(lRetVar)

Static Function GrvVeiNFe(cVarChvNfe)
	local aF1area:=Getarea()
	if empty(cVarChvNfe) .or. len(alltrim(cVarChvNfe))<44
		MsgInfo("Chave NF-e (Entrada) digitada não está completa.", "Atenção")
		cVarChvNfe := ''
		Return
	endif
	DbSelectarea("SF1")
	SF1->(dbSetOrder(8))
	If SF1->(dbSeek(xFilial("SF1")+cVarChvNfe))
		if RecLock("SF1",.F.)
			SF1->F1_VEICUL1 := cVeicu1
			SF1->F1_VEICUL2 := cVeicu2
			SF1->F1_VEICUL3 := cVeicu3
			MSUNLOCK()
		else
			MsgInfo("Nota bloqueada para edição por outro usuário, aguarde e tente novamente.", "Atenção")
			Return(.T.)
		endif
	else
		MsgInfo("Contatar Setor de Compras, Pre-nota não lançada."+ CRLF + " Not Found in (SF1)" + CRLF + "Filial : + " + xfilial('SF1') + " Chave : " + cVarChvNfe, "Atenção")
		  
		cVarChvNfe := ''
	endif
	ResetVei()
	restarea(aF1area)
Return



// 35221245985371000108550240002876721002236690

