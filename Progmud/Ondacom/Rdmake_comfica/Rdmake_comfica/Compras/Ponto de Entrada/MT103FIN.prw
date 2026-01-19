#Include "Rwmake.ch"
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

/*/f
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : MT103FIN - Ponto de Entrada para incluir no menu rotina (MATA103)
<Data>		 : 06/12/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function MT103FIN()

	Local aLocHead := PARAMIXB[1]      // aHeader do getdados apresentado no folter Financeiro.
	Local aLocCols := PARAMIXB[2]      // aCols do getdados apresentado no folter Financeiro.
	Local lLocRet  := PARAMIXB[3]      // Flag de validaÁıes anteriores padrıes do sistema.
	Local nPosVcto := aScan(aLocHead,{|x| AllTrim(x[2]) == "E2_VENCTO"})
	Local nPosTes  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"})
    Local cTesDup  := "N"

// Caso este flag esteja como .T., todas as validaÁıes                                   
// anteriores foram aceitas com sucesso, no contr·rio, .F.                                    
// indica que alguma validaÁ„o anterior N√O foi aceita.

	cTesDup := Alltrim(POSICIONE("SF4",1,xFilial("SF4")+aCols[1][nPosTes],"F4_DUPLIC"))

	If aLocCols[1][nPosVcto] < date() .AND. cTesDup == "S"

		Alert('Somente ser· permitido notas fiscais com vencimentos superiores a data de hoje."Aba Duplicatas"')
		lLocRet := .F.

	EndIf

Return(lLocRet)
