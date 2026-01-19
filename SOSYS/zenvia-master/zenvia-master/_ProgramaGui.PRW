#include "Protheus.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE "topconn.ch"

User Function Ajust_Gui()

    Local cJson := ''
    Local cPath := '/api/v1/invoices-crm/invoices'
    Local cQuery := ''
    Local aNotas := {}
    Local nI    := 1

    Private oRest := FWRest():New("https://protheus-connector-hlg-sap.zenvia.com") 
	Private aHeadOut := {}

    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')
    
        IIF( Select('T_INV')  !=0, T_INV->(DbCLoseArea()  ), ) 
        cQuery :=" SELECT top 10 C5_NUM, C5_ZENCTRO, C5_ZENCHVU, C6_QTDVEN, C6_PRCVEN, C5_ZENDTCM, C5_ZENDTCM, E1_VENCTO, E1_EMISSAO, E1_SALDO, E1_VALOR, A1_ZENINTE" 
        cQuery += " FROM SE1010 AS SE1 INNER JOIN SC5010 AS  SC5 ON C5_NUM = E1_PEDIDO"
        cQuery += " inner join SC6010 SC6 on C5_NUM = C6_NUM"
        cQuery += " inner join SA1010 SA1 on A1_COD = E1_CLIENTE"
        cQuery += " WHERE SE1.D_E_L_E_T_ = '' AND SC5.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = ''"
        cQuery += " AND SE1.E1_TIPO NOT IN ('RA','CS-','CF-','IR-','PI-')" 
        cQuery += " AND SE1.E1_EMISSAO <= '20220905'" 
        cQuery += " AND SE1.E1_SALDO > 0" 
        cQuery += " AND SE1.E1_FILIAL <> '06'" 
        cQuery += " AND SE1.E1_PREFIXO NOT IN ('COB','BOL','DED','NCC')" 
        cQuery += " and SC5.C5_INVOICE = ''"
        //cQuery += " and (SE1.E1_NUM = '' and E1_PREFIXO = '') "
        dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_INV", .T., .T. )
        For nI := 1 to 10
        // Modelo de array
        aadd(aNotas,{T_INV->C5_NUM,;
                    T_INV->C5_ZENCTRO,;
                    cValTochar(T_INV->C5_ZENCHVU),;
                    cValTochar(T_INV->C6_QTDVEN),;
                    cValTochar(T_INV->C6_PRCVEN),;
                    Strzero(Year(stoD(DtoS(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM))))),04) + "-" + Strzero(Month(stoD(DtoS(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM))))),2) + "-" + Strzero(Day(stoD(DtoS(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM))))),2),;
                    Strzero(Year(stoD(DtoS(Lastday(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM)))))),04) + "-" + Strzero(Month(stoD(DtoS(Lastday(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM)))))),2) + "-" + Strzero(Day(stoD(DtoS(Lastday(CtoD('01/' + AllTrim(T_INV->C5_ZENDTCM)))))),2),;
                    Strzero(Year(stoD(T_INV->E1_VENCTO)),04) + "-" + Strzero(Month(stoD(T_INV->E1_VENCTO)),2) + "-" + Strzero(Day(stoD(T_INV->E1_VENCTO)),2),;
                    Strzero(Year(stoD(T_INV->E1_EMISSAO)),04) + "-" + Strzero(Month(stoD(T_INV->E1_EMISSAO)),2) + "-" + Strzero(Day(stoD(T_INV->E1_EMISSAO)),2),;
                    cValTochar(T_INV->E1_SALDO),;
                    cValTochar(T_INV->A1_ZENINTE)})

        T_INV->(dbskip())
    NeXT nI
    nI := 1 
    Do While nI <= Len(aNotas)
        cJson := '[{'
        cJson += '"externalId": "' + aNotas[nI][1] + '",'
        
        //if SubStr(aNotas[nI][2],0,2) == 'ZS'
        cJson += '"subscriptionZenviaCode": "' + aNotas[nI][2] + '",'
            //cJson += '"subscriptionZenviaCodeCrm": "",'
        //else 
            //cJson += '"subscriptionZenviaCode": "",'
        cJson += '"subscriptionZenviaCodeCrm": "' + aNotas[nI][3] + '",'
        //endif 

        cJson += '"crmLegacyId": "' + aNotas[nI][11] + '",'
        cJson += '"components": [{ "sku": "TEST","BL": "","quantity": ' + aNotas[nI][4] + ','
        cJson += '"unitPrice": ' + aNotas[nI][5] + ','
        cJson += '"referenceRangeFrom": "' + aNotas[nI][6] + '",'
        cJson += '"referenceRangeAt": "' + aNotas[nI][7] + '"}],'
        cJson += '"dueDate": "' + aNotas[nI][8] + '",'
        cJson += '"issueDate": "' + aNotas[nI][9] + '",'
        cJson += '"totalCharged": ' + aNotas[nI][10] + ','
        cJson += '"currency": "BRL", "memo": ""}]'

        oRest:SetPath(cPath)
	    oRest:SetPostParams(cJson)
	    aadd(aHeadOut,"Content-Type: application/json")
	    aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

	    If oRest:Post(aHeadOut) // Disparando Json
            ConOut('Json Enviado: ' + cJson)
        else 
            conout('Erro no envio: ' + aNotas[nI][1])
            conout(oRest:GetLastError()) 
        endif 
        ConOut(Replicate('=',20))
        nI++
    EndDo 
Return
