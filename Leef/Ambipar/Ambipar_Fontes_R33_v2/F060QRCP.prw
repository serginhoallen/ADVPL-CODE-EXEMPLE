#Include "Protheus.ch"

/*****************************************************************************************
PE F060QRCP - Ponto de entrada para alterar a query que filtra os títulos para geração
do borderô de contas a receber
EOB - Logithink - 04/03/2021
**********************************************************************************************************/
User Function F060QRCP
Local cFilBord := GetMV("AM_FBORDBOL",,"")
Local cQryPadrao := PARAMIXB[1], cRet := NIL

cRet := cQryPadrao
IF ALLTRIM(cFilAnt) $ cFilBord 
    nPosOrd := AT("ORDER BY", cQryPadrao)
    IF nPosOrd > 0
        cQryOrder := SUBSTR(cQryPadrao,nPosOrd)
        cQryTit := SUBSTR(cQryPadrao,1,nPosOrd-1)
        cQryTit += " AND ( EXISTS ( SELECT NULL FROM " + RetSqlName("CN9") + " CN9 WHERE CN9_FILIAL = E1_FILIAL AND "
        cQryTit += " CN9_CLIENT = E1_CLIENTE AND CN9_LOJACL = E1_LOJA AND CN9_SITUAC = '05' AND LEFT(CN9_ZZFPAG,3) = 'BOL' AND CN9.D_E_L_E_T_=' ') )"
        cQryTit += " UNION ALL "
        cQryTit += SUBSTR(cQryPadrao,1,nPosOrd-1)
        cQryTit += " AND ( NOT EXISTS ( SELECT NULL FROM " + RetSqlName("CN9") + " CN9 WHERE CN9_FILIAL = E1_FILIAL AND "
        cQryTit += " CN9_CLIENT = E1_CLIENTE AND CN9_LOJACL = E1_LOJA AND CN9_SITUAC = '05' AND CN9.D_E_L_E_T_=' ') ) "
        cQryTit += " AND ( EXISTS (SELECT NULL FROM " + RetSqlName("SC5") + " SC5 WHERE C5_FILIAL = E1_FILIAL AND "
        cQryTit += " C5_NOTA = E1_NUM AND C5_SERIE = E1_PREFIXO AND LEFT(C5_ZZFPAG,3) = 'BOL' AND SC5.D_E_L_E_T_ = ' ') ) "
        cQryTit += cQryOrder
        cRet := cQryTit
    ENDIF
ENDIF
    
Return cRet

