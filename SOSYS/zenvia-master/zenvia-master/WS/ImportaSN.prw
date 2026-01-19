#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"



User function LerSn1()
Local cArq :=  ' '
Local aImport := {}


cArq := _abreArq()
aImport := readCSV(cArq)

For nAux := 1 to len(aImport)
    IF ! SN1->(DbSeek('06'+aImport[nAux][4]+aImport[nAux][5]))  
        SN1->(RecLock('SN1',.T.))
        SN1->N1_FILIAL := '06'
        SN1->N1_GRUPO  := aImport[nAux][2]
        SN1->N1_PATRIM := aImport[nAux][3]
        SN1->N1_CBASE  := aImport[nAux][4]
        SN1->N1_ITEM   := aImport[nAux][5]
        SN1->N1_AQUISI := stod(+substr(aImport[nAux][6],5,4)+substr(aImport[nAux][6],3,2)+substr(aImport[nAux][6],1,2))
        SN1->N1_QUANTD := val(aImport[nAux][7])
        SN1->N1_DESCRIC := substr(aImport[nAux][8] ,1,40)
        SN1->N1_NFISCAL := aImport[nAux][9]
        SN1->N1_STATUS  := aImport[nAux][10]
        SN1->N1_CALCPIS := aImport[nAux][11]
        SN1->N1_PENHORA := aImport[nAux][12]
        SN1->N1_TPAVP    :=  aImport[nAux][13]
        SN1->N1_MSFIL   :=  '0601'        
        SN1->(MsUnlock())
    ENDIF 

next 


return 


/// função que será usada pra importar a tabela SN3
user function LerSn3()
Local cArq :=  ' '
Local aImport := {}
cArq := _abreArq()
aImport := readCSV(cArq)

For nAux:= 1 to len (aImport)
	SN3->(RECLOCK('SN3',.T.))
	SN3->N3_FILIAL :='06'
	SN3->N3_CBASE  :=aImport[nAux][2]
	SN3->N3_ITEM   :=aImport[nAux][3]
	SN3->N3_TIPO   :=aImport[nAux][4]
	SN3->N3_HISTOR :=aImport[nAux][6]
	SN3->N3_TPSALDO:=aImport[nAux][7]
	SN3->N3_TPDEPR :=aImport[nAux][8]
	SN3->N3_CCONTAB:=aImport[nAux][09]
	SN3->N3_CUSTBEM:=aImport[nAux][10]
	SN3->N3_CDEPREC:=aImport[nAux][11]
	SN3->N3_CCUSTO :=aImport[nAux][12]
	SN3->N3_CCDEPR :=aImport[nAux][13]
	SN3->N3_DINDEPR:=stod(substr(aImport[nAux][14],5,4)+substr(aImport[nAux][14],3,2)+substr(aImport[nAux][14],1,2))
	SN3->N3_VORIG1 :=val(aImport[nAux][15])
	SN3->N3_TXDEPR :=aImport[nAux][16]
	SN3->N3_VRDBAL1:=val(aImport[nAux][17])
	SN3->N3_VRDMES1:=val(aImport[nAux][18])
	SN3->N3_VRDACM1:=val(aImport[nAux][19])
	SN3->N3_AQUISIC:=stod(+substr(aImport[nAux][20],5,4)+substr(aImport[nAux][20],3,2)+substr(aImport[nAux][20],1,2))
	SN3->N3_SUBCCON:=aImport[nAux][21]
	SN3->N3_SUBCDEP:=aImport[nAux][22]
	SN3->N3_FILORIG:=aImport[nAux][23]
	SN3->N3_QUANTD := 1	
	SN3->N3_RATEIO :='2' 
	SN3->N3_ATFCPR :='2'
	SN3->N3_INTP   :='2'


	SN3->(MSUNLOCK('SN3'))

next 


return 

//Função para usuário selecionar arquivo que serpa importado 

Static function _abreArq()
	
	Local cTipo    := "Modelo de Documentos(*.CSV)  |*.CSV | "
	Local _cRet    := cGetFile( cTipo , "Selecione o arquivo *.CSV" )
	_cRet := ALLTRIM( _cRet )
	cArquivo := _cRet 

Return( _cRet ) 


// Função que lê o arquivo e passa para array 
Static Function readCSV(cArquivo)
local aProd := {}
local _aCabec := {}
Local _aCabec2 := {}
Local aProd    := {}    
Local _aErros  := {}
Local _aArrayInfo := {}


// Abre o arquivo
nHandle := FT_FUse(cArquivo)

// Se houver erro de abertura abandona processamento
if nHandle = -1
    msgalert('Atenção arquivo invalido !!!!')
	return
endif

// Posiciona na primeria linha
FT_FGoTop()

// Retorna o número de linhas do arquivo
//nLast := FT_FLastRec()
//MsgAlert( nLast )
_nLin := 0
While !FT_FEOF()
	cLine  := FT_FReadLn() // Retorna a linha corrente
//	cLine  := strtran(cLine,";;"," ")//
//	cLine  := strtran(cLine,";0;"," ")
	aRet   := StrTokArr(cLine,";")
	_nLin++
	If Len(aRet) >= 1
			For _i:=1 to Len(aRet)
				If _i == 1  
					aAdd(aProd,{StrZero(Val(aRet[_i]),6)})
				Else
				 	aAdd(aProd[len(aProd)],aRet[_i])
				EndIf
			Next _i	

	EndIf
	// Pula para próxima linha
	FT_FSKIP()
End


// Fecha o Arquivo
FT_FUSE()


return aProd
