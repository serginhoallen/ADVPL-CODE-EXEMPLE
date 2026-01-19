#INCLUDE "TOTVS.CH"
#INCLUDE "PRICING.CH" 

Class EQUIPAMENTO FROM DAO

	DATA cEqp      AS STRING
	DATA cTable    AS STRING
	DATA cAliasEqp AS STRING
	DATA aCampos   AS ARRAY
	DATA aNovos    AS ARRAY
	DATA aSemi     AS ARRAY
	DATA aRetEqp   AS ARRAY
	
	DATA cSelect   AS STRING
	DATA cFrom	   AS STRING
	DATA cJoin	   AS STRING
	DATA cWhere    AS STRING
	DATA cOrder    AS STRING
	DATA cModali   AS STRING

	DATA bNovComto AS STRING
	DATA bNovVenda AS STRING
	DATA bNovAlug AS STRING
	DATA bNovLeas AS STRING

	DATA bSemiComto AS STRING
	DATA bSemiVenda AS STRING
	DATA bSemiAlug AS STRING
	DATA bSemiLeas AS STRING

	DATA bAtuNovoGrid AS STRING
	DATA bAtuSemiGrid AS STRING
	
	DATA oAcessorios  AS OBJECT
	DATA oConsumiveis AS OBJECT 
	DATA oManutencao  AS OBJECT
	
	METHOD new() CONSTRUCTOR
	METHOD GetEquipamentos()
	METHOD setCodEqp()
	METHOD setAEqp()
	METHOD getAEqp()
	METHOD SetGridNovoAtu()
	METHOD SetGridSemiAtu()
	METHOD GetAtuNovoGrid()
	METHOD GetAtuSemiGrid()
	METHOD setModali()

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
METHOD new() CLASS EQUIPAMENTO

	::cEqp 	    := ""
	::cTable    := " "+ RetSqlName("SZF") +" SZF "
	::aRetEqp   := {}
	::cAliasEqp := ""
	::cSelect   := "" 
	::cFrom	    := ""
	::cJoin	    := ""
	::cWhere    := ""
	::cOrder    := ""
	::aCampos   := {"SZF.ZF_NUMERO",;
	                "SZF.ZF_DESCRIC",;
					"SZG.ZG_MODALID",;
					"SZG.ZG_ANOFABR",;
					"SZG.ZG_VALOR",;
					"SZG.ZG_CURVA",;
					"SZG.ZG_VLRFINA",;
					"SZG.ZG_NUMSERI",;
					"SZG.ZG_TIPO"} 
	::cModali   := ""

	::bNovComto := ""
	::bNovVenda := ""
	::bNovAlug  := ""
	::bNovLeas  := ""

	::bSemiComto := ""
	::bSemiVenda := ""
	::bSemiAlug  := ""
	::bSemiLeas  := ""

	::bAtuNovoGrid := ""
	::bAtuSemiGrid := ""
	
	::oAcessorios  := ACESSORIOS():New()
	::oConsumiveis := CONSUMIVEIS():New()
	::oManutencao  := MANUTENCAO():New()

	self:SetGridNovoAtu()
	self:SetGridSemiAtu()

