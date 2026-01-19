*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | TELERRCTB | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 19/10/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Tela  para monitorar registros que nao foram contabilizados |*
*|                    Em diferentes tabelas                                  |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 19/10/2021  |      Criação da Tela e Exportar    |*
*|                                       em excel                            |*
*+-------------------+-------------+-----------------------------------------+*



#include "Protheus.ch"
#Include "topconn.ch"
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"



User Function TELERRCTB()


    Local oDlg := FWDIALOGMODAL():NEW()
    Local aFolders := {}
    Local cFile1  := "\system\sosys.png"
    Local cFile2  := "\system\Zenvia2.jpg"


    Private dDatade
    Private dDataate

    Private aBrowseSF2     := {}
    Private aBrowseSF1     := {}
    Private aBrowseSE1     := {}
    Private aBrowseSE2     := {}
    Private aBrowseSE5     := {} 

    aFolders := {'Monitoramento','Doc de saida - SF2', 'Doc de Entrada - SF1','Titulos a Pagar - SE2',;
                 'Titulos a Receber - SE1 ', 'Movimentos Bancarios - SE5'}


    oDlg:SetTitle("Erros de Contabilização")
    oDlg:setSize(400, 400)
 
    oDlg:createDialog()
    
    oDlg:addButton('Exportar Excel', {|| menu_excel()} , ,.T.,.T.,.F.)
    oPN1 := oDlg:GetPanelMain()
    
    oFont := TFont():New('Tahoma',,25,.T.)

    oTFolder := TFolder():New( 0,0,aFolders,,oPN1,,,,.T.,,399,380 )
    oTFolder:SetOption(1)

    //MONITORAMENTO
    @ 240,28 SAY 'Erros em Documento de saida (SF2): ' SIZE 300,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL 
    @ 240,200 SAY LEN(aBrowseSF2) SIZE 300,16 COLORS CLR_RED,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL 
    
    @ 260,28 SAY 'Erros em Documento de entrada (SF1): ' SIZE 300,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL 
    @ 260,210 SAY LEN(aBrowseSF1) SIZE 300,16 COLORS CLR_RED,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL 

    @ 280,28 SAY 'Erros em Titulos a Pagar (SE2): ' SIZE 300,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL
    @ 280,170 SAY LEN(aBrowseSE2) SIZE 300,16 COLORS CLR_RED,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL 

    @ 300,28 SAY 'Erros em Titulos a Receber (SE1): ' SIZE 300,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL
    @ 300,180 SAY LEN(aBrowseSE1) SIZE 300,16 COLORS CLR_RED,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL

    @ 320,28 SAY 'Erros Movimentos Bancarios (SE5): ' SIZE 300,16 COLORS CLR_BLACK,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL
    @ 320,185 SAY LEN(aBrowseSE5) SIZE 300,16 COLORS CLR_RED,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL

    dDatade := FirstDate(Date()) -30
    @ 200,082 MSGET oDatade VAR dDatade SIZE 55,11 OF oTFolder:aDialogs[1] PICTURE "@D" PIXEL HASBUTTON

    @ 200,020 SAY 'Data inicio:' SIZE 100,16 COLORS CLR_BLUE,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL


    dDataate := Date() 
    @ 200,220 MSGET oDataate VAR dDataate SIZE 55,11 OF oTFolder:aDialogs[1] PICTURE "@D" PIXEL HASBUTTON

    @ 200,170 SAY 'Data fim:' SIZE 100,16 COLORS CLR_BLUE,CLR_WHITE FONT oFont OF oTFolder:aDialogs[1] PIXEL

    @ 50,70 BITMAP oBMP SIZE 250, 250  FILE (cFile1) OF oTFolder:aDialogs[1] NOBORDER PIXEL
    @ 80,191 BITMAP oBMP SIZE 150, 150  FILE (cFile2) OF oTFolder:aDialogs[1] NOBORDER PIXEL


    @ 195,340 BUTTON "ATUALIZAR !" SIZE 43,18 PIXEL OF oTFolder:aDialogs[1] ACTION( Atualizar_tela() )

 
    //DOC DE SAIDA -SF2
    oBrowseSF2 := TCBrowse():New( 002 , 002, 395, 330,,{ 'Filial' ,;  //01
                                                    'Numero Doc'           ,; // 02
                                                    'Serie'              ,; // 03
                                                    'Numero Cliente' ,; // 04
                                                    'Loja'      ,; // 05
                                                    'Cond de Pagto'          ,; // 06
                                                    'Numero do titulo'            ,; // 07
                                                    'Data de Emissao'                ,; // 08
                                                    'Data Lanc. Contab'     },; // 09
  										            ,oTFolder:aDialogs[2],,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T. )

    //DOC DE ENTRADA -SF1
    oBrowseSF1 := TCBrowse():New( 002 , 002, 395, 330,,{ 'Filial' ,;  //01
                                                    'Numero Doc'           ,; // 02
                                                    'Serie'              ,; // 03
                                                    'Numero Fornecedor' ,; // 04
                                                    'Loja'      ,; // 05
                                                    'Cond de Pagto'          ,; // 06
                                                    'Numero do titulo'            ,; // 07
                                                    'Data de Emissao'                ,; // 08
                                                    'Status da NF'          ,; //09
                                                    'Data Lanc. Contab'     },; // 10
  										            ,oTFolder:aDialogs[3],,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T. )

    //TITULOS A PAGAR -SE2
    oBrowseSE2 := TCBrowse():New( 002 , 002, 395, 330,,{ 'Filial' ,;  //01
                                                    'Prefixo'           ,; // 02
                                                    'Numero'              ,; // 03
                                                    'Parcela'      ,; // 04
                                                    'Tipo'          ,; // 05
                                                    'Natureza'            ,; // 06
                                                    'Fornece'                ,; // 07
                                                    'Loja'          ,; //08
                                                    'Emissao'          ,; //09
                                                    'Vencimento' },; // 10
  										            ,oTFolder:aDialogs[4],,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T. )
    //TITULOS A PAGAR -SE2
    oBrowseSE1 := TCBrowse():New( 002 , 002, 395, 330,,{ 'Filial' ,;  //01
                                                    'Prefixo'           ,; // 02
                                                    'Numero'              ,; // 03
                                                    'Parcela'      ,; // 04
                                                    'Tipo'          ,; // 05
                                                    'Natureza'            ,; // 06
                                                    'Cliente'                ,; // 07
                                                    'Loja'          ,; //08
                                                    'Emissao'          ,; //09
                                                    'Vencimento' },; // 10
  										            ,oTFolder:aDialogs[5],,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T. )
 
    oBrowseSE5 := TCBrowse():New( 002 , 002, 395, 330,,{ 'Filial' ,;  //01
                                                    'Data'           ,; // 02
                                                    'Tipo'              ,; // 03
                                                    'Prefixo'      ,; // 04
                                                    'Numero'          ,; // 05
                                                    'Natureza'            ,; // 06
                                                    'Documento'                ,; // 07
                                                    'Cliente/fornecedor'          ,; //08
                                                    'Loja'          ,; //09
                                                    'Vencimento',;
                                                    'Valor' },; // 10
  										            ,oTFolder:aDialogs[6],,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T. )

    

    Popula_SF2()
    Popula_SF1()
    Popula_SE2()
    Popula_SE1()
    Popula_SE5()
    
    oDlg:ACTIVATE()

    

