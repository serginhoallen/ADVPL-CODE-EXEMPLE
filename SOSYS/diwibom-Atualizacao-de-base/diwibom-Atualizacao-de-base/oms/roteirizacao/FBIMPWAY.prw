#INCLUDE "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"


User Function FBIMPWAY ()


cFile:= cGetFile("Arquivos CSV (*.CSV) |*csv|", "")

IF Empty(cFile)
	Return
Endif

Processa({|| Importa(cFile) ,"Importando lista de Clientes..."})

Return

RETURN


Static Function Importa(cFile)
  
FT_FUSE(cFile)
CursorWait()   
ProcRegua(FT_FLASTREC())


FT_FGOTOP()
_cConta := 1
While !FT_FEOF()
    
	IncProc()
	cLinha := FT_FReadLN()
	
	If !Empty(cLinha)
		_Ret := AltCli(STRTOKARR(cLinha, ';'))
		If !Empty(_Ret)
			_cErros += _Ret + _cFim	
		Endif      
		
	Endif	
	FT_FSKIP()
End
FT_FUSE()

CursorArrow()

Return


Static Function AltCli (aCampos)
Local Ret     := ""
Local _nTotal := 0  

vazio:=Empty(aCampos)

if vazio==.T.
	Return
endif
if Len (aCampos) < 11
	MsgAlert(Alltrim(aCampos[1]), "Linha incorreta")
	Return
Else

//way
/*_cCodCli :=  Alltrim(aCampos[1]) 
 _nLati  :=  val(strtran(Alltrim(aCampos[3]),',','.')) 
 _nLong  := val(strtran(Alltrim(aCampos[4]),',','.')) 
_cCodCli:= PADL (alltrim(_cCodCli),6,"0") 
*/

//paulo
 _cCodCli :=  Alltrim(aCampos[1]) 
 _nLati  :=  val(Alltrim(aCampos[10])) 
 _nLong  := val(Alltrim(aCampos[11])) 
                              
Endif

//000005;BIASOTTO S BAR;54;32911765;1;08:00;18:00;RUA DOS MOTORISTAS, 40,CENTRO,SAO MARCOS,RS;95190-000;-28.963692;-51.0715823
//000080;RESTAURANTE NOVO;54;32915220;1;08:00;18:00;AV VENANCIO AIRES, 575,CENTRO,SAO MARCOS,RS;95190-000;-28.9696767;-51.0644133
//000105;SUPERMERCADO DALZOTT;54;33441697;1;08:00;18:00;RUA DO COMERCIO, 1123,CENTRO,TAPEJARA,RS;99950-000;-28.0662959;-52.0098119



//Pesquisa SA1 com o _cCodCLi
DBSELECTAREA('SA1')
DBSETORDER(1)//A1_FILIAL+A1_COD+A1_LOJA
DbSeek(xFilial('SA1') + _cCodCli)

If Found()
	If SA1->A1_DLATI = 0 .or. SA1->A1_DLONG = 0
		If _nLati <> 0 .and. _nLong <> 0 
			RECLOCK("SA1",.F.)
				SA1->A1_DLATI := _nLati
				SA1->A1_DLONG := _nLong
			MsUnlock()	
		Endif
	Endif
Endif

Return