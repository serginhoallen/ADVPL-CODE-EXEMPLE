#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH"

CLASS PRICING FROM SYNC

	DATA oFamilia     AS OBJECT
	DATA oExame       AS OBJECT
	DATA oConsumivel  AS OBJECT
	DATA oAcessorio   AS OBJECT
	DATA oTotais      AS OBJECT
	DATA oEqps        AS OBJECT

	DATA aFamilias    AS ARRAY
	DATA aExames      AS ARRAY
	DATA aConsumiveis AS ARRAY
	DATA aAcessorios  AS ARRAY
	DATA aTotais      AS ARRAY
	DATA aEqps        AS ARRAY
	DATA cProposta    AS STRING
	DATA cRevisao     AS STRING
	DATA cModali      AS STRING

	METHOD new() CONSTRUCTOR
	METHOD calculo()
	METHOD jaCadastrado()
	METHOD salvar()
	METHOD retTotais()
	METHOD carregaCalc()

ENDCLASS
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19 		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | new - Construtor da classe 								   |||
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
METHOD new() CLASS PRICING

	::oFamilia     := FAMILIAS():NEW()
	::oExame       := EXAMES():NEW()
	::oConsumivel  := CONSUMIVEIS():NEW()
	::oAcessorio   := ACESSORIOS():NEW()
	::oTotais      := TOTAIS():NEW()
	::oEqps        := EQUIPAMENTO():NEW()

	::aFamilias    := {}
	::aExames      := {}
	::aConsumiveis := {}
	::aAcessorios  := {}
	::aTotais      := {}
	::aEqps        := {}
	::cProposta    := ""
	::cRevisao     := ""
	::cModali      := ""

	::aFamilias    := ::oFamilia:getFamilias()

	RETURN
	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | calculo  | Autor: Samuel Schneider ||Data |12/03/19 	   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | calculo - Construtor da classe 							   |||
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

METHOD calculo() CLASS PRICING
	RETURN _Super:jaCadastrado(::cProposta,::cRevisao,::cModali)

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | carregaCalc  | Autor: Samuel Schneider ||Data |12/03/19    |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | carregaCalc - Construtor da classe 						   |||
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
METHOD carregaCalc(lUpd) CLASS PRICING

	// SETTERS INSTANCIA DOS OBJETOS
	_Super:SetFamilias(::aFamilias)
	_Super:Setters(::oExame,::oConsumivel,::oTotais,Nil,Nil,'',{},{},::oEqps)
	// BUSCA VALORES CADASTRADOS E ALIMENTA OBJETOS
	_Super:LoadCalc(::cProposta,::cRevisao,lUpd,::cModali)

	//RETORNA VALORES CADASTRADOS
	::aFamilias      := _Super:GetFamilia()
	::aExames        := _Super:GetExames()
	::aConsumiveis   := _Super:GetConsumiveis()
	::aTotais	     := _Super:GetTotais()
	::aAcessorios	 := _Super:GetAcessorios()
	::aEqps     	 := _Super:GetEquipamentos()

	RETURN
	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | salvar  | Autor: Samuel Schneider ||Data |12/03/19 		   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | salvar - Construtor da classe 							   |||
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
METHOD salvar(oMdlPrd,oMdlAce,cEqpSave,lTipo,cModalidade,nOpcao) CLASS PRICING

	Local lRet as Logical
	Local cEqp as character

	default lTipo := .T.
	cEqp := ""
	lRet := .F.

	Begin Transaction

		If lTipo //GRAVA O GRID MAIS O CALCULO

			_Super:SetFamilia(::aFamilias)
			_Super:SetExames(::aExames )
			_Super:SetConsumiveis(::aConsumiveis)
			_Super:SetTotais(::aTotais)
			_Super:SetEquipamentos(::aEqps)
			_Super:SetModali(cModalidade)

			If _Super:GravaZP1(::cProposta,::cRevisao,cModalidade)
				If _Super:GravaZP2(::cProposta,::cRevisao,cEqpSave)
					If _Super:atuGridFT600(oMdlPrd,oMdlAce,cEqpSave,nOpcao)
						//U_GetTotImp()
						lRet := .T.
					EndIf
				EndIf
			EndIf

		Else //AQUI FOI UMA ALTERAÇÃO E SE USUARIO NAO ENTROU NO CALCULO, GERA AUTOMATICO UM COM A NOVA REVISAO(UM CALCULO POR REVISAO)

			_Super:SetFamilia(::aFamilias)
			_Super:SetExames(::aExames )
			_Super:SetConsumiveis(::aConsumiveis )
			_Super:SetTotais(::aTotais)
			_Super:SetEquipamentos(::aEqps)

			aEval(::aTotais,{|x| IIF(X[1],cEqp:=X[3],cEqp:= "")})

			If _Super:GravaZP1(::cProposta,::cRevisao,cModalidade)
				If _Super:GravaZP2(::cProposta,::cRevisao,cEqp)
					lRet := .T.
				EndIf
			EndIf

		EndIf

	End Transaction

	If lRet

		//If _Super:ValidBloq(::cProposta,::cRevisao)
		//	lRet := .F.
		//EndIf

	EndIf

	::aFamilias	   := {}
	::aExames      := {}
	::aConsumiveis := {}
	::aTotais      := {}
	::aEqps        := {}

	RETURN lRet

