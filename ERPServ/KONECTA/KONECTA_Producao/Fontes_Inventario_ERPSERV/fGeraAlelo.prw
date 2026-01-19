#INCLUDE "Protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
   
User Function _fGERALELO()

Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
cPerg := Substr("ALELOXX" + Space(10),1,10)
cCadastro := OemToAnsi("Geração do Arquivo Alelo") 

//Aadd(aRegs,{cPerg,"01","Mes/Ano        ?","","","mv_cha","C",006,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"01","Data De        ?","","","mv_ch2","D",008,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Data Ate       ?","","","mv_ch3","D",008,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Nome Arquivo   ?","","","mv_chc","C",025,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Filial de      ?","","","mv_chd","C",002,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"05","Filial ate     ?","","","mv_che","C",002,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"06","Matricula de   ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Matricula Ate  ?","","","mv_chg","C",006,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"08","Local Entrega  ?","","","mv_chi","C",005,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"09","Tipo           ?","","","mv_chl","N",001,0,0,"C","","mv_par09","Planilha","","","","","Arquivo","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"10","Pedido         ?","","","mv_chl","N",001,0,0,"C","","mv_par10","Normal","","","","","Complementar","","","","","Ambos","","","","","","","","","","","","","",""})

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Este programa gera arquivo para a Alelo") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
		MsAguarde({|lEnd| GERARQ__(@lEnd)},"Gerando...","Gerando arquivo...",.T.)
Endif

Return( Nil )

Static Function GERARQ__(lEnd)

Local aArea    := GetArea()


Local dDtaDe   := MV_PAR01
Local dDtaAte  := MV_PAR02
Local cFilDe   := AllTRim(MV_PAR04)     
Local cFilAte  := AllTRim(MV_PAR05)     
Local cMatDe   := AllTRim(MV_PAR06)     
Local cMatAte  := AllTRim(MV_PAR07)     
Local cEntrega := Substr(AllTRim(MV_PAR08),1,3)
//Local cMesAno_ := AllTrim(MV_PAR01) //Substr(MV_PAR01,3,4) + Substr(MV_PAR01,1,2)
Local cArq     := AllTrim(MV_PAR03)
Local cQry     := ""
Local nVal_    := 0             
Local cCabec   := ""  
Local cTxT	   := ""   
Local lGera	   := .F.    
Local cValor_  := ""
Local cTip__   := "X"

If MV_PAR10 == 1
	cTip__ := "N"
ElseIf MV_PAR10 == 2
	cTip__ := "C"
EndIf

If MV_PAR09 == 2
	MsgStop("Rotina em desenvolvimento !")
	Return
EndIf

If At(".",Alltrim(cArq)) > 0 
	cArq := Substr(cArq,1,At(".",Alltrim(cArq))) + "CSV"
Else
	cArq := AllTrim(cArq) + ".CSV"
EndIF

nHandle  := MSFCREATE(cArq)

If FERROR() # 0 .Or. nHandle < 0
	Help("",1,"GPM600HAND")
	FClose(nHandle)
	Return Nil
EndIf    	 

cCabec := ";NOME DO USUÁRIO;CPF;DATA DE NASCIMENTO;CÓDIGO DO SEXO;VALOR;TIPO DE LOCAL ENTREGA;LOCAL DE ENTREGA;MATRÍCULA;;"
fWrite(nHandle,cCabec + CHR(13)+CHR(10))

cQry := " SELECT SRA.RA_FILIAL FILIAL, SRA.RA_XMATESP MATRICULA, SRA.RA_NOME NOME, "
cQry += " SRA.RA_CIC CPF, SRA.RA_NASC NASCTO, SRA.RA_SEXO SEXO,SUM(SZ4.Z4_VALTOT)VALOR FROM " + RETSQLNAME("SZ4") + " SZ4, " + RETSQLNAME("SRA") + " SRA "
cQry += " WHERE SRA.RA_FILIAL >= '" + cFilDe + "' AND SRA.RA_FILIAL <= '" + cFilAte + "' "
cQry += " AND SRA.RA_MAT >= '" + cMatDe + "' AND SRA.RA_MAT <= '" + cMatAte + "' "
cQry += " AND SZ4.Z4_DATARQ >= '" + DTOS(dDtaDe) + "' AND SZ4.Z4_DATARQ <= '"  + DTOS(dDtaATe) + "' "
If cTip__ <> "X"
	cQry += " AND SZ4.Z4_TIPO = '" + cTip__ + "' "
EndIf
cQry += " AND SRA.RA_VALEREF <> '' "
//cQry += " AND SRA.RA_SINDICA IN ('10','11','  ') "
cQry += " AND SRA.RA_FILIAL = SZ4.Z4_FILIAL "
cQry += " AND SRA.RA_MAT = SZ4.Z4_MAT "
cQry += " AND SZ4.Z4_VALTOT > 0 "
cQry += " AND SRA.D_E_L_E_T_ <> '*' "
cQry += " AND SZ4.D_E_L_E_T_ <> '*' "
cQry += " GROUP BY SRA.RA_FILIAL, SRA.RA_XMATESP, SRA.RA_NOME,SRA.RA_CIC,SRA.RA_NASC,SRA.RA_SEXO "
cQry += " ORDER BY SRA.RA_FILIAL, SRA.RA_XMATESP "       
cQry := ChangeQuery(cQry)			
			
If Select("NEWSZ0") > 0
	dbSelectArea("NEWSZ0")
	dbCloseArea("NEWSZ0")
EndIf

TcQuery cQry new Alias "NEWSZ0"  

DbSelectArea("NEWSZ0")
DbGotop()	
While NEWSZ0->(!eof())

		cValor_ := ""

		cTxT := '%'+';'
		cTXT += StrTran(NEWSZ0->NOME,".","") +';'
		cTXT += NEWSZ0->CPF +';'
		cTXT += TRansform(STOD(NEWSZ0->NASCTO),"@R 99/99/9999") +';'		
		cTXT += NEWSZ0->SEXO +';'		

		cValor_ :=	TRansform(NEWSZ0->VALOR,"@R 9,999,999.99")
		
		cTXT +=   StrTran(cValor_,".",",") + ';'
		
		cTxT += "FI" + ';'
		cTXT += cEntrega + ';'
		cTXT += NEWSZ0->MATRICULA +';'
		cTxT += '%'+';'
		
		fWrite(nHandle,cTxT + CHR(13)+CHR(10))
		
		cTxT := ""                            
		lGera := .T.

NEWSZ0->(dbSkip())
EndDo
			
If Select("NEWSZ0") > 0
	dbSelectArea("NEWSZ0")
	dbCloseArea("NEWSZ0")
EndIf 

If lGera
	MsgAlert("Arquivo Gerado com Sucesso ! Caminho: " + cArq)
	FClose(nHandle)
Else
	MsgAlert("Nao existe dados para geracao do Arquivo !")   
	FClose(nHandle)
EndIf

RestArea(aArea)

Return