Return .T.


Static Function Atualizar_tela()
    Popula_SF2()
    Popula_SF1()
    Popula_SE2()
    Popula_SE1()
    Popula_SE5()

    oPN1:Refresh()

Return .T.


Static Function Popula_SF2()

Local cSql    := ""

    aBrowseSF2 := {}
   // Pesquisa os registros com CEP incompletos a serem utilizados
   If Select("T_SF2") > 0
      T_SF2->( dbCloseArea() )
   EndIf


   cSql := "SELECT F2_FILIAL, F2_DOC ,"
   cSql += "       F2_SERIE,"
   cSql += "       F2_CLIENTE,"
   cSql += "       F2_LOJA,"
   cSql += "       F2_COND,"
   cSql += "       F2_DUPL,"
   cSql += "       F2_EMISSAO,"
   cSql += "       F2_DTLANC"
   cSql += "  FROM " + RetSqlName("SF2") 
   cSql += " WHERE F2_EMISSAO >='"+DTOS(dDatade)+"' "
   cSql += "   AND F2_EMISSAO <='"+DTOS(dDataate)+"' "
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += "   AND F2_DTLANC = '' "
   cSql += "   AND F2_SERIE <> 'RSC' "
   

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SF2",.T.,.T.)

    WHILE !T_SF2->( EOF() )
        aAdd( aBrowseSF2, {Alltrim(T_SF2->F2_FILIAL) ,;
                    Alltrim(T_SF2->F2_DOC),;
                    Alltrim(T_SF2->F2_SERIE),;
                    Alltrim(T_SF2->F2_CLIENTE),;
                    Alltrim(T_SF2->F2_LOJA),;
                    Alltrim(T_SF2->F2_COND),;
                    Alltrim(T_SF2->F2_DUPL),;
                    (T_SF2->F2_EMISSAO),;
                    (T_SF2->F2_DTLANC)})
        T_SF2 ->( DbSkip() )

    END

    If len(aBrowseSF2) > 0
        // Seta vetor para a browse
        oBrowseSF2:SetArray(aBrowseSF2) 

        oBrowseSF2:bLine := {||{ aBrowseSF2[oBrowseSF2:nAt,01],;
                                aBrowseSF2[oBrowseSF2:nAt,02],;
                                aBrowseSF2[oBrowseSF2:nAt,03],;
                                aBrowseSF2[oBrowseSF2:nAt,04],;
                                aBrowseSF2[oBrowseSF2:nAt,05],;
                                aBrowseSF2[oBrowseSF2:nAt,06],;
                                aBrowseSF2[oBrowseSF2:nAt,07],;                         
                                aBrowseSF2[oBrowseSF2:nAt,08],;                                                  
                                aBrowseSF2[oBrowseSF2:nAt,09]}}

    Else
        oBrowseSF2:SetArray(aBrowseSF2)
        oBrowseSF2:bLine := {||{ "","","","","","","","","",""}}
    Endif
    
    oBrowseSF2:Refresh()

