#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"  
#include "protheus.ch" 
#include "prconst.ch"
#INCLUDE "FILEIO.CH"

User Function VED088
 

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณVED088 บ Autor ณ Toni_ED               บ Data ณ  08/11/11   บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณ  Programa exporta็ใo de arquivo txt/xml para impressora    บฑฑ
//ฑฑบ          ณ                                         		            บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ SigaPCP                                                    บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

Private cPerg  := "VED088"   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ValidPerg()

bT:=.F.
While !bT
	If Pergunte(cPerg,.T.)
		_Eti()  
	Else
		bT:=.T.
	Endif      
EndDo
Return
//************************************************************************


Static Function _Eti()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE CRLF CHR(13)+CHR(10) 	// FINAL DE LINHA 
Local cPath := "c:\etiquetas\"
Local cArq := "EtiquetaSIGA.itf"
Local cTexto 
Local cProduto := Space(15)        
nCGen := 50  //COMPRIMENTO DAS ORIENTAวีES GENERICAS
nCDes := 39  //COMPRIMENTO DAS DESCRIวีES / APLICAวรO


//****** CARGA DAS VARIมVEIS ************************************************************************************************
//************** SETANDO PRODUTO PARA O PARAMETRO MV_PAR02 *****************************
If mv_par01 <> ''
	DbSelectArea("SC2")
	DbSetOrder(1)
	if DbSeek(xFilial("SC2")+MV_PAR01)
		cProduto := SC2->C2_PRODUTO
		cPedido  := SC2->C2_PEDV2
	ElseIf alltrim(cProduto) = '' .or. Empty(alltrim(cProduto))
		msgbox ("OP em branco ou invalida", "Etiquetas")
		return
	endif
endif
//************** SETANDO DESCRIวีES, APLICAวรO DE SB1 **********************************
dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SB1")+cProduto,.T.)
	cDescP 	:= ALLTRIM(SUBSTR(SB1->B1_DSCP1,01,nCDes))  +space(nCDes-len(alltrim(SUBSTR(SB1->B1_DSCP1,001,nCDes))))
	cDescE 	:= ALLTRIM(SUBSTR(SB1->B1_DSCESP1,01,nCDes))+space(nCDes-len(alltrim(SUBSTR(SB1->B1_DSCESP1,001,nCDes))))
	cDescI 	:= ALLTRIM(SUBSTR(SB1->B1_DSCIN1,01,nCDes)) +space(nCDes-len(alltrim(SUBSTR(SB1->B1_DSCIN1,001,nCDes))))
	cDescT 	:= ALLTRIM(SUBSTR(SB1->B1_DESITA,01,nCDes)) +space(nCDes-len(alltrim(SUBSTR(SB1->B1_DESITA,001,nCDes))))
	cAplica	:= SB1->B1_APLIC
	cLocfi 	:= SubStr(SB1->B1_LOCFIS,1,10)
	cUM 	:= SB1->B1_UM
	cCODIGO	:= ALLTRIM(SB1->B1_COD)
	CCODBAR	:= ALLTRIM(SB1->B1_CODBAR)
	CFABRIC := ALLTRIM(SB1->B1_FABRIC)
	cQEMB   := SB1->B1_QE 
	cB1GRU	:= SB1->B1_GRVENDA
Endif

dbSelectArea("SZV")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SZV")+cB1GRU,.T.)
	cGenerica := SZV->ZV_GEN01 + SZV->ZV_GEN02 + SZV->ZV_GEN03 + SZV->ZV_GEN04 + SZV->ZV_GEN05 + SZV->ZV_GEN06
EndIf 

cApli01 := ALLTRIM(SUBSTR(cAplica,001,nCDes))+space(nCDes-len(alltrim(SUBSTR(cAplica,001,nCDes)))) 
cApli02 := ALLTRIM(SUBSTR(cAplica,(1+(nCDes*1)),nCDes))+space(nCDes-len(alltrim(SUBSTR(cAplica,(1+(nCDes*1)),nCDes)))) 
cApli03 := ALLTRIM(SUBSTR(cAplica,(1+(nCDes*2)),nCDes))+space(nCDes-len(alltrim(SUBSTR(cAplica,(1+(nCDes*2)),nCDes)))) 

