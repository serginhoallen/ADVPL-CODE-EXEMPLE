#INCLUDE "MATR550.CH" 
#INCLUDE "Protheus.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MATR550  ³ Autor ³ Marco Bianchi         ³ Data ³ 05/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Notas Fiscais                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function dw_pedft()

Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	u_dw_pedR3()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Marco Bianchi         ³ Data ³05/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport,oSintetico,oItens,oItensD1,oItenSC6,oCabec,oCabecF1,oCabecC5_,oTotDia
Local cAliasQry := GetNextAlias()
Local cNota 	:= ""
Local cSerie 	:= ""
Local nAcN1  	:= 0, nAcN2 := 0, nAcN3 := 0, nAcN4 := 0, nAcN5 := 0, nAcN6 := 0, nVlrISS := 0, nFretAut := 0
Local cCod		:= ""
Local cDesc		:= ""
Local cPedido	:= ""
Local cItem		:= ""
Local cRemito	:= ""
Local cItemrem	:= ""

Local nQuant	:= 0
Local nPrcVen	:= 0
Local cLocal	:= ""
Local cCF		:= ""
Local cTes		:= ""

Local cItemPV	:= ""
Local nValIPI	:= 0
Local nValIcm	:= 0
Local nValISS	:= 0
Local nDesAces	:= 0
Local nTotGer	:= 0

// Variaveis Base Localizacao
Local cCliente 		:= ""
Local cLoja			:= ""
Local cNome			:= ""
Local dEmissao 		:= CTOD("  /  /  ")
Local cTipo    		:= ""
Local nAcD1			:= 0
Local nAcD2			:= 0
Local nAcDImpInc	:= 0
Local nAcDImpNoInc	:= 0
Local nAcD3			:= 0
Local nAcD4       	:= 0
Local nAcD5       	:= 0
Local nAcD6       	:= 0
Local nAcD7       	:= 0
Local nTotal 		:= 0
Local nImpInc 		:= 0
Local nImpnoInc 	:= 0
Local nTotcImp  	:= 0

Local nAcG1			:= 0
Local nAcG2			:= 0
Local nAcGImpInc	:= 0
Local nAcGImpNoInc	:= 0
Local nAcG3			:= 0
Local nTotNeto		:= 0
Local nTotNetGer	:= 0
Local nIPIDesp 		:= 0
Local nICMDesp 		:= 0

Local nAcImpInc  	:= 0
Local nAcImpNoInc	:= 0

