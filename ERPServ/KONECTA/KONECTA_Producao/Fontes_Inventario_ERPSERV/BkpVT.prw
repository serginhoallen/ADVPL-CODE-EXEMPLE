#include "rwmake.ch"     
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BkpVT    ³ Autor ³ Equipe Microsiga      ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina responsavel pela Backup do Calculo de VT    ->URANET³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		        ³      ³                                              ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function BkpVT()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := "BKPVT "
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia 
Local cTextAviso := ""

Private lAbortPrint := .F.
Private cFilSRA   := ""  
Private dDtaBase_ := DtoS(Date()) 
Private _MesAno_  := Substr(dDtaBase_,5,2) + Substr(dDtaBase_,1,4)
Private lCopia	  := .F.
Private lExport   := .F.
	
cCadastro := OemToAnsi("Backup do Calculo de VT") 

Aadd(aRegs,{cPerg,"01","Copiar         ?","","","mv_ch1","N",001,0,0,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"02","Exportar       ?","","","mv_ch2","N",001,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"03","Per De (MMAAAA)?","","","mv_ch3","C",006,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"04","Per Ate(MMAAAA)?","","","mv_ch4","C",006,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"05","Nome Arquivo   ?","","","mv_ch5","C",030,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","   "})

ValidPerg(aRegs,cPerg) 
	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Backup do Calculo de VT" ) ) 
	
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
FormBatch( cCadastro, aSays, aButtons )
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
If nOpca == 1
	Processa({|lEnd| GeraArq(),"Geracao"})
	If lCopia
		cTextAviso := "Copia do Calculo de VT referente ao Mes/Ano: " + _MesAno_ + CHR(13)+CHR(10)
		cTextAviso += "Efetuado com Sucesso !!!"
		Aviso('Atencao',cTextAviso,{'Ok'}) 
	ElseiF lExport 
		MsgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR05)) 
	EndIF
Endif

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraArq    ³ Autor ³ Equipe Microsiga    ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de Arquivos                   		      ->URANET³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraArq()

Local cCopiar   := If(MV_PAR01==1,"SIM","NAO")
Local cExport   := If(MV_PAR02==1,"SIM","NAO")
Local cQuery	:= ""
Local cTxT		:= "" 
Local nRet

If cCopiar == "SIM" .And. cExport == "SIM"
	
	MsgAlert("Selecione apenas Copiar ou Exportar !")
	Return()	

ElseIf cExport == "SIM"

	dPerDe    := MV_PAR03
	dPerAte   := MV_PAR04
	cPathArq  := AllTrim(mv_par05)  

	If Empty(dPerDe) .Or. Empty(dPerAte) .Or. Empty(cPathArq)       
		MsgAlert("Existem campos obrigatorios nao preenchidos !")
		Return()
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o arquivo TXT já existe no Caminho Selecionado |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cExport == "SIM"
	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
		
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o Arquivo TXT                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHandle	:= FCREATE(cPathArq)
	
	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
	    Return
	EndIF
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando dados com Query       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cCopiar == "SIM"
  
	cQuery := "SELECT * FROM " + RETSQLNAME("SR0")
	cQuery += " WHERE R0_VALCAL > 0 "
	cQuery += " AND D_E_L_E_T_<>'*'"
	cQuery += " ORDER BY R0_FILIAL, R0_MAT" 
	cQuery := CHANGEQUERY(cQuery)     

ElseIf cExport == "SIM"

	cQuery := "SELECT * FROM " + RETSQLNAME("SZ3")
	cQuery += " WHERE Z3_DATARQ >= '" + dPerDe + "' AND Z3_DATARQ <= '" + dPerAte + "'" 	
	cQuery += " AND D_E_L_E_T_<>'*' "
	cQuery += " ORDER BY Z3_FILIAL, Z3_MAT" 
	cQuery := CHANGEQUERY(cQuery)     

EndIF                                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria alias conforme resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"//CRIA ARQUIVO TEMPORARIO

If cExport == "SIM"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criando o Cabecalho do Arquivo .TxT    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTxT := "FILIAL"    + Space(02)
	cTxT += "MATRICULA" + Space(01)
	cTxT += "COD" 		+ Space(01)                 
	cTxt += "DESCRICAO" + Space(07)
	cTxT += "DIAS PROP"	+ Space(02)
	cTxT += "QT DIA" 	+ Space(02)
	cTxT += "QT N UTIL" + Space(01)
	cTxT += "QT TOTAL"  + Space(02)
	cTxT += "VALOR TOT" + Space(02)
	cTxT += "QT DIF"	+ Space(02)		
	cTxT += "VALOR DIF" + Space(02)
	cTxT += "C CUSTO"   + Space(03)
	cTxT += "MES/ANO"   + Space(02)
	fGrava(cTxT,500)

