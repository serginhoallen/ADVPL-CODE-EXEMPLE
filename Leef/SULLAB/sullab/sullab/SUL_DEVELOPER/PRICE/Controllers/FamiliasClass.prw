#INCLUDE "TOTVS.CH"
#INCLUDE "PRICING.CH" 

CLASS FAMILIAS FROM DAO 
	
	 DATA cTable    AS STRING
	 DATA aCampos 	AS ARRAY
	 DATA cAliasFam AS STRING
	 DATA aFamilia  AS ARRAY
	 
	 DATA cSelect  AS STRING
	 DATA cFrom	   AS STRING
	 DATA cJoin	   AS STRING
	 DATA cWhere   AS STRING
	 DATA cOrder   AS STRING
	
	METHOD new() CONSTRUCTOR
	METHOD getFamilias()
	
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
METHOD new() CLASS FAMILIAS
	_Super:New()
	::cSelect  := ""
	::cFrom	   := ""
	::cJoin	   := ""
	::cWhere   := ""
	::cOrder   := ""
	::cTable   := " "+ RetSqlName("ZE2") +" ZE2"
	::aCampos  := {"DISTINCT(ZE2_CODFAM)", "ZE2_DESCFA"}
	::aFamilia := {}
		
RETURN
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | getFamilias  | Autor: Samuel Schneider ||Data |12/03/19    |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | getFamilias - Retorna as Familias 						   |||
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
METHOD getFamilias() CLASS FAMILIAS
 	
   Local oGreen as Object
   Local nX 	 as Numeric 
  
	
   nX     := 0
   oGreen := U_RetResourceObj("BR_VERDE")

	
	For nX := 1 To Len(::aCampos)  
	   	::cSelect   += ::aCampos[nX]+','
	Next nX

   	::cSelect :=  SubStr(::cSelect,1,Len(::cSelect)-1) 
	
   	::cFrom   := ::cTable
  	::cWhere  := " ZE2.ZE2_FILIAL = '"+xFilial("ZE1")+"' AND ZE2.D_E_L_E_T_ <> '*' "
  	::cOrder  := " ZE2.ZE2_CODFAM"  
  	
	::cAliasFam := GetNextAlias()
	_Super:Setters(::cAliasFam,::cSelect,::cFrom,::cJoin,::cWhere,::cOrder)
	_Super:SelectData()
	
	dbSelectArea(::cAliasFam )
	dbGoTop()
	do While (::cAliasFam )->(!Eof())
	
	aAdd(::aFamilia,{.F.,;
		             oGreen,;
		             (::cAliasFam)->ZE2_CODFAM,;
		             AllTrim((::cAliasFam)->ZE2_DESCFA)})
		                    
	(::cAliasFam )->(dbSkip())
	EndDo
   
RETURN ::aFamilia
