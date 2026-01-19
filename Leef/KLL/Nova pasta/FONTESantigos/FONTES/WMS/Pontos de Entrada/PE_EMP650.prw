#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} EMP650
Ponto de Entrada para a gravação dos empenhos do Arm. 40
- Se C2_LOCAL == 40
- Todos os empenhos serão do armazém 40

@type function
@author Rafael Scheibler
@since 06/07/2019
@version P12.1.17

@return null
/*/

user function EMP650()

Local _cOP 		:= SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
Local _cLocal	:= SC2->C2_LOCAL
Local aAreaSB1 	:= SB1->(GetArea())
Local i

// Corrige o C2_LOCAL da OP, pois quando entra no primeiro loop SEQUEN = 001, empenhaos todos no 40
// mas produzimos no 20
//-------------------------------------------------------------------------------------------------
	IF SC2->C2_SEQUEN <> '001'
		Reclock("SC2",.f.)
			SC2->C2_LOCAL := SB1->B1_LOCPAD
		MSUNLOCK()
		_cLocal	:= SC2->C2_LOCAL
	ENDIF

	IF "KLLA650" $ FUNNAME() //AJUSTE DO EMPENHO CONFORME PESO - OPS DE CORTE EXCLUSIVAMENTE

		aCols[1,aScan(aHeader,{|x| AllTrim(x[2])=="D4_QUANT"})] := ZZE->ZZE_PESOIT //JA ESTOU POSICIONADO NO REGISTRO DA ZZE CORRETO

		RestArea(aAreaSB1)
		Return //Sai do Programa para nao interferir em mais nada!
	ENDIF

    IF _cLocal == "40" .AND. INCLUI

	nPosLoc	:= aScan(aHeader,{|x| AllTrim(x[2])=="D4_LOCAL"})
	nPosPrd	:= aScan(aHeader,{|x| AllTrim(x[2])=="G1_COMP"})

        For i:=1 to len(aCols)

		_cProduto := aCols[i,nPosPrd]

		//Verifica a Apropriacao
		DBSelectArea("SB1")
		DBSetOrder(1)
		DBSeek(xFilial("SB1")+_cProduto)

            IF SB1->B1_APROPRI == "I"
			aCols[i,nPosLoc] := "40" //Deve, obrigatoriamente ser empenhado no 40
            ELSE
			aCols[i,nPosLoc] := "40" //Deve, obrigatoriamente ser empenhado no 40
            ENDIF
		//Regra revista em 23/07/2019 - evita criação do SDC para o produto no 10
		//Exclui necessidade de "mover o empenho" ...

        Next i

    ENDIF

RestArea(aAreaSB1)

return
