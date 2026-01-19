#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH" 
#INCLUDE "FWMVCDEF.CH"

CLASS ACESSORIOS FROM DAO  

	DATA aAcessorios    AS ARRAY
	DATA aCampos        AS ARRAY	 
	DATA aAHead   		AS ARRAY	
	DATA aACESSOR 		AS ARRAY
	DATA aEQP     		AS ARRAY
	DATA aAcess   		AS ARRAY
		
	DATA cTable         AS STRING
	DATA cAliasAces     AS STRING
	
	DATA cSelect  		AS STRING
	DATA cFrom	  		AS STRING
	DATA cJoin	  		AS STRING
	DATA cWhere   		AS STRING
	DATA cOrder   		AS STRING   
	DATA cEQP     		AS STRING 
	
	DATA nCol      		AS INTEGER
 	DATA nLinha    		AS INTEGER 	
	DATA nTotalEqp 		AS INTEGER 
	DATA nTotalGer 		AS INTEGER
	DATA nTotAcs   		AS INTEGER

    DATA oGreen 		AS OBJECT
	DATA oRed 	   		AS OBJECT
	DATA oBlue 			AS OBJECT
	DATA oFontAce  		AS OBJECT 
	DATA oNO       		AS OBJECT
    DATA oOk       		AS OBJECT
    DATA oListAces 		AS OBJECT 
	DATA oTotalEqp 		AS OBJECT
 	DATA oTotalGer 		AS OBJECT 

	 DATA nOpc       AS INTEGER
	
	DATA lRet      		AS BOOLEAN
	
	METHOD new() CONSTRUCTOR
	METHOD getAcessorios()
	METHOD getCodProdEqp()
	METHOD Atualiza()
    METHOD Principal()
    METHOD MontaView()
    METHOD SetVlrTot()   
    METHOD AceFree() 
    METHOD AltAce()
	
ENDCLASS

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19    		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | new - Construtor da classe 						   		   |||
|||			  | 												   		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/	
METHOD new() CLASS ACESSORIOS      

	_Super:New() 
	
	::aAcessorios := {}
	::cSelect     := ""
	::cFrom	      := ""
	::cJoin	      := ""
	::cWhere      := ""
	::cOrder      := ""
	::cTable      := " "+ RetSqlName("SZE") +" SZE "
	::aCampos     := {"ZE_NUMERO","ZE_CONSUM","ZE_VALOR","ZE_OBRIGAT","ZE_DESCON","ZE_QUANT"} 
	::nCol        := 0
	::nLinha      := 0 
	::nTotalEqp   := 0 
	::nTotalGer   := 0
	
	::oTotalEqp   := Nil
 	::oTotalGer   := Nil
 	
 	::lRet        := .F.
 	::aACESSOR    := {} 
	::aAHead      := {} 
	::nTotAcs     := 0
	::aAHead      := {'Marca','','Descrição','Quantidade','Valor'}
	::cEQP        := "" 
	::oListAces   := NIL
	::oFontAce    := TFont():New("Arial",08,14,,.T.,,,,.T.)     
	::aEQP        := {} 
	::aAcess      := {}
	
	::oOk	    := LoadBitmap(GetResources(),"LBOK")
	::oNO	    := LoadBitmap(GetResources(),"LBNO")
	::oGreen    := LoadBitmap(GetResources(),"BR_VERDE")
	::oRed      := LoadBitmap(GetResources(),"BR_VERMELHO")
	::oBlue     := LoadBitmap(GetResources(),"BR_AZUL") 

	::nOpc      := 0
	