Return .T.


Static Function Popula_SF1()

Local cSql    := ""

    aBrowseSF1 := {}

   
   If Select("T_SF1") > 0
      T_SF1->( dbCloseArea() )
   EndIf
    

   cSql := "SELECT F1_FILIAL, F1_DOC ,"
   cSql += "       F1_SERIE,"
   cSql += "       F1_FORNECE,"
   cSql += "       F1_LOJA,"
   cSql += "       F1_COND,"
   cSql += "       F1_DUPL,"
   cSql += "       F1_EMISSAO,"
   cSql += "       F1_STATUS,"
   cSql += "       F1_DTLANC"
   cSql += "  FROM " + RetSqlName("SF1") 
   cSql += " WHERE F1_EMISSAO >='"+DTOS(dDatade)+"' "
   cSql += "   AND F1_EMISSAO <='"+DTOS(dDataate)+"' "
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += "   AND F1_STATUS <> ''"
   cSql += "   AND F1_DTLANC = '' "
   cSql += "   AND (F1_STATCON Not in ('1','4') OR F1_STATCON <> '') "
   

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SF1",.T.,.T.)

    WHILE !T_SF1->( EOF() )
        aAdd( aBrowseSF1, {Alltrim(T_SF1->F1_FILIAL) ,;
                    Alltrim(T_SF1->F1_DOC),;
                    Alltrim(T_SF1->F1_SERIE),;
                    Alltrim(T_SF1->F1_FORNECE),;
                    Alltrim(T_SF1->F1_LOJA),;
                    Alltrim(T_SF1->F1_COND),;
                    Alltrim(T_SF1->F1_DUPL),;
                    (T_SF1->F1_EMISSAO),;
                    (T_SF1->F1_STATUS),;
                    (T_SF1->F1_DTLANC)})

        T_SF1 ->( DbSkip() )

    END

    If len(aBrowseSF1) > 0
        // Seta vetor para a browse
        oBrowseSF1:SetArray(aBrowseSF1) 

        oBrowseSF1:bLine := {||{ aBrowseSF1[oBrowseSF1:nAt,01],;
                                aBrowseSF1[oBrowseSF1:nAt,02],;
                                aBrowseSF1[oBrowseSF1:nAt,03],;
                                aBrowseSF1[oBrowseSF1:nAt,04],;
                                aBrowseSF1[oBrowseSF1:nAt,05],;
                                aBrowseSF1[oBrowseSF1:nAt,06],;
                                aBrowseSF1[oBrowseSF1:nAt,07],;                         
                                aBrowseSF1[oBrowseSF1:nAt,08],; 
                                aBrowseSF1[oBrowseSF1:nAt,09],;                                                 
                                aBrowseSF1[oBrowseSF1:nAt,10]}}

    Else
        oBrowseSF1:SetArray(aBrowseSF1)
        oBrowseSF1:bLine := {||{ "","","","","","","","","","",""}}
    Endif
    
    oBrowseSF1:Refresh()


