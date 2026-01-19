#INCLUDE "TOTVS.CH"


/*/
{Protheus.doc} M460QRY
Filtro de Modalidades e Pedidos com RA.

@description
Ponto de entrada, filtra modalidades e pedidos com RAs antes de Preparar a NF de Saída.

@author Marcos Vieira
@since 25/02/2023

@country Brasil
@language Português

@type Function 
@table 
	SC9 - Pedidos Liberados
    SC5 - Pedidos de Venda
/*/
User Function M460QRY()


	Public cQuery   := ParamIXB[1] //Consulta padrão do inicio do processo de Faturamento
	Public cCodQry  := ParamIXB[2] //Consulta padrão do inicio do processo de Faturamento


	_fCriaSX1() //Cria os parametros de Filtro Modalidade e RA

	If Alltrim( Funname() ) <> "AD0079"
		//tenho que ter 2 parametros sempre (modalidade e ra)
		iF !Empty(cQuery)
			If mv_par19 == 1
				cQuery += " AND SC9.C9_XMODALI = 'REE' " 
			ElseIf mv_par19 == 2
				cQuery += " AND SC9.C9_XMODALI = 'RH' "
			Else
				cQuery := cQuery
			EndIf
		EndIf
	EndIf

Return(cQuery)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RRICFG001 ºAutor  ³Microsiga           º Data ³  06/05/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _fCriaSX1()

Local nY, nX
Local aRegs     	:= {}
Local nSX1Order 	:= SX1->(IndexOrd())
Local cPerg 		:= Padr("MT461A",10) //MT461A - grupo de perguntas do padrão (acrescentado campos para o Filtro)

SX1->(dbSetOrder(1))

	/*
				grupo ,ordem,pergunt          ,perg spa       ,perg eng        , variav ,tipo ,tam,dec,pres,gsc,valid                      ,var01     ,def01    ,defspa01 ,defeng01 ,cnt01,var02,def02       ,defspa02  ,defeng02  ,cnt02,var03,def03        ,defspa03     ,defeng03     ,cnt03 ,var04,def04                ,defspa04,defeng04,cnt04,var05,def05              ,defspa05,defeng05,cnt05,f3   ,"","","",""
	*/
	aAdd(aRegs,{cPerg  ,"19" ,"Modalidade Pedido","             ","              ","mv_chj","C"  ,01 ,00 ,0  ,"C" ,""                      ,"mv_par19","REE"    ,""      ,""       ,""   ,""   ,"RH"        ,""        ,""        ,""   ,""   ,"Ambos"    ,""           ,""           ,""      ,""   ,/*"NF Entrada"*/""   ,""      ,""      ,""   ,""   ,/*"NF Saida"*/""   ,""      ,""      ,""   ,""   ,"","","",""  })
	aAdd(aRegs,{cPerg  ,"20" ,"Consid.RA?       ","             ","              ","mv_chk","C"  ,01 ,00 ,0  ,"C" ,""                      ,"mv_par20","Sim"    ,""      ,""       ,""   ,""   ,"Nao"       ,""        ,""        ,""   ,""   ,""         ,""           ,""           ,""      ,""   ,""                   ,""      ,""      ,""   ,""   ,""                 ,""      ,""      ,""   ,""   ,"","","",""  })

	For nX := 1 to Len(aRegs)
		If !SX1->(dbSeek(cPerg+aRegs[nX,2]))
			RecLock('SX1',.T.)
			For nY:=1 to FCount()
				If nY <= Len(aRegs[nX])
					SX1->(FieldPut(nY,aRegs[nX,nY]))
				Endif
			Next nY
			MsUnlock()
		Endif
	Next nX

	SX1->(dbSetOrder(nSX1Order))


pergunte(cperg,.F.)

Return()
