#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AT30COR
//TODO PE para Adição de Legenda - TECA300. Funciona em conjunto com PE_AT30LEG.PRW
@author marcio.borges
@since 20/12/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User Function AT30COR()
Local aCores := aClone(ParamIXB) 
// Para manipular a regra existente

// Para criar novas regras
////aCores := {{"AB1_STATUS=='A'",'ENABLE' },{"AB1_STATUS=='E'",'DISABLE' }}
aNovaRegra := {	{"AB1_STATUS=='A'",'ENABLE' },;
				{"(POSICIONE('AB2',1,AB1_FILIAL+AB1_NRCHAM,'AB2_TIPO')) =='7'",'BR_AMARELO'},;
				{"AB1_STATUS=='E'",'DISABLE' };
				}

aCores := aClone(aNovaRegra)
Return aCores