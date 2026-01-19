#include "totvs.ch"
#include "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

// Textos da Classe()
#Define TXT_CLSS_001    ""
#Define TXT_CLSS_002    ""
#Define TXT_CLSS_003    ""
#Define TXT_CLSS_004    ""
#Define TXT_CLSS_005    ""


Class xmLeef
	Data oXML           as object
	Data cArqXml        as Character
	Data cMsgErr        as Character
	Data CNAME          as Character
	Data CPATH          as Character
	Data CTEXT          as Character
	Data lRetxmLF       as Logical
	Data nRetErr        as Numeric
	Data nFilhos        as Numeric
	Data nManos         as Numeric
	Data nRetErr        as Numeric
	Data aNoHxml        as Array
	Data cXSD			as Character
	Method New() CONSTRUCTOR
	Method Proximo()        // oXML:DOMNextNode()       - Logico  (Vai para o proximo irmão / mesmo nivel )
	Method Anterior()       // oXML:DOMPrevNode()       - Logico  (Volta para o irmão anterior) / mesmo Nivel
	Method TemNode()        // oXML:DOMHasNextNode()    - Logico  (Verifica se tem o proximo irmão / mesmo nivel )
	Method TemNodeAnt()     // oXML:DOMHasPrevNode()    - Logico  (Verifica se tem o irmão anterior) / mesmo Nivel
	Method TemFilho()       // oXML:DOMHasChildNode()   - Logico  (Verifica se tem de Filhos referente ao Node em que está posicionado , definindo se é pai ou nao.)
	Method TemPai()         // oXML:DOMHasParentNode()  - Logico  (se tem um nivel acima)
	Method ContaFilhos()    // oXML:DOMChildCount() )   - Numerico(Conta numero de Filhos do pai(referente ao Node) em que está posicionado.)
	Method ContaManos()     // oXML:DOMSiblingCount()   - Numerico(Conta os nodes no mesmo nivel)
	Method Entra()          // oXML:DOMChildNode()      - Logico  (entra um nivel / Vai um nivel abaixo )
	Method Volta()          // oXML:DOMParentNode()     - Logico  (Volta um Nivl / Vai um nivel acima )
	Method Posicao()        // oXML:DOMSiblingPosition()- Numerico(Retorna a posicao em relacao aos Nodes do mesmo nivel, comeca em 1)
	Method Filhos()         // oXML:DOMGetChildArray()  - Array   (Retorna um array de subarray, contendo o nome e o valor de cada nó filho do nó atual do XML)
	// aChildren[1] -> ARRAY (    2) [...]
	//                aChildren[1][1] -> C (    5) [Chave/Campo]
	//                aChildren[1][2] -> C (   16) [Conteudo]
	// Method toArr(cNode)
	Method PrsSch()			// oXML:ParseSchema( cXSD ) - Logico (Retorno Verdadeiro em caso de sucesso na validação do schema) Executa a Validação do XML que foi executado o parse com o sche
End Class

Method New(_cArqXml) Class xmLeef
	Default _cArqXml  	:= ''
	::cArqXml         	:= _cArqXml
	::cMsgErr         	:= ''
	::CNAME           	:= ''
	::CPATH           	:= ''
	::CTEXT           	:= ''
	::lRetxmLF        	:= .T.
	::nRetErr         	:= 0
	::nFilhos         	:= 0
	::nManos          	:= 0
	::aNoHxml         	:= {}
	::cXSD				:=''
	if len( alltrim( ::cArqXml ) ) > 0
		::oXML := TXMLManager():New()
		if !(::oXML:Parse( ::cArqXml ))
			::nRetErr   := -1
			::cMsgErr   := ::oXML:Error()
			::lRetxmLF  := .F.
			return
		endif
		UpdVarDom()
	endif
Return Self




Method Proximo()  Class xmLeef
	local lRetLeef := ::oXML:DOMNextNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)   //        - Logico  (Vai para o proximo irmão / mesmo nivel )
Method Anterior() Class xmLeef
	local lRetLeef := ::oXML:DOMPrevNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)   //  - Logico  (Volta para o irmão anterior) / mesmo Nivel

Method TemNode() Class xmLeef
	local lRetLeef := ::oXML:DOMHasNextNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)      //  - Logico  (Verifica se tem o proximo irmão / mesmo nivel )

Method TemNodeAnt() Class xmLeef
	local lRetLeef := ::oXML:DOMHasPrevNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef) //  - Logico  (Verifica se tem o irmão anterior) / mesmo Nivel


Method TemFilho() Class xmLeef
	local lRetLeef := ::oXML:DOMHasChildNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)     //  - Logico  (Verifica se tem de Filhos referente ao Node em que está posicionado , definindo se é pai ou nao.)

Method TemPai() Class xmLeef
	local lRetLeef := ::oXML:DOMHasParentNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)    //  - Logico  (se tem um nivel acima)

Method ContaFilhos() Class xmLeef
Return(::nFilhos:=::oXML:DOMChildCount())     //  - Numerico(Conta numero de Filhos do pai(referente ao Node) em que está posicionado.)

Method ContaManos()  Class xmLeef
Return(::nManos :=::oXML:DOMSiblingCount())     //  - Numerico(Conta os nodes no mesmo nivel)

Method Entra() Class xmLeef
	local lRetLeef := ::oXML:DOMChildNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)       //  - Logico  (entra um nivel / Vai um nivel abaixo )

Method Volta() Class xmLeef
	local lRetLeef := ::oXML:DOMParentNode()
	if lRetLeef
		UpdVarDom()
	endif
Return(lRetLeef)       //  - Logico  (Volta um Nivl / Vai um nivel acima )

Method Posicao() Class xmLeef
return(::oXML:DOMSiblingPosition())  //  - Numerico(Retorna a posicao em relacao aos Nodes do mesmo nivel, comeca em 1)

Method Filhos() Class xmLeef
Return(iif(::TemFilho() , ::oXML:DOMGetChildArray() ,{}))    //  - Array   (Retorna um array de subarray, contendo o nome e o valor de cada nó filho do nó atual do XML)

Method UpdVarDom  Class xmLeef
	::CNAME:=::oXML:CNAME
	::CPATH:=::oXml:CPATH
	::CTEXT:=::oXml:CTEXT
return Self

Method PrsSch(_cXSD)
::cXSD := _cXSD
Return(oXML:ParseSchema(::cXSD))