EndIf

                                                                     
DBSelectArea("ARQTRB") //ABRE O ARQUIVO TEMPORARIO
dbGoTop()             // ALINHA NO PRIMEIRO REGISTRO
While !ARQTRB->(EOF())  
	If cCopiar == "SIM"		
		IF !SZ3->(dbSeek(ARQTRB->R0_FILIAL  + ARQTRB->R0_MAT + ARQTRB->R0_MEIO  + _MesAno_))	
			RecLock("SZ3",.T.) // Incluindo os Registros na Tabela de Backup
				SZ3->Z3_FILIAL  := ARQTRB->R0_FILIAL 
				SZ3->Z3_MAT     := ARQTRB->R0_MAT    
				SZ3->Z3_MEIO    := ARQTRB->R0_MEIO   
				SZ3->Z3_DESC    := Left(POSICIONE("SRN",1,xFILIAL("SRN") + ARQTRB->R0_MEIO, "RN_DESC") + Space(15),15)
				SZ3->Z3_DIASPRO := ARQTRB->R0_DIASPRO 
				SZ3->Z3_QDIAINF := ARQTRB->R0_QDIAINF 
				SZ3->Z3_QDNUTIL := ARQTRB->R0_QDNUTIL 
				SZ3->Z3_QDIACAL := ARQTRB->R0_QDIACAL 
				SZ3->Z3_VALCAL  := ARQTRB->R0_VALCAL  
				SZ3->Z3_QDIADIF := ARQTRB->R0_QDIADIF 
				SZ3->Z3_VALDIF  := ARQTRB->R0_VALDIF  
				SZ3->Z3_CC      := ARQTRB->R0_CC   
				SZ3->Z3_SALBASE := ARQTRB->R0_SALBASE  
				SZ3->Z3_DATARQ	:= _MesAno_		
			SZ3->(MsUnlock())
        Else
        			
			cTextAviso := "Copia de VT referente ao Mes/Ano: " + _MesAno_ + CHR(13)+CHR(10)
			cTextAviso += "Ja foi efetuado anteriormente!"
			Aviso('Atencao',cTextAviso,{'Ok'})           
			Return()
				        
		EndIF   
		
		lCopia := .T.
	
	ElseIf cExport == "SIM"
	
		cTxT := ARQTRB->Z3_FILIAL  	+ Space(06)
		cTxT += ARQTRB->Z3_MAT		+ Space(04)
		cTxT += ARQTRB->Z3_MEIO 	+ Space(02) 
		cTxT += ARQTRB->Z3_DESC 	+ Space(01)
		cTxT += Transform(ARQTRB->Z3_DIASPRO,'@E 999')+ Space(09)
		cTxT += Transform(ARQTRB->Z3_QDIAINF,'@E 999')+ Space(05)
		cTxT += Transform(ARQTRB->Z3_QDNUTIL,'@E 999')+ Space(07)
		cTxT += Transform(ARQTRB->Z3_QDIACAL,'@E 999')+ Space(07)
		cTxT += Transform(ARQTRB->Z3_VALCAL ,'@E 999.99')+ Space(05)
		cTxT += Transform(ARQTRB->Z3_QDIADIF,'@E 999')+ Space(05)
		cTxT += Transform(ARQTRB->Z3_VALDIF ,'@E 999.99')+ Space(04)
		cTxT += ARQTRB->Z3_CC		+ Space(01)
		cTxT += ARQTRB->Z3_DATARQ
		fGrava(cTxT,500)   
		
		lExport := .T.
				
	EndIF

ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
  	
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

If cExport == "SIM"
	Fclose(nHandle)
EndIf          

Return()        


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fGrava   ³ Autor ³ Equipe Microsiga      ³ Data ³ 99/99/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registro no arquivo texto		      			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Grava( cConteudo, nBytes ) 					       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGrava( cConteudo, nbytes )
Local cMsg

cConteudo := Left(cConteudo+Space(nBytes),nBytes)+CHR(13)+CHR(10)

Fwrite(nHandle,cConteudo,Len(cConteudo))

If Ferror() # 0
	cMsg := "Erro de gravacao, codigo DOS:" + STR(Ferror(),2) 
	Help(" ",1, , ,cMsg )
	Return (.F.)
Endif

Return
