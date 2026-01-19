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

// #########################################################################################
// Sosys Business Insight                                                                 ##
// -------------------------------------------------------------------------------------- ##
// Fonte.....: ACERTORET.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                                    ##
// Data......: 05/04/2021                                                                 ##
// Objetivo..: Programa que corrigi o arquivo de retorno do Banco do Brasil               ##
// #########################################################################################

USER FUNCTION ACERTORET(lWS,cArqWS)

   Local lChumba     := .F.

   Private cCaminho  := Space(250)
   Private cAjustado := Space(250)
   Private oGet1
   Private oGet2

   Private oDlg

   If !lWS

      DEFINE MSDIALOG oDlg TITLE "Correção Arquivo Retorno Banco do Brasil" FROM C(178),C(181) TO C(342),C(668) PIXEL

      @ C(005),C(005) Say "Arquivo de retorno a ser corrigido" Size C(082),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(027),C(005) Say "Novo arquivo a ser gerado"          Size C(072),C(008) COLOR CLR_BLACK PIXEL OF oDlg

      @ C(015),C(005) MsGet oGet1 Var cCaminho  Size C(215),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
      @ C(037),C(005) MsGet oGet2 Var cAjustado Size C(232),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba

      @ C(015),C(224) Button "..."      Size C(013),C(009) PIXEL OF oDlg ACTION( localizArqRet() )   
      @ C(055),C(082) Button "Corrigir" Size C(037),C(012) PIXEL OF oDlg ACTION( AbreRetSel() )
      @ C(055),C(123) Button "Voltar"   Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

      ACTIVATE MSDIALOG oDlg CENTERED 
   Else 
      cCaminho  := cArqWS
      cAjustado := Substr(cCaminho, 01, Len(Alltrim(cCaminho)) - 4) + "_AJUSTADO.RET"
      xAbreRetSel()
   EndIf 

Return(.T.)

// Função que abre localização de arquivo
Static Function localizArqRet()

   Local cArquivo := ""
   Local cTipoArq := "Arquivo (*.RET)        | *.RET | "

   cArquivo := cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	
	For nI:=Len(cArquivo) TO 1 Step -1
		If SubStr(cArquivo,nI,1) == "\"
	       cCaminho  := cArqWS
          cAjustado := Substr(cCaminho, 01, Len(Alltrim(cCaminho)) - 4) + "_AJUSTADO.RET"
  		    Exit
		EndIf
	Next nI

Return(.T.)

// Função que abre o arquivo selecionado e trata a correção
Static Function AbreRetSel()

	//Local lRet     := .T.	
   //Local nContar  := 0
   //Local lMarcado := .F.

   If Empty(Alltrim(cCaminho))
	   Aviso("Arquivo de retorno a ser corregido não foi selecionado. Verifique!", "ATENÇÃO!")
	   Return .T.
	Endif   

   MsgRun("Aguarde! Baixando Títulos do Arquivo ...", "Atenção!",{|| xAbreRetSel() })		

Return(.T.)

// Função que abre o arquivo selecionado e trata a correção
Static Function xAbreRetSel()

	Local _nHa		 := Nil
	Local cLinha	 := "" 
   Local nContar   := 0
   Local aConsulta := {}

	//Local cRet		     := ""
   //Local nContar       := 0
   //Local lJaExiste     := .F.
   //Local nLinhaB       := 0
   //Local cDatasVali    := ""
   //Local aConsulta     := {}
   //Local lPodeImportar := .F.
   //Local nDatas        := 0

   // Abre o arquivo selecionado e carrega em array
	If (_nHa := FT_FUse(AllTrim(Alltrim(cCaminho)))) == -1
		help(" ",1,"NOFILEIMPOR")
		Return(.T.)
	EndIf
	
	FT_FGOTOP()

	While !FT_FEOF()
		cLinha 	:= FT_FREADLN()
  	   aAdd( aConsulta, cLinha )  //  := Separa(cLinha, CHR(10), .T.)
      FT_FSKIP()
   Enddo =   

   // Prepara o nome do novo arquivo para gravação
   nHdl := fCreate(Alltrim(cAjustado))

   For nContar = 1 to Len(aConsulta)
       If nContar == 1 .OR. nContar == Len(aConsulta)
          fWrite (nHdl, aConsulta[nContar] + CHR(13) + CHR(10)) 
       Else

          _StringNota := Substr(aConsulta[nContar], 39, 17)

          If Select("T_SE1") > 0
             T_SE1->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT E1_IDCNAB"
          cSql += "  FROM " + RetSqlName("SE1")
          cSql += " WHERE E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
          cSql += "   AND E1_PREFIXO = '" + Alltrim(Substr(_StringNota,01,03)) + "'"
          cSql += "   AND E1_NUM     = '" + Alltrim(Substr(_StringNota,04,09)) + "'"
          cSql += "   AND E1_PARCELA = '" + Alltrim(Substr(_StringNota,13,02)) + "'"
          cSql += "   AND E1_TIPO    = '" + Alltrim(Substr(_StringNota,15,03)) + "'"
          cSql += "   AND D_E_L_E_T_ = ''"
 
          cSql := ChangeQuery( cSql )
          DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

          If T_SE1->( EOF() )
             Loop
          Endif

          If Alltrim(T_SE1->E1_IDCNAB) == Alltrim(Substr(aConsulta[nContar],71,09))
             Loop
          Endif

          // Grava nova linha no novo arquivo
          aConsulta[nContar] := Substr(aConsulta[nContar],01,116) + T_SE1->E1_IDCNAB +  Substr(aConsulta[nContar],127,274)

          fWrite (nHdl, aConsulta[nContar] + CHR(13) + CHR(10)) 

       Endif
   Next 

   Fclose(nHdl)

Return(.T.)   
