#Include "Protheus.ch"
 
/*/{Protheus.doc} NoCharEs
Função que limpa os caracteres especiais dentro de um campo
@type function
@author Valmor Marchi
@since 04/12/2020
@version 1.0
@param _sString, varchar, String para retirada dos caracteres especiais
    _lEndereco, Lógico, Define se o campo é endereço (caso sim, o traço e vírgula serão ignorados)
/*/
 
User Function NoCharEs(_sString,_lEndereco)
    Local _aArea       := GetArea()
    
    Default _lEndereco := .F.
     
    //Retirando caracteres
    _sString := StrTran(_sString, "'", "")
    _sString := StrTran(_sString, "#", "")
    _sString := StrTran(_sString, "%", "")
    _sString := StrTran(_sString, "*", "")
    _sString := StrTran(_sString, "&", "E")
    _sString := StrTran(_sString, ">", "")
    _sString := StrTran(_sString, "<", "")
    _sString := StrTran(_sString, "!", "")
    _sString := StrTran(_sString, "@", "")
    _sString := StrTran(_sString, "$", "")
    _sString := StrTran(_sString, "(", "")
    _sString := StrTran(_sString, ")", "")
    _sString := StrTran(_sString, "_", "")
    _sString := StrTran(_sString, "=", "")
    _sString := StrTran(_sString, "+", "")
    _sString := StrTran(_sString, "{", "")
    _sString := StrTran(_sString, "}", "")
    _sString := StrTran(_sString, "[", "")
    _sString := StrTran(_sString, "]", "")
    _sString := StrTran(_sString, "/", "")
    _sString := StrTran(_sString, "?", "")
    _sString := StrTran(_sString, ".", "")
    _sString := StrTran(_sString, "\", "")
    _sString := StrTran(_sString, "|", "")
    _sString := StrTran(_sString, ":", "")
    _sString := StrTran(_sString, ";", "")
    _sString := StrTran(_sString, '"', '')
    _sString := StrTran(_sString, '°', '')
    _sString := StrTran(_sString, 'ª', '')
     
    //Se não for endereço, retira também o - e a ,
    If !_lEndereco
        _sString := StrTran(_sString, ",", "")
        _sString := StrTran(_sString, "-", "")
    EndIf

    RestArea(_aArea)
Return _sString