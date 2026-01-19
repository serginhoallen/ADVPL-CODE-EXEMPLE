#include "rwmake.ch"     
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraSRA    ³ Autor ³ Equipe Totvs        ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do Cadastro de Ativos p/ Dimep            ->URANET ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function fGrSRA(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("GERASRA"+ SPACE(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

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
	
	cCadastro := OemToAnsi("Geracao de Arquivos - Demitidos") 
	
	Aadd(aRegs,{cPerg,"01","Nome Arquivo   ?","","","mv_ch1","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"02","Data De        ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"03","Data Ate       ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","",""})
	
	AjustaSx1(aRegs)   

	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Geracao de Colaboradores Demitidos" ) ) 
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
		
	FormBatch( cCadastro, aSays, aButtons )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	If nOpca == 1
		Processa({|lEnd| GeraArq(),"Geracao"})
		Aviso("Gerado!","Arquivo Gerado no Diretorio " + MV_PAR01, {"OK"}) 
	Endif
	
Else //Verifica se a rotina esta sendo executada pelo JOB - Executada pelo JOB

   GeraArq()

EndIF

Return Nil


Static Function GeraArq()

Local cQuery_ 
Local cPathArq 
Local dDataDe  
Local dDataAte 
Local cCont
Local nRet
Local cTpc__ 	:= ""
Private aRcc__ 	:= {}

fCrgRCC()

If !_lJob 
	cPathArq := AllTrim(mv_par01) 
	dDataDe   := DTOS(MV_PAR02)
	dDataAte  := DTOS(MV_PAR03)
Else  
	cPathArq := "\SCHEDULE\Demitidos_"+DTOS(Date())+".TXT"
	dDataDe   := DTOS(Date() - 7) 
	dDataAte  := DTOS(Date() + 7)
EndIF

If !_lJob 
	
	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
	
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF

Else
	RpcSetEnv(_cEmp, _cFil,, 'GPE' )   //Verifica se a rotina esta sendo executada pelo JOB - Executada pelo JOB - Seta o Ambiente para a Geracao
EndIf
                   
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

cQuery_ := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, "  + RETSQLNAME("SRG") + " SRG "
cQuery_ += " WHERE SRA.RA_DEMISSA >= '" + dDataDe + "' AND SRA.RA_DEMISSA <='"+ dDataAte +"'" 
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "
cQuery_ += " AND SRA.RA_FILIAL = SRG.RG_FILIAL "
cQuery_ += " AND SRA.RA_MAT = SRG.RG_MAT "
cQuery_ += " AND SRG.RG_EFETIVA = 'S' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' " 
cQuery_ += " AND SRG.D_E_L_E_T_ = ' ' " 
cQuery_ += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT"
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria alias conforme resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF())

	nPs_ := 0
	If (nPs_ := Ascan( aRcc__ , {|x| x[1] == ARQTRB->RG_TIPORES  })) > 0
		cTpc__ := aRcc__[nPs_,2]
	EndIf

	cCont := ARQTRB->RA_MAT + ";"
	cCont += ARQTRB->RA_FILIAL + ";"
	cCont += cEmpAnt + ";"
	cCont += ARQTRB->RA_DEMISSA + ";"
	cCont += ARQTRB->RA_RESCRAI + ";"
	cCont += fDesc("SX5","27"+ARQTRB->RA_RESCRAI,"X5_DESCRI") + ";"
	cCont += cTpc__
	cCont += CHR(13)+CHR(10)
	Fwrite(nHandle,cCont,Len(cCont))

  	ARQTRB->(dbSkip()) 
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Fclose(nHandle)

Return()

Static Function fCrgRCC()

Local cQuery_ := ""

cQuery_ := "SELECT * FROM " + RETSQLNAME("RCC") + " RCC " 
cQuery_ += " WHERE RCC.RCC_CODIGO = 'S043' "
cQuery_ += " ORDER BY RCC.RCC_SEQUEN "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF())
		aADd(aRcc__,{Substr(ARQTRB->RCC_CONTEU,1,2), AllTrim(Substr(ARQTRB->RCC_CONTEU,3,30)) })
  	ARQTRB->(dbSkip()) 
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return

Static Function AjustaSx1(_aPerg)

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