RETURN  

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | TelaAcessorios  | Autor: Samuel Schneider | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | TelaAcessorios -Tela Acessorios							   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD Principal() CLASS ACESSORIOS
	
	Local aCoord     as Array 
	Local aWindow    as Array
	Local aColumn    as Array
	
    Local oFather    as Object
	Local oArea      as Object
	Local oText      as Object 
	Local oAreaTot   as Object
	Local oList      as Object
	Local oAreaBut   as Object 
	Local oButt1     as Object
	Local oButt2     as Object
	
	
	Local cText01    as character
	Local cTitulo    as character
	 
	Local lAllClient as logical 

	aCoord      := {000,000,400,800}
	lAllClient 	:= .T. 
	aWindow     := {020,080}
	aColumn     := {078,022}    
	cTitulo     := "Acessórios"
	cText01     := "Acessórios vinculados ao equipamento: "+::cEQP
	
	oArea := FWLayer():New()
	oFather := tDialog():New(aCoord[1],aCoord[2],aCoord[3],aCoord[4],cTitulo,,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oFather:lEscClose := .F.
	oArea:Init(oFather,.F., .F. )
	
	oArea:AddLine("L01",095,.F.)

	oArea:AddCollumn("L01C01",aColumn[01],.F.,"L01") //dados
	oArea:AddCollumn("L01C02",aColumn[02],.F.,"L01") //Totais
	
	oArea:AddWindow("L01C01","TEXT","Equipamento",aWindow[01],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	oText:= oArea:GetWinPanel("L01C01","TEXT","L01")

	@ 002,002 SAY cText01 FONT ::oFontAce COLOR CLR_BLUE Pixel Of oText
	
	oArea:AddWindow("L01C01","LIST","Acessórios",aWindow[02],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	oList	:= oArea:GetWinPanel("L01C01","LIST","L01")
		
	//oArea:AddWindow("L01C02","L01C02P01","Totais",60,.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	//oAreaTot := oArea:GetWinPanel("L01C02","L01C02P01","L01")
	
	oArea:AddWindow("L01C02","FUNC","Funções",100,.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	oAreaBut := oArea:GetWinPanel("L01C02","FUNC","L01")	
	
	oButt1 := tButton():New(002,000,"&Atualizar"		,oAreaBut,{|| ::lRet := .T., oFather:End() } 	,oAreaBut:nClientWidth/2,20,,/*::oFont*/,,.T.,,,,{|| ::nOpc <> MODEL_OPERATION_VIEW} /*bWhen*/)
	oButt2 := tButton():New(026,000,"&Sair"				,oAreaBut,{|| oFather:End() }   ,oAreaBut:nClientWidth/2,20,,/*::oFont*/,,.T.,,,,/*bWhen*/)
	
	self:MontaView(oList)
	//self:SetVlrTot(oAreaTot)
	
	oFather:Activate(,,,.T.,/*valid*/,,/*On Init*/)


RETURN ::lRet

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | TelaAcessorios  | Autor: Samuel Schneider | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | TelaAcessorios -Tela Acessorios							   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/

METHOD  MontaView(oPanel) CLASS ACESSORIOS
		
	::oListAces := TWBrowse():New(0,0,100,100,,::aAHead,{10,10,50,10,10},oPanel)      
	::oListAces:Align := CONTROL_ALIGN_ALLCLIENT
	::oListAces:SetArray( ::aAcess )
	::oListAces:bLine := {|| {IIF(::aAcess[::oListAces:nAt][01],::oOk,::oNo),;
								   ::aAcess[::oListAces:nAt][02],;
						   		   ::aAcess[::oListAces:nAt][03],;
   					   	   		   TRANSFORM(::aAcess[::oListAces:nAt][04],PesqPict("SD2","D2_QUANT")),;
   					   	   		   TRANSFORM(::aAcess[::oListAces:nAt][05],PesqPict("SD2","D2_PRCVEN"))}}
	
	if  ::nOpc <> MODEL_OPERATION_VIEW
		::oListAces:BlDblClick := {|| IIF(::aAcess[::oListAces:nAt][02]:CNAME == ::oGreen:CNAME,SELF:AltAce(::aAcess,::oListAces),.F.),::oListAces:Refresh()}
	EndIf
	
	::oListAces:SetFocus()
	::oListAces:Refresh()
	
	
Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AltAce  | Autor: Samuel Schneider |   | Data |12/03/19     |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AltAce -Validar retirar ou nao um acessorio no preco	   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD AltAce(aAcessor,oListBox) CLASS ACESSORIOS

 	If aAcessor[oListBox:nAT][1]     
	   //SE TRUE->FALSE SUBTRAI O VALOR 
	   aAcessor[oListBox:nAT][1] := .F.
 	   ::nTotalEqp -= aAcessor[oListBox:nAT][5]  
 	   ::nTotalGer -= aAcessor[oListBox:nAT][5]
 	Else
 	   //SE FALSE ->TRUE SOMA O VALOR 
	   aAcessor[oListBox:nAT][1] := .T.
 	   ::nTotalEqp += aAcessor[oListBox:nAT][5]
 	   ::nTotalGer += aAcessor[oListBox:nAT][5]
 	EndIf   
           
 	   //::oTotalEqp:Refresh()
 	   //::oTotalGer:Refresh() 
Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | RetAcessorio  | Autor: Samuel Schneider | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | RetAcessorio - Tela Acessorios							   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD SetVlrTot(oPanel) CLASS ACESSORIOS

		Local cText1     as character
		Local cText2     as character
		
		Local aLin       as Array 
		Local aItem      as Array
		
		aLin    := {002,012,030,040}
		cText1  := "T O T A L  E Q P."
		cText2  := "T O T A L  G E R A L"
		
		::nTotalEqp := 0
		::nTotalGer := 0

		aEval(::aEQP,{|x| IIF(X[3] == ::aEQP[::nCol][::nLinha],::nTotalEqp := X[11],0),::nTotalGer +=X[11]}) 
		
		@ aLin[1],002 SAY cText1 FONT ::oFontAce COLOR CLR_BLUE Pixel Of oPanel
		
   		@ aLin[2],002 MSGET ::oTotalEqp VAR Transform(::nTotalEqp,PesqPict("SD2","D2_PRCVEN")) SIZE 60,08 WHEN .F.  PIXEL OF   oPanel
		
		//@ aLin[3],002 SAY cText2 FONT ::oFontAce COLOR CLR_BLUE Pixel Of oPanel
		
//		@ aLin[4],002 MSGET ::oTotalGer VAR Transform(::nTotalGer,PesqPict("SD2","D2_PRCVEN")) SIZE 60,08 WHEN .F.  PIXEL OF   oPanel


Return 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | getAcessorios  | Autor: Samuel Schneider ||Data |12/03/19  |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | getAcessorios - Retorna acessorios vinculados ao Eqp.	   |||
|||			  | 												   		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
METHOD getAcessorios(cEqp) CLASS ACESSORIOS
	
	Local oGreen as Object
	Local oRed   as Object
	Local nX     as Numeric
	
	nX 		  := 0
	oGreen    := U_RetResourceObj("BR_VERDE")
	oRed      := U_RetResourceObj("BR_VERMELHO")
	
    ::cSelect     := ""
	::aAcessorios := {}
	
	For nX := 1 To Len(::aCampos)  
		::cSelect   += "SZE."+::aCampos[nX]+','
	Next nX
	
	::cSelect:=  SubStr(::cSelect,1,Len(::cSelect)-1) 
	
	::cFrom  := ::cTable
	::cJoin  := "INNER JOIN "+RETSQLNAME('SZA')+" SZA "
	::cJoin  += "ON SZA.ZA_NUMERO = SZE.ZE_NUMERO AND SZA.D_E_L_E_T_ <> '*' "
	::cWhere := "SZE.ZE_FILIAL = '"+xFilial("SZE")+"' AND SZE.D_E_L_E_T_ <> '*' "
	::cWhere += "AND SZE.ZE_CONSUM <> '' AND SZE.ZE_NUMERO = '"+cEqp+"'  "
	::cOrder := "SZE.ZE_NUMERO"
	
   	::cAliasAces := GetNextAlias()
	_Super:Setters(::cAliasAces,::cSelect,::cFrom,::cJoin,::cWhere,::cOrder)
   	_Super:SelectData()
	
	dbSelectArea(::cAliasAces )
	dbGoTop()
	do While (::cAliasAces )->(!Eof())
	
	aAdd(::aAcessorios,{.T.,;
		               	IIF( (::cAliasAces )->ZE_OBRIGAT == '1',oRed,oGreen),;
		               	ALLTRIM((::cAliasAces)->ZE_DESCON),;
		               	(::cAliasAces)->ZE_QUANT,;
		               	(::cAliasAces)->ZE_VALOR,;
		               	(::cAliasAces)->ZE_CONSUM,;
		               	(::cAliasAces)->ZE_NUMERO,;
						(::cAliasAces)->ZE_QUANT})
		                    
	(::cAliasAces )->(dbSkip())
	EndDo
	
RETURN ::aAcessorios

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | getCodProdEqp  | Autor: Samuel Schneider ||Data |12/03/19  |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | getCodProdEqp - Retorna Codigo do Item/Equipamento		   |||
|||			  | 												   		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
METHOD getCodProdEqp(cEqp) CLASS ACESSORIOS

	Local cRet as character
	cRet := ""
	
	dbSelectArea('SZA')
	SZA->(dbSetOrder(1))
	If SZA->(dbSeek(xFilial("SZA")+cEqp))
		cRet := SZA->ZA_CODEQP
	EndIf

RETURN cRet     

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AceFree  | Autor: Samuel Schneider | Data |12/03/19        |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AceFree - Limpa memoria Acessorios						   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD AceFree() CLASS ACESSORIOS

	::aACESSOR  := {} 
	::nTotAcs   := 0
	::cEQP      := ""
	::cEQP      := "" 
	::oListAces := NIL
	::aEQP      := {}  
	::nCol      := 0
	::nLinha    := 0 
	::nTotalEqp := 0 
	::nTotalGer := 0
	::oTotalEqp := Nil
 	::oTotalGer := Nil
 	::aAcess    := {}
	
RETURN
