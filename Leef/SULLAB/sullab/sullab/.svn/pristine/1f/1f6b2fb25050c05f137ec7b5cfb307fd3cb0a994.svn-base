#INCLUDE "TOTVS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ControleProposta
Classe Controller | Aprovar/Rejeitar Proposta Comercial 
@author  Samuel Schneider
@since   24/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
Class ControleProposta

data aProposta as Array
data cProposta as String
data cRevisao  as String

Method New():Constructor()
Method Set()
Method get()
Method Update()

endClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor da Classe
@author  Samuel Schneider
@since   24/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
Method New() Class AprovarProposta

    ::aProposta := {}
    ::cProposta := ""
    ::cRevisao  := ""

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} Set
Seta valore nos atributos que seram usados para retornar dados da tebela
zp7
@author  Samuel Schneider
@since   24/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
Method Set(cProposta,cRevisao) Class AprovarProposta
    ::cProposta := cProposta
    ::cRevisao  := cRevisao
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} get
Seleciona dados da tabela ZP7
@author  Samuel Schneider
@since   24/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
Method get() Class AprovarProposta
   	
    ::aProposta := {}
    
    dbSelectArea('ZP7')
   	ZP7->(dbSetOrder(1))
   	If dbSeek(xFilial('ZP7')+::cProposta+::cRevisao)
	    aadd(::aProposta,{})	
	EndIf

Return ::aProposta
//-------------------------------------------------------------------
/*/{Protheus.doc} Update
Update na tabela ZP7
@author  Samuel Schneider
@since   24/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
Method Update() Class AprovarProposta
Return

