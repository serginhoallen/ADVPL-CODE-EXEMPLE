#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

/*/{Protheus.doc} PayTra02

Retorna o saldo disponivel

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param oParseJSON, objeto, Objeto json com os dados enviados
@param lConta, Logico, deve incrementar a numeração 

@return numerico, Saldo

@see WsPayTrac01
@see PayTra01
@see PayTra03
@see PayTra04
@see PayTra05
@see PayTra06

/*/

User Function PayTra02(oParseJSON,lConta) //RetSaldoDisp(oParseJSON,lConta)
  
    Local nSaldo := 0
    Local cMes   := oParseJSON:MES
    Local cAno   := oParseJSON:ANO
    Local cConta := oParseJSON:CONTACONTABIL
    Local cCusto := oParseJSON:CENTROCUSTO
    Local sClasseCta := ""
    Local cTrim := ""
    Local cMesAux := ""

    CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO RETORNAR SALDO')

    if SELECT("CONTA") <> 0
      CONTA->(dbCloseArea())
    endIf
    
     // Verifica qual a classe da conta cont�bil informada
    cQuery = " SELECT AK5_COSUP AS CONTASUP "  + CRLF
    cQuery += " FROM " + RetSqlName("CT1") + " (NOLOCK) AS CT1 "
    cQuery += " LEFT JOIN "+retSqlName("AK5")+" AS AK5 ON AK5_CODIGO=CT1_CO AND AK5.D_E_L_E_T_ <> '*' " + CRLF
    cQuery += " WHERE CT1_CONTA = '"+PADR(cConta,TamSX3("CT1_CONTA")[01])+"' AND CT1.D_E_L_E_T_ <> '*' " + CRLF
    dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery), "CONTA", .F., .T. )
    If CONTA->( !Eof() ) 
      sClasseCta = CONTA->CONTASUP
    ENDIF
    
    CONTA->(dbCloseArea())
    
    if empty(sClasseCta)
      lConta := .F.
    else

    // Isabel tratamento do trimestre
    cMesAux := Val(cMes)
    If cMesAux>=1 .and. cMesAux<=3
      cTrim := 1
    ElseIf cMesAux>=4 .and. cMesAux<=6
      cTrim := 2
    ElseIf cMesAux>=7 .and. cMesAux<=9
      cTrim := 3
    Elseif cMesAux>=10 .and. cMesAux<=12
      cTrim := 4
    EndIf 
      // Samuel aqui acho que precisamos validar caso a conta ctb n�o tenha 
      // conta or�ament�ria associada e enviar msg quando campo sClasseCta estiver errado
      
      cQuery := " SELECT CLASSEORC,CCUSTO,ANO,TRIMESTRE,(SUM(VALORPREV)-SUM(VALORREA)) AS VALORPREV " + CRLF
      cQuery += " FROM " + CRLF
      cQuery += " ( " + CRLF
      cQuery += " SELECT AKD.AKD_CO AS CONTAORC,AKD.AKD_CC AS CCUSTO, YEAR(AKD_DATA) AS ANO, DATEPART(Q,AKD_DATA) AS TRIMESTRE, AKD_CLASSE AS CLASSEORC, " + CRLF
      cQuery += " CASE WHEN AKD_TIPO='1' THEN AKD_VALOR1 ELSE " + CRLF
      cQuery += " CASE WHEN AKD_TIPO='2' THEN AKD_VALOR1*-1 END END AS VALORPREV, 0 AS VALORREA " + CRLF
      cQuery += " FROM "+retSqlName("AKD")+" AS AKD (NOLOCK) " + CRLF
      cQuery += " WHERE " + CRLF
      cQuery += " AKD.D_E_L_E_T_ <> '*' " + CRLF
      cQuery += " AND AKD_STATUS='1'  "  + CRLF 
      cQuery += " AND (AKD_TPSALD='OR' OR AKD_TPSALD='CT' OR AKD_TPSALD='EX')   " + CRLF 
      cQuery += " AND AKD.AKD_CLASSE<>'000002' "  + CRLF
      cQuery += " AND AKD.AKD_CC ='"+PADR(cCusto,TamSX3("AKD_CC")[01])+"'  " + CRLF
      cQuery += " AND YEAR(AKD_DATA) ='" + cAno + "' " + CRLF
      cQuery += " AND DATEPART(Q,AKD_DATA)=" + cValToChar(cTrim) + " " + CRLF     
      cQuery += " UNION ALL " 
      cQuery += " SELECT AKD.AKD_CO AS CONTAORC,AKD.AKD_CC AS CCUSTO, YEAR(AKD_DATA) AS ANO, DATEPART(Q,AKD_DATA) AS TRIMESTRE, AKD_CLASSE AS CLASSEORC, " + CRLF
      cQuery += " 0 AS VALORPREV, CASE WHEN AKD_TIPO='1' THEN AKD_VALOR1 ELSE " + CRLF
      cQuery += " CASE WHEN AKD_TIPO='2' THEN AKD_VALOR1*-1 END END AS VALORREA " + CRLF
      cQuery += " FROM "+retSqlName("AKD")+" AS AKD (NOLOCK) " + CRLF
      cQuery += " WHERE " + CRLF
      cQuery += " AKD.D_E_L_E_T_ <> '*' " + CRLF
      cQuery += " AND AKD_STATUS='1'  "  + CRLF 
      cQuery += " AND (AKD_TPSALD='EM' OR AKD_TPSALD='PR' OR AKD_TPSALD='RE')   " + CRLF 
      cQuery += " AND AKD.AKD_CLASSE<>'000002' "  + CRLF
      cQuery += " AND AKD.AKD_CC ='"+PADR(cCusto,TamSX3("AKD_CC")[01])+"'  " + CRLF
      cQuery += " AND YEAR(AKD_DATA) ='" + cAno + "' " + CRLF
      cQuery += " AND DATEPART(Q,AKD_DATA)=" + cValToChar(cTrim) + " " + CRLF     
      cQuery += " ) A " + CRLF
      cQuery += " WHERE CLASSEORC = '"+sClasseCta+"' " + CRLF
      cQuery += " GROUP BY CLASSEORC,CCUSTO,ANO, TRIMESTRE " 
      dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery), "SALDO", .F., .T. )

      While SALDO->( !Eof() ) 
        nSaldo += SALDO->VALORPREV
        SALDO->( dbSkip() )
      EndDo
      SALDO->(dbCloseArea())
      
  endIf  
  CONOUT('[WSPAYTRAC - '+TIME()+'] FIM RETORNAR SALDO')
Return nSaldo
