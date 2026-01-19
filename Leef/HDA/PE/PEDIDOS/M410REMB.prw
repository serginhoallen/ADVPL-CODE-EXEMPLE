#Include 'Protheus.ch'

/*/{Protheus.doc} A415LIOK
--
@type function
@author Everson da Costa Almeida
@since 26/08/2016
@version 1.0
@return true, Retorno lógico para validar linha
/*/
User Function M410REMB()

Local _cRet := .F.
	
	IF !ALLTRIM(SB1->B1_TIPO) $ "PI/MP/BN"
		_cRet := .T.
	//	ALERT("PASSEI !")		
	
	Endif

Return _cRet

