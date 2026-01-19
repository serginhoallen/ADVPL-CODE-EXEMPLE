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
// Fonte.....: TRATA_STRING.PRW                                                           //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        //
// -------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                    //
// Data......: 27/04/2021                                                                 //
// Objetivo..: Programa que recebe via parâmetro uma string que deverá ser analisada se   //
//             existe algum caracter especial. Se for encontrado, será substituído  por   //
//             caracter correspondente não especial.                                      //
//                                                                                        //
//             Exemplo: U_TRATA_STRING(cAbreTela, cString, cTipo)                         //
//                                                                                        //
//             Onde...: cAbreTela - Indica se abre a tela ou não                          //
//                                  0 - Não Abre a Tela, 1 - Abre a tela                  //
//                      cString   - String ou texto a ser tratado                         //
//                      cTipo     - Indica se deve ser tratado . - /                      //
//                                  .F. - Não trata . - /                                 //
//                                  .T. - Trata     . - /                                 //
// -------------------------------------------------------------------------------------- //

USER FUNCTION TRATA_STRING()

   Local cTexto    := ""
   Local lTipo     := .F.
   Local lEnter    := .F.
   Local lTab      := .F.   
   Local lCaracEsp := .F.
   Local lUpper    := .F. 

   Local oTipo     
   Local oEnter
   Local oTab
   Local oMemo1

   Private cTratado  := ""
   Private oMemo2

   Private oDlg

   DEFINE MSDIALOG oDlg TITLE "Trata String" FROM C(178),C(181) TO C(592),C(717) PIXEL

   @ C(005),C(005) Say "String ou texto a ser verificado" Size C(077),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(103),C(005) Say "String Tratada" Size C(100),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(092),C(005) CheckBox oTipo  Var lTipo  Prompt "Retirar .  -  /" Size C(042),C(008) PIXEL OF oDlg
   @ C(092),C(054) CheckBox oEnter Var lEnter Prompt "Eliminar ENTER"  Size C(048),C(008) PIXEL OF oDlg
   @ C(092),C(109) CheckBox oTab   Var lTab   Prompt "Eliminar TAB"    Size C(048),C(008) PIXEL OF oDlg
   
   @ C(015),C(005) GET oMemo1 Var cTexto   MEMO Size C(259),C(073) PIXEL OF oDlg
   @ C(113),C(004) GET oMemo2 Var cTratado MEMO Size C(259),C(073) PIXEL OF oDlg

   @ C(189),C(004) Button "Limpar"    Size C(036),C(012) PIXEL OF oDlg ACTION( cTratado := "" )   
   @ C(189),C(145) Button "Caractres" Size C(036),C(012) PIXEL OF oDlg ACTION( ArqLetras() )
   @ C(189),C(186) Button "Tratar"    Size C(036),C(012) PIXEL OF oDlg ACTION( x_Analisatxto(cTexto, lTipo, lEnter, lTab,lCaracEsp,lUpper) )
   @ C(189),C(227) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(cTratado)

// Função que envia para o analisador da string
Static Function x_Analisatxto(pString, pTipo, pEnter, pTab, pCaracEsp,pUpper)

   cTratado := U_Trata_Caracter_Esp(pString, pTipo, pEnter, pTab, pCaracEsp,pUpper)

Return(.T.)   

