#Include 'Totvs.ch'
User Function ECOI005()

Local Area:=GetArea()
Local cret:=""
Local cTxtPagto:="Definir Texto Pgto"

If SC5->C5_FLUXLIC=='1' //PADRAO
	cTxtPagto:="License purchase"
	dbSelectArea("SE1")
	dbSetOrder(29)
ELSEIF SC5->C5_FLUXLIC$'2/3'
	cTxtPagto:="Payment done"
	dbSelectArea("SE1")
	dbSetOrder(30)
ELSEIF SC5->C5_FLUXLIC=='4'
	cTxtPagto:="Orcamento"
END

If !dbSeek(xfilial("SE1")+SC5->C5_NUM,.f.)
	RestArea(area)
	Return cRet
END

IF SE1->E1_VENCREA<dDataBase //vencido
	if SE1->E1_SALDO==0   
		cRet+=cTxtPagto
	Elseif SE1->E1_SALDO<>0
		cRet+="Waiting for late payment"
	END
Else
	if SE1->E1_SALDO==0
		cRet+=cTxtPagto
	Elseif SE1->E1_SALDO<>0
		cRet+="Awaiting payment"
	END
End
cRet+="-Due date:"+SE1->(DTOC(E1_VENCREA)+'-Tit:'+E1_PREFIXO+'-'+E1_NUM+'-'+	E1_PARCELA)

RestArea(area)

Return cRet
