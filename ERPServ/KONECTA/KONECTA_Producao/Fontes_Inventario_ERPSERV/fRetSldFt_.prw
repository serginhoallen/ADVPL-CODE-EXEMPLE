#include "rwmake.ch"     
#include "topconn.ch"

User Function fRetSldFt_()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0  
Local cTextAviso:=""
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("Y5344BNEW",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""

cCadastro := OemToAnsi("Rotina para retornar o saldo de Faltas - Por Periodo") 

aAdd(aRegs,{cPerg,'01','Utilizacao De          ?','','','mv_chc','D',08,0,0,'C','           ','mv_par01','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'02','Utilizacao Ate         ?','','','mv_che','D',08,0,0,'C','           ','mv_par02','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Rotina para retornar o saldo de Faltas - Por Periodo") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1  

	If MsgYesNo ("Foi realizado backup integral das tabelas (SZA - SZC) ?")
		
		cTextAviso:="Sera realizada a execucao da rotina e nao sera possivel retornar o saldo atual ! " + CHR(13)+CHR(10)
		Aviso('Atencao',cTextAviso,{'Ok'})  
		
		Processa({|lEnd| RunxConty(),"Realizando RollBack do saldo de Faltas ..."}) 
	EndIf
Endif	

Return

Static Function RunxConty() 

Local dDtIni	:= DtoS(mv_par01)
Local dDtAte   	:= DtoS(mv_par02)
Local cUpd__	:= ""
Local cQry		:= ""

cQry := "SELECT * FROM " + RETSQLNAME("SZA")  + " B "
cQry += "WHERE B.D_E_L_E_T_ <> '*' " 
cQry += "AND B.ZA_UTILDE = '" + dDtIni + "' "
cQry += "AND B.ZA_UTILATE = '" + dDtAte + "' " 
cQry += "ORDER BY B.ZA_FILIAL, B.ZA_MAT "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf

TcQuery cQry New alias "SZNEW"

DBSelectArea("SZNEW") 
dbGoTop() 
While SZNEW->(!eof())    

    cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("SZC") + " SET ZC_QTDVT = (ZC_QTDVT - " + AllTrim(Str(SZNEW->ZA_QTDVT)) + ") "
	cUpd__	+= "WHERE ZC_FILIAL = '" + SZNEW->ZA_FILIAL + "' "
	cUpd__	+= "AND ZC_MAT = '" + SZNEW->ZA_MAT + "' "
	cUpd__	+= "AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)   
	
	
	cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("SZC") + " SET ZC_QTDVR = (ZC_QTDVR - " + AllTrim(Str(SZNEW->ZA_QTDVR)) + ") "
	cUpd__	+= "WHERE ZC_FILIAL = '" + SZNEW->ZA_FILIAL + "' "
	cUpd__	+= "AND ZC_MAT = '" + SZNEW->ZA_MAT + "' "
	cUpd__	+= "AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)


SZNEW->(dbSkip())
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 
   
cUpd__	:= ""
cUpd__	:= "DELETE " + RETSQLNAME("SZA") + " B "
cUpd__	+= "WHERE B.D_E_L_E_T_ <> '*' "
cUpd__	+= "AND B.ZA_UTILDE = '" + dDtIni + "' "
cUpd__	+= "AND B.ZA_UTILATE = '" + dDtAte + "' " 
TcSqlExec(cUpd__)

MsgAlert("Rotina executada !")
	
Return

*---------------------------------*
//AJUSTANDO ARQUIVO DE PERGUNTAS //
*---------------------------------*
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

