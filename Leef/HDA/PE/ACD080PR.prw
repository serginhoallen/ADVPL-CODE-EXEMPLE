#include 'totvs.ch'

User Function ACD080PR()

/*
	Local cCodProd := POSICIONE("SC2",1,xFilial("CBH")+M->CBH_OP,"C2_PRODUTO")
	Local cLocal := POSICIONE("SC2",1,xFilial("CBH")+M->CBH_OP,"C2_LOCAL")
	Local dDtIni := dDataBase
	Local cHrIni := Left(Time(), 5)
	Local dDtFin := dDataBase
	Local aConteudo := {}
	Local aDadEtq := {}

	 //cCodEti := fGeraCB0(M->CBH_OP,cCodProd, M->CBH_OPERAC, "", dDtIni,cHrIni,dDtFin,cHrFin,_nRecNoH6)
	//Alert(M->CBH_QTD)
	For nI := 1 To M->CBH_QTD
		
		aAdd(aConteudo, cCodProd)//CB0_CODPRO
		aAdd(aConteudo, 1) //CB0_QTDE
		aAdd(aConteudo, "") //CB0_USUARIO
		aAdd(aConteudo, "") //CB0_NFENT
		aAdd(aConteudo, "") //CB0_SERIEE
		aAdd(aConteudo, "") //CB0_FORNEC
		aAdd(aConteudo, "") //CB0_LOJAFO
		aAdd(aConteudo, "") //CB0_PEDCOM
		aAdd(aConteudo, "") //CB0_LOCALI,
		aAdd(aConteudo, cLocal) //CB0_LOCAL,
		aAdd(aConteudo, M->CBH_OP)  //CB0_OP,
		aAdd(aConteudo, "") //CB0_NUMSEQ,
		aAdd(aConteudo, "") //CB0_NFSAI,
		aAdd(aConteudo, "") //CB0_SERIES,
		aAdd(aConteudo, "") //CB0_CODET2,
		aAdd(aConteudo, "") //CB0_LOTE,
		aAdd(aConteudo, "") //CB0_SLOTE,
		aAdd(aConteudo, STOD("")) //CB0_DTVLD
		aAdd(aConteudo, "") //CB0_CC
		aAdd(aConteudo, "") //CB0_LOCORI
		aAdd(aConteudo, "") //CB0_PALLET
		aAdd(aConteudo, "") //CB0_OPREQ
		aAdd(aConteudo, "") //CB0_NUMSER
		aAdd(aConteudo, "") //CB0_ORIGEM

	  	
		cCodEti := CBGrvEti("01",aConteudo)
		CB0->(CBLog("01",{cCodProd,1,"","","","","","","",""}))
		   
		//Alert(cCodEti)
		If CB0->(dbSeek(xFilial("CB0") + cCodEti))
			aDadEtq := {}
			aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
			// Chama rotina de impressão de Etiqueta
			If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA"
				Processa({ || U_FB101EST(aDadEtq,2)}, "Aguarde...", "Imprimindo PA" )
			Else
				Processa({ || U_FB101EST(aDadEtq,3)}, "Aguarde...", "Imprimindo" )
			EndIf
		EndIf
	
	Next nI
	*/
				
Return .T.