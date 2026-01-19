#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
#Define CRLF Chr(13) + Chr(10) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ URAGPM01 ºAutor  ³Equipe Totvs        º Data ³  99.99.99   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio/Arquivo de Conferencia - VR              ->URANETº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EGPERB01(aParam)     

Local cDesc1  := "Relatorio e/ou Arquivo referente ao Calculo de VR/VT"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "SRA"                 // alias do arquivo principal (Base)
Local aOrd    := {"Matricula","Nome","C.Custo+Nome"} 
Local aRegs   := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn := {"Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }	//"Zebrado"###"Administra‡„o"
Private NomeProg:= Substr("EGPERB01" + Space(10),1,10)
Private aLinha  := { },nLastKey := 0
Private cPerg   := Substr("EGPERB01" + Space(10),1,10)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo
Private AT_PRG   := Substr("EGPERB01" + Space(10),1,10)
Private wCabec0  := 1
Private Contfl   := 1
Private Li       := 0
Private nTamanho := "M"    
Private _lJob := .F.
Private	_cEmp := ""
Private	_cFil := ""
Private	_cTip := ""
Private nQtd__:= 0
Private cName__ := ""

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]
	_cTip := aParam[4]

EndIf 


If !_lJob 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aAdd(aRegs, {cPerg,"01","Filial de      ?"," " ," ","mv_ch1","C",02,0,0,"G","NaoVazio","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","",""})
	aAdd(aRegs, {cPerg,"02","Filial ate     ?"," " ," ","mv_ch2","C",02,0,0,"G","NaoVazio","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","",""})
	aAdd(aRegs, {cPerg,"03","Matricula de   ?"," " ," ","mv_ch3","C",06,0,0,"G","NaoVazio","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","",""})
	aAdd(aRegs, {cPerg,"04","Matricula ate  ?"," " ," ","mv_ch4","C",06,0,0,"G","NaoVazio","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","",""})
	aAdd(aRegs, {cPerg,"05","C. Custo de    ?"," " ," ","mv_ch5","C",20,0,0,"G","NaoVazio","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTT","","",""})
	aAdd(aRegs, {cPerg,"06","C. Custo ate   ?"," " ," ","mv_ch6","C",20,0,0,"G","NaoVazio","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTT","","",""})
	aAdd(aRegs, {cPerg,"07","Data De        ?"," " ," ","mv_ch7","D",08,0,0,"G","NaoVazio","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"08","Data Ate       ?"," " ," ","mv_ch8","D",08,0,0,"G","NaoVazio","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"09","Situacoes      ?"," " ," ","mv_ch9","C",05,0,0,"G","fSituacao","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"10","Categorias     ?"," " ," ","mv_cha","C",12,0,0,"G","fCategoria","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aRegs, {cPerg,"11","Tipo           ?"," " ," ","mv_chb","N",01,0,0,"C","","mv_par11","Relatorio","","","","","Arquivo","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"12","Caminho do Arq ?"," " ," ","mv_chc","C",50,0,0,"G","NaoVazio","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aRegs, {cPerg,"13","Tipo Beneficio ?"," " ," ","mv_chd","N",01,0,0,"C","","mv_par13","VR","","","","","VT","","","","","","","","","","","","","",""})
	Aadd(aRegs, {cPerg,"14","Cod Imp SRH    ?"," " ," ","mv_che","C",10,0,0,"G","NaoVazio","mv_par14","","","","","","","","","","","","","","","","","","","",""})
	
	ValidPerg(aRegs,cPerg) 
	
	pergunte(cPerg,.F.)
	
	cTit   := " Conferencia de VR/VT "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel:="CONFVR"            //Nome Default do relatorio em Disco
	wnrel:=SetPrint(cString,wnrel,cPerg,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOrdem     := aReturn[8]
	cFilDe     := mv_par01
	cFilAte    := mv_par02
	cMatde	   := mv_par03
	cMatAte    := mv_par04
	cCcde      := mv_par05
	cCcate     := mv_par06 
	dDtaDe 	   := DtoS(mv_par07)
	dDtaAte    := DtoS(mv_par08)
	cSitFol    := mv_par09
	cCategoria := ALLTRIM(mv_par10)
	nTip_      := mv_par11      
	cAqRet__   := mv_par12  
	nTpBenef   := mv_par13 
	cCodImp	   := mv_par14
	
	If nTip_ == 1 //Relatorio  
	
	
		wCabec1  := "Fl Mat     Nome                              Cod     Descricao     Mes/Ano  Tipo                    Valor "
		Titulo   := " Conferencia de VR/VT " 
	
		If nLastKey == 27
			Return
		Endif
		
		SetDefault(aReturn,cString)
	
		RptStatus({|lEnd| RelConfVR(@lEnd,wnRel,cString)},titulo)
		
	ElseIF nTip_ == 2 //Arquivo
	
		GeraArq()
		
	EndIF

ElseIf _lJob 
	
	cFilDe     := "01"
	cFilAte    := "99"
	cMatde	   := "000000"
	cMatAte    := "999999"
	cCcde      := "000000000"
	cCcate     := "999999999" 
	cAqRet__   := ""
	dDtaDe 	   := DtoS(date())
	dDtaAte    := DtoS(date())
	nTip_      := 2  
	
	iF _cTip == "2"    //VR
		
		If File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "03.txt") .And. Len(cAqRet__) = 0;
			.and. (!File("\system\integracao\retorno\processadas\vr_ret_" + dtos(date()) + "03.txt"))
			cAqRet__  := "\system\integracao\retorno\tmp_vr_ret_" +dtos(date()) + "03.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "02.txt") .And. Len(cAqRet__) = 0;
			.and. (!File("\system\integracao\retorno\processadas\vr_ret_" + dtos(date()) + "02.txt"))
			cAqRet__  := "\system\integracao\retorno\tmp_vr_ret_" +dtos(date()) + "02.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "01.txt") .And. Len(cAqRet__) = 0;
			.and. (!File("\system\integracao\retorno\processadas\vr_ret_" + dtos(date()) + "01.txt")) 
			cAqRet__  := "\system\integracao\retorno\tmp_vr_ret_" +dtos(date()) + "01.txt"
		EndIf
		
	ElseIf _cTip == "1" // VT
		
		If File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "03.txt") .And. Len(cAqRet__) = 0
			cAqRet__  := "\system\integracao\retorno\tmp_vt_ret_" +dtos(date()) + "03.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "02.txt") .And. Len(cAqRet__) = 0 
			cAqRet__  := "\system\integracao\retorno\tmp_vt_ret_" +dtos(date()) + "02.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "01.txt") .And. Len(cAqRet__) = 0 
			cAqRet__  := "\system\integracao\retorno\tmp_vt_ret_" +dtos(date()) + "01.txt"
		EndIf
		
		
	EndIf
	
	nTpBenef   := Val(_cTip)
	
	If Len(cAqRet__) = 0
		Return
		fEnvEmail__("1") //Processo nao realizado, devido falta de arquivo
	Else	
		GeraArq()
		fEnvEmail__("2") //Processo realizado		
	EndIf
	
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RelConfVR º Autor ³ EQUIPE TOTVS       º Data ³  99.99.99   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Inicia a Rotina - RELATORIO                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RelConfVR(lEnd,WnRel,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Programa)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValN := 0 
nValC := 0   
lImpD := .T.     
cCabec := ""
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis de Acesso do Usuario                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

If nOrdem == 1
   cOrdem := "RA_FILIAL,RA_MAT"
ElseIf nOrdem == 2
   cOrdem := "RA_FILIAL,RA_NOME"
ElseIf nOrdem == 3
   cOrdem := "RA_FILIAL,RA_CC,RA_NOME"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha a Variavel cCatFun - ('M','H') ³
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
For nx := 1 to Len(cSitFol)
   If Substr(cSitFol,nx,1) != "*"
	   If cSit == "("
    	  cSit += "'"
	   Else
    	  cSit += "','"
	   EndIF
	   cSit += Substr(cSitFol,nx,1)
	EndIF   
Next
cSit += "')"   

If nTpBenef == 1    //VALE REFEICAO

	cQuery_ := "SELECT A.RA_FILIAL FILIAL, A.RA_MAT MAT, A.RA_NOME NOME, " 
	cQuery_ += " B.Z4_COD COD, B.Z4_DESC DESCR, B.Z4_VALTOT VALOR, B.Z4_DATARQ DATAARQ, B.Z4_MESANO MESANO, B.Z4_TIPO TIPO"	
	cQuery_ += " FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ4") + " B"
	cQuery_ += " WHERE A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "'"
	cQuery_ += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "'"
	cQuery_ += " AND A.RA_CC >= '" + cCcDe + "' AND RA_CC <= '" + cCcAte + "'"
	cQuery_ += " AND A.RA_CATFUNC IN" + cCat 
	cQuery_ += " AND A.RA_SITFOLH IN" + cSit   
	cQuery_ += " AND B.Z4_DATARQ >= '" + dDtaDe + "' AND B.Z4_DATARQ <= '" + dDtaAte + "' " 
	cQuery_ += " AND A.RA_FILIAL = B.Z4_FILIAL "
	cQuery_ += " AND A.RA_MAT = B.Z4_MAT "
	cQuery_ += " AND B.Z4_TIPO IN ('1','3') " // CALCULO OFICIAL ou REEMBOLSO
	cQuery_ += " AND A.D_E_L_E_T_ = ' ' "   
	cQuery_ += " AND B.D_E_L_E_T_ = ' ' "     
	cQuery_ += " ORDER BY A.RA_FILIAL , A.RA_MAT "  
         
