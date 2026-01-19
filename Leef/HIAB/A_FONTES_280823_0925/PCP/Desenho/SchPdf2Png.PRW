#include "TOTVS.CH"
#Include 'Protheus.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "TBICONN.CH"
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "ap5mail.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function pdf2i 
   Local aDesenhos:= {}
   Local aPDFs:={}
   Local nx:=0
   Local nz:=0
   Local kk:=0
   Local aSELPA :={}
   
   Private lLF_PNGPATH := .F.
   Private cDiretGrvImg:= "C:\TEMP\PNG\" 
   Private lLF_PDFPATH := .F.
   Private cDiretPDFImg:= "O:\"
   Private lfcWorkDir := ""
   
   //   #### MUITO IMPORTANTE ### PARA BUSCAR A SX6 CORRETA  //
   PREPARE ENVIRONMENT EMPRESA '02' FILIAL '010001' TABLES 'SC2'  MODULO 'PCP'
   
   
   lLF_PNGPATH := iif(GetNewPar("LF_PNGPATH", "") = "", .F. , .T.)
   cDiretGrvImg:= iif(lLF_PNGPATH , GetMV("LF_PNGPATH"),"C:\TEMP\PNG\")
   lLF_PDFPATH := iif(GetNewPar("LF_PDFPATH", "") = "", .F. , .T.)
   cDiretPDFImg:= iif(lLF_PDFPATH , GetMV("LF_PDFPATH"),"O:\")
   aLfWorkDir:=u_lfprmt(1)
   cDiretGrvImg := aLfWorkDir[1] 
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
   //
   // Função para Mapear pasta Windows 
   u_LfNMap("O","\\BRSPU1-S0002\setores\0-Desenhos PDF") 
   lArqPdf:= .F.
   lArqJpg:= .F.
   /*######################################################################################  
     ###  CRIADA SOMENTE PARA FILTRAR DESENHOS NA PASTA PDF  QUE JÁ FORAM PRODUZIDOS   ####
     ######################################################################################*/
     aSELPA := SEL_PA()  // Chaama Função que seleciona os codigo já produzidos da SC2 
   /*######################################################################################*/  
   KKKDDD := iif(len(aSELPA)<1000,len(aSELPA),1000)
   For nz:=1 to KKKDDD 
		// Alert("Iniciando a chamado lfIFile lendo PDF e fazendo nome correto " + CRLF + "A procura do " + cDiretPDFImg + alltrim( aSELPA[ nz ] ) + ".pdf")
		Conout("#LEEF# Iniciando ... lendo PDF -> " + cDiretPDFImg + alltrim( aSELPA[ nz ] ) + ".pdf")
		if left(time(),5)="19:59"
		   nz:=len(aSELPA)
		   If (IsBlind())
              RPCClearEnv()
           EndIf
           conout("#LEEF# FINALIZANDO ROTINA ! "+dtoc(date())+time())
           Return
		endif
		if file(cDiretPDFImg + alltrim( aSELPA[ nz ] ) + ".pdf")
			aDesenhos := u_lfIFile(cDiretPDFImg + alltrim( aSELPA[ nz ] ) + ".pdf")  /// função retorno o os arquivos PDF com data e hora +".png" // No Leef_FC.prw 
			Conout("#LEEF# ACHADO -> "+ alltrim( aSELPA[ nz ] ) + ".PDF ")
			aPDFs := DIRECTORY(cDiretPDFImg + alltrim( aSELPA[ nz ] ) + ".PDF")
			for Nx:=1 to len(aDesenhos)
				cArqPdf:= cDiretPDFImg + AllTrim(aPDFs[Nx][1])
				cArqJpg:= cDiretGrvImg + AllTrim(aDesenhos[Nx])
				// Alert("Fazendo Desenho " + cArqPdf +chr(13) +chr(10)+ " -> " + cArqJpg )
				/* ############################################################### */
				/* ######## FAZER CHECAGEM DO DAS DATAS ENTRE PDF  E PNG ######### */ 
				/* ############################################################### */
				aRetPNG := DIRECTORY(cDiretGrvImg + left(aPDFs[Nx][1],(rat(".",aPDFs[Nx][1])-1)) + "*.png")
				aRetPDF := u_lfIFile(cArqPdf)  /// função retorno o os arquivos PDF com data e hora +".png"
				if len(aRetPDF)>0   // Proteção caso não tenha o Desenho em PDF
					if len(aRetPNG)>0  // Caso exista um PNG do Produto irá comparar PNG x PDF (Data e Hora) 
						For kk:=1 to  len(aRetPNG)
							if !(alltrim(aRetPNG[kk][1])=alltrim(aRetPDF[1])) // Caso Seja Diferente irá deletear o arquivo PNG
								// DELETAR O PNG
								conout('#LEEF# TENTANDO EXCLUIR o desenho antigo, ' + alltrim(cDiretGrvImg + aRetPNG[kk][1])  )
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
				endif 
				/* ################# FIM DA CHECAGEM ENTRE PDF E PNG ############# */ 
				cNArqJpg := lfcWorkDir +  aRetPDF[1]
				if !(File(cArqJpg))
				    if file(subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG")
    		      		cArqJpg:= subs(cArqJpg,1,(len(cArqJpg)-4))+"-0.PNG"
         			endif
                endif 				
				if !(File(cArqJpg))
					if File(cArqPdf)
     					conout('#LEEF# ' + time() + ' iniciando -> ' + cNArqJpg )
						lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,0,"")
     					conout('#LEEF# Aguardando o PNG Primeira Vez com')
     					if !File(cNArqJpg)
              				conout('#LEEF# %%% CUIDADO AINDA NAO CRIADO O ARQUIVO -> ' + cNArqJpg )
              				conout('#LEEF# %%% ESPERANDO 5 SEGUNDOS PARA CRIAR O ARQUIVO -> ' + cNArqJpg )
							Sleep(5000)
     					endif
     					conout('#LEEF# REtornando da pdf2png e o cNArqJpg = '+ cNArqJpg  )
     				    aRetPNG := DIRECTORY(cNArqJpg)
     					conout('#LEEF# retorno apos criação do PNG com tamanho ' + str(aRetPNG[1,2]) )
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
     					cNArqJpg := lfcWorkDir +  aRetPDF[1]
						lRetLF:=U_pdf2png(cArqPdf,@cNArqJpg,nGrausRot,""/*cDimens*/)
					endif
				    CpyT2S(cNArqJpg , left(alltrim(cDiretGrvImg),Len(Alltrim(cDiretGrvImg))-1) )
				else    
					conout("#LEEF# PNG do Desenho " + cArqJpg  + " Já  Existe !!!!!! ####EXISTE###" )
				Endif
			Next
		else
	        conout("#LEEF# Desenho " + cDiretPDFImg + alltrim(aSELPA[nz]) + ".pdf  - Não Existe " )
		Endif   
   Next
   If (IsBlind())
        RPCClearEnv()
   EndIf
   conout("#LEEF# FINALIZANDO ROTINA ! "+dtoc(date())+time())
   Return
   
   
   Static Function SEL_PA()
   Local cQuery 	:= ""
   Local aVProd		:={}
   Local cArea		:= GetArea()
   cQuery := " SELECT DISTINCT C2_NUM,C2_PRODUTO  " + CRLF
   cQuery += " FROM " + RetSqlName("SC2") + " SC2 " + CRLF
   cQuery += " WHERE SC2.D_E_L_E_T_ = ' '  " + CRLF
   cQuery += " ORDER BY C2_NUM DESC " + CRLF
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "DESE", .F., .T.)
   DESE->(DbGotop()) 
   Do while !(DESE->(Eof()))
      aadd(aVProd,DESE->C2_PRODUTO)
      DESE->(DbSkip()) 
   Enddo
   DESE->(dbCloseArea())
   RestArea(cArea)
   Return(aVProd)
