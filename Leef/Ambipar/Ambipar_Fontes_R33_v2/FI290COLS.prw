#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} FI290COLS
@author Wanderson Torrezan
@since 20/09/2019
@version P12
@return Array, Campos extra para o lançamento da fatura a pagar
@see https://tdn.totvs.com/pages/releaseview.action?pageId=95027219
/*/

User Function FI290COLS() 
// Indica o Array que será alterado: 1- aHeader; 2- aCols
	Local nTipo := PARAMIXB[1] // Array
	Local aRet := PARAMIXB[2] // Posição do Array
	Local nI := PARAMIXB[3] // Posição do Array aHeader
	Local nCount // Array com os campos a serem incluídos
	Local aColPE := {"E2_ACRESC"} // Condição utilizado para retornar o restante do aHeader
	If nTipo == 1 
		dbSelectArea("SX3") 
		dbSetOrder(2) 
		For nCount := 1 to len(aColPE) 
			DbSeek(aColPE[nCount]) 
			AADD(aRet,{ X3TITULO(aColPE[nCount]), aColPE[nCount], X3PICTURE(aColPE[nCount]), TamSx3(aColPE[nCount])[1] ,0,"","û",Posicione("SX3",2,aColPE[nCount],'X3_TIPO'),"SE2" } ) 
		// "Cabeçalho do campo adicinado FI290Cols" 
		Next 
	// Ponto que Incrementa os valores das colunas 
	Else 
		aAdd(aRet[nI],SE2->E2_ACRESC) //Novo campo Adicionado 
		//Identifica se o registro esta deletado 
		//Esta posição deve ser adicionada sempre que 
		//criado o ponto de entrada 
		AaDD(aRet[nI],.F.) 
	End 
Return aRet