ElseIf nTpBenef == 2    //VALE TRANSPORTE

	cQuery_ := "SELECT A.RA_FILIAL FILIAL, A.RA_MAT MAT, A.RA_NOME NOME, " 
	cQuery_ += " B.Z3_MEIO COD, B.Z3_DESC DESCR, B.Z3_VALCAL VALOR, B.Z3_DATARQ DATAARQ, B.Z3_MESANO MESANO, B.Z3_TIPO TIPO"	
	cQuery_ += " FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ3") + " B"
	cQuery_ += " WHERE A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "'"
	cQuery_ += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "'"
	cQuery_ += " AND A.RA_CC >= '" + cCcDe + "' AND RA_CC <= '" + cCcAte + "'"
	cQuery_ += " AND A.RA_CATFUNC IN" + cCat 
	cQuery_ += " AND A.RA_SITFOLH IN" + cSit   
	cQuery_ += " AND B.Z3_DATARQ >= '" + dDtaDe + "' AND B.Z3_DATARQ <= '" + dDtaAte + "' " 
	cQuery_ += " AND A.RA_FILIAL = B.Z3_FILIAL "
	cQuery_ += " AND A.RA_MAT = B.Z3_MAT "
	cQuery_ += " AND B.Z3_TIPO IN ('1','3') " // CALCULO OFICIAL ou REEMBOLSO
	cQuery_ += " AND A.D_E_L_E_T_ = ' ' "   
	cQuery_ += " AND B.D_E_L_E_T_ = ' ' "      
	cQuery_ += " ORDER BY A.RA_FILIAL , A.RA_MAT "  