RETURN

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | GetEquipamentos|Autor: Samuel Schneider ||Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | GetEquipamentos - Construtor da classe 			   		   |||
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
METHOD GetEquipamentos() CLASS EQUIPAMENTO 
	
    lRet     := .F.
	nCrvCli  := 0
	nCusto   := 0
	nPerCrv  := 0
	cCurva   := ""
	cDescCurva := ""
	nVlrAce    := 0
	aAcessor   := {}
	nVlrTotal  := 0
	nVlrMan    := 0

	If !Empty(::oConsumiveis:aCrvCli)
		aEval(::oConsumiveis:aCrvCli,{|x| IIF(x[1],nCrvCli := x[5],0)})
	EndIf
	
	SELF:aRetEqp := {}
	::cSelect  := ""
	
	For nX := 1 To Len(::aCampos)  
	   	::cSelect   += ::aCampos[nX]+','
	Next nX

   	::cSelect :=  SubStr(::cSelect,1,Len(::cSelect)-1) 
	
   	::cFrom   := ::cTable
   	::cJoin   := "INNER JOIN "+RetSqlName("SZG")+" SZG "
	::cJoin   += "ON SZG.ZG_FILIAL  = SZF.ZF_FILIAL "
	::cJoin   += "AND SZG.ZG_NUMERO = SZF.ZF_NUMERO "
	If !empty(SELF:cModali)
		::cJoin   += "AND SZG.ZG_MODALID = '"+SELF:cModali+"' "
	EndIf
	::cJoin   += "AND SZG.D_E_L_E_T_ <> '*' "
  	::cWhere  := "SZF.ZF_FILIAL = '"+xFilial("SZF")+"' AND SZF.D_E_L_E_T_ <> '*' "
  	::cWhere  += "AND SZF.ZF_SITUACA = '1' AND SZF.ZF_NUMERO = '"+SELF:cEqp+"' "
  	::cOrder  := "ZF_NUMERO"  
  	
	::cAliasEqp := GetNextAlias()
	_Super:Setters(::cAliasEqp,::cSelect,::cFrom,::cJoin,::cWhere,::cOrder)
	_Super:SelectData()

	//MANUTENCAO
	::oManutencao:Set(SELF:cEqp,Iif(Empty(M->ADY_CLIENT),M->ADY_CODIGO,M->ADY_CLIENT),Iif(!Empty(M->ADY_LOJENT),M->ADY_LOJENT,M->ADY_LOJA))
	If ::oManutencao:GetResult()
		nVlrMan := ::oManutencao:vlrTotal
	EndIf

	dbSelectArea(::cAliasEqp )
	dbGoTop()
	do While (::cAliasEqp )->(!Eof())

		   aAcessor  := {}
		   cEqp      := ::oAcessorios:getCodProdEqp((::cAliasEqp )->ZF_NUMERO)
		   aAcessor  := ::oAcessorios:getAcessorios((::cAliasEqp )->ZF_NUMERO)
	       aEval(aAcessor,{|x| nVlrAce += x[5]})
		   u_RetValCrv(cEqp,@nPerCrv,@cCurva,@nCusto,nCrvCli) 

		   If (::cAliasEqp )->ZG_CURVA == '1'
				cDescCurva := 'LowPrice'
		   ElseIf  (::cAliasEqp )->ZG_CURVA == '2'
		   		cDescCurva := 'BudGet'	
		   ElseIf  (::cAliasEqp )->ZG_CURVA == '3'
		   		cDescCurva := 'HighPrice'
		   EndIf

			If SELF:cModali == '4'
			    nValCust    := (U_PrecStd(cEqp)) //EQUIPAMENTO MAIS ACESSORIO 
				nValCust    := nValCust/(1-nCrvCli) //vlr unit equipamento com curva do cliente
				nVlrTotal	:= nValCust/(1-nPerCrv) //vlr unit equipamento com curva do produto
			Else
				nVlrTotal  := (::cAliasEqp )->ZG_VALOR
			EndIf

		   aAdd(SELF:aRetEqp,{.F.,;
						      (::cAliasEqp )->ZF_NUMERO,;
							  (::cAliasEqp )->ZF_DESCRIC,;
							  (::cAliasEqp )->ZG_MODALID,;
							  (::cAliasEqp )->ZG_ANOFABR,;
							  (::cAliasEqp )->ZG_VALOR,;
							   0,;
							  (::cAliasEqp )->ZG_CURVA,;
							  cDescCurva,;
							  (::cAliasEqp )->ZG_VLRFINA,;
							  (::cAliasEqp )->ZG_NUMSERI,;
							  (::cAliasEqp )->ZG_TIPO,;
							  cEqp,;
							  nVlrTotal,;
							  nVlrAce,;
							  0,;
							  nVlrMan})
		nVlrAce := 0		
                 
	(::cAliasEqp )->(dbSkip())
	EndDo

	If !Empty(SELF:aRetEqp)
		lRet := .t.
		/*If !Empty(cModalidade)
			If cModalidade == '2' 
				If aScan(SELF:aRetEqp,{|x| x[SELEQP_NOVALUGVLR] == 0 .and. x[SELEQP_SEMALUGVLR] == 0 }) > 0
					lRet := .F.
				EndIf
			EndIf
		EndIf*/
	EndIf
	
RETURN lRet                                 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
METHOD setCodEqp(cEqp) CLASS EQUIPAMENTO
	SELF:cEqp := cEqp
RETURN

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setModali  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setModali - Setter Modalidade   						   |||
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
METHOD setModali(cModali) CLASS EQUIPAMENTO
	
	do case
		case cModali == '4'
			SELF:cModali := '1'
		case cModali == '2' 
			SELF:cModali := '2'
		case cModali == '3' 
			SELF:cModali := '3'	
		case cModali == '1' 
			SELF:cModali := '4'		
	End Case

RETURN

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
METHOD SetAEqp(aRetEQP) CLASS EQUIPAMENTO
	SELF:aRetEqp := {} 
	
	If !empty(aRetEQP)
		SELF:aRetEqp := aRetEQP
	EndIf	

RETURN


/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
METHOD getAEqp() CLASS EQUIPAMENTO

RETURN SELF:aRetEqp

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
METHOD GetAtuNovoGrid(cModali) CLASS EQUIPAMENTO

	do case
		case cModali == '1'
			::bAtuNovoGrid := SELF:bNovComto 
		case cModali == '2' 
			::bAtuNovoGrid := SELF:bNovAlug
		case cModali == '3' 
			::bAtuNovoGrid := SELF:bNovLeas
		case cModali == '4'
			::bAtuNovoGrid := SELF:bNovVenda

	End Case

