#include 'totvs.ch'

/*/{Protheus.doc} A250ReqAut
Executado nas funções A250Atu( ), A250Estoq( ), LoteSD4( ) e ExplodeSD4( ).
DESCRIÇÃO : O Ponto de Entrada A250REQAUT permite manipular o conteudo de MV_REQAUT nos apontamentos.
Como a leitura do parâmetro poderá ser feito em várias funções diferentes, isto deverá ser considerado no ponto de entrada.
@type function
@author Bruno Silva	
@since 19/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function A250ReqAut()
 
	Local cReqAut   := PARAMIXB[1] //altera conteudo do parametro MV_REQAUT 
/*
	//If ProcName(3) <> 'A250ESTORN' .And. FunName() == 'MATA250'
		ALert(SD3->D3_COD)      
    	If Posicione("SB1",1,xFilial("SB1") + SD3->D3_COD, "B1_RASTRO") $ 'L.S'
        	cReqAut := 'D'
         Endif            
   //Endif
*/
Return(cReqAut)

