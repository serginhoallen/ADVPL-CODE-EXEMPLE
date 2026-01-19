#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

// -------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                 //
// -------------------------------------------------------------------------------------- //
// Fonte.....: LIMPA_FK7.PRW                                                              //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                            //
// -------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                    //
// Data......: 28/05/2021                                                                 //
// Objetivo..: Programa que realiza manutenção da Tabela FK7                              //
//             Será lido a tabela FK7 para o Alias SE1.                                   //
//             Com os dados dessa tabela, será localizado o Título na SE1                 //
//             Se o campo E1_ZPIX for == a VAZIO, o registro na Tabela FK7 deverá ser     //
//             excluída.                                                                  //
// -------------------------------------------------------------------------------------- //

USER FUNCTION LIMPA_FK7(cPref, cNum, cPar, cTipo, cCli)

   Local cSql      := ""

   If Select("T_FK7") > 0
      T_FK7->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT FK7.FK7_FILIAL,"
   cSql += "       FK7.FK7_ALIAS ,"
   cSql += "       RTRIM(LTRIM(FK7.FK7_CHAVE)),"
   cSql += "       FK7.FK7_MSEMP ,"
   cSql += "       FK7.FK7_MSFIL ,"
   cSql += "       FK7.FK7_FILTIT,"
   cSql += "       FK7.FK7_PREFIX,"
   cSql += "       FK7.FK7_NUM   ,"
   cSql += "       FK7.FK7_PARCEL,"
   cSql += "       FK7.FK7_TIPO  ,"
   cSql += "       FK7.FK7_CLIFOR,"
   cSql += "       FK7.FK7_LOJA  ,"
   cSql += "       SE1.E1_ZPIX   ," 
   cSql += "       LTRIM(SE1.E1_FILIAL  + '|' + "
   cSql += "             SE1.E1_PREFIXO + '|' +"
   cSql += "             SE1.E1_NUM     + '|' + "
   cSql += "             SE1.E1_PARCELA + '|' + "
   cSql += "             SE1.E1_TIPO    + '|' + "
   cSql += "             SE1.E1_CLIENTE + '|' + "
   cSql += "             SE1.E1_LOJA) AS CHAVE, "
   cSql += "       ISNULL(CAST(CAST(SE1.E1_ZPIX AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS E1_ZPIX,"
   cSql += " 	   FK7.R_E_C_N_O_ AS REGFK7"
   cSql += "  FROM " + RetSqlName("FK7") + " FK7 "
   cSql += "       LEFT JOIN " + RetSqlName("SE1") + " SE1 on LTRIM(SE1.E1_FILIAL  + '|' + "
   cSql += "                                           SE1.E1_PREFIXO + '|' + "
   cSql += "                                           SE1.E1_NUM     + '|' + "
   cSql += "                                           SE1.E1_PARCELA + '|' + "
   cSql += " 	                                       SE1.E1_TIPO    + '|' + "
   cSql += " 	                                       SE1.E1_CLIENTE + '|' + "
   cSql += "	                                       SE1.E1_LOJA) = RTRIM(LTRIM(FK7.FK7_CHAVE))"
   cSql += "	   							       AND SE1.D_E_L_E_T_ = ''"
   cSql += " WHERE FK7.FK7_FILIAL <> 'LLLL'"
   cSql += "   AND FK7.FK7_ALIAS   = 'SE1' "
   cSql += "   AND FK7.D_E_L_E_T_  = ''    "
   cSql += "   AND SE1.E1_EMISSAO >= '20210501'"
   cSql += "   AND ISNULL(CAST(CAST(SE1.E1_ZPIX AS VARBINARY(8000)) AS VARCHAR(8000)),'') = ''
   cSql += "   AND SE1.E1_PREFIXO = '"+cPref+"'"
   cSql += "   AND SE1.E1_NUM     = '"+cNum+"'"
   cSql += "   AND SE1.E1_PARCELA = '"+cPar+"'"
   cSql += "   AND SE1.E1_TIPO    = '"+cTipo+"'"
   cSql += "   AND SE1.E1_CLIENTE = '"+cCli+"'"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_FK7", .T., .T. )

   WHILE T_FK7->(!EOF())
      dbSelectArea('FK7') 
      DBGoTo( T_FK7->REGFK7 )
     
      RecLock("FK7",.F.)
         DBDelete()
      MsUnlock()
      ConOut("Registro " + T_FK7->FK7_NUM + " Deletado")

      T_FK7->(dbSkip())
   EndDo

Return(.T.)