RETURN SELF:bAtuNovoGrid

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
METHOD GetAtuSemiGrid(cModali) CLASS EQUIPAMENTO

	do case
		case cModali == '1'
			::bAtuSemiGrid := SELF:bSemiComto 
		case cModali == '2' 
			::bAtuSemiGrid := SELF:bSemiAlug
		case cModali == '3' 
			::bAtuSemiGrid := SELF:bSemiLeas
		case cModali == '4'
			::bAtuSemiGrid := SELF:bSemiVenda

	End Case

RETURN SELF:bAtuSemiGrid
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setGridNovo  | Autor: Samuel Schneider ||Data |12/03/19	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setGridNovo - SetGrid						   |||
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
Method SetGridNovoAtu() CLASS EQUIPAMENTO

//E Q U I P A M E N T O  -  N O V O 
SELF:bNovComto := {||{ IIF(aListNovo[oListNovo:nAt][SELEQP_MARCA],oOk,oNo),;
	                   aListNovo[oListNovo:nAt][SELEQP_CODIGO],;
					   aListNovo[oListNovo:nAt][SELEQP_DESCRI],;
					   aListNovo[oListNovo:nAt][SELEQP_DESCCURVA],;
					   aListNovo[oListNovo:nAt][SELEQP_QUANTI],;
					   TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VLRCOMO],PesqPict("SD2","D2_PRCVEN")),;
					   TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}
					  	
SELF:bNovVenda := {||{ IIF(aListNovo[oListNovo:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListNovo[oListNovo:nAt][SELEQP_CODIGO],;
						aListNovo[oListNovo:nAt][SELEQP_DESCRI],;
						aListNovo[oListNovo:nAt][SELEQP_DESCCURVA],;
						aListNovo[oListNovo:nAt][SELEQP_QUANTI],;
						TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;
					    TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

SELF:bNovAlug  := {|| { IIF(aListNovo[oListNovo:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListNovo[oListNovo:nAt][SELEQP_CODIGO],;
						aListNovo[oListNovo:nAt][SELEQP_DESCRI],;
						aListNovo[oListNovo:nAt][SELEQP_DESCCURVA],;
						aListNovo[oListNovo:nAt][SELEQP_QUANTI],;
						TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;				
					    TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}
						
SELF:bNovLeas  := {||{ IIF(aListNovo[oListNovo:nAt][SELEQP_MARCA],oOk,oNo),;
	                  aListNovo[oListNovo:nAt][SELEQP_CODIGO],;
					  aListNovo[oListNovo:nAt][SELEQP_DESCRI],;
					  aListNovo[oListNovo:nAt][SELEQP_DESCCURVA],;
					  aListNovo[oListNovo:nAt][SELEQP_QUANTI],;
					  TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;
					  aListNovo[oListNovo:nAt][SELEQP_VLRFINA],;
					  TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}
	
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setCodEqp  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setCodEqp - Construtor da classe 						   |||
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
Method SetGridSemiAtu() CLASS EQUIPAMENTO

//E Q U I P A M E N T O - S E M I N O V O 

SELF:bSemiComto := {||{ IIF(aListSemi[oListSemi:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListSemi[oListSemi:nAt][SELEQP_CODIGO],;
						aListSemi[oListSemi:nAt][SELEQP_DESCRI],;
						aListSemi[oListSemi:nAt][SELEQP_DESCCURVA] ,;
						aListSemi[oListSemi:nAt][SELEQP_NUMSERI],;
						aListSemi[oListSemi:nAt][SELEQP_ANOFAB],;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRCOMO],PesqPict("SD2","D2_PRCVEN")),;
					    TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

		
SELF:bSemiVenda := {||{ IIF(aListSemi[oListSemi:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListSemi[oListSemi:nAt][SELEQP_CODIGO],;
						aListSemi[oListSemi:nAt][SELEQP_DESCRI],;
						aListSemi[oListSemi:nAt][SELEQP_DESCCURVA],;
						aListSemi[oListSemi:nAt][SELEQP_NUMSERI],;
						aListSemi[oListSemi:nAt][SELEQP_ANOFAB],;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

SELF:bSemiAlug  := {||{ IIF(aListSemi[oListSemi:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListSemi[oListSemi:nAt][SELEQP_CODIGO],;
						aListSemi[oListSemi:nAt][SELEQP_DESCRI],;
						aListSemi[oListSemi:nAt][SELEQP_DESCCURVA],;
						aListSemi[oListSemi:nAt][SELEQP_NUMSERI],;
						aListSemi[oListSemi:nAt][SELEQP_ANOFAB],;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

SELF:bSemiLeas  := {||{ IIF(aListSemi[oListSemi:nAt][SELEQP_MARCA],oOk,oNo),;
	                    aListSemi[oListSemi:nAt][SELEQP_CODIGO],;
						aListSemi[oListSemi:nAt][SELEQP_DESCRI],;
						aListSemi[oListSemi:nAt][SELEQP_DESCCURVA],;
						aListSemi[oListSemi:nAt][SELEQP_NUMSERI],;
						aListSemi[oListSemi:nAt][SELEQP_ANOFAB],;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN")),;
						TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRFINA],PesqPict("SD2","D2_PRCVEN")),;
					 	TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

RETURN