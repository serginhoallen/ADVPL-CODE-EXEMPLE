#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
#Include "TOTVS.ch"
#include "jpeg.ch"    
#INCLUDE "topconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "rwmake.ch"
#include "fileio.ch"
#INCLUDE "TbiConn.ch"  
#include "topconn.ch"
#include "RESTFUL.ch"

// ---------------------------------------------------------------------------------- //
// SOSYS                                                                              //
// ---------------------------------------------------------------------------------- //
// Referencia: PAR_API_PIX.PRW                                                        //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                        //
// ---------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                //
// Data......: 13/04/2021                                                             //
// Objetivo..: Parâmetros para acesso a APIS de Bancos - PIX                          //
// Parâmetros: Banco   := Código do Banco                                             //
//             Agência := Código da Agência do Banco                                  //
//             Conta   := Número da Conta Corrente                                    //
// Retorno...: Array contendo os parâmetros do Banco indicado                         //   
// ---------------------------------------------------------------------------------- //

User Function PAR_API_PIX(par_Banco, par_Agencia, par_Conta)

   Local aRetornoPIX := {}

   If Empty(Alltrim(par_Banco))
      aAdd( aRetornoPIX, { 9, "Código do Banco não informado. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif   

   If Empty(Alltrim(par_Agencia))
      aAdd( aRetornoPIX, { 9, "Código da Agência não informada. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif   

   If Empty(Alltrim(par_Conta))
      aAdd( aRetornoPIX, { 9, "Conta Corrente não informada. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif   

   // Consiste tabela de Parâmetros APIs banco do Brasil
   If Select("T_ZZC") > 0
      T_ZZC->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZZC_FILIAL,"
   cSql += "       ZZC_BANCO ,"
   cSql += "       ZZC_AGENC ,"
   cSql += "       ZZC_CONTA ,"
   cSql += "       ZZC_CONV  ,"
   cSql += "       ZZC_KEYA  ,"
   cSql += "       ZZC_URLB  ,"
   cSql += "       ZZC_URLT  ,"
   cSql += "       ISNULL(CAST(CAST(ZZC_AUTT AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS ZZC_AUTT"
   cSql += "  FROM " + RetSqlName("ZZC")
   cSql += " WHERE ZZC_FILIAL  = '" + Alltrim(cFilAnt)     + "'"
   cSql += "   AND ZZC_BANCO   = '" + Alltrim(par_Banco)   + "'"
   cSql += "   AND ZZC_AGENC   = '" + Alltrim(par_agencia) + "'"
   cSql += "   AND ZZC_CONTA   = '" + Alltrim(par_Conta)   + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_ZZC", .T., .T. )

   If T_ZZC->( EOF() )
      aAdd( aRetornoPIX, { 9, "Tabela de parâmetros para conexão com APIs do Banco do Brasil não parametrizada. Verifique tabela ZZC.", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_CONV))
      aAdd( aRetornoPIX, { 9, "Código do convênio não parametrizado na tabela ZZC. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_KEYA))
      aAdd( aRetornoPIX, { 9, "Chave da Aplicação junto ao Banco do Brasil não parametrizada na tabela ZZC. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_URLB))
      aAdd( aRetornoPIX, { 9, "URL para APIs de Boleto de Cobrança não parametrizada na tabela ZZC. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_URLT))
      aAdd( aRetornoPIX, { 9, "URL para geração de TOKEN não parametrizada na tabela ZZC. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_AUTT))
      aAdd( aRetornoPIX, { 9, "Chave Base para geração de TOKEN não parametrizada na tabela ZZC. Verifique!", "", "", "", "" })
      Return(aRetornoPIX)
   Endif

   // Carrega Array com os parâmetros para retorno
   aAdd( aRetornoPIX, { 0                        ,; // 01 - Status do Retorno (0 = OK, 9 = Não OK)
                        Alltrim(T_ZZC->ZZC_CONV) ,; // 02 - Código do Convêncio junto ao Banco
                        Alltrim(T_ZZC->ZZC_KEYA) ,; // 03 - Chave da Aplicação junto ao Banco
                        Alltrim(T_ZZC->ZZC_URLB) ,; // 04 - URL para tratamento de Boletos
                        Alltrim(T_ZZC->ZZC_URLT) ,; // 05 - URL para tratamento da Geração do Token
                        Alltrim(T_ZZC->ZZC_AUTT) }) // 06 - Chave Base para geração do Token

Return(aRetornoPIX)
