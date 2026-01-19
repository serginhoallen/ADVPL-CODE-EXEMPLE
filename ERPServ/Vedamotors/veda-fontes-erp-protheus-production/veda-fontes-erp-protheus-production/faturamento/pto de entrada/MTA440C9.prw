#Include "Protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA440C9  ºAutor  ³Fabricio Cargnin    º Data ³  08/03/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE após a criação da SC9 para preenchimento de campos espe- º±±
±±º          ³cíficos do cliente                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function MTA440C9
**********************
Local aArea 	:= getArea()
Local aSave		:= SaveArea1({"SC5","SC6","SF4"})
Local cLiber	:=""
Local cQuebra:=chr(13)+chr(10)
Local cSequen	:=""

SC5->(DBSetOrder(1))
SC6->(DBSetOrder(1))
SF4->(DBSetOrder(1))

SC5->(DBSeek(xFilial("SC5")+SC9->C9_PEDIDO))
SC6->(DBSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM)))
SF4->(DBSeek(xFilial("SF4")+SC6->C6_TES))

If Empty(SC9->C9_BLEST) .and. (SC5->C5_TIPO=="B".or.SC5->C5_TIPO=="D".or.FUNNAME()=="MATA310" .or. Funname()=="VEDTRAFL" .or. FunName()=="VEDTRAF2")   /// Definido que pedidos de beneficiamento ou devolução de compras não passam pelo processo de caixa
	cLiber	:="S"
Else
	If Subs(FUNNAME(),1,7)=="VEDX121"   /// Quando pedido é desmembrado (C9_AGREG) pela função MaLibDoFat chamada pelo VEDX121 é preciso bloquear o saldo que não foi separad no caixa e que vai compor o próximo lote (C9_AGREG).
		cLiber	:=cC9VDLIBES    
	Else
		If (SC5->C5_TIPO=="N" .and. SF4->F4_ESTOQUE=="S").or.(!Empty(SC9->C9_BLEST))
	        If !Empty(SC6->C6_VDLIBES)	/// Define se o produto realmente tinha estoque ou foi liberado temporariamente conforme regras do PCP (Ver MTA440L -> VEDXFUN)
				cLiber	:=SC6->C6_VDLIBES
		        Reclock("SC6",.F.)
		        SC6->C6_VDLIBES:=" "
		        SC6->(MSUnlock())
		    Else
				cLiber	:="N"  //// Por default bloqueia o produto obrigando a passar pelo processo VEDX121 (Separação Caixa)
			Endif	
		Else
			cLiber	:="S"  /// Quando pedido não é normal (devolução de compras por exemplo) não é preciso passar pelo processo de Caixa (VEDX121)
		Endif
	Endif
Endif

//  Apaga a sequencia sempre que a SC9 for recriada -> 31/07/2017

ZZ6->(DBSetOrder(2))  /// Pedido + Item

If ZZ6->(DBSeek(xFilial("ZZ6")+SC9->(C9_PEDIDO+C9_ITEM)))
	While ZZ6->(!Eof()).and.SC9->(C9_PEDIDO+C9_ITEM)==ZZ6->(ZZ6_NUMPED+ZZ6_ITEMPV)
	    Reclock("ZZ6",.F.)
	    zz6->(DBDelete())
	    ZZ6->(MSUnlock())
	    ZZ6->(DBSkip())
	End
Endif

Reclock("SC9",.F.)

SC9->C9_VDLIBES:=cLiber

If Subs(FUNNAME(),1,7)=="VEDX121"  
	SC9->C9_VDEXPST:="I"		/// No desmembramento do pedido mantém Status como Impresso
Endif

If Empty(SC9->C9_BLCRED).and.Empty(SC9->C9_VDUSRCR) /// Liberou o crédito pela primeira vez desse registro da SC9
	If Funname()$"//MATA410//MATA450//"
		SC9->C9_VDUSRCR:=cUserName
	Else
		SC9->C9_VDUSRCR:=SC5->C5_VDUSRCR
    Endif
Endif

SC9->(MSUnlock())


If !Empty(SC9->C9_VDUSRCR).and.Empty(SC5->C5_VDUSRCR)  //// Na primeira passagem da liberação de crédito registra na SC5
	Reclock("SC5",.F.)
	SC5->C5_VDUSRCR:=cUserName
	SC5->C5_VDCUSCR:=RetCodUsr()
	SC5->C5_VDOBSCR:=If(len(Alltrim(SC5->C5_VDOBSCR))>0,Alltrim(SC5->C5_VDOBSCR)+cQuebra,"")+cQuebra+"Liberado manualmente "+cQuebra+cUserName+"("+DTOC(DDATABASE)+")
	SC5->(MSUnlock())
ElseIf Empty(SC9->C9_VDUSRCR).and.!Empty(SC5->C5_VDUSRCR)  //// Na primeira passagem da SC9 quando o crédito já foi liberado e está sendo bloqueado registra na SC5
		Reclock("SC5",.F.)
		SC5->C5_VDUSRCR:=" "
		SC5->C5_VDCUSCR:=" "
		SC5->C5_VDOBSCR:=Alltrim(SC5->C5_VDOBSCR)+cQuebra+cQuebra+"Pedido Alterado "+cQuebra+cUserName+"("+DTOC(DDATABASE)+")
		SC5->(MSUnlock())
Endif


RestArea1(aSave)
RestArea(aArea)

Return