EndIf

cQuery_ := CHANGEQUERY(cQuery_)

_cArqTrb := CriaTrab(nil, .f.)
IF Select("SRANEW")>0
   DbSelectArea("SRANEW")
   DbCloseArea()
ENDIF

tcQuery cQuery_ NEW ALIAS "SRANEW"

dbSelectArea("SRANEW")
dbGoTop()
COPY TO &(_cArqTrb+OrdBagExt())
dbCloseArea()
dbUseArea(.T.,,_cArqTrb+OrdBagExt(),"SRANEW",.T.)

dbSelectArea("SRANEW")
dbGoTop()

Set Century on

SetRegua(SRANEW->(RecCount()))
While	SRANEW->(!EOF())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancela ImpresÆo ao se pressionar <ALT> + <A>                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	EndIF  
	
    cXXX  := SRANEW->MAT
    	
   If lImpD
	    cCabec := SRANEW->FILIAL + " " +SRANEW->MAT + "  " + SRANEW->NOME + "  " + "  " 
   Else
   		cCabec := Space(45)
   EndIf
    
    	cDet := cCabec
    	cDet += SRANEW->COD + "    " + "  " + SRANEW->DESCR
    	cDet += (Substr(SRANEW->MESANO,1,2) + "/" + Substr(SRANEW->MESANO,3,4))  + "  " 
    	cDet += If(SRANEW->TIPO="1","NORMAL           ","REEMBOLSO E COMPLEMENTAR(SRH)") + "  " + Transform(VALOR, "@E 99,999.99")
    	Impr(cDet)   
    
    If (SRANEW->TIPO="1")
    	nValN += VALOR
    Else
    	nValC += VALOR
    Endif
    

   SRANEW->(dbSkip()) 
   
	If  cXXX <> SRANEW->MAT  
		Impr("")   	 
		Impr(REPLICATE("-",130)) 
        lImpD := .T.
  	Else
	  	lImpD := .F. 
	EndIf	  
	
	cCabec := ""

   
Enddo    

Set Century off 
Impr("")
Impr("Valor Total - NORMAL.:" + Space(6) +Transform(nValN, "@E 99,999.99") )
Impr("Valor Total - COMPLEMENTAR.:" + Transform(nValC, "@E 99,999.99") ) 
Impr("Valor Total.:" + Space(15) +Transform((nValN + nValC), "@E 99,999.99") ) 


	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SRANEW")
DbCloseArea()
Ferase(_cArqTrb+OrdBagExt())

