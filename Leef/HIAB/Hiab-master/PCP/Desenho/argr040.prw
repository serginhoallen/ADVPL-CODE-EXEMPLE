#include "TOTVS.CH"

/*
±±³Função    ³ ARGR040  ³ Autor ³ Joao Mattos           ³ Data ³ 09-04-2013 	³±±
±±³Descrição ³ Este programa tera o objetivo de imprimir a Ordem de Producao	³±±
±±³          ³ modo gráfico.                                                	³±±
±±³ Parametro³ Nenhum															³±±
±±³ Retorno  ³ Nenhum                                                       	³±±
±±³ Uso      ³ Argos                  				                        	³±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       	³±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     	³±±
±±³ Diognes      ³ 040919 ³      ³ Adicionado recuo das paginas pares para  	³±±
±±³              ³        ³      ³ corrigir bug da impressora que estava    	³±±
±±³              ³        ³      ³ cortando parte da impreessão             	³±±
±±³ Diognes      ³ 050919 ³      ³ Adicionado também no cabeçalho para ajuste   ³±±
±±³              ³        ³      ³ vertical da impressão                    	³±±
±±³ Assis        ³ 160919 ³      ³ Refeita a LEitura das descrições apartir do  ³±±
±±³              ³        ³      ³ aArray(monta novamente e comapra com a aArray³±±
*/
User Function ARGR040()

Local nn			:= 0
Local wnrel		:= "ARGR040b"
Local titulo	:= "Ordens de Producao"

Private aSays     := { }
Private aButtons  := { } 
Private cCadastro := OemToAnsi('Impressão Ordem de Produção')
Private nOpca     := 0
Private aPerg     := {}
Private cPerg     := Pad("ARGR040b",Len(SX1->X1_GRUPO))
Private nAjuste   := 0
Private nColuna := 48 

//                           1        2					                                3       4     5   6       7       8    9     10    11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 			Variavel  Tipo  Tam Dec   Variavel  GSC   F3   Def01 Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Da Ordem de Produção?" 	 				  	, "mv_ch1", "C",  13 , 0 ,"MV_PAR01","G" ,"SC2", "  " ,"  " ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"02", "Até Ordem de Produção?" 					  	, "mv_ch2", "C",  13 , 0 ,"MV_PAR02","G" ,"SC2", "  " ,"  " ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"03", "Da Data?"				 	 				, "mv_ch3", "D",  08 , 0 ,"MV_PAR03","G" ,"   ", "  " ,"  " ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"04", "Até Data?" 								  	, "mv_ch4", "D",  08 , 0 ,"MV_PAR04","G" ,"   ", "  " ,"  " ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"05", "Roteiro de Operações?"					  	, "mv_ch5", "N",  01 , 0 ,"MV_PAR05","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"06", "Imprime OP Encerrada?"					  	, "mv_ch6", "N",  01 , 0 ,"MV_PAR06","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"07", "Imprime item negativo na Estrutura?"	  		, "mv_ch7", "N",  01 , 0 ,"MV_PAR07","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"08", "Imprime Código de Barras?"          	   		, "mv_ch8", "N",  01 , 0 ,"MV_PAR08","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"09", "Imprime Fantasma?" 	         		  		, "mv_ch9", "N",  01 , 0 ,"MV_PAR09","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"10", "Da UGB ?"            	     				, "mv_chA", "C",  01 , 0 ,"MV_PAR10","G" ,"   ",  ""  ,""   ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"11", "Até UGB ?"          				  			, "mv_chB", "C",  01 , 0 ,"MV_PAR11","G" ,"   ",  ""  ,""   ," ","   ","    "  ,  "",""      } )
aAdd( 		aPerg , { 		"12", "Incluido por ?"     				  			, "mv_chC", "C",  30 , 0 ,"MV_PAR12","G" ,"USR",  ""  ,""   ," ","   ","    "  ,  "",""      } )

DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
		X1_Picture   With aPerg[nn,16]
		MsUnlock()
	End
Next

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi(' Este programa tem o objetivo de imprimir a Ordem de Produção.' ) )  

AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )

FormBatch( cCadastro, aSays, aButtons )
    
If nOpca == 1
	RptStatus({|lEnd| Imprime(@lEnd,wnRel,titulo) ,"Imprimindo Ordem de Produção..."})
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Função    ³IMPRIME   ³ Autor ³ Joao Mattos           ³ Data ³ 10-04-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Este programa tera o objetivo de imprimir a OP.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040              					                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Imprime(lEnd,wnRel,titulo)

Local aArea   		:= GetArea()
Local cQuery  		:= ""
Local cOPDe   		:= ""
Local cOPAte  		:= ""
Local dDataDe 		:= Ctod('')
Local dDataAt 		:= Ctod('')
Local lRoteiro		:= .f. // define se imprime roteiro de operacao
Local lOPEncer		:= .f. // define se imprime ordem   de producao encerrada
Local nQuant		:= 1
Local i				:= 0
Local nBegin		:= 0
Local lAvisaUsu	:= .t.
Local xMsgNE:=""
Local kk :=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipos de Fontes                          			         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                                 Nome Fonte     tam bold  underl italic
Private oFont10    	:= TFont():New("Courier New"	,,10,,.F.,,,,,.F.,.F.)
Private oFont10n   	:= TFont():New("Courier New"	,,10,,.T.,,,,,.F.,.F.)
Private oPrint     	:= Nil
Private nLinha     	:= 280
Private nLinhaAnt  	:= 0 
Private nLinhaAtu  	:= 0 
Private aArray     	:= {}
Private lItemNeg   	:= .F.
Private li         	:= 80
Private cLogo      	:= FisxLogo("1")
Private cLogoD     	:= ""
Private lMv_Logod  	:= If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )
Private cTitulo 		:= "ORDEM DE PRODUÇÃO NRO: "
Private cCabec1 		:= "Empresa: " + RTrim(SM0->M0_NOME) + " / " + "Filial: " + Alltrim(SM0->M0_FILIAL)
Private nPagina 		:= 1
Private lImpCodBar 	:= .f.
Private cDiretImag 	:= "" // diretorio onde estao as imagens

