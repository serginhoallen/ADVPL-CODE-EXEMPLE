#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: DetecPag.PRW                                                                  ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       					    ##
// Data......: 18/01/2021                                                               ##
// Objetivo..: Envia detecção de pagamento para o protheus-conector						##
//                                                                                      ##
// #######################################################################################

Class detectarPagamentoCRM

    Data aFaturas  as Array
    Data cJson     as STRING
    Data cPrefixo  as STRING
    Data cLinkBol  as STRING
    Data cLinkFat  as STRING
    Data cLinkXml  as STRING
    Data cLinkNota as STRING
    Data cNum      as STRING
    Data cContrato as STRING
    Data cCRM      as STRING
    Data cValPag   as STRING
    Data cPagParc  as STRING
    Data cVencto   as STRING

    Method new() CONSTRUCTOR
    Method buscarFaturas()
	Method montarJson()

End Class 

Method new(cNum, cPrefixo, cContrato, dVencto, nCRM, lPagParc, nValPag, cLinkBol, cLinkFat, cLinkNota, cLinkXml) Class detectarPagamentoCRM

    ::aFaturas  := {}
    ::cJson     := ''
    ::cPrefixo  := AllTrim(cPrefixo)
    ::cLinkBol  := AllTrim(cLinkBol)
    ::cLinkFat  := AllTrim(cLinkFat)
    ::cLinkXml  := AllTrim(cLinkXml)
    ::cLinkNota := AllTrim(cLinkNota)
    ::cNum      := AllTrim(cNum)
    ::cContrato := AllTrim(cContrato)
    ::cCRM      := AllTrim(Str(nCRM))
    ::cValPag   := AllTrim(Str(nValPag,,2))
    ::cPagParc  := IIF(lPagParc,'true','false')
    ::cVencto   := AllTrim(SubStr(DTOS(dVencto),0,4) + '-' + SubStr(DTOS(dVencto),5,2) + '-' + SubStr(DTOS(dVencto),7,2))

Return Self

Method buscarFaturas() Class detectarPagamentoCRM

    Local cQuery := ''   // Recebe as querys do banco
    Local cVenc := ''    

    IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) // Busca faturas em aberto do mesmo contrato
    cQuery := "SELECT * FROM " + RetSQLName("SE1") + " WHERE D_E_L_E_T_ = ' ' AND E1_ZENCTRO = '" + ::cContrato + "' AND "
    cQuery += "E1_PREFIXO NOT IN ('BOL','IR-','CF-','PI-','CS-') AND E1_TIPO = 'NF' AND E1_TIPOLIQ = '' AND "
    cQuery += "E1_NUM <> '" + ::cNum + "' AND E1_SALDO > 0"
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_FAT", .T., .T. )	

    While T_FAT->(!eof())
        cVenc := SubStr(T_FAT->E1_VENCTO,0,4) + '-' + SubStr(T_FAT->E1_VENCTO,5,2) + '-' + SubStr(T_FAT->E1_VENCTO,7,2)
        Do Case 
            Case T_FAT->E1_PREFIXO == 'SVA' .AND. !Empty(T_FAT->E1_LINKFAT)
                aAdd(::aFaturas,{AllTrim(T_FAT->E1_NUM), AllTrim(T_FAT->E1_ZENCTRO), AllTrim(Str(T_FAT->E1_VALOR,,2)), cVenc,AllTrim(T_FAT->E1_LINKFAT)})
            Case (T_FAT->E1_PREFIXO == 'RSP' .OR. T_FAT->E1_PREFIXO == 'SU1') .AND. !Empty(T_FAT->E1_LINKBOL)
                aAdd(::aFaturas,{AllTrim(T_FAT->E1_NUM), AllTrim(T_FAT->E1_ZENCTRO), AllTrim(Str(T_FAT->E1_VALOR,,2)), cVenc,AllTrim(T_FAT->E1_LINKBOL)})
            /*Case T_FAT->E1_PREFIXO == 'FAT'
                DbSelectArea("FI7") // Busca a fatura original
				DbSetOrder(2)//Filial+PRFDES+NUMDES
				If dbseek( xFilial("FI7") + 'FAT' + T_FAT->E1_NUM )
                    aAdd(::aFaturas,{AllTrim(T_FAT->E1_NUM), AllTrim(T_FAT->E1_ZENCTRO), AllTrim(Str(T_FAT->E1_VALOR,,2)), cVenc, IIF(FI7->FI7_NUMORI == 'SVA', AllTrim(T_FAT->E1_LINKFAT), AllTrim(T_FAT->E1_LINKBOL))})*/
        EndCase 
        T_FAT->(dbSkip())
	EndDo

    T_FAT->(dbCloseArea())
