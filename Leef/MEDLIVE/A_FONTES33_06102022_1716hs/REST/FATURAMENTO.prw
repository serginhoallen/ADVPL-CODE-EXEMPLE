#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

// MACHADO 27/05/21

WSRESTFUL FATURAMENTO DESCRIPTION "Métodos para faturamento"
    WSMETHOD POST TRANSMITIR DESCRIPTION "Realiza a transmissão de NFS" PATH "/transmitir"
END WSRESTFUL

WSMETHOD POST TRANSMITIR WSSERVICE FATURAMENTO
    Local lOk		:= .T.
    Local cBody		:= ::GetContent()

    Private oJson
    //Conout("wsrest/FATURAMENTO/TRANSMITIR: " + cBody)
	//CONOUT('[BOL+DFE] TRANSMITIR 18 '+TIME())

    ::SetContentType("application/json") //Define o tipo de retorno do metodo
    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        lOk := .F.
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
    Else
        //Valida campos
        if Empty(oJson:DOC) .Or. Empty(oJson:SERIE) .Or. Empty(oJson:FILIAL) .Or. Empty(oJson:CLIENTE) .Or. Empty(oJson:LOJA)
            SetRestFault(10, "Verifique se os campos FILIAL, DOC, SERIE estão presentes no JSON")
            Return .F.
        Endif

        //--//

        /*
		BLOCO REDUNDANTE, A ROTINA PADRAO JÁ FAZ ISSO - CARLOS GALIMBERTI - 21/02/22

		RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", oJson:FILIAL,"","","FAT","", {})

        DBSelectArea('SF2')
        DBSetOrder(1)
        DBSeek(xFilial("SF2") + PadR(oJson:DOC, TamSx3('F2_DOC')[1]) + PadR(oJson:SERIE, TamSx3('F2_SERIE')[1]) + PadR(oJson:CLIENTE, TamSx3('F2_CLIENTE')[1]) + PadR(oJson:LOJA, TamSx3('F2_LOJA')[1]))
        If Found() 

            sfTransNFe(PadR(oJson:DOC, TamSx3('F2_DOC')[1]),PadR(oJson:SERIE, TamSx3('F2_SERIE')[1]),PadR(oJson:CLIENTE, TamSx3('F2_CLIENTE')[1]),PadR(oJson:LOJA, TamSx3('F2_LOJA')[1]))
        Else 
            SetRestFault(20, "Documento não encontrado")
            Return .F.
        EndIf*/

        sfTransNFe(PadR(oJson:DOC, TamSx3('F2_DOC')[1]),PadR(oJson:SERIE, TamSx3('F2_SERIE')[1]),PadR(oJson:CLIENTE, TamSx3('F2_CLIENTE')[1]),PadR(oJson:LOJA, TamSx3('F2_LOJA')[1]))

        ::SetStatus(200)
        ::SetResponse('{')
        ::SetResponse('"errorCode": "0",' )
        ::SetResponse('"errorMessage": ' + CHR(34) + "Doc. transmitido." + CHR(34) )
        ::SetResponse('}')
    EndIf
Return( lOk )


/*/{Protheus.doc} sfTransNFe
Função que faz a transmissão da nota para o TSS
@type function
@version
@author Marcelo Alberto Lauschner
@since 02/08/2020
@return return_type, return_description
/*/
Static Function sfTransNFe(cF2_DOC,cF2_SERIE,cF2_CLIENTE,cF2_LOJA)

	Local	cIdEnt		:= u_GetIdEnt()
	Local	cAmbiente
	Local	cModalidade
	Local	cVersao
	Local	lOk			:= .F.
	Local	lEnd		:= .F.
	Local	cError		:= ""
	Local	cModelo		:= "55"


	cAmbiente	:= getCfgAmbiente(@cError, cIdEnt, cModelo)

	if( !empty(cAmbiente))

		cModalidade := getCfgModalidade(@cError, cIdEnt, cModelo)

		if( !empty(cModalidade) )
			cVersao		:= getCfgVersao(@cError, cIdEnt, cModelo)

			lOk := !empty(cVersao)

		endif
	endif

	//Function SpedNFeTrf(cAlias,cSerie,cNotaIni,cNotaFim,cIDEnt,cAmbiente,
	//cModalidade,cVersao,lEnd,lCte,lAuto)

	//Function SpedNFeRe2(cSerie,cNotaIni,cNotaFim,lCTe,lRetorno)
	//AutoNfeEnv(/*cEmpresa*/,/*cFilProc*/,/*cWait*/,/*cOpc*/,SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC)
    //CONOUT('[BOL+DFE] SFTRANSNFE 96 '+TIME())
	cRetorno := SpedNFeTrf("SF2",;
		cF2_SERIE/*cSerie*/,;
		cF2_DOC/*cNotaIni*/,;
		cF2_DOC/*cNotaFim*/,;
		cIdEnt,;
		cAmbiente,;
		cModalidade,;
		cVersao,;
		@lEnd,;
		.F./*lCte*/,;
		.T.)
	//CONOUT('[BOL+DFE] '+CrETORNO)
	IF "com sucesso"$cRetorno
	  // U_ENVEMAIL()
	endif   
	//CONOUT('[BOL+DFE] '+REPLICATE("*",80))
Return
//--------------------------------------------------
User Function GetIdEnt(lUsaColab)
   local cIdEnt := ""
   local cError := ""
   Default lUsaColab := .F.
   If !lUsaColab
   	   cIdEnt := getCfgEntidade(@cError)
       if empty(cIdEnt)
		  Aviso("SPED", cError, {"OK"}, 3)
       endif
    else
	   if !( ColCheckUpd() )
          Aviso("SPED","UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0",{"OK"},3)
	   else
		  cIdEnt := "000000"
	   endif
    endIf
Return(cIdEnt)
//--------------------------------------------------
