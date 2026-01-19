#INCLUDE "PROTHEUS.CH"

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT120ISC    บAutor  ณ Diego Bueno       บ Data ณ  28/09/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ O ponto se encontra no final da fun็ใo A120MovCampos que ้ บฑฑ
ฑฑบ          ณ reponsแvel por trazer as informa็๕es das solicita็๕es ou   บฑฑ
ฑฑบ          ณ contratos para o aCols do Pedido de compras, o ponto pode  บฑฑ
ฑฑบ          ณ ser usado para manipular o acols do pedido de compras para บฑฑ
ฑฑบ          ณ por exemplo gravar campos do usuario das SCs no pedido.    บฑฑ
ฑฑบ          ณ A fun็ใo A120MovCampos ้ utilizadas pelas duas dialogs de  บฑฑ
ฑฑบ          ณ carga das Solicita็๕es, a Solicita็ใo Inteira - Tecla F4   บฑฑ			      			                                  
ฑฑบ          ณ Fun็ใo A120PID e Solicita็ใo p item tecla F5 Fun็ใo A120F4.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA120                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MT120ISC()
	Local nPosGrp  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_APROV'})
	Local nPosNSC := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_NUMSC'})
	Local nPosISC := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_ITEMSC'})
	Local nPosTSC  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_XTPSOLI'})
	Local nI	   := 0

	if GetMv( "MV_XMT120I" , , .T.)

		For nI := 1 to Len(aCols)
			cTipoSC := u_C7XTPSOLI(aCols[nI,nPosNSC],aCols[nI,nPosISC])
			if cTipoSC <> ''
				aCols[nI,nPosTSC] := cTipoSC
			else
				aCols[nI,nPosTSC] := '1'
			endif

			if   !aCols[nI,Len(aHeader)+1] .And. nPosGrp > 0 .And. Empty(aCols[nI,nPosGrp])

				aCols[nI,nPosGrp] := SC1->C1_GRPAPRO

			endif

		Next

	endif


Return(NIL)