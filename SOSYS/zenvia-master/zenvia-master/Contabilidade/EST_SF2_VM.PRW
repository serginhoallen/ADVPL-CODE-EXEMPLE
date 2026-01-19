#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE 'totvs.ch'
#INCLUDE 'topconn.ch'

// ###################################################################################
// Fonte: EST_SF2_VM.PRW                                                            ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                  ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Sosys Business Insight            									         ##
// Data......: 11/12/2020                                                           ##
// Objetivo..: Verifica se o registro da tabela SE5 possui o campo E5_TIPODOC = VM  ##
//             Variação Cambial. Se for, verifica se moeda é <> de Real.            ##
//             Se for, retorna o valor para acionar a contabilização on-line.       ##
// ###################################################################################

User Function EST_SF2_VM(ckFilial, ckCliente, ckLoja, ckDocumento, ckPrefixo, ckParcela, ckTipo, dkEmissao, ckDebCred)

   Local cSql      := ""
   Local cRetorno  := "" 

   If Select("T_SE5") > 0
      T_SE5->( dbCloseArea() )
   EndIf

   cSql := "SELECT SUM(E5_VALOR) AS E5_VALOR" 
   cSql += "  FROM " + RetSqlName("SE5")
   cSql += " WHERE E5_FILIAL   = '" + Alltrim(ckFilial)    + "'"
   cSql += "   AND E5_NUMERO   = '" + Alltrim(ckDocumento) + "'"
   cSql += "   AND E5_PREFIXO  = '" + Alltrim(ckPrefixo)   + "'"
   cSql += "   AND E5_PARCELA  = '" + Alltrim(ckParcela)   + "'"
   cSql += "   AND E5_CLIFOR   = '" + Alltrim(ckCliente)   + "'"
   cSql += "   AND E5_LOJA     = '" + Alltrim(ckLoja)      + "'"
   cSql += "   AND E5_TIPO     = '" + Alltrim(ckTipo)      + "'"
   cSql += "   AND E5_TIPODOC  = 'VM'"
   cSql += "   AND E5_DATA    >= '" + Alltrim(dkEmissao) + "'"
   cSql += "   AND E5_TXMOEDA <> 0"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE5", .T., .T. )
   
   If T_SE5->( EOF() )
      cRetorno := 0  
   Else
      If T_SE5->E5_VALOR > 0 .AND. ckDebCred = "C"
         cRetorno := T_SE5->E5_VALOR
      Elseif T_SE5->E5_VALOR < 0 .AND. ckDebCred = "D"    
         cRetorno := (T_SE5->E5_VALOR    * -1)
      Endif   
   Endif

Return cRetorno