/////  ######   PFD2PNG  ###### ////
   Private lLF_PDFPATH := iif(GetNewPar("LF_PDFPATH", "") = "", .F. , .T.)
   Private lLF_PNGPATH := iif(GetNewPar("LF_PNGPATH", "") = "", .F. , .T.)
   Private cDiretGrvImg:= iif(lLF_PNGPATH , GetMV("LF_PNGPATH"),"\pdf2png\imagens\") 
   Private cDiretPDFImg:= iif(lLF_PDFPATH , GetMV("LF_PDFPATH"),"Z:\0-Desenhos PDF\") 
   Private lRetLF := .F.
   Private cNomePdf  := 'OP_' + dToS(Date()) + '_' + strTran(time(),':','')
   Private lfcWorkDir := ""
   Private aLfWorkDir := {}
   Private	nAltPDF:=2700
   Private 	nLarPDF:=1908
   aLfWorkDir  := u_lfprmt(1)  //  Parm 1  ira Retornar Array das pastas ##  1-imagens 2-log ## 
   cDiretGrvImg:= aLfWorkDir[1] 
   
    // PASTA DE TRABALHO
   	cWorkDir := "C:\leef\"
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
		MakeDir( cWorkDir +  "imagens\" )
	else	
		If !ExistDir( cWorkDir +  "imagens\")
    		MakeDir( cWorkDir +  "imagens\" )
		endif
		If !ExistDir( cWorkDir +  "temp\")
    		MakeDir( cWorkDir +  "temp\" )
		endif
	EndIf
	lfcWorkDir := cWorkDir +  "imagens\"
	cDirTmp    := cWorkDir +  "temp\"
    u_LfNMap("O","\\BRSPU1-S0002\setores\0-Desenhos PDF") 

/////  ######   PFD2PNG  ###### ////
///////
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Objeto TMSPrinter						         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint := TMSPrinter():New(OemToAnsi("Ordem de Produção"))
oPrint :SetPortrait() //-- Retrato ===== SetLandScape() //-- Paisagem 
oPrint :Setup() 	  //-- Configurar Impressao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Logotipo                                     ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If lMv_Logod
	cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
EndIf

Pergunte(cPerg,.F.)
cOPDe    := MV_PAR01
cOPAte   := MV_PAR02
dDataDe  := MV_PAR03
dDataAt  := MV_PAR04
lRoteiro := Iif(MV_PAR05 == 1,.t.,.f.)
lOPEncer := Iif(MV_PAR06 == 1,.t.,.f.)
lItemNeg := GetMv("MV_NEGESTR") .And. MV_PAR07 == 1
lImpCodBar := Iif(MV_PAR08 == 1,.t.,.f.)

//cDiretImag := Iif( Right( Trim( MV_PAR09 ), 1 ) <> "\", Trim( MV_PAR09 ) + "\", Trim( MV_PAR09 ) )
cDiretImag := Iif( Right( Trim( cDiretImag ), 1 ) <> "\", Trim( cDiretImag ) + "\", Trim( cDiretImag ) )
cDiretGrvImg:= Iif( Right( Trim( cDiretGrvImg), 1 ) <> "\", Trim( cDiretGrvImg ) + "\", Trim( cDiretGrvImg) )



DbSelectArea("SB1") // Cadastro de Produtos
DbSetOrder(1) // B1_FILIAL + B1_COD

cQuery := " SELECT * " + CRLF 
cQuery += " FROM " + RetSqlName("SC2") + " SC2 " + CRLF
cQuery += " WHERE C2_FILIAL = '" + xFilial("SC2") + "' " + CRLF
cQuery += "   AND C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD BETWEEN ('" + AllTrim(cOPDe) + "') AND ('" + AllTrim(cOPAte) + "') " + CRLF
cQuery += "   AND SC2.C2_DATPRF BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAt) + "') " + CRLF

//TARASCONI EM 17.01.2014 ADICAO FILTRO POR UGB
//If !Empty(MV_PAR09)
//	cQuery += "   AND SC2.C2_UGB = '" + MV_PAR09 + "' " + CRLF
//EndIf

If !lOPEncer
	cQuery += "   AND SC2.C2_DATRF = ' ' " + CRLF
EndIf

cQuery += "  AND SC2.D_E_L_E_T_ = ' ' " + CRLF
//MEMOWRITE( "\CPROVA\ARGR040_ORDEM_PRODUCAO.SQL" ,cQuery ) // Grava query na pasta cprova
//cQuery := ChangeQuery(cQuery)                           
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "OP", .F., .T.) // executa query dos orcamentos
TcSetField("OP", "C2_DATPRF", "D",  8, 0)
Count to nRegistros
SetRegua(nRegistros)
DbGoTop()
While !Eof()

	IncRegua()
	
	SB1->(dbSeek(xFilial("SB1")+OP->C2_PRODUTO))

	//TARASCONI EM 05.06.2014 FILTRO POR USUARIO 
    //Para obter as informações de inclusão
    If !Empty(MV_PAR12)
	    cUserI := FWLeUserlg("OP->C2_USERLGI")
	    cDataI := FWLeUserlg("OP->C2_USERLGI", 2)
	    //Para obter as informações de alteração
	    //cUserA := FWLeUserlg("C2_USERLGA")
	    //cDataA := FWLeUserlg("C2_USERLGA", 2)	
		If UsrRetName(MV_PAR12) <> Alltrim(cUserI)
		   DbSelectArea("OP")
		   dbSkip()
		   Loop
		EndIf
	EndIf
	
	
	//TARASCONI EM 17.01.2014 ADICAO FILTRO POR UGB
	//If !Empty(MV_PAR09)
		If SB1->B1_UGB < MV_PAR10 .or. SB1->B1_UGB > MV_PAR11
		   DbSelectArea("OP")
		   dbSkip()
		   Loop
		EndIf
	//EndIf
		
	SC2->( DbGoTo( OP->R_E_C_N_O_ )) 
	nQuant := aSC2Sld()

	If SC2->(FieldPos("C2_AROPIMP")) > 0 
	
		// Atualiza a quantidade de vezes que imprimiu a ordem de produção
		SC2->(RecLock("SC2",.f.))
		SC2->C2_AROPIMP := SC2->C2_AROPIMP + 1 
		SC2->(MsUnLock())
	ElseIf lAvisaUsu == .t.
	
		MsgAlert("O campo C2_AROPIMP - Descrição: Número de vezes que imprimiu a OP - tipo numerico - tamanho 3,0, deverá ser criado na tabela SC2-Ordem de Produção. Solicite ao Administrador do sistema para criá-lo.","Atenção!") 	
		lAvisaUsu := .F.
	EndIf
		
	cMenVal := SubStr(Alltrim(FWGetMnuFile()),9)
	//No parametro SX6 ES_VALMNU estoa os menus que podem imprimir mais de uma vez a OP.
	If !cMenVal $ Upper(GetMv('ES_VALMNU')) 
		If SC2->C2_AROPIMP > 1
			MsgAlert("OP já foi impressa uma vez. Verifique com setor de PCP","Atenção!") 	
		   DbSelectArea("OP")
		   Return
	   		//dbSkip()
	   		//Loop
	   	EndIf
	Endif



	cTitulo := "ORDEM DE PRODUÇÃO NRO: " + SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona o primeiro elemento da estrutura , ou seja , o Pai  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AddAr820(nQuant)
	MontStruc(OP->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD),nQuant)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime cabecalho                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinha := 280
	nPagina := 1
	
	//If (nPagina % 2)	== 0 // PAR
//		nAjuste			:= 70
//	Else 
		nAjuste			:= 0
//	EndIf
	
	cabecOp(nPagina)
	
	For I := 2 TO Len(aArray)
		
		oPrint:say (nLinha  + nAjuste ,0005 + nColuna ,aArray[I][1],	oFont10	) // codigo do produto

		nLinhaAnt := nLinha 
		nLinhaAtu := nLinha
		
		For nBegin := 1 To Len(Alltrim(aArray[I][2])) Step 31

			oPrint:say (nLinha  + nAjuste ,0500 + nColuna ,Substr(aArray[I][2],nBegin,31), oFont10	) // descricao
			nLinha += 50
			nLinhaAtu := nLinha
			li++
		Next nBegin
		Li--

		nLinha := nLinhaAnt

		oPrint:say (nLinha + nAjuste ,1210  + nColuna ,Transform(aArray[I][5], "@E 99999,999.99" ),	oFont10	) // QUANTIDADE
		oPrint:say (nLinha + nAjuste ,1500  + nColuna ,aArray[I][4], oFont10	) // UNIDADE DE MEDIDA
		oPrint:say (nLinha + nAjuste ,1560  + nColuna ,aArray[I][6], oFont10	) // ALMOXARIFADO
		oPrint:say (nLinha + nAjuste ,1610  + nColuna , Substr(aArray[I][7],1,12), oFont10	) // LOCALIZACAO
		oPrint:say (nLinha + nAjuste ,1950  + nColuna , AllTrim(aArray[I][3]), oFont10	) // Tipo
		
		 // Assis 46919 - 13/02/20
		 xreg:=SB1->(recno())
		SB1->(dbSeek(xFilial("SB1")+aArray[I][1]))
		// fim 46919 
		oPrint:say (nLinha + nAjuste ,1880  + nColuna , SB1->(B1_LOCPAD) /*aArray[I][8]*/, oFont10	) // SEQUENCIA
        SB1->(DbGoto(xreg))
		nLinha := nLinhaAtu
		Li++
		
		oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200+ nColuna ) //Linha Horizontal
		nLinha += 50
		Li++

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao couber, salta para proxima folha              ADMIN   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF li > 64

			Li := 0
			nPagina ++
            //If (nPagina % 2)	== 0 // PAR
            	 //nAjuste			:= 70
            //Else 
            	nAjuste			:= 0
            //EndIf
			oPrint:EndPage()
			nLinha := 280
			CabecOp(nPagina)		// imprime cabecalho da OP
		EndIF
	Next I
	SB1->(dbSeek(xFilial("SB1")+OP->C2_PRODUTO))
	
	If lRoteiro
	
		RotOper()	// IMPRIME ROTEIRO DAS OPERACOES
	Endif

	Li := 0					// linha inicial - ejeta automatico

	oPrint:EndPage()


      // Imprime a imagem do produto
      // Assis 14/12/19
      // Testa se exite PDF para converter em PNG
      lArqPdf:= .F.
      lArqJpg:= .F.
      cArqPdf:= cDiretPDFImg + AllTrim(aArray[1][1]) + ".pdf"
      cArqJpg:= cDiretGrvImg + AllTrim(aArray[1][1]) + ".png"
      xMsgNE:=""

				/* ############################################################### */
				/* ######## FAZER CHECAGEM DO DAS DATAS ENTRE PDF  E PNG ######### */ 
				/* ############################################################### */
				aRetPDF := u_lfIFile(cArqPdf)  /// função retorno o os arquivos PDF com data e hora +".png"
				if len(aRetPDF)>0   // Proteção caso não tenha o Desenho em PDF
					aPDFs := DIRECTORY(cDiretPDFImg + AllTrim(aArray[1][1]) + ".PDF")
					aRetPNG := DIRECTORY(cDiretGrvImg + left(aPDFs[1][1],(rat(".",aPDFs[1][1])-1)) + "*.png")
					if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
						For kk:=1 to  len(aRetPNG)
// 			            	tTextPNG+=aRetPNG[kk][1]+" "+
							if !(alltrim(aRetPNG[kk][1])=alltrim(aRetPDF[1])) // Caso Seja Diferente irá deletear o arquivo PNG
							// DELETAR O PNG
							//	conout('#LEEF# TENTANDO EXCLUIR o desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )
							If FERASE(alltrim(cDiretGrvImg + aRetPNG[kk][1])) == -1
								// MsgStop('Falha na  exclusão do desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1]) + chr(13)+chr(10) + " Feche e prosiga " )
								conout('#LEEF# Falha na  exclusão do desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )
							else
							    conout('#LEEF# EXCLUIDO !!! o desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )				
							Endif
							endif
						Next
					endif
					cArqJpg:= cDiretGrvImg +  aRetPDF[1]
				else
				    xMsgNE:="Não Encontrado Desenho em PDF "	
				    conout('#LEEF#NAO ACHO OS PDF - PEGANDO A IMAGEM DA PASTA ' + cDiretGrvImg + AllTrim(aArray[1][1]) + '*.png' )				
					//  Novo 28/08/2020 
					//  irá testar a pasta dos PNG, caso não consiga compara com os PDF
					aRetPNG := DIRECTORY(cDiretGrvImg + AllTrim(aArray[1][1]) + "*.png")
					if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
					    cArqJpg:= cDiretGrvImg + alltrim(aRetPNG[1][1])
				    conout('#LEEF# cArqJpg = ' + cArqJpg )				
                    endif 
				endif 
				/* ################# FIM DA CHECAGEM ENTRE PDF E PNG ############# */
				if !(File(cArqJpg))
				    if file(subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG")
    		      		cArqJpg:= subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG"
         			endif
                endif 				
				if !(File(cArqJpg)) 
					if File(cArqPdf) .and. len(aRetPDF)>0
					    cNArqJpg := lfcWorkDir +  aRetPDF[1]
						lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,0,"")
     					conout('#LEEF# Aguardando o PNG Primeira Vez com')
     				    aRetPNG := DIRECTORY(cNArqJpg)
	 					if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
	     					conout('#LEEF# retorno apos criação do PNG com tamanho ' + str(aRetPNG[1,2]) )
						endif	 
						aTamJpg:= U_LFTImg(cNArqJpg)  // U_LFTImg(cArqJpg)
						nGrausRot:=0
						lRotaciona:=.F.
						if aTamJpg[2]>aTamJpg[1]
						   lRotaciona:=.T.
						   nGrausRot:=270
						endif
						nAltPDF:=aTamJpg[1]
						nLarPDF:=aTamJpg[2]
						xAltPdf:=iif(lRotaciona,"nLarPdf","nAltPdf")
						xLarPdf:=iif(lRotaciona,"nAltPdf","nLarPdf")
						cDimens:= alltrim(str(&xLarpdf))+"x"+alltrim(str(&xALtpdf))
     					conout('#LEEF# Crio o PNG Primeira Vez  com: cDimens = '+cDimens)
						nLimiLar := 2100
						if &xLarpdf>nLimiLar
						   nProp:=(nLimiLar/&xLarPdf)
						   nAltPdf:=int(&xAltPdf*nProp)
						   nLarPDF:=nLimiLar
						   cDimens:= alltrim(str(nLarPDF))+"x"+alltrim(str(nAltPDF))
						endif
						nLimiAlt:=2700
						if nAltPdf > nLimiAlt
						   nProp:=(nLimiAlt/nAltPdf)
						   nLarPdf:=int(nLarPdf*nProp)
						   nAltPDF:=nLimiAlt
						   cDimens:= alltrim(str(nLarPDF))+"x"+alltrim(str(nAltPDF))
						endif
     					// conout('#LEEF# Crio o PNG Segunda VEZ com: cDimens = '+cDimens)
     					cNArqJpg := lfcWorkDir +  aRetPDF[1]
     					lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,nGrausRot,""/*cDimens*/)
	                    CpyT2S(cNArqJpg , left(alltrim(cDiretGrvImg),Len(Alltrim(cDiretGrvImg))-1) )
	                    cArqJpg := cNArqJpg 	// Retirar . tem que tratar o "-0"			
	                endif
				else
				  	nAltPDF:=2700
				  	nLarPDF:=1908
				  	lRetLF:= .T.
				Endif
	// Imprime a imagem do produto
	If File (cArqJpg)

		nPagina ++
		
//		If (nPagina % 2)	== 0 // PAR
//			 nAjuste			:= 70
//		Else 
			nAjuste	:= 0
//		EndIf
		
		oPrint:StartPage() // Inicia uma nova pagina
		
		oPrint:say (0005  + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
		oPrint:say (0005  + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
		oPrint:say (0055  + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
		oPrint:say (0105  + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
		oPrint:say (0105  + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
		oPrint:say (0155  + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
		
		If lMv_Logod
		
			oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
		Else
		
			oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
		EndIf
		
		oPrint:say (0180 + nAjuste ,0005 + nColuna,cCabec1, oFont10 )
		oPrint:line(0230 + nAjuste ,0002 + nColuna,0230 + nAjuste ,2200+ nColuna ) //Linha Horizontal
	
		nLinha := 310
		
        if lRetLF
            xConlCent:=int(((2280-nLarPDF)/2))
            oPrint:SayBitmap(nLinha,xConlCent, cArqJpg ,nLarPDF,nAltPDF) //Linha, Coluna, Largura, Altura
        else
		   oPrint:SayBitmap(nLinha + nAjuste ,0010 + nColuna , cDiretImag + AllTrim(aArray[1][1]) + ".jpg" ,2200,3000) //Linha, Coluna, Largura, Altura
	    endif
		oPrint:EndPage()
	EndIf


    //tarasconi em 22.03.2014 - tratamento para impressao desenho de itens fantasmas primeiro nivel estrutura pai
	If MV_PAR09 == 1

		cQuery := " SELECT B1_COD " + CRLF 
		cQuery += " FROM " + RetSqlName("SG1") + " SG1, " + RetSqlName("SB1") + " SB1 "      + CRLF
		cQuery += " WHERE G1_FILIAL = '" + xFilial("SG1") + "' " + CRLF
		cQuery += "   AND G1_COD = '" + AllTrim(OP->C2_PRODUTO) + "'" + CRLF
		cQuery += "   AND B1_FILIAL = '" + xFilial("SB1") + "' " + CRLF
		cQuery += "   AND G1_COMP = B1_COD " + CRLF
		cQuery += "   AND B1_FANTASM = 'S' " + CRLF
		cQuery += "  AND SG1.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "  AND SB1.D_E_L_E_T_ = ' ' " + CRLF
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMP", .F., .T.) 
	
		While !EOF()
		
//			If File (cDiretImag + Alltrim(TMP->B1_COD) + ".jpg")
			If File (cDiretGrvImg + Alltrim(TMP->B1_COD) + ".png")
	
				nPagina ++
//				If (nPagina % 2)	== 0 // PAR
//					 nAjuste			:= 70
//				Else 
					nAjuste	:= 0
//				EndIf
				oPrint:StartPage() // Inicia uma nova pagina
				
				oPrint:say (0005  + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
				oPrint:say (0005  + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
				oPrint:say (0055  + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
				oPrint:say (0105  + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
				oPrint:say (0105  + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
				oPrint:say (0155  + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
				
				If lMv_Logod
				
					oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
				Else
				
					oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
				EndIf
				
				oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
				oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230 + nAjuste ,2200+ nColuna ) //Linha Horizontal
			
				nLinha := 280
				//oPrint:SayBitmap(nLinha + nAjuste ,0010 + nAjuste , "dirdoc\co" + AllTrim(cEmpAnt) + "\shared\" + AllTrim(aArray[1][1]) + ".jpg" ,2200,3000) //Linha, Coluna, Largura, Altura
				  oPrint:SayBitmap(nLinha + nAjuste ,0010 + nAjuste , cDiretGrvImg + Alltrim(TMP->B1_COD) + ".png" ,2200,3000) //Linha, Coluna, Largura, Altura
				//oPrint:SayBitmap(nLinha + nAjuste ,0010 + nAjuste , "S:\0-Desenhos Projetos JPG\" + AllTrim(aArray[1][1]) + ".jpg" ,2200,3000) //Linha, Coluna, Largura, Altura
			
				oPrint:EndPage()
			
			EndIf
	
		TMP->(dbSkip())
		End
			
	    TMP->(dbCloseArea())
	
    EndIf
    

	If (nResto := ( nPagina % 2 )) <> 0 // impar

		 // Imprime uma pagina quando for pagina impar
		oPrint:StartPage()
		oPrint:EndPage()
	EndIf




	aArray:={}

	DbSelectArea("OP")
	DbSkip()
EndDo
DbSelectArea("OP")
DbCloseArea()

oPrint:Preview() // Visualiza impressao grafica antes de imprimir
MS_FLUSH()

RestArea(aArea)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função   ³ MontStruc³ Autor ³ Ary Medeiros          ³ Data ³ 19/10/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³ Monta um array com a estrutura do produto                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ MontStruc(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade base a ser explodida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MontStruc(cOp)

Local aArea := GetArea()

dbSelectArea("SD4")
dbSetOrder(2)
dbSeek(xFilial()+cOp)

While !Eof() .And. D4_FILIAL+D4_OP == xFilial()+cOp

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no produto desejado                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	If dbSeek(xFilial()+SD4->D4_COD)
		If SD4->D4_QUANT > 0 .Or. (lItemNeg .And. SD4->D4_QUANT < 0)
			
			AddAr820(SD4->D4_QUANT)
	
/*  #45382# Incluido por Assis para poder sair na impressão da OP 
    os itens sem controle de estoque(cc 122008)  09/12/2019:0900
*/	
		else
            if alltrim(SB1->B1_CC)="122008"
			   AddAr820(SD4->D4_QTDEORI)
			   
			endif
/*  #45382# FIM */	

		EndIf
	Endif
	dbSelectArea("SD4")
	dbSkip()
Enddo

dbSetOrder(1)

RestArea ( aArea )

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função   ³ AddAr820 ³ Autor ³ Paulo Boschetti       ³ Data ³ 07/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³ Adiciona um elemento ao Array                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ AddAr820(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade da estrutura                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AddAr820(nQuantItem)

Local cDesc    := Iif (!Empty(SB1->B1_DESCHIA), AllTrim(SB1->B1_DESCHIA), SB1->B1_DESC)
Local cLocal   := ""
Local cKey     := ""
Local cRoteiro := ""  
Local lVer116  := (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() >= "R6" .Or. VAL(GetVersao(.F.))  > 11)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se imprime ROTEIRO da OP ou PADRAO do produto    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SC2->C2_ROTEIRO)

	cRoteiro := SC2->C2_ROTEIRO
Else

	If !Empty(SB1->B1_OPERPAD)

		cRoteiro := SB1->B1_OPERPAD
	Else

		dbSelectArea("SG2")
		If dbSeek(xFilial() + SC2->C2_PRODUTO + "01")

			cRoteiro := "01"
		EndIf
	EndIf
EndIf
 
If lVer116

	dbSelectArea("NNR")
	dbSeek(xFilial()+SD4->D4_LOCAL)
Else

	dbSelectArea("SB2")
	dbSeek(xFilial()+SB1->B1_COD+SD4->D4_LOCAL) 
EndIf

dbSelectArea("SD4")
cKey   := SD4->D4_COD+SD4->D4_LOCAL+SD4->D4_OP+SD4->D4_TRT+SD4->D4_LOTECTL+SD4->D4_NUMLOTE
cLocal := SB2->B2_LOCALIZ

DbSelectArea("SDC")
DbSetOrder(2)
DbSeek(xFilial("SDC")+cKey)
If !Eof() .And. SDC->(DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE) == cKey
	
	cLocal:=DC_LOCALIZ
EndIf

dbSelectArea("SD4")

If lVer116

	AADD(aArray, {SB1->B1_COD,cDesc,SB1->B1_TIPO,SB1->B1_UM,nQuantItem,SD4->D4_LOCAL,NNR->NNR_DESCRI,SD4->D4_TRT,cRoteiro,"","" } )
Else

	AADD(aArray, {SB1->B1_COD,cDesc,SB1->B1_TIPO,SB1->B1_UM,nQuantItem,SD4->D4_LOCAL,cLocal,SD4->D4_TRT,cRoteiro,"","" } )
	//                 1        2            
EndIf

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função   ³ CabecOp  ³ Autor ³ Paulo Boschetti       ³ Data ³ 07/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³ Monta o cabecalho da Ordem de Producao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ CabecOp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function CabecOp(nPagOp)

Local cCabec2 := "C  O  M  P  O  N  E  N  T  E  S"
Local nBegin := 0
Local cCode

oPrint:StartPage() // Inicia uma nova pagina

oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagOp,6),40),	oFont10	)
oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo, oFont10n	)
oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)

If lMv_Logod
	oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
Else
	oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
EndIf

oPrint:say (0180  + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
oPrint:line(0230  + nAjuste ,0002  + nColuna ,0230 + nAjuste ,2200+ nColuna ) //Linha Horizontal

li := 5

If lImpCodBar == .t.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime o codigo de barras do numero da OP              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCode := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)
	MSBAR3("CODE128",2,0.5,Trim(cCode),@oPrint,Nil,Nil,Nil,Nil ,1.3 ,Nil,Nil,Nil,.F.)
	nLinha += 150
	Li += 5
EndIf

b1ugb:=posicione("SB1",1,xfilial("SB1")+aArray[1][1], "B1_UGB")                // Machado 22/10/21
oPrint:say (nLinha  + nAjuste ,0005  + nColuna ,"Produto: " + aArray[1][1],	oFont10	)
oPrint:say (nLinha  + nAjuste ,0850  + nColuna ,"UGB: " + b1ugb,	oFont10	)  // Machado 22/10/21

// oPrint:say (nLinha  + nAjuste ,0005  + nAjuste ,"Produto: " + aArray[1][1],	oFont10	)
nLinha += 50
li++
oPrint:say (nLinha  + nAjuste ,0005  + nColuna ,"Descrição: ",	oFont10	)


	/* comentado por Luciano Corrêa em 21/12/12...
	lFirst:= .T. 
	cEstr := ""
    SG1->(DbSetOrder(1))
	SG1->(DbSeek(xFilial("SG1")+aItens[nx,02],.T.))
	While SG1->(!Eof()) .And. SG1->(G1_FILIAL+G1_COD)=xFilial("SG1")+aItens[nx,02]
		If lFirst
			Aadd(aComp,Alltrim(aItens[nx,03]))
			Aadd(aComp,"Configurado:")
			lFirst:=.F.
		Endif
		cEstr += Posicione("SB1",1,xFilial("SB1")+SG1->G1_COMP,"Alltrim(B1_DESC)")+"/ " 
		If Len(cEstr) > 180
			Aadd(aComp,cEstr)
			cEstr := ""
		Endif
		SG1->(DbSkip())
	End        
	If Len(cEstr)>1
		Aadd(aComp,cEstr)
	Endif
	*/
	
	/*    Comentado por assis.
	SB1->(dbSeek(xFilial("SB1")+aArray[1][1]))
    xDesc:=alltrim(SB1->B1_DESC)+"/"
	For _nX := 2 To Len(aArray) 
		xDesc += alltrim(aArray[_nX][2])+"/" 
	Next _nX
	if !(xDesc == aArray[1][2]) 
	    //   SB1->B1_DESCHIA    pode-se gravar a nova descrição aqui (Assis - Leef em 19/09/2019)
	    if len(alltrim(aArray[1][2]))=0
			aArray[1][2]:=xDesc
		endif
	endif
	*/ 
	For nBegin := 1 To Len(Alltrim(aArray[1][2])) Step 80
		oPrint:say (nLinha  + nAjuste ,0400  + nColuna , Substr(aArray[1][2],nBegin,080),	oFont10	)
		nLinha += 50
		li++
	Next nBegin

SC6->( DbSetOrder(1) )// C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
SC6->( DbSeek(xFilial("SC6") + SC2->C2_PEDIDO + SC2->C2_ITEM + SC2->C2_PRODUTO ))

oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Emissao: " + DTOC(SC2->C2_EMISSAO),	oFont10	)
oPrint:say (nLinha + nAjuste ,0500  + nColuna ,"PEDIDO: " + SC2->C2_PEDIDO,	oFont10	)
oPrint:say (nLinha + nAjuste ,0850  + nColuna ,"COR: " + SC6->C6_COR,	oFont10	)
nLinha += 50
Li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime nome do cliente quando OP for gerada            ³
//³ por pedidos de venda                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SC2->C2_DESTINA == "P"

	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek(xFilial()+SC2->C2_PEDIDO,.F.)
		
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial()+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

		oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Cliente: " + SC5->C5_CLIENTE+"-"+SC5->C5_LOJACLI+" "+Trim(SA1->A1_NOME),	oFont10	)
		nLinha += 50
		Li++
		dbSelectArea("SG1")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime a quantidade original quando a quantidade da    ³
//³ Op for diferente da quantidade ja entregue              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SC2->C2_QUJE + SC2->C2_PERDA > 0

	oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Qtde Prod.:",	oFont10	)
	oPrint:say (nLinha + nAjuste ,0300  + nColuna ,Transform(aSC2Sld("SC2"), "@E 999,999,999.99"),	oFont10	)
	oPrint:say (nLinha + nAjuste ,0650  + nColuna ,"Qtde Orig.:",	oFont10	)
	oPrint:say (nLinha + nAjuste ,0900  + nColuna ,Transform(SC2->C2_QUANT, "@E 999,999,999.99" ),	oFont10	)
Else

	oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Quantidade :",	oFont10	)
	oPrint:say (nLinha + nAjuste ,0300  + nColuna ,Transform(SC2->C2_QUANT - SC2->C2_QUJE, "@E 999,999,999.99" ),	oFont10	)
Endif

oPrint:say (nLinha + nAjuste ,1400  + nColuna ,"INICIO             F I M",	oFont10	)
nLinha += 50
Li++

oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Unid. Medida : " + aArray[1][4],	oFont10	)
oPrint:say (nLinha + nAjuste ,1150  + nColuna ,"Prev. : " + DTOC(SC2->C2_DATPRI),	oFont10	)
oPrint:say (nLinha + nAjuste ,1600  + nColuna ,"Prev. : " + DTOC(SC2->C2_DATPRF),	oFont10	)
nLinha += 50
Li++

nColuna//oPrint:say (nLinha + nAjuste ,1150 ,"Ajuste: " + DTOC(SC2->C2_DATAJI),	oFont10	)
//oPrint:say (nLinha + nAjuste ,1600 ,"Ajuste: " + DTOC(SC2->C2_DATAJF),	oFont10	)
nLinha += 50
Li++

If SC2->C2_STATUS == "S"
	
	oPrint:say (nLinha  + nAjuste ,0005  + nColuna ,"Status: OP Sacramentada",	oFont10	)
ElseIf SC2->C2_STATUS == "U"

	oPrint:say (nLinha  + nAjuste ,0005  + nColuna ,"Status: OP Suspensa",	oFont10	)
ElseIf SC2->C2_STATUS $ " N"

	oPrint:say (nLinha  + nAjuste ,0005  + nColuna ,"Status: OP Normal",	oFont10	)
EndIf

//oPrint:say (nLinha + nAjuste ,1150  + nAjuste ,"Real  :   /  / ",	oFont10	)
//oPrint:say (nLinha + nAjuste ,1600  + nAjuste ,"Real  :   /  / ",	oFont10	)
nLinha += 50
Li++

If !(Empty(SC2->C2_OBS))

	oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Observacao: ",	oFont10	)
	For nBegin := 1 To Len(Alltrim(SC2->C2_OBS)) Step 65

		oPrint:say (nLinha + nAjuste ,0400  + nColuna ,Substr(SC2->C2_OBS,nBegin,65),	oFont10	)
		nLinha += 50
		li++
	Next nBegin
EndIf

oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
nLinha += 50
Li++

oPrint:say (nLinha + nAjuste ,0500  + nColuna ,cCabec2,	oFont10	)
nLinha += 50
Li++

oPrint:say (nLinha + nAjuste ,0002  + nColuna ,"CODIGO",	oFont10	)
oPrint:say (nLinha + nAjuste ,0500  + nColuna ,"DESCRIÇÃO",	oFont10	)
oPrint:say (nLinha + nAjuste ,1270  + nColuna ,"QUANTIDADE",	oFont10	)
oPrint:say (nLinha + nAjuste ,1500  + nColuna ,"UM",	oFont10	)
oPrint:say (nLinha + nAjuste ,1560  + nColuna ,"AL",	oFont10	)
oPrint:say (nLinha + nAjuste ,1610  + nColuna ,"LOCALIZAÇÃO",	oFont10	)
oPrint:say (nLinha + nAjuste ,1880  + nColuna ,"ARM",	oFont10	)
oPrint:say (nLinha + nAjuste ,1950  + nColuna ,"TP",	oFont10	)
nLinha += 50
Li++

oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
//nLinha += 50 tarasconi em 21.08.2014 retirado a pedido do william
//Li++

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ RotOper  ³ Autor ³ Paulo Boschetti       ³ Data ³ 18/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Imprime Roteiro de Operacoes                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ RotOper()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function RotOper()

Local cSeekWhile := "SG2->(G2_FILIAL+G2_PRODUTO+G2_CODIGO)"
Local k :=0
Local lSH8			:= .F.
Private nQtdRot := 0

dbSelectArea("SG2")
If a630SeekSG2(1,aArray[1][1],xFilial("SG2")+aArray[1][1]+aArray[1][9],@cSeekWhile) 
	
	cRotOper()
	
	While !Eof() .And. Eval(&cSeekWhile)
		
		dbSelectArea("SH4")
		dbSeek(xFilial()+SG2->G2_FERRAM)
		
		dbSelectArea("SH8")
		dbSetOrder(1)
		dbSeek(xFilial()+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)+SG2->G2_OPERAC)
		lSH8 := IIf(Found(),.T.,.F.)
		
		If lSH8

			While !Eof() .And. SH8->H8_FILIAL+SH8->H8_OP+SH8->H8_OPER == xFilial()+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)+SG2->G2_OPERAC

				nQtdRot++
				ImpRot(lSH8)
				dbSelectArea("SH8")
				dbSkip()
			End
		Else
			nQtdRot++
			ImpRot(lSH8)
		Endif
		
		dbSelectArea("SG2")
		dbSkip()
	EndDo
Endif


//tarasconi em 05.06.2014 - impressao bloco
If SubStr(cFilAnt,1,2) == '03' //Somente AGS
	If nQtdRot > 0
		nLinha += 50
		Li++
		Li++
		Li++
		oPrint:line(nLinha-50 + nAjuste ,0080 + nColuna,nLinha-50  + nAjuste ,1600 + nColuna ) //Linha Horizontal
		oPrint:line(nLinha-50 + nAjuste ,0080 + nColuna,nLinha+100 + nAjuste  ,0080 + nColuna ) //Linha Vertical
		oPrint:line(nLinha-50 + nAjuste ,0320 + nColuna,nLinha+100 + nAjuste  ,0320 + nColuna ) //Linha Vertical
		oPrint:line(nLinha-50 + nAjuste ,0680 + nColuna,nLinha+100 + nAjuste  ,0680 + nColuna ) //Linha Vertical
		oPrint:line(nLinha-50 + nAjuste ,1020 + nColuna,nLinha+100 + nAjuste  ,1020 + nColuna ) //Linha Vertical
		oPrint:line(nLinha-50 + nAjuste ,1600 + nColuna,nLinha+100 + nAjuste  ,1600 + nColuna ) //Linha Vertical
		Li++
	    oPrint:say (nLinha + nAjuste ,0105  + nColuna , " OPERACAO   QUANTIDADE       QUANTIDADE             OPERADOR   " , oFont10	)
		nLinha += 50
		Li++
	    oPrint:say (nLinha + nAjuste ,0105  + nColuna , "            PRODUZIDA        REJEITADA                         " , oFont10	)
		Li++    
		   IF li > 58
		
				oPrint:line(nLinha+60 + nAjuste ,0080 + nColuna,nLinha+60 ,1600+nColuna) //Linha Horizontal
	
				Li := 0
		
				oPrint:EndPage()
		
				oPrint:StartPage() // Inicia uma nova pagina
				nPagina ++
//				If (nPagina % 2)	== 0 // PAR
//					nAjuste			:= 70
//				Else 
					nAjuste			:= 0
//				EndIf
				oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
				oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
				oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
				oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
				oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
				oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
				
				If lMv_Logod
				
					oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
				Else
				
					oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
				EndIf
				
				oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
				oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230  + nAjuste ,2200 + nColuna ) //Linha Horizontal
				nLinha := 280
				//cRotOper()
			EndIF
	
	
	    For k:= 1 to nQtdRot
		    nLinha += 60
			Li++
			oPrint:line(nLinha + nAjuste ,0080 + nColuna,nLinha  + nAjuste ,1600 + nColuna ) //Linha Horizontal
	
			oPrint:line(nLinha + nAjuste ,0080 + nColuna,nLinha+50 + nAjuste ,0080 + nColuna ) //Linha Vertical
			oPrint:line(nLinha + nAjuste ,0320 + nColuna,nLinha+50 + nAjuste ,0320 + nColuna ) ///Linha Vertical
			oPrint:line(nLinha + nAjuste ,0680 + nColuna,nLinha+50 + nAjuste ,0680 + nColuna ) ///Linha Vertical
			oPrint:line(nLinha + nAjuste ,1020 + nColuna,nLinha+50 + nAjuste ,1020 + nColuna ) //Linha Vertical
			oPrint:line(nLinha + nAjuste ,1600 + nColuna,nLinha+50 + nAjuste ,1600 + nColuna ) //Linha Vertical
	
		   IF li > 58
		
				oPrint:line(nLinha+60 + nAjuste ,0080 + nColuna,nLinha+60  + nAjuste ,1600 + nColuna ) //Linha Horizontal
	
				Li := 0
		
				oPrint:EndPage()
		
				oPrint:StartPage() // Inicia uma nova pagina
				nPagina ++
//				If (nPagina % 2)	== 0 // PAR
//					 nAjuste			:= 70
//				Else 
					nAjuste			:= 0
//				EndIf
				oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
				oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
				oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
				oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
				oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
				oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
				
				If lMv_Logod
				
					oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
				Else
				
					oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
				EndIf
				
				oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
				oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230  + nAjuste ,2200 + nColuna ) //Linha Horizontal
				nLinha := 280
				//cRotOper()
			EndIF
			
		Next k
	
		nLinha += 50
		Li++
		oPrint:line(nLinha + nAjuste ,0080 + nColuna,nLinha + nAjuste ,1600 + nColuna ) //Linha Horizontal
	
	   IF li > 58
	
			Li := 0
	
			oPrint:EndPage()
	
			oPrint:StartPage() // Inicia uma nova pagina
			nPagina ++
//			If (nPagina % 2)	== 0 // PAR
//				 nAjuste			:= 70
//			Else 
				nAjuste			:= 0
//			EndIf
			oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
			oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
			oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
			oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
			oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
			oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
			
			If lMv_Logod
			
				oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
			Else
			
				oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
			EndIf
			
			oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
			oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230 + nAjuste ,2200 + nColuna ) //Linha Horizontal
			nLinha := 280
			cRotOper()
		EndIF
	EndIf
EndIf
	


Return Li

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ ImpRot   ³ Autor ³ Marcos Bregantim      ³ Data ³ 10/07/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Imprime Roteiro de Operacoes                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ ImpRot()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ImpRot(lSH8)

Local nBegin

dbSelectArea("SH1")
dbSeek(xFilial()+IIf(lSH8,SH8->H8_RECURSO,SG2->G2_RECURSO))

Verilim()

oPrint:say (nLinha + nAjuste ,0005  + nColuna , IIF(lSH8,SH8->H8_RECURSO,SG2->G2_RECURSO)+" "+SUBS(SH1->H1_DESCRI,1,25), oFont10	)
//oPrint:say (nLinha + nAjuste ,0300  + nAjuste , SG2->G2_FERRAM+" "+SUBS(SH4->H4_DESCRI,1,20), oFont10	)
nLinha += 50
li++
oPrint:say (nLinha + nAjuste ,0005  + nColuna , SG2->G2_FERRAM+" "+SH4->H4_DESCRI, oFont10	)
//oPrint:say (nLinha + nAjuste ,0600  + nAjuste , SG2->G2_OPERAC, oFont10	)
oPrint:say (nLinha + nAjuste ,0800  + nColuna , SG2->G2_OPERAC, oFont10	)

//MSBAR3("CODE128",15,12,Trim(SG2->G2_OPERAC),@oPrint,Nil,Nil,Nil,Nil ,0.5 ,Nil,Nil,Nil,.F.)
//MSBAR3("CODE128",nLinha/118.06,12,Trim(SG2->G2_OPERAC),@oPrint,Nil,Nil,Nil,Nil ,0.5 ,Nil,Nil,Nil,.F.)  //operacao
MSBAR3("CODE128",nLinha/120.06,12,Trim(SG2->G2_OPERAC),@oPrint,Nil,Nil,Nil,Nil ,0.5 ,Nil,Nil,Nil,.F.)  //operacao
//MSBAR3("CODE128",nLinha/118.06,16,IIF(lSH8,SH8->H8_RECURSO,SG2->G2_RECURSO),@oPrint,Nil,Nil,Nil,Nil ,0.5 ,Nil,Nil,Nil,.F.)  //operacao

//oPrint:say (nLinha + nAjuste ,0005  + nAjuste , IIF(lSH8,SH8->H8_RECURSO,SG2->G2_RECURSO)+" "+SUBS(SH1->H1_DESCRI,1,25) + " " + SG2->G2_FERRAM+" "+SUBS(SH4->H4_DESCRI,1,20) + " " + SG2->G2_OPERAC , oFont10	)

//nLinha += 50 TARASCONI EM 21.08.2014  - TIRADA ESTA LINHA, SOLICITADO POR WILLIAM
//li++
For nBegin := 1 To Len(Alltrim(SG2->G2_DESCRI)) Step 100 //30

	nLinha += 50
	li++
//	oPrint:say (nLinha + nAjuste ,0800  + nAjuste , Substr(SG2->G2_DESCRI,nBegin,16), oFont10	)
	oPrint:say (nLinha + nAjuste ,0200  + nColuna , Substr(SG2->G2_DESCRI,nBegin,100), oFont10	)

   IF li > 58

		Li := 0

		oPrint:EndPage()

		oPrint:StartPage() // Inicia uma nova pagina
		nPagina ++
//		If (nPagina % 2)	== 0 // PAR
//			 nAjuste			:= 70
//		Else 
			nAjuste			:= 0
//		EndIf
		oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
		oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
		oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
		oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
		oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
		oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
		
		If lMv_Logod
		
			oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
		Else
		
			oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
		EndIf
		
		oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
		oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230 + nAjuste ,2200 + nColuna ) //Linha Horizontal
		nLinha := 280
		cRotOper()
	EndIF
Next nBegin

nLinha += 50
Li++

//oPrint:say (nLinha + nAjuste ,01100  + nAjuste , "Tempo Setup.: "+ SG2->G2_TMPSET +"     Tempo Padrão.: " + SG2->G2_TEMPCRO, oFont10n	)
//nLinha += 50
//Li++  
//
oPrint:say (nLinha + nAjuste ,01100  + nColuna , "Tempo Setup.: "+ SG2->G2_TMPSET +"     Tempo Padrão.: " + StrZero((Int(SG2->G2_TEMPAD * SC2->C2_QUANT / SG2->G2_LOTEPAD * 60)),3) + ':' + StrZero((SG2->G2_TEMPAD * SC2->C2_QUANT / SG2->G2_LOTEPAD * 60 - int(SG2->G2_TEMPAD * SC2->C2_QUANT / SG2->G2_LOTEPAD * 60)) *100,2), oFont10n	)

//nLinha += 50 TARASCONI EM 21.08.2014  - TIRADA ESTA LINHA, SOLICITADO POR WILLIAM
//Li++

//oPrint:say (nLinha + nAjuste ,0005  + nAjuste , "INICIO  ALOC.: "+IIF(lSH8,DTOC(SH8->H8_DTINI),Space(8))+" "+IIF(lSH8,SH8->H8_HRINI,Space(5))+" "+" INICIO  REAL :"+" ____/ ____/____ ___:___", oFont10	)
//oPrint:say (nLinha + nAjuste ,0005  + nAjuste , "INICIO  ALOC.: "+IIF(lSH8,DTOC(SH8->H8_DTINI),Space(8))+" "+IIF(lSH8,SH8->H8_HRINI,Space(5)), oFont10	)
If SubStr(cFilAnt,1,2) == '03' //Somente AGS
	nLinha += 50
	Li++
EndIf

//oPrint:say (nLinha + nAjuste ,0005  + nAjuste , "TERMINO ALOC.: "+IIF(lSH8,DTOC(SH8->H8_DTFIM),Space(8))+" "+IIF(lSH8,SH8->H8_HRFIM,Space(5))+" "+" TERMINO REAL :"+" ____/ ____/____ ___:___", oFont10	)
//oPrint:say (nLinha + nAjuste ,0005  + nAjuste , "TERMINO ALOC.: "+IIF(lSH8,DTOC(SH8->H8_DTFIM),Space(8))+" "+IIF(lSH8,SH8->H8_HRFIM,Space(5)), oFont10	)
If SubStr(cFilAnt,1,2) == '03'  //Somente AGS
	nLinha += 50
	Li++
EndIf

oPrint:say (nLinha + nAjuste ,0005  + nColuna , "Quantidade :", oFont10	)
oPrint:say (nLinha + nAjuste ,0200  + nColuna , IIF(lSH8,Transform(SH8->H8_QUANT, "@E 999,999,999.99" ) ,  Transform(aSC2Sld("SC2"), "@E 999,999,999.99" )), oFont10	)
//oPrint:say (nLinha + nAjuste ,0600  + nAjuste , "Quantidade Produzida :               Perdas :", oFont10	)
nLinha += 50
Li++

oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
nLinha += 50
Li++

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ cRotOper ³ Autor ³ Paulo Boschetti       ³ Data ³ 18/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Imprime Roteiro de Operacoes                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ RotOper()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 11/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function cRotOper()

	Local cCabec11 := SM0->M0_NOME + "              ROTEIRO DE OPERACOES              NRO : "
    Local nBegin := 0
	nLinha += 50
	Li++
	oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
	nLinha += 50
	Li++

	oPrint:say (nLinha + nAjuste ,0005 + nColuna , cCabec11 + SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD), oFont10	)
	nLinha += 50
	Li++

	oPrint:line(nLinha + nAjuste ,0002  + nColuna ,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
	nLinha += 50
	Li++

	oPrint:say (nLinha + nAjuste ,0005 + nColuna , "Produto:", oFont10	)

	For nBegin := 1 To Len(Alltrim(aArray[1][2])) Step 50
		
		oPrint:say (nLinha + nAjuste ,0300 + nColuna , Substr(aArray[1][2],nBegin,50), oFont10	)
		nLinha += 50
		li++
	Next nBegin

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a quantidade original quando a quantidade da    ³
	//³ Op for diferente da quantidade ja entregue              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC2->C2_QUJE + SC2->C2_PERDA > 0
		oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Qtde Prod.:",	oFont10	)
		oPrint:say (nLinha + nAjuste ,0300  + nColuna ,Transform(aSC2Sld("SC2"), "@E 999,999,999.99"),	oFont10	)
		oPrint:say (nLinha + nAjuste ,0650  + nColuna ,"Qtde Orig.:",	oFont10	)
		oPrint:say (nLinha + nAjuste ,0900  + nColuna ,Transform(SC2->C2_QUANT, "@E 999,999,999.99" ),	oFont10	)
	Else
		oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"Quantidade :",	oFont10	)
		oPrint:say (nLinha + nAjuste ,0300  + nColuna ,Transform(aSC2Sld("SC2"), "@E 999,999,999.99"),	oFont10	)
	Endif

	nLinha += 50
	Li++

	oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"C.Custo: " + SC2->C2_CC,	oFont10	)
	nLinha += 50
	Li++

	oPrint:line(nLinha + nAjuste ,0002  + nColuna ,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
	nLinha += 50
	Li++

	oPrint:say (nLinha + nAjuste ,0005  + nColuna ,"RECURSO",	oFont10	)
	oPrint:say (nLinha + nAjuste ,0800  + nColuna ,"FERRAMENTA",	oFont10	)
	oPrint:say (nLinha + nAjuste ,1000  + nColuna ,"OPERACAO",	oFont10	)
	nLinha += 50
	Li++

	//nLinha += 50 retirado por tarasconi em 21.08.2014 solicitado por wiiliam
	//Li++
	//nLinha += 50
	//Li++

	oPrint:line(nLinha + nAjuste ,0002 + nColuna,nLinha + nAjuste ,2200 + nColuna ) //Linha Horizontal
	nLinha += 50
	Li++

Return Li

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função   ³ Verilim  ³ Autor ³ Paulo Boschetti       ³ Data ³ 18/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ Verilim()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³        	                                          		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ARGR040 - Adaptado por Joao Mattos em 12/04/2013           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Verilim()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a possibilidade de impressao da proxima operacao alocada na ³
//³ mesma folha.																			 ³
//³ 7 linhas por operacao => (total da folha) 66 - 7 = 59					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Li > 59	 					// Li > 55
	
	Li := 0

	oPrint:EndPage()

	nPagina ++
	oPrint:StartPage() // Inicia uma nova pagina
//	If (nPagina % 2)	== 0 // PAR
//		 nAjuste			:= 70
//	Else 
		nAjuste			:= 0
//	EndIf
	oPrint:say (0005 + nAjuste ,0005  + nColuna ,"ARGR040",	oFont10	)
	oPrint:say (0005 + nAjuste ,1320  + nColuna ,PadL("Folha: " + Str(nPagina,6),40),	oFont10	)
	oPrint:say (0055 + nAjuste ,1320  + nColuna ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40),	oFont10	)
	oPrint:say (0105 + nAjuste ,0600  + nColuna ,cTitulo,	oFont10n	)
	oPrint:say (0105 + nAjuste ,1320  + nColuna ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40),	oFont10	)
	oPrint:say (0155 + nAjuste ,1320  + nColuna ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) ,	oFont10)
	
	If lMv_Logod
	
		oPrint:SayBitmap(070 + nAjuste ,005 + nColuna ,cLogoD,200,100) //Linha, Coluna, Largura, Altura
	Else
	
		oPrint:SayBitmap(070 + nAjuste ,002 + nColuna ,cLogo,200,100) //Linha, Coluna, Largura, Altura
	EndIf
	
	oPrint:say (0180 + nAjuste ,0005  + nColuna ,cCabec1, oFont10 )
	oPrint:line(0230 + nAjuste ,0002  + nColuna ,0230 + nAjuste ,2200 + nColuna ) //Linha Horizontal

	nLinha := 280

	cRotOper()					// Imprime cabecalho roteiro de operacoes
Endif

Return Li

