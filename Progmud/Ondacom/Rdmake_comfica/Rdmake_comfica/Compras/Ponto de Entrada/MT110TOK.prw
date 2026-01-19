#include "rwmake.ch"
#include "topconn.ch"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : MT110TOK - ponto de Entrada para Gravar campos novos
<Data>		 : 16/08/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : Especificas
<Autor>		 : Henrique Martins - HD THINK --
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function MT110TOK()

	Local aArea := GetArea()
	Local nPosItem 		 := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_ITEM"})
	Local nPosEmail      := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_XEMAIL"})
	Local nPosTel        := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_XTEL"})
	Local nPosEndent     := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_XENDENT"})
	Local nPosCC 		 := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_CC"})
	Local nPosSolicit    := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_SOLICIT"})
	Local lRetVld        := .T.
	Local i := 0
	Local lJob      := IsBlind()

	If !lJob

//Vari·veis p˙blicas para obter o retorno do cÛdigo da solicitaÁ„o Fluig
//Public aRetorno := {}  
//Public cSolicitante := AllTrim(SC1->C1_SOLICIT) // Vari·vel P˙blica para armazenar o solicitante fora deste fonte
		If Empty(Alltrim(cTel))

			MsgAlert("Campo Telefone obrigatÛrio!!!")

			lRetVld := .F.

		Else
			//monta um array com os e-mails a serem enviados.
			For i := 1 To Len(aCols)
				aCols[i][nPosEmail]	 := AllTrim(cEmail)  //Esta declarada como publica no ponto de entrada MT110TEL
				aCols[i][nPosTel]	 := AllTrim(cTel)//Esta declarada como publica no ponto de entrada MT110TEL
				aCols[i][nPosEndent] := AllTrim(cEndent)
			Next i

		EndIf

	EndIf

	RestArea(aArea)

return lRetVld

