#Include "rwmake.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraDados  ³ Autor ³ William             ³ Data ³ 17.04.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos dados dos Colaboradores      ->Seguro de Vida  ³±±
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

User Function GPEXSRA()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Dados Funcionarios"
cPerg := Substr("03GPEXSRA"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Filial de     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"03","C. Custo de   ?","","","mv_chc","C",009,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
Aadd(aRegs,{cPerg,"04","C. Custo ate  ?","","","mv_chd","C",009,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
Aadd(aRegs,{cPerg,"05","Matricula de  ?","","","mv_che","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"06","Matricula ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Vc.Exp.2Per. Menor ou igual a    ?","","","mv_chg","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"08","Dt.Demissão Maior ou igual a    ?","","","mv_chh","D",08,0,0,"G","", "mv_par08","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"09","Arquivo       ?","","","mv_chi","C",030,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","",""})

//ValidPerg(aRegs,cPerg) 
AjustaSx1(aRegs)
Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Este programa Gera Arquivo TXT - com os Dados para Seguro de Vida") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
Processa({|lEnd| GPR06GeraTXT_SRA(),"Gerando Arquivo "})
msgAlert("Arquivo Gerado no Diretorio " + MV_PAR09) 
Endif

Return( Nil )   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraDados  ³ Autor ³ William             ³ Data ³ 17.04.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos dados dos Colaboradores      ->Seguro de Vida  ³±±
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

Static Function GPR06GeraTXT_SRA()

LOCAL CFILDE    := MV_PAR01
LOCAL CFILATE   := MV_PAR02
LOCAL CCCDE     := MV_PAR03
LOCAL CCCATE    := MV_PAR04
LOCAL CMATDE    := MV_PAR05
LOCAL CMATATE   := MV_PAR06
LOCAL CVCTEXP2  := DTOS(MV_PAR07)
LOCAL CDTDEMISSA:= DTOS(MV_PAR08)
LOCAL CARQUIVO  := ALLTRIM(MV_PAR09)   
Local cnSal := 0
Local cnSubGrp := 0
Local cnFaixa := 0
Local cEndTrat__:=""  
Local cNumTrat__:=""
Local cCmpTrat__:=""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando dados com Query       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cQuery := " SELECT RA_FILIAL, RA_MAT, RA_CC, RA_NOMECMP, RA_CIC, RA_SEXO, RA_NASC, RA_VCTEXP2, RA_DEMISSA, RA_AFASFGT, RA_SINDICA, RA_CATFUNC, RA_ENDEREC, RA_NUMENDE, RA_COMPLEM, RA_BAIRRO, RA_MUNICIP, RA_ESTADO, RA_CEP "
		cQuery += " FROM " + RetSqlname('SRA') + ' SRA, '
		cQuery += " WHERE RA_FILIAL >= '"+cFilDe+"' AND RA_FILIAL <= '"+cFilAte+"'" 
		cQuery += " AND RA_MAT >= '"+cMatDe+"' AND RA_MAT <= '"+cMatAte+"'" 
		cQuery += " AND RA_CC >= '"+cCcDe+"' AND RA_CC <= '"+cCcAte+"'" 
		cQuery += " AND RA_VCTEXP2 <= '"+cVctExp2+"'"
		cQuery += " AND (RA_DEMISSA >= '"+cDtDemissa+"' OR RA_DEMISSA = '')"
		cQuery += " AND RA_AFASFGT <> 'N1'" 
		cQuery += " AND RA_CATFUNC <> 'P'"
		cQuery += " AND RA_CIC <> '12280402653'" //Exclusão IRAMI
		cQuery += " AND RA_CIC <> '59579250715'" //Exclusão LUIZ PHELIPPE DE SAMPAIO E SA JUNIOR
		cQuery += " AND RA_CIC <> '17617025807'" //Exclusão ANDREZA CRISTINA MARTINS TEIXEIRA
		cQuery += " AND RA_CIC <> '66784867815'" //Exclusão ORLANDO BARSOTI
		cQuery += " AND RA_CIC <> '17913294892'" //Exclusão LEONIDES DE CASTILHO
		cQuery += " AND RA_CIC <> '52112470868'" //Exclusão JOSE CARLOS DA SILVA
		cQuery += " AND RA_CIC <> '03392962830'" //Exclusão ANA LUCIA ROCHA
		cQuery += " AND RA_CIC <> '07566096826'" //Exclusão ROSANA KETIS DO PRADO
		cQuery += " AND SRA.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY RA_FILIAL, RA_MAT "
		cQuery := CHANGEQUERY(cQuery) 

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

cLinha := 'MATRICULA;'
cLinha += 'NOME;'
cLinha += 'DATA NASC.;'
cLinha += 'VALOR;'
cLinha += 'APOLICE;'
cLinha += 'SUBGRUPO;'
cLinha += 'SEXO;'
cLinha += 'DATA DA INCLUSAO;'
cLinha += 'MES/ANO DA FATURA;'
cLinha += 'C.P.F.;'
cLinha += 'ENDEREÇO;'
//cLinha += 'NUM.ENDEREÇO;'
//cLinha += 'COMPL.ENDER.;'
cLinha += 'BAIRRO;'
cLinha += 'MUNICÍPIO;'
cLinha += 'ESTADO;'
cLinha += 'CEP;'
cLinha += 'FAIXA DE CAPITAL;'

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
	cnSal := 0
	
	If SRANEW->RA_SINDICA $ ("10/11")
		cnSal := "28108,05"
	Else
		cnSal := "14054,02"
	EndIf
	
	cnFaixa := 0 
	 
	If SRANEW->RA_SINDICA $ ("10/11")
		cnFaixa := "ADMINISTRATIVOS"
	Else
		cnFaixa := "CALL CENTER"
	EndIf 
	
	cnSubGrp := 0  
		
/*	If SRANEW->RA_FILIAL == '01' .and. SRANEW->RA_SINDICA $ ("10/11")
		cnSubGrp := "001"
	ElseIF SRANEW->RA_FILIAL == '01' .and. SRANEW->RA_SINDICA $ ("20/21/22")
		cnSubGrp := "002" 
	ElseIF SRANEW->RA_FILIAL == '02' .and. SRANEW->RA_SINDICA $ ("10/11")
		cnSubGrp := "003"
	ElseIF SRANEW->RA_FILIAL == '02' .and. SRANEW->RA_SINDICA $ ("20/21/22")
		cnSubGrp := "004"
	ElseIF SRANEW->RA_FILIAL == '03' .and. SRANEW->RA_SINDICA $ ("10/11")
		cnSubGrp := "005"
	ElseIF SRANEW->RA_FILIAL == '03' .and. SRANEW->RA_SINDICA $ ("20/21/22")
		cnSubGrp := "006"
	ElseIF SRANEW->RA_FILIAL == '04' .and. SRANEW->RA_SINDICA $ ("10/11")
		cnSubGrp := "007"
	ElseIF SRANEW->RA_FILIAL == '04' .and. SRANEW->RA_SINDICA $ ("20/21/22")
		cnSubGrp := "008"
	ElseIF SRANEW->RA_FILIAL == '05' .and. SRANEW->RA_SINDICA $ ("10/11")
		cnSubGrp := "009"
	ElseIF SRANEW->RA_FILIAL == '05' .and. SRANEW->RA_SINDICA $ ("20/21/22")
		cnSubGrp := "010"
				
	EndIf
*/

	If SRANEW->RA_FILIAL == '01'
		cnSubGrp := "001"
	ElseIF SRANEW->RA_FILIAL == '02'
		cnSubGrp := "003"
	ElseIF SRANEW->RA_FILIAL == '03'
		cnSubGrp := "005"
	ElseIF SRANEW->RA_FILIAL == '04'
		cnSubGrp := "007"
	ElseIF SRANEW->RA_FILIAL == '05'
		cnSubGrp := "009"
	EndIf


	cLinha := SUBSTR(SRANEW->RA_CIC,1,9)+";"
	cLinha += SUBSTR(ALLTRIM(SRANEW->RA_NOMECMP),1,40)+";"
	cLinha += DTOC(STOD(SRANEW->RA_NASC))+";"
	cLinha += cnSal+";"
	cLinha += "0859100"+";"
	cLinha += cnSubGrp+";"
    //cLinha += StrZero(Val(SRANEW->RA_FILIAL),3) +";"//If(SRANEW->RA_FILIAL == "01","001", If(SRANEW->RA_FILIAL="02", "002", If(SRANEW->RA_FILIAL="03", "003", "004")))+";"
	cLinha += SRANEW->RA_SEXO+";"
	cLinha += DtoC(StoD(MesAno(dDataBase)+"01")) + ";"
	cLinha += Substr(MesAno(dDataBase),5,2) + Substr(MesAno(dDataBase),1,4) + ";"
	cLinha += SRANEW->RA_CIC+";"
	
	cEndTrat__ := ""  
	cNumTrat__ := ""
	cCmpTrat__ := ""
	
	cEndTrat__ := SRANEW->RA_ENDEREC
	cEndTrat__ := StrTran(cEndTrat__,"/","")
	cEndTrat__ := StrTran(cEndTrat__,".","")
	cEndTrat__ := StrTran(cEndTrat__,"(","")
	cEndTrat__ := StrTran(cEndTrat__,")","")
	cEndTrat__ := StrTran(cEndTrat__,"'","")
	
	cNumTrat__ := SRANEW->RA_NUMENDE
	cNumTrat__ := StrTran(cNumTrat__,"/","")
	cNumTrat__ := StrTran(cNumTrat__,".","")
	cNumTrat__ := StrTran(cNumTrat__,"(","")
	cNumTrat__ := StrTran(cNumTrat__,")","")
	cNumTrat__ := StrTran(cNumTrat__,"'","")       
	
	cCmpTrat__ := SRANEW->RA_COMPLEM
	cCmpTrat__ := StrTran(cCmpTrat__,"/","")
	cCmpTrat__ := StrTran(cCmpTrat__,".","")
	cCmpTrat__ := StrTran(cCmpTrat__,"(","")
	cCmpTrat__ := StrTran(cCmpTrat__,")","")
	cCmpTrat__ := StrTran(cCmpTrat__,"'","")
	
	cLinha += Alltrim(cEndTrat__) + space(01) + AllTrim(cNumTrat__) + space(01) + AllTrim(cCmpTrat__) + ";"
   //cLinha += SRANEW->RA_NUMENDE+";"
   //cLinha += SRANEW->RA_COMPLEM+";"
	cLinha += AllTrim(SRANEW->RA_BAIRRO) +";"	
	cLinha += Substr(AllTrim(SRANEW->RA_MUNICIP),1,15)+";"	
	cLinha += SRANEW->RA_ESTADO+";"
	cLinha += SRANEW->RA_CEP+";"	
	cLinha += cnFaixa+";"
    fWrite(nHandle,cLinha+Chr(13)+chr(10))
    DbSkip()

EndDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo .TXT ³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FClose(nHandle)

SRANEW->(DbCloseArea())

Return


Static FUNCTION AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)
 
_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)

    	RecLock("SX1", .T.)
        FOR _x:=1 TO _nLimite
			FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
		NEXT
		MsUnlock()
	ENDIF
	
NEXT
RETURN

 