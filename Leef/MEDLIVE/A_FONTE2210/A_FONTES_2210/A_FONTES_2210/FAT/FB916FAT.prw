#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB916FAT  บAutor  ณClaudio H. Ferreira บ Data ณ  05/01/2015 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de Pedidos Fidelize e seus log's				      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FB916FAT()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Local aCores   := {}
	Local cRoda    := ""
	Local bRoda    := {|| .T.}
	Local xRet     := Nil
	Local nPos	   := 0


	PRIVATE aRotina	 := MenuDef()
	
	PRIVATE cCadastro := "Pedidos de Venda"
	If ( cPaisLoc != "BRA" )
		PRIVATE aArrayAE:={}
		PRIVATE lImpMsg:=.T.
	EndIf


	aCores := {{"Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ)",'ENABLE' },;		//Pedido em Aberto
				{ "!Empty(C5_NOTA).Or.C5_LIBEROK=='E' .And. Empty(C5_BLQ)" ,'DISABLE'},;		   	//Pedido Encerrado
				{ "!Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)",'BR_AMARELO'},;
				{ "C5_BLQ == '1'",'BR_AZUL'},;	//Pedido Bloquedo por regra
				{ "C5_BLQ == '2'",'BR_LARANJA'}}	//Pedido Bloquedo por verba

	If cPaisLoc <> "BRA"
		Aadd(aCores,{})
		Ains(aCores,1)
		aCores[1] := {"AllTrim(C5_NOTA)=='REMITO'","BR_CINZA"}
	Endif

	CursorWait ()

	cFil:= ""

	dbSelectArea("SC5")
	cFil := "C5_MFIDELI = 'S'"
	SC5->(dbSetOrder(1))
	SC5->(dbSetFilter( {|| &cFil }, cFil ))

	mBrowse( 6, 1,22,75,"SC5",,,,,,aCores)

	set filter to

	CursorArrow ()

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Rotina de Criacao de Menu                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function MenuDef()
     
	Private aRotina := {	{	"Pesquisar","AxPesqui"		,0,1,0 ,.F.},;		//"Pesquisar"
							{ "Visualizar","A410Visual"	,0,2,0 ,NIL},;		//"Visual"
							{ "Log Fidelize","u_FBabrlog()"	,0,2,0 ,NIL},;		//"Visual"
							{ "Legenda","A410Legend"	,0,3,0 ,.F.}}		//"Legenda"

Return(aRotina)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Rotina de que abre o log filtrando o pedido 	     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
User function FBabrlog()

	Local cAlias := "SZH"

	Private cCadastro := OemToAnsi("Controle de Integra็ใo")
	Private aRotina := {}
	Private aObjects  := {}

		    	
// Objetos das rotinas de Inclusao, Alteracao, Exclusao e Visualiza็ใo
	AAdd( aObjects, { 100,  60, .T., .T. } )
	AAdd( aObjects, { 100,  40, .T., .T. } )

	AADD( aRotina, {"Pesquisar"  ,"AxPesqui"  , 0, 1 } )
	AAdd( aRotina, { "Visualizar","AxVisual"  , 0, 2 } )
	AAdd( aRotina, { "Legenda"  ,"u_FBCORLEG(.F.)"  , 0, 5 } )

	dbSelectArea(cAlias)

	CursorWait ()

	cFil:= ""
	
	cFil := "ZH_PEDIDO = '"+SC5->C5_NUM+"'"
	SZH->(dbSetOrder(3))
	SZH->(dbSetFilter( {|| &cFil }, cFil ))
		
		
	mBrowse(6,1,22,75,cAlias,,,,,, u_FBCORLEG(.t.))

	set filter to

	CursorArrow ()
return

