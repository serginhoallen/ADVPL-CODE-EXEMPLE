#Include 'Protheus.ch'

/*/{Protheus.doc} FB930FAT
Função para validar conteudo de um campo texto e seus caracteres
@author Everson da Costa Almeida
@since 10/04/2018
@version 1.0
@param cString, character, valor do campo a ser avaliado
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB930FAT( cString )
	Local cAuxiliar := ""
	
	cAuxiliar := EncodeUTF8( cString )
	
	If At( "â", cAuxiliar ) > 0
		MsgAlert( "Atenção! Erro na mensagem: " + cAuxiliar, "Aviso" )
		Return .F.
	
	Endif
	
	If At( "€", cAuxiliar ) > 0
		MsgAlert( "Atenção! Erro na mensagem: " + cAuxiliar, "Aviso" )
		Return .F.
	
	Endif

	If At( "“", cAuxiliar ) > 0
		MsgAlert( "Atenção! Erro na mensagem: " + cAuxiliar, "Aviso" )
		Return .F.
	
	Endif	
	
	If At( "`", cAuxiliar ) > 0
		MsgAlert( "Atenção! Erro na mensagem: " + cAuxiliar, "Aviso" )
		Return .F.
	
	Endif
	
		
Return .T.

