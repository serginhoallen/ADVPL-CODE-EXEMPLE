/*
Programa:   ML_Arque
Autor:      Eduardo Candido
Data:       27/03/2006
Cliente:    Generico
Descricao:  Arredonda valor conforme quantidade por embalagem */

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ML_Arque
Arredonda valor conforme quantidade por embalagem
@author Stadtbus
@since 27/03/2006
@version 1.0
@param _nQuant, numerico, quantidade por embalagen
@param _cCodpro, numerico, Codigo do produtos
@return _nQuant, Valor do arredodamentos
/*/user function ML_Arque (_nQuant,_cCodpro)

local _aarea := {}  

   _aarea := u_ml_srarea()
   sb1 -> (dbsetorder(1))
   if sb1 -> (dbseek (XFilial("SB1")+_cCodpro))
      if sb1 -> b1_qe > 0
         if int(_nQuant / sb1->b1_qe) <> (_nQuant / sb1->b1_qe)
            _nQuant:= ((int(_nQuant / sb1 -> b1_qe) + 1) * sb1 -> b1_qe)
         endif  
      endif
   endif  
   u_ml_srarea(_aarea)
return _nQuant
