#include "rwmake.ch"       

User Function IPSBRA16()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NTIPODOC,")

//ExecBlock para gravar o tipo de pagto no pagfor
//Data 06/06/07
//Tecnico :ULISSES-MICROSIGA

SetPrvt("nTipoDoc")
//Local 

nTipoDoc:=Space(2)

If Empty(Se2->e2_CodBar) .And. Se2->e2_BcoFor $ "237"    
    if Se2->e2_ModSPB == "1"   //STR
		nTipoDoc:="05" 
    ElseIF  Se2->e2_ModSPB == "2"   //CIP
	    nTipoDoc:="05" 
	Else
	    nTipoDoc:="01"         //COMP
	Endif    

ElseIf Empty(Se2->e2_CodBar) .And. !Se2->e2_BcoFor $ "237"  
    if Se2->e2_ModSPB == "1"
		nTipoDoc:="08"    
    Elseif Se2->e2_ModSPB == "2"
    	nTipoDoc:="07"    
    Else
    	nTipoDoc:="03"    	
    Endif	
    		
ElseIf !Empty(Se2->e2_CodBar) 
	nTipoDoc:="31" 
Else
	nTipoDoc :=Space(2)
Endif


Return(nTipoDoc)    

	  
