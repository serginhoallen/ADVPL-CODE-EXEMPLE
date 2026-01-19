/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณStr2Array ณAutor  ณRicardo C Mattos    บ Data ณ    01/18/02 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Transforma uma string separada por virgulas em um array.   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*/{Protheus.doc} Str2Array
Transforma uma string separada por virgulas em um array.
@author Stadtbus
@since 01/18/2002
@version 1.0
@param _cString, Caracter, String separada por virgula
@param _cDelim, Caracter, Demilitador
@return _aArray, Array gerado
/*/User Function Str2Array( _cString, _cDelim )
             
Local _aArray := {}, _nProc
             
   //Verifica o tipo do argumento passado
   _cString := if( ! valtype(_cString) == "C", "", _cString )
   
   //Retira os espa็os em branco se nใo foi passado este parโmetro
   if _cDelim == NIL
       _cString := Upper( StrTran( _cString, " ", "" ) )
       _cDelim  := ","
   endif
   
   // Verifica o segundo parโmetro se ้ caracter
   if ! valtype(_cDelim) == "C"
       _cDelim  := ","
   endif
   
   //Adiciona o delimitador para satisfazer o while abaixo
   _cString := _cString + _cDelim
   
   do while ! empty( _cString )
       _nProc := at( _cDelim,_cString )
       if ! _nProc == 0
           aadd( _aArray, substr(_cString, 1, _nProc-1) )
           _cString := substr( _cString, _nProc + len(_cDelim) )
       endif
   enddo

   If Len(_aArray) < 2     // complementa o array ate 5 elementos para nao gerar "array bound" e imprime o erro

      For I:=1 to 1 - Len(_aArray)
	
	     aadd( _aArray, "0" )

      Next

      _lErro := .T.
 
   EndIf

Return _aArray
