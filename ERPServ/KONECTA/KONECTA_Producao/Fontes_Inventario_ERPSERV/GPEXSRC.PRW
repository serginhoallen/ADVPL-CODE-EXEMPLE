#Include "rwmake.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraDados  ³ Autor ³ Reginaldo/Ivan      ³ Data ³ 02.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos dados dos Colaboradores                ->ETNA  ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/     

User Function GPEXSRC()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Dados Funcionarios"
cPerg := "GPEXSRC"
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Filial de     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"03","C. Custo de   ?","","","mv_chc","C",009,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
Aadd(aRegs,{cPerg,"04","C. Custo ate  ?","","","mv_chd","C",009,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
Aadd(aRegs,{cPerg,"05","Matricula de  ?","","","mv_che","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"06","Matricula ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Situacoes     ?","","","mv_chg","C",005,0,0,"G","fSituacao","mv_par07","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"08","Categorias    ?","","","mv_chh","C",012,0,0,"G","fcategoria","mv_par08","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"09","Arquivo       ?","","","mv_chi","C",030,0,0,"G","","mv_par09","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"10","Movimento     ?","","","mv_chj","N",001,0,0,"C","","mv_par10","Mensal","","","","","Acumulado","","","","","","","","",""})
Aadd(aRegs,{cPerg,"11","Per De(AAAAMM)?","","","mv_chk","C",006,0,0,"G","","mv_par11","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"12","Per Ate(AAAAMM)?","","","mv_chl","C",006,0,0,"G","","mv_par12","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"13","Verbas        ?","","","mv_chm","C",060,0,0,"G","fVerbas(NIL,MV_PAR13,20)","mv_par13","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"14","Cont. Verbas  ?","","","mv_chn","C",060,0,0,"G","fVerbas(NIL,MV_PAR14,20)","mv_par14","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"15","Cont. Verbas 2?","","","mv_cho","C",060,0,0,"G","fVerbas(NIL,MV_PAR15,20)","mv_par15","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"16","Gera Todas    ?","","","mv_chp","N",001,0,0,"C","","mv_par16","Sim","","","","","Nao","","","","","","","","",""})

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Este programa Gera Arquivo TXT - com os Lancamentos Mensais/Acumulados") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
	If MV_PAR10 == 2
		If MV_PAR11 == '      ' .Or. MV_PAR12 == '      '
			msgAlert("Obrigatorio o Preenchimento dos Periodos") 
			Return( Nil )   
		EndIf
	EndIf
			If MV_PAR12 < MV_PAR11
				msgAlert("O Periodo Final esta menor que o Periodo Inicial") 
				Return( Nil )
			EndIf
Processa({|lEnd| GPR06GeraTXT(),"Gerando Arquivo "})
msgAlert("Arquivo Gerado no Diretorio " + MV_PAR09) 
Endif

Return( Nil )   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraDados  ³ Autor ³ Reginaldo/Ivan      ³ Data ³ 02.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos dados dos Colaboradores                ->ETNA  ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GPR06GeraTXT()

LOCAL CFILDE    := MV_PAR01
LOCAL CFILATE   := MV_PAR02
LOCAL CCCDE     := MV_PAR03
LOCAL CCCATE    := MV_PAR04
LOCAL CMATDE    := MV_PAR05
LOCAL CMATATE   := MV_PAR06
LOCAL CSITUACAO := MV_PAR07
LOCAL CCATEGORIA:= MV_PAR08
LOCAL CARQUIVO  := ALLTRIM(MV_PAR09)   
LOCAL CMOVIMENT := IF ( MV_PAR10 = 1,"SRC","SRD" )
LOCAL DDATAINI  := MV_PAR11
LOCAL DDATAFIM  := MV_PAR12
LOCAL CVERBAS   := ( MV_PAR13 + MV_PAR14 + MV_PAR15 )
LOCAL COPCAO    := IF ( MV_PAR16 = 1,"SIM","NAO" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha a Variavel cCategoria('C','M') ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCat := "("
For nx := 1 to Len(cCategoria)
   If Substr(cCategoria,nx,1) != "*"
	   If cCat == "("
    	  cCat += "'"
	   Else
    	  cCat += "','"
	   EndIF
	   cCat += Substr(cCategoria,nx,1)
	EndIF   
Next
cCat += "')"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha a Variavel cSitFol - (' ','A') ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


cSit := "("
For nx := 1 to Len(cSituacao)
   If Substr(cSituacao,nx,1) != "*"
	   If cSit == "("
    	  cSit += "'"
	   Else
    	  cSit += "','"
	   EndIF
	   cSit += Substr(cSituacao,nx,1)
	EndIF   
Next
cSit += "')" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha a Variavel cVerbas - ('001','002') ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cOpcao == 'NAO'

	cVb := "("
	For nx := 1 to Len(cVerbas) Step 3
		   If cVb == "("
	    	  cVb += "'"
		   Else
	    	  cVb += "','"
		   EndIF
		   cVb += Substr(cVerbas,nx,3)
	Next
	cVb += "')"

EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando dados com Query       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cMoviment == 'SRC'
		cQuery := " SELECT RA_FILIAL, RA_MAT, RA_CC, CTT_DESC01, RA_NOME, RC_PD, RV_DESC, RC_HORAS, RC_VALOR, RC_DATA "
		cQuery += " FROM " + RetSqlname('SRA') + ' SRA, ' + RetSqlName('SRV')+ ' SRV, '+ RetSqlName('CTT')+ ' CTT, ' + RetSqlName('SRC')+ ' SRC ' 
		cQuery += " WHERE RC_FILIAL >= '"+cFilDe+"' AND RC_FILIAL <= '"+cFilAte+"'" 
		cQuery += " AND RC_MAT >= '"+cMatDe+"' AND RC_MAT <= '"+cMatAte+"'" 
		cQuery += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'" 
		cQuery += " AND RA_CATFUNC IN"+cCat
		cQuery += " AND RA_SITFOLH IN"+cSit 
		If cOpcao == 'NAO'
		    cQuery += " AND RC_PD IN"+cVb 
		EndIF
		cQuery += " AND RC_PD = RV_COD "
		cQuery += " AND RA_CC = CTT_CUSTO "
		cQuery += " AND RA_MAT = RC_MAT "     
		cQuery += " AND RA_FILIAL = RC_FILIAL "
		cQuery += " AND SRA.D_E_L_E_T_ <> '*' "
		cQuery += " AND SRV.D_E_L_E_T_ <> '*' "
		cQuery += " AND CTT.D_E_L_E_T_ <> '*' "    
		cQuery += " AND SRC.D_E_L_E_T_ <> '*' " 
		cQuery += " ORDER BY RC_FILIAL, RC_MAT, RC_PD"
		cQuery := CHANGEQUERY(cQuery) 
ElseIf cMoviment == 'SRD'                
		cQuery := " SELECT RA_FILIAL, RA_MAT, RA_CC, CTT_DESC01, RA_NOME, RD_PD, RV_DESC, RD_HORAS, RD_VALOR, RD_DATARQ "
		cQuery += " FROM " + RetSqlname('SRA') + ' SRA, ' + RetSqlName('SRV')+ ' SRV, '+ RetSqlName('CTT')+ ' CTT, ' + RetSqlName('SRD')+ ' SRD ' 
		cQuery += " WHERE RD_FILIAL >= '"+cFilDe+"' AND RD_FILIAL <= '"+cFilAte+"'" 
		cQuery += " AND RD_MAT >= '"+cMatDe+"' AND RD_MAT <= '"+cMatAte+"'" 
		cQuery += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'"
		cQuery += " AND RD_DATARQ >= '" + dDataIni + "' AND RD_DATARQ <='" + dDataFim+"'"
		cQuery += " AND RA_CATFUNC IN"+cCat
		cQuery += " AND RA_SITFOLH IN"+cSit 
		If cOpcao == 'NAO'
		    cQuery += " AND RD_PD IN"+cVb 
		EndIF
		cQuery += " AND RD_PD = RV_COD "
		cQuery += " AND RA_CC = CTT_CUSTO "
		cQuery += " AND RA_MAT = RD_MAT "     
		cQuery += " AND RA_FILIAL = RD_FILIAL "
		cQuery += " AND SRA.D_E_L_E_T_ <> '*' "
		cQuery += " AND SRV.D_E_L_E_T_ <> '*' "
		cQuery += " AND CTT.D_E_L_E_T_ <> '*' "    
		cQuery += " AND SRD.D_E_L_E_T_ <> '*' " 
		cQuery += " ORDER BY RD_FILIAL, RD_MAT, RD_DATPGT, RD_PD"
		cQuery := CHANGEQUERY(cQuery) 
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo Temporario ³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             
If Select("SRANEW") > 0
   SRANew->(DbCloseArea())
EndIF                    	
   
tcQuery cQuery New Alias "SRANEW"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo .TXT ³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nHandle  := MSFCREATE(cArquivo)

If FERROR() # 0 .Or. nHandle < 0
	Help("",1,"GPM600HAND")
	FClose(nHandle)
	Return Nil
EndIf               

cLinha := 'FILIAL;'
cLinha += 'MATRICULA;'
cLinha += 'NOME;'
cLinha += 'COD. C.CUSTO;'
cLinha += 'DESC. C. CUSTO;'
cLinha += 'COD. VERDA;'
cLinha += 'DESC. VERBA;'
cLinha += 'HORAS;'
cLinha += 'VALOR;'
cLinha += 'DATA;'
fWrite(nHandle,cLinha+Chr(13)+chr(10))

DbSelectArea("SRANEW")      
dbGoTop()
While ! Eof()

	If !(SRANEW->RA_FILIAL $ fValidFil()) 
		dbSkip()
		Loop
	EndIf           
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui o resultado do Select na variavel - cLinha - para gravar no arquivo .TXT ³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
    cLinha := SRANEW->RA_FILIAL+";"
    cLinha += SRANEW->RA_MAT+";"
	cLinha += SRANEW->RA_NOME+";"
	cLinha += SRANEW->RA_CC+";"    
	cLinha += SRANEW->CTT_DESC01+";"    
	If cMoviment == 'SRC'
	 	cLinha += SRANEW->RC_PD+";"
 	 	cLinha += SRANEW->RV_DESC+";"
		cLinha += Transform(SRANEW->RC_HORAS,"@e 999.99")+";"
		cLinha += Transform(SRANEW->RC_VALOR,"@e 9,999,999.99")+";"
		cLinha += Dtoc(StoD(SRANEW->RC_DATA))+";"	
	ElseIf cMoviment == 'SRD'
		cLinha += SRANEW->RD_PD+";"
	 	cLinha += SRANEW->RV_DESC+";"
		cLinha += Transform(SRANEW->RD_HORAS,"@e 999.99")+";"
		cLinha += Transform(SRANEW->RD_VALOR,"@e 9,999,999.99")+";"
		cLinha += SRANEW->RD_DATARQ+";"
	EndIF		
    fWrite(nHandle,cLinha+Chr(13)+chr(10))
    DbSkip()

EndDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo .TXT ³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FClose(nHandle)

SRANEW->(DbCloseArea())

Return


