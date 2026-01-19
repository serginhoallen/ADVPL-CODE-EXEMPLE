#Include 'Protheus.ch'
#Include 'TBICONN.ch'

User Function VEDF200()
*************************

local cNum      := ""
local aCab          := {}
local aItens        := {}
local nOpc          := 3      //3-Liquidação, 4-Reliquidacao, 5-Cancelamento da liquidação
local cFiltro    := ""
local cCond        := '000'    //Condicao de pagamento
Local Nx := 0
Local cPerg:="VEDF200"

Private lMsErroAuto    := .f.
Private INCLUI := .T.


fAjustSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	aItens        := {}
	
	//cNum := PADL(ALLTRIM(cDoc),TamSX3("E1_NUM")[1],'0')// Número do título de liquidação a ser gerado.
	
	SA1->(DBSetOrder(1))
	If SA1->(DBSeek(xFilial("SA1")+mv_par01+mv_par02))
		
		cNum := '999999'
		
		nValor:=295.44
		
		//Filtro do Usuário
		cFiltro := "E1_FILIAL=='"+xFilial("SE1")+"' .And. "
		cFiltro += "E1_CLIENTE=='"+mv_par01+"'.And. E1_LOJA =='"+mv_par02+"' .And. "
		cFiltro += "E1_SITUACA$'0FG' .And. E1_SALDO>0 .and. E1_VENCTO >=CTOD('"+DTOC(mv_par03)+"') .and. E1_VENCTO <=CTOD('"+DTOC(mv_par04)+"') .and.  E1_TIPO == 'NF ' .and."
		cFiltro += 'Empty(E1_NUMLIQ)'
		
		//Dados do cabeçalho
		aCab := { {"cCondicao" ,cCond    },;
		{"cNatureza" ,SA1->A1_NATUREZ  },;
		{"E1_TIPO"  ,"NF "    },;
		{"cCLIENTE"  ,mv_par01  },;
		{"nMoeda"    ,1      },;
		{"cLOJA"    ,mv_par02        } }
		
		//Títulos
		aAdd(aItens,{ {"E1_PREFIXO"  ,"NA "    },;//Prefixo
		{"E1_BCOCHQ"      ,""        },;//Banco
		{"E1_AGECHQ"        ,""        },;//Agencia
		{"E1_CTACHQ"        ,""      },;//Conta
		{"E1_NUM"          ,cNum      },;//Nro. cheque (dará origem ao numero do titulo)
		{"E1_EMITCHQ"    ,"EXECAUTO"    },;//Emitente do cheque
		{"E1_VENCTO"      ,dDataBase      },;//Data boa
		{"E1_VLCRUZ"        ,nValor   },;//Valor do cheque/titulo
		{"E1_PARCELA"    ,'1'        },;//Parcela
		{"E1_ACRESC"    ,0        },;//Acrescimo
		{"E1_DECRESC"    ,0        }})//Decrescimo

/*		
		aAdd(aItens,{ {"E1_PREFIXO"  ,"NA "    },;//Prefixo
		{"E1_BCOCHQ"      ,"347"        },;//Banco
		{"E1_AGECHQ"        ,"7992 "        },;//Agencia
		{"E1_CTACHQ"        ,"79921     "      },;//Conta
		{"E1_NUM"          ,cNum      },;//Nro. cheque (dará origem ao numero do titulo)
		{"E1_EMITCHQ"    ,"EXECAUTO"    },;//Emitente do cheque
		{"E1_VENCTO"      ,DATE()+30      },;//Data boa
		{"E1_VLCRUZ"        ,300    },;//Valor do cheque/titulo
		{"E1_PARCELA"    ,'2'        },;//Parcela
		{"E1_ACRESC"    ,0        },;//Acrescimo
		{"E1_DECRESC"    ,0        }})//Decrescimo
		
		aAdd(aItens,{ {"E1_PREFIXO"  ,"NA "    },;//Prefixo
		{"E1_BCOCHQ"      ,"347"        },;//Banco
		{"E1_AGECHQ"        ,"7992 "        },;//Agencia
		{"E1_CTACHQ"        ,"79921     "      },;//Conta
		{"E1_NUM"          ,cNum      },;//Nro. cheque (dará origem ao numero do titulo)
		{"E1_EMITCHQ"    ,"EXECAUTO"    },;//Emitente do cheque
		{"E1_VENCTO"      ,DATE()+60      },;//Data boa
		{"E1_VLCRUZ"        ,400    },;//Valor do cheque/titulo
		{"E1_PARCELA"    ,'3'        },;//Parcela
		{"E1_ACRESC"    ,0        },;//Acrescimo
		{"E1_DECRESC"    ,0        }})//Decrescimo
*/		

		FINA460(, aCab, aItens, nOpc, cFiltro)  //Inclusao
		conout("Incluído o registro: com sucesso")
		
		If !lMsErroAuto
			conout("Processo executado com sucesso")
		Else
			conout(oemToAnsi("Erro durante a execução"))
			mostraErro()
		EndIf

	Endif
Endif

return



Static Function fAjustSX1(cPerg)
********************************

u_xPutSx1(cPerg,"01","Cliente"				,"","","mv_ch1","C",06,0,1,"G","","SA1"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Cliente"},{""},{""})
u_xPutSx1(cPerg,"02","Loja"				,"","","mv_ch2","C",02,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Loja"},{""},{""})
u_xPutSx1(cPerg,"03","Dt.Vencimento De"	,"","","mv_ch3","D",08,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Dt.de Producao para OPs de PI"},{""},{""})
u_xPutSx1(cPerg,"04","Dt.Vencimento Ate"	,"","","mv_ch4","D",08,0,1,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Dt.de Producao para OPs de PA"},{""},{""})

Return