Return 



Static Function Popula_SE2()

Local cSql    := ""

    aBrowseSE2 := {}

   
   If Select("T_SE2") > 0
      T_SE2->( dbCloseArea() )
   EndIf
    

   cSql := "SELECT E2_FILIAL, E2_PREFIXO ,"
   cSql += "       E2_NUM,"
   cSql += "       E2_PARCELA,"
   cSql += "       E2_TIPO,"
   cSql += "       E2_NATUREZ,"
   cSql += "       E2_FORNECE,"
   cSql += "       E2_LOJA,"
   cSql += "       E2_EMISSAO,"
   cSql += "       E2_VENCTO "
   cSql += "  FROM " + RetSqlName("SE2") 
   cSql += " WHERE E2_EMISSAO >='"+DTOS(dDatade)+"' "
   cSql += "   AND E2_EMISSAO <='"+DTOS(dDataate)+"' "
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += "   AND E2_LA <> 'S'"
   cSql += "   AND E2_PREFIXO <> 'FAT'"
   cSql += "   AND E2_TIPO NOT IN ('FOL','REF','AB-','ISS','INS','PIS','COF','CSL','TX','IRF','PCC','FGT')"
   

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE2",.T.,.T.)

    WHILE !T_SE2->( EOF() )
        aAdd( aBrowseSE2, {Alltrim(T_SE2->E2_FILIAL) ,;
                    Alltrim(T_SE2->E2_PREFIXO),;
                    Alltrim(T_SE2->E2_NUM),;
                    Alltrim(T_SE2->E2_PARCELA),;
                    Alltrim(T_SE2->E2_TIPO),;
                    Alltrim(T_SE2->E2_NATUREZ),;
                    Alltrim(T_SE2->E2_FORNECE),;
                    (T_SE2->E2_LOJA),;
                    (T_SE2->E2_EMISSAO),;
                    (T_SE2->E2_VENCTO)})

        T_SE2->( DbSkip() )

    END

    If len(aBrowseSE2) > 0
        // Seta vetor para a browse
        oBrowseSE2:SetArray(aBrowseSE2) 

        oBrowseSE2:bLine := {||{ aBrowseSE2[oBrowseSE2:nAt,01],;
                                aBrowseSE2[oBrowseSE2:nAt,02],;
                                aBrowseSE2[oBrowseSE2:nAt,03],;
                                aBrowseSE2[oBrowseSE2:nAt,04],;
                                aBrowseSE2[oBrowseSE2:nAt,05],;
                                aBrowseSE2[oBrowseSE2:nAt,06],;
                                aBrowseSE2[oBrowseSE2:nAt,07],;                         
                                aBrowseSE2[oBrowseSE2:nAt,08],; 
                                aBrowseSE2[oBrowseSE2:nAt,09],;                                                 
                                aBrowseSE2[oBrowseSE2:nAt,10]}}

    Else
        oBrowseSE2:SetArray(aBrowseSE2)
        oBrowseSE2:bLine := {||{ "","","","","","","","","","",""}}
    Endif
    
    oBrowseSE2:Refresh()