Return (::aFaturas)

Method montarJson() Class detectarPagamentoCRM

    Local nI := 0 
    Local lOk := .F.

    Private aHeadOut := {}
    Private oRest := FWRest():New("https://protheus-connector.zenvia.com")

    ::cJson := '{'
    ::cJson += '"contractNumber": "' + ::cContrato + '",'
    ::cJson += '"document": "'       + ::cNum      + '",'
    ::cJson += '"totalPaid": '       + ::cValPag   + ','
    ::cJson += '"isPartial": '       + ::cPagParc  + ','
    ::cJson += '"dueDate": "'        + ::cVencto   + '",'

    ::cJson += '"documents": [' // Somente PRE irá receber
    If ::cPrefixo == 'BOL'
        ::cJson += '{"type": "NFSE",'
        ::cJson += '"url": "' + ::cLinkNota + '"},
        ::cJson += '{"type": "NFSE_XML",'
        ::cJson += '"url": "' + ::cLinkXml  + '"},'
        ::cJson += '{"type":"BOLETO_FAT",'
		::cJson += '"url":"'  + ::cLinkFat  + '"}'
    EndIf 

    ::cJson += '],'
    ::cJson += '"pendingInvoices": [

    If ::cPrefixo <> 'BOL'
        For nI := 1 to Len(::aFaturas)
            If nI >= 2
                ::cJson += ','
            EndIf

            ::cJson += '{'
            ::cJson += '"document": "' + ::aFaturas[nI][1] + '",'
            ::cJson += '"contractNumber": "' + ::aFaturas[nI][2] + '",'
            ::cJson += '"totalCharged": ' + ::aFaturas[nI][3] + ',
            ::cJson += '"dueDate":"' + ::aFaturas[nI][4] + '",'
            ::cJson += '"documents": [{"type":"BOLETO_NFSE",'
            ::cJson += '"url":"' + ::aFaturas[nI][5] + '"}]}' 
        Next nI
    EndIf 

    ::cJson += ']'
    ::cJson += '}'

    oRest:SetPath("/api/v1/invoices-crm/" + ::cCRM + "/payments/actions/communicate-detected-payment") 
    oRest:SetPostParams(::cJson)
    aadd(aHeadOut,"Content-Type: application/json")
    aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
    
    If oRest:Post(aHeadOut) // Validando teste
        lOk := .T.
		conOut(oRest:GetResult())
        cMsg := "POST de detecção de pagamento CRM realizado com sucesso."
        U_ZENA010(::cNum,;	    // Campos Chave
	  		"DETECTAPAG",;	    // Rotina executada
			Date(),;		    // Data da execucao
			Time(),;		    // Hora da execucao
			cMsg,;              // Mensagem resumida
			oRest:GetResult(),; // Mensagem detalhada
			"POST",;		    // Tipo de operacao
			"1",;			    // Tipo de ocorrencia (1 = OK, 2 = Erro)
			::cJson)            // Estrutura Json enviada na requisicao
    Else 
        conout(oRest:GetLastError())
        cMsg := "POST de detecção de pagamento CRM com erro."
        U_ZENA010(::cCRM,;	        // Campos Chave
	      	"DETECTAPAG",;	        // Rotina executada
	    	Date(),;		        // Data da execucao
	    	Time(),;		        // Hora da execucao
	    	cMsg,;                  // Mensagem resumida
	    	oRest:GetLastError(),;  // Mensagem detalhada
	    	"POST",;		        // Tipo de operacao
	    	"2",;			        // Tipo de ocorrencia (1 = OK, 2 = Erro)
	    	::cJson)                // Estrutura Json enviada na requisicao
    EndIf

Return (lOK)
