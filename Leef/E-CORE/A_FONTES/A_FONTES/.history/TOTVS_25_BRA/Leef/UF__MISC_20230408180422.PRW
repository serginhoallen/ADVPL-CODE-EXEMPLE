#include "protheus.ch"
User function OnlyNb(cVarTXT,campoM)
////////////////////////////////////////////////////////////////////////
// Função feita para somente usar nos Valid dos campo no dicionario   //
// cVarTXT - é a Variavel de memoria do campo  ex: M->E2_CBARRAS      //
// campoM  - é o nome do campo. Ex: "E2_CBARRAS"                      //
////////////////////////////////////////////////////////////////////////
Local cVarNum :=''
Local cVarCar := alltrim(cVarTXT)
Local nX := 0
Local xCampoM :=''
for nX:=1 to len(cVarCar)
    cVarNum+=iif(substr(cVarCar,nX,1)$"1234567890",substr(cVarCar,nX,1),'')
Next nX
xCampoM:="M->"+campoM
&xCampoM:=PadR(cVarNum, TamSX3(campoM)[01])
Return(.T.)
//  iif(Findfunction("U_OnlyNb"),U_OnlyNb(M->E2_CBARRAS,"E2_CBARRAS"),.T.)


user function Leefer()
return(('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) ))))






