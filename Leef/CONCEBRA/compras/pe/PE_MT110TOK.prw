#INCLUDE "PROTHEUS.CH"

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT110TOK    บAutor  ณ Diego Bueno       บ Data ณ  27/09/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ O ponto se encontra no final da fun็ใo e deve ser utilizadoบฑฑ
ฑฑบ          ณ para valida็๕es especificas do usuario onde serแ controladaบฑฑ
ฑฑบ          ณ pelo retorno do ponto de entrada o qual se for.F.o processoบฑฑ
ฑฑบ          ณ serแ interrompido e se .T. serแ validado.                  บฑฑ
ฑฑบ          ณ			      			                                  บฑฑ
ฑฑบ          ณ Utilizado para obrigar o Centro de Custo.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA110                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MT110TOK()
	Local nPosCC   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_CC'})
	Local nPosConta:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_CONTA'})	
	Local nPosItem := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_ITEM'})	
	Local nPosProd := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_PRODUTO'})	
	Local nPosRat  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_RATEIO'})
	Local lRetorno := .T.
	Local nI	   := 0
	local lCCSCX := getmv("MV_XCCSCX",,.F.)

	if lCCSCX
		lRetorno := U_fVerSCX()
	endif

	if GetMv( "MV_XMT110T" , , .T.) 

		For nI := 1 to Len(aCols)


			if  aCols[nI,nPosRat] <> '1'

				if ! aCols[nI,Len(aHeader)+1] .And. nPosCC > 0 .And. nPosRat > 0 .And. nPosItem > 0 .And. nPosProd > 0 .And. Empty(aCols[nI,nPosCC]) 

					MsgInfo("Por favor informe o Centro de Custo do item " + AllTrim(aCols[nI,nPosItem]) + " - " + AllTrim(aCols[nI,nPosProd]) + " " + ;
					AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CENTRO DE CUSTO")

					lRetorno := .F.
					exit
				endif

				if ! aCols[nI,Len(aHeader)+1] .And. nPosConta > 0 .And. nPosRat > 0 .And. nPosItem > 0 .And. nPosProd > 0 .And. Empty(aCols[nI,nPosConta]) 

					MsgInfo("Por favor informe a Conta Contabil do item " + AllTrim(aCols[nI,nPosItem]) + " - " + AllTrim(aCols[nI,nPosProd]) + " " + ;
					AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CONTA CONTABIL")

					lRetorno := .F.
					exit
				endif

			endif
		Next

	endif
	
	
	
Return(lRetorno)