DbSelectarea("SRA")
Set filter to
RetIndex("SRA")
DbGoTop()

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()

Return   

Static Function GeraArq() 

/*
	cFilDe     := mv_par01
	cFilAte    := mv_par02
	cMatde	   := mv_par03
	cMatAte    := mv_par04
	cCcde      := mv_par05
	cCcate     := mv_par06 
	dDtaDe 	   := DtoS(mv_par07)
	dDtaAte    := DtoS(mv_par08)
	cSitFol    := mv_par09
	cCategoria := ALLTRIM(mv_par10)
	nTip_      := mv_par11      
	cAqRet__     := mv_par12  
	nTpBenef   := mv_par13
	cCodImp	   := AllTrim(mv_par14)
*/

Local cUpd__ := ""
Local cDet   := ""

If !_lJob
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha a Variavel cCatFun - ('M','H') ³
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
	For nx := 1 to Len(cSitFol)
	   If Substr(cSitFol,nx,1) != "*"
		   If cSit == "("
	    	  cSit += "'"
		   Else
	    	  cSit += "','"
		   EndIF
		   cSit += Substr(cSitFol,nx,1)
		EndIF   
	Next
	cSit += "')"  

EndIf

Set Century on

If !_lJob

	nHandle  := MSFCREATE(cAqRet__)
	
	If FERROR() # 0 .Or. nHandle < 0
		Help("",1,"GPM600HAND")
		FClose(nHandle)
		Return Nil
	EndIf 

ElseIf _lJob
	
	nHandle  := MSFCREATE(cAqRet__)
	
	If FERROR() # 0 .Or. nHandle < 0
		ConOut("Criacao de arquivo de retorno de SRH nao pode ser criado!")
		FClose(nHandle)
		Return Nil
	EndIf
	
	RpcSetEnv(_cEmp, _cFil,, 'GPE' ) 
EndIf

cQry_ := " SELECT * FROM " + RETSQLNAME("SZ7") + " A, " + RETSQLNAME("SRA") + " B"
cQry_ += " WHERE A.Z7_FILIAL >= '" + cFilDe + "' AND A.Z7_FILIAL <= '" + cFilAte + "'"
cQry_ += " AND A.Z7_MAT >= '" + cMatDe + "' AND A.Z7_MAT <= '" + cMatAte + "'"
//cQry_ += " AND A.Z7_FLAG = 'S' "
If !_lJob
	cQry_ += " AND A.Z7_DTAPGTO >= '" + dDtaDe + "' AND A.Z7_DTAPGTO <= '" + dDtaAte + "' " 
	cQry_ += " AND B.RA_CATFUNC IN" + cCat 
	cQry_ += " AND B.RA_SITFOLH IN" + cSit 
	cQry_ += " AND A.Z7_ARQRET = '" + cCodImp + "' "
Else
	cQry_ += " AND A.Z7_XRET = '2' " 
EndIf

cQry_ += " AND A.Z7_FILIAL = B.RA_FILIAL "
cQry_ += " AND A.Z7_MAT = B.RA_MAT "
cQry_ += " AND A.D_E_L_E_T_ = ' ' "   
cQry_ += " AND B.D_E_L_E_T_ = ' ' " 
cQry_ := ChangeQuery(cQry_)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria alias conforme resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("ARQ") >0
	dbSelectArea("ARQ")
    dbCloseArea()
EndIf

TcQuery cQry_ New Alias "ARQ"

DbSelectArea("ARQ")
DbGotop()
While ARQ->(!Eof())
   
	cDet 	:= ARQ->Z7_FILIAL + ';'
	cDet 	+= ARQ->Z7_MAT+ ';'
	cDet 	+= AllTrim(Str(ARQ->Z7_QTD,3))+ ';'
	cDet  	+= ARQ->Z7_TIPO+ ';'
	cDet   	+= TRansform(STOD(ARQ->Z7_DTAPGTO),"@R 99/99/9999")+ ';'
	cDet   	+= AllTrim(ARQ->Z7_NSRH)	+ ';'
 // cDet   	+= ARQ->Z7_FLAG	+ ';'   
 	If ARQ->Z7_FLAG == "N"  	
	    cDet   	+= "N" + ';'
	Else     
	    cDet   	+= "C" + ';'
	EndIf
	    
	If ARQ->Z7_FLAG == "N"  	
	    cDet   	+= "IMPORTADO" + ';'	    
	ElseIf 	ARQ->Z7_FLAG == "C"  	
	    cDet   	+= "DEMITIDO" + ';'
	ElseIf 	ARQ->Z7_FLAG == "D"  	
	    cDet   	+= "DUPLICADO" + ';'
	ElseIf 	ARQ->Z7_FLAG == "V"  	
	    cDet   	+= "SEM BENEFICIO" + ';'
	ElseIf 	ARQ->Z7_FLAG == "A"  	
	    cDet   	+= "SOLICITACAO INFERIOR A DATA DE ADMISSAO" + ';'
	EndIf
	    	    	    
	cDet	+= CHR(13)+CHR(10)
	
	fWrite(nHandle,cDet)
	        
	nQtd__++