Return 


Static Function Popula_SE1()

Local cSql    := ""

    aBrowseSE1 := {}

   
   If Select("T_SE1") > 0
      T_SE1->( dbCloseArea() )
   EndIf
    

   cSql := "SELECT E1_FILIAL, E1_PREFIXO ,"
   cSql += "       E1_NUM,"
   cSql += "       E1_PARCELA,"
   cSql += "       E1_TIPO,"
   cSql += "       E1_NATUREZ,"
   cSql += "       E1_CLIENTE,"
   cSql += "       E1_LOJA,"
   cSql += "       E1_EMISSAO,"
   cSql += "       E1_VENCTO "
   cSql += "  FROM " + RetSqlName("SE1") 
   cSql += " WHERE E1_EMISSAO >='"+DTOS(dDatade)+"' "
   cSql += "   AND E1_EMISSAO <='"+DTOS(dDataate)+"' "
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += "   AND E1_LA <> 'S'"
   cSql += "   AND E1_ZENJUR <> '0'
   cSql += "   AND E1_ZENMULT <> '0'"
   cSql += "   AND E1_PREFIXO = 'FAT'"
   

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE1",.T.,.T.)

    WHILE !T_SE1->( EOF() )
        aAdd( aBrowseSE1, {Alltrim(T_SE1->E1_FILIAL) ,;
                    Alltrim(T_SE1->E1_PREFIXO),;
                    Alltrim(T_SE1->E1_NUM),;
                    Alltrim(T_SE1->E1_PARCELA),;
                    Alltrim(T_SE1->E1_TIPO),;
                    Alltrim(T_SE1->E1_NATUREZ),;
                    Alltrim(T_SE1->E1_CLIENTE),;
                    (T_SE1->E1_LOJA),;
                    (T_SE1->E1_EMISSAO),;
                    (T_SE1->E1_VENCTO)})

        T_SE1->( DbSkip() )

    END

    If len(aBrowseSE1) > 0
        // Seta vetor para a browse
        oBrowseSE1:SetArray(aBrowseSE1) 

        oBrowseSE1:bLine := {||{ aBrowseSE1[oBrowseSE1:nAt,01],;
                                aBrowseSE1[oBrowseSE1:nAt,02],;
                                aBrowseSE1[oBrowseSE1:nAt,03],;
                                aBrowseSE1[oBrowseSE1:nAt,04],;
                                aBrowseSE1[oBrowseSE1:nAt,05],;
                                aBrowseSE1[oBrowseSE1:nAt,06],;
                                aBrowseSE1[oBrowseSE1:nAt,07],;                         
                                aBrowseSE1[oBrowseSE1:nAt,08],; 
                                aBrowseSE1[oBrowseSE1:nAt,09],;                                                 
                                aBrowseSE1[oBrowseSE1:nAt,10]}}

    Else
        oBrowseSE1:SetArray(aBrowseSE1)
        oBrowseSE1:bLine := {||{ "","","","","","","","","","",""}}
    Endif
    
    oBrowseSE1:Refresh()


Return 



Static Function Popula_SE5()

