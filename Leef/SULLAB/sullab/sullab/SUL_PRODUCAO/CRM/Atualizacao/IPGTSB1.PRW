#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPGTSB1   ºAutor ³ Cristiano Oliveira  ºData ³ 08/07/2019  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 1 = INICIALIZADOR PADRAO E 3 = GATILHO - B1_GRUPO          º±±
±±º          ³ 2 = INICIALIZADOR PADRAO E 4 = GATILHO - B1_FAMMAT         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SULLAB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
        
User Function IPGTSB1(nPar) 
           
    Local cRet := ""
   
    If     nPar == 1 // B1_GRUPO - INICIALIZADOR PADRAO (SBM)
		cRet := IIF(!INCLUI,POSICIONE("SB1",1,XFILIAL("SB1")+AD1->AD1_CODPRO,"B1_GRUPO"),"")
	ElseIf nPar == 2 // B1_FAMMAT - INICIALIZADOR PADRAO (SZ3)
		cRet := IIF(!INCLUI,POSICIONE("SB1",1,XFILIAL("SB1")+AD1->AD1_CODPRO,"B1_FAMMAT"),"")                                          
	ElseIf nPar == 3 // B1_GRUPO - GATILHO (SBM)
		cRet := POSICIONE("SBM",1,XFILIAL("SBM")+ POSICIONE("SB1",1,XFILIAL("SB1")+M->AD1_CODPRO,"B1_GRUPO"),"BM_DESC")
	ElseIf nPar == 4 // B1_FAMMAT - GATILHO	(SZ3)                    
		cRet := POSICIONE("SZ3",1,XFILIAL("SZ3")+ POSICIONE("SB1",1,XFILIAL("SB1")+M->AD1_CODPRO,"B1_FAMMAT"),"Z3_DESCRIC")		                    
	EndIf
		
Return(cRet)