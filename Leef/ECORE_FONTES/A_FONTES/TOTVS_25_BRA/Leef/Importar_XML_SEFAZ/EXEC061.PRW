#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
//********************************************************************************************************************
User Function TPRODUTO(aProd,aCProd,cFornece,cLoja,aA5Prod,aB1Desc,aLoja)

	Static cProtCod := space(50)


	SetPrvt("oDlg1","oSay1","oSay3","oSay4","oSay2","oGet1","oBtn1","oBtn2")

	oDlg1      := MSDialog():New( 125,1581,326,2135,"Produto X Fornecedor",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 008,008,{||"Produto que vinculara os produtos do fornecedor:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,136,008)
	oSay2      := TSay():New( 032,004,{||"Produto Protheus"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
	oSay3      := TSay():New( 032,076,{||"Descrição"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGet1      := TGet():New( 044,004,{|u| If(PCount()>0,cProtCod:=u,cProtCod)},oDlg1,056,008,'@!',{||lalala(cProtCod)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cProtCod",,)
	oSay4      := TSay():New( 044,072,{||iif(!empty(cProtCod),cDesc,"")},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008)
	oBtn1      := TButton():New( 076,224,"Ok",oDlg1,{ || u_EXEC061(aProd,aCProd,cFornece,cLoja,cProtCod) },037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 076,180,"Cancelar",oDlg1,{ || oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)
Return

static function lalala(cProtCod)

	Static cDesc    := ""

	cDesc:=Posicione("SB1",1,xFilial("SB1")+alltrim(cProtCod),"B1_DESC")

return(cDesc)

//********************************************************************************************************************

USER Function EXEC061(aProd,aCProd,cFornece,cLoja,cProtCod)

	Local nX        := 1
	Local cDescProd := Posicione("SB1",1,xFilial("SB1") + alltrim(cProtCod),"B1_DESC")
	Local nRet      := .T.
	Local nOpc := 3
	Local oModel := Nil

	if empty(cProtCod)
		Alert("Insira um produto")
		Return .F.
	endif
	For nX := 1  to len(aProd)


		oModel := FWLoadModel('MATA061')
		oModel:SetOperation(nOpc)
		oModel:Activate()


		oModel:SetValue('MdFieldSA5','A5_PRODUTO',alltrim(cProtCod))
		oModel:SetValue('MdFieldSA5','A5_NOMPROD',alltrim(cDescProd))

		oModel:SetValue('MdGridSA5','A5_FORNECE',alltrim(cFornece))
		oModel:SetValue('MdGridSA5','A5_LOJA' ,cLoja)
		oModel:SetValue('MdGridSA5','A5_CODPRF' ,alltrim(aProd[nX]))

		If oModel:VldData()
			oModel:CommitData()
		Endif

		If(oModel:HasErrorMessage())
			aMsgDeErro := oModel:GetErrorMessage()
		Endif

		oModel:DeActivate()

		oModel:Destroy()

	Next
	oDlg1:End()
Return nRet
