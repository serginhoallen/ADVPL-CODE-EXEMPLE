#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

// -------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                 //
// -------------------------------------------------------------------------------------- //
// Fonte.....: TRATA_CLI_DUPLO.PRW                                                        //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                            //
// -------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                    //
// Data......: 13/05/2021                                                                 //
// Objetivo..: Eliminar clientes em duplicidade que não tenham lançamentos realizados na  //
//             Tabela SE1 - Contas a Receber                                              //
// -------------------------------------------------------------------------------------- //

USER FUNCTION TRATA_CLI_DUPLO()
/*
   Local cSql       := ""
   Local aDuplicado := {}
   Local nCorrigir  := 0
   Local cString    := ""
   Local cCaminho   := "c:\TrocaLetras\Cli_Duplos.TXT"			
   Local nHdl		:= 0

   // Cria a pasta para gravação do arquivo TrocaLetras.TXT
   MAKEDIR('c:\TrocaLetras')

   nHdl := fCreate(Alltrim(cCaminho))

   // Pesquisa os CNPJ duplicados
   If Select("T_DUPLOS") > 0
      T_DUPLOS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT  A1_NOME," 
   cSql += "        A1_CGC ," 
   cSql += "        COUNT(*)"  
   cSql += "   FROM " + RetSqlName("SA1")
   cSql += "  WHERE D_E_L_E_T_ = ''" 
   cSql += "  GROUP BY A1_NOME , A1_CGC"
   cSql += " HAVING Count(*) > 1"

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_DUPLOS",.T.,.T.)

   T_DUPLOS->( DbGoTop() )

   WHILE !T_DUPLOS->( EOF() )

      If Select("T_SA1") > 0
         T_SA1->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT A1_COD ,"
      cSql += "       A1_LOJA,"
      cSql += "       A1_CGC ,"
      cSql += "       A1_NOME "
      cSql += "  FROM " + RetSqlName("SA1")
      cSql += " WHERE A1_CGC     = '" + Alltrim(T_DUPLOS->A1_CGC)  + "'"
      cSql += "   AND A1_NOME    = '" + Alltrim(T_DUPLOS->A1_NOME) + "'"
      cSql += "   AND D_E_L_E_T_ = ''"

      cSql := ChangeQuery(cSql)
      dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SA1",.T.,.T.)

      T_SA1->( DbGoTop() )

      aDuplicado := {}
      nCorrigir  := 0 
      cString    := ""

      WHILE !T_SA1->( EOF() )

         // Verifica se o código selecionado está na SZ1
         If Select("T_SZ1") > 0
            T_SZ1->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT Z1_CLIENTE,"
         cSql += "       Z1_LOJA    "
         cSql += "  FROM " + RetSqlName("SZ1") 
         cSql += " WHERE Z1_CLIENTE = '" + Alltrim(T_SA1->A1_COD)  + "'"
         cSql += "   AND Z1_LOJA    = '" + Alltrim(T_SA1->A1_LOJA) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"         

         cSql := ChangeQuery(cSql)
         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SZ1",.T.,.T.)

         If T_SZ1->( EOF() )
            _Contrato := "N"
         Else
            _Contrato := "S"
         Endif               

         // Pesquisa o Contas a Receber
         If Select("T_SE1") > 0
            T_SE1->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT TOP(1) E1_NUM    ,"
         cSql += "       E1_PREFIXO,"
         cSql += "       E1_PARCELA,"
         cSql += "       E1_CLIENTE,"
         cSql += "       E1_LOJA    "
         cSql += "  FROM " + RetSqlName("SE1")
         cSql += " WHERE E1_CLIENTE = '" + Alltrim(T_SA1->A1_COD)  + "'"
         cSql += "   AND E1_LOJA    = '" + Alltrim(T_SA1->A1_LOJA) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"

         cSql := ChangeQuery(cSql)
         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE1",.T.,.T.)

         If T_SE1->( EOF() )
            aAdd( aDuplicado, { T_SA1->A1_CGC ,;
                                T_SA1->A1_COD ,;
                                T_SA1->A1_LOJA,;
                                T_SA1->A1_NOME,;
                                "N"           ,;
                                _Contrato     })

            cString += "CNPJ: "      + T_SA1->A1_CGC  + ;
                       " CÓDIGO: "   + T_SA1->A1_COD  + ;
                       " LOJA: "     + T_SA1->A1_LOJA + ;
                       " NOME: "     + T_SA1->A1_NOME + ;
                       " TEM SE1: "  + "N"            + ;
                       " TEM SZ1: "  + _Contrato      + CHR(13) + CHR(10) 
         Else

            aAdd( aDuplicado, { T_SA1->A1_CGC ,;
                                T_SA1->A1_COD ,;
                                T_SA1->A1_LOJA,;
                                "S"           ,;
                                _Contrato     })

            cString += "CNPJ: "      + T_SA1->A1_CGC  + ;
                       " CÓDIGO: "   + T_SA1->A1_COD  + ;
                       " LOJA: "     + T_SA1->A1_LOJA + ;
                       " NOME: "     + T_SA1->A1_NOME + ;
                       " TEM SE1: "  + "S"            + ;
                       " TEM SZ1: "  + _Contrato      + CHR(13) + CHR(10)

            nCorrigir += 1

         Endif
    
         T_SA1->( DbSkip() )

      EndDo      

      // Grava o arquivo dos dados
      fWrite (nHdl, cString)

      For nContar = 1 to Len(aDuplicado)
          
          






















      T_DUPLOS->( DbSkip() )

   EndDo

   FT_FUSE()

   MsgAlert("Rodou")
   
 Return(.T.)
