#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ WSRH002  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que adiciona a rota (ipServer)/rest/OP001 no		  ¦¦¦    
¦¦¦webservice, recebe o JSON e valida ele, apos validacao envia para      ¦¦¦ 
¦¦¦funcao OP002 que executa as operacoes de escrita no Protheus           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


#DEFINE STR001 'Rota_AtualizarCadastro'

WSRESTFUL WSRH004 DESCRIPTION STR001 FORMAT APPLICATION_JSON

	WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/WSRH004'

END WSRESTFUL

WSMETHOD POST WSSERVICE WSRH004

	local lRet := .T.
	local cJsonEnv := ""
	local cJsonRet := ""
	local oJson := nil

	Local dBkpDt  := dDataBase

	private cDir := GetMV("MV_XENVDIR",,"\aditivos\") //Define o diretorio para salvar os PDFs

     /*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH004.log","Inicio do Programa WSRH004")

	::SetContentType("application/json")
	//cRequest recebe o conteudo do JSON
	cJsonEnv := ::GetContent()
	cJsonEnv := DecodeUTF8(cJsonEnv)
	/*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH004.log",cJsonEnv)

	If FWJsonDeserialize( cJsonEnv, @oJson )

		cCPF := oJson:cpf
		cTentativa := oJson:tentativa

		cNVEnd := oJson:nvend
		cNVNum := oJson:nvnum
		cNVCom := oJson:nvcom
		cNVBai := oJson:nvbai
		cNVEst := oJson:nvest
		cNVMun := oJson:nvmun
		cNVCep := oJson:nvcep
		cNVTpLg := oJson:nvtplg
		//cNVLgDs := oJson:nvlgds
		//cNVLgNm := oJson:nvlgnm
		cNVCodMun := oJson:nvcodmun
	endif

	gdRecNo := u_ZZPRecNo(cCPF,cTentativa)

	cCorrecao := "1"
	cDtCorre := date()
	cHrCorre := time()

	Begin Transaction
		/*DbSelectArea("SRA")
		SRA->(DbSetOrder(1)) //RA_FILIAL, RA_MAT, RA_NOME, R_E_C_N_O_, D_E_L_E_T_
		if(SRA->(DbSeek(gdFilial+cMatricula)))
			Reclock("SRA",.F.)
			SRA->RA_EMAIL := cEmail
			SRA->RA_DDDCELU := cDDD
			SRA->RA_NUMCELU := cCelular
			SRA->(MsUnlock())
		endif*/


		DbSelectArea("ZZP")
		ZZP->(DbSetOrder(1))//ZZP_FILIAL, ZZP_MAT, ZZP_CIC, ZZP_TENTAT, R_E_C_N_O_, D_E_L_E_T_
		ZZP->(DbGoTo(gdRecNo))

		Reclock("ZZP",.F.)

		ZZP->ZZP_NVEND := cNVEnd
		ZZP->ZZP_NVNUM := cNVNum
		ZZP->ZZP_NVCOM := cNVCom
		ZZP->ZZP_NVBAI := cNVBai
        ZZP->ZZP_NVEST := cNVEst
        ZZP->ZZP_NVMUN := cNVMun
        ZZP->ZZP_NVCEP := cNVCep
        //ZZP->ZZP_LCORRE := cCorrecao
		//ZZP->ZZP_DTCORR := cDtCorre
		//ZZP->ZZP_HRCORR := cHrCorre
		ZZP->ZZP_NLOGTP := cNVTpLg
		ZZP->ZZP_NLOGDS := cNVEnd
		ZZP->ZZP_NLOGNU := cNVNum
		ZZP->ZZP_NCODMU := SUBSTRING(cNVCodMun,3,LEN(cNVCodMun))
		ZZP->ZZP_IBGE := cNVCodMun

		ZZP->(MsUnLock())

	End Transaction

	if lRet
		cJsonRet := '{"sucesso": 0}'
		u_GwLog(cDir + "WSRH004.log","Finalizado importacao com sucesso!")
		::SetResponse(EncodeUtf8(cJsonRet))
		//::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
		dDataBase := dBkpDt
	else
		EncodeUtf8((cError))
		SetRestFault(200, cError,.T.)
	endif

Return lRet
