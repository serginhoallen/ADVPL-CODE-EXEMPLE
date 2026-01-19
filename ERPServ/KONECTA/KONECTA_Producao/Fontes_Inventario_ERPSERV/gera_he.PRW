#include "rwmake.ch"     
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Gera - Horas Extras - Tico    ³ Autor ³ Equipe Microsiga      ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina responsavel pela geracao de arquivo texto de horas extras do acumulado da Folha    ->URANET³±±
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

User Function HE(aParam)

Local nOpca := 0
Local aRegs	:={}
//Local cPerg := "EXPVR    "
Local cPerg := SUBSTR("GERA_6   " + SPACE(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia 
Local cTextAviso := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|Verifica se a Rotina esta recebendo Parametros - Caso esteja a mesma esta sendo executada pelo JOB  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]

EndIf

If !_lJob //Verifica se a rotina esta sendo executada pelo JOB ou pelo Usuario - Executada pelo Usuario

Private lAbortPrint := .F.
Private cFilSRA   := ""  
Private lExport   := .F.
	
cCadastro := OemToAnsi("Exportar Relacao de Horas Extras") 

Aadd(aRegs,{cPerg,"01","Nome Arquivo   ?","","","mv_ch1","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"02","Filial De      ?","","","mv_ch2","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
Aadd(aRegs,{cPerg,"03","Filial Ate     ?","","","mv_ch3","C",002,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
Aadd(aRegs,{cPerg,"04","Matricula De   ?","","","mv_ch4","C",006,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
Aadd(aRegs,{cPerg,"05","Matricula Ate  ?","","","mv_ch5","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
Aadd(aRegs,{cPerg,"06","C. Custo de    ?","","","mv_ch6","C",010,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
Aadd(aRegs,{cPerg,"07","C. Custo ate   ?","","","mv_ch7","C",010,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})	
Aadd(aRegs,{cPerg,"08","Dt. Arq    ?","","","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})
//Aadd(aRegs,{cPerg,"09","Dt. Arq Ate   ?","","","mv_ch9","C",08,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SRD"})	


AjustaSx1(aRegs)
	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Exportar Relacao de Horas Extras" ) ) 
	
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
FormBatch( cCadastro, aSays, aButtons ) 


		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
If nOpca == 1
	Processa({|lEnd| GeraHE(),"Geracao"})
	IF lExport 
		MsgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR01)) 
	EndIF
Endif

Else //Verifica se a rotina esta sendo executada pelo JOB - Executada pelo JOB

   GeraHE(_lJob, _cEmp, _cFil)

EndIF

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
Static Function GeraHE()

Local cQuery	:= ""
Local cTxT		:= "" 
Local nRet
Local cPathArq 	
Local cFilDe	:= MV_PAR02
Local cFilAte	:= MV_PAR03
Local cMatDe	:= MV_PAR04
Local cMatAte	:= MV_PAR05
Local cCCDe		:= MV_PAR06
Local cCCAte 	:= MV_PAR07          
Local dData		:= MV_PAR08
//Local dDataDe	:= DTOS(MV_PAR08)
//Local dDataAte 	:= DTOS(MV_PAR09)
//Local cDataRef  := dDataBase 
Local cDia  := StrZero(Day(dDataBase),2)
Local cMes  := StrZero(Month(dDataBase),2)
Local cAno  := StrZero(Year(dDataBase),4)

If !_lJob 
	cPathArq := AllTrim(mv_par01) 
Else  
	cPathArq := "\SCHEDULE\SGT_Telefonica"+DTOS(Date())+".TXT"
EndIF


/*If Empty(dPerDe) .Or. Empty(dPerAte) .Or. Empty(cPathArq)       
	MsgAlert("Existem campos obrigatorios nao preenchidos !")
	Return()
EndIf*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o arquivo TXT já existe no Caminho Selecionado |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*If !_lJob 

	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
		
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF    
	
Else
	RpcSetEnv(_cEmp, _cFil,, 'GPE' )   //Verifica se a rotina esta sendo executada pelo JOB - Executada pelo JOB - Seta o Ambiente para a Geracao
EndIf*/
	              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o Arquivo TXT                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHandle	:= FCREATE(cPathArq)
	
	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
	    Return
	EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando dados com Query       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cQuery := "SELECT RD_FILIAL, RD_MAT, RD_PD, RD_HORAS, RD_VALOR, RD_DATARQ, RD_CC FROM "
	//cQuery += "B.R6_XDESCCC, C.CTT_DESC01 FROM "
	cQuery += RETSQLNAME("SRD") //+ " A,"  + RETSQLNAME("SR6") + " B," + RETSQLNAME("CTT") + " C"
	//cQuery := "SELECT * FROM " + RetSqlname('SRA')
	cQuery += " WHERE RD_FILIAL >= '"+cFilDe+"' AND RD_FILIAL <= '"+cFilAte+"'"
	cQuery += " AND RD_MAT >= '"+cMatDe+"' AND RD_MAT <= '"+cMatAte+"'" 
	cQuery += " AND RD_CC >= '"+cCcDe+"' AND RD_CC <= '"+cCcAte+"'"
	cQuery += " AND RD_DATARQ = '"+dData+"'
	cQuery += " AND (RD_PD = '139' OR  RD_PD = '151' OR RD_PD = '152' OR RD_PD = '163' OR RD_PD = '209' OR RD_PD = '214')"
	
	//cQuery += " AND A.RA_DEMISSA = '' OR (A.RA_DEMISSA >= '"+dDataDe+"' AND A.RA_DEMISSA <='"+dDataAte+"')" //alterado para trazer Ativos+Demitidos do periodo
	//cQuery += " AND A.RA_XDTINCL >= '"+dDataDe+"' AND A.RA_XDTINCL <='"+dDataAte+"'"
	//cQuery += " AND A.RA_DEMISSA = '' AND A.RA_SITFOLH <> 'D' "

	/*cQuery += " AND (A.RA_DEMISSA = ''" //Alterado De AND (RA_ADMISSA >= '" + dDataDe + "' AND RA_ADMISSA <='"+ dDataAte +"' para AND (A.RA_DEMISSA = ''
	cQuery += " OR RA_DEMISSA >= '" + dDataDe + "' AND RA_DEMISSA <='"+ dDataAte +"')" 
	cQuery += " AND A.RA_AFASFGT <> '5'"
	cQuery += " AND A.RA_CATFUNC <> 'P'"
	cQuery += " AND A.RA_TNOTRAB = B.R6_TURNO  "
	cQuery += " AND A.RA_CC = C.CTT_CUSTO   "*/
	cQuery += " AND D_E_L_E_T_<>'*' "
	/*cQuery += " AND B.D_E_L_E_T_<>'*' "
	cQuery += " AND C.D_E_L_E_T_<>'*' " */
	cQuery += " ORDER BY RD_FILIAL, RD_MAT " 
	cQuery := CHANGEQUERY(cQuery)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria alias conforme resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"  //CRIA ARQUIVO TEMPORARIO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando o Cabecalho do Arquivo .TxT    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*cTxT := "FILIAL"    + Space(02)
cTxT += "MATRICULA" + Space(01)
cTxT += "COD" 		+ Space(01)                 
cTxt += "DESCRICAO" + Space(07)
cTxT += "QUANTIDADE"+ Space(02)
cTxT += "VAL UNIT"	+ Space(02)
cTxT += "VAL TOTAL" + Space(02)
cTxT += "C CUSTO"   + Space(03)
cTxT += "DATA"		+ Space(07)
cTxT += "MES/ANO"   + Space(02)
fGrava(cTxT,500)*/
                                                                     
DBSelectArea("ARQTRB") //ABRE O ARQUIVO TEMPORARIO
dbGoTop()             // ALINHA NO PRIMEIRO REGISTRO   

//fGerHeader()  //GERA HEADER

While !ARQTRB->(EOF())  
        			                              	
		cTxT := AllTrim(ARQTRB->RD_FILIAL) 				   		+";"//+ Space(10)
		//cTxT += AllTrim(Transform(ARQTRB->RA_CIC, "@R 999.999.999-99"))		+";"//+ Space(00)
		cTxT += AllTrim(ARQTRB->RD_MAT)	 				   		+";"//+ Space(25)
		cTxT += AllTrim(ARQTRB->RD_PD) 				   		+";"//+ Space(05)
		cTxT += AllTrim(Transform(ARQTRB->RD_HORAS, "@E 999999.99")) 				   		+";"//+ Space(00)	
		cTxT += AllTrim(Transform(ARQTRB->RD_VALOR, "@R 999,999,999.99")) 				   		+";"//+ Space(00)		   						
		//cTxT += Substr(ARQTRB->RA_DTRGEXP,7,2) + "/" 	+ Substr(ARQTRB->RA_DTRGEXP,5,2) + "/" + Substr(ARQTRB->RA_DTRGEXP,1,4)	+";"//+ Space(00)
		cTxT += AllTrim(ARQTRB->RD_DATARQ) 				   		+";"//+ Space(05)
		//cTxT += Substr(ARQTRB->RD_DATPGT,7,2) + "/" 	+ Substr(ARQTRB->RD_DATPGT,5,2) + "/" + Substr(ARQTRB->RD_DATPGT,1,4)	+";"
		//cTxT += AllTrim(ARQTRB->RD_DATPGT) 				   		+";"//+ Space(02)
		cTxT += AllTrim(ARQTRB->RD_CC) 				   		+";"//+ Space(00)
		/*cTxT += AllTrim(ARQTRB->RA_UFCP) 				   		+";"//+ Space(00)
		cTxT += cDia + "/" + cMes + "/" + cAno 			+";"//+ Space(00)
		cTxT += AllTrim(ARQTRB->RA_SEXO) 				   		+";"//+ Space(01)
		cTxT += "1"		 				 				+";"//+ Space(00) //IDENTIFICAÇÃO 1-NACIONAL 2-ESTRANGEIRA
		cTxT += "BRASILEIRO" 				   	   		+";"//+ Space(10) //ARQTRB->RA_NACIONA
		cTxT += Substr(ARQTRB->RA_NASC,7,2) + "/" 	+ Substr(ARQTRB->RA_NASC,5,2) + "/" + Substr(ARQTRB->RA_NASC,1,4)	+";"//+ Space(00)
		cTxT += AllTrim(ARQTRB->RA_XMATESP)		   					+";"//+ Space(09)
If !Empty(ARQTRB->RA_PAI) 		
		cTxT += AllTrim(ARQTRB->RA_PAI)		   					+";"//+ Space(40)
Else
		cTxT += "NAO INFORMADO"									+";"
EndIf	
If !Empty(ARQTRB->RA_MAE) 		
		cTxT += AllTrim(ARQTRB->RA_MAE)		   					+";"//+ Space(40)
Else
		cTxT += "NAO INFORMADO"									+";"
EndIf			
		cTxT += AllTrim(ARQTRB->RA_ENDEREC)	   					+";"//+ Space(50)
		cTxT += AllTrim(ARQTRB->RA_COMPLEM)	   					+";"//+ Space(25)
		cTxT += AllTrim(ARQTRB->RA_BAIRRO)	   					+";"//+ Space(25)
		cTxT += "BRASIL"								+";"//+ Space(14)
		cTxT += AllTrim(ARQTRB->RA_ESTADO)	   					+";"//+ Space(18)
		cTxT += AllTrim(ARQTRB->RA_MUNICIP)	   					+";"//+ Space(00)
		cTxT += AllTrim(Substr(ARQTRB->RA_CPLFUN,1,30))	  		+";"//+ Space(00)
		cTxT += "N"		 								+";"//+ Space(00) //TRABALHOU CONTRATANTE S-SIM N-NAO
If !Empty(ARQTRB->RA_DEMISSA) 		
		cTxT += Substr(ARQTRB->RA_DEMISSA,7,2) + "/" 	+ Substr(ARQTRB->RA_DEMISSA,5,2) + "/" + Substr(ARQTRB->RA_DEMISSA,1,4)	+";"//+ Space(00)
Else
		cTxT += ""										+";"
EndIf
If !Empty(ARQTRB->RA_PIS) 		
		cTxT += AllTrim(Transform(ARQTRB->RA_PIS, "@R 999.99999.99-9"))			+";"//+ Space(05)
Else
		cTxT += "000.00000.00-00"						+";"
EndIf		 */
				
		fGrava(cTxT,58)   						
		                            	
		lExport := .T.

ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
  	
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Fclose(nHandle)

Return()  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGerHeader     ºAutor  ³William Miyamoto º Data ³  27/04/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Header	                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 		                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*Static Function fGerHeader()

cTxT := "NOME" 				   		+ ";"
cTxT += "CPF"				   		+ ";"
cTxT += "RG"				   		+ ";"
cTxT += "ORGAOEMISSOR"		   		+ ";"
cTxT += "UF_RG"				   		+ ";"
cTxT += "DATAEMISSAO"		   		+ ";"
cTxT += "CTPS"				   		+ ";"
cTxT += "SERIE"				   		+ ";"
cTxT += "UF_CTPS"			   		+ ";"
cTxT += "DATASITUACAO"		   		+ ";"
cTxT += "SEXO"				   		+ ";"
cTxT += "IDENTIFICACAO"		   		+ ";"
cTxT += "NACIONALIDADE"		   		+ ";"
cTxT += "DATANASCIMENTO"	   		+ ";"
cTxT += "MATRICULA"			   		+ ";"
cTxT += "PAI"				   		+ ";"
cTxT += "MAE"				   		+ ";"
cTxT += "LOGRADOURO"		   		+ ";"
cTxT += "COMPLEMENTO"		   		+ ";"
cTxT += "BAIRRO"			   		+ ";"
cTxT += "PAIS" 				   		+ ";"
cTxT += "ESTADO"			   		+ ";"
cTxT += "MUNICIPIO"			   		+ ";"
cTxT += "CARGO"			   	   		+ ";"
cTxT += "TRABALHOUCONTRATANTE"		+ ";"
cTxT += "DATADESLIGAMENTO"	   		+ ";"
cTxT += "PIS"				   		+ ";"

fGrava(cTxT,668)

Return*/     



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

Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena a estrutura do arquivo de perguntas SX1 no array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aCampos := DbStruct()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estabelece o limite para a gravação do registro pelo menor ³
//³ valor obtido entre a comparação da estrutura do arquivo e  ³
//³ a dimensão da linha do array enviado como parâmetro        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o registro da pergunta já não está cadastrado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso não esteja cadastrado, cria registro novo e grava os ³
		//³ campos com base nos dados do array passado como parâmetro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF
NEXT

RETURN