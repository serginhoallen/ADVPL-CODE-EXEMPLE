#include "rwmake.ch" 
User Function SPDF6003()

Local cCdRec := "" //Codigo da Receita que deve ser enviado no BLOCO F600 do SPED PIS/COFINS.
                               //Tamanho maximo do campo 4 caracteres.

 cCdRec :="2507"

Return(cCdRec)
