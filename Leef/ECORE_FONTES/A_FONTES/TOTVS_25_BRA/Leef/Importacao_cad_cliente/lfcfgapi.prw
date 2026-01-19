#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"


User Function LFCFGAPI
	Local cFolderA   := 'FOLDER5'
	Local nKK
	Local cFolderB   := 'FOLDER6'

	SetPrvt("oDlg1","oSay1","oTree",'aAITEM')
	oDlg1      := MSDialog():New( 110,221,610,916,"Configuração API - Cliente e Ped. de Venda",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 008,008,{||"TESTE DO SDAY"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,248,032)
	aAITEM:={}
	oTree     := DbTree():New( 052,012,188,268,oDlg1,{|| fAtuObs()},,.T.,.F. )

//	oTree:AddTree(PadR('Pedido Venda',100 ), .F., , , , ,"JSONPV"  )
//	oTree:AddTree('Table SC5',.T.,cFolderA,cFolderB,,,"SC5")

// 	DBADDTREE oTree PROMPT PadR('Pedido Venda',100 ) RESOURCE "BMPTABLE" CARGO "JSONPV"
// 		DBADDTREE oTree PROMPT 'Cab.SC5' OPENED RESOURCE "BMPTABLE" CARGO "SC5"
// 		aCabPV:=fStrSC5()
// 		For nKK:=1 to len(aCabPV)
// 			cCargo:= aCabPV[nKK,1]
// 			DBADDTREE oTree PROMPT aCabPV[nKK,2] OPENED RESOURCE "BMPTABLE" CARGO "SC5"+cCargo
// 				DBADDITEM oTree PROMPT aCabPV[nKK,3] RESOURCE "BMPSXG" CARGO cCargo
// 			DBENDTREE oTree
// 		Next nKK
// 		NX:=1
// 		DBENDTREE oTree
// 		DBADDTREE oTree PROMPT 'Itens.SC6' OPENED RESOURCE "BMPTABLE" CARGO "#0008"
// 			cCargo:='SC6'+strzero(nX,3)
// 			DBADDTREE oTree PROMPT 'Item_'+strzero(nX,3) OPENED RESOURCE "BMPTABLE" CARGO cCargo
// 				DBADDTREE oTree PROMPT "C6_ITEM" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)
// 					DBADDITEM oTree PROMPT 'Autonumber' RESOURCE "BMPSXG" CARGO strzero(nX,3)+'Item'
// 				DBENDTREE oTree
// 				DBADDTREE oTree PROMPT "C6_PRODUTO" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)+"C6_PRODUTO"
// 					DBADDITEM oTree PROMPT 'Product'  RESOURCE "BMPSXG" CARGO strzero(nX,3)+'Product'
// 				DBENDTREE oTree
// 				DBADDTREE oTree PROMPT "C6_QTDVEN" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)+"C6_QTDVEN"
// 					DBADDITEM oTree PROMPT 'SalesQuantity'  RESOURCE "BMPSXG" CARGO strzero(nX,3)+'SalesQuantity'
// 				DBENDTREE oTree
// 				DBADDTREE oTree PROMPT "C6_PRCVEN" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)+"C6_PRCVEN"
// 					DBADDITEM oTree PROMPT 'SalesPrice'  RESOURCE "BMPSXG" CARGO strzero(nX,3)+'SalesPrice'
// 				DBENDTREE oTree
// 				DBADDTREE oTree PROMPT "C6_VALOR" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)+"C6_VALOR"
// 					DBADDITEM oTree PROMPT 'Value'  RESOURCE "BMPSXG" CARGO strzero(nX,3)+'Value'
// 				DBENDTREE oTree
// 				DBADDTREE oTree PROMPT "C6_TES" OPENED RESOURCE "BMPTABLE" CARGO strzero(nX,3)+"C6_TES"
// 					DBADDITEM oTree PROMPT 'InputTypeOutPut'  RESOURCE "BMPSXG" CARGO strzero(nX,3)+'InputTypeOutPut'
// 				DBENDTREE oTree
// 		DBENDTREE oTree
// 	DBENDTREE oTree
//	oTree:odbTree:bRClicked          := { || oTree:DelItem() }
//	"Cargo: "+oTree:GetCargo()
//	"Texto: "+oTree:GetPrompt(.T.)
//	oTree:AddTree('Items',.T.,cFolderA,cFolderB,,,'SC6')

	oTree:AddTree(PadR('Pedido Venda',100 ), .F., , , , ,"JSONPV"  )
	oTree:AddTree('Table SC5',.T.,cFolderA,cFolderB,,,"SC5")
	aCabPV:=fStrSC5()
	For nKK:=1 to len(aCabPV)
		cCargo:= aCabPV[nKK,1]
		oTree:AddTree(aCabPV[nKK,2],.T.,cFolderA,cFolderB,,,aCabPV[nKK,2])
		oTree:TreeSeek(aCabPV[nKK,2])
		oTree:Refresh()
		oTree:SetFocus()
		oTree:AddItem(aCabPV[nKK,3],cCargo, cFolderA, cFolderB,,, 2)
		oTree:EndTree()
		oTree:TreeSeek("SC5")
	Next nKK
	oTree:EndTree()

	nX:=1
	oTree:TreeSeek("JSONPV")
	oTree:SetFocus()
	oTree:AddTree('Items',.T.,cFolderA,cFolderB,,,'SC6')
	oTree:TreeSeek('SC6')
	// For nx:= 1 to len( )
	// O For dos itens no Json 
	aItemPv:=fStrSC6()
	cPosIt:= strzero(nX,3)
	oTree:AddTree('Item_'+cPosIt,.T.,cFolderA,cFolderB,,,'it'+cPosIt)
	For nKK:=1 to len(aItemPv)
		cCargo:= cPosIt+aItemPv[nKK,1]
		oTree:AddTree(aItemPv[nKK,2],.T.,cFolderA,cFolderB,,,cCargo)
			oTree:TreeSeek(cPosIt+aItemPv[nKK,1])
			oTree:AddItem(aItemPv[nKK,3],"#"+cCargo, cFolderA, cFolderB,,, 2)
			aadd(aAITEM,{"#"+cCargo,aItemPv[nKK,3],aItemPv[nKK,2]})
		oTree:EndTree()
		oTree:TreeSeek('it'+cPosIt)
	Next nKK
	oTree:EndTree()
//		For nX  := 1 To Len (oItems)
// // 			cCargo:='SC6'+strzero(nX,3)
// // 			oTree:AddTree('Item_'+strzero(nX,3),.T.,cFolderA,cFolderB,,,cCargo)
// // 				oTree:TreeSeek(cCargo)
// // 				oTree:Refresh()
// // 				oTree:SetFocus()
// // 				cCargo:=strzero(nX,3)+'PrdCbc'
// // 				oTree:AddTree("C6_PRODUTO",.t., cFolderA, cFolderB,,,cCargo)
// // 					oTree:TreeSeek(cCargo)
// // 					oTree:Refresh()
// // 					oTree:SetFocus()
// // 					oTree:AddItem('Product',strzero(nX,3)+'Product', cFolderA, cFolderB,,, 2)
// // 				oTree:EndTree()
// // 
// // 				cCargo:=strzero(nX,3)+'QTDV'
// // 				oTree:AddTree("C6_QTDVEN",.t., cFolderA, cFolderB,,,cCargo)
// // 					oTree:TreeSeek(cCargo)
// // 					oTree:Refresh()
// // 					oTree:SetFocus()
// // 
// // 				oTree:AddItem('SalesQuantity',strzero(nX,3)+'SalesQuantity', cFolderA, cFolderB,,, 2)
// // 				oTree:EndTree()
// // 
// // 				cCargo:=strzero(nX,3)+'PRCV'
// // 				oTree:AddTree("C6_PRCVEN",.t., cFolderA, cFolderB,,,cCargo)
// // 					oTree:TreeSeek(cCargo)
// // 					oTree:Refresh()
// // 					oTree:SetFocus()
// // 				oTree:AddItem('SalesPrice',strzero(nX,3)+'SalesPrice', cFolderA, cFolderB,,, 2)
// // 				oTree:EndTree()
// // 
// // 				cCargo:=strzero(nX,3)+'VLR'
// // 				oTree:AddTree("C6_VALOR",.t., cFolderA, cFolderB,,,cCargo)
// // 					oTree:TreeSeek(cCargo)
// // 					oTree:Refresh()
// // 					oTree:SetFocus()
// // 				oTree:AddItem("Value",strzero(nX,3)+'Value', cFolderA, cFolderB,,, 2)
// // 				oTree:EndTree()
// // 
// // 				cCargo:=strzero(nX,3)+'TES'
// // 				oTree:AddTree("C6_TES",.T., cFolderA, cFolderB,,,cCargo)
// // 					oTree:TreeSeek(cCargo)
// // 					oTree:Refresh()
// // 					oTree:SetFocus()
// // 				oTree:AddItem("InputTypeOutPut",strzero(nX,3)+'InputTypeOutPut', cFolderA, cFolderB,,, 2)
// // 				oTree:EndTree()
// // 
// // 			oTree:EndTree()
//		Next nX
	oTree:EndTree()
	oDlg1:Activate(,,,.T.)
Return

static function DTPOS(oTree,cCargo,lFecha)
	default lFecha := .F.
	if lFecha
		//oTree:TreeSeek(cCargo)
		oTree:EndTree()
	endif
	oTree:TreeSeek(cCargo)
	oTree:Refresh()
	oTree:SetFocus()
return

static Function fStrSC5
	local aCabPv := {}
	aadd(aCabPv,{'100101',"C5_TIPO"   ,'typeNBD'})
	aadd(aCabPv,{'100102',"C5_CLIENTE",'Client'})
	aadd(aCabPv,{'100103',"C5_LOJACLI",'Store'})
	aadd(aCabPv,{'100104',"C5_LOJAENT",'DeliveryStore'})
	aadd(aCabPv,{'100105',"C5_CONDPAG",'PaymentTerms'})
	aadd(aCabPv,{'100106',"C5_MENNOTA",'MessageForNote'})
	aadd(aCabPv,{'100107',"C5_NATUREZ",'Nature'})
return(aCabPv)

static Function fStrSC6
	local aItemPV := {}
	aadd(aItemPV,{'101',"C6_PRODUTO",'Product'})
	aadd(aItemPV,{'102',"C6_QTDVEN",'SalesQuantity'})
	aadd(aItemPV,{'103',"C6_PRCVEN",'SalesPrice'})
	aadd(aItemPV,{'104',"C6_VALOR","Value"})
	aadd(aItemPV,{'105',"C6_TES","InputTypeOutPut"})
return(aItemPV)

//"C6_PRODUTO",'Product'
//"C6_QTDVEN",'SalesQuantity'
//"C6_PRCVEN",'SalesPrice'
//"C6_VALOR","Value"
//"C6_TES","InputTypeOutPut"




	//  USER PROCEDURE MyTree()
	//
	//            Local oDlg
	//            Local oTExdbTree
	//
	//            PUBLIC __TTSINUSE := .T.      //(Para uso no IDE RecLock precisa disso)
	//            PUBLIC __TTSPUSH  := Array(0) //(Para uso no IDE RecLock precisa disso)
	//            PUBLIC __cLogSiga := ""       //(Para uso no IDE GravaLog em RecLock precisa disso)
	//
	//            // Cria um diálogo
	//            DEFINE DIALOG oDlg TITLE "Teste de DBTree" FROM 10,10 TO 400,700 COLOR CLR_BLACK,CLR_WHITE PIXEL
	//
	//            // Cria o DbTree no diálogo, ocupando o tamanho total do mesmo
	//            DEFINE TExTree oTExdbTree FROM 00,00 TO oDlg:nHeight,oDlg:nWidth OF oDlg CARGO
	//
	//            DBADDTREE oTExdbTree PROMPT "Menu 001" RESOURCE "BMPTABLE" CARGO "#0001"
	//                      DBADDITEM oTExdbTree PROMPT "Item 001" RESOURCE "BMPSXG" CARGO "#0002"
	//            DBENDTREE oTExdbTree
	//
	//            DBADDITEM oTExdbTree PROMPT "Item 002" RESOURCE "BMPTRG"   CARGO "#0003"
	//            DBADDITEM oTExdbTree PROMPT "Item 003" RESOURCE "BMPCONS"  CARGO "#0004"
	//            DBADDITEM oTExdbTree PROMPT "Item 004" RESOURCE "BMPPARAM" CARGO "#0005"
	//            DBADDTREE oTExdbTree PROMPT "Menu 002" OPENED RESOURCE "BMPTABLE" CARGO "#0006"
	//                      DBADDITEM oTExdbTree PROMPT "Item 005" RESOURCE "BMPSXG" CARGO "#0007"
	//                      DBADDTREE oTExdbTree PROMPT "Menu 003" OPENED RESOURCE "BMPTABLE" CARGO "#0008"
	//                                DBADDITEM oTExdbTree PROMPT "Item 006" RESOURCE "BMPSXG" CARGO "#0009"
	//                                DBADDTREE oTExdbTree PROMPT "Menu 004" OPENED RESOURCE "BMPTABLE" CARGO "#0010"
	//                                          DBADDITEM oTExdbTree PROMPT "Item 007" RESOURCE "BMPSXG" CARGO "#0011"
	//                                DBENDTREE oTExdbTree
	//                                DBADDITEM oTExdbTree PROMPT "Item 008" RESOURCE "BMPSXG" CARGO "#0012"
	//                      DBENDTREE oTExdbTree
	//            DBENDTREE oTExdbTree
	//            DBADDITEM oTExdbTree PROMPT "Item 009" RESOURCE "BMPSXB"   CARGO "#0013"
	//
	//            oTExdbTree:odbTree:bRClicked          := { || oTExdbTree:DelItem() }
	//
	//  ACTIVATE DIALOG oDlg CENTER ON INIT ShowNodeTree(@oTExdbTree)
	//
	//  Return
	//
	//  Static Function ShowNodeTree(oTExdbTree)
	//
	//            Local cCargo
	//
	//            IF TreeSeek( @oTExdbTree , "#0013" , "T_CARGO" , @cCargo )
	//                      MsgInfo( "Seek: " + cCargo + CRLF + "GetCargo: " + oTExdbTree:GetCargo() )
	//            EndIF
	//
	//  Return( TreeSeek( @oTExdbTree , "#0013" , "T_CARGO" , @cCargo ) )
	//
	//  Static Function TreeSeek( odbTree , cKeySeek , cIndexKey , cCargo )
	//
	//            Local aIndexes   := Array(0)
	//
	//            Local cAliasTree := odbTree:cArqTree
	//            Local cKey       := ""
	//
	//            Local lFound     := .F.
	//
	//            Local nOrder
	//
	//            (cAliasTree)->(aEval(Array(10),{|x,y|cKey:=IndexKey(y),IF(!Empty(cKey),aAdd(aIndexes,{y,cKey}),NIL)}))
	//
	//            DEFAULT cIndexKey := "T_CARGO"
	//            cIndexKey         := Upper( AllTrim( cIndexKey ) )
	//
	//            nOrder            := aScan( aIndexes , { |aBag| aBag[2] == cIndexKey } )
	//            IF ( nOrder == 0 )
	//                      cIndexKey := "T_CARGO"
	//                      nOrder    := aScan( aIndexes , { |aBag| aBag[2] == cIndexKey } )
	//            EndIF
	//
	//            (cAliasTree)->( dbSetOrder( aIndexes[nOrder][1] ) )
	//            lFound                              := ( cAliasTree )->( dbSeek( cKeySeek , .F. ) )
	//
	//      IF ( lFound )
	//                      lFound        := odbTree:TreeSeek( ( cAliasTree )->T_CARGO )
	//                      IF ( lFound )
	//                           cCargo   := odbTree:GetCargo(( cAliasTree )->T_IDCODE)
	//                      EndIF
	//            EndIF
	//
	//  Return( lFound )



Static Function fAtuObs()
	Local aArea := GetArea()
	Local cCargo := oTree:GetCargo()
	Local nEncont := 0
	cGetObs := ""
	//Se tiver cargo
	If !Empty(cCargo)
		if left(cCargo,1) == "#"
			nEncont := aScan(aAITEM,{|x| x[1] == cCargo })
			If nEncont > 0
				Alert(aAitem[nEncont,2]+ " -> "+ aAitem[nEncont,3])
			EndIf
		endif
	EndIf
	//oGetObs:Refresh()
	RestArea(aArea)
Return




