#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AT30LEG
//TODO PE para Adição de Legenda - TECA300. Funciona em conjunto com PE_AT30COR.PRW
@author marcio.borges
@since 20/12/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
user function AT30LEG()

Local _aLegendas := {} 

//{ ,, } 
// cRegra -> expressão em AdvPL para definir a legenda. 
// cCor -> Cor de cada item da legenda. 
// cDescrição -> Descrição da legenda. 

aCores := aClone(ParamIXB)

aAdd(_aLegendas,{"ENABLE","Aberto"   ,"ENABLE"  }) 
aAdd(_aLegendas,{"DISABLE","Encerrado","DISABLE" }) 
aAdd(_aLegendas,{"BR_AMARELO","Acompanhar/Folw-up","BR_AMARELO"}) 
//aAdd(_aLegendas,{"AD1->AD1_STATUS == ‘3‘","Pendente" ,"BR_AMARELO"}) 
//aAdd(_aLegendas,{"AD1->AD1_STATUS == ‘9‘","Encerrada com Sucesso" ,"BR_VERMELHO"}) 

return _aLegendas