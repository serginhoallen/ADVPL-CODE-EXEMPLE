#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH" 

CLASS EXAMES FROM DAO 
	
 	DATA cTable        AS STRING
	DATA aCampos       AS ARRAY
	DATA cAliasExame   AS STRING
	DATA aExames       AS ARRAY
	
	DATA cSelect  AS STRING
	DATA cFrom	  AS STRING
	DATA cJoin	  AS STRING
	DATA cWhere   AS STRING
	DATA cOrder   AS STRING
	
	METHOD new() CONSTRUCTOR
	METHOD getExames()
	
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
METHOD new() CLASS EXAMES
	
	::cSelect  := ""
	::cFrom	   := ""
	::cJoin	   := ""
	::cWhere   := ""
	::cOrder   := ""
	::cTable   := " "+ RetSqlName("ZE1") +" ZE1 "
	::aCampos  := {"ZE1.ZE1_CODIGO","ZE1.ZE1_DESC","ZE2.ZE2_CODFAM","ZE2.ZE2_DESCFA"}
	
	::aExames  := {}
	
RETURN
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | getExames  | Autor: Samuel Schneider ||Data |12/03/19      |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | getExames - Retorna os exames					   		   |||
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
METHOD getExames(cFamilia) CLASS EXAMES

	Local oGreen as Object
	Local nX as Numeric
	
	nX         := 0
	oGreen     := U_RetResourceObj("BR_VERDE")
	::cSelect  := ""
	::aExames  := {}

	For nX := 1 To Len(::aCampos)  
	   	::cSelect   += ::aCampos[nX]+','
	Next nX
	
   	::cSelect :=  SubStr(::cSelect,1,Len(::cSelect)-1)
	
   	::cFrom   := ::cTable
   	::cJoin   := " INNER JOIN "+RETSQLNAME('ZE2')+" ZE2 ON "
   	::cJoin   += " ZE2.ZE2_FILIAL = ZE1.ZE1_FILIAL "
   	::cJoin   += " AND ZE2.ZE2_CODIGO = ZE1.ZE1_CODIGO "
   	::cJoin   += " AND ZE2.D_E_L_E_T_ <> '*' "            
 	::cJoin   += " AND ZE2.ZE2_CODFAM = '"+ cFamilia +"' " 
   	::cWhere  := " ZE1.ZE1_FILIAL = '"+xFilial("ZE1")+"' "  
  	::cWhere  += " AND ZE1.D_E_L_E_T_ <> '*' " 
  	::cOrder  := " ZE1.ZE1_CODIGO "
	
	::cAliasExame := GetNextAlias()
	_Super:Setters(::cAliasExame,::cSelect,::cFrom,::cJoin,::cWhere,::cOrder)
	_Super:SelectData()
	
	dbSelectArea(::cAliasExame )
	dbGoTop()
	do While (::cAliasExame )->(!Eof())
	
	aAdd(::aExames,{.F.,;
		            oGreen,;
		           (::cAliasExame)->ZE1_CODIGO,;
		            ALLTRIM((::cAliasExame)->ZE1_DESC),;
		            0,;
		            ALLTRIM((::cAliasExame)->ZE2_DESCFA),;
		           (::cAliasExame)->ZE2_CODFAM})
	
	(::cAliasExame )->(dbSkip())
	EndDo
	

RETURN ::aExames