Local cSql    := ""

    aBrowseSE5 := {}

   
   If Select("T_SE5") > 0
      T_SE5->( dbCloseArea() )
   EndIf
    

   cSql := "SELECT E5_FILIAL, E5_DATA ,"
   cSql += "       E5_TIPO,"
   cSql += "       E5_PREFIXO,"
   cSql += "       E5_NUMERO,"
   cSql += "       E5_NATUREZ,"
   cSql += "       E5_DOCUMEN,"
   cSql += "       E5_CLIFOR,"
   cSql += "       E5_LOJA,"
   cSql += "       E5_VENCTO,"
   cSql += "       E5_VALOR"
   cSql += "  FROM " + RetSqlName("SE5") 
   cSql += " WHERE E5_DATA >='"+DTOS(dDatade)+"' "
   cSql += "   AND E5_DATA <='"+DTOS(dDataate)+"' "
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += "   AND E5_LA <> 'S'"
   cSql += "  AND E5_MOTBX NOT IN ('FAT','DAC','CMP')"
   cSql += "  AND E5_TIPODOC NOT IN ('CM','DC','JR','MT','VM')"


   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE5",.T.,.T.)

    WHILE !T_SE5->( EOF() )
        aAdd( aBrowseSE5, {Alltrim(T_SE5->E5_FILIAL) ,;
                    Alltrim(T_SE5->E5_DATA),;
                    Alltrim(T_SE5->E5_TIPO),;
                    Alltrim(T_SE5->E5_PREFIXO),;
                    Alltrim(T_SE5->E5_NUMERO),;
                    Alltrim(T_SE5->E5_NATUREZ),;
                    Alltrim(T_SE5->E5_DOCUMEN),;
                    (T_SE5->E5_CLIFOR),;
                    (T_SE5->E5_LOJA),;
                    (T_SE5->E5_VENCTO),;
                    (T_SE5->E5_VALOR)})

        T_SE5->( DbSkip() )

    END

    If len(aBrowseSE5) > 0
        // Seta vetor para a browse
        oBrowseSE5:SetArray(aBrowseSE5) 

        oBrowseSE5:bLine := {||{ aBrowseSE5[oBrowseSE5:nAt,01],;
                                aBrowseSE5[oBrowseSE5:nAt,02],;
                                aBrowseSE5[oBrowseSE5:nAt,03],;
                                aBrowseSE5[oBrowseSE5:nAt,04],;
                                aBrowseSE5[oBrowseSE5:nAt,05],;
                                aBrowseSE5[oBrowseSE5:nAt,06],;
                                aBrowseSE5[oBrowseSE5:nAt,07],;                         
                                aBrowseSE5[oBrowseSE5:nAt,08],; 
                                aBrowseSE5[oBrowseSE5:nAt,09],;                                                 
                                aBrowseSE5[oBrowseSE5:nAt,10],;
                                aBrowseSE5[oBrowseSE5:nAt,11]}}

    Else
        oBrowseSE5:SetArray(aBrowseSE5)
        oBrowseSE5:bLine := {||{ "","","","","","","","","","","",""}}
    Endif
    
    oBrowseSE5:Refresh()


Return 


Static function menu_excel()

Local oDlg, oChkBox, lCheckSF1,lCheckSF2, lCheckSE1, lCheckSE2, lCheckSE5 := .F.
 
DEFINE DIALOG oDlg TITLE "SELECIONE AS TABELAS" FROM 100,100 TO 450,400 PIXEL
 
// Cria o Objeto tCheckBox usando o comando @ .. CHECKBOX
@ 10,10 CHECKBOX oChkBox VAR lCheckSF1 PROMPT "SF1 - DOCUMENTO DE ENTRADA" SIZE 160,15 OF oDlg PIXEL
@ 30,10 CHECKBOX oChkBox VAR lCheckSF2 PROMPT "SF2 - DOCUMENTO DE SAIDA" SIZE 160,15 OF oDlg PIXEL
@ 50,10 CHECKBOX oChkBox VAR lCheckSE1 PROMPT "SE1 - CONTAS A RECEBER" SIZE 160,15 OF oDlg PIXEL
@ 70,10 CHECKBOX oChkBox VAR lCheckSE2 PROMPT "SE2 - CONTAS A PAGAR" SIZE 160,15 OF oDlg PIXEL
@ 90,10 CHECKBOX oChkBox VAR lCheckSE5 PROMPT "SE5 - MOVIMENTOS BANCARIOS" SIZE 160,15 OF oDlg PIXEL
 

