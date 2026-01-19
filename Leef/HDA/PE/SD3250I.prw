#include 'totvs.ch'

/*/{Protheus.doc} SD3250I
LOCALIZAÇÃO   :  Executado na função A250Atu(), rotina responsável pela atualização das tabelas de apontamentos de produção simples.
DESCRIÇÃO : Após atualização dos arquivos na rotina de produções. Executa após atualizar SD3, SB2, SB3 e SC2.
@type function
@author Bruno Silva
@since 14/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function SD3250I()		
	Local dDtIni   := dDataBase
	Local cHrIni   := Left(Time(), 5)
	Local dDtFin   := dDataBase
	Local aConteudo:= {}
	Local aDadEtq  := {}
	Local nI

	//cCodEti := fGeraCB0(M->CBH_OP,cCodProd, M->CBH_OPERAC, "", dDtIni,cHrIni,dDtFin,cHrFin,_nRecNoH6)
	//Alert(M->CBH_QTD)
	For nI := 1 To SD3->D3_QUANT
		aConteudo := {}
		aAdd(aConteudo, SD3->D3_COD)//CB0_CODPRO
		aAdd(aConteudo, 1) //CB0_QTDE
		aAdd(aConteudo, "") //CB0_USUARIO
		aAdd(aConteudo, "") //CB0_NFENT
		aAdd(aConteudo, "") //CB0_SERIEE
		aAdd(aConteudo, "") //CB0_FORNEC
		aAdd(aConteudo, "") //CB0_LOJAFO
		aAdd(aConteudo, "") //CB0_PEDCOM
		aAdd(aConteudo, "") //CB0_LOCALI,
		aAdd(aConteudo, SD3->D3_LOCAL) //CB0_LOCAL,
		aAdd(aConteudo, SD3->D3_OP)  //CB0_OP,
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
		CB0->(CBLog("01",{SD3->D3_COD,1,"","","","","","","",""}))
		   
		//Alert(cCodEti)
		If CB0->(dbSeek(xFilial("CB0") + cCodEti))
			aDadEtq := {}
			aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->	CB0_CODETI})
			// Chama rotina de impressão de Etiqueta
			//20170811-parametros para desativar impressao enquanto não está correta
			// Comantada em 16/09/2020 15:23 - Leef - Assis - chamado 49191 
            /*
			If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA" .and. Alltrim(GetMv("HD_IMPETQP")) == "S"
				Processa({ || U_FB101EST(aDadEtq,2,CB0->CB0_CODETI)}, "Aguarde...", "Imprimindo PA" )
				//MemoWrite("\bat\log_Impressao\FB101EST_"+ CB0->CB0_CODETI +"_"+ CB0->CB0_OP +".txt",CB0->CB0_CODETI+"_"+CB0->CB0_OP)
			EndIf
			*/
		EndIf
	
	Next nI
	
Return