cGEN01  := ALLTRIM(SUBSTR(cGenerica,001,nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,001,nCGen))))
cGEN02  := ALLTRIM(SUBSTR(cGenerica,(1+(nCGen*1)),nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,(1+(nCGen*1)),nCGen))))
cGEN03  := ALLTRIM(SUBSTR(cGenerica,(1+(nCGen*2)),nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,(1+(nCGen*2)),nCGen))))
cGEN04  := ALLTRIM(SUBSTR(cGenerica,(1+(nCGen*3)),nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,(1+(nCGen*3)),nCGen))))
cGEN05  := ALLTRIM(SUBSTR(cGenerica,(1+(nCGen*4)),nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,(1+(nCGen*4)),nCGen))))
cGEN06  := ALLTRIM(SUBSTR(cGenerica,(1+(nCGen*5)),nCGen))+space(nCGen-len(alltrim(SUBSTR(cGenerica,(1+(nCGen*5)),nCGen))))

//**************************************************************************************
arq02 := MemoRead(cPath+"02.txt")
arq03 := MemoRead(cPath+"03.txt")
arq04 := MemoRead(cPath+"04.txt")
arq05 := MemoRead(cPath+"05.txt")
arq06 := MemoRead(cPath+"06.txt")
arq07 := MemoRead(cPath+"07.txt")
arq08 := MemoRead(cPath+"08.txt")
arq09 := MemoRead(cPath+"09.txt")
arq99 := MemoRead(cPath+"99.txt")

cTexto01 := "Made in Brazil"
//cTexto02 := "LOC: "
cTexto03 := " OP: "
cTexto04 := "Qtd: "
cTexto05 := "Data"     
cTexto06 := "Hora"

cTexto := MemoRead(cPath+"01.txt")
cTexto := cTexto +cDescP+CRLF +cDescE+CRLF +cDescI+CRLF 
cTexto := cTexto +cApli01+CRLF +cApli02+CRLF +cApli03 +Arq02
cTexto := cTexto +cProduto +Arq03
cTexto := cTexto +cTexto01 +Arq04
cTexto := cTexto +cLocfi  
cTexto := cTexto +cTexto03 +mv_par01 +Arq05
cTexto := cTexto +cCodBar +Arq06
cTexto := cTexto +cTexto04 +StrZero(cQEMB,5)+ " "  +cUM +Arq07
cTexto := cTexto +cTexto05 +CRLF+cTexto06 +Arq08
cTexto := cTexto +cGen01 +CRLF 
cTexto := cTexto +cGen02 +CRLF
cTexto := cTexto +cGen03 +CRLF
cTexto := cTexto +cGen04 +CRLF
cTexto := cTexto +cGen05 +CRLF 
cTexto := cTexto +cGen06 +Arq09

/*
-01: pt + esp + en + ap01/02/03 + 
-02: VE0500100201P
-03: Made in Brazil
-04: LOC: H-7-7
     OP: 22871901001
-05: VE0500100201P
-06: Qtd:  00001 UN
-07: genericos
-08: fim
*/
//cTexto := cTexto+ CRLF +"funcionou!" 
//cTexto := cTexto+ CRLF +cProduto+CRLF+cDescP+CRLF+cDescA+CRLF+cCodBar

/*
nHandle := fopen(cPath+cArq , FO_READWRITE + FO_SHARED )
cString := ""
FRead( nHandle, cString, 10 ) // L๊ os primeiros 10 bytes do arquivo
MsgAlert( cString )   


// Abre o arquivo
nHandle := fopen(cPath+cArq, FO_READWRITE + FO_SHARED )
if nHandle == -1   
   MsgStop('Erro de abertura : FERROR '+str(ferror(),4))
Else   
   FSeek(nHandle, 0, FS_END) // Posiciona no fim do arquivo
   FWRITE(nHandle, cTexto, len(cTexto)) // Insere texto no arquivo
   fclose(nHandle) // Fecha arquivo
   MsgAlert('Concluํdo')
Endif

*/

MemoWrite(cPath+cArq,cTexto)  
MsgBox("Arquivo gerado","Etiquetas")

Return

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

aAdd(aRegs,{cPerg,"01","Ordem Produ็ใo"	,"","","mv_ch1","C",11,0,0,"G","","mv_par01",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})
aAdd(aRegs,{cPerg,"02","Impressora "	,"","","mv_ch2","N",01,0,0,"C","","mv_par02","Normal"	,"","","","","Outras"		,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})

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