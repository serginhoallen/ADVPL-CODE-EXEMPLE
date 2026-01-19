#include "rwmake.ch"     
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraMedial ³ Autor ³ Equipe Microsiga    ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do Arquivo seguindo Lay-Out da Medial    ->URANET  ³±±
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
User Function GeraMedial()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Padr("GERAME",Len(SX1->X1_GRUPO))//"GERAME"
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private lAbortPrint := .F.
Private cFilSRA   := ""
	
cCadastro := OemToAnsi("Geracao de Arquivo Medial") 

Aadd(aRegs,{cPerg,"01","Nome Arquivo   ?","","","mv_ch1","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"02","Data De        ?","","","mv_ch2","D",008,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"03","Data Ate       ?","","","mv_ch3","D",008,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"04","Filial De      ?","","","mv_ch4","C",002,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"05","Filial Ate     ?","","","mv_ch5","C",002,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"06","Matricula De   ?","","","mv_ch6","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Matricula Ate  ?","","","mv_ch7","C",006,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"08","C. Custo de    ?","","","mv_ch8","C",010,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
Aadd(aRegs,{cPerg,"09","C. Custo ate   ?","","","mv_ch9","C",010,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})	
Aadd(aRegs,{cPerg,"10","Tp Movimentacao?","","","mv_ch0","N",001,0,0,"C","","mv_par10","Inc Titular","","","","","Exc Titular","","","","","Inc Dep","","","","","Exc Dep","","","","","Alt Titular","","","","   "})

ValidPerg(aRegs,cPerg) 
	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Geracao de dados para a Medial Saude" ) ) 
	
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
FormBatch( cCadastro, aSays, aButtons )
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
If nOpca == 1
	Processa({|lEnd| GeraArq(),"Geracao"})
	msgAlert("Arquivo Gerado no Diretorio " + MV_PAR01) 
Endif

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraArq    ³ Autor ³ Ivan Rocha          ³ Data ³ 11.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de Arquivos                     p/ Capta   ->ETNA  ³±±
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

Local cQuery_ 
Local cPathArq 
Local dDataDe  
Local dDataAte  
Local cFilDe
Local cFilAte
Local cMatDe
Local cMatAte
Local cCCDe
Local cCCAte
Local cCont
Local nRet
Local cTipo  
Private aDePara_ := {}

cPathArq  := AllTrim(mv_par01) 
dDataDe   := DTOS(MV_PAR02)
dDataAte  := DTOS(MV_PAR03)
cFilDe	  := MV_PAR04
cFilAte	  := MV_PAR05
cMatDe	  := MV_PAR06
cMatAte   := MV_PAR07
cCCDe     := MV_PAR08
cCCAte    := MV_PAR09

If MV_PAR10 == 1
	cTipo := "INCTITULAR" //Utilizar a Query para inclusao de Titular
ElseIf MV_PAR10 == 2
	cTipo := "EXCTITULAR" //Utilizar a Query para exclusao de Titular    
ElseIF MV_PAR10 == 3                                                  
	cTipo := "INCDEP" //Utilizar a Query para inclusao de Dependente
ElseIf MV_PAR10 == 4                                                   
	cTipo := "EXCDEP" //Utilizar a Query para exclusao de Dependente   
ElseIf MV_PAR10 == 5                                                   
	cTipo := "ALTTITULAR" //Utilizar a Query para Alteracao de Titular
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao responsavel pelo De-Para do Codigo da Assistencia Medica |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fDePara()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o arquivo TXT já existe no Caminho Selecionado |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando dados com Query       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cTipo == "INCTITULAR"  //Utilizar a Query para inclusao de Titular    

	cQuery_ := "SELECT * FROM " + RetSqlname('SRA')
	cQuery_ += " WHERE RA_FILIAL >= '"+cFilDe+"' AND RA_FILIAL <= '"+cFilAte+"'"
	cQuery_ += " AND RA_MAT >= '"+cMatDe+"' AND RA_MAT <= '"+cMatAte+"'" 
	cQuery_ += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'"
	cQuery_ += " AND RA_VCTEXP2 >= '" + dDataDe + "' AND RA_VCTEXP2 <='"+ dDataAte +"'
	cQuery_ += " AND RA_ASMEDIC <> '' "
	cQuery_ += " AND RA_DEMISSA = '' AND RA_SITFOLH <> 'D' "
	cQuery_ += " AND D_E_L_E_T_ <> '*' " 

ElseIf cTipo == "EXCTITULAR" //Utilizar a Query para exclusao de Titular
        
	cQuery_ := "SELECT * FROM " + RetSqlname('SRA')
	cQuery_ += " WHERE RA_FILIAL >= '"+cFilDe+"' AND RA_FILIAL <= '"+cFilAte+"'"
	cQuery_ += " AND RA_MAT >= '"+cMatDe+"' AND RA_MAT <= '"+cMatAte+"'" 
	cQuery_ += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'"
	cQuery_ += " AND RA_DEMISSA >= '" + dDataDe + "' AND RA_DEMISSA <='"+ dDataAte +"'  
	cQuery_ += " AND RA_ASMEDIC <> '' "
	cQuery_ += " AND RA_AFASFGT <> '5' AND RA_SITFOLH = 'D'"
	cQuery_ += " AND D_E_L_E_T_ <> '*' " 

ElseIf cTipo == "INCDEP" //Utilizar a Query para inclusao de Dependente

	cQuery_ := "SELECT B.RB_FILIAL, B.RB_MAT, B.RB_NOME, B.RB_XORDEM, B.RB_DTNASC, B.RB_SEXO, B.RB_XDATAIN, B.RB_XDATAFI, B.RB_XMAE, "
	cQuery_ += "B.RB_XDATACA, A.RA_ADMISSA, A.RA_CEP, A.RA_ENDEREC, A.RA_BAIRRO, A.RA_ESTADO, A.RA_MUNICIP, B.RB_XESTCIV, A.RA_XNRES, "
	cQuery_ += "A.RA_CATFUNC, A.RA_ASMEDIC, B.RB_XCPF FROM "
	cQuery_ += RETSQLNAME("SRA") + " A,"  + RETSQLNAME("SRB") + " B"
	cQuery_ += " WHERE A.RA_FILIAL >= '"+cFilDe+"' AND A.RA_FILIAL <= '"+cFilAte+"'"
	cQuery_ += " AND A.RA_MAT >= '"+cMatDe+"' AND A.RA_MAT <= '"+cMatAte+"'" 
	cQuery_ += " AND A.RA_CC >= '"+cCcDe+"' AND A.RA_CC <= '"+cCcAte+"'"  
	cQuery_ += " AND A.RA_FILIAL = B.RB_FILIAL"
	cQuery_ += " AND A.RA_MAT = B.RB_MAT"
	cQuery_ += " AND A.RA_ASMEDIC <> '' "
	cQuery_ += " AND B.RB_XASMEDI = 'S'"
	cQuery_ += " AND B.RB_XDATAIN >= '" + dDataDe + "' AND B.RB_XDATAIN <='"+ dDataAte +"'
	cQuerY_ += " AND B.RB_XDATAFI = ''"
	cQuery_ += " AND A.RA_DEMISSA = '' AND A.RA_SITFOLH <> 'D'"    
	cQuery_ += " AND A.D_E_L_E_T_ <> '*' " 
	cQuery_ += " AND B.D_E_L_E_T_ <> '*' " 	

ElseiF cTipo == "EXCDEP" //Utilizar a Query para exclusao de Dependente                                 

	cQuery_ := "SELECT B.RB_FILIAL, B.RB_MAT, B.RB_NOME, B.RB_XORDEM, B.RB_DTNASC, B.RB_SEXO, B.RB_XDATAIN, B.RB_XDATAFI,B.RB_XMAE, "
	cQuery_ += "B.RB_XDATACA, A.RA_ADMISSA, A.RA_CEP, A.RA_ENDEREC, A.RA_BAIRRO, A.RA_ESTADO, A.RA_MUNICIP, B.RB_XESTCIV, A.RA_XNRES, " 
	cQuery_ += "A.RA_CATFUNC, A.RA_ASMEDIC FROM "
	cQuery_ += RETSQLNAME("SRA") + " A,"  + RETSQLNAME("SRB") + " B"
	cQuery_ += " WHERE RA_FILIAL >= '"+cFilDe+"' AND RA_FILIAL <= '"+cFilAte+"'"
	cQuery_ += " AND RA_MAT >= '"+cMatDe+"' AND RA_MAT <= '"+cMatAte+"'" 
	cQuery_ += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'"  
	cQuery_ += " AND A.RA_FILIAL = B.RB_FILIAL"
	cQuery_ += " AND A.RA_MAT = B.RB_MAT"
	cQuery_ += " AND A.RA_ASMEDIC <> '' "
	cQuery_ += " AND B.RB_XASMEDI = 'S'"
	cQuery_ += " AND B.RB_XDATAFI >= '" + dDataDe + "' AND B.RB_XDATAFI <='"+ dDataAte +"' 
	cQuerY_ += " AND B.RB_XDATAIN <> ''"
	cQuery_ += " AND A.RA_DEMISSA = '' AND A.RA_SITFOLH <> 'D'"    
	cQuery_ += " AND A.D_E_L_E_T_ <> '*' " 
	cQuery_ += " AND B.D_E_L_E_T_ <> '*' " 	


ElseiF cTipo == "ALTTITULAR"  //Utilizar a Query para inclusao de Titular    

	cQuery_ := "SELECT * FROM " + RetSqlname('SRA') + " A,"  + RETSQLNAME("SR9") + " B"
	cQuery_ += " WHERE A.RA_FILIAL >= '"+cFilDe+"' AND A.RA_FILIAL <= '"+cFilAte+"'"
	cQuery_ += " AND A.RA_MAT >= '"+cMatDe+"' AND A.RA_MAT <= '"+cMatAte+"'" 
	cQuery_ += " AND A.RA_CC >= '"+cCcDe+"' AND A.RA_CC <= '"+cCcAte+"'"
	cQuery_ += " AND A.RA_FILIAL = B.R9_FILIAL"
	cQuery_ += " AND A.RA_MAT = B.R9_MAT"	
	cQuery_ += " AND B.R9_DATA >= '" + dDataDe + "' AND B.R9_DATA <='"+ dDataAte +"'
	cQuery_ += " AND B.R9_CAMPO = 'RA_ASMEDIC' "		
	cQuery_ += " AND A.RA_ASMEDIC <> '' "
	cQuery_ += " AND A.RA_DEMISSA = '' AND A.RA_SITFOLH <> 'D' "
	cQuery_ += " AND A.D_E_L_E_T_ <> '*' " 
	cQuery_ += " AND B.D_E_L_E_T_ <> '*' " 

EndIf

cQuery_ := CHANGEQUERY(cQuery_)    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria alias conforme resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"//CRIA ARQUIVO TEMPORARIO TRBIVAN  
                                                                     
DBSelectArea("ARQTRB") //ABRE O ARQUIVO TEMPORARIO
dbGoTop()          // ALINHA NO PRIMEIRO REGISTRO

Set Century On    // TRANSFORMA O ANO DA DATA PARA 4 DIGITOS 

While !ARQTRB->(EOF())  

// De-Para do Codigo da Assitencia Medica
If ( nPos := Ascan(aDePara_,{ |x| ARQTRB->RA_ASMEDIC = X[1]})) > 0
	cPlano := aDePara_[nPos,2]
Else
	cPlano := "0000"
EndIF

If cTipo == "INCTITULAR"   											// INCLUSAO DE TITULAR

	cCont := "LIB4"
	//cCont += GetMv("MV_CMEDIAL")
	cCont += GetMv(IF(RA_FILIAL ="01","MV_CMEDIAL","MV_CMEDFIL"))	  // Incluido para trazer o novo codigo de empresa da filial
	cCont += " "
	cCont += "I"
	cCont += STRZERO(VAL(ARQTRB->RA_MAT),7)
	cCont += "00"
	cCont += ARQTRB->RA_NOME  + SPACE(05)
	cCont += ARQTRB->RA_SEXO
If ARQTRB->RA_ESTCIVI == "S"
	cCont += "1"            
ElseIf ARQTRB->RA_ESTCIVI == "C"
	cCont += "2"            
ElseIf ARQTRB->RA_ESTCIVI == "V"
	cCont += "3"
ElseIf ARQTRB->RA_ESTCIVI == "D"
	cCont += "4"
ElseIf ARQTRB->RA_ESTCIVI == "Q"
	cCont += "5"   
Else
	cCont += Space(1)
EndIf	
	cCont += SUBSTR(ARQTRB->RA_RG,1,14)
	cCont += StrZero(Val(ARQTRB->RA_CIC),14)
	cCont += cPlano 												// CODIGO DA ASSISTENCIA MEDICA ENVIADO PELA MEDIAL 
	cCont += REPLICATE("0",16) //SPACE(16)							// NUMERO DA CARTEIRINHA
If !Empty(ARQTRB->RA_NASC)
	cCont += Substr(ARQTRB->RA_NASC,5,2) + '-' + Substr(ARQTRB->RA_NASC,7,2) + '-' + Substr(ARQTRB->RA_NASC,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIf	
If !Empty(ARQTRB->RA_ADMISSA)
	cCont += Substr(ARQTRB->RA_ADMISSA,5,2) + '-' + Substr(ARQTRB->RA_ADMISSA,7,2) + '-' + Substr(ARQTRB->RA_ADMISSA,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIf
	cCont += "          " 							// DATA DA ULTIMA PROMOCAO   // mudado DE "  -  -    " PARA   "          " 
	cCont += "          " 							// DATA DE DEMISSAO                  // mudado DE "  -  -    " PARA   "          "
	cCont += "          " 							// DATA DE CASAMENTO	             // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RA_VCTEXP2)
	cCont += Substr(ARQTRB->RA_VCTEXP2,5,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,7,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIf
	cCont += "          " 							// DATA DE EXCLUSAO		            // mudado de "  -  -    "  para   "          " 
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += STRZERO(VAL(ARQTRB->RA_FILIAL),4)
	cCont += REPLICATE("0",17) 							//SPACE(17)	//SECAO - DEPTO - COD SALARIAL
	cCont += ARQTRB->RA_ENDEREC + SPACE(10)
	cCont += iF(Empty(ARQTRB->RA_XNRES),StrZero(Val(Substr(ARQTRB->RA_CIC,1,2)),5),Substr(Strzero(Val(ARQTRB->RA_XNRES),5),1,5)) //Incluido para buscar contator no  NUMERO DO ENDERECO
	cCont += SPACE(40) 							// COMPLEMENTO DE ENDERECO
	cCont += ARQTRB->RA_BAIRRO + SPACE(25)
	cCont += ARQTRB->RA_MUNICIP + SPACE(20)
	cCont += ARQTRB->RA_ESTADO  
	cCont += StrZero(Val(ARQTRB->RA_CEP),8)  
	cCont += SPACE(66)											//TEL RESIDENCIAL - TEL COM - TIPO DEP - AGENCIA - CTA CORRENTE - DIG CONTA
	cCont += ARQTRB->RA_MAE + SPACE(31)
	cCont += REPLICATE("0",24)								//SPACE(24)	// PIS - CARTEIRA DE SAUDE
	cCont += If(ARQTRB->RA_CATFUNC$"M*H*P","19",If(ARQTRB->RA_CATFUNC$"E*G","04","00")) 													//TIPO DE CONTRATACAO"

ElseIf cTipo == "EXCTITULAR" 								//EXCLUSAO DE TITULAR

	cCont := "LIB4"
	//cCont += GetMv("MV_CMEDIAL")
	cCont += GetMv(IF(RA_FILIAL ="01","MV_CMEDIAL","MV_CMEDFIL"))   // Incluido para trazer o novo codigo de empresa da filial
	cCont += " "
	cCont += "E"
	cCont += STRZERO(VAL(ARQTRB->RA_MAT),7)
	cCont += "00"
	cCont += ARQTRB->RA_NOME  + SPACE(05)
	cCont += ARQTRB->RA_SEXO
If ARQTRB->RA_ESTCIVI == "S"
	cCont += "1"            
ElseIf ARQTRB->RA_ESTCIVI == "C"
	cCont += "2"            
ElseIf ARQTRB->RA_ESTCIVI == "V"
	cCont += "3"
ElseIf ARQTRB->RA_ESTCIVI == "D"
	cCont += "4"
ElseIf ARQTRB->RA_ESTCIVI == "Q"
	cCont += "5"
Else
	cCont += Space(1)
EndIf	
	cCont += SUBSTR(ARQTRB->RA_RG,1,14)
	cCont += StrZero(Val(ARQTRB->RA_CIC),14)
	cCont += cPlano 												// CODIGO DA ASSISTENCIA MEDICA ENVIADO PELA MEDIAL 
	cCont += REPLICATE("0",16) //SPACE(16) 							// NUMERO DA CARTEIRINHA
If !Empty(ARQTRB->RA_NASC)
	cCont += Substr(ARQTRB->RA_NASC,5,2) + '-' + Substr(ARQTRB->RA_NASC,7,2) + '-' + Substr(ARQTRB->RA_NASC,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIf
If !Empty(ARQTRB->RA_ADMISSA) 
	cCont += Substr(ARQTRB->RA_ADMISSA,5,2) + '-' + Substr(ARQTRB->RA_ADMISSA,7,2) + '-' + Substr(ARQTRB->RA_ADMISSA,1,4) //MM-DD-AAAA	
Else
	cCont += "          "
EndIF
	cCont += "          "								// DATA DA ULTIMA PROMOCAO      // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RA_DEMISSA) 
	cCont += Substr(ARQTRB->RA_DEMISSA,5,2) + '-' + Substr(ARQTRB->RA_DEMISSA,7,2) + '-' + Substr(ARQTRB->RA_DEMISSA,1,4) // DATA DE DEMISSAO
Else
	cCont += "          "
EndIf
	cCont += "          "								// DATA DE CASAMENTO	               // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RA_VCTEXP2)
	cCont += Substr(ARQTRB->RA_VCTEXP2,5,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,7,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,1,4) // DATA DA INCLUSAO  
Else
	cCont += "          "
EndIf	
If !Empty(ARQTRB->RA_DEMISSA)
	cCont += Substr(ARQTRB->RA_DEMISSA,5,2) + '-' + Substr(ARQTRB->RA_DEMISSA,7,2) + '-' + Substr(ARQTRB->RA_DEMISSA,1,4) // DATA DE EXCLUSAO		
Else
	cCont += "          "
EndIf	
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)	  
	cCont += STRZERO(VAL(ARQTRB->RA_FILIAL),4)
	cCont += REPLICATE("0",17)//SPACE(17)							//SECAO - DEPTO - COD SALARIAL
	cCont += ARQTRB->RA_ENDEREC + SPACE(10)
	cCont += iF(Empty(ARQTRB->RA_XNRES),StrZero(Val(Substr(ARQTRB->RA_CIC,1,2)),5),Substr(Strzero(Val(ARQTRB->RA_XNRES),5),1,5))	// NUMERO DO ENDERECO	   // mudado DE "00000" PARA "11111"	
	cCont += SPACE(40)							// COMPLEMENTE DE ENDERECO
	cCont += ARQTRB->RA_BAIRRO + SPACE(25)
	cCont += ARQTRB->RA_MUNICIP + SPACE(20)
	cCont += ARQTRB->RA_ESTADO  
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += SPACE(66)				   								// TEL RESIDENCIAL - TEL COM - TIPO DEP - AGENCIA - CTA CORRENTE - DIG CONTA
	cCont += ARQTRB->RA_MAE + SPACE(31)
	cCont += REPLICATE("0",24)//SPACE(24)							// PIS - CARTEIRA DE SAUDE
	cCont += If(ARQTRB->RA_CATFUNC$"M*H*P","19",If(ARQTRB->RA_CATFUNC$"E*G","04","00")) 													// TIPO DE CONTRATACAO"
		
ElseIf cTipo == "INCDEP"   											// INCLUSAO DE DEPENDENTE  

	cCont := "LIB4"
	//cCont += GetMv("MV_CMEDIAL")
	cCont += GetMv(IF(RB_FILIAL ="01","MV_CMEDIAL","MV_CMEDFIL"))   // Incluido para trazer o novo codigo de empresa da filial
	cCont += " "
	cCont += "I"
	cCont += STRZERO(VAL(ARQTRB->RB_MAT),7)
	//cCont += ARQTRB->RB_XORDEM 
	cCont += (IF(ARQTRB->RB_XORDEM ="  ","02",ARQTRB->RB_XORDEM)) // Incluido para trazer no lay-out o campo ordem do dependente
	cCont += ARQTRB->RB_NOME  + SPACE(05)
	cCont += ARQTRB->RB_SEXO
If ARQTRB->RB_XESTCIV == "S"
	cCont += "1"            
ElseIf ARQTRB->RB_XESTCIV == "C"
	cCont += "2"            
ElseIf ARQTRB->RB_XESTCIV == "V"
	cCont += "3"
ElseIf ARQTRB->RB_XESTCIV == "D"
	cCont += "4"
ElseIf ARQTRB->RB_XESTCIV == "Q"
	cCont += "5"     
Else
	cCont += Space(1)
EndIf	
	cCont += REPLICATE("0",14)										// RG DO DEPENDENTE
	//cCont += REPLICATE("0",14)										// CPF DO DEPENDENTE
If !Empty(ARQTRB->RB_XCPF) // Incluido para trazer no lay-out o campo CPF do dependente
	cCont += StrZero(Val(ARQTRB->RB_XCPF),14)
Else
	cCont += REPLICATE("0",14)
EndIf
	cCont += cPlano 												// CODIGO DA ASSISTENCIA MEDICA ENVIADO PELA MEDIAL 
	cCont += REPLICATE("0",16) //SPACE(16)							// NUMERO DA CARTEIRINHA
If !Empty(ARQTRB->RB_DTNASC)
	cCont += Substr(ARQTRB->RB_DTNASC,5,2) + '-' + Substr(ARQTRB->RB_DTNASC,7,2) + '-' + Substr(ARQTRB->RB_DTNASC,1,4) 
Else
	cCont += "          "
EndIf
If !Empty(ARQTRB->RA_ADMISSA)
	cCont += Substr(ARQTRB->RA_ADMISSA,5,2) + '-' + Substr(ARQTRB->RA_ADMISSA,7,2) + '-' + Substr(ARQTRB->RA_ADMISSA,1,4) 
Else
	cCont += "          "
EndIf	
	cCont += "          " 							// DATA DA ULTIMA PROMOCAO          // mudado DE "  -  -    " PARA   "          "    
	cCont += "          " 							// DATA DE DEMISSAO                        // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RB_XDATACA)
	cCont += Substr(ARQTRB->RB_XDATACA,5,2) + '-' + Substr(ARQTRB->RB_XDATACA,7,2) + '-' + Substr(ARQTRB->RB_XDATACA,1,4) // DATA DE CASAMENTO	
Else
	cCont += "          "
EndIf                                                                                                                                                                           
If !Empty(ARQTRB->RB_XDATAIN)
	cCont += Substr(ARQTRB->RB_XDATAIN,5,2) + '-' + Substr(ARQTRB->RB_XDATAIN,7,2) + '-' + Substr(ARQTRB->RB_XDATAIN,1,4) // DATA DA INCLUSAO 
Else
	cCont += "          "
EndIf
	cCont += "          " 							// DATA DE EXCLUSAO	                       // mudado DE "  -  -    " PARA   "          "
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += STRZERO(VAL(ARQTRB->RB_FILIAL),4)
	cCont += REPLICATE("0",17) //SPACE(17)							//SECAO - DEPTO - COD SALARIAL
	cCont += ARQTRB->RA_ENDEREC + SPACE(10)
	cCont += iF(Empty(ARQTRB->RA_XNRES),StrZero(Val(Substr(SRA->RA_CIC,1,2)),5),Substr(Strzero(Val(ARQTRB->RA_XNRES),5),1,5)) // NUMERO DO ENDERECO //mudado DE "00000" PARA "11111"		
	cCont += SPACE(40) 							// COMPLEMENTE DE ENDERECO
	cCont += ARQTRB->RA_BAIRRO + SPACE(25)
	cCont += ARQTRB->RA_MUNICIP + SPACE(20)
	cCont += ARQTRB->RA_ESTADO  
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += SPACE(66)					 							// TEL RESIDENCIAL - TEL COM - TIPO DEP - AGENCIA - CTA CORRENTE - DIG CONTA
	cCont += ARQTRB->RB_XMAE + SPACE(31)
	cCont += REPLICATE("0",24)//SPACE(24)							// PIS - CARTEIRA DE SAUDE
	cCont += If(ARQTRB->RA_CATFUNC$"M*H*P","19",If(ARQTRB->RA_CATFUNC$"E*G","04","00")) 

ElseIf cTipo == "EXCDEP"   											// Exclusão DE DEPENDENTE  

	cCont := "LIB4"
	//cCont += GetMv("MV_CMEDIAL")
	cCont += GetMv(IF(RB_FILIAL ="01","MV_CMEDIAL","MV_CMEDFIL")) // Incluido para trazer o novo codigo de empresa da filial
	cCont += " "
	cCont += "E"
	cCont += STRZERO(VAL(ARQTRB->RB_MAT),7)
	//cCont += ARQTRB->RB_XORDEM
	cCont += (IF(ARQTRB->RB_XORDEM ="  ","02",ARQTRB->RB_XORDEM)) // Incluido para trazer no lay-out o campo ordem do dependente
	cCont += ARQTRB->RB_NOME  + SPACE(05)
	cCont += ARQTRB->RB_SEXO
If ARQTRB->RB_XESTCIV == "S"
	cCont += "1"            
ElseIf ARQTRB->RB_XESTCIV == "C"
	cCont += "2"            
ElseIf ARQTRB->RB_XESTCIV == "V"
	cCont += "3"
ElseIf ARQTRB->RB_XESTCIV == "D"
	cCont += "4"
ElseIf ARQTRB->RB_XESTCIV == "Q"
	cCont += "5"
Else
	cCont += Space(1)
EndIf		
	cCont += REPLICATE("0",14)										// RG DO DEPENDENTE
	cCont += REPLICATE("0",14)										// CPF DO DEPENDENTE
	cCont += cPlano 												// CODIGO DA ASSISTENCIA MEDICA ENVIADO PELA MEDIAL 
	cCont += REPLICATE("0",16) //SPACE(16)							// NUMERO DA CARTEIRINHA
If !Empty(ARQTRB->RB_DTNASC)
	cCont += Substr(ARQTRB->RB_DTNASC,5,2) + '-' + Substr(ARQTRB->RB_DTNASC,7,2) + '-' + Substr(ARQTRB->RB_DTNASC,1,4)
Else
	cCont += "          "
EndIf
If !Empty(ARQTRB->RA_ADMISSA)
	cCont += Substr(ARQTRB->RA_ADMISSA,5,2) + '-' + Substr(ARQTRB->RA_ADMISSA,7,2) + '-' + Substr(ARQTRB->RA_ADMISSA,1,4)
Else
	cCont += "          "
EndIf
	cCont += "          " 							// DATA DA ULTIMA PROMOCAO      // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RB_XDATAFI)
	cCont += Substr(ARQTRB->RB_XDATAFI,5,2) + '-' + Substr(ARQTRB->RB_XDATAFI,7,2) + '-' + Substr(ARQTRB->RB_XDATAFI,1,4) // DATA DE DEMISSAO
Else
	cCont += "          "
EndIF
If !Empty(ARQTRB->RB_XDATACA)
	cCont += Substr(ARQTRB->RB_XDATACA,5,2) + '-' + Substr(ARQTRB->RB_XDATACA,7,2) + '-' + Substr(ARQTRB->RB_XDATACA,1,4) // DATA DE CASAMENTO	
Else
	cCont += "          "
EndIf	
If !Empty(ARQTRB->RB_XDATAIN)
	cCont += Substr(ARQTRB->RB_XDATAIN,5,2) + '-' + Substr(ARQTRB->RB_XDATAIN,7,2) + '-' + Substr(ARQTRB->RB_XDATAIN,1,4) // DATA DA INCLUSAO 
Else
	cCont += "          "
EndIF
If !Empty(ARQTRB->RB_XDATAFI)
	cCont += Substr(ARQTRB->RB_XDATAFI,5,2) + '-' + Substr(ARQTRB->RB_XDATAFI,7,2) + '-' + Substr(ARQTRB->RB_XDATAFI,1,4) // DATA DE EXCLUSAO		
Else
	cCont += "          "
EndIF	
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += STRZERO(VAL(ARQTRB->RB_FILIAL),4)
	cCont += REPLICATE("0",17) //SPACE(17)							//SECAO - DEPTO - COD SALARIAL
	cCont += ARQTRB->RA_ENDEREC + SPACE(10)
	cCont += iF(Empty(ARQTRB->RA_XNRES),StrZero(Val(Substr(SRA->RA_CIC,1,2)),5),Substr(Strzero(Val(ARQTRB->RA_XNRES),5),1,5)) // Alterado de (ARQTRB ->RA_CIC,1,2)  para (M->RA_CIC,1,2)		
	cCont += SPACE(40) 		                    					// COMPLEMENTE DE ENDERECO
	cCont += ARQTRB->RA_BAIRRO + SPACE(25)
	cCont += ARQTRB->RA_MUNICIP + SPACE(20)
	cCont += ARQTRB->RA_ESTADO  
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += SPACE(66)	   											// TEL RESIDENCIAL - TEL COM - TIPO DEP - AGENCIA - CTA CORRENTE - DIG CONTA
	cCont += ARQTRB->RB_XMAE + SPACE(31)
	cCont += REPLICATE("0",24)//SPACE(24)							// PIS - CARTEIRA DE SAUDE
	cCont += If(ARQTRB->RA_CATFUNC$"M*H*P","19",If(ARQTRB->RA_CATFUNC$"E*G","04","00")) 

ElseIf cTipo == "ALTTITULAR"   											// ALTERACAO DE TITULAR

	cCont := "LIB4"
	//cCont += GetMv("MV_CMEDIAL")
	cCont += GetMv(IF(RA_FILIAL ="01","MV_CMEDIAL","MV_CMEDFIL"))   // Incluido para trazer o novo codigo de empresa da filial
	cCont += " "
	cCont += "A"
	cCont += STRZERO(VAL(ARQTRB->RA_MAT),7)
	cCont += "00"
	cCont += ARQTRB->RA_NOME  + SPACE(05)
	cCont += ARQTRB->RA_SEXO
If ARQTRB->RA_ESTCIVI == "S"
	cCont += "1"            
ElseIf ARQTRB->RA_ESTCIVI == "C"
	cCont += "2"            
ElseIf ARQTRB->RA_ESTCIVI == "V"
	cCont += "3"
ElseIf ARQTRB->RA_ESTCIVI == "D"
	cCont += "4"
ElseIf ARQTRB->RA_ESTCIVI == "Q"
	cCont += "5"   
Else
	cCont += Space(1)
EndIf	
	cCont += SUBSTR(ARQTRB->RA_RG,1,14)
	cCont += StrZero(Val(ARQTRB->RA_CIC),14)
	cCont += cPlano 												// CODIGO DA ASSISTENCIA MEDICA ENVIADO PELA MEDIAL 
	cCont += REPLICATE("0",16) //SPACE(16)							// NUMERO DA CARTEIRINHA
If !Empty(ARQTRB->RA_NASC)
	cCont += Substr(ARQTRB->RA_NASC,5,2) + '-' + Substr(ARQTRB->RA_NASC,7,2) + '-' + Substr(ARQTRB->RA_NASC,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIF
If !Empty(ARQTRB->RA_ADMISSA)
	cCont += Substr(ARQTRB->RA_ADMISSA,5,2) + '-' + Substr(ARQTRB->RA_ADMISSA,7,2) + '-' + Substr(ARQTRB->RA_ADMISSA,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIf	
	cCont += "          " 							// DATA DA ULTIMA PROMOCAO   // mudado DE "  -  -    " PARA   "          " 
	cCont += "          " 							// DATA DE DEMISSAO                  // mudado DE "  -  -    " PARA   "          "
	cCont += "          " 							// DATA DE CASAMENTO	             // mudado DE "  -  -    " PARA   "          "
If !Empty(ARQTRB->RA_VCTEXP2) 
	cCont += Substr(ARQTRB->RA_VCTEXP2,5,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,7,2) + '-' + Substr(ARQTRB->RA_VCTEXP2,1,4) //MM-DD-AAAA
Else
	cCont += "          "
EndIF	
	cCont += "          " 							// DATA DE EXCLUSAO		            // mudado de "  -  -    "  para   "          " 
	cCont += StrZero(Val(ARQTRB->RA_CEP	),8)  
	cCont += STRZERO(VAL(ARQTRB->RA_FILIAL),4)
	cCont += REPLICATE("0",17) 							//SPACE(17)	//SECAO - DEPTO - COD SALARIAL
	cCont += ARQTRB->RA_ENDEREC + SPACE(10)
	cCont += iF(Empty(ARQTRB->RA_XNRES),StrZero(Val(Substr(ARQTRB->RA_CIC,1,2)),5),Substr(Strzero(Val(ARQTRB->RA_XNRES),5),1,5)) //Incluido para buscar contator no  NUMERO DO ENDERECO
	cCont += SPACE(40) 							// COMPLEMENTO DE ENDERECO
	cCont += ARQTRB->RA_BAIRRO + SPACE(25)
	cCont += ARQTRB->RA_MUNICIP + SPACE(20)
	cCont += ARQTRB->RA_ESTADO  
	cCont += StrZero(Val(ARQTRB->RA_CEP),8)  
	cCont += SPACE(66)											//TEL RESIDENCIAL - TEL COM - TIPO DEP - AGENCIA - CTA CORRENTE - DIG CONTA
	cCont += ARQTRB->RA_MAE + SPACE(31)
	cCont += REPLICATE("0",24)								//SPACE(24)	// PIS - CARTEIRA DE SAUDE
	cCont += If(ARQTRB->RA_CATFUNC$"M*H*P","19",If(ARQTRB->RA_CATFUNC$"E*G","04","00")) 

EndIf   

	fGrava(cCont,542)
  	ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
  	
EndDo

Set Century Off

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Fclose(nHandle)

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
Static Function fDePara()

Local aArea := GetArea()                     

	dbSelectArea("RCC")
	If	dbSeek(xFilial("RCC") + "U003")
		While !EOF() .And. RCC->RCC_CODIGO == 'U003'
			IF Empty(RCC->RCC_CHAVE)
				aAdd(aDePara_,{Substr(RCC_CONTEU,1,2),Substr(RCC_CONTEU,3,4)})
			Endif
		Dbskip()
		EndDo 
	EndIF  

RestArea(aArea)
Return()		