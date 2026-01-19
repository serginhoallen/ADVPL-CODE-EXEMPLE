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
User Function fGrSPJ(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("GERASPJ"+ SPACE(10),1,10)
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
	
	cCadastro := OemToAnsi("Geracao de Arquivos - Cad Horarios") 
	
	Aadd(aRegs,{cPerg,"01","Nome Arquivo   ?","","","mv_ch1","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	
	AjustaSx1(aRegs)   

	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Geracao de Cad Horarios" ) ) 
	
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
Local cCont
Local nRet

If !_lJob 
	cPathArq := AllTrim(mv_par01) 
Else  
	cPathArq := "\system\integracao\turnos\turnos_"+DTOS(Date())+".TXT"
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

cQuery_ := "SELECT * FROM " + RETSQLNAME("SPJ") + " SPJ, "  + RETSQLNAME("SR6") + " SR6"
cQuery_ += " WHERE 1 = 1 " 
cQuery_ += " AND SR6.R6_TURNO = SPJ.PJ_TURNO "
//cQuery_ += " AND SPJ.PJ_SEMANA = '01' "
cQuery_ += " AND SPJ.D_E_L_E_T_ = ' ' " 
cQuery_ += " AND SR6.D_E_L_E_T_ = ' ' " 
cQuery_ += " ORDER BY SR6.R6_DESC, SPJ.PJ_DIA "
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

	cCont := ARQTRB->R6_TURNO + "£"
	cCont += AllTrim(ARQTRB->R6_DESC)  + "£"
	cCont += ARQTRB->R6_MSBLQL + "£"
	cCont += ARQTRB->R6_XESCVT + "£"
    cCont += ARQTRB->PJ_SEMANA + "£"
	cCont += ARQTRB->PJ_DIA + "£"
	cCont += ARQTRB->PJ_TPDIA + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_ENTRA1)) + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_SAIDA1)) + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_ENTRA2)) + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_SAIDA2)) + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_HRSINT1)) + "£"
	cCont += AllTrim(Str(ARQTRB->PJ_HRTOTAL)) + "£"
	cCont += ARQTRB->R6_XSINDIC + "£"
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