@ 120,60 BUTTON "GERAR" SIZE 43,18 PIXEL OF oDlg ACTION (Gerar_excel(lCheckSF1,lCheckSF2,lCheckSE1,lCheckSE2,lCheckSE5))
ACTIVATE DIALOG oDlg CENTERED


Return


Static Function Gerar_excel(lCheckSF1,lCheckSF2,lCheckSE1,lCheckSE2,lCheckSE5)

Local cLocal := getTempPath()
Local oFWMsExcel := Nil                              // Objeto do Excel
Local oExcel	 := Nil                              // Objeto do Excel
Local nI:= 0

    If !(lCheckSF1 .or. lCheckSF2 .or. lCheckSE1 .or. lCheckSE2 .or. lCheckSE5)
        msginfo("Erro","Nenhuma tabela foi selecionada pra exportação")
        RETURN
    Endif

    cEscrita := tFileDialog( "All(*)", 'Selecao de Arquivos',, cLocal, .T., GETF_RETDIRECTORY ) + ".xml"
    
    oFWMsExcel := FWMSExcel():New()
    
    If lCheckSF1
        oFWMsExcel:AddworkSheet("SF1 - DOC.ENTRADA")                           // Abre uma Workspace do Excel
        oFWMsExcel:AddTable("SF1 - DOC.ENTRADA","DOC.ENTRADA ERRO")                     // Cria uma tabela
        for nI := 1 to LEN(oBrowseSF1:AHEADERS)
            oFWMsExcel:AddColumn("SF1 - DOC.ENTRADA","DOC.ENTRADA ERRO",oBrowseSF1:AHEADERS[nI],1,1) 
        Next nI
        If Len(aBrowseSF1) > 0
            for nI := 1 to Len(aBrowseSF1)
                    oFWMsExcel:AddRow("SF1 - DOC.ENTRADA","DOC.ENTRADA ERRO",{aBrowseSF1[nI][01],;
                                                                                aBrowseSF1[nI][02],;
                                                                                aBrowseSF1[nI][03],;
                                                                                aBrowseSF1[nI][04],;
                                                                                aBrowseSF1[nI][05],;
                                                                                aBrowseSF1[nI][06],;
                                                                                aBrowseSF1[nI][07],;
                                                                                aBrowseSF1[nI][08],;
                                                                                aBrowseSF1[nI][09],;
                                                                                aBrowseSF1[nI][10]})
            Next nI
        endif
    ENDIF

    If lCheckSF2
        oFWMsExcel:AddworkSheet("SF2 - DOC.SAIDA")                           // Abre uma Workspace do Excel
        oFWMsExcel:AddTable("SF2 - DOC.SAIDA","DOC.SAIDA ERRO")                     // Cria uma tabela
        for nI := 1 to LEN(oBrowseSF2:AHEADERS)
            oFWMsExcel:AddColumn("SF2 - DOC.SAIDA","DOC.SAIDA ERRO",oBrowseSF2:AHEADERS[nI],1,1) 
        Next nI
        If Len(aBrowseSF2) > 0
            for nI := 1 to Len(aBrowseSF2)
                    oFWMsExcel:AddRow("SF2 - DOC.SAIDA","DOC.SAIDA ERRO",{aBrowseSF2[nI][01],;
                                                                                aBrowseSF2[nI][02],;
                                                                                aBrowseSF2[nI][03],;
                                                                                aBrowseSF2[nI][04],;
                                                                                aBrowseSF2[nI][05],;
                                                                                aBrowseSF2[nI][06],;
                                                                                aBrowseSF2[nI][07],;
                                                                                aBrowseSF2[nI][08],;
                                                                                aBrowseSF2[nI][09]})
            Next nI
        endif
    ENDIF

    If lCheckSE1
        oFWMsExcel:AddworkSheet("SE1 - CONTAS RECEBER")                           // Abre uma Workspace do Excel
        oFWMsExcel:AddTable("SE1 - CONTAS RECEBER","CONTA RECEBER ERRO")                     // Cria uma tabela
        for nI := 1 to LEN(oBrowseSE1:AHEADERS)
            oFWMsExcel:AddColumn("SE1 - CONTAS RECEBER","CONTA RECEBER ERRO",oBrowseSE1:AHEADERS[nI],1,1) 
        Next nI
        If Len(aBrowseSE1) > 0
            for nI := 1 to Len(aBrowseSE1)
                    oFWMsExcel:AddRow("SE1 - CONTAS RECEBER","CONTA RECEBER ERRO",{aBrowseSE1[nI][01],;
                                                                                aBrowseSE1[nI][02],;
                                                                                aBrowseSE1[nI][03],;
                                                                                aBrowseSE1[nI][04],;
                                                                                aBrowseSE1[nI][05],;
                                                                                aBrowseSE1[nI][06],;
                                                                                aBrowseSE1[nI][07],;
                                                                                aBrowseSE1[nI][08],;
                                                                                aBrowseSE1[nI][09],;
                                                                                aBrowseSE1[nI][10]})
            Next nI
        endif
    ENDIF

    If lCheckSE2
        oFWMsExcel:AddworkSheet("SE2 - CONTAS PAGAR")                           // Abre uma Workspace do Excel
        oFWMsExcel:AddTable("SE2 - CONTAS PAGAR","CONTA PAGAR ERRO")                     // Cria uma tabela
        for nI := 1 to LEN(oBrowseSE2:AHEADERS)
            oFWMsExcel:AddColumn("SE2 - CONTAS PAGAR","CONTA PAGAR ERRO",oBrowseSE2:AHEADERS[nI],1,1) 
        Next nI
        If Len(aBrowseSE2) > 0
            for nI := 1 to Len(aBrowseSE2)
                    oFWMsExcel:AddRow("SE2 - CONTAS PAGAR","CONTA PAGAR ERRO",{aBrowseSE2[nI][01],;
                                                                                aBrowseSE2[nI][02],;
                                                                                aBrowseSE2[nI][03],;
                                                                                aBrowseSE2[nI][04],;
                                                                                aBrowseSE2[nI][05],;
                                                                                aBrowseSE2[nI][06],;
                                                                                aBrowseSE2[nI][07],;
                                                                                aBrowseSE2[nI][08],;
                                                                                aBrowseSE2[nI][09],;
                                                                                aBrowseSE2[nI][10]})
            Next nI
        endif
    ENDIF

    If lCheckSE5
        oFWMsExcel:AddworkSheet("SE5 - MOV.BANCARIO")                           // Abre uma Workspace do Excel
        oFWMsExcel:AddTable("SE5 - MOV.BANCARIO","MOV.BANCARIO ERRO")                     // Cria uma tabela
        for nI := 1 to LEN(oBrowseSE5:AHEADERS)
            oFWMsExcel:AddColumn("SE5 - MOV.BANCARIO","MOV.BANCARIO ERRO",oBrowseSE5:AHEADERS[nI],1,1) 
        Next nI
        If Len(aBrowseSE5) > 0
            for nI := 1 to Len(aBrowseSE5)
                    oFWMsExcel:AddRow("SE5 - MOV.BANCARIO","MOV.BANCARIO ERRO",{aBrowseSE5[nI][01],;
                                                                                aBrowseSE5[nI][02],;
                                                                                aBrowseSE5[nI][03],;
                                                                                aBrowseSE5[nI][04],;
                                                                                aBrowseSE5[nI][05],;
                                                                                aBrowseSE5[nI][06],;
                                                                                aBrowseSE5[nI][07],;
                                                                                aBrowseSE5[nI][08],;
                                                                                aBrowseSE5[nI][09],;
                                                                                aBrowseSE5[nI][10],;
                                                                                aBrowseSE5[nI][11]})
            Next nI
        endif
    ENDIF


    oFWMsExcel:Activate()                                                   
    oFWMsExcel:GetXMLFile(cEscrita)
    oExcel := MsExcel():New()                                                
    oExcel:WorkBooks:Open(cEscrita)                                         
    oExcel:SetVisible(.T.)                                                   
    oExcel:Destroy()                                                         
        

Return