ARQ->(dbSkip())

EndDo

If Select("ARQ") >0
	dbSelectArea("ARQ")
    dbCloseArea()
EndIf 

If Len(cDet) = 0
	cDet	:= "SEM MOVIMENTO" + CHR(13)+CHR(10)
	fWrite(nHandle,cDet)  
Else

	cUpd__ := "UPDATE " + RETSQLNAME("SZ7") + " SET Z7_XRET = '1' WHERE  Z7_XRET = '2' AND D_E_L_E_T_ = ' ' "
	TcSqlExec(cUpd__)

EndIf

fClose(nHandle) 
fAjusArq_()

Set Century Off

If !_lJob
	MsgAlert("Arquivo gerado no caminho: " + cAqRet__ )
Else
	ConOut("Arquivo gerado no caminho: " + cAqRet__ )
EndIf

Return

Static Function fAjusArq_()

Local cPath__1 := Substr(cAqRet__,1,27) + Substr(cAqRet__,32,17) + ".txt"                                                        

Local cPath__2 := Substr(cAqRet__,1,27) + "processadas\" + Substr(cAqRet__,32,17) + ".txt"       

__CopyFile(cAqRet__,cPath__1)
fRename(cAqRet__,cPath__2)

cName__ := AllTrim(Substr(cPath__2+Space(100),1,100)) //ATUALIZANDO O NOME DO ARQUIVO PARA ENVIO DE EMAIL.

Return      


Static Function fEnvEmail__(cVrs_)

Local aArea__		:= GetArea()    
Local lEnv_			:= .T.  
Local lArqNExst_    := .F.
Private cMailServer	:= GetMv("MV_RELSERV")
Private cMailConta 	:= GetMv("MV_RELACNT")
Private cMailSenha 	:= GetMv("MV_RELPSW")
Private cDestin_	:= GetMv("MV_XEMAIL")
Private cAssunto	:= "SRH (Retorno) - InterGrall x Protheus"
Private cMsg_		:= ""
Private nHora		:= Val(Substr(Time(),1,2))

If nHora >= 6 .And. nHora <= 12
	cMsg_ := "Bom Dia !" + CRLF + CRLF
ElseIf nHora >= 13 .And. nHora <= 18
	cMsg_ := "Boa Tarde !" + CRLF + CRLF
Else
	cMsg_ := "Boa Noite !" + CRLF + CRLF
EndiF                            

If cVrs_ == "2"
	
	cMsg_ += "Arquivo Lido -->> " + cName__ + CRLF
	cMsg_ += "Quantidade de Registros Processados -->> " + AllTrim(Str(nQtd__)) + CRLF 
	cMsg_ += "Data do Processamento -->> " + DtoC(date()) + CRLF 
	cMsg_ += "Hora do Processamento -->> " + Substr(Time(),1,8) + CRLF + CRLF + CRLF 

Else   
    
 	If (File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "01.txt")) .And. (!File("\system\integracao\retorno\processadas\vr_ret_" + dtos(date()) + "01.txt")) .And. (_cTip=="2")   
		lArqNExst_ := .T.
	ElseIf (File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "01.txt")) .And. !File("\system\integracao\retorno\processadas\vt_ret_" + dtos(date()) + "01.txt") .And. (_cTip=="1")
		lArqNExst_ := .T.
	EndIf
    
    If (SUBSTR(Time(),1,8) > "08:30:00") .AND. (SUBSTR(Time(),1,8) < "08:30:30") .And. lArqNExst_
   		cMsg_ += "ERRO: Arquivo nao disponivel no caminho -> (\system\integracao\remessa\) " + CRLF + CRLF+ CRLF
   	Else
   		lEnv_ := .F.     
   	EndIf
   
EndIf

cMsg_ += "EMAIL ENVIADO AUTOMATICAMENTE PELO SISTEMA PROTHEUS. POR FAVOR, NAO RESPONDER !"

If lEnv_
	//Funcao responsavel por encaminhar os Emails
	GpeMail(cAssunto,cMsg_,cDestin_)
EndIf


RestArea(aArea__)
Return                                    
