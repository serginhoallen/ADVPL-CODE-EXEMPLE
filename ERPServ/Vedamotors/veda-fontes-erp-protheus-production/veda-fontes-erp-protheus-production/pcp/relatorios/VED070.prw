#include "rwmake.ch"

User Function VED070

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED070    บ Autor ณ Percio Oliveira    บ Data ณ  03/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria modelo de impressao de etiquetas da embalagem         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PCP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                 
       
	Private cPerg:="VED070"
	
	ValidPerg()
	Pergunte(cPerg,.T.) 
	
	dbSelectArea("SC2")
	dbSetOrder(1)
	dbSeek(xFilial("SC2")+mv_par01)
	cOp:=SC2->C2_NUM
	cProduto:=SC2->C2_PRODUTO
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cProduto)
	cLoc:="Loc "+AllTrim(SB1->B1_LOCFIS)
	cQtd:=STRZERO(SB1->B1_QE,5)
	cCodBar:=AllTrim(SB1->B1_CODBAR)
	If mv_par02 == 4
		cDesc:="Descricao"
		cDescOp:="O.P. Num" 
		cDesc1:=SB1->B1_DESC
		cDProd:="Data Producao"
	Else  
		cDesc:="Suitable for"
		cDescOp:="F.O. Num"	
		cDProd:="Production Date"
		If mv_par02==1 
			cDesc1:=SB1->B1_DESING	
		ElseIf mv_par02==2 
			cDesc1:=SB1->B1_DESESP
		Else   
			cDesc1:=SB1->B1_DESITA
		EndIf	
	Endif     
	cDesc2:=""
	cDesc3:=""
	If len(cDesc1)>=35
		cDesc2:=AllTrim(Substr(cDesc1,35,34))
	EndIf
	If len(cDesc1)>=69
		cDesc3:=AllTrim(Substr(cDesc1,69,32))
	EndIf 
	cDesc1:=AllTrim(Substr(cDesc1,1,34))	
 	        
	//cBuffer := SPACE(40000)
 	//nInfile := FOPEN("c:\X.ciff")
  	nOutfile := FCREATE("c:\result.txt")
    //lDone := .F.    
    
    FT_FUSE("c:\modelo.txt")
	FT_FGOTOP()

    While !FT_FEOF()    
    //DO WHILE !lDone
		//nBytesRead := FREAD(nInfile, @cBuffer, 40000) 
		cBuffer := FT_FREADLN() 
		//cBuffer:=Substitui(cBuffer,"1",cOp) 
		cBuffer := StrTran(cBuffer, "CDATA[op]", "CDATA["+cOp+"]")	 
		FWRITE(nOutfile, cBuffer, len(cBuffer)) 		
		FT_FSKIP()
	ENDDO     
	FT_FUSE()     
	//FCLOSE(nInfile)
	FCLOSE(nOutfile)

Return    

Static Function Substitui(cString, cAnt, cDepois)
Local i            
	For I:=1 To len(cString)
		If Substr(cString, I, 1) == "%" .AND. AllTrim(SubStr(cString, I+12,2))==cAnt
			cString:=Substr(cString,1,I-1)+cDepois+Substr(cString,I+9,len(cString))
		EndIf
	Next

Return cString

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVALIDPERG บ Autor ณ AP5 IDE            บ Data ณ  16/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

aAdd(aRegs,{cPerg,"01","Nr.O.Produ็ใo"	,"","","mv_ch1","C",11,0,0,"G","","mv_par01",""           ,"","","","",""            ,"","","","",""        ,"","","","",""         ,"","","","","","","","","SC2"   })
aAdd(aRegs,{cPerg,"02","Imp.Idioma"   	,"","","mv_ch2","N",01,1,0,"C","","mv_par02","Ingles"     ,"","","","","Espanhol"    ,"","","","","Italiano","","","","","Portugues","","","","","","","","",""   })

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
