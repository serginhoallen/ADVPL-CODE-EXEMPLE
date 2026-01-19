/*
Programa:   ML_Clpen
Autor:      Eduardo Candido
Data:       27/03/2006
Cliente:    Generico
Descricao:  Retorna uma msg se a data informada for < que o prazo de entrega */

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ML_Clpen
 Retorna uma msg se a data informada for < que o prazo de entrega 
@author Stadtbus
@since  27/03/2006
@version 1.0
@param _cCod, Caracter, Codigo 
@param _nQuant,Numeric, Quantidade)
@param _dData, Data, Data
/*/user function ML_Clpen (_cCod, _nQuant, _dData)

local _nprazo := 0

   _nprazo := Calcprazo(_cCod, _nQuant)  
   if  _dData < ddatabase + _nprazo
       msgbox ("Data fora do Lead Time: Data ideal = " + dtoc(dDatabase + _nprazo))
   endif                    

return .T.