Local nTotDia		:= 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("MATR550W",STR0030,"MTR550P9R1", {|oReport| ReportPrint(oReport,cAliasQry,oSintetico,oItens,oItensD1,oItenSC6,oCabec,oCabecF1,oCabecC5_,oTotDia)},STR0031)  // "Relacao de Notas Fiscais"###"Este programa ira emitir a relacao de notas fiscais."
oReport:SetLandscape(.T.) 

Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"

	// Sintetico
	oSintetico := TRSection():New(oReport,STR0055,{"SC5","SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oSintetico:SetTotalInLine(.F.)
	TRCell():New(oSintetico,"CNOTA"		,/*Tabela*/,RetTitle("C6_NUM")		,PesqPict("SC6","C6_NUM")		,TamSX3("C6_NUM")[1]	,/*lPixel*/,{|| cNota })
	TRCell():New(oSintetico,"CSERIE"	,/*Tabela*/,RetTitle("C6_SERIE")	,PesqPict("SC6","C6_SERIE")		,TamSX3("C6_SERIE")[1]	,/*lPixel*/,{|| cSerie })
	TRCell():New(oSintetico,"NACN1"		,/*Tabela*/,RetTitle("C6_QTDVEN")	,PesqPict("SC6","C6_QTDVEN")		,TamSX3("C6_QTDVEN")[1]	,/*lPixel*/,{|| nAcN1 },,,"RIGHT")
	TRCell():New(oSintetico,"NACN2"		,/*Tabela*/,STR0039					,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR")[1]	,/*lPixel*/,{|| nAcN2 },,,"RIGHT")
	TRCell():New(oSintetico,"NACN5"		,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5")[1]	,/*lPixel*/,{|| nAcN5 },,,"RIGHT")
	TRCell():New(oSintetico,"NACN4"		,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5")[1]	,/*lPixel*/,{|| nAcN4 },,,"RIGHT")
	TRCell():New(oSintetico,"NVLRISS"	,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5")[1]	,/*lPixel*/,{|| nVlrISS },,,"RIGHT")
	TRCell():New(oSintetico,"NDESPACES"	,/*Tabela*/,STR0032					,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR")[1]	,/*lPixel*/,{|| nAcN3+nFretAut },,,"RIGHT")
	TRCell():New(oSintetico,"NACN6"		,/*Tabela*/,STR0033					,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR")[1]	,/*lPixel*/,{|| nAcN6 },,,"RIGHT")



    // Analitico
	oCabec := TRSection():New(oReport,STR0056,{"SC5","SC6","SA1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oCabec:SetTotalInLine(.F.)
	TRCell():New(oCabec,"C5_CLIENTE"	,/*Tabela*/,RetTitle("C5_CLIENTE")	,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Substr(cCliente,1,6) })
	TRCell():New(oCabec,"C5_LOJA"		,/*Tabela*/,RetTitle("C5_LOJA")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cLoja})
	TRCell():New(oCabec,"A1_NOME"		,/*Tabela*/,RetTitle("A1_NOME")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cNome})
	TRCell():New(oCabec,"C5_EMISSAO"	,/*Tabela*/,RetTitle("C5_EMISSAO")	,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  dEmissao})
	TRCell():New(oCabec,"C5_TIPO"		,/*Tabela*/,RetTitle("C5_TIPO")		,/*Picture*/,/*Tamanho*/,/*lPixel*/,{||  cTipo })

	oItens := TRSection():New(oCabec,STR0057,{"SC5","SC6","SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oItens:SetTotalInLine(.F.)
	TRCell():New(oItens,"CCOD"			,/*Tabela*/,STR0035,/*Picture*/					,TamSX3("C6_COD"	)[1]	,/*lPixel*/,{|| cCod			})
	TRCell():New(oItens,"CDESC"			,/*Tabela*/,STR0036,/*Picture*/					,TamSX3("B1_DESC"	)[1]	,/*lPixel*/,{|| cDesc			})
	TRCell():New(oItens,"NQUANT"		,/*Tabela*/,STR0037,PesqPict("SC6","C6_QTDVEN")	,TamSX3("C6_QTDVEN"	)[1]	,/*lPixel*/,{|| nQuant			},,,"RIGHT")
	TRCell():New(oItens,"NPRCVEN"		,/*Tabela*/,STR0038,PesqPict("SC6","C6_PRCVEN")	,TamSX3("C6_PRCVEN"	)[1]	,/*lPixel*/,{|| nPrcVen			},,,"RIGHT")
	TRCell():New(oItens,"NTOTAL"		,/*Tabela*/,STR0039,PesqPict("SC6","C6_VALOR")	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotal			},,,"RIGHT")
	TRCell():New(oItens,"CLOCAL"		,/*Tabela*/,STR0040,PesqPict("SC6","C6_LOCAL") ,TamSX3("C6_LOCAL"  )[1]	,/*lPixel*/,{|| cLocal			})
	TRCell():New(oItens,"CCF"			,/*Tabela*/,STR0041,PesqPict("SC6","C6_CF")    ,TamSX3("C6_CF" 	)[1]	,/*lPixel*/,{|| cCF				})
	TRCell():New(oItens,"CTES"	  		,/*Tabela*/,STR0042,PesqPict("SC6","C6_TES")   ,TamSX3("C6_TES"    )[1]	,/*lPixel*/,{|| cTes			})
	TRCell():New(oItens,"CPEDIDO"		,/*Tabela*/,STR0043,PesqPict("SC6","C6_NUM"),TamSX3("C6_NUM" )[1]	,/*lPixel*/,{|| cPedido			})
	TRCell():New(oItens,"CITEMPV"		,/*Tabela*/,STR0044,PesqPict("SC6","C6_ITEM"),TamSX3("C6_ITEM"	)[1]	,/*lPixel*/,{|| cItemPV			})
	TRCell():New(oItens,"NVALIPI"		,/*Tabela*/,STR0045,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,{|| nValIpi			},,,"RIGHT")
	TRCell():New(oItens,"NVALICM"		,/*Tabela*/,STR0046,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,{|| nValIcm			},,,"RIGHT")
	TRCell():New(oItens,"NVALISS"		,/*Tabela*/,STR0047,PesqPict("SC6","C6_COMIS5")	,TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,{|| nVlrISS			},,,"RIGHT")
	TRCell():New(oItens,"NDESACES"		,/*Tabela*/,STR0032,PesqPict("SC6","C6_VALOR")	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nAcN3			},,,"RIGHT")
	TRCell():New(oItens,"NACN6"			,/*Tabela*/,STR0033,PesqPict("SC6","C6_VALOR")	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nAcN6			},,,"RIGHT")



	// Totalizador por dia
	oTotDia := TRSection():New(oReport,STR0058,{"SC5","SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oTotDia:SetTotalInLine(.F.)
	TRCell():New(oTotDia,"CCOD"			,/*Tabela*/,STR0035,/*Picture*/						,TamSX3("C6_COD"	)[1]		,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CDESC"		,/*Tabela*/,STR0036,/*Picture*/						,TamSX3("B1_DESC"	)[1]		,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"NACD1"		,/*Tabela*/,STR0037,PesqPict("SC6","C6_QTDVEN")		,TamSX3("C6_QTDVEN"	)[1]		,/*lPixel*/,{|| nAcD1 },,,"RIGHT"							)
	TRCell():New(oTotDia,"NPRCVEN"		,/*Tabela*/,STR0038,/*Picture*/						,TamSX3("C6_PRCVEN"	)[1]			  		,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT"	)
	TRCell():New(oTotDia,"NACD2"		,/*Tabela*/,STR0039,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR"	)[1]		,/*lPixel*/,{|| nAcD2 },,,"RIGHT"							)
	TRCell():New(oTotDia,"CLOCAL"		,/*Tabela*/,STR0040,/*Picture*/						,TamSX3("C6_LOCAL"  )[1]					,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CCF"			,/*Tabela*/,STR0041,/*Picture*/						,TamSX3("C6_CF"  )[1]					,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CTES"	  		,/*Tabela*/,STR0042,/*Picture*/						,TamSX3("C6_TES"  )[1]					,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CPEDIDO"		,/*Tabela*/,STR0043,/*Picture*/						,TamSX3("C6_NUM"  )[1]					,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CITEMPV"		,/*Tabela*/,STR0044,/*Picture*/						,TamSX3("C6_ITEM"  )[1]					,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"NACD5"		,/*Tabela*/,STR0045,PesqPict("SC6","C6_COMIS5")		,TamSX3("C6_COMIS5"	)[1]		,/*lPixel*/,{|| nAcD5 },,,"RIGHT"				)
	TRCell():New(oTotDia,"NACD4"		,/*Tabela*/,STR0046,PesqPict("SC6","C6_COMIS5")		,TamSX3("C6_COMIS5"	)[1]		,/*lPixel*/,{|| nAcD4 },,,"RIGHT"				)
	TRCell():New(oTotDia,"NACD7"		,/*Tabela*/,STR0047,PesqPict("SC6","C6_COMIS5")		,TamSX3("C6_COMIS5"	)[1]		,/*lPixel*/,{|| nAcD7 },,,"RIGHT"				)	
	TRCell():New(oTotDia,"NACD3"		,/*Tabela*/,STR0032,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR"	)[1]		,/*lPixel*/,{|| nAcD3 },,,"RIGHT"				)	
	TRCell():New(oTotDia,"NACD6"		,/*Tabela*/,STR0033,PesqPict("SC6","C6_VALOR")		,TamSX3("C6_VALOR"	)[1]		,/*lPixel*/,{|| nAcD6 },,,"RIGHT"				)


	// Totalizador das Despesas Acessorias (IPI, ICMS e Outros Gastos)
	oTotDesp := TRSection():New(oReport,STR0059,{"SC5","SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oTotDesp:SetTotalInLine(.F.)
	TRCell():New(oTotDesp,"CNOTA"		,/*Tabela*/,RetTitle("C6_NUM")		,PesqPict("SC6","C6_NUM"	),TamSX3("C6_NUM"		)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)	
	TRCell():New(oTotDesp,"CSERIE"		,/*Tabela*/,RetTitle("C6_SERIE")	,PesqPict("SC6","C6_SERIE"	),TamSX3("C6_SERIE"		)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDesp,"NACN1"		,/*Tabela*/,RetTitle("C6_QTDVEN")	,PesqPict("SC6","C6_QTDVEN"	),TamSX3("C6_QTDVEN"		)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT"	)
	TRCell():New(oTotDesp,"NACN2"		,/*Tabela*/,RetTitle("C6_VALOR")	,PesqPict("SC6","C6_VALOR"	),TamSX3("C6_VALOR"		)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT"	)
	TRCell():New(oTotDesp,"NACN5"		,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5"	),TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,{|| nIPIDesp },,,"RIGHT"						)
	TRCell():New(oTotDesp,"NACN4"		,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5"	),TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,{|| nICMDesp },,,"RIGHT"						)
	TRCell():New(oTotDesp,"NVLRISS"		,/*Tabela*/,RetTitle("C6_COMIS5")	,PesqPict("SC6","C6_COMIS5"	),TamSX3("C6_COMIS5"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT"	)
	TRCell():New(oTotDesp,"NDESPACES"	,/*Tabela*/,STR0032					,PesqPict("SC6","C6_VALOR"	),TamSX3("C6_VALOR"		)[1]	,/*lPixel*/,{|| nAcN3+nFretAut },,,"RIGHT"				)
	TRCell():New(oTotDesp,"NACN6"		,/*Tabela*/,STR0033					,PesqPict("SC6","C6_VALOR"	),TamSX3("C6_VALOR"		)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT"	)

	

	oReport:Section(3):SetEdit(.F.)
	oReport:Section(4):SetEdit(.F.)
	oReport:Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query    
	oReport:Section(2):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query
	oReport:Section(2):Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query

Else

	oCabecF1 := TRSection():New(oReport,STR0061,{"SF1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oCabecF1:SetTotalInLine(.F.)
	TRCell():New(oCabecF1,"CCLIENTE"	,/*Tabela*/,RetTitle("C5_CLIENTE"	),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Substr(cCliente,1,6) 	})
	TRCell():New(oCabecF1,"CLOJA"		,/*Tabela*/,RetTitle("C5_LOJA"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cLoja 		})
	TRCell():New(oCabecF1,"CNOME"		,/*Tabela*/,RetTitle("A1_NOME"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cNome 		})
 	TRCell():New(oCabecF1,"CEMISSAO"	,/*Tabela*/,RetTitle("C5_EMISSAO"	),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| dEmissao 	})
	TRCell():New(oCabecF1,"CTIPO"		,/*Tabela*/,RetTitle("C5_TIPO"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cTipo 		})


	oCabecC5_ := TRSection():New(oReport,STR0062,{"SC5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oCabecC5_:SetTotalInLine(.F.)
	TRCell():New(oCabecC5_,"CCLIENTE"	,/*Tabela*/,RetTitle("C5_CLIENTE"	),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Substr(cCliente,1,6) 	})
	TRCell():New(oCabecC5_,"CLOJA"		,/*Tabela*/,RetTitle("C5_LOJA"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cLoja 		})
	TRCell():New(oCabecC5_,"CNOME"		,/*Tabela*/,RetTitle("A1_NOME"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cNome 		})
 	TRCell():New(oCabecC5_,"CEMISSAO"	,/*Tabela*/,RetTitle("C5_EMISSAO"	),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| dEmissao 	})
	TRCell():New(oCabecC5_,"CTIPO"		,/*Tabela*/,RetTitle("C5_TIPO"		),/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| cTipo 		})


    // Analitico SD1
	oItensD1 := TRSection():New(oReport,STR0063,{"SD1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oItensD1:SetTotalInLine(.F.)
	TRCell():New(oItensD1,"CCOD"		,/*Tabela*/,RetTitle("C6_COD"		)	,/*Picture*/					,TamSX3("C6_COD"	)[1]	,/*lPixel*/,{|| cCod		})
	TRCell():New(oItensD1,"CDESC"		,/*Tabela*/,RetTitle("B1_DESC"		)	,/*Picture*/					,TamSX3("B1_DESC"	)[1]	,/*lPixel*/,{|| cDesc		})
	TRCell():New(oItensD1,"ALMOX"		,/*Tabela*/,RetTitle("C6_LOCAL"		)	,/*Picture*/					,TamSX3("C6_LOCAL"	)[1]	,/*lPixel*/,{|| cLocal		})
	TRCell():New(oItensD1,"PEDIDO"		,/*Tabela*/,RetTitle("C6_NUM"	)	,/*Picture*/					,TamSX3("C6_NUM"	)[1]	,/*lPixel*/,{|| cPedido		})
	TRCell():New(oItensD1,"ITEM"		,/*Tabela*/,RetTitle("C6_ITEM"		)	,/*Picture*/					,TamSX3("C6_ITEM"	)[1]	,/*lPixel*/,{|| cItemPV		})
	TRCell():New(oItensD1,"REMITO"		,/*Tabela*/,RetTitle("C6_REMITO"	)	,/*Picture*/					,TamSX3("C6_REMITO"	)[1]	,/*lPixel*/,{|| cRemito		})
	TRCell():New(oItensD1,"ITEMREM"		,/*Tabela*/,RetTitle("C6_ITEMREM"	)	,/*Picture*/					,TamSX3("C6_ITEMREM")[1]	,/*lPixel*/,{|| cItemrem	})
	TRCell():New(oItensD1,"NQUANT"		,/*Tabela*/,RetTitle("C6_QTDVEN"		)	,PesqPict("SC6","C6_QTDVEN"	)	,TamSX3("C6_QTDVEN"	)[1]	,/*lPixel*/,{|| nQuant		},,,"RIGHT")
	TRCell():New(oItensD1,"NPRCVEN"		,/*Tabela*/,RetTitle("C6_PRCVEN"	)	,PesqPict("SC6","C6_PRCVEN"	)	,TamSX3("C6_PRCVEN"	)[1]	,/*lPixel*/,{|| nPrcVen		},,,"RIGHT")
	TRCell():New(oItensD1,"NTOTAL"		,/*Tabela*/,STR0039						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotal		},,,"RIGHT")
	TRCell():New(oItensD1,"NIMPINC"		,/*Tabela*/,STR0049						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nImpInc 	},,,"RIGHT")
	TRCell():New(oItensD1,"NIMPNOINC"	,/*Tabela*/,STR0050						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nImpnoInc 	},,,"RIGHT")
	TRCell():New(oItensD1,"NTOTCIMP"	,/*Tabela*/,RetTitle("C6_VALOR"		)	,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotcImp 	},,,"RIGHT")


    // Analitico SC6
	oItenSC6 := TRSection():New(oReport,STR0064,{"SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oItenSC6:SetTotalInLine(.F.)
	TRCell():New(oItenSC6,"CCOD"		,/*Tabela*/,RetTitle("C6_COD"		)	,/*Picture*/					,TamSX3("C6_COD"	)[1]	,/*lPixel*/,{|| cCod		})
	TRCell():New(oItenSC6,"CDESC"		,/*Tabela*/,RetTitle("B1_DESC"		)	,/*Picture*/					,TamSX3("B1_DESC"	)[1]	,/*lPixel*/,{|| cDesc		})
	TRCell():New(oItenSC6,"ALMOX"		,/*Tabela*/,RetTitle("C6_LOCAL"		)	,/*Picture*/					,TamSX3("C6_LOCAL"	)[1]	,/*lPixel*/,{|| cLocal		})
	TRCell():New(oItenSC6,"PEDIDO"		,/*Tabela*/,RetTitle("C6_NUM"	)	,/*Picture*/					,TamSX3("C6_NUM"	)[1]	,/*lPixel*/,{|| cPedido		})
	TRCell():New(oItenSC6,"ITEM"		,/*Tabela*/,RetTitle("C6_ITEM"		)	,/*Picture*/					,TamSX3("C6_ITEM"	)[1]	,/*lPixel*/,{|| cItemPV		})
	TRCell():New(oItenSC6,"REMITO"		,/*Tabela*/,RetTitle("C6_REMITO"	)	,/*Picture*/					,TamSX3("C6_REMITO"	)[1]	,/*lPixel*/,{|| cRemito		})
	TRCell():New(oItenSC6,"ITEMREM"		,/*Tabela*/,RetTitle("C6_ITEMREM"	)	,/*Picture*/					,TamSX3("C6_ITEMREM")[1]	,/*lPixel*/,{|| cItemrem	})
	TRCell():New(oItenSC6,"NQUANT"		,/*Tabela*/,RetTitle("C6_QTDVEN"		)	,PesqPict("SC6","C6_QTDVEN"	)	,TamSX3("C6_QTDVEN"	)[1]	,/*lPixel*/,{|| nQuant		},,,"RIGHT")
	TRCell():New(oItenSC6,"NPRCVEN"		,/*Tabela*/,RetTitle("C6_PRCVEN"	)	,PesqPict("SC6","C6_PRCVEN"	)	,TamSX3("C6_PRCVEN"	)[1]	,/*lPixel*/,{|| nPrcVen		},,,"RIGHT")
	TRCell():New(oItenSC6,"NTOTAL"		,/*Tabela*/,STR0039						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotal		},,,"RIGHT")
	TRCell():New(oItenSC6,"NIMPINC"		,/*Tabela*/,STR0049						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nImpInc 	},,,"RIGHT")
	TRCell():New(oItenSC6,"NIMPNOINC"	,/*Tabela*/,STR0050						,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nImpnoInc 	},,,"RIGHT")
	TRCell():New(oItenSC6,"NTOTCIMP"	,/*Tabela*/,RetTitle("C6_VALOR"		)	,PesqPict("SC6","C6_VALOR"	)	,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotcImp 	},,,"RIGHT")
                                                       
        
    // Total Geral
   	oTotGer := TRSection():New(oReport,STR0060,{"SC5","SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oTotGer:SetTotalInLine(.F.)
	oTotGer:SetEdit(.F.)

	TRCell():New(oTotGer,"CCOD"			,/*Tabela*/,RetTitle("C6_COD"		)	,/*Picture*/					,TamSX3("C6_COD"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"CDESC"		,/*Tabela*/,RetTitle("B1_DESC"		)	,/*Picture*/					,TamSX3("B1_DESC"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"ALMOX"		,/*Tabela*/,RetTitle("C6_LOCAL"		)	,/*Picture*/					,TamSX3("C6_LOCAL"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"PEDIDO"		,/*Tabela*/,RetTitle("C6_NUM"	)	,/*Picture*/					,TamSX3("C6_NUM"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"ITEM"			,/*Tabela*/,RetTitle("C6_ITEM"		)	,/*Picture*/					,TamSX3("C6_ITEM"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"REMITO"		,/*Tabela*/,RetTitle("C6_REMITO"	)	,/*Picture*/					,TamSX3("C6_REMITO"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"ITEMREM"		,/*Tabela*/,RetTitle("C6_ITEMREM"	)	,/*Picture*/					,TamSX3("C6_ITEMREM")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"NACG1"		,/*Tabela*/,RetTitle("C6_QTDVEN"	)	,PesqPict("SC6","C6_QTDVEN"	)		,TamSX3("C6_QTDVEN"	)[1]	,/*lPixel*/,{|| nACG1},,,"RIGHT"				)
	TRCell():New(oTotGer,"NPRCVEN"		,/*Tabela*/,RetTitle("C6_PRCVEN")	,PesqPict("SC6","C6_PRCVEN"	)		,TamSX3("C6_PRCVEN"	)[1]	,/*lPixel*/,/*{|| code-block de impressao}*/							)
	TRCell():New(oTotGer,"NACG2"		,/*Tabela*/,STR0039					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nACG2},,,"RIGHT"				)
	TRCell():New(oTotGer,"NACGIMPINC"	,/*Tabela*/,STR0049					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"NACGIMPNOINC"	,/*Tabela*/,STR0050					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotGer,"NTOTNETGER"	,/*Tabela*/,STR0054					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotNetGer},,,"RIGHT"			)	


    // Total por dia
   	oTotDia := TRSection():New(oReport,STR0034,{"SC5","SC6"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	oTotDia:SetTotalInLine(.F.)
	oTotDia:SetEdit(.F.)

	TRCell():New(oTotDia,"CCOD"			,/*Tabela*/,RetTitle("C6_COD"		)	,/*Picture*/					,TamSX3("C6_COD"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"CDESC"		,/*Tabela*/,RetTitle("B1_DESC"		)	,/*Picture*/					,TamSX3("B1_DESC"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"ALMOX"		,/*Tabela*/,RetTitle("C6_LOCAL"		)	,/*Picture*/					,TamSX3("C6_LOCAL"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"PEDIDO"		,/*Tabela*/,RetTitle("C6_NUM"	)	,/*Picture*/					,TamSX3("C6_NUM"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"ITEM"			,/*Tabela*/,RetTitle("C6_ITEM"		)	,/*Picture*/					,TamSX3("C6_ITEM"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"REMITO"		,/*Tabela*/,RetTitle("C6_REMITO"	)	,/*Picture*/					,TamSX3("C6_REMITO"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"ITEMREM"		,/*Tabela*/,RetTitle("C6_ITEMREM"	)	,/*Picture*/					,TamSX3("C6_ITEMREM")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"NACD1"		,/*Tabela*/,RetTitle("C6_QTDVEN"	)	,PesqPict("SC6","C6_QTDVEN"	)		,TamSX3("C6_QTDVEN"	)[1]	,/*lPixel*/,{|| nACD1},,,"RIGHT"				)
	TRCell():New(oTotDia,"NPRCVEN"		,/*Tabela*/,RetTitle("C6_PRCVEN")	,PesqPict("SC6","C6_PRCVEN"	)		,TamSX3("C6_PRCVEN"	)[1]	,/*lPixel*/,/*{|| code-block de impressao}*/							)
	TRCell():New(oTotDia,"NACD2"		,/*Tabela*/,STR0039					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nACD2},,,"RIGHT"				)
	TRCell():New(oTotDia,"NACGIMPINC"	,/*Tabela*/,STR0049					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"NACGIMPNOINC"	,/*Tabela*/,STR0050					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,/*{|| code-block de impressao }*/	)
	TRCell():New(oTotDia,"NTOTDIA"		,/*Tabela*/,STR0054					,PesqPict("SC6","C6_VALOR"	)		,TamSX3("C6_VALOR"	)[1]	,/*lPixel*/,{|| nTotDia},,,"RIGHT"				)	

EndIf

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Marco Bianchi          ³ Data ³05/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasQry,oSintetico,oItens,oItensD1,oItenSC6,oCabec,oCabecF1,oCabecC5_,oTotDia)


If ( cPaisLoc#"BRA" )

	TRFunction():New(oItensD1:Cell("NQUANT")	,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItensD1:Cell("NTOTAL")	,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItensD1:Cell("NIMPINC")	,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItensD1:Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItensD1:Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  

	TRFunction():New(oItenSC6:Cell("NQUANT")	,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItenSC6:Cell("NTOTAL")	,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItenSC6:Cell("NIMPINC")	,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItenSC6:Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oItenSC6:Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  


	oReport:SetTotalInLine(.F.)

	#IFNDEF TOP
		TRImpLocCB(oReport)
	#ELSE
		TRImpLocTop(oReport,cAliasQry)
	#ENDIF
Else
	If mv_par17 == 2
		TRFunction():New(oSintetico:Cell("NACN1")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NACN2")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NACN5")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NACN4")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NVLRISS")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NDESPACES")	,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		TRFunction():New(oSintetico:Cell("NACN6")		,/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)  
		oReport:SetTotalInLine(.F.)
		TRImpSint(oReport) 
	Else
		TRFunction():New(oTotDia:Cell("NACD1")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD2")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD5")		,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD4")		,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD7") 		,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD3") 		,/* cID */,"SUM",/*oBreak*/,STR0032,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oTotDia:Cell("NACD6")		,/* cID */,"SUM",/*oBreak*/,STR0033,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)  
		
		TRFunction():New(oItens:Cell("NQUANT")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NTOTAL")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NVALIPI")		,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NVALICM")		,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NVALISS")		,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NDESACES")	,/* cID */,"SUM",/*oBreak*/,STR0032,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
		TRFunction():New(oItens:Cell("NACN6")		,/* cID */,"SUM",/*oBreak*/,STR0033,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	 	
		oReport:SetTotalInLine(.F.)
		TRImpAna(oReport,cAliasQry,oItens,oCabec,oTotDia)   
	EndIf   
EndIf   

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TRImpSint³ Autor ³ Marco Bianchi         ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Relatorio Sintetico (Base Brasil).                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4 	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TRImpSint(oReport)

Local nAcD1  	:= 0, nAcD2	:= 0, nAcD3	:= 0, nAcD4 := 0, nAcD5 := 0, nAcD6:= 0, nAcD7 := 0
Local nCompIcm 	:= 0
Local lContinua	:= .T., dEmisAnt
Local nReg     	:= 0
Local nTotQuant	:= 0
Local nTotal   	:= 0
Local nTotIcm  	:= 0
Local nTotIPI  	:= 0
Local nTotRet   := 0
Local cNumPed  	:= ""
Local cMascara 	:= GetMv("MV_MASCGRD")
Local nTamRef  	:= Val(Substr(cMascara,1,2))
Local dEmiDia 	:= dDataBase
Local nFrete  	:= 0
Local nIcmAuto	:= 0
Local nSeguro 	:= 0
Local nDespesa	:= 0
Local nValIPI 	:= 0
Local nValICM 	:= 0
Local nValISS 	:= 0
Local nVlrISS   := 0
Local cTipoNF 	:= 0 
Local lFretAut	:= GetNewPar("MV_FRETAUT",.T.)
Local cKey    	:= ""
Local lQuery	:= .F.
Local cExpr 	:= ""
Local cExprGrade:= ""
Local cTipNeg	:= "" //20180413
#IFNDEF TOP
	Local cCondicao := ""
#ENDIF

oReport:Section(1):Cell("CNOTA"		):SetBlock({|| cNota			})
oReport:Section(1):Cell("CSERIE"	   ):SetBlock({|| cSerie			})
oReport:Section(1):Cell("NACN1"		):SetBlock({|| nAcN1			})
oReport:Section(1):Cell("NACN2"		):SetBlock({|| nAcN2			})
oReport:Section(1):Cell("NACN5"		):SetBlock({|| nAcN5			})
oReport:Section(1):Cell("NACN4"		):SetBlock({|| nAcN4			})
oReport:Section(1):Cell("NVLRISS"	):SetBlock({|| nVlrISS 			})
oReport:Section(1):Cell("NDESPACES"	):SetBlock({|| nAcN3+nFretAut	})
oReport:Section(1):Cell("NACN6"		):SetBlock({|| nAcN6			})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	
    If TcSrvType()<>"AS/400"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Query do relatório da secao 1 - SINTETICO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lQuery := .T.
		cAliasQry := GetNextAlias()
		cAliasSC6 := cAliasQry
		cWhere :="%"
		If MV_PAR15 == 2
			cWhere += "AND C5_TIPO<>'D'"
		EndIf
		cWhere += " AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"
		cWhere += "%"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao SQL                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MakeSqlExpr(oReport:uParam)
		                                       
		oReport:Section(1):BeginQuery()	
		BeginSql Alias cAliasQry
		SELECT C5_NUM,C5_SERIE,C5_EMISSAO,C5_TIPO,C5_ICMSRET
			,C5_FRETE,C5_FRETAUT,C5_ICMAUTO,C5_VALBRUT,C5_VALIPI,C5_VALICM,C5_VALISS
			,C6_NUM,C6_SERIE,C6_COD,C6_GRUPO,C6_TP,C6_TIPO,C6_CLIENTE,C6_LOJA,C6_GRADE
			,C6_CF,C6_TES,C6_LOCAL,C6_PRCVEN,C6_ICMSRET,C6_QTDVEN,C6_VALOR,C6_EMISSAO
			,C6_COMIS5,C6_CODISS,C6_COMIS5,C6_COMIS5,C5_FRETE,C5_SEGURO,C5_DESPESA, C6_GRADE,C6_NUM, C6_ITEM
		FROM %Table:SC5% SC5, %Table:SC6% SC6
		WHERE C5_FILIAL = %xFilial:SC5%
			AND C5_NUM >= %Exp:mv_par01% AND C5_NUM <= %Exp:mv_par02%
			AND C5_EMISSAO >= %Exp:DtoS(mv_par03)% AND C5_EMISSAO <= %Exp:DtoS(mv_par04)%
			AND C5_SERIE >= %Exp:mv_par06% AND C5_SERIE <= %Exp:mv_par07%
			AND SC5.%notdel%
			AND C6_FILIAL = %xFilial:SC6% 
			AND C6_CLIENTE = C5_CLIENTE AND C6_LOJA = C5_LOJA
			AND C6_NUM = C5_NUM AND C6_SERIE = C5_SERIE
			AND SC6.%notdel%       
			%Exp:cWhere%	
		ORDER BY SC5.C5_EMISSAO,SC5.C5_NUM,SC5.C5_SERIE,SC6.C6_GRUPO, SC6.C6_COD //SC5.C5_EMISSAO,SC5.C5_NUM,SC5.C5_SERIE,SC6.C6_COD,SC6.C6_ITEM
		EndSql       
		oReport:Section(1):EndQuery({MV_PAR16,MV_PAR10,MV_PAR05,MV_PAR11})
	Else
#ENDIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice de Trabalho                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasQry := "SC5"
		cAliasSC6 := "SC6"  
	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizar a funcao MakeAdvlExpr, somente quando for utilizar o range de parametros para ambiente CDX ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MakeAdvplExpr("MTR550P9R1") 		
	   
		dbSelectArea(cAliasQry)
		cKey := 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'
		cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
		cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par06+'".And.C5_SERIE<= "'+mv_par07+'"'
		
		
		If !Empty(mv_par16)
			cCondicao += '.And.'+mv_par16+''
		EndIf	
		
		cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		
		If mv_par15 == 2
			cCondicao += '.And.C5_TIPO<>"D"'
		EndIf
		
		oReport:Section(1):SetFilter(cCondicao,cKey)
#IFDEF TOP
	Endif    
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter((cAliasQry)->(LastRec()))
dbSelectArea(cAliasQry)
oReport:Section(1):Init()
lFecha := .T.
nAcN1  := 0; nAcN2	:= 0; nAcN3	:= 0; nAcN4 := 0; nAcN5 := 0; nAcN6 := 0
If !lQuery
	cExpr := IIf(!Empty(mv_par05),mv_par05,"")
	cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par10)," .AND. "+mv_par10,""),IIf(!Empty(mv_par10),mv_par10,""))
	cExprGrade := cExpr
	cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par11)," .AND. "+mv_par11,""),IIf(!Empty(mv_par11),mv_par11,""))
EndIf	

While !oReport:Cancel() .And. !(cAliasQry)->(Eof())

	If !lQuery
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(cFilial+SC5->C5_NUM+SC5->C5_SERIE)
	Endif

	nTotRet  := 0
	dEmisAnt :=	(cAliasQry)->C5_EMISSAO
	cNota	 := (cAliasQry)->C5_NUM
	cSerie	 := (cAliasQry)->C5_SERIE
	nFrete	 := (cAliasQry)->C5_FRETE
	nFretAut := (cAliasQry)->C5_FRETAUT	
	nIcmAuto := (cAliasQry)->C5_ICMAUTO
	nSeguro	 := (cAliasQry)->C5_SEGURO
	nDespesa := (cAliasQry)->C5_DESPESA
	nValIPI	 := (cAliasQry)->C5_VALIPI
	nValICM	 := (cAliasQry)->C5_VALICM
	nValISS	 := (cAliasQry)->C5_VALISS
	cTipoNF	 := (cAliasQry)->C5_TIPO
	
	While !Eof() .and. C6_NUM+C6_SERIE == cNota+cSerie

		If !lQuery
			If !Empty(cExpr)
				If !(&(cExpr)) .Or. C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07
					dbSkip()
					Loop
				Endif
			Else
				If C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07
					dbSkip()
					Loop
				Endif
			Endif
		Endif

		cNumPed  := C6_NUM
		nTotQuant:= 0
		nTotal   := 0
		nTotICM  := 0
		nTotIPI  := 0

		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4") + (cAliasSC6)->C6_TES)
		If SF4->F4_INCSOL == "S"
			nTotRet += (cAliasSC6)->C6_ICMSRET
		Endif	

		nReg := 0
		dbSelectArea(cAliasQry)
		
		If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR09 == 1
			cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
			While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
					.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == (cAliasSC6)->C6_NUM
				nTotQuant+= (cAliasSC6)->C6_QTDVEN
				nTotal   += IIF(!((cAliasQry)->C5_TIPO $ "IP"),(cAliasSC6)->C6_VALOR,0)
				If (cAliasQry)->C5_TIPO == "I"
					nCompIcm+=xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
				EndIf
				nTotIPI  += (cAliasSC6)->C6_COMIS5

				If Empty((cAliasSC6)->C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
					nTotIcm  += (cAliasSC6)->C6_COMIS5
				EndIf
				nReg     := Recno()
				dbSkip()
				
				If !lQuery .And. !Empty(cExprGrade)
					If !(&(cExprGrade))
						dbSkip()
						Loop
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o produto conforme a mascara       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR08)
				If !lRet
					dbSkip()
					Loop
				Endif
				
			End
			
			If !lQuery
				If nReg > 0
					dbGoto(nReg)
					nReg:=0
				Endif
			Endif
    		nAcN1 += nTotQuant

			If SF4->F4_AGREG <> "N"   
			   nAcN2 += xMoeda(nTotal	,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			   If SF4->F4_AGREG == "D"
				   nAcN2 -= xMoeda(nTotICM,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			   EndIf
            EndIf

			nAcN4 += xMoeda(nTotICM,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			nAcN5 += xMoeda(nTotIPI,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			
		Else

			nAcN1 += (cAliasSC6)->C6_QTDVEN
			If SF4->F4_AGREG <> "N"   
   			   nAcN2 += IIF(!((cAliasQry)->C5_TIPO $ "IP"),xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO),0)
				If SF4->F4_AGREG = "D"
					nAcN2 -= xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
				EndIf
			Endif

			If (cAliasQry)->C5_TIPO == "I"
				nCompIcm+=xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			EndIf
			If Empty((cAliasSC6)->C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
				nAcN4 += xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			EndIf

			nAcN5 += xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)

		Endif
		dEmiDia := (cAliasSC6)->C6_EMISSAO
		
		dbSelectArea(cAliasSC6)
		If nReg==0
			dbSkip()
		Endif

    EndDo
    
	nAcN3 := 0
	If (nAcN2+nAcN4+nAcN5) # 0
		nAcN3 := xMoeda(nFrete+nSeguro+nDespesa,1,MV_PAR13,dEmiDia)
		If nAcN3 != 0 .Or. nFretAut != 0
			nAcN5 := xMoeda(nValIPI,1,MV_PAR13,dEmiDia)
			nAcN4 := xMoeda(nValICM,1,MV_PAR13,dEmiDia)
		EndIf
		nAcN6 := nAcN2 + nAcN3 + nAcN5 + xMoeda(nTotRet,1,MV_PAR13,dEmiDia) +If(lFretAut,nIcmAuto,0)
		nVlrISS:= xMoeda(nValISS,1,MV_PAR13,dEmiDia)
		
		dbSelectArea("SC5")
		dbSetOrder(1)
		dbSeek(xFilial("SC5")+cNota+cSerie)
		
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(xFilial("SC6")+SC5->C5_NUM+SC5->C5_SERIE)

		oReport:Section(1):PrintLine()		
		
	EndIf

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3+nFretAut
	nAcD4 += nAcN4
	nAcD5 += nAcN5
	nAcD6 += nAcN6
	nAcD7 += nVlrISS

	nAcn1		:= 0
	nAcn2		:= 0
	nAcn3		:= 0
	nAcn4		:= 0
	nAcn5		:= 0
	nAcn6		:= 0
    nVlrISS		:= 0
	nCompIcm	:= 0

	dbSelectArea(cAliasQry)
	If !lQuery
		dbSkip()
	Endif

	If nAcd1+nAcD4+nAcD5 > 0 .And. ( dEmisAnt != (cAliasQry)->C5_EMISSAO .Or. Eof() )
		oReport:Section(1):SetTotalText(STR0034 +  DtoC(dEmisAnt))
		oReport:Section(1):Finish()
		oReport:SkipLine(2)		
		oReport:Section(1):Init()
		nAcD1 	:= 0
		nAcD2 	:= 0
		nAcD3 	:= 0
		nAcD4 	:= 0
		nAcD5 	:= 0
		nAcD6 	:= 0
		nAcD7 	:= 0
		lFecha 	:= .F.
	EndIf	

	oReport:IncMeter()
EndDo

If lFecha
	oReport:Section(1):Finish()
EndIf

oReport:Section(1):SetPageBreak(.T.) 

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TRImpAna ³ Autor ³ Marco Bianchi         ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Relatorio Analitico (Base Brasil).                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TRImpAna(oReport,cAliasQry,oItens,oCabec,oTotDia)
        
Local nAcD1  	:= 0, nAcD2 := 0, nAcD3 := 0, nAcD4 := 0, nAcD5 := 0, nAcD6:= 0, nAcD7 := 0
Local nCompIcm 	:= 0
Local lContinua	:= .T., dEmisAnt
Local nReg     	:= 0
Local nTotQuant	:= 0
Local nTotal   	:= 0
Local nTotIcm  	:= 0
Local nTotIPI  	:= 0
Local nTotRet   := 0
Local cNumPed  	:= ""
Local cMascara 	:= GetMv("MV_MASCGRD")
Local nTamRef  	:= Val(Substr(cMascara,1,2))
Local dEmiDia 	:= dDataBase
Local nFrete  	:= 0
Local nIcmAuto	:= 0
Local nSeguro 	:= 0
Local nDespesa	:= 0
Local nValIPI 	:= 0
Local nValICM 	:= 0
Local nValISS 	:= 0
Local nVlrISS   := 0
Local cTipoNF 	:= 0 
Local lFretAut	:= GetNewPar("MV_FRETAUT",.T.)
Local cKey    	:= ""               
Local lQuery	:= .F.
Local cExpr     := ""
Local cExprGrade:= ""
#IFNDEF TOP
	Local cCondicao := ""
#ENDIF

oReport:Section(2):Cell("C5_CLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(2):Cell("C5_LOJA"		):SetBlock({|| cLoja	})
oReport:Section(2):Cell("A1_NOME"		):SetBlock({|| cNome	})
oReport:Section(2):Cell("C5_EMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(2):Cell("C5_TIPO"		):SetBlock({|| cTipo	})

oReport:Section(2):Section(1):Cell("CCOD"		):SetBlock({|| cCod				})
oReport:Section(2):Section(1):Cell("CDESC"	):SetBlock({|| cDesc			})
oReport:Section(2):Section(1):Cell("NQUANT"	):SetBlock({|| nQuant			})
oReport:Section(2):Section(1):Cell("NPRCVEN"	):SetBlock({|| nPrcVen			})
#IFNDEF TOP
	oReport:Section(2):Section(1):Cell("NTOTAL"	):SetBlock({|| IIF((cAliasSC6)->C6_TIPO $ "I",0,xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)) })
#ELSE
	oReport:Section(2):Section(1):Cell("NTOTAL"	):SetBlock({|| IIF((cAliasQry)->C6_TIPO $ "I",0,xMoeda((cAliasQry)->C6_VALOR,1,MV_PAR13,(cAliasQry)->C6_EMISSAO)) })
#ENDIF
oReport:Section(2):Section(1):Cell("CLOCAL"	):SetBlock({|| cLocal			})
oReport:Section(2):Section(1):Cell("CCF"		):SetBlock({|| cCF				})
oReport:Section(2):Section(1):Cell("CTES"		):SetBlock({|| cTes				})
oReport:Section(2):Section(1):Cell("CPEDIDO"	):SetBlock({|| cPedido			})
oReport:Section(2):Section(1):Cell("CITEMPV"	):SetBlock({|| cItemPV			})
oReport:Section(2):Section(1):Cell("NVALIPI"	):SetBlock({|| nValIPI			})
oReport:Section(2):Section(1):Cell("NVALICM"	):SetBlock({|| nValIcm			})
oReport:Section(2):Section(1):Cell("NVALISS"	):SetBlock({|| nVlrISS			})
oReport:Section(2):Section(1):Cell("NDESACES"	):SetBlock({|| nAcN3			})
#IFNDEF TOP
	oReport:Section(2):Section(1):Cell("NACN6"		):SetBlock({|| IIF((cAliasSC6)->C6_TIPO $ "I",0,IIF((cAliasSC6)->C6_TIPO $ "P",xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO),xMoeda((cAliasSC6)->C6_VALOR+(cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO))	)})	
#ELSE
	oReport:Section(2):Section(1):Cell("NACN6"		):SetBlock({|| IIF((cAliasQry)->C6_TIPO $ "I",0,IIF((cAliasQry)->C6_TIPO $ "P",xMoeda((cAliasQry)->C6_COMIS5,1,MV_PAR13,(cAliasQry)->C6_EMISSAO),xMoeda((cAliasQry)->C6_VALOR+(cAliasQry)->C6_COMIS5,1,MV_PAR13,(cAliasQry)->C6_EMISSAO))	)})
#ENDIF
        
oReport:Section(3):Cell("CCOD"		)
oReport:Section(3):Cell("CDESC"		)
oReport:Section(3):Cell("NACD1"		):SetBlock({|| nAcD1			})
oReport:Section(3):Cell("NPRCVEN"	)
oReport:Section(3):Cell("NACD2"		):SetBlock({|| nAcD2 			})
oReport:Section(3):Cell("CLOCAL"	)
oReport:Section(3):Cell("CCF"		)
oReport:Section(3):Cell("CTES"		)
oReport:Section(3):Cell("CPEDIDO"	)
oReport:Section(3):Cell("CITEMPV"	)
oReport:Section(3):Cell("NACD5"		):SetBlock({|| nAcD5			})
oReport:Section(3):Cell("NACD4"		):SetBlock({|| nAcD4			})
oReport:Section(3):Cell("NACD7"		):SetBlock({|| nAcD7			})
oReport:Section(3):Cell("NACD3"		):SetBlock({|| nAcD3			})
oReport:Section(3):Cell("NACD6"		):SetBlock({|| nAcD6 			})
            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
    If TcSrvType()<>"AS/400"		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Query do relatório da secao 1 - SINTETICO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lQuery	:= .T.
		cAliasSC6 := cAliasQry
		cWhere :="%"
		If MV_PAR15 == 2
			cWhere += "AND C5_TIPO<>'D'"
		EndIf
		cWhere += " AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"
		cWhere +="%"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao SQL                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MakeSqlExpr(oReport:uParam)
		
		oReport:Section(2):BeginQuery()	
		BeginSql Alias cAliasQry
		SELECT C5_NUM,C5_SERIE,C5_EMISSAO,C5_TIPO,C5_ICMSRET,C5_CLIENTE,C5_LOJA
			,C5_FRETE,C5_FRETAUT,C5_ICMAUTO,C5_VALBRUT,C5_VALIPI,C5_VALICM,C5_VALISS
			,C6_NUM,C6_SERIE,C6_COD,C6_GRUPO,C6_TP,C6_TIPO,C6_CLIENTE,C6_LOJA,C6_GRADE
			,C6_CF,C6_TES,C6_LOCAL,C6_PRCVEN,C6_ICMSRET,C6_QTDVEN,C6_VALOR,C6_EMISSAO
			,C6_COMIS5,C6_CODISS,C6_COMIS5,C6_COMIS5,C6_ITEM,C5_FRETE,C5_SEGURO,C5_DESPESA, C6_GRADE,C6_NUM, C6_ITEM
			,B1_DESC, A1_NOME, A1_COD, A1_LOJA, A1_WTIPNEG
		FROM %Table:SC6% SC6, %Table:SB1% SB1, %Table:SC5% SC5

		LEFT JOIN %Table:SA1% SA1
			ON	A1_FILIAL	= %xFilial:SA1% 
			AND A1_COD		= C5_CLIENTE
			AND	A1_LOJA		= C5_LOJA  
			AND SA1.%notdel%

		WHERE C5_FILIAL = %xFilial:SC5%
			AND C5_NUM >= %Exp:mv_par01% AND C5_NUM <= %Exp:mv_par02%
			AND C5_EMISSAO >= %Exp:DtoS(mv_par03)% AND C5_EMISSAO <= %Exp:DtoS(mv_par04)%
			AND C5_SERIE >= %Exp:mv_par06% AND C5_SERIE <= %Exp:mv_par07%
			AND SC5.%notdel%
			AND C6_FILIAL = %xFilial:SC6% 
			AND C6_CLIENTE = C5_CLIENTE AND C6_LOJA = C5_LOJA
			AND C6_NUM = C5_NUM AND C6_SERIE = C5_SERIE
			AND SC6.%notdel%       
			AND B1_FILIAL = %xFilial:SB1%
			AND B1_COD = C6_COD
			AND SB1.%notdel%       
			%Exp:cWhere%	
		ORDER BY SC5.C5_EMISSAO,SC5.C5_NUM,SC5.C5_SERIE,SC6.C6_GRUPO,SC6.C6_COD //SC5.C5_EMISSAO,SC5.C5_NUM,SC5.C5_SERIE,SC6.C6_COD,SC6.C6_ITEM
		EndSql       
		oReport:Section(2):EndQuery({mv_par16,mv_par05,mv_par10,mv_par11})
	Else
#ENDIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizar a funcao MakeAdvlExpr, somente quando for utilizar o range de parametros para ambiente CDX ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		MakeAdvplExpr("MTR550P9R1") 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice de Trabalho                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasQry := "SC5"
		cAliasSC6 := "SC6"
		dbSelectArea(cAliasQry)
		cKey := 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'
		cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
		cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par06+'".And.C5_SERIE<= "'+mv_par07+'"'
	

		If !Empty(mv_par16)
			cCondicao += '.And.'+mv_par16+''
		EndIf	

		cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		
		If mv_par15 == 2
			cCondicao += '.And.C5_TIPO<>"D"'
		EndIf
		
		oReport:Section(2):SetFilter(cCondicao,cKey)
		

#IFDEF TOP
	Endif    
#ENDIF

#IFDEF TOP
	TRPosition():New(oReport:Section(2),"SA1",1,{|| xFilial("SA1") + (cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA })
	TRPosition():New(oReport:Section(2),"SC6",3,{|| xFilial("SC6") + (cAliasQry)->C5_NUM+(cAliasQry)->C5_SERIE+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA+(cAliasSC6)->C6_COD+(cAliasSC6)->C6_ITEM })		
	TRPosition():New(oReport:Section(2),"SC5",1,{|| xFilial("SC5") + (cAliasQry)->C5_NUM+(cAliasQry)->C5_SERIE+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA})		
	TRPosition():New(oReport:Section(2):Section(1),"SB1",1,{|| xFilial("SB1") + SC6->C6_COD })
	TRPosition():New(oReport:Section(2):Section(1),"SC6",3,{|| xFilial("SC6") + (cAliasQry)->C5_NUM+(cAliasQry)->C5_SERIE+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA+(cAliasSC6)->C6_COD+(cAliasSC6)->C6_ITEM })		
	TRPosition():New(oReport:Section(2):Section(1),"SC5",1,{|| xFilial("SC5") + (cAliasQry)->C5_NUM+(cAliasQry)->C5_SERIE+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA})		
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter((cAliasQry)->(LastRec()))
dbSelectArea(cAliasQry)
nAcN1		:= 0; nAcN2	:= 0; nAcN3	:= 0; nAcN4	:= 0; nAcN5	:= 0; nAcN6	:= 0
If !lQuery
	cExpr := IIf(!Empty(mv_par05),mv_par05,"")
	cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par10)," .AND. "+mv_par10,""),IIf(!Empty(mv_par10),mv_par10,""))
	cExprGrade := cExpr	
	cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par11)," .AND. "+mv_par11,""),IIf(!Empty(mv_par11),mv_par11,""))
EndIf	

While !oReport:Cancel() .And. !(cAliasQry)->(Eof())

	IF (cAliasQry)->C5_TIPO $ "BD"
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial()+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA)		
		oCabec:Cell("C5_CLIENTE"):SetTitle("Fornecedor")           
		cNome := SA2->A2_NOME		
	else
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial()+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA)		
		oCabec:Cell("C5_CLIENTE"):SetTitle("Cliente")
		cNome := SA1->A1_NOME		
	EndIf
	
	dbSelectArea(cAliasQry)	
	If !lQuery
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(cFilial+(cAliasQry)->C5_NUM+(cAliasQry)->C5_SERIE)
	Endif

	nTotRet		:= 0
	nCt			:= 1      
	dEmisAnt	:= (cAliasQry)->C5_EMISSAO
	cNota		:= (cAliasQry)->C5_NUM
	cSerie		:= (cAliasQry)->C5_SERIE
	nFrete		:= (cAliasQry)->C5_FRETE
	nICMSRet	:= (cAliasQry)->C5_ICMSRET	
	nFretAut	:= (cAliasQry)->C5_FRETAUT	
	nIcmAuto	:= (cAliasQry)->C5_ICMAUTO
	nSeguro		:= (cAliasQry)->C5_SEGURO
	nDespesa	:= (cAliasQry)->C5_DESPESA
	nValIPIC5_	:= (cAliasQry)->C5_VALIPI
	nValICMC5_	:= (cAliasQry)->C5_VALICM
	nValISSC5	:= (cAliasQry)->C5_VALISS
	cTipoNF		:= (cAliasQry)->C5_TIPO
	dEmissao    := (cAliasQry)->C5_EMISSAO
	cTipo	    := (cAliasQry)->C5_TIPO
	cCliente	:= (cAliasQry)->C5_CLIENTE
	cLoja		:= (cAliasQry)->C5_LOJA		
	cTipNeg		:= (cAliasQry)->A1_WTIPNEG //20180413

	oReport:Section(2):Init()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Section(1):Init()

	While !Eof() .and. C6_NUM+C6_SERIE == cNota+cSerie

		If !lQuery
			If !Empty(cExpr)
				If !(&(cExpr)) .Or. C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07
					dbSkip()
					Loop
				Endif
			Else
				If C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07
					dbSkip()
					Loop
				Endif
			Endif
		Endif

		cNumPed  := C6_NUM
		nTotQuant:= 0
		nTotal   := 0
		nTotICM  := 0
		nTotIPI  := 0

		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4") + (cAliasSC6)->C6_TES)
		If SF4->F4_INCSOL == "S"
			nTotRet += (cAliasSC6)->C6_ICMSRET
		Endif	

		nReg := 0    
		dbSelectArea(cAliasQry)
		If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR09 == 1
			cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
			While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
					.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == (cAliasSC6)->C6_NUM
				nTotQuant+= (cAliasSC6)->C6_QTDVEN
				nTotal   += IIF(!((cAliasQry)->C5_TIPO $ "IP"),(cAliasSC6)->C6_VALOR,0)
				If (cAliasQry)->C5_TIPO == "I"
					nCompIcm+=xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
				EndIf
				nTotIPI  += (cAliasSC6)->C6_COMIS5

				If Empty((cAliasSC6)->C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
					nTotIcm  += (cAliasSC6)->C6_COMIS5
				EndIf
				nReg     := Recno()
				dbSkip()

				If !lQuery .And. !Empty(cExprGrade)
					If !(&(cExprGrade))
						dbSkip()
						Loop
					Endif
				EndIf	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o produto conforme a mascara       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR08)
				If !lRet
					dbSkip()
					Loop
				Endif
				
			End
			
			If !lQuery
				If nReg > 0
					dbGoto(nReg)
					nReg:=0
				Endif
				
				dbSelecTArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+(cAliasSC6)->C6_COD)
			Endif
    		nAcN1 += nTotQuant
    		
			If SF4->F4_AGREG <> "N"   
			   nAcN2 += xMoeda(nTotal	,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			   If SF4->F4_AGREG == "D"
				   nAcN2 -= xMoeda(nTotICM,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			   EndIf
            EndIf

			nAcN4 += xMoeda(nTotICM,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			nAcN5 += xMoeda(nTotIPI,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)

			cCod	:= (cAliasSC6)->C6_COD
			If mv_par12 == 1
				dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	    	    cDesc := B1_DESC
			Else
				dbSelectArea("SA7");dbSetOrder(2)
				If dbSeek(xFilial()+(cAliasSC6)->C6_COD+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA)
	        	    cDesc := A7_DESCCLI
				Else
					dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	    	        cDesc := B1_DESC
				Endif
			Endif
			
			nQuant	:= (cAliasSC6)->C6_QTDVEN			
			nPrcVen	:= xMoeda((cAliasSC6)->C6_PRCVEN  ,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			cLocal	:= (cAliasSC6)->C6_LOCAL
			nAcN2	:= xMoeda((cAliasSC6)->C6_VALOR  ,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			cCF		:= (cAliasSC6)->C6_CF
			cTes	:= (cAliasSC6)->C6_TES
			cPedido	:= (cAliasSC6)->C6_NUM
			cItemPV	:= (cAliasSC6)->C6_ITEM
			nVlrISS	:= xMoeda(nValISS,1,MV_PAR13,dEmiDia)
			
			oReport:Section(2):Section(1):PrintLine()
			
		Else
    		
			cCod	:= (cAliasSC6)->C6_COD
			If mv_par12 == 1
				dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	    	    cDesc := B1_DESC
			Else
				dbSelectArea("SA7");dbSetOrder(2)
				If dbSeek(xFilial()+(cAliasSC6)->C6_COD+(cAliasQry)->C5_CLIENTE+(cAliasQry)->C5_LOJA)
	        	    cDesc := A7_DESCCLI
				Else
					dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	    	        cDesc := B1_DESC
				Endif
			Endif
	
			nQuant	:= (cAliasSC6)->C6_QTDVEN
			nPrcVen	:= xMoeda((cAliasSC6)->C6_PRCVEN  ,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			cLocal	:= (cAliasSC6)->C6_LOCAL
			nTotal	:= xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			cCF		:= (cAliasSC6)->C6_CF
			cTes	:= (cAliasSC6)->C6_TES
			cPedido	:= (cAliasSC6)->C6_NUM
			cItemPV	:= (cAliasSC6)->C6_ITEM
			nValIpi	:= xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)	
			nValIcm	:= IIF (SF4->F4_ICM == "S",xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO),0)
			nVlrISS	:= IIF (SF4->F4_ISS == "S",xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,dEmiDia),0)			
			
			oReport:Section(2):Section(1):PrintLine()
			
			nAcN1 += (cAliasSC6)->C6_QTDVEN

			If SF4->F4_AGREG <> "N"   
   			   nAcN2 += IIF(!((cAliasQry)->C5_TIPO $ "IP"),xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO),0)
				If SF4->F4_AGREG = "D"
					nAcN2 -= xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
				EndIf
			Endif

			If (cAliasQry)->C5_TIPO == "I"
				nCompIcm+=xMoeda((cAliasSC6)->C6_VALOR,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			EndIf
			If Empty((cAliasSC6)->C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
				nAcN4 += xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)
			EndIf

			nAcN5 += xMoeda((cAliasSC6)->C6_COMIS5,1,MV_PAR13,(cAliasSC6)->C6_EMISSAO)

		Endif
		dEmiDia := (cAliasSC6)->C6_EMISSAO
		
		dbSelectArea(cAliasSC6)
		If nReg==0
			dbSkip()
		Endif

    EndDo

	nAcN3 := 0
	If (nAcN2+nAcN4+nAcN5) # 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nota tem ICMS Solidario, imprime.			             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nICMSRet > 0
			oReport:PrintText(STR0052 + " ------------> " + Str(nICMSRet,14,2))		// ICMS SOLIDARIO
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nota tem ICMS Ref.Frete Autonomo, imprime.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nICMAuto > 0
			oReport:PrintText(STR0053 + " ------------> " + Str(nICMAuto,14,2))		// ICMS REF.FRETE AUTONOMO
		EndIf

		nAcN3 := xMoeda(nFrete+nSeguro+nDespesa,1,MV_PAR13,dEmiDia)
		If nAcN3 != 0 .Or. nFretAut != 0
			nIPIDesp := xMoeda(nValIPI,1,MV_PAR13,dEmiDia) - nAcN5
			nICMDesp := xMoeda(nValICM,1,MV_PAR13,dEmiDia) - nAcN4
			nAcN5 := xMoeda(nValIPIC5_,1,MV_PAR13,dEmiDia)
			nAcN4 := xMoeda(nValICMC5_,1,MV_PAR13,dEmiDia)
			
			If nIPIDesp > 0
				oReport:PrintText(STR0032 + " ------------> IPI           : " + Str(nIPIDesp,14,2) )	// DESPESAS ACESSORIAS
			EndIf
			If 	nICMDesp > 0
				oReport:PrintText(STR0032 + " ------------> ICM            : " + Str(nICMDesp,14,2)  )	// DESPESAS ACESSORIAS
			EndIf
			If 	(nAcN3+nFretAut) > 0
				oReport:PrintText(STR0032 + " ------------> OUTRAS DESPESAS: " + Str(nAcN3+nFretAut,14,2)  )	// DESPESAS ACESSORIAS
			EndIf	
			
		EndIf
		
		nAcN6 := nAcN2 + nAcN3 + nAcN5 + xMoeda(nTotRet,1,MV_PAR13,dEmiDia) +If(lFretAut,nIcmAuto,0)
		nVlrISS:= xMoeda(nValISSC5,1,MV_PAR13,dEmiDia)
		
		cTipNeg := Posicione("SX5",1,xFilial("SX5")+"Z5"+cTipNeg,"X5_DESCRI")
		
		// Total da Nota
		//oReport:Section(2):Section(1):SetTotalText(STR0048 +  cNota + "/" + cSerie)
		oReport:Section(2):Section(1):SetTotalText(STR0048 +  cNota + "/" + cSerie + cTipNeg )
		oReport:Section(2):Section(1):Finish()    
		oReport:Section(2):Finish()
		
		
		nAcN3 += nFretAut

		If (nICMSRet > 0) .Or. (nICMAuto > 0) .Or. (nAcN3 != 0 .Or. nFretAut != 0)
		   oReport:SkipLine(1)
		EndIf
		
	EndIf

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3
	nAcD4 += nAcN4
	nAcD5 += nAcN5
	nAcD6 += nAcN6
	nAcD7 += nVlrISS

	nAcn1		:= 0
	nAcn2		:= 0
	nAcn3		:= 0
	nAcn4		:= 0
	nAcn5		:= 0
	nAcn6		:= 0
    nVlrISS		:= 0
	nCompIcm	:= 0

	dbSelectArea(cAliasQry)
	If !lQuery
		dbSkip()
	Endif

	If nAcd1+nAcD4+nAcD5 > 0 .And. ( dEmisAnt != (cAliasQry)->C5_EMISSAO .Or. Eof() )
                        
		oReport:Section(3):SetHeaderSection(.F.)
		oReport:PrintText(STR0034 +  DtoC(dEmisAnt))
		oReport:FatLine() 
		oReport:Section(3):Init()
	   	oReport:Section(3):PrintLine()	   			
		oReport:Section(3):Finish()
		oReport:SkipLine(3)		
		
		nAcD1 	:= 0
		nAcD2 	:= 0
		nAcD3 	:= 0
		nAcD4 	:= 0
		nAcD5 	:= 0
		nAcD6 	:= 0
		nAcD7 	:= 0
		
	EndIf	

	oReport:IncMeter()
EndDo

oReport:Section(2):SetPageBreak(.T.) 

Return

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRImpLocTop³ Autor ³ Marco Bianchi        ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio (Base Localizada - Top)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TRImpLocTop(oReport,cAliasQry)

Local nCt 				:= 0
Local lContinua 		:= .T., dEmisAnt

Private aImpostos		:= {}
Private cAliasSC5 		:= ""
Private cAliasSF1 		:= ""
Private cAliasSD1 		:= ""
Private cAliasSC6 		:= ""
Private nFrete   		:= 0
Private nFretAut 		:= 0
Private nSeguro  		:= 0
Private nDespesa 		:= 0
Private	nMoeda   		:= 0
Private	nTxMoeda 		:= 0
Private nDecs			:= MsDecimais(mv_par13)


oReport:Section(1):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(1):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(1):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(1):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(1):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(2):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(2):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(2):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(2):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(2):Cell("CTIPO"		):SetBlock({|| cTipo	})


oReport:Section(5):Cell("NACG1"			):SetBlock({|| nAcG1		})
oReport:Section(5):Cell("NACG2"			):SetBlock({|| nAcG2 		})
oReport:Section(5):Cell("NACGIMPINC"	):SetBlock({|| nAcGImpInc 	})
oReport:Section(5):Cell("NACGIMPNOINC"	):SetBlock({|| nAcGImpNoInc	})
oReport:Section(5):Cell("NTOTNETGER"	):SetBlock({|| nTotNetGer	})

oReport:Section(6):Cell("NACD1"		):SetBlock({|| nAcD1		})
oReport:Section(6):Cell("NACD2"		):SetBlock({|| nAcD2 		})
oReport:Section(6):Cell("NTOTDIA"	):SetBlock({|| nTotDia	})

If mv_par17 == 2
	oReport:Section(3):SetHeaderSection(.F.)	// Desabilita Impressao Cabecalho no Topo da Pagina
	oReport:Section(4):SetHeaderSection(.F.)	// Desabilita Impressao Cabecalho no Topo da Pagina
	oReport:Section(3):Hide()	
	oReport:Section(4):Hide()	
EndIf	

cNota		:= ""
cSerie		:= ""
nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0
nAcDImpInc  := 0
nAcDImpNoInc:= 0
nAcD1		:= 0
nAcD2		:= 0
nAcD3		:= 0
nAcG1		:= 0
nAcG2		:= 0
nAcGImpInc	:= 0
nAcGImpNoInc:= 0
nAcG3		:= 0
nTotNeto	:= 0
nTotNetGer	:= 0
nTotDia		:= 0



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice de Trabalho                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhereC5_ :="%"
if mv_par14==2   //nao imprimir notas com moeda diferente da escolhida
	cWhereC5_ +=" AND C5_MOEDA=" + Alltrim(str(mv_par13))
endif
cWhereC5_ += " AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"

cWhereF1 :="%"
if mv_par14==2   //nao imprimir notas com moeda diferente da escolhida
	cWhereF1 +=" AND F1_MOEDA=" + Alltrim(str(mv_par13))
endif
cWhereF1 += " AND NOT ("+IsRemito(2,"F1_TIPODOC")+")"

cSCpo:="1"
cCpo:="C6_VALIMP"+cSCpo
cCampoSC6 := "%"
While SC6->(FieldPos(cCpo))>0
	cCampoSC6 += ","+cCpo + " " + Substr(cCpo,4)
	cSCpo:=Soma1(cSCpo)
	cCpo:="C6_VALIMP"+cSCpo
Enddo
cCampoSC6 += "%"

cSCpo:="1"
cCpo:="D1_VALIMP"+cSCpo
cCamposD1 := "%"
While SD1->(FieldPos(cCpo))>0
	cCamposD1 += ","+cCpo + " " + Substr(cCpo,4)
	cSCpo:=Soma1(cSCpo)
	cCpo:="D1_VALIMP"+cSCpo
Enddo
cCamposD1 += "%"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)

If !Empty(mv_par05)
	cWhereC5_ += " AND " + MV_PAR05
	cWhereF1 += " AND " + StrTran(MV_PAR05, "C6_", "D1_")
EndIf	
If !Empty(mv_par10)
	cWhereC5_ += " AND " + MV_PAR10
	cWhereF1 += " AND " + StrTran(MV_PAR10, "C6_", "D1_")
EndIf	
If !Empty(mv_par11)
	cWhereC5_ += " AND " + MV_PAR11
	cWhereF1 += " AND " + StrTran(MV_PAR11, "C6_", "D1_")
EndIf	
If !Empty(mv_par16)
	cWhereC5_ += " AND " + MV_PAR16
	cWhereF1 += " AND " + StrTran(MV_PAR16, "C5_CLIENTE", "F1_FORNECE")
EndIf	
cWhereC5_ +="%"
cWhereF1 +="%"


oReport:Section(1):BeginQuery()	
BeginSql Alias cAliasQry
SELECT 	C5_CLIENTE CLIFOR,C5_LOJA LOJA,C5_NUM DOC,C5_SERIE SERIE,C5_EMISSAO EMISSAO
		,C5_MOEDA MOEDA,C5_TXMOEDA TXMOEDA,C5_TIPO TIPO,C5_ESPECIE ESPECIE
		,C5_FRETE FRETE,C5_FRETAUT FRETAUT,C5_SEGURO SEGURO,C5_DESPESA DESPESA
		,SA1.A1_NOME NOME,C6_NUM DOCITEM,C6_SERIE SERIEITEM,C6_CLIENTE CLIFORITEM,C6_LOJA LOJAITEM,C6_TIPO TIPOITEM
		,C6_GRADE GRADE,C6_COD COD ,C6_QTDVEN QUANT,C6_GRUPO GRUPO
		,C6_CF CF,C6_TES TES,C6_LOCAL ALMOX,C6_ITEM ITEMPV,C6_NUM PEDIDO,C6_REMITO REMITO,C6_ITEMREM ITEMREM
		,C6_PRCVEN PRCVEN,C6_VALOR TOTAL,C6_DESCON VALDESC,C6_ITEM ITEM, "2" TIPODOC %Exp:cCampoSC6%
FROM %Table:SC5% SC5, %Table:SC6% SC6, %Table:SA1% SA1
WHERE	C5_FILIAL = %xFilial:SC5%
		AND C5_NUM >= %Exp:mv_par01% AND C5_NUM <= %Exp:mv_par02%
		AND C5_EMISSAO >= %Exp:DTOS(mv_par03)%  AND C5_EMISSAO <= %Exp:DTOS(mv_par04)%
		AND C5_SERIE >= %Exp:mv_par06% AND C5_SERIE <= %Exp:mv_par07%
		AND C5_TIPO <> 'D'
		AND SC5.%notdel%
		AND SA1.A1_FILIAL = %xFilial:SA1% AND SA1.A1_COD = C5_CLIENTE AND SA1.A1_LOJA = C5_LOJA
		AND SA1.%notdel%
		AND C6_FILIAL = %xFilial:SC6% AND C6_CLIENTE = C5_CLIENTE AND C6_LOJA = C5_LOJA
		AND C6_NUM = C5_NUM AND C6_SERIE = C5_SERIE
		AND SC6.%notdel%
		%Exp:cWhereC5_%		
			
UNION ALL
	
SELECT	F1_FORNECE CLIFOR,F1_LOJA LOJA,F1_DOC DOC,F1_SERIE SERIE,F1_DTDIGIT EMISSAO
		,F1_MOEDA MOEDA,F1_TXMOEDA TXMOEDA,F1_TIPO TIPO,F1_ESPECIE ESPECIE
		,F1_FRETE,0 FRETAUT,F1_SEGURO SEGURO,F1_DESPESA DESPESA
		,SA1.A1_NOME NOME,D1_DOC DOCITEM,D1_SERIE SERIEITEM,D1_FORNECE CLIFORITEM,D1_LOJA LOJAITEM,D1_TIPO TIPOITEM
		," " GRADE,D1_COD COD,D1_QUANT QUANT,B1_GRUPO GRUPO
		,D1_CF CF,D1_TES TES,D1_LOCAL ALMOX,D1_ITEMPV ITEMPV,D1_NUMPV PEDIDO,D1_REMITO REMITO,D1_ITEMREM ITEMREM
		,D1_VUNIT PRCVEN,D1_TOTAL TOTAL,D1_VALDESC VALDESC,D1_ITEM ITEM, "1" TIPODOC %Exp:cCamposD1%
FROM %Table:SF1% SF1, %Table:SD1% SD1, %Table:SA1% SA1, %Table:SB1% SB1
WHERE	F1_FILIAL = %xFilial:SF1%
		AND F1_DOC >= %Exp:mv_par01% AND F1_DOC <= %Exp:mv_par02%
		AND F1_DTDIGIT >= %Exp:DtoS(mv_par03)% AND F1_DTDIGIT <= %Exp:DtoS(mv_par04)%
		AND F1_SERIE >= %Exp:mv_par06% AND F1_SERIE <= %Exp:mv_par07%
		AND F1_TIPO ='D'
		AND SF1.%notdel%
		AND SA1.A1_FILIAL = %xFilial:SA1% AND SA1.A1_COD = F1_FORNECE AND SA1.A1_LOJA=F1_LOJA
		AND SA1.%notdel%
		AND D1_FILIAL = %xFilial:SD1% AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA
		AND D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE
		AND SD1.%notdel%
		AND B1_FILIAL = %xFilial:SB1%
		AND SB1.%notdel%
		AND B1_COD = D1_COD
		%Exp:cWhereF1%		
ORDER BY EMISSAO,TIPODOC,DOC,SERIE,COD,ITEM
EndSql 
oReport:Section(1):EndQuery()

TcSetField(cAliasQry, 'EMISSAO', 'D', 08, 0  )
oReport:SetMeter((cAliasQry)->(LastRec()))
dbSelectArea(cAliasQry)
dbGoTop()
While !(cAliasQry)->(Eof()) .And. lContinua

	oReport:IncMeter()
	
	dEmisAnt    := (cAliasQry)->EMISSAO
	dEmissao    := (cAliasQry)->EMISSAO
	cNota		:= (cAliasQry)->DOC
	cTipo		:= (cAliasQry)->TIPO
	cTipoDoc	:= (cAliasQry)->TIPODOC
	cSerie		:= (cAliasQry)->SERIE
	cCliente	:= (cAliasQry)->CLIFOR + (cAliasQry)->LOJA
	cNome	  	:= (cAliasQry)->NOME
	cLoja		:= (cAliasQry)->LOJA
	nFrete		:= (cAliasQry)->FRETE
	nSeguro		:= (cAliasQry)->SEGURO
	nDespesa	:= (cAliasQry)->DESPESA
	nMoeda		:= (cAliasQry)->MOEDA
	nTxMoeda	:= (cAliasQry)->TXMOEDA
	nFretAut    := (cAliasQry)->FRETAUT	
	nCt         := 1
	
	If (cAliasQry)->TIPODOC == "1" 
		TRPrinD1Top(@nCt,oReport,cAliasQry)   
	Else	
		TRPrinD2Top(@nCt,oReport,cAliasQry)
	Endif

	nAcN3 := 0
	nTotNeto := 0
	If nAcN2 > 0
		nAcN3 := xmoeda(nFrete+nSeguro+nDespesa,nMoeda,mv_par13,dEmisAnt,nDecs+1,nTXMoeda) 
		nTotNeto := nAcN2+nAcN3+nFretAut+nAcImpInc

		If nAcN3 != 0 .Or. nFretAut != 0
			oReport:PrintText(STR0032 + " ------------> " + Str(nAcN3+nFretAut,14,2))		// DESPESAS ACESSORIAS
			oReport:SkipLine(1)			
		EndIf
		

		If cTipoDoc == "2" 
			nAcGImpInc  += nAcImpInc
			nAcGImpNoInc+= nAcImpNoInc
			nAcG1 += nAcN1
			nAcG2 += nAcN2
			nAcG3 += nAcN3+nFretAut
			nTotNetGer += nAcN2+nAcN3+nAcImpInc
		Else
			nAcGImpInc  -= nAcImpInc
			nAcGImpNoInc-= nAcImpNoInc
			nAcG1 -= nAcN1
			nAcG2 -= nAcN2
			nAcG3 -= nAcN3+nFretAut
			nTotNetGer -= nAcN2+nAcN3+nAcImpInc			
		Endif
	EndIf

	nTotDia += nAcN2+nAcImpInc
	nAcDImpInc  += nAcImpInc
	nAcDImpNoInc+= nAcImpNoInc
	nAcD1 		+= nAcN1
	nAcD2 		+= nAcN2
	nAcD3 		+= nAcN3+nFretAut

	nAcImpInc   := 0
	nAcImpNoInc := 0
	nAcn1		:= 0
	nAcn2		:= 0
	nAcn3		:= 0

	If ( nAcd1 > 0 .And. ( dEmisAnt != (cAliasQry)->EMISSAO .Or. Eof() ))
		oReport:Section(6):SetHeaderSection(.F.)
		oReport:PrintText(STR0034 +  DtoC(dEmisAnt))
		oReport:FatLine() 
		oReport:Section(6):Init()
		oReport:Section(6):PrintLine()
		oReport:Section(6):Finish()
		oReport:SkipLine(2)		
		
		nAcDImpInc  := 0
		nAcDImpNoInc:= 0
		nAcD1 		:= 0
		nAcD2 		:= 0
		nAcD3 		:= 0
		nTotDia		:= 0
	Endif

End // Documento, Serie

oReport:Section(5):SetHeaderSection(.F.)
oReport:PrintText(STR0060)
oReport:Section(5):Init()

oReport:Section(5):Cell("CCOD"):Hide()
oReport:Section(5):Cell("CDESC"	):Hide()
oReport:Section(5):Cell("ALMOX"):Hide()
oReport:Section(5):Cell("PEDIDO"):Hide()
oReport:Section(5):Cell("ITEM"):Hide()
oReport:Section(5):Cell("REMITO"):Hide()
oReport:Section(5):Cell("ITEMREM"):Hide()
oReport:Section(5):Cell("NACGIMPINC"):Hide()
oReport:Section(5):Cell("NACGIMPNOINC"):Hide()

oReport:Section(5):PrintLine()
oReport:Section(5):Finish()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRPrinD2Top³ Autor ³ Marco Bianchi        ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SC6 (Base Localizada Top).                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4 	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC Function TRPRIND2TOP(nCt,oReport,cAliasQry)

Local nTotImpInc  	:= 0
Local nTotImpNoInc	:= 0
Local nImpInc		:= 0
Local nImpNoInc		:= 0
Local nQuant		:= 0
Local nTotal		:= 0
Local nTotcImp		:= 0
Local cNumPed  		:= ""
Local nY       		:= 0 
Local cMascara 		:= GetMv("MV_MASCGRD")
Local nTamRef  		:= Val(Substr(cMascara,1,2))
Local nReg 			:= 0
Local cFilSC5       := "" 
Local cFilSC6       := "" 


oReport:Section(2):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(2):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(2):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(2):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(2):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(4):Cell("CCOD"		):SetBlock({|| cCod			})
oReport:Section(4):Cell("ALMOX"		):SetBlock({|| cLocal		})
oReport:Section(4):Cell("CDESC"		):SetBlock({|| cDesc		})
oReport:Section(4):Cell("NQUANT"	):SetBlock({|| nQuant		})
oReport:Section(4):Cell("NPRCVEN"	):SetBlock({|| nPrcVen		})
oReport:Section(4):Cell("NTOTAL"	):SetBlock({|| nTotal		})
oReport:Section(4):Cell("NIMPINC"	):SetBlock({|| nImpInc		})
oReport:Section(4):Cell("NIMPNOINC"	):SetBlock({|| nImpnoInc	})
oReport:Section(4):Cell("NTOTCIMP"	):SetBlock({|| nTotcImp		})
oReport:Section(4):Cell("PEDIDO"	):SetBlock({|| cPedido		})
oReport:Section(4):Cell("ITEM"		):SetBlock({|| cItemPV		})
oReport:Section(4):Cell("REMITO"	):SetBlock({|| cRemito		})
oReport:Section(4):Cell("ITEMREM"	):SetBlock({|| cItemrem		})


nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0

If len(oReport:Section(2):GetAdvplExp("SC5")) > 0
   cFilSC5 := oReport:Section(2):GetAdvplExp("SC5")
EndIf
If len(oReport:Section(4):GetAdvplExp("SC6")) > 0
   cFilSC6 := oReport:Section(4):GetAdvplExp("SC6")
EndIf

While !Eof() .and. (cAliasQry)->DOC+(cAliasQry)->SERIE+(cAliasQry)->CLIFOR+(cAliasQry)->LOJA == cNota+cSerie+cCliente

	dbSelectArea("SC5")
	dbSetOrder(1)
	dbSeek( xFilial()+ (cAliasQry)->DOC +(cAliasQry)->SERIE +(cAliasQry)->CLIFOR + (cAliasQry)->LOJA )
	// Verifica filtro do usuario
	If !Empty(cFilSC5) .And. !(&cFilSC5)
	   dbSelectArea(cAliasQry)	
       dbSkip()
	   Loop
	EndIf	
	        
	dbSelectArea("SC6")
	dbSetOrder(3)
	dbSeek( xFilial()+ (cAliasQry)->DOCITEM +(cAliasQry)->SERIEITEM +(cAliasQry)->CLIFORITEM + (cAliasQry)->LOJAITEM +(cAliasQry)->COD + (cAliasQry)->ITEM )
	// Verifica filtro do usuario
	If !Empty(cFilSC6) .And. !(&cFilSC6)
	   dbSelectArea(cAliasQry)	
       dbSkip()
   	   Loop
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasQry)	
	lRet:=ValidMasc((cAliasQry)->COD,MV_PAR08)
	If !lRet
		dbSkip()
		Loop
	Endif

	If nCt == 1
		oReport:Section(2):Init()
		oReport:Section(2):PrintLine()
		oReport:Section(2):Finish()
		oReport:Section(4):Init()
		nCt++
	EndIf

	cCod := IIF((cAliasQry)->GRADE == "S".And. MV_PAR09 == 1,Substr((cAliasQry)->COD,1,nTamRef),(cAliasQry)->COD)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza Descricao conforme mv_par12         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par12 == 1
		dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasQry)->COD)
        cDesc := B1_DESC
	Else
		dbSelectArea("SA7");dbSetOrder(2)
		If dbSeek(xFilial()+(cAliasQry)->COD+(cAliasQry)->CLIFOR+(cAliasQry)->LOJA)
            cDesc := A7_DESCCLI
		Else
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasQry)->COD)
            cDesc := B1_DESC
		Endif
	Endif

	dbSelectArea(cAliasQry)
	cCf         := (cAliasQry)->CF
	cTes        := (cAliasQry)->TES
	cNumPed     := (cAliasQry)->PEDIDO
	nTotQuant   := 0
	nTotal      := 0
	nTotcImp    := 0
	nTotImpInc  := 0
	nTotImpNoInc:= 0
	nPrcVen     := xmoeda((cAliasQry)->PRCVEN,(cAliasQry)->MOEDA,mv_par13,,nDecs+1,(cAliasQry)->TXMOEDA)
    cLocal   := (cAliasQry)->ALMOX
    cPedido  := (cAliasQry)->PEDIDO
    cItemPV  := (cAliasQry)->ITEMPV
    cRemito  := (cAliasQry)->REMITO
    cItemRem := (cAliasQry)->ITEMREM
    cTipNeg	 := Posicione("SA1",1,xFilial("SA1")+(cAliasQry)->CLIFOR+(cAliasQry)->LOJA,"A1_WTIPNEG")  //20180413
    cTipNeg  := Posicione("SX5",1,xFilial("SX5")+"Z5"+cTipNeg,"X5_DESCRI") //20180413
    
	nReg := 0
	If (cAliasQry)->GRADE == "S" .And. MV_PAR09 == 1
		cProdRef:= Substr((cAliasQry)->COD,1,nTamRef)
		cCod:= Substr((cAliasQry)->COD,1,nTamRef)
		While !Eof() .And. cProdRef == Substr((cAliasQry)->COD,1,nTamRef) ;
				.And. (cAliasQry)->GRADE == "S" .And. cNumPed == (cAliasQry)->PEDIDO
			nTotQuant+= (cAliasQry)->QUANT
			nTotal   += IIF(!((cAliasQry)->TIPO $ "IP"),xmoeda((cAliasQry)->TOTAL,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA),0)

			If (cAliasQry)->TIPO == "I"
				nCompIcm+=xmoeda((cAliasQry)->TOTAL,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
			EndIf

			nImpInc  := 0
			nImpNoInc:= 0

			aImpostos:=TesImpInf((cAliasQry)->TES)

			For nY:=1 to Len(aImpostos)
				cCampImp:=(cAliasQry)+"->"+(Substr(aImpostos[nY][2],4))
				If ( aImpostos[nY][3]=="1" )
					nImpInc     += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
				Else
					nImpNoInc   += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
				EndIf
			Next

			nTotImpInc     += nImpInc
			nTotImpNoInc   += nImpNoInc

			nReg     := Recno()

			dbSkip()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida o produto conforme a mascara       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet:=ValidMasc((cAliasQry)->COD,MV_PAR08)
			If !lRet
				dbSkip()
				Loop
			Endif
		End

		nTotcImp := (nTotal+nTotImpInc)
		nQuant  := nTotQuant
		oReport:Section(4):PrintLine()

		nAcN1       += nTotQuant
		nAcN2       += nTotal
		nAcImpInc   += nTotImpInc
		nAcImpNoInc += nTotImpNoInc

	Else
	
		nImpInc  := 0
		nImpNoInc:= 0

		aImpostos:=TesImpInf((cAliasQry)->TES)

		For nY:=1 to Len(aImpostos)
			cCampImp:=cAliasQry+"->"+(substr(aImpostos[nY][2],4))
			If ( aImpostos[nY][3]=="1" )
				nImpInc     += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
			Else
				nImpNoInc   += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
			EndIf
		Next

		cCod:= (cAliasQry)->COD
		nQuant := (cAliasQry)->QUANT
        nPrcVen :=  xMoeda((cAliasQry)->PRCVEN  ,(cAliasQry)->MOEDA,MV_PAR13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
		nTotal :=  xMoeda((cAliasQry)->TOTAL	,(cAliasQry)->MOEDA,MV_PAR13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA) 
	    nTotcImp := nImpInc+xMoeda((cAliasQry)->TOTAL,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)

		oReport:Section(4):PrintLine()

		nAcImpInc   += nImpInc
		nAcImpNoInc += nImpNoInc

		nAcN1  += (cAliasQry)->QUANT
		nAcN2  += xmoeda((cAliasQry)->TOTAL,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)

	Endif
	
	dbSelectArea(cAliasQry)
	If nReg==0
		dbSkip()
	Endif
End // Nota   

If !(nQuant+nTotal+nImpInc+nImpNoInc+nTotcImp > 0)
	oReport:Section(4):AFunction := {}
	TRFunction():New(oReport:Section(4):Cell("NQUANT")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NTOTAL")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NIMPINC")	,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	oReport:SetTotalInLine(.F.)
Else
	//oReport:Section(4):SetTotalText(STR0048 + " " +  cNota + "/" + cSerie)
	oReport:Section(4):SetTotalText(STR0048 + " " +  cNota + "/" + cSerie + cTipNeg)
	oReport:Section(4):Finish()
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRPrinD1Top³ Autor ³ Marco Bianchi        ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SD1 (Base Localizada - Top).              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC Function TRPRIND1TOP(nCt,oReport,cAliasQry)

Local nY:=0
Local cFilSF1 := ""
Local cFilSD1 := ""
Local nQuant  := 0
Local nTotal := 0
Local nImpInc := 0
Local nImpNoInc := 0
Local nTotcImp := 0

oReport:Section(1):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(1):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(1):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(1):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(1):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(3):Cell("CCOD"		):SetBlock({|| cCod			})
oReport:Section(3):Cell("ALMOX"		):SetBlock({|| cLocal		})
oReport:Section(3):Cell("CDESC"		):SetBlock({|| cDesc		})
oReport:Section(3):Cell("NQUANT"	):SetBlock({|| nQuant		})
oReport:Section(3):Cell("NPRCVEN"	):SetBlock({|| nPrcVen 		})
oReport:Section(3):Cell("NTOTAL"	):SetBlock({|| nTotal		})
oReport:Section(3):Cell("NIMPINC"	):SetBlock({|| nImpInc 		})
oReport:Section(3):Cell("NIMPNOINC"	):SetBlock({|| nImpnoInc	})
oReport:Section(3):Cell("NTOTCIMP"	):SetBlock({||nTotcImp 		})
oReport:Section(3):Cell("PEDIDO"	):SetBlock({|| cPedido		})
oReport:Section(3):Cell("ITEM"		):SetBlock({|| cItemPV		})
oReport:Section(3):Cell("REMITO"	):SetBlock({|| cRemito		})
oReport:Section(3):Cell("ITEMREM"	):SetBlock({|| cItemrem		})
    
nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0
cPedido 	:= ""
cItemPV		:= ""
cRemito 	:= ""
cItemrem 	:= ""
cLocal      := ""

If len(oReport:Section(1):GetAdvplExp("SF1")) > 0
   cFilSF1 := oReport:Section(1):GetAdvplExp("SF1")
EndIf
If len(oReport:Section(3):GetAdvplExp("SD1")) > 0
   cFilSD1 := oReport:Section(3):GetAdvplExp("SD1")
EndIf


While !Eof() .and. (cAliasQry)->TIPODOC == "1" .And. (cAliasQry)->DOC+(cAliasQry)->SERIE+(cAliasQry)->CLIFOR+(cAliasQry)->LOJA == cNota+cSerie+cCliente
	

	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek( xFilial()+ (cAliasQry)->DOC +(cAliasQry)->SERIE +(cAliasQry)->CLIFOR + (cAliasQry)->LOJA )
	// Verifica filtro do usuario
	If !Empty(cFilSF1) .And. !(&cFilSF1)
	   dbSelectArea(cAliasQry)	
       dbSkip()
	   Loop
	EndIf	
	        
	dbSelectArea("SD1")
	dbSetOrder(1)
	dbSeek( xFilial()+ (cAliasQry)->DOCITEM +(cAliasQry)->SERIEITEM +(cAliasQry)->CLIFORITEM + (cAliasQry)->LOJAITEM +(cAliasQry)->COD + (cAliasQry)->ITEM )
	// Verifica filtro do usuario
	If !Empty(cFilSD1) .And. !(&cFilSD1)
	   dbSelectArea(cAliasQry)	
       dbSkip()
   	   Loop
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasQry)
	lRet:=ValidMasc((cAliasQry)->COD,MV_PAR08)

	If !lRet
		dbSkip()
		Loop
	Endif

	If nCt == 1
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		oReport:Section(1):Finish()
		oReport:Section(3):Init()
		nCt++
	EndIf
	dbSelectArea(cAliasQry)

	nTotQuant   := 0
	nTotcImp    := 0
	nTotal      := 0
	nImpInc  	:= 0
	nImpNoInc	:= 0

	aImpostos:=TesImpInf((cAliasQry)->TES)
	For nY:=1 to Len(aImpostos)
		cCampImp:=cAliasQry+"->"+(Substr(aImpostos[nY][2],4))
		If ( aImpostos[nY][3]=="1" )
			nImpInc   += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
		Else
			nImpNoInc += xmoeda(&cCampImp,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
		EndIf
	Next

	If mv_par12 == 1
		dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasQry)->COD)
        cDesc := B1_DESC
	Else
		dbSelectArea("SA7");dbSetOrder(2)
		If dbSeek(xFilial()+(cAliasQry)->COD+(cAliasQry)->CLIFOR+(cAliasQry)->LOJA)
            cDesc := A7_DESCCLI
		Else
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasQry)->COD)
            cDesc := B1_DESC
		Endif
	Endif
	
	dbSelectArea(cAliasQry)
	cCod:= (cAliasQry)->COD
	nQuant := (cAliasQry)->QUANT
	nPrcVen := xMoeda(((cAliasQry)->PRCVEN - ((cAliasQry)->VALDESC/(cAliasQry)->QUANT)) ,(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
	nTotal  := xMoeda(((cAliasQry)->TOTAL - (cAliasQry)->VALDESC),(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA) 
	nTotcImp := nImpInc+xmoeda(((cAliasQry)->TOTAL - (cAliasQry)->VALDESC),(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
    cLocal   := (cAliasQry)->ALMOX
    
	oReport:Section(3):PrintLine()

	nAcImpInc   += nImpInc
	nAcImpNoInc += nImpNoInc

	nAcN1  += (cAliasQry)->QUANT
	nAcN2  += xmoeda(((cAliasQry)->TOTAL - (cAliasQry)->VALDESC),(cAliasQry)->MOEDA,mv_par13,(cAliasQry)->EMISSAO,nDecs+1,(cAliasQry)->TXMOEDA)
	
	dbSelectArea(cAliasQry)
	dbSkip()
End 

If !(nQuant+nTotal+nImpInc+nImpNoInc+nTotcImp > 0)
	oReport:Section(3):aFunction := {}		// Zera array de totais
	TRFunction():New(oReport:Section(3):Cell("NQUANT")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NTOTAL")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NIMPINC")	    ,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	oReport:SetTotalInLine(.F.)
Else
	oReport:Section(3):SetTotalText(STR0048 + " " +  cNota + "/" + cSerie)
	oReport:Section(3):Finish()
EndIf	

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRImpLocCB ³ Autor ³ Marco Bianchi        ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio Localizado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TRImpLocCB(oReport)

Local nCt 		:= 0
Local lContinua := .T., dEmisAnt
Local cCondicao
Local lNovoDia := .F.  
Local cFilSF1           := "" 
Local cFilSC5           := "" 

Private aImpostos	:= {}
Private nDecs		:= MsDecimais(mv_par13)
Private cAliasSC5 	:= ""
Private cAliasSF1 	:= ""
Private cAliasSD1 	:= ""
Private cAliasSC6 	:= ""
Private cAliasPrt 	:= ""
Private nFrete   	:= 0
Private nFretAut 	:= 0
Private nSeguro  	:= 0
Private nDespesa 	:= 0
Private	nMoeda   	:= 0
Private	nTxMoeda 	:= 0
Private	cSerieNF 	:= ""

oReport:Section(1):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(1):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(1):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(1):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(1):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(2):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(2):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(2):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(2):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(2):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(5):Cell("NACG1"			):SetBlock({|| nAcG1		})
oReport:Section(5):Cell("NACG2"			):SetBlock({|| nAcG2 		})
oReport:Section(5):Cell("NACGIMPINC"	):SetBlock({|| nAcGImpInc 	})
oReport:Section(5):Cell("NACGIMPNOINC"	):SetBlock({|| nAcGImpNoInc	})
oReport:Section(5):Cell("NTOTNETGER"	):SetBlock({|| nTotNetGer	})

oReport:Section(6):Cell("NACD1"		):SetBlock({|| nAcD1		})
oReport:Section(6):Cell("NACD2"		):SetBlock({|| nAcD2 		})
oReport:Section(6):Cell("NTOTDIA"	):SetBlock({|| nTotDia	})

If mv_par17 == 2
	oReport:Section(3):SetHeaderSection(.F.)	// Desabilita Impressao Cabecalho no Topo da Pagina
	oReport:Section(4):SetHeaderSection(.F.)	// Desabilita Impressao Cabecalho no Topo da Pagina
	oReport:Section(3):Hide()	
	oReport:Section(4):Hide()	
EndIf	


nAcG1		:= 0
nAcG2		:= 0
nAcGImpInc	:= 0
nAcGImpNoInc:= 0
nAcG3		:= 0
nTotNeto    := 0
nTotNetGer  := 0  
nTotDia 	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Utilizar a funcao MakeAdvlExpr, somente quando for utilizar o range de parametros para ambiente CDX ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeAdvplExpr("MTR550P9R1") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice de Trabalho                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSC5 := "SC5"
cAliasSC6 := "SC6"
dbSelectArea("SC5")
cIndex	:= CriaTrab("",.F.)
cKey 	:= 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'

cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par06
cCondicao += '".And.C5_SERIE<= "'+mv_par07+'".And.C5_TIPO <> "D"'

If !Empty(mv_par16)
	cCondicao += '.And.'+mv_par16+''
EndIf	

cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		

if mv_par14==2   //nao imprimir notas com moeda diferente da escolhida
	cCondicao+=" .And. C5_MOEDA==" + Alltrim(str(mv_par13))
endif

IndRegua("SC5",cIndex,cKey,,cCondicao)
nIndex := RetIndex("SC5")
dbSelectArea("SC5")
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(nIndex+1)
dbGoTop()


cAliasSF1 := "SF1"
cAliasSD1 := "SD1"
dbSelectArea("SF1")
cIndex1  := CriaTrab("",.F.)
cKey     := 'F1_FILIAL+DTOS(F1_DTDIGIT)+F1_DOC+F1_SERIE'

cCondicao := 'F1_FILIAL=="'+xFilial("SF1")+'".And.F1_DOC>="'+mv_par01+'"'
cCondicao += '.And.F1_DOC<="'+mv_par02+'".And.DTOS(F1_DTDIGIT)>="'+DTOS(mv_par03)+'"'
cCondicao += '.And.DTOS(F1_DTDIGIT)<="'+DTOS(mv_par04)+'".And. F1_SERIE>="'+mv_par06
cCondicao += '".And.F1_SERIE<= "'+mv_par07+'".And.F1_TIPO == "D"'

If !Empty(mv_par16)
	cCondicao += '.And.'+StrTran(mv_par16,"C5_CLIENTE","F1_FORNECE")+''
EndIf	

cCondicao += '.And. !('+IsRemito(2,'SF1->F1_TIPODOC')+')'		

if mv_par14==2  //nao imprimir notas com moeda diferente da escolhida
	cCondicao+=" .And. F1_MOEDA==" + AllTrim(str(mv_par13))
endif

IndRegua("SF1",cIndex1,cKey,,cCondicao)
nIndex := RetIndex("SF1")
dbSelectArea("SF1")
dbSetIndex(cIndex1+OrdBagExt())
dbSetOrder(nIndex+1)
dbGoTop()

cNota		:= ""
cSerie		:= ""
nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0
nAcDImpInc  := 0
nAcDImpNoInc:= 0
nAcD1		:= 0
nAcD2		:= 0
nAcD3		:= 0

dbSelectArea(cAliasSC5)
oReport:SetMeter((cAliasSC5)->(LastRec()))

If len(oReport:Section(1):GetAdvplExp("SF1")) > 0
   cFilSF1 := oReport:Section(1):GetAdvplExp("SF1")
EndIf

If len(oReport:Section(2):GetAdvplExp("SC5")) > 0
   cFilSC5 := oReport:Section(2):GetAdvplExp("SC5")
EndIf


While (!(cAliasSF1)->(Eof()) .Or. !(cAliasSC5)->(Eof()) ).And. lContinua

	
	oReport:IncMeter()
	nCt := 1
	If !(cAliasSF1)->(eof()) .And. If(!(cAliasSC5)->(EOF()),(cAliasSC5)->C5_EMISSAO > (cAliasSF1)->F1_DTDIGIT,.T.)

		// Verifica filtro do usuario
		If !Empty(cFilSF1) .And. !(&cFilSF1)
    	   dbSkip()
		   Loop
		EndIf	

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial()+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA)
		dbSelectArea("SD1")
		dbSetOrder(1)
		dbSeek(cFilial+(cAliasSF1)->F1_DOC+(cAliasSF1)->F1_SERIE+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA)

		cAliasPrt   := cAliasSF1
		dEmisAnt    := (cAliasSF1)->F1_DTDIGIT
		dEmissao    := (cAliasSF1)->F1_DTDIGIT
		cTipo	    := (cAliasSF1)->F1_TIPO
		cNota		:= (cAliasSF1)->F1_DOC
		cSerie  	:= (cAliasSF1)->F1_SERIE
		cSerieNF  	:= (cAliasSF1)->F1_SERIE
		cCliente	:= (cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA
		cLoja		:= (cAliasSF1)->F1_LOJA		
		nFrete		:= (cAliasSF1)->F1_FRETE
		nSeguro		:= (cAliasSF1)->F1_SEGURO
		nDespesa	:= (cAliasSF1)->F1_DESPESA
		nMoeda		:= (cAliasSF1)->F1_MOEDA
		nTxMoeda	:= (cAliasSF1)->F1_TXMOEDA
		cNome       := SA1->A1_NOME

		DbSelectArea(cAliasSD1)
		TRPrinD1CB(@nCt,oReport)
	ElseIf  !(cAliasSC5)->(Eof())
	
	
		// Verifica filtro do usuario
		If !Empty(cFilSC5) .And. !(&cFilSC5)
    	   dbSkip()
		   Loop
		EndIf	

		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial()+(cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA)
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(cFilial+(cAliasSC5)->C5_NUM+(cAliasSC5)->C5_SERIE+(cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA)

		cAliasPrt   := cAliasSC5
		dEmisAnt    := (cAliasSC5)->C5_EMISSAO
		dEmissao    := (cAliasSC5)->C5_EMISSAO
		cTipo	    := (cAliasSC5)->C5_TIPO
		cNota		:= (cAliasSC5)->C5_NUM
		cSerie		:= (cAliasSC5)->C5_SERIE
		cSerieNF	:= (cAliasSC5)->C5_SERIE
		cCliente	:= (cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA
		Loja		:= (cAliasSC5)->C5_LOJA
		nFrete		:= (cAliasSC5)->C5_FRETE
		nFretAut    := (cAliasSC5)->C5_FRETAUT
		nSeguro		:= (cAliasSC5)->C5_SEGURO
		nDespesa	:= (cAliasSC5)->C5_DESPESA
		nMoeda		:= (cAliasSC5)->C5_MOEDA
		nTxMoeda	:= (cAliasSC5)->C5_TXMOEDA
		cLoja		:= (cAliasSF1)->F1_LOJA		
		cNome       := SA1->A1_NOME		
		DbSelectArea(cAliasSC6)
		TRPRIND2CB(@nCt,oReport)
	Endif

	nAcN3 := 0
	nTotNeto := 0
	If nAcN2 > 0
		nAcN3 := xmoeda(nFrete+nSeguro+nDespesa,nMoeda,mv_par13,dEmisAnt,nDecs+1,nTXMoeda)
		nTotNeto := nAcN2+nAcN3+nFretAut+nAcImpInc
		
		If nAcN3 != 0 .Or. nFretAut != 0
			oReport:PrintText(STR0032 + " ------------> " + Str(nAcN3+ nFretAut,14,2))		// DESPESAS ACESSORIAS
			oReport:SkipLine(1)			
		EndIf
	
		If cAliasPrt   == cAliasSC5
			nAcGImpInc  += nAcImpInc
			nAcGImpNoInc+= nAcImpNoInc
			nAcG1 += nAcN1
			nAcG2 += nAcN2
			nAcG3 += nAcN3+nFretAut
			nTotNetGer += nAcN2+nAcN3+nAcImpInc			
		Else
			nAcGImpInc  -= nAcImpInc
			nAcGImpNoInc-= nAcImpNoInc
			nAcG1 -= nAcN1
			nAcG2 -= nAcN2
			nAcG3 -= nAcN3+nFretAut
			nTotNetGer -= nAcN2+nAcN3+nAcImpInc			
		Endif

	EndIf

	nAcDImpInc  += nAcImpInc
	nAcDImpNoInc+= nAcImpNoInc
	nTotDia += nAcN2+nAcImpInc

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3+nFretAut

	nAcImpInc   := 0
	nAcImpNoInc := 0

	nAcn1 := 0
	nAcn2 := 0
	nAcn3 := 0

	dbSelectArea(cAliasPrt)
	dbSkip()
	If cAliasPrt   == cAliasSF1
		lNovoDia := ( nAcd1 > 0 .And. ( dEmisAnt != F1_DTDIGIT .Or. Eof() ))
		dDia     := (cAliasPrt)->F1_DTDIGIT
	Else
		lNovoDia := ( nAcd1 > 0 .And. ( dEmisAnt != C5_EMISSAO .Or. Eof() ))
		dDia     := (cAliasPrt)->C5_EMISSAO
	Endif
	
	If lNovoDia
		oReport:Section(6):SetHeaderSection(.F.)
		oReport:PrintText(STR0034 +  DtoC(dEmisAnt))
		oReport:FatLine() 
		oReport:Section(6):Init()
		oReport:Section(6):PrintLine()
		oReport:Section(6):Finish()
		oReport:SkipLine(2)		
		nAcD1 := 0
		nAcD2 := 0
		nTotDia := 0
	EndIf

End // Documento, Serie

oReport:Section(5):SetHeaderSection(.F.)
oReport:PrintText(STR0060)
oReport:Section(5):Init()
oReport:Section(5):PrintLine()
oReport:Section(5):Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve condicao original ao SC5 e apaga arquivo de trabalho.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("SC5")
dbSelectArea("SC5")
dbClearFilter()
dbSetOrder(1)

RetIndex("SF1")
dbSelectArea("SF1")
dbClearFilter()
dbSetOrder(1)

cIndex += OrdBagExt()
If File(cIndex)
	Ferase(cIndex)
Endif
cIndex1 += OrdBagExt()
If File(cIndex1)
	Ferase(cIndex1)
Endif


dbSelectArea("SC6")
dbSetOrder(1)

dbSelectArea("SD1")
dbSetOrder(1)

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRPrinD1CB³ Autor ³ Marco Bianchi         ³ Data ³ 09/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SD1 (Localizacoes - Code Base).           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4 	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC Function TRPrinD1CB(nCt,oReport)

Local nY   := 0
Local cExpr:= ""
Local cFilSD1 := ""
Local nQuant := 0
Local nTotal := 0
Local nImpInc := 0
Local nImpNoInc := 0
Local nTotcImp := 0

oReport:Section(1):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(1):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(1):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(1):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(1):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(3):Cell("CCOD"		):SetBlock({|| cCod			})
oReport:Section(3):Cell("CDESC"		):SetBlock({|| cDesc		})
oReport:Section(3):Cell("NQUANT"	):SetBlock({|| nQuant		})
oReport:Section(3):Cell("NPRCVEN"	):SetBlock({|| nPrcVen 		})
oReport:Section(3):Cell("NTOTAL"	):SetBlock({|| nTotal		})
oReport:Section(3):Cell("NIMPINC"	):SetBlock({|| nImpInc 		})
oReport:Section(3):Cell("NIMPNOINC"	):SetBlock({|| nImpnoInc	})
oReport:Section(3):Cell("NTOTCIMP"	):SetBlock({||nTotcImp 		})
oReport:Section(3):Cell("PEDIDO"	):SetBlock({|| cPedido		})
oReport:Section(3):Cell("ITEM"		):SetBlock({|| cItemPV		})
oReport:Section(3):Cell("REMITO"	):SetBlock({|| cRemito		})
oReport:Section(3):Cell("ITEMREM"	):SetBlock({|| cItemrem		})

nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0
cPedido 	:= ""
cItemPV		:= ""
cRemito 	:= ""
cItemrem 	:= ""


If len(oReport:Section(3):GetAdvplExp("SD1")) > 0
   cFilSD1 := oReport:Section(3):GetAdvplExp("SD1")
EndIf

cExpr := IIf(!Empty(mv_par05),mv_par05,"")
cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par10)," .AND. "+mv_par10,""),IIf(!Empty(mv_par10),mv_par10,""))
cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par11)," .AND. "+mv_par11,""),IIf(!Empty(mv_par11),mv_par11,""))
cExpr := StrTran(cExpr, "C6_", "D1_")
While !Eof() .and. D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == cNota+cSerieNF+cCliente

	// Verifica filtro do usuario
	If !Empty(cFilSD1) .And. !(&cFilSD1)
		dbSelectArea(cAliasSD1)
       dbSkip()
   	   Loop
	EndIf	

	If !Empty(cExpr)
		If !(&(cExpr)) .Or. D1_SERIE < mv_par06 .Or. D1_SERIE > mv_par07 .Or. ;
		    TRIM(D1_ESPECIE) <> TRIM(SF1->F1_ESPECIE)				
			dbSkip()
			Loop
		Endif
	Else
		If D1_SERIE < mv_par06 .Or. D1_SERIE > mv_par07 .Or. ;
		    TRIM(D1_ESPECIE) <> TRIM(SF1->F1_ESPECIE)				
			dbSkip()
			Loop
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:=ValidMasc((cAliasSD1)->D1_COD,MV_PAR08)

	If !lRet
		dbSkip()
		Loop
	Endif

	If nCt == 1
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		oReport:Section(1):Finish()
		oReport:Section(3):Init()		
		nCt++
		dbSelectArea(cAliasSD1)
	EndIf

	dbSelectArea(cAliasSD1)
	nTotQuant   := 0
	nTotal      := 0
	nImpInc  := 0
	nImpNoInc:= 0

	aImpostos:=TesImpInf((cAliasSD1)->D1_TES)

	For nY:=1 to Len(aImpostos)
		cCampImp:=cAliasSD1+"->"+(aImpostos[nY][2])
		If ( aImpostos[nY][3]=="1" )
			nImpInc   += xmoeda(&cCampImp,(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
		Else
			nImpNoInc += xmoeda(&cCampImp,(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
		EndIf
	Next


	IF mv_par12 == 1
		dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSD1)->D1_COD)
        cDesc := B1_DESC
	Else
		dbSelectArea("SA7");dbSetOrder(2)
		If dbSeek(xFilial()+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA)
            cDesc := A7_DESCCLI
		Else
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSD1)->D1_COD)
            cDesc := B1_DESC
		Endif
	Endif

    dbSelectArea(cAliasSD1)
	cCod:= (cAliasSD1)->D1_COD
	cLocal:= (cAliasSD1)->D1_LOCAL
	nQuant := (cAliasSD1)->D1_QUANT
	nPrcVen := xMoeda((D1_VUNIT - (D1_VALDESC/D1_QUANT)) ,(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
	nTotal  := xMoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
	nTotcImp := nImpInc+xmoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
	
	oReport:Section(3):PrintLine()

	nAcImpInc   += nImpInc
	nAcImpNoInc += nImpNoInc
	nAcN1  		+= D1_QUANT
	nAcN2  		+= xmoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par13,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
	
	dbSelectArea(cAliasSD1)	
	dbSkip()
	
End // Nota

If !(nQuant+nTotal+nImpInc+nImpNoInc+nTotcImp > 0)
	oReport:Section(3):aFunction := {}		// Zera array de totais
	TRFunction():New(oReport:Section(3):Cell("NQUANT")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NTOTAL")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NIMPINC")	,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(3):Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	oReport:SetTotalInLine(.F.)
Else
	oReport:Section(3):SetTotalText(STR0048 + " " +  cNota + "/" + cSerie)
	oReport:Section(3):Finish()
EndIf	


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TRPrinD2CB³ Autor ³ Marco Bianchi         ³ Data ³ 09/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SC6 (Localizacoes - Code Base).           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550 - R4	                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TRPRIND2CB(nCt,oReport)

Local nQuant    	:= 0
Local nTotal    	:= 0
Local nTotcImp    	:= 0
Local nTotImpInc  	:= 0
Local nTotImpNoInc	:= 0
Local nImpInc		:= 0
Local nImpNoInc		:= 0
Local cNumPed  		:= ""
Local nY       		:= 0 
Local cMascara 		:= GetMv("MV_MASCGRD")
Local nTamRef  		:= Val(Substr(cMascara,1,2))
Local nReg 			:= 0
Local cExpr			:=""
Local cExprGrade	:=""
Local cFilSC6       := "" 

oReport:Section(2):Cell("CCLIENTE"	):SetBlock({|| Substr(cCliente,1,6)	})
oReport:Section(2):Cell("CLOJA"		):SetBlock({|| cLoja	})
oReport:Section(2):Cell("CNOME"		):SetBlock({|| cNome	})
oReport:Section(2):Cell("CEMISSAO"	):SetBlock({|| dEmissao	})
oReport:Section(2):Cell("CTIPO"		):SetBlock({|| cTipo	})

oReport:Section(4):Cell("CCOD"		):SetBlock({|| cCod			})
oReport:Section(4):Cell("CDESC"		):SetBlock({|| cDesc		})
oReport:Section(4):Cell("NQUANT"	):SetBlock({|| nQuant		})
oReport:Section(4):Cell("NPRCVEN"	):SetBlock({|| nPrcVen		})
oReport:Section(4):Cell("NTOTAL"	):SetBlock({|| nTotal		})
oReport:Section(4):Cell("NIMPINC"	):SetBlock({|| nImpInc		})
oReport:Section(4):Cell("NIMPNOINC"	):SetBlock({|| nImpnoInc	})
oReport:Section(4):Cell("NTOTCIMP"	):SetBlock({|| nTotcImp		})
oReport:Section(4):Cell("PEDIDO"	):SetBlock({|| cPedido		})
oReport:Section(4):Cell("ITEM"		):SetBlock({|| cItemPV		})
oReport:Section(4):Cell("REMITO"	):SetBlock({|| cRemito		})
oReport:Section(4):Cell("ITEMREM"	):SetBlock({|| cItemrem		})

nAcN1		:= 0
nAcN2		:= 0
nAcImpInc	:= 0
nAcImpnoInc	:= 0
cPedido		:= ""
cItemPV		:= ""
cRemito		:= ""
cItemrem	:= ""


cExpr := IIf(!Empty(mv_par05),mv_par05,"")
cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par10)," .AND. "+mv_par10,""),IIf(!Empty(mv_par10),mv_par10,""))
cExprGrade := cExpr
cExpr += IIf(!Empty(cExpr),IIf(!Empty(mv_par11)," .AND. "+mv_par11,""),IIf(!Empty(mv_par11),mv_par11,""))

If len(oReport:Section(2):GetAdvplExp("SC6")) > 0
   cFilSC6 := oReport:Section(2):GetAdvplExp("SC6")
EndIf

While !Eof() .and. C6_NUM+C6_SERIE+C6_CLIENTE+C6_LOJA == cNota+cSerieNF+cCliente

	If !Empty(cExpr)
		If !(&(cExpr)) .Or. C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07 .Or. ;
		    TRIM(C6_ESPECIE) <> TRIM(SC5->C5_ESPECIE)				
			dbSkip()
			Loop
		Endif
	Else
		If C6_SERIE < mv_par06 .Or. C6_SERIE > mv_par07 .Or. ;
		    TRIM(C6_ESPECIE) <> TRIM(SC5->C5_ESPECIE)				
			dbSkip()
			Loop
		Endif
	Endif

	// Verifica filtro do usuario
	If !Empty(cFilSC6) .And. !(&cFilSC6)
   	   dbSkip()
  	   Loop
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:=ValidMasc(SC6->C6_COD,MV_PAR08)
	If !lRet
		dbSkip()
		Loop
	Endif

	If nCt == 1
		oReport:Section(2):Init()
		oReport:Section(2):PrintLine()
		oReport:Section(2):Finish()
		oReport:Section(4):Init()
		nCt++
		dbSelectArea(cAliasSC6)
	EndIf

	cCod := IIF((cAliasSC6)->C6_GRADE == "S".And. MV_PAR09 == 1,Substr((cAliasSC6)->C6_COD,1,nTamRef),(cAliasSC6)->C6_COD)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza Descricao conforme mv_par12         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par12 == 1
		dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
        cDesc := B1_DESC
	Else
		dbSelectArea("SA7");dbSetOrder(2)
		If dbSeek(xFilial()+(cAliasSC6)->C6_COD+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)
            cDesc := A7_DESCCLI
		Else
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
            cDesc := B1_DESC
		Endif
	Endif

	dbSelectArea(cAliasSC6)
	cCf         := C6_CF
	cTes        := C6_TES
	cCod        := C6_COD
	cLocal      := C6_LOCAL
	cItemPv     := C6_ITEM
	cPedido     := C6_NUM
	cRemito     := C6_REMITO
	cItemRem    := C6_ITEMREM
	nTotQuant   := 0
	nTotal      := 0
	nTotImpInc  := 0
	nTotImpNoInc:= 0
	nPrcVen     := xmoeda(C6_PRCVEN,(cAliasSC5)->C5_MOEDA,mv_par13,,nDecs+1,(cAliasSC5)->C5_TXMOEDA)

	nReg := 0
	If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR09 == 1
		cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
		While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
				.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == (cAliasSC6)->C6_NUM
			nTotQuant+= (cAliasSC6)->C6_QTDVEN
			nTotal   += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA),0)

			If (cAliasSC5)->C5_TIPO == "I"
				nCompIcm+=xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			EndIf

			nImpInc  := 0
			nImpNoInc:= 0

			aImpostos:=TesImpInf((cAliasSC6)->C6_TES)

			For nY:=1 to Len(aImpostos)
				cCampImp:=cAliasSC6+"->"+(aImpostos[nY][2])
				If ( aImpostos[nY][3]=="1" )
					nImpInc     += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
				Else
					nImpNoInc   += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
				EndIf
			Next

			nTotImpInc     += nImpInc
			nTotImpNoInc   += nImpNoInc

			nReg     := Recno()
			dbSkip()
			
			If !Empty(cExprGrade)
				If !(&(cExprGrade))
					dbSkip()
					Loop
				Endif
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida o produto conforme a mascara       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR08)
			If !lRet
				dbSkip()
				Loop
			Endif
		End

		If nReg > 0
			dbGoto(nReg)
			nReg:=0
		Endif

		nTotcImp := (nTotal+nTotImpInc)
		nQuant  := nTotQuant
		oReport:Section(4):PrintLine()

		nAcN1       += nTotQuant
		nAcN2       += nTotal
		nAcImpInc   += nTotImpInc
		nAcImpNoInc += nTotImpNoInc

	Else
	
		nImpInc  := 0
		nImpNoInc:= 0

		aImpostos:=TesImpInf((cAliasSC6)->C6_TES)

		For nY:=1 to Len(aImpostos)
			cCampImp:=cAliasSC6+"->"+(aImpostos[nY][2])
			If ( aImpostos[nY][3]=="1" )
				nImpInc     += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			Else
				nImpNoInc   += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			EndIf
		Next

		cCod     := (cAliasSC6)->C6_COD
		nQuant   := (cAliasSC6)->C6_QTDVEN
        nPrcVen  :=  xMoeda(C6_PRCVEN  ,(cAliasSC5)->C5_MOEDA,MV_PAR13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA) 
		nTotal   :=  xMoeda(C6_VALOR	,(cAliasSC5)->C5_MOEDA,MV_PAR13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA) 
	    nTotcImp := nImpInc+xMoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
		oReport:Section(4):PrintLine()		
		
		nAcImpInc   += nImpInc
		nAcImpNoInc += nImpNoInc
		nAcN1  		+= (cAliasSC6)->C6_QTDVEN
		nAcN2  		+= xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par13,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)

	Endif 
	
	dbSelectArea(cAliasSC6)	
	If nReg==0
		dbSkip()
	Endif
	
End // Nota

If !(nQuant+nTotal+nImpInc+nImpNoInc+nTotcImp > 0)
	oReport:Section(4):AFunction := {}
	TRFunction():New(oReport:Section(4):Cell("NQUANT")		,/* cID */,"SUM",/*oBreak*/,STR0037,PesqPict("SC6","C6_QTDVEN"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NTOTAL")		,/* cID */,"SUM",/*oBreak*/,STR0039,PesqPict("SC6","C6_VALOR"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NIMPINC")	,/* cID */,"SUM",/*oBreak*/,STR0045,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NIMPNOINC")	,/* cID */,"SUM",/*oBreak*/,STR0046,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	TRFunction():New(oReport:Section(4):Cell("NTOTCIMP")	,/* cID */,"SUM",/*oBreak*/,STR0047,PesqPict("SC6","C6_COMIS5"	),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
	oReport:SetTotalInLine(.F.)
Else
	oReport:Section(4):SetTotalText(STR0048 + " " +  cNota + "/" + cSerie)
	oReport:Section(4):Finish()
EndIf	


Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³                                                              ³
//³                                                              ³
//³                   R E L E A S E    3                         ³
//³                                                              ³
//³                                                              ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR550  ³ Autor ³ Claudinei M. Benzi    ³ Data ³ 04.05.92  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Notas Fiscais                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MATR550(void)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcello     ³23/08/00³oooooo³Impressao da relacao em outras moedas    ³±±
±±³              ³        ³      ³funcao c550impint                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function dw_pedR3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbTxt
LOCAL CbCont,wnrel
LOCAL nOrdem,cFiltro := ""
LOCAL tamanho:= "G"
LOCAL limite := 220
LOCAL titulo := OemToAnsi(STR0001)	//"Relacao de Notas Fiscais"
LOCAL cDesc1 := OemToAnsi(STR0002)	//"Este programa ira emitir a relacao de notas fiscais."
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
LOCAL cString:= "SC5"

PRIVATE aReturn := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="MATR550"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :="MTR550W"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont 	:= 0
li 		:= 80
m_pag 	:= 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("MTR550W",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // De Nota                              ³
//³ mv_par02             // Ate a Nota                           ³
//³ mv_par03             // De Data                              ³
//³ mv_par04             // Ate a Data                           ³
//³ mv_par05             // De Produto                           ³
//³ mv_par06             // Ate o Produto                        ³
//³ mv_par07             // Da Serie                             ³
//³ mv_par08             // Da Serie                             ³
//³ mv_par09             // Mascara para codigo do produto       ³
//³ mv_par10             // Aglutina itens grade                 ³
//³ mv_par11             // De  Grupo                            ³
//³ mv_par12             // Ate Grupo                            ³
//³ mv_par13             // De  Tipo                             ³
//³ mv_par14             // Ate Tipo                             ³
//³ mv_par15             // Utiliza Descricao -Produto ProdxCli  ³
//³ mv_par16             // Qual Moeda                           ³
//³ mv_par17             // Outras moedas                        ³
//³ mv_par18             // Lista Dev. Compras ?                 ³
//³ mv_par19             // De Cliente                           ³
//³ mv_par20             // Ate Cliente                          ³
//³ mv_par21             // Tipo de Relatorio 1 Analitico 2      ³
//³ 						Sintetico                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="MATR550"

// Foi retirado o filtro somente para Localizacoes
// Sergio Fuzinaka - 19.10.01
If cPaisLoc <> "BRA"
	wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)
Else
	wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
Endif

If nLastKey==27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
	dbClearFilter()
	Return
Endif

If ( cPaisLoc#"BRA" )
	RptStatus({|lEnd| C550ImpInt(@lEnd,wnRel,cString)},Titulo)
Else
	If mv_par21==1
		RptStatus({|lEnd| C550Imp(@lEnd,wnRel,cString)},Titulo)
	Else
   		RptStatus({|lEnd| C550ImpSin(@lEnd,wnRel,cString)},Titulo)
    Endif		 		
Endif
                 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C550IMP  ³ Autor ³ Rosane Luciane Chene  ³ Data ³ 09.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C550Imp(lEnd,WnRel,cString)

LOCAL nCt := 0
LOCAL nAcD1  := 0, nAcD2 := 0, nAcD3 := 0, nAcD4 := 0, nAcD5 := 0, nAcD6:= 0, nAcD7 := 0
LOCAL nAcN1  := 0, nAcN2 := 0, nAcN3 := 0, nAcN4 := 0, nAcN5 := 0
LOCAL nAcN6  := 0, nAcG1 := 0, nAcG2 := 0, nAcG3 := 0, nAcG4 := 0
LOCAL nAcG5  := 0, nAcG6 := 0, nAcG7 := 0, nVlrISS := 0,nCompIcm := 0
LOCAL lContinua	:= .T., dEmisAnt
#IFDEF TOP
	LOCAL cQuery := ""
#ELSE
	LOCAL cCondicao
#ENDIF
LOCAL nReg     	:=0
LOCAL nTotQuant	:=0
LOCAL nTotal   	:=0
LOCAL nTotIcm  	:=0
LOCAL nTotIPI  	:=0
LOCAL nTotRet   :=0
LOCAL cCf      	:=""
LOCAL cTes    	:=""
LOCAL cLocal   	:=""
LOCAL cItemPv  	:=""
LOCAL cNumPed  	:=""
LOCAL nPrcVen  	:=0
LOCAL cMascara 	:=GetMv("MV_MASCGRD")
LOCAL nTamRef  	:=Val(Substr(cMascara,1,2))
LOCAL tamanho	:= "G"
LOCAL nICMDesp 	:= 0 , nIPIDesp:= 0
LOCAL cabec1,cabec2
Local dEmiDia := dDataBase
Local cNota   := ""
Local cSerie  := ""
Local nICMSRet:= 0
Local nFrete  := 0
Local nFretAut:= 0
Local nIcmAuto:= 0
Local nSeguro := 0
Local nDespesa:= 0
Local nValIPI := 0
Local nValICM := 0
Local nValISS := 0
Local cTipoNF := 0 
Local lFretAut:= GetNewPar("MV_FRETAUT",.T.)
Local lQuery  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := Space(10)
cbcont   := 00
li       := 80
m_pag    := 01
imprime  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Cabecalho de acordo com o tipo de emissao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := STR0005 + " - " + GetMv("MV_MOEDA" + STR(mv_par16,1)) //"RELACAO DAS NOTAS FISCAIS  "
Cabec1 := STR0006	//"PRODUTO          DESCRICAO                       QUANTIDADE        VALOR UNITARIO VALOR MERCADORIA ALMOX CFO TES PEDIDO/IT        VALOR IPI         VALOR ICM        VALOR ISS          DESP. ACESSORIAS               TOTAL"
// 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
Cabec2 := " "
#IFDEF TOP    
    If TcSrvType()<>"AS/400"
    	lQuery := .T.
		cAliasSC5 := GetNextAlias()
		cAliasSC6 := cAliasSC5
		//campos do SC5
		cQuery:="SELECT C5_NUM,C5_SERIE,C5_EMISSAO,C5_TIPO,C5_ICMSRET"
		cQuery+=",C5_FRETE,C5_FRETAUT,C5_ICMAUTO,C5_SEGURO,C5_DESPESA,C5_VALBRUT "
		cQuery+=",C5_VALIPI,C5_VALICM,C5_VALISS,SC5.R_E_C_N_O_ SC5RECNO "
		//campos do SC6
		cQuery+=",C6_NUM,C6_SERIE,C6_COD,C6_GRUPO,C6_TP,C6_TIPO,C6_CLIENTE,C6_LOJA,C6_GRADE,C6_CF,C6_TES,C6_LOCAL,C6_ITEM,C6_NUM"
		cQuery+=",C6_PRCVEN,C6_ICMSRET,C6_QTDVEN,C6_VALOR,C6_EMISSAO,C6_COMIS5,C6_CODISS,C6_COMIS5,C6_COMIS5 "
		cQuery+="FROM "+RetSqlName("SC5")+" SC5, "+RetSqlName("SC6")+" SC6 WHERE "
		cQuery+="C5_FILIAL='"+xFilial("SC5")+"'"
		cQuery+=" AND C5_NUM>='"+mv_par01+"' AND C5_NUM<='"+mv_par02+"'"
		cQuery+=" AND C5_EMISSAO>='"+DTOS(mv_par03)+"' AND C5_EMISSAO<='"+DTOS(mv_par04)+"'"
		cQuery+=" AND C5_SERIE>='"+mv_par07+"' AND C5_SERIE<='"+mv_par08+"'"
		cQuery+=" AND C5_CLIENTE>='"+mv_par19+"' AND C5_CLIENTE<='"+mv_par20+"'"
		cQuery+=" AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"
		If MV_PAR18==2
			cQuery+=" AND C5_TIPO<>'D'"
		Endif
		cQuery+=" AND SC5.D_E_L_E_T_<>'*' "
		cQuery+=" AND C6_FILIAL='"+xFilial("SC6")+"' AND C6_CLIENTE=C5_CLIENTE AND C6_LOJA=C5_LOJA"
		cQuery+=" AND C6_NUM=C5_NUM AND C6_SERIE=C5_SERIE"
		cQuery+=" AND C6_COD>='"+mv_par05+"' AND C6_COD<='"+mv_par06+"'"
		cQuery+=" AND C6_GRUPO>='"+mv_par11+"' AND C6_GRUPO<='"+mv_par12+"'"
		cQuery+=" AND C6_TP>='"+mv_par13+"' AND C6_TP<='"+mv_par14+"'"
		cQuery+=" AND SC6.D_E_L_E_T_=''"
		cQuery+=" ORDER BY C5_EMISSAO,C5_NUM,C5_SERIE,C6_COD,C6_ITEM"
		cQuery:=ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSC5,.F.,.T.)
		TCSetField(cAliasSC5,"C5_EMISSAO","D",8,0)
		TCSetField(cAliasSC6,"C6_EMISSAO","D",8,0)	
	Else
#ENDIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice de Trabalho                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasSC5:="SC5"
		cAliasSC6:="SC6"
		dbSelectArea("SC5")
		cIndex := CriaTrab("",.F.)
		cKey := 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'
		
		cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
		cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par07+'".And.C5_SERIE<= "'+mv_par08+'"'
		cCondicao += '.And.C5_CLIENTE>="'+mv_par19+'".And.C5_CLIENTE<="'+mv_par20+'"'
		cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		
		If mv_par18 == 2
			cCondicao += '.And.C5_TIPO<>"D"'
		EndIf
		IndRegua("SC5",cIndex,cKey,,cCondicao)
		nIndex := RetIndex("SC5")
		
		dbSelectArea("SC5")
		#IFNDEF TOP
			dbSetIndex(cIndex+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
#IFDEF TOP
	Endif    
#ENDIF

SetRegua(RecCount())		// Total de Elementos da regua

While !Eof() .and. lContinua

	IF lEnd
		@Prow()+1,001 PSAY STR0007		//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	Endif

	IncRegua()

	dEmisAnt := C5_EMISSAO
	
	If !lQuery
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(cFilial+SC5->C5_NUM+SC5->C5_SERIE)
	Endif

	nCt     := 1      
	nTotRet := 0
	cNota	:= (cAliasSC5)->C5_NUM
	cSerie	:= (cAliasSC5)->C5_SERIE
	nICMSRet:= (cAliasSC5)->C5_ICMSRET
	nFrete	:= (cAliasSC5)->C5_FRETE
	nFretAut:= (cAliasSC5)->C5_FRETAUT
	nIcmAuto:= (cAliasSC5)->C5_ICMAUTO
	nSeguro	:= (cAliasSC5)->C5_SEGURO
	nDespesa:= (cAliasSC5)->C5_DESPESA
	nValIPI	:= (cAliasSC5)->C5_VALIPI
	nValICM	:= (cAliasSC5)->C5_VALICM
	nValISS	:= (cAliasSC5)->C5_VALISS
	cTipoNF	:= (cAliasSC5)->C5_TIPO

	While !Eof() .and. C6_NUM+C6_SERIE == cNota+cSerie

		If !lQuery
			If C6_COD < mv_par05 .Or. C6_COD > mv_par06 .Or. C6_GRUPO < mv_par11 .Or. ;
					C6_GRUPO > mv_par12 .Or. C6_TP < mv_par13 .Or. C6_TP > mv_par14 .Or. ;
					C6_SERIE < mv_par07 .Or. C6_SERIE > mv_par08
				dbSkip()
				Loop
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida o produto conforme a mascara         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet:=ValidMasc(SC6->C6_COD,MV_PAR09)

		If !lRet
			dbSkip()
			Loop
		Endif
		
		If !Empty(aReturn[7])
			If lQuery
				SC5->(MsGoto((cAliasSC5)->SC5RECNO))
			Endif
			If !SC5->(&(aReturn[7]))
				dbSkip()
				Loop			
		    EndIf
		EndIf

		If li > 52
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		EndIf

		If nCt == 1
			If (cAliasSC6)->C6_TIPO $ "BD"
				dbSelectArea("SA2")
				dbSetOrder(1)
				dbSeek(xFilial()+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)
                @Li ,   0 PSAY STR0008+A2_COD+" "+A2_LOJA+" - "+A2_NOME+" "+STR0009+DTOC((cAliasSC5)->C5_EMISSAO)+STR0010+(cAliasSC6)->C6_TIPO     //"FORNECEDOR : "###"EMISSAO : "###" TIPO DA NOTA : "
			Else
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek(xFilial()+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)
                @Li ,   0 PSAY STR0011+A1_COD+" "+A1_LOJA+" - "+A1_NOME+" "+STR0009+DTOC((cAliasSC5)->C5_EMISSAO)+STR0010+(cAliasSC6)->C6_TIPO     //"CLIENTE    : "###"EMISSAO : "###" TIPO DA NOTA : "
			EndIf
			nCt++
			Li++
			dbSelectArea((cAliasSC6))
		EndIf

		@Li , 0 PSAY IIF(C6_GRADE == "S".And. MV_PAR10 == 1,Substr(C6_COD,1,nTamRef),C6_COD)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza Descricao conforme mv_par15         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par15 == 1
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
            @li , 16 PSAY Substr(B1_DESC,1,29)
		Else
			dbSelectArea("SA7");dbSetOrder(2)
			If dbSeek(xFilial()+(cAliasSC6)->C6_COD+SC6->C6_CLIENTE+(cAliasSC6)->C6_LOJA)
                @li , 16 PSAY Substr(A7_DESCCLI,1,29)
			Else
				dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
                @li , 16 PSAY Substr(B1_DESC,1,29)
			Endif
		Endif

		dbSelectArea(cAliasSC6)
		cCf      :=C6_CF
		cTes     :=C6_TES
		cLocal   :=C6_LOCAL
		cItemPv  :=C6_ITEM
		cNumPed  :=C6_NUM
		nTotQuant:=0
		nTotal   :=0
		nTotICM  :=0
		nTotIPI  :=0
		nPrcVen  :=C6_PRCVEN

		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+(cAliasSC6)->C6_TES)
		
		If SF4->F4_INCSOL == "S"
			nTotRet += (cAliasSC6)->C6_ICMSRET
		Endif	

		dbSelectArea(cAliasSC6)

		nReg := 0
		If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR10 == 1
			cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
			While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
					.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == C6_NUM
				nTotQuant+= C6_QTDVEN
				nTotal   += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),C6_VALOR,0)
				If (cAliasSC5)->C5_TIPO == "I"
					nCompIcm+=xMoeda(C6_VALOR,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
				EndIf

				nTotIPI  += C6_COMIS5

				If Empty(C6_CODISS) .And. SC6->C6_COMIS5 == 0 // ISS
					nTotIcm  += C6_COMIS5
				EndIf
				nReg     := Recno()
				dbSkip()
				If !lQuery
					If SC6->C6_COD < mv_par05 .Or. SC6->C6_COD > mv_par06 .Or.;
							SC6->C6_GRUPO	< mv_par11 .Or. SC6->C6_GRUPO > mv_par12
						dbSkip()
						Loop
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o produto conforme a mascara       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR09)
				If !lRet
					dbSkip()
					Loop
				Endif
			End
			If !lQuery
				If nReg > 0
					dbGoto(nReg)
					nReg:=0
				Endif
			Endif

            @Li , 46 PSAY nTotQuant      PICTURE PESQPICTQT("C6_QTDVEN",16)
            @Li , 63 PSAY xMoeda(nPrcVen    ,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO) PICTURE PESQPICT("SC6","C6_PRCVEN",16)
            @Li , 80 PSAY xMoeda(nTotal     ,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO) PICTURE TM((C6_VALOR),16)
            @Li ,100 PSAY cLocal
            @Li ,103 PSAY cCF
			@Li ,109 PSAY cTes
			@Li ,113 PSAY cNumPed
			@Li ,120 PSAY cItemPV
			@Li ,123 PSAY xMoeda(nTotIPI	,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO) PICTURE TM(C6_COMIS5,16)
			@Li ,141 PSAY xMoeda(nTotICM	,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO) PICTURE TM(C6_COMIS5,16)
			nAcN1 += nTotQuant

			If SF4->F4_AGREG <> "N"   
			   nAcN2 += xMoeda(nTotal	,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
				If SF4->F4_AGREG == "D"
					nAcN2 -= xMoeda(nTotICM,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
				EndIf
            EndIf

			nAcN4 += xMoeda(nTotICM,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
			nAcN5 += xMoeda(nTotIPI,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
		Else
            @Li , 46 PSAY C6_QTDVEN       PICTURE PESQPICTQT("C6_QTDVEN",16)
            @Li , 63 PSAY xMoeda(C6_PRCVEN  ,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)    PICTURE PESQPICT("SC6","C6_PRCVEN",16)
            @Li , 80 PSAY xMoeda(C6_VALOR   ,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)    PICTURE TM((C6_VALOR),16)
            @Li ,100 PSAY C6_LOCAL
            @Li ,103 PSAY C6_CF
			@Li ,109 PSAY C6_TES
			@Li ,113 PSAY C6_NUM
			@Li ,120 PSAY C6_ITEM
			@Li ,123 PSAY xMoeda(C6_COMIS5,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)	PICTURE TM(C6_COMIS5,16)
			
			If Empty(C6_CODISS) .And. SC6->C6_COMIS5 == 0 // ISS
				@Li ,141 PSAY xMoeda(C6_COMIS5,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)	PICTURE TM(C6_COMIS5,16)
			Endif
			nAcN1 += C6_QTDVEN

			If SF4->F4_AGREG <> "N"   
   			   nAcN2 += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),xMoeda(C6_VALOR,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO),0)
			   If SF4->F4_AGREG == "D"
				   nAcN2 -= xMoeda(C6_COMIS5,1,MV_PAR16,SC6->C6_EMISSAO)
			   EndIf
			Endif

			If (cAliasSC5)->C5_TIPO == "I"
				nCompIcm+=xMoeda(C6_VALOR,1,MV_PAR16,SC6->C6_EMISSAO)
			EndIf
			If Empty(C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
				nAcN4 += xMoeda(C6_COMIS5,1,MV_PAR16,SC6->C6_EMISSAO)
			EndIf

			nAcN5 += xMoeda(C6_COMIS5,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
			

		Endif
		Li++
		dEmiDia := (cAliasSC6)->C6_EMISSAO
		If nReg==0
			dbSkip()
		Endif
	End // Nota

	If (nAcN2+nAcN4+nAcN5) # 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nota tem ICMS Solidario, imprime.			             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nICMSRet > 0
			@Li , 0   PSAY STR0012	//"ICMS SOLIDARIO ------------> "
			@Li , 204 PSAY nICMSRet Picture PesqPict("SC5","C5_ICMSRET",16)
			Li++
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nota tem ICMS Ref.Frete Autonomo, imprime.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nICMAuto > 0
			@Li , 0   PSAY STR0029	//"ICMS REF.FRETE AUTONOMO ---> "
			@Li , 204 PSAY nICMAuto Picture PesqPict("SC5","C5_ICMAUTO",16)
			Li++
		EndIf

		nAcN3 := xMoeda(nFrete+nSeguro+nDespesa,1,MV_PAR16,dEmiDia)
		If nAcN3 != 0 .Or. nFretAut != 0
			nIPIDesp := xMoeda(nValIPI,1,MV_PAR16,dEmiDia) - nAcN5
			nICMDesp := xMoeda(nValICM,1,MV_PAR16,dEmiDia) - nAcN4
			nAcN5 := xMoeda(nValIPI,1,MV_PAR16,dEmiDia)
			nAcN4 := xMoeda(nValICM,1,MV_PAR16,dEmiDia)
			@Li ,  0 PSAY STR0013	//"DESPESAS ACESSORIAS -------> "
			@Li ,123 PSAY nIPIDesp      PICTURE TM(C6_COMIS5	,16)
			@Li ,141 PSAY nICMDesp      PICTURE TM(C6_COMIS5	,16)
			@Li ,184 PSAY nAcN3+nFretAut PICTURE TM(nAcN3		,16)
			Li++
		EndIf
		nAcN6 := nAcN2 + nAcN3 + nAcN5 + xMoeda(nTotRet,1,MV_PAR16,dEmiDia) +If(lFretAut,nIcmAuto,0)
		nVlrISS:= xMoeda(nValISS,1,MV_PAR16,dEmiDia)
		@Li ,   0 PSAY STR0014+cNota+" / "+cSerie+" ---->"		//"TOTAL DA NOTA - "
        @Li ,  46 PSAY nAcN1    PICTURE PESQPICTQT("C6_QTDVEN",16)
        @Li ,  80 PSAY nAcN2    PICTURE TM(nAcN2    ,16)
		@Li , 123 PSAY nAcN5    PICTURE TM(nAcN5	,16)
		@Li , 141 PSAY nAcN4    PICTURE TM(nAcN4	,16)
		@Li , 158 PSAY nVlrISS  PICTURE TM(nVlrISS	,16)
		@Li , 184 PSAY nAcN3+nFretAut PICTURE TM(nAcN3	,16)
		@Li , 204 PSAY nAcN6    PICTURE TM(nAcN6	,16)
		Li++
		@Li ,  0 PSAY __PrtThinLine()
		Li++
		nAcG1 += nAcN1
		nAcG2 += nAcN2
		nAcG3 += nAcN3+nFretAut
		nAcG4 += nAcN4
		nAcG5 += nAcN5
		nAcG6 += nAcN6
		nAcG7 += nVlrISS
	EndIf

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3+nFretAut
	nAcD4 += nAcN4
	nAcD5 += nAcN5
	nAcD6 += nAcN6
	nAcD7 += nVlrISS

	nAcn1 := 0
	nAcn2 := 0
	nAcn3 := 0
	nAcn4 := 0
	nAcn5 := 0
	nAcn6 := 0
    nVlrISS := 0
	nCompIcm := 0

	dbSelectArea(cAliasSC5)
	If !lQuery
		dbSkip()
	Endif

	If nAcd1+nAcD4+nAcD5 > 0 .And. ( dEmisAnt != C5_EMISSAO .Or. Eof() )
		Li++
		@Li ,  0 PSAY STR0015+dtoc(dEmisAnt)		//"TOTAL DO DIA  ----> "
        @Li , 46 PSAY nAcD1 PICTURE PESQPICTQT("C6_QTDVEN",16)
        @Li , 80 PSAY nAcD2 PICTURE TM(nAcD2,16)
		@Li ,123 PSAY nAcD5 PICTURE TM(nAcD5,16)
     	@Li ,141 PSAY nAcD4 PICTURE TM(nAcD4,16)
		@Li ,158 PSAY nAcD7 PICTURE TM(nAcD7,16)
		@Li ,184 PSAY nAcD3 PICTURE TM(nAcD3,16)
		@Li ,204 PSAY nAcD6 PICTURE TM(nAcD6,16)
		Li+=2
		nAcD1 := 0
		nAcD2 := 0
		nAcD3 := 0
		nAcD4 := 0
		nAcD5 := 0
		nAcD6 := 0
		nAcD7 := 0
	Endif

End // Documento, Serie
If nACG1 <> 0 .Or. nACG2 <> 0 .Or. nACG5 <> 0 .Or. nACG4 <> 0 .Or. nACG7 <> 0 .Or. nACG3 <> 0 .Or. nACG6 <> 0 
	IF li >= 52
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	EndIf
	
	@Li ,  0 PSAY STR0016	//"TOTAL GERAL            ---->"
	@Li , 46 PSAY nAcG1 PICTURE PESQPICTQT("C6_QTDVEN",16)
	@Li , 80 PSAY nAcG2 PICTURE TM(nAcG2,16)
	@Li ,123 PSAY nAcG5	PICTURE TM(nAcG5,16)
	@Li ,141 PSAY nAcG4	PICTURE TM(nAcG4,16)
	@Li ,158 PSAY nAcG7	PICTURE TM(nAcG7,16)
	@Li ,184 PSAY nAcG3	PICTURE TM(nAcG3,16)
	@Li ,204 PSAY nAcG6	PICTURE TM(nAcG6,16)
	Li++
	roda(cbcont,cbtxt,tamanho)
EndIf	
If lQuery
	DbSelectArea(cAliasSC5)
	DbCloseArea()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve condicao original ao SC5 e apaga arquivo de trabalho.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("SC5")
	dbSelectArea("SC5")
	dbClearFilter()
	dbSetOrder(1)

	cIndex += OrdBagExt()
	If File(cIndex)
		Ferase(cIndex)
	Endif
Endif

dbSelectArea("SC6")
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³C550IMPSIM³ Autor ³ Rosane Luciane Chene  ³ Data ³ 09.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C550ImpSin(lEnd,WnRel,cString)

LOCAL nCt := 0
LOCAL dDatAnt:= CTOD('  /  /  ')
LOCAL nAcD1  := 0, nAcD2 := 0, nAcD3 := 0, nAcD4 := 0, nAcD5 := 0, nAcD6:= 0, nAcD7 := 0
LOCAL nAcN1  := 0, nAcN2 := 0, nAcN3 := 0, nAcN4 := 0, nAcN5 := 0
LOCAL nAcN6  := 0, nAcG1 := 0, nAcG2 := 0, nAcG3 := 0, nAcG4 := 0
LOCAL nAcG5  := 0, nAcG6 := 0, nAcG7 := 0, nVlrISS := 0,nCompIcm := 0
LOCAL lContinua	:= .T., dEmisAnt
LOCAL cCondicao
LOCAL nReg     	:=0
LOCAL nTotQuant	:=0
LOCAL nTotal   	:=0
LOCAL nTotIcm  	:=0
LOCAL nTotIPI  	:=0
LOCAL nTotRet   :=0
LOCAL cCf      	:=""
LOCAL cTes    	:=""
LOCAL cLocal   	:=""
LOCAL cItemPv  	:=""
LOCAL cNumPed  	:=""
LOCAL nPrcVen  	:=0
LOCAL cMascara 	:=GetMv("MV_MASCGRD")
LOCAL nTamRef  	:=Val(Substr(cMascara,1,2))
LOCAL nTamLin  	:=Val(Substr(cMascara,4,2))
LOCAL nTamCol  	:=Val(Substr(cMascara,7,2))
LOCAL tamanho	:= "G"
LOCAL limite 	:= 220
LOCAL nICMDesp 	:= 0 , nIPIDesp:= 0
LOCAL cabec1,cabec2,cabec3
Local dEmiDia := dDataBase
Local cNota   := ""
Local cSerie  := ""
Local nICMSRet:= 0
Local nFrete  := 0
Local nFretAut:= 0
Local nIcmAuto:= 0
Local nSeguro := 0
Local nDespesa:= 0
Local nValIPI := 0
Local nValICM := 0
Local nValISS := 0
Local cTipoNF := 0 
Local lFretAut:= GetNewPar("MV_FRETAUT",.T.)
Local lQuery  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := Space(10)
cbcont   := 00
li       := 80
m_pag    := 01
imprime  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Cabecalho de acordo com o tipo de emissao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


titulo := STR0005 + " - " + GetMv("MV_MOEDA" + STR(mv_par16,1)) //"RELACAO DAS NOTAS FISCAIS  "  
Cabec1 := STR0028	//"DETALHES DAS NOTAS                             QUANTIDADE        VALOR UNITARIO VALOR MERCADORIA ARMAZ CFO   TES PEDIDO/IT        VALOR IPI         VALOR ICM        VALOR ISS          DESP. ACESSORIAS               TOTAL"	
// 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
Cabec2 := " "
#IFDEF TOP       
    If TcSrvType()<>"AS/400"  
		lQuery := .T.
		cAliasSC5 := GetNextAlias()
		cAliasSC6 := cAliasSC5
		//campos do SC5
		cQuery:="SELECT C5_NUM,C5_SERIE,C5_EMISSAO,C5_TIPO,C5_ICMSRET"
		cQuery+=",C5_FRETE,C5_FRETAUT,C5_ICMAUTO,C5_SEGURO,C5_DESPESA,C5_VALBRUT"
		cQuery+=",C5_VALIPI,C5_VALICM,C5_VALISS,SC5.R_E_C_N_O_ SC5RECNO "
		//campos do SC6
		cQuery+=",C6_NUM,C6_SERIE,C6_COD,C6_GRUPO,C6_TP,C6_TIPO,C6_CLIENTE,C6_LOJA,C6_GRADE,C6_CF,C6_TES,C6_LOCAL,C6_ITEM,C6_NUM"
		cQuery+=",C6_PRCVEN,C6_ICMSRET,C6_QTDVEN,C6_VALOR,C6_EMISSAO,C6_COMIS5,C6_CODISS,C6_COMIS5,C6_COMIS5 "
		cQuery+="FROM "+RetSqlName("SC5")+" SC5, "+RetSqlName("SC6")+" SC6 WHERE "
		cQuery+="C5_FILIAL='"+xFilial("SC5")+"'"
		cQuery+=" AND C5_NUM>='"+mv_par01+"' AND C5_NUM<='"+mv_par02+"'"
		cQuery+=" AND C5_EMISSAO>='"+DTOS(mv_par03)+"' AND C5_EMISSAO<='"+DTOS(mv_par04)+"'"
		cQuery+=" AND C5_SERIE>='"+mv_par07+"' AND C5_SERIE<='"+mv_par08+"'"
		cQuery+=" AND C5_CLIENTE>='"+mv_par19+"' AND C5_CLIENTE<='"+mv_par20+"'"
		cQuery+=" AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"
		If MV_PAR18==2
			cQuery+=" AND C5_TIPO<>'D'"
		Endif
		cQuery+=" AND SC5.D_E_L_E_T_<>'*' "
		cQuery+=" AND C6_FILIAL='"+xFilial("SC6")+"' AND C6_CLIENTE=C5_CLIENTE AND C6_LOJA=C5_LOJA"
		cQuery+=" AND C6_NUM=C5_NUM AND C6_SERIE=C5_SERIE"
		cQuery+=" AND C6_COD>='"+mv_par05+"' AND C6_COD<='"+mv_par06+"'"
		cQuery+=" AND C6_GRUPO>='"+mv_par11+"' AND C6_GRUPO<='"+mv_par12+"'"
		cQuery+=" AND C6_TP>='"+mv_par13+"' AND C6_TP<='"+mv_par14+"'"
		cQuery+=" AND SC6.D_E_L_E_T_=''"
		cQuery+=" ORDER BY C5_EMISSAO,C5_NUM,C5_SERIE,C6_COD,C6_ITEM"
		cQuery:=ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSC5,.F.,.T.)
		TCSetField(cAliasSC5,"C5_EMISSAO","D",8,0)
		TCSetField(cAliasSC6,"C6_EMISSAO","D",8,0)
	Else
#ENDIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice de Trabalho                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasSC5:="SC5"
		cAliasSC6:="SC6"
		dbSelectArea("SC5")
		cIndex := CriaTrab("",.F.)
		cKey := 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'
	
		cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
		cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par07+'".And.C5_SERIE<= "'+mv_par08+'"'
		cCondicao += '.And.C5_CLIENTE>="'+mv_par19+'".And.C5_CLIENTE<="'+mv_par20+'"'
		cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		
		If mv_par18 == 2
			cCondicao += '.And.C5_TIPO<>"D"'
		EndIf
		IndRegua("SC5",cIndex,cKey,,cCondicao)
		nIndex := RetIndex("SC5")
	
		dbSelectArea("SC5")
		#IFNDEF TOP
			dbSetIndex(cIndex+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
#IFDEF TOP
	Endif    
#ENDIF

SetRegua(RecCount())		// Total de Elementos da regua

While !Eof() .and. lContinua

	IF lEnd
		@Prow()+1,001 PSAY STR0007		//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	Endif

	IncRegua()

	dEmisAnt := C5_EMISSAO
	
	If !lQuery
		dbSelectArea("SC6")
		dbSetOrder(3)
		dbSeek(cFilial+SC5->C5_NUM+SC5->C5_SERIE)
	Endif

	nCt     := 1      
	nTotRet := 0
	cNota	:= (cAliasSC5)->C5_NUM
	cSerie	:= (cAliasSC5)->C5_SERIE
	nICMSRet:= (cAliasSC5)->C5_ICMSRET
	nFrete	:= (cAliasSC5)->C5_FRETE
	nFretAut:= (cAliasSC5)->C5_FRETAUT	
	nIcmAuto:= (cAliasSC5)->C5_ICMAUTO
	nSeguro	:= (cAliasSC5)->C5_SEGURO
	nDespesa:= (cAliasSC5)->C5_DESPESA
	nValIPI	:= (cAliasSC5)->C5_VALIPI
	nValICM	:= (cAliasSC5)->C5_VALICM
	nValISS	:= (cAliasSC5)->C5_VALISS
	cTipoNF	:= (cAliasSC5)->C5_TIPO
	
	While !Eof() .and. C6_NUM+C6_SERIE == cNota+cSerie

		If !lQuery
			If C6_COD < mv_par05 .Or. C6_COD > mv_par06 .Or. C6_GRUPO < mv_par11 .Or. ;
					C6_GRUPO > mv_par12 .Or. C6_TP < mv_par13 .Or. C6_TP > mv_par14 .Or. ;
					C6_SERIE < mv_par07 .Or. C6_SERIE > mv_par08
				dbSkip()
				Loop
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida o produto conforme a mascara         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet:=ValidMasc(SC6->C6_COD,MV_PAR09)

		If !lRet
			dbSkip()
			Loop
		Endif

		If !Empty(aReturn[7])
			If lQuery
				SC5->(MsGoto((cAliasSC5)->SC5RECNO))
			Endif
			If !SC5->(&(aReturn[7]))
				dbSkip()
				Loop			
		    EndIf
		EndIf
		
		If li > 52
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		EndIf

		If nCt == 1
			If (cAliasSC6)->C6_TIPO $ "BD"
				dbSelectArea("SA2")
				dbSetOrder(1)
				dbSeek(xFilial()+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)

			Else
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek(xFilial()+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)

			EndIf
			nCt++
			Li++
			dbSelectArea((cAliasSC6))
		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza Descricao conforme mv_par15         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par15 == 1
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)

		Else
			dbSelectArea("SA7");dbSetOrder(2)
			If dbSeek(xFilial()+(cAliasSC6)->C6_COD+SC6->C6_CLIENTE+(cAliasSC6)->C6_LOJA)

			Else
			 	dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)

			Endif
		Endif

		dbSelectArea(cAliasSC6)
		cCf      :=C6_CF
		cTes     :=C6_TES
		cLocal   :=C6_LOCAL
		cItemPv  :=C6_ITEM
		cNumPed  :=C6_NUM
		nTotQuant:=0
		nTotal   :=0
		nTotICM  :=0
		nTotIPI  :=0
		nPrcVen  :=C6_PRCVEN

		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+(cAliasSC6)->C6_TES)
		
		If SF4->F4_INCSOL == "S"
			nTotRet += (cAliasSC6)->C6_ICMSRET
		Endif	

		dbSelectArea(cAliasSC6)

		nReg := 0
		If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR10 == 1
			cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
			While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
					.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == C6_NUM
				nTotQuant+= C6_QTDVEN
				nTotal   += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),C6_VALOR,0)
				If (cAliasSC5)->C5_TIPO == "I"
					nCompIcm+=xMoeda(C6_VALOR,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
				EndIf

				nTotIPI  += C6_COMIS5

				If Empty(C6_CODISS) .And. SC6->C6_COMIS5 == 0 // ISS
					nTotIcm  += C6_COMIS5
				EndIf
				nReg     := Recno()
				dbSkip()
				If !lQuery
					If SC6->C6_COD < mv_par05 .Or. SC6->C6_COD > mv_par06 .Or.;
							SC6->C6_GRUPO	< mv_par11 .Or. SC6->C6_GRUPO > mv_par12
						dbSkip()
						Loop
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o produto conforme a mascara       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR09)
				If !lRet
					dbSkip()
					Loop
				Endif
			End
			
			If !lQuery
				If nReg > 0
					dbGoto(nReg)
					nReg:=0
				Endif
			Endif

    		nAcN1 += nTotQuant

			If SF4->F4_AGREG <> "N"   
			   nAcN2 += xMoeda(nTotal	,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
			   If SF4->F4_AGREG == "D"
				   nAcN2 -= xMoeda(nTotICM,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
			   EndIf
            EndIf

			nAcN4 += xMoeda(nTotICM,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
			nAcN5 += xMoeda(nTotIPI,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)
		Else
    		
			If Empty(C6_CODISS) .And. SC6->C6_COMIS5 == 0 // ISS
	
			Endif
			nAcN1 += C6_QTDVEN

			If SF4->F4_AGREG <> "N"   
   			   nAcN2 += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),xMoeda(C6_VALOR,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO),0)
				If SF4->F4_AGREG = "D"
					nAcN2 -= xMoeda(C6_COMIS5,1,MV_PAR16,SC6->C6_EMISSAO)
				EndIf
			Endif

			If (cAliasSC5)->C5_TIPO == "I"
				nCompIcm+=xMoeda(C6_VALOR,1,MV_PAR16,SC6->C6_EMISSAO)
			EndIf
			If Empty(C6_CODISS) .And. (cAliasSC6)->C6_COMIS5 == 0 // ISS
				nAcN4 += xMoeda(C6_COMIS5,1,MV_PAR16,SC6->C6_EMISSAO)
			EndIf

			nAcN5 += xMoeda(C6_COMIS5,1,MV_PAR16,(cAliasSC6)->C6_EMISSAO)

		Endif
		dEmiDia := (cAliasSC6)->C6_EMISSAO
		If nReg==0
			dbSkip()
		Endif
	End // Nota

	If (nAcN2+nAcN4+nAcN5) # 0
		nAcN3 := xMoeda(nFrete+nSeguro+nDespesa,1,MV_PAR16,dEmiDia)
		If nAcN3 != 0 .Or. nFretAut != 0
			nIPIDesp := xMoeda(nValIPI,1,MV_PAR16,dEmiDia) - nAcN5
			nICMDesp := xMoeda(nValICM,1,MV_PAR16,dEmiDia) - nAcN4
			nAcN5 := xMoeda(nValIPI,1,MV_PAR16,dEmiDia)
			nAcN4 := xMoeda(nValICM,1,MV_PAR16,dEmiDia)
		EndIf
		nAcN6 := nAcN2 + nAcN3 + nAcN5 + xMoeda(nTotRet,1,MV_PAR16,dEmiDia) +If(lFretAut,nIcmAuto,0)
		nVlrISS:= xMoeda(nValISS,1,MV_PAR16,dEmiDia)
	  	@Li ,   0 PSAY STR0014+cNota+" / "+cSerie+" ---->"		//"TOTAL DA NOTA - "
        @Li ,  46 PSAY nAcN1    PICTURE PESQPICTQT("C6_QTDVEN",16)
        @Li ,  80 PSAY nAcN2    PICTURE TM(nAcN2    ,16)
		@Li , 123 PSAY nAcN5    PICTURE TM(nAcN5	,16)
		@Li , 141 PSAY nAcN4    PICTURE TM(nAcN4	,16)
		@Li , 158 PSAY nVlrISS  PICTURE TM(nVlrISS	,16)
		@Li , 184 PSAY nAcN3+nFretAut PICTURE TM(nAcN3	,16)
		@Li , 204 PSAY nAcN6    PICTURE TM(nAcN6	,16)
		Li++
		@Li ,  0 PSAY __PrtThinLine()
		Li++
		nAcG1 += nAcN1
		nAcG2 += nAcN2
		nAcG3 += nAcN3+nFretAut
		nAcG4 += nAcN4
		nAcG5 += nAcN5
		nAcG6 += nAcN6
		nAcG7 += nVlrISS
	EndIf

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3+nFretAut
	nAcD4 += nAcN4
	nAcD5 += nAcN5
	nAcD6 += nAcN6
	nAcD7 += nVlrISS

	nAcn1 := 0
	nAcn2 := 0
	nAcn3 := 0
	nAcn4 := 0
	nAcn5 := 0
	nAcn6 := 0
    nVlrISS := 0
	nCompIcm := 0

	dbSelectArea(cAliasSC5)
	If !lQuery
		dbSkip()
	Endif

	If nAcd1+nAcD4+nAcD5 > 0 .And. ( dEmisAnt != C5_EMISSAO .Or. Eof() )
		Li++
	   	@Li ,  0 PSAY STR0015+dtoc(dEmisAnt)		//"TOTAL DO DIA  ----> "
        @Li , 46 PSAY nAcD1 PICTURE PESQPICTQT("C6_QTDVEN",16)
        @Li , 80 PSAY nAcD2 PICTURE TM(nAcD2,16)
		@Li ,123 PSAY nAcD5 PICTURE TM(nAcD5,16)
     	@Li ,141 PSAY nAcD4 PICTURE TM(nAcD4,16)
		@Li ,158 PSAY nAcD7 PICTURE TM(nAcD7,16)
		@Li ,184 PSAY nAcD3 PICTURE TM(nAcD3,16)
		@Li ,204 PSAY nAcD6 PICTURE TM(nAcD6,16)
		Li+=2
		nAcD1 := 0
		nAcD2 := 0
		nAcD3 := 0
		nAcD4 := 0
		nAcD5 := 0
		nAcD6 := 0
		nAcD7 := 0
	Endif

End // Documento, Serie
If nACG1 <> 0 .Or. nACG2 <> 0 .Or. nACG5 <> 0 .Or. nACG4 <> 0 .Or. nACG7 <> 0 .Or. nACG3 <> 0 .Or. nACG6 <> 0 
	IF li >= 52
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	EndIf
	
	
	@Li ,  0 PSAY STR0016	//"TOTAL GERAL            ---->"
	@Li , 46 PSAY nAcG1 PICTURE PESQPICTQT("C6_QTDVEN",16)
	@Li , 80 PSAY nAcG2 PICTURE TM(nAcG2,16)
	@Li ,123 PSAY nAcG5	PICTURE TM(nAcG5,16)
	@Li ,141 PSAY nAcG4	PICTURE TM(nAcG4,16)
	@Li ,158 PSAY nAcG7	PICTURE TM(nAcG7,16)
	@Li ,184 PSAY nAcG3	PICTURE TM(nAcG3,16)
	@Li ,204 PSAY nAcG6	PICTURE TM(nAcG6,16)
	Li++
	roda(cbcont,cbtxt,tamanho)
EndIf
If lQuery
	DbSelectArea(cAliasSC5)
	DbCloseArea()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve condicao original ao SC5 e apaga arquivo de trabalho.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("SC5")
	dbSelectArea("SC5")
	dbClearFilter()
	dbSetOrder(1)

	cIndex += OrdBagExt()
	If File(cIndex)
		Ferase(cIndex)
	Endif
Endif

dbSelectArea("SC6")
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³C550ImpInt³ Autor ³ Bruno Sobieski        ³ Data ³ 13.11.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C550ImpInt(lEnd,WnRel,cString)

Local nCt 		:= 0
Local lContinua := .T., dEmisAnt
#IFDEF TOP
	Local cQuery	:= ""
#ELSE
	Local cCondicao
#ENDIF
Local nTotNetoNota :=0
Local nTotNetoGeral:=0
Local nTotNetoDia  :=0
Local lNovoDia 	:= .F.
Local dDia
Local lQuery	:= .F.

Private tamanho	:= "G"
Private limite 	:= 220
Private cabec1,cabec2,cabec3

Private nAcN1  := 0, nAcN2 := 0, nAcN3 := 0
Private nAcG1  := 0, nAcG2 := 0, nAcG3 := 0
Private nAcD1  := 0, nAcD2 := 0, nAcD3 := 0
Private aImpostos:={}
Private nAcImpInc  :=0,nAcDImpInc    :=0,nAcGimpInc    :=0
Private nAcImpNoInc:=0,nAcDImpNoInc  :=0,nAcGimpNoInc  :=0

Private nDecs:=MsDecimais(mv_par16)

Private cAliasSC5 := ""
Private cAliasSF1 := ""
Private cAliasSD1 := ""
Private cAliasSC6 := ""
Private cAliasPrt := ""

Private	cNota    := ""
Private cSerieNF := ""
Private cCliente := ""
Private nFrete   := 0
Private nFretAut := 0
Private nSeguro  := 0
Private nDespesa := 0
Private	nMoeda   := 0
Private	nTxMoeda := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := Space(10)
cbcont   := 00
li       := 80
m_pag    := 01
imprime  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Cabecalho de acordo com o tipo de emissao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo	:= STR0005	//"RELACAO DAS NOTAS FISCAIS  "
Cabec1	:= STR0018 //"PRODUCTO         DESCRIPCIàN                      DEP. PEDIDO/IT  REMITO/ITEM        CANTIDAD    VALOR UNITARIO  VALOR MERCADERIA     GRAVAMENES NO        GRAVAMENES      OTROS GASTOS               TOTAL"

//                     0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                               1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19
Cabec2	:= STR0019 //
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice de Trabalho                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
    If TcSrvType()<>"AS/400"
	    lQuery := .T.
		cAliasSC5 := GetNextAlias()
		cAliasSC6 := cAliasSC5
		cQuery:="SELECT C5_CLIENTE,C5_LOJA,C5_NUM,C5_SERIE,C5_EMISSAO"
		cQuery+=",C5_MOEDA,C5_TXMOEDA,C5_TIPO,C5_ESPECIE"
		cQuery+=",C5_FRETE,C5_FRETAUT,C5_SEGURO,C5_DESPESA,C5_VALBRUT,SC5.R_E_C_N_O_ SC5RECNO "
		cQuery+=",SA1.A1_NOME "	
		cSCpo:="1"
		cCpo:="C6_VALIMP"+cSCpo
		While SC6->(FieldPos(cCpo))>0
			cQuery+=","+cCpo
			cSCpo:=Soma1(cSCpo)
			cCpo:="C6_VALIMP"+cSCpo
		Enddo
		cQuery+=",C6_NUM,C6_SERIE,C6_CLIENTE,C6_LOJA,C6_TIPO,C6_GRADE,C6_COD,C6_QTDVEN,C6_CF,C6_TES,C6_LOCAL,C6_ITEM,C6_NUM,C6_REMITO,C6_ITEMREM,C6_PRCVEN,C6_VALOR "
		cQuery+="FROM "+RetSqlName("SC5")+" SC5, "+RetSqlName("SC6")+" SC6, "+RetSqlName("SA1")+" SA1 WHERE "
		cQuery+="C5_FILIAL='"+xFilial("SC5")+"'"
		cQuery+=" AND C5_NUM>='"+mv_par01+"' AND C5_NUM<='"+mv_par02+"'"
		cQuery+=" AND C5_EMISSAO>='"+DTOS(mv_par03)+"' AND C5_EMISSAO<='"+DTOS(mv_par04)+"'"
		cQuery+=" AND C5_SERIE>='"+mv_par07+"' AND C5_SERIE<='"+mv_par08+"'"
		cQuery+=" AND C5_TIPO<>'D'"
		cQuery+=" AND C5_CLIENTE>='"+mv_par19+"' AND C5_CLIENTE<='"+mv_par20+"'"
		cQuery+=" AND NOT ("+IsRemito(2,"C5_TIPODOC")+")"
		if mv_par17==2   //nao imprimir notas com moeda diferente da escolhida
			cQuery+=" AND C5_MOEDA=" + Alltrim(str(mv_par16))
		endif
		cQuery+=" AND SC5.D_E_L_E_T_<>'*' "
		cQuery+=" AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=C5_CLIENTE AND SA1.A1_LOJA=C5_LOJA "
		cQuery+=" AND SA1.D_E_L_E_T_=' ' "
		cQuery+=" AND C6_FILIAL='"+xFilial("SC6")+"' AND C6_CLIENTE=C5_CLIENTE AND C6_LOJA=C5_LOJA "
		cQuery+=" AND C6_NUM=C5_NUM AND C6_SERIE=C5_SERIE "
		cQuery+=" AND C6_COD>='"+mv_par05+"' AND C6_COD<='"+mv_par06+"' "
		cQuery+=" AND C6_GRUPO>='"+mv_par11+"' AND C6_GRUPO<='"+mv_par12+"' "
		cQuery+=" AND C6_TP>='"+mv_par13+"' AND C6_TP<='"+mv_par14+"' "
		cQuery+=" AND SC6.D_E_L_E_T_=' ' "
		
		cQuery+=" ORDER BY C5_EMISSAO,C5_NUM,C5_SERIE,C6_COD,C6_ITEM"
		cQuery:=ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSC5,.F.,.T.)
		TCSetField(cAliasSC5,"C5_EMISSAO","D",8,0)
	Else
#ENDIF
		cAliasSC5 := "SC5"
		cAliasSC6 := "SC6"
		dbSelectArea("SC5")
		cIndex	:= CriaTrab("",.F.)
		cKey 	:= 'C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM+C5_SERIE'
	
		cCondicao := 'C5_FILIAL=="'+xFilial("SC5")+'".And.C5_NUM>="'+mv_par01+'"'
		cCondicao += '.And.C5_NUM<="'+mv_par02+'".And.DTOS(C5_EMISSAO)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(C5_EMISSAO)<="'+DTOS(mv_par04)+'".And. C5_SERIE>="'+mv_par07
		cCondicao += '".And.C5_SERIE<= "'+mv_par08+'".And.C5_TIPO <> "D"'
		cCondicao += '.And.C5_CLIENTE>="'+mv_par19+'".And.C5_CLIENTE<="'+mv_par20+'"'
		cCondicao += '.And. !('+IsRemito(2,'SC5->C5_TIPODOC')+')'		
	
		if mv_par17==2   //nao imprimir notas com moeda diferente da escolhida
			cCondicao+=" .And. C5_MOEDA==" + Alltrim(str(mv_par16))
		endif
	
		IndRegua("SC5",cIndex,cKey,,cCondicao)
		nIndex := RetIndex("SC5")
		dbSelectArea("SC5")
		#IFNDEF TOP
			dbSetIndex(cIndex+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
#IFDEF TOP
	Endif    
#ENDIF

#IFDEF TOP
    If TcSrvType()<>"AS/400"
	    lQuery := .T.
		cAliasSF1 := GetNextAlias()
		cAliasSD1 := cAliasSF1
		cQuery:="SELECT F1_FORNECE,F1_LOJA,F1_DOC,F1_SERIE,F1_DTDIGIT"
		cQuery+=",F1_MOEDA,F1_TXMOEDA,F1_TIPO,F1_ESPECIE"
		cQuery+=",F1_FRETE,F1_SEGURO,F1_DESPESA"
		cQuery+=",SA1.A1_NOME "
		cSCpo:="1"
		cCpo:="D1_VALIMP"+cSCpo
		While SD1->(FieldPos(cCpo))>0
			cQuery+=","+cCpo
			cSCpo:=Soma1(cSCpo)
			cCpo:="D1_VALIMP"+cSCpo
		Enddo
		cQuery+=",D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_TIPO,D1_COD,D1_QUANT,D1_CF,D1_TES,D1_LOCAL,D1_ITEMPV,D1_NUMPV,D1_REMITO,D1_ITEMREM,D1_VUNIT,D1_TOTAL,D1_VALDESC "
		cQuery+="FROM "+RetSqlName("SF1")+" "+cAliasSF1+", "+RetSqlName("SD1")+" SD1, "+RetSqlName("SA1")+" SA1 WHERE "
		cQuery+="F1_FILIAL='"+xFilial("SF1")+"'"
		cQuery+=" AND F1_DOC>='"+mv_par01+"' AND F1_DOC<='"+mv_par02+"'"
		cQuery+=" AND F1_DTDIGIT>='"+DTOS(mv_par03)+"' AND F1_DTDIGIT<='"+DTOS(mv_par04)+"'"
		cQuery+=" AND F1_SERIE>='"+mv_par07+"' AND F1_SERIE<='"+mv_par08+"'"
		cQuery+=" AND F1_TIPO='D'"
		cQuery+=" AND F1_FORNECE>='"+mv_par19+"' AND F1_FORNECE<='"+mv_par20+"'"
		cQuery+=" AND NOT ("+IsRemito(2,"F1_TIPODOC")+")"
		if mv_par17==2   //nao imprimir notas com moeda diferente da escolhida
			cQuery+=" AND F1_MOEDA=" + AllTrim(str(mv_par16))
		endif
		cQuery+=" AND "+cAliasSF1+".D_E_L_E_T_<>'*' "
		cQuery+=" AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=F1_FORNECE AND SA1.A1_LOJA=F1_LOJA "
		cQuery+=" AND SA1.D_E_L_E_T_=' ' "
		cQuery+=" AND D1_FILIAL='"+xFilial("SD1")+"' AND D1_FORNECE=F1_FORNECE AND D1_LOJA=F1_LOJA "
		cQuery+=" AND D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE "
		cQuery+=" AND D1_COD>='"+mv_par05+"' AND D1_COD<='"+mv_par06+"' "
		cQuery+=" AND D1_GRUPO>='"+mv_par11+"' AND D1_GRUPO<='"+mv_par12+"' "
		cQuery+=" AND D1_TP>='"+mv_par13+"' AND D1_TP<='"+mv_par14+"' "
		cQuery+=" AND SD1.D_E_L_E_T_=' ' "
		cQuery+=" ORDER BY F1_DTDIGIT,F1_DOC,F1_SERIE,D1_COD,D1_ITEM "
		cQuery:=ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSF1,.F.,.T.)
		TCSetField(cAliasSF1,"F1_DTDIGIT","D",8,0)
	Else
#ENDIF
		cAliasSF1 := "SF1"
		cAliasSD1 := "SD1"
		dbSelectArea("SF1")
		cIndex1  := CriaTrab("",.F.)
		cKey     := 'F1_FILIAL+DTOS(F1_DTDIGIT)+F1_DOC+F1_SERIE'
	
		cCondicao := 'F1_FILIAL=="'+xFilial("SF1")+'".And.F1_DOC>="'+mv_par01+'"'
		cCondicao += '.And.F1_DOC<="'+mv_par02+'".And.DTOS(F1_DTDIGIT)>="'+DTOS(mv_par03)+'"'
		cCondicao += '.And.DTOS(F1_DTDIGIT)<="'+DTOS(mv_par04)+'".And. F1_SERIE>="'+mv_par07
		cCondicao += '".And.F1_SERIE<= "'+mv_par08+'".And.F1_TIPO == "D"'
		cCondicao += '.And.F1_FORNECE>="'+mv_par19+'".And.F1_FORNECE<="'+mv_par20+'"'
		cCondicao += '.And. !('+IsRemito(2,'SF1->F1_TIPODOC')+')'		
	
		if mv_par17==2  //nao imprimir notas com moeda diferente da escolhida
			cCondicao+=" .And. F1_MOEDA==" + AllTrim(str(mv_par16))
		endif
	
		IndRegua("SF1",cIndex1,cKey,,cCondicao)
		nIndex := RetIndex("SF1")
		dbSelectArea("SF1")
		#IFNDEF TOP
			dbSetIndex(cIndex1+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
#IFDEF TOP
	Endif    
#ENDIF

dbSelectArea(cAliasSC5)

SetRegua(RecCount())    // Total de Elementos da regua
While (!(cAliasSF1)->(Eof()) .Or. !(cAliasSC5)->(Eof()) ).And. lContinua

	IF lEnd
		@Prow()+1,001 PSAY STR0007		//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	Endif

	IncRegua()
	
	If !Empty(aReturn[7])
		If lQuery
			SC5->(MsGoto((cAliasSC5)->SC5RECNO))
		Endif
		If !SC5->(&(aReturn[7]))
			dbSkip()
			Loop			
	    EndIf
	EndIf
	
	nCt := 1

	If !(cAliasSF1)->(eof()) .And. If(!(cAliasSC5)->(EOF()),(cAliasSC5)->C5_EMISSAO > (cAliasSF1)->F1_DTDIGIT,.T.)
		If !lQuery
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial()+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA)
			dbSelectArea("SD1")
			dbSetOrder(1)
			dbSeek(cFilial+(cAliasSF1)->F1_DOC+(cAliasSF1)->F1_SERIE+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA)
		Endif
		cAliasPrt   := cAliasSF1
		dEmisAnt    := (cAliasSF1)->F1_DTDIGIT
		cNota		:= (cAliasSF1)->F1_DOC
		cSerieNF	:= (cAliasSF1)->F1_SERIE
		cCliente	:= (cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA
		nFrete		:= (cAliasSF1)->F1_FRETE
		nSeguro		:= (cAliasSF1)->F1_SEGURO
		nDespesa	:= (cAliasSF1)->F1_DESPESA
		nMoeda		:= (cAliasSF1)->F1_MOEDA
		nTxMoeda	:= (cAliasSF1)->F1_TXMOEDA
		DbSelectArea(cAliasSD1)
		PrintSD1(@nCt,lQuery)
	ElseIf  !(cAliasSC5)->(Eof())
		If !lQuery
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial()+(cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA)
			dbSelectArea("SC6")
			dbSetOrder(3)
			dbSeek(cFilial+(cAliasSC5)->C5_NUM+(cAliasSC5)->C5_SERIE+(cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA)
		Endif
		cAliasPrt   := cAliasSC5
		dEmisAnt    := (cAliasSC5)->C5_EMISSAO
		cNota		:= (cAliasSC5)->C5_NUM
		cSerieNF	:= (cAliasSC5)->C5_SERIE
		cCliente	:= (cAliasSC5)->C5_CLIENTE+(cAliasSC5)->C5_LOJA
		nFrete		:= (cAliasSC5)->C5_FRETE
		nFretAut    := (cAliasSC5)->C5_FRETAUT
		nSeguro		:= (cAliasSC5)->C5_SEGURO
		nDespesa	:= (cAliasSC5)->C5_DESPESA
		nMoeda		:= (cAliasSC5)->C5_MOEDA
		nTxMoeda	:= (cAliasSC5)->C5_TXMOEDA
		DbSelectArea(cAliasSC6)
		PrintSC6(@nCt,lQuery)
	Endif

	If nAcN2 > 0
		nAcN3 := xmoeda(nFrete+nSeguro+nDespesa,nMoeda,mv_par16,dEmisAnt,nDecs+1,nTXMoeda)
		If nAcN3 != 0 .Or. nFretAut != 0
			@Li ,  0 PSAY STR0013	//"DESPESAS ACESSORIAS -------> "
			@Li ,176 PSAY nAcN3+nFretAut PICTURE TM(nAcN3,17,nDecs)
			Li++
		EndIf

		@Li ,   0 PSAY STR0014+cNota+" / "+cSerieNF+" ---->"      //"TOTAL DA NOTA - "
      @Li,090 PSAY nAcN1          PICTURE PESQPICT("SC6","C6_QTDVEN",11,mv_par16)
		@Li,122 PSAY nAcN2 			PICTURE tm(nAcN2		,16,nDecs)
		@Li,141 PSAY nAcImpInc 		PICTURE tm(nAcImpInc	,16, nDecs)
		@Li,159 PSAY nAcImpNoInc 	PICTURE tm(nAcImpNoInc	,16, nDecs)
		@Li,176 PSAY nAcN3+nFretAut PICTURE TM(nAcN3		,17,nDecs)

		Li++

		nTotNetoNota:=nAcN2+nAcN3+nAcImpInc

        @Li , 21 PSAY STR0017 //"Total Neto Factura ---->"
		//      @Li , 54 PSAY xMoeda(nTotNetoNota,1,MV_PAR16,IIf(cAliasPrt=="SC5",SC6->C6_EMISSAO,SD1->D1_DTDIGIT)) PICTURE TM(nTotNetoDia,16)
        @Li , 53 PSAY nTotNetoNota PICTURE TM(nTotNetoDia,16,nDecs)
		Li++
		@Li ,  0 PSAY __PrtThinLine()
		Li++

		If cAliasPrt   == cAliasSC5
			nAcGImpInc  += nAcImpInc
			nAcGImpNoInc+= nAcImpNoInc
			nAcG1 += nAcN1
			nAcG2 += nAcN2
			nAcG3 += nAcN3+nFretAut
		Else
			nAcGImpInc  -= nAcImpInc
			nAcGImpNoInc-= nAcImpNoInc
			nAcG1 -= nAcN1
			nAcG2 -= nAcN2
			nAcG3 -= nAcN3+nFretAut
		Endif
	EndIf

	nAcDImpInc  += nAcImpInc
	nAcDImpNoInc+= nAcImpNoInc

	nAcD1 += nAcN1
	nAcD2 += nAcN2
	nAcD3 += nAcN3+nFretAut

	nAcImpInc   := 0
	nAcImpNoInc := 0

	nAcn1 := 0
	nAcn2 := 0
	nAcn3 := 0

	dbSelectArea(cAliasPrt)
	If !lQuery
		dbSkip()
	Endif
	If cAliasPrt   == cAliasSF1
		lNovoDia := ( nAcd1 > 0 .And. ( dEmisAnt != F1_DTDIGIT .Or. Eof() ))
		dDia     := (cAliasPrt)->F1_DTDIGIT
	Else
		lNovoDia := ( nAcd1 > 0 .And. ( dEmisAnt != C5_EMISSAO .Or. Eof() ))
		dDia     := (cAliasPrt)->C5_EMISSAO
	Endif

	If lNovoDia
		@Li ,  0 PSAY STR0015+dtoc(dEmisAnt)		//"TOTAL DO DIA  ----> "
        @Li ,090 PSAY nAcD1             PICTURE PESQPICT("SC6","C6_QTDVEN",11,mv_par16)
		@Li ,122 PSAY nAcD2 			PICTURE TM(nAcD2		,16,nDecs)
		@Li ,141 PSAY nAcDimpInc 		PICTURE TM(nAcDImpInc	,16,nDecs)
		@Li ,159 PSAY nAcDimpNoInc 		PICTURE TM(nAcDImpNoInc	,16,nDecs)
		@Li ,176 PSAY nAcD3 			PICTURE TM(nAcD3		,17,nDecs)

		Li++
		nTotNetoDia:=nAcD2+nAcD3+nAcDImpInc

        @Li , 21 PSAY STR0020 //"Total Neto Dia      ---->"
		//@Li , 54 PSAY xMoeda(nTotNetoDia,1,MV_PAR16,dDia)  PICTURE TM(nTotNetoDia,16,nDecs)
        @Li , 53 PSAY nTotNetoDia  PICTURE TM(nTotNetoDia,16,nDecs)
		Li+=3

		nAcDImpInc  := 0
		nAcDImpNoInc:= 0
		nAcD1 := 0
		nAcD2 := 0
		nAcD3 := 0

	Endif

End // Documento, Serie

If nAcG1 <> 0 .Or. nAcG2 <> 0 .Or. nAcG3 <> 0 
	IF li >= 52
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	EndIf

	Li++
	@Li ,  0 PSAY STR0016	//"TOTAL GERAL            ---->"
	@Li ,090 PSAY nAcG1 PICTURE PESQPICT("SC6","C6_QTDVEN",11,mv_par16)
	@Li ,122 PSAY nAcG2 PICTURE TM(nAcG2,16,nDecs)
	@Li ,176 PSAY nAcG3 PICTURE TM(nAcG3,17,nDecs)
	Li++
	
	nTotNetoGeral:=nAcG2+nAcG3+nAcGImpInc
	
	@Li , 21 PSAY STR0021 //"Total Neto General ---->"
	@Li , 52 PSAY nTotNetoGeral PICTURE TM(nTotNetoGeral,18,nDecs)
	Li++
	roda(cbcont,cbtxt,tamanho)
Endif
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve condicao original ao SC5 e apaga arquivo de trabalho.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	DbSelectArea(cAliasSC5)
	DbCloseArea()
	DbSelectArea(cAliasSF1)
	DbCloseArea()
Else
	RetIndex("SC5")
	dbSelectArea("SC5")
	dbClearFilter()
	dbSetOrder(1)

	RetIndex("SF1")
	dbSelectArea("SF1")
	dbClearFilter()
	dbSetOrder(1)

	cIndex += OrdBagExt()
	If File(cIndex)
		Ferase(cIndex)
	Endif
	cIndex1 += OrdBagExt()
	If File(cIndex1)
		Ferase(cIndex1)
	Endif
Endif

dbSelectArea("SC6")
dbSetOrder(1)

dbSelectArea("SD1")
dbSetOrder(1)

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintSC6 ³ Autor ³ Bruno Sobieski Chavez ³ Data ³ 28.04.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SC6 (Localizacoes).                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC Function PRINTSC6(nCt,lQuery)
Local nTotImpInc  := 0
Local nTotImpNoInc:= 0
Local nImpInc:=0,nImpNoInc:=0
Local cLocal   :=""
Local cItemPv  :=""
Local cNumPed  :=""
Local nPrcVen  :=0
Local nY       :=0 
Local cMascara :=GetMv("MV_MASCGRD")
Local nTamRef  :=Val(Substr(cMascara,1,2))
Local nTamLin  :=Val(Substr(cMascara,4,2))
Local nTamCol  :=Val(Substr(cMascara,7,2))
Local cNumRem, cItemRem
Local nReg := 0


While !Eof() .and. C6_NUM+C6_SERIE+C6_CLIENTE+C6_LOJA == cNota+cSerieNF+cCliente
	If !lQuery
		If C6_COD < mv_par05 .Or. C6_COD > mv_par06 .Or. C6_GRUPO < mv_par11 .Or. ;
				C6_GRUPO > mv_par12 .Or. C6_TP < mv_par13 .Or. C6_TP > mv_par14 .Or. ;
				C6_SERIE < mv_par07 .Or. C6_SERIE > mv_par08 .Or. TRIM(C6_ESPECIE) <> TRIM(SC5->C5_ESPECIE)
			dbSkip()
			Loop
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:=ValidMasc(SC6->C6_COD,MV_PAR09)

	If !lRet
		dbSkip()
		Loop
	Endif

	If li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	EndIf

	If nCt == 1
		If lQuery
        	@Li ,   0 PSAY STR0011+(cAliasSC5)->C5_CLIENTE+" "+(cAliasSC5)->C5_LOJA+" - "+(cAliasSC5)->A1_NOME+" "+STR0009+DTOC((cAliasSC5)->C5_EMISSAO)+STR0010+If((cAliasSC6)->C6_TIPO=="C",STR0023,STR0024)  //"CLIENTE    : "###"EMISSAO : "###" TIPO DA NOTA : "###"Devolucion"###"Debito"###"Factura"
		Else
	        @Li ,   0 PSAY STR0011+SA1->A1_COD+" "+SA1->A1_LOJA+" - "+SA1->A1_NOME+" "+STR0009+DTOC((cAliasSC5)->C5_EMISSAO)+STR0010+If(C6_TIPO=="C",STR0023,STR0024)  //"CLIENTE    : "###"EMISSAO : "###" TIPO DA NOTA : "###"Devolucion"###"Debito"###"Factura"
		Endif
		nCt++
		Li++
		dbSelectArea(cAliasSC6)
	EndIf

    If MV_PAR21==1
		@Li , 0 PSAY IIF(C6_GRADE == "S".And. MV_PAR10 == 1,Substr(C6_COD,1,nTamRef),C6_COD)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza Descricao conforme mv_par15         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par15 == 1
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	        @li , 16 PSAY Substr(B1_DESC,1,30)
		Else
			dbSelectArea("SA7");dbSetOrder(2)
			If dbSeek(xFilial()+(cAliasSC6)->C6_COD+(cAliasSC6)->C6_CLIENTE+(cAliasSC6)->C6_LOJA)
	            @li , 16 PSAY Substr(A7_DESCCLI,1,30)
			Else
				dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSC6)->C6_COD)
	            @li , 16 PSAY Substr(B1_DESC,1,30)
			Endif
		Endif
	Endif

	dbSelectArea(cAliasSC6)
	cCf         := C6_CF
	cTes        := C6_TES
	cLocal      := C6_LOCAL
	cItemPv     := C6_ITEM
	cNumPed     := C6_NUM
	cNumRem     := C6_REMITO
	cItemRem    := C6_ITEMREM
	nTotQuant   := 0
	nTotal      := 0
	nTotImpInc  := 0
	nTotImpNoInc:= 0
	nPrcVen     := xmoeda(C6_PRCVEN,(cAliasSC5)->C5_MOEDA,mv_par16,,nDecs+1,(cAliasSC5)->C5_TXMOEDA)

	nReg := 0
	If (cAliasSC6)->C6_GRADE == "S" .And. MV_PAR10 == 1
		cProdRef:= Substr((cAliasSC6)->C6_COD,1,nTamRef)
		While !Eof() .And. cProdRef == Substr((cAliasSC6)->C6_COD,1,nTamRef) ;
				.And. (cAliasSC6)->C6_GRADE == "S" .And. cNumPed == (cAliasSC6)->C6_NUM
			nTotQuant+= (cAliasSC6)->C6_QTDVEN
			nTotal   += IIF(!((cAliasSC5)->C5_TIPO $ "IP"),xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA),0)

			If (cAliasSC5)->C5_TIPO == "I"
				nCompIcm+=xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			EndIf

			nImpInc  := 0
			nImpNoInc:= 0

			aImpostos:=TesImpInf((cAliasSC6)->C6_TES)

			For nY:=1 to Len(aImpostos)
				cCampImp:=cAliasSC6+"->"+(aImpostos[nY][2])
				If ( aImpostos[nY][3]=="1" )
					nImpInc     += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
				Else
					nImpNoInc   += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
				EndIf
			Next

			nTotImpInc     += nImpInc
			nTotImpNoInc   += nImpNoInc

			nReg     := Recno()

			dbSkip()

			If !lQuery
				If SC6->C6_COD < mv_par05 .Or. SC6->C6_COD > mv_par06 .Or.;
						SC6->C6_GRUPO < mv_par11 .Or. SC6->C6_GRUPO > mv_par12
					dbSkip()
					Loop
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida o produto conforme a mascara       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet:=ValidMasc((cAliasSC6)->C6_COD,MV_PAR09)
			If !lRet
				dbSkip()
				Loop
			Endif
		End

		If !lQuery
			If nReg > 0
				dbGoto(nReg)
				nReg:=0
			Endif
		Endif
		If MV_PAR21==1
    	    @Li ,049 PSAY cLocal
	        @Li ,054 PSAY cNumPed
	        @Li ,061 PSAY cItemPV
	        @Li ,065 PSAY cNumRem
	        @Li ,087 PSAY cItemRem
	        @Li ,090 PSAY nTotQuant             PICTURE PESQPICT("SC6","C6_QTDVEN"   ,11,mv_par16)
	        @Li ,103 PSAY nPrcVen               PICTURE PESQPICT("SC6","C6_PRCVEN"  ,16,mv_par16)
			@Li ,122 PSAY nTotal         		PICTURE TM((C6_VALOR)	,16,nDecs)
			@Li ,141 PSAY nTotImpInc     		PICTURE TM(nTotImpNoInc	,16,nDecs)
			@Li ,159 PSAY nTotImpNoInc   		PICTURE TM(nTotImpInc  	,16,ndecs)
			@Li ,196 PSAY (nTotal+nTotImpInc) 	PICTURE TM(nTOTAL		,18,nDecs)
		Endif

		nAcN1       += nTotQuant
		nAcN2       += nTotal
		nAcImpInc   += nTotImpInc
		nAcImpNoInc += nTotImpNoInc

	Else
		nImpInc  := 0
		nImpNoInc:= 0

		aImpostos:=TesImpInf((cAliasSC6)->C6_TES)

		For nY:=1 to Len(aImpostos)
			cCampImp:=cAliasSC6+"->"+(aImpostos[nY][2])
			If ( aImpostos[nY][3]=="1" )
				nImpInc     += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			Else
				nImpNoInc   += xmoeda(&cCampImp,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)
			EndIf
		Next

		If MV_PAR21==1
	        @Li ,049 PSAY C6_LOCAL
	        @Li ,054 PSAY C6_NUM
	        @Li ,061 PSAY C6_ITEM
	        @Li ,065 PSAY C6_REMITO
	        @Li ,087 PSAY C6_ITEMREM
	        @Li ,090 PSAY C6_QTDVEN       PICTURE PESQPICT("SC6","C6_QTDVEN",11,mv_par16)
	        @Li ,103 PSAY xMoeda(C6_PRCVEN  ,(cAliasSC5)->C5_MOEDA,MV_PAR16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA) PICTURE PESQPICT("SC6","C6_PRCVEN",16,mv_par16)
			@Li ,122 PSAY xMoeda(C6_VALOR	,(cAliasSC5)->C5_MOEDA,MV_PAR16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA) PICTURE TM((C6_VALOR),16,nDecs)
			@Li ,141 PSAY nImpInc 		PICTURE TM(nImpNoInc	, 16,nDecs)
			@Li ,159 PSAY nImpNoInc 	PICTURE TM(nImpInc		, 16,nDecs)
			@Li ,196 PSAY nImpInc+xMoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA) PICTURE TM(C6_VALOR,18,nDecs)
		Endif

		nAcImpInc   += nImpInc
		nAcImpNoInc += nImpNoInc

		nAcN1  += C6_QTDVEN
		nAcN2  += xmoeda(C6_VALOR,(cAliasSC5)->C5_MOEDA,mv_par16,(cAliasSC5)->C5_EMISSAO,nDecs+1,(cAliasSC5)->C5_TXMOEDA)

	Endif
	If MV_PAR21==1
		Li++
	Endif
	If nReg==0
		dbSkip()
	Endif
End // Nota
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintSD1 ³ Autor ³ Bruno Sobieski Chavez ³ Data ³ 28.04.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime itens do SD1 (Localizacoes).                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC Function PRINTSD1(nCt,lQuery)
Local nImpInc:=0,nImpNoInc:=0,nY:=0

While !Eof() .and. D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == cNota+cSerieNF+cCliente
	If !lQuery
		If D1_COD < mv_par05 .Or. D1_COD > mv_par06 .Or. D1_GRUPO < mv_par11 .Or. ;
			D1_GRUPO > mv_par12 .Or. D1_TP < mv_par13 .Or. D1_TP > mv_par14 .Or. ;
			D1_SERIE < mv_par07 .Or. D1_SERIE > mv_par08 .Or. TRIM(D1_ESPECIE) <> TRIM(SF1->F1_ESPECIE)
		//      D1_SERIE < mv_par07 .Or. D1_SERIE > mv_par08 .Or. TRIM(D1_ESPECIE) <> TRIM(SC5->C5_ESPECIE)
			dbSkip()
			Loop
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:=ValidMasc((cAliasSD1)->D1_COD,MV_PAR09)

	If !lRet
		dbSkip()
		Loop
	Endif

	If li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	EndIf

	If nCt == 1
		If lQuery
			@Li ,   0 PSAY STR0011+(cAliasSF1)->F1_FORNECE+" "+(cAliasSF1)->F1_LOJA+" - "+(cAliasSf1)->A1_NOME+"  "+STR0009+DTOC((cAliasSF1)->F1_DTDIGIT)+STR0010+STR0022   //"CLIENTE    : "###"EMISSAO : "###" TIPO DA NOTA : "
		Else
			@Li ,   0 PSAY STR0011+SA1->A1_COD+" "+SA1->A1_LOJA+" - "+SA1->A1_NOME+"  "+STR0009+DTOC((cAliasSF1)->F1_DTDIGIT)+STR0010+STR0022   //"CLIENTE    : "###"EMISSAO : "###" TIPO DA NOTA : "
		Endif

		nCt++
		Li++
		dbSelectArea(cAliasSD1)
	EndIf

	If MV_PAR21==1
		@Li , 0 PSAY D1_COD
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza Descricao conforme mv_par15         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par15 == 1
			dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSD1)->D1_COD)
	        @li , 16 PSAY Substr(B1_DESC,1,30)
		Else
			dbSelectArea("SA7");dbSetOrder(2)
			If dbSeek(xFilial()+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA)
	            @li , 16 PSAY Substr(A7_DESCCLI,1,30)
			Else
				dbSelectArea("SB1");dbSetOrder(1);dbSeek(xFilial()+(cAliasSD1)->D1_COD)
	            @li , 16 PSAY Substr(B1_DESC,1,30)
			Endif
		Endif
	Endif

	dbSelectArea(cAliasSD1)

	nTotQuant   := 0
	nTotal      := 0
	nImpInc  := 0
	nImpNoInc:= 0

	aImpostos:=TesImpInf((cAliasSD1)->D1_TES)

	For nY:=1 to Len(aImpostos)
		cCampImp:=cAliasSD1+"->"+(aImpostos[nY][2])
		If ( aImpostos[nY][3]=="1" )
			nImpInc   += xmoeda(&cCampImp,(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
		Else
			nImpNoInc += xmoeda(&cCampImp,(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
		EndIf
	Next

    If MV_PAR21==1
    	@Li ,049 PSAY D1_LOCAL
	    @Li ,054 PSAY D1_NUMPV
	    @Li ,061 PSAY D1_ITEMPV
	    @Li ,065 PSAY D1_REMITO
	    @Li ,087 PSAY D1_ITEMREM
	    @Li ,090 PSAY D1_QUANT  PICTURE PESQPICT("SD1","D1_QUANT",11,mv_par16)
    
	    // Calcula Valor Unitario e Total considerando o Desconto - Camurca
    
    	@Li ,103 PSAY xMoeda((D1_VUNIT - (D1_VALDESC/D1_QUANT)) ,(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA) PICTURE PESQPICT("SD1","D1_VUNIT",16,mv_par16)
		@Li ,122 PSAY xMoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA) PICTURE TM((D1_TOTAL),16,nDecs)
		
		@Li ,141 PSAY nImpInc   PICTURE TM(nImpNoInc,16,nDecs)
		@Li ,159 PSAY nImpNoInc PICTURE TM(nImpInc  ,16,nDecs)
		@Li ,196 PSAY nImpInc+xmoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA) PICTURE TM(D1_TOTAL ,18,nDecs)
	Endif

	nAcImpInc   += nImpInc
	nAcImpNoInc += nImpNoInc

	nAcN1  += D1_QUANT
	nAcN2  += xmoeda((D1_TOTAL - D1_VALDESC),(cAliasSF1)->F1_MOEDA,mv_par16,(cAliasSF1)->F1_DTDIGIT,nDecs+1,(cAliasSF1)->F1_TXMOEDA)
	If MV_PAR21==1
		Li++
	Endif
	dbSkip()
End // Nota
Return