// Função que trata a string recebida no parâmetro
USER FUNCTION Trata_Caracter_Esp(pString, pTipo, pEnter, pTab, pCaracEsp,pUpper)

   Local nContar   := 0
   Local xTexto    := pString

   Private aLetras := {}

   xTexto := OemtoANSI(xTexto)

   // Lê arquivo de caracteres localizado no Protheus_Data/Syste e carrega o array aLetras
   CarregaCaracter()

   // Se array aLetras vazia, retorna o texto passado no parâmetro
   If Len(aLetras) == 0
      Return(xTexto)
   Endif         

   If pCaracEsp == .T.
      // trata a String recebida no parâmetro
      For nContar = 1 to Len(aLetras)
          xtexto := Strtran(xTexto, aLetras[nContar,01], aLetras[nContar,02])
      Next nContar
   EndIf 

   // Ponto, hifen, barra
   If pTipo == .T.
      xtexto := Strtran(xTexto, ".", "")      
      xtexto := Strtran(xTexto, "/", "")         
      xtexto := Strtran(xTexto, "\", "")         
      xtexto := Strtran(xTexto, "-", "")         
   Endif

   // Enter
   If pEnter == .T.
      xtexto := Strtran(xTexto, CHR(13), " ")      
      xtexto := Strtran(xTexto, CHR(10), " ")         
   Endif

   // TAB
   If pTAB == .T.
      xtexto := Strtran(xTexto, CHR(9), " ")      
   Endif

   If pUpper == .T. 
      // Passa a String para Upercase
      xTexto := Upper(xTexto)
   EndIf 
Return(xTexto)

// Função que carrega os caracteres a serem subtituídos
Static Function  CarregaCaracter()

 	Local cCaminho  := "\TrocaLetras\TrocaLetras.TXT"			
   Local _nHa		 := Nil
	Local cLinha	 := "" 
   Local nContar   := 0
   Local aLinha    := {}

   // Limpa o array aLetras para receber a leitura do arquivo TrocaLetras.TXT
   aLetras := {}

   // Cria a pasta para gravação do arquivo TrocaLetras.TXT
   MAKEDIR('\TrocaLetras')

   // Verifica se existe o arquivo Trocaletras.TXT
	IF !FILE("\TrocaLetras\Trocaletras.TXT")

      // Cria o array aLetras e grava na pasta o arquivo TrocaLetras.TXT com o conteúdo do array aLetras
      aAdd( aLetras, { "Ã¼"   , "U" })
      aAdd( aLetras, { "Ã©"   , "e" })
      aAdd( aLetras, { "Ã³"   , "O" })
      aAdd( aLetras, { "Ã©"   , "e" })
      aAdd( aLetras, { "Ã£o"  , "ao"})
      aAdd( aLetras, { "Ã‡Ã•", "CO" })
      aAdd( aLetras, { "Ì§AÌƒ", "A" })
      aAdd( aLetras, { "Ç", "C" })
      aAdd( aLetras, { "ü", "u" })
      aAdd( aLetras, { "é", "e" })
      aAdd( aLetras, { "â", "a" })
      aAdd( aLetras, { "ä", "a" })
      aAdd( aLetras, { "à", "a" })
      aAdd( aLetras, { "å", "a" })
      aAdd( aLetras, { "ç", "c" })
      aAdd( aLetras, { "ê", "e" })
      aAdd( aLetras, { "ë", "e" })
      aAdd( aLetras, { "è", "e" })
      aAdd( aLetras, { "ï", "i" })
      aAdd( aLetras, { "î", "i" })
      aAdd( aLetras, { "ì", "i" })
      aAdd( aLetras, { "Ä", "A" })
      aAdd( aLetras, { "Å", "A" })
      aAdd( aLetras, { "É", "E" })
      aAdd( aLetras, { "ô", "o" })
      aAdd( aLetras, { "ö", "o" })
      aAdd( aLetras, { "ò", "o" })
      aAdd( aLetras, { "û", "u" })
      aAdd( aLetras, { "ù", "u" })
      aAdd( aLetras, { "ÿ", "y" })
      aAdd( aLetras, { "Ö", "O" })
      aAdd( aLetras, { "Ü", "U" })
      aAdd( aLetras, { "×", "x" })
      aAdd( aLetras, { "á", "a" })
      aAdd( aLetras, { "í", "i" })
      aAdd( aLetras, { "ó", "o" })
      aAdd( aLetras, { "ú", "u" })
      aAdd( aLetras, { "ñ", "n" })
      aAdd( aLetras, { "Ñ", "N" })
      aAdd( aLetras, { "Á", "A" })
      aAdd( aLetras, { "Â", "A" })
      aAdd( aLetras, { "À", "A" })
      aAdd( aLetras, { "ã", "a" })
      aAdd( aLetras, { "Ã", "A" })
      aAdd( aLetras, { "Ê", "E" })
      aAdd( aLetras, { "Ë", "E" })
      aAdd( aLetras, { "È", "E" })
      aAdd( aLetras, { "i", "i" })
      aAdd( aLetras, { "Í", "I" })
      aAdd( aLetras, { "Î", "I" })
      aAdd( aLetras, { "Ï", "I" })
      aAdd( aLetras, { "Ì", "I" })
      aAdd( aLetras, { "Ó", "O" })
      aAdd( aLetras, { "Ô", "O" })
      aAdd( aLetras, { "Ò", "O" })
      aAdd( aLetras, { "Õ", "O" })
      aAdd( aLetras, { "Õ", "O" })
      aAdd( aLetras, { "Ú", "U" })
      aAdd( aLetras, { "Û", "U" })
      aAdd( aLetras, { "Ù", "U" })
      aAdd( aLetras, { "ý", "y" })
      aAdd( aLetras, { "Ý", "Y" })
      aAdd( aLetras, { '~',''   })
      aAdd( aLetras, { 'æ','ae' })
      aAdd( aLetras, { 'Æ','AE' })
      aAdd( aLetras, { 'ø','o'  })
      aAdd( aLetras, { '£','L'  })
      aAdd( aLetras, { 'Ø','O'  })
      aAdd( aLetras, { '×','x'  })
      aAdd( aLetras, { 'ƒ','f'  })
      aAdd( aLetras, { 'ª','a'  })
      aAdd( aLetras, { 'º','o'  })
      aAdd( aLetras, { '¿','?'  })
      aAdd( aLetras, { '®','(R)'})
      aAdd( aLetras, { '¬',' '  })
      aAdd( aLetras, { '½','1/2'})
      aAdd( aLetras, { '¼','1/4'})
      aAdd( aLetras, { '¡','i'  })
      aAdd( aLetras, { '«','<<' })
      aAdd( aLetras, { '»','>>' })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '©','(c)'})
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '¢','c'  })
      aAdd( aLetras, { '¥','y'  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '¤','o'  })
      aAdd( aLetras, { 'ð','O'  })
      aAdd( aLetras, { 'Ð','D'  })
      aAdd( aLetras, { '?','1'  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { 'ß','B'  })
      aAdd( aLetras, { 'µ','u'  })
      aAdd( aLetras, { 'þ','b'  })
      aAdd( aLetras, { 'Þ','p'  })
      aAdd( aLetras, { '¯',' '  })
      aAdd( aLetras, { '´',' '  })
      aAdd( aLetras, { '±','+-' })
      aAdd( aLetras, { '?',' '  })
      aAdd( aLetras, { '¾','3/4'})
      aAdd( aLetras, { '¶',' '  })
      aAdd( aLetras, { '§',' '  })
      aAdd( aLetras, { '÷',' '  })
      aAdd( aLetras, { '¸',' '  })
      aAdd( aLetras, { '°','o'  })
      aAdd( aLetras, { '¨',' '  })
      aAdd( aLetras, { '·',' '  })
      aAdd( aLetras, { '¹','1'  })
      aAdd( aLetras, { '³','3'  })
      aAdd( aLetras, { '²','2'  })
      aAdd( aLetras, { '?',' '  })

      // Prepara o nome do novo arquivo para gravação
      nHdl := fCreate(Alltrim(cCaminho))

      For nContar = 1 to Len(aLetras)
          fWrite (nHdl, aLetras[nContar,01] + "|" + aLetras[nContar,02] + "|#")
      NExt nContar
 
      Fclose(nHdl)

   Else

      // Abre o arquivo selecionado e carrega em array
   	If (_nHa := FT_FUse(Alltrim(cCaminho))) == -1
		   help(" ",1,"NOFILEIMPOR")
		   Return(.T.)
	   EndIf
	
	   FT_FGOTOP()

	   cLinha 	:= FT_FREADLN()	   

      FT_FUSE()

      aLinha := STRTOKARR2(cLinha,'|',.T.)

      For nContar := 1 to Len(aLinha) // Caracteres estavam se perdendo com o U_P_CORTA
         aAdd( aLetras,{aLinha[nContar],aLinha[nContar+1]})
         nContar++
      Next nContar
      /*For nContar = 1 to U_P_OCCURS(cLinha, "#", 1)
         
          _Separado := U_P_CORTA(cLinha, "#", nContar)
  	       aAdd( aLetras, { U_P_CORTA(_Separado, "|", 1),;
                           U_P_CORTA(_Separado, "|", 2)})
      Next nContar*/

   Endif   
 
Return(.T.)   


// Função que permite incluir ou subtrair caracteres para substituição
Static Function ArqLetras()

   // Msgalert("Para incluir, alterar ou excluir caracteres, editar o arquivo trocaletras.TXT loocalizado na pasta trocaletras  abaixo da pasta protheus. Observar a forma de preenchimento.", "ATENçÃO!")"

 	Local cCaminho  := "\TrocaLetras\TrocaLetras.TXT"			
   Local cLinha    := ""
   Local _Separado := ""
   Local nContar   := 0
   Local xnHa      := 0

   Local oFont14   := TFont():New("Courier New" ,9,14,.T.,.T.,5,.T.,5,.T.,.F.)

   Private cMatriz := ""
   Private oMatriz

   Private oDlgMatriz

   // Abre o arquivo selecionado e carrega em array
   If (xnHa := FT_FUse(Alltrim(cCaminho))) == -1
	   help(" ",1,"NOFILEIMPOR")
	   Return(.T.)
   EndIf
	
   FT_FGOTOP()

   cLinha := FT_FREADLN()	   

   FT_FUSE()

   For nContar = 1 to U_P_OCCURS(cLinha, "#", 1)
       _Separado := U_P_CORTA(cLinha, "#", nContar)
       cMatriz   := cMatriz + _Separado + "#" + Chr(13) + Chr(10)
   Next nContar

   DEFINE MSDIALOG oDlgMatriz TITLE "Matriz de Caracteres" FROM C(178),C(181) TO C(615),C(823) PIXEL

   @ C(022),C(106) Say "ATENÇÃO!"                                                                               Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(039),C(106) Say "Observar o formato para preenchimento dos parâmetros, sendo:"                           Size C(156),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(060),C(106) Say "Ã|A|#"                                                                                  Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(075),C(106) Say "O primeiro caracter, inidica o caracter a ser pesquisado na string."                    Size C(160),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(085),C(106) Say "O segundo caracter, é o caracter que será utilizado no caracter localizado."            Size C(183),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(096),C(106) Say "Entre o primeiro caracter e o segundo, utilizar o separador PIPE, finalizando com um #" Size C(206),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(119),C(106) Say "Caracteres compostos (Exemplo Ã@|C|# ), deverão, necessariamente, serem informados"     Size C(210),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz
   @ C(130),C(106) Say "sempre em primeiro lugar seguido dos caracteres simples. ( Exemplo Ã|A|# )"             Size C(180),C(008) COLOR CLR_BLACK PIXEL OF oDlgMatriz

   @ C(003),C(003) GET oMatriz Var cMatriz MEMO Size C(093),C(209) Font oFont14 PIXEL OF oDlgMatriz

   @ C(200),C(106) Button "Gravar" Size C(045),C(012) PIXEL OF oDlgMatriz ACTION( GravaMatriz() )
   @ C(200),C(155) Button "Voltar" Size C(045),C(012) PIXEL OF oDlgMatriz ACTION( oDlgMatriz:End() )

   ACTIVATE MSDIALOG oDlgMatriz CENTERED 

Return(.T.)  

// Função que grava a matriz no arquivo em disco
Static Function Gravamatriz()

 	Local cCaminho  := "\TrocaLetras\TrocaLetras.TXT"			
   Local nContar   := 0
   Local _Separado := ""
   Local kkHdl     := 0

   aLetras := {}

   For nContar = 1 to U_P_OCCURS(cMatriz, "#", 1)
       _Separado := Strtran(Strtran(U_P_CORTA(cMatriz, "#", nContar), CHR(13), ""), CHR(10), "")
       aAdd( aLetras, { U_P_CORTA(_Separado, "|", 1),;
                        U_P_CORTA(_Separado, "|", 2)})
   Next nContar

   // Prepara o nome do novo arquivo para gravação
   kkHdl := fCreate(Alltrim(cCaminho))

   For nContar = 1 to Len(aLetras)
       fWrite (kkHdl, aLetras[nContar,01] + "|" + aLetras[nContar,02] + "|#")
   NExt nContar
 
   Fclose(kkHdl)
   
   oDlgMatriz:End()
   
Return(.T.)
