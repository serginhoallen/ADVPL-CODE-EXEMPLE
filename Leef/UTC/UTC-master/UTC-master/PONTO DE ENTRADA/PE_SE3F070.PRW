
#include 'totvs.ch'
//
// SE3F070  https://tdninterno.totvs.com/display/public/PROT/SE3F070+-+Tratamento+Complementar+da+Baixa+a+Receber
// ???  SE5FI070 https://tdninterno.totvs.com/pages/releaseview.action?pageId=146967645
//

User Function SE3F070 ()    // Assis - Leef  - 49171 
	Local  cCHVSE1:= ''
	//   Verirficar o E1_ORIGEN = "SIGAEEC"
	MsgAlert("MSG - Conferindo Saldo na SE1  (49171)", "SE3F070")
	if (SE1->(E1_SALDO))>0.00  
		if SE1->(E1_SALDO)<(SE1->(E1_VALOR)*0.001)
   			MsgAlert("MSG - Vai Entrar (49171) SE1->" + cCHVSE1 + "Ajustando difereça.", "SE3F070")
            cCHVSE1:= "EEC"+SE1->(E1_NUM+E1_PARCELA+E1_TIPO)
			if alltrim(SE1->E1_PREFIXO) = 'EEC'
	        	U_LfRsE1(cCHVSE1)
			endif
	    endif 
	endif
Return .T.

User Function U_LfRsE1(cCHVSE1)
			nValorBaixarE5:=SE1->(E1_SALDO)
    	    RECLOCK("SE1", .F.)
    	    SE1->(E1_SALDO) := 0
    	    SE1->(MsUnlock())
			// E1_CLIENTE + E1_LOJA
			DbSelectArea("SE5")
			DbSetOrder(7)
			DbSeek(xFilial("SE5")+cCHVSE1)
			Do While !Eof() .and. SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)==(cCHVSE1)
		  		nRecSE5=SE5->(Recno())      
				SE5->(DbSkip())
			enddo
			SE5->(DbGoto(nRecSE5))
			// Fazer Gravação do Residuo na SE5.
    		RECLOCK("SE5", .F.)
			// fazer campo customizado
     		SE5->(E5_UTCVALOR) := SE5->(E5_VALOR)   // Campo customizado
    	    SE5->(E5_VALOR) := SE5->(E5_VALOR) + nValorBaixarE5
    	    SE5->(MsUnlock())
   		    MsgAlert("MSG Denise - GRAVOU A SE5 Residuo R$ " + transform(nValorBaixarE5,'@E 999,999.99') + ".", "PE_SE3F070")
			DbSelectArea("SE1")
Return
