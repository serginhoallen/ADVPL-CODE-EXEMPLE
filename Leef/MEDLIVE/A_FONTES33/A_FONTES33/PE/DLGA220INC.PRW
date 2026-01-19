// Katieli - Novembro/2019
// https://tdn.totvs.com/display/public/PROT/DLGA220INC
// PE usado para validar se o campo Endereço foi alterado, 
// e caso sim solicita autorizacao
//----------------------------------------
USER FUNCTION DLGA220INC 
	local lret := .t.        
	dbSelectArea('DCF')
	dbSetOrder(2)
	if dbSeek(xFilial('DCF')+M->DCF_SERVIC+M->DCF_DOCTO+M->DCF_SERIE+M->DCF_CLIFOR+M->DCF_LOJA+M->DCF_CODPRO)
		if DCF->DCF_LOTECT <> M->DCF_LOTECT
			//lret := u_valSenha('Autorizar', 'WMS')	
			lret := u_Vsenha1(.T.,'Autorizar', , ,'WMS',)		
		EndIf
	endIf	

RETURN lret
