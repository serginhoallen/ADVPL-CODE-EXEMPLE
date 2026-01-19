#include "totvs.ch"
#include "protheus.ch"
#Include "RwMake.ch"
#Include "TopConn.ch"
#include "fileio.ch"
#Include "MsmgAdd.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB101FAT     บ Autor ณ Bruno Silva        บ Data ณ  18/01/16บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUnidade  TRS     	   บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRotina de importacao de bilhetagem eletronica.              บฑฑ 
ฑฑ?       	                                         	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบAnalista  ณ Data	   ณManutencao Efetuada                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
 
/*/{Protheus.doc} FB101FAT
Rotina de importacao de bilhetagem eletronica. Rotinas para a gera็ใo de NF de Saํda
e Tํtulos a Receber.
@type function
@author TOTVS RS - Nํcolas Chinelatto / Bruno Silva
@since 18/01/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB101FAT()
	Local aRetArq 
	Local cTpImp
	Local _cLayout
	Local cFilSE5
	Private _cArq	
	Private _nRegImp := 0 // Numero de registros importados
	Private cRotina  := "Importa็ใo Bilhetagem Eletr๔nica"
	Private _aLog    := {} // Array com o log de importa็ใo
	Private _lCancel := .F.
	
	Private aDadosSE5 := {}
	
	// Funcao para busar o arquivo e o tipo da importacao
	aRetArq  := BuscaArq()
	cTpImp   := aRetArq[1] // "Urbana","Intermunicipal"	
	_cLayout := aRetArq[2]		
	_cArq    := aRetArq[3]


	If ! Empty(_cArq) .and. MsgYesNo("Confirmar a importa็ใo do arquivo? "+ Alltrim(_cArq),cRotina)
		aDadosSE5 := {}
		
		If UPPER(_cLayout) $ "MASS"
			If cTpImp <> "Urbana"
				Processa( {|| ImpIntMass() }, "Aguarde", "Processando...",.F.)
			EndIf
		ElseIf UPPER(_cLayout) $ "TRANSDATA"
			If cTpImp == "Urbana"
				Processa( {|| ImpUrbTran() }, "Aguarde", "Processando...",.F.)	
								
				fImpSZ0()
																
				If Len(aDadosSE5) > 0	.And.	_nRegImp > 0		
					//U_GerSE1SZ5()
					
					// Chama browse da SE5 com as datas geradas filtradas
					//	Alterado em 05/11/2019 por Dario Jr. Objetivo: perfomance. De:
					//cFilSE5 := "Z5_DATA >= STOD('"+ aDadosSE5[1,1] + "') .AND. Z5_DATA <= STOD('"+ aDadosSE5[Len(aDadosSE5),1]+"') .AND. Z5_FILIAL = '" + cFilAnt + "'"	// Para:
					cFilSZ5 := "	Z5_DATA	BETWEEN '" + aDadosSE5[1,1] + "' AND '" + aDadosSE5[Len(aDadosSE5),1] + "'	"
					//Alert("cFilSE5: " + cFilSE5)
					//dbSelectArea("SE5")					
					//Set Filter To &(cFilSE5)
					//U_ml_sz5(cFilSE5)
					U_STFTAT01(cFilSZ5)
				EndIf
												
				// Gera titulos SE1
				//Processa( {|| U_GerSE1SZ5() }, "Aguarde", "Gerando Tํtulos...",.F.)
								
			EndIf
		ElseIf UPPER(_cLayout) $ "PRODATA"
			If cTpImp == "Urbana"
				Processa( {|| ImpUrbPro() }, "Aguarde", "Processando...",.F.)
				
				fImpSZ0()

				If Len(aDadosSE5) > 0
					//U_GerSE1SZ5()
					
					// Chama browse da SE5 com as datas geradas filtradas
					cFilSE5 := "Z5_DATA >= '"+ aDadosSE5[1,1] + "' .AND. Z5_DATA <= '"+ aDadosSE5[Len(aDadosSE5),1]+"'"
					dbSelectArea("SE5")					
					Set Filter To &(cFilSE5)
					U_ml_sz5()					
					
				EndIf
								
			EndIf
		EndIf
		If _nRegImp > 0
			If Len(_aLog) > 0 
				//GeraLog()
			EndIf
			MsgInfo("Importa็ใo concluํda com sucesso! "+ cValToChar(_nRegImp) +" registros importados.",cRotina)
		EndIf
	EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpIntMass   บ Autor ณ Bruno Silva        บ Data ณ  18/01/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUnidade  TRS     	   บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRotina de importacao de bilhetagem eletronica intermunicipalบฑฑ 
ฑฑบ          ณLayout TXT MASS                                             บฑฑ
ฑฑ?       	                                         	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบAnalista  ณ Data	   ณManutencao Efetuada                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ImpIntMass()
	Local aCampos 	:= {}	
	Local cLinha 	:= ""
	Local cTotal	:= ""
	Local cPsg		:= ""
	Local nHdl		

	If !File(_cArq)
		MsgStop("O arquivo " + _cArq + " nใo foi encontrado.", cRotina)
		lRet := .F.
	EndIf
	
	nHdl := FT_FUSE(_cArq)
	
	If nHdl < 0
		MsgStop("Erro ao abrir o arquivo"  + _cArq, cRotina)
	EndIf
	
	ProcRegua(FT_FLastRec())
	
	FT_FGOTOP()
	
	/*
	1-"Data do Movimento (DDMMAA)",
	2-"Numero do Agente (Para ECF Embarcada sera o funcionario responsavel pelo fechamento do cobrador",
	3-"Numero do Onibus",
	4-"Numero do Motorista",
	5-"Numero do Cobrador",
	6-"Numero da Secao de Origem",
	7-"Numero da Secao de Destino",
	8-"Ida/Volta",
	9-"Numero da Linha",
	10-"Ramal da Linha",
	11-"Horario de Partida",
	12-"Bilhete inicial",
	13-"Bilhete final",
	14-"Serie/ECF",
	15-"Tipo de Passagem",
	16-"Valor da Tarifa",
	17-"Valor da Taxa de Embarque",
	18-"Valor do Seguro",
	19-"Valor de Outros",
	20-"Quantidade de Passagens"
	21-"Canc./Normal"
	22-"Data Recebido (DDMMAA)"
	23-"Documento"
	24-"Valor de Desconto"*/
	
	//       1,        2,      3,       4,   5        6     7     8    9     10     11       12     13       14   15   16     17     18     19    20   21    22     23    24
	//"011006", "000006", "2001","001234","004321","0090","0130","V","0050","00","15:30","001370","001401","ECF","1","9.72","0.50","0.00","0.00","10","N","010107","DOC","0.5"
	
	dbSelectArea("SZ7")
	SZ7->(dbSetOrder(3))
	
	dbSelectArea("SZL")
	SZL->(dbSetOrder(3))
	
	While !FT_FEOF()
		IncProc("Processando...")
		cLinha := FT_FREADLN()
		aCampos := Separa(cLinha,",",.T.)
		If Len(aCampos) >= 24
		
			// Tratamento para campo data
			aCampos[1] := "20" + SubStr(aCampos[1],6,2) + SubStr(aCampos[1],4,2) + SubStr(aCampos[1],2,2) 
			aCampos[22] := "20" + SubStr(aCampos[22],6,2) + SubStr(aCampos[22],4,2) + SubStr(aCampos[22],2,2)

			cNumDe := StrTran(aCampos[12],'"','')
			cSerie := StrTran(aCampos[14],'"','')
			
			If SZL->( MsSeek( xFilial("SZL") + cSerie ) )			
				If SZL->ZL_TPORIGE = "1"
					cPsg := "R"
				ElseIf SZL->ZL_TPORIGE = "2"
					cPsg := "P"
				Else 					
					cPsg := ""
				EndIf
			Else
				cPsg := "P"
			EndIf 						
			
			//Alterado em 14/12/2016 por Dario Jr - Inclusใo de Valida็ใo de duplicidade - Inicio
			dbSelectArea("SZ7")
			dbSetOrder(3)
			dbGoTop()
			If dbSeek(xFilial("SZ7") + cSerie + "00" + cNumDe + StrTran(aCampos[1],'"',''))
				FT_FSKIP()
				Loop
			EndIf			
			//Alterado em 14/12/2016 - Termino
			
			RecLock("SZ7",.T.)
			_cCod := GetSxeNum("SZ7","Z7_COD")
				
			SZ7->Z7_FILIAL  := xFilial("SZ7")
			SZ7->Z7_COD     := _cCod
			SZ7->Z7_DATA    := STOD(StrTran(aCampos[1],'"','')) // 1-"Data do Movimento (DDMMAA)",			
			SZ7->Z7_DTVIAG  := STOD(StrTran(aCampos[1],'"','')) // 1-"Data do Movimento (DDMMAA)",
			// := StrTran(aCampos[2],'"','') //2-"Numero do Agente (Para ECF Embarcada sera o funcionario responsavel pelo fechamento do cobrador",
						
			//SZ7->Z7_CARRO   := StrTran(aCampos[3],'"','') //3-"Numero do Onibus",
			SZ7->Z7_CARRO   := fBuscaST9(StrTran(aCampos[3],'"',''))
			
			fBuscaST9(StrTran(aCampos[3],'"',''))
			
			
			// := StrTran(aCampos[4],'"','') //4-"Numero do Motorista",
			SZ7->Z7_COBRADO	:= StrTran(aCampos[5],'"','') //5-"Numero do Cobrador",						
			//:= StrTran(aCampos[6],'"','') //6-"Numero da Secao de Origem",							
			//:= StrTran(aCampos[7],'"','') //7-"Numero da Secao de Destino",							
			
			// Adicionado por Nicolas Chinellato 22/02/2016
			
			// ALterado conforme orientacao da Stadtbus
			// 1 = Ida ; 2 = Volta 
			If StrTran(aCampos[8],'"','') = "I"
				SZ7->Z7_SENTIDO := "1" //"I"
			Else
				SZ7->Z7_SENTIDO := "2" //"V"
			EndIf
			
			SZ7->Z7_LINHA := StrTran(aCampos[9],'"','') //9-"Numero da Linha",
			//:= StrTran(aCampos[10],'"','') //10-"Ramal da Linha",
			SZ7->Z7_HRINI   := StrTran(aCampos[11],'"','') //11-"Horario de Partida",
			SZ7->Z7_HRFIN   := StrTran(aCampos[11],'"','') //11-"Horario de Partida",
			SZ7->Z7_INI	    := "00"+cNumDe //12-"Bilhete inicial",
			SZ7->Z7_FIN	    := "00"+StrTran(aCampos[13],'"','') //13-"Bilhete final",
			SZ7->Z7_SERIE   := cSerie //14-"Serie/ECF",
			//Alterado em 08/08/2019 por Dario Jr - REDEFINIวรO DO TIPO DE PASSAGEM, DE:
			//SZ7->Z7_TPISEN	:= "0"+StrTran(aCampos[15],'"','') //15-"Tipo de Passagem",	PARA:
			Do Case
				Case	StrTran(aCampos[15],'"','')	=	'123'
						SZ7->Z7_TPISEN	:=	'01'	//	Deficientes
				Case	StrTran(aCampos[15],'"','')	=	'124'
						SZ7->Z7_TPISEN	:=	'02'	//	Policiais Militares
				Case	StrTran(aCampos[15],'"','')	=	'125'
						SZ7->Z7_TPISEN	:=	'03'	//	Idosos (Aposentados/Pensionistas)
				Case	StrTran(aCampos[15],'"','')	=	'126'
						SZ7->Z7_TPISEN	:=	'04'	//	Vale Transporte
				Case	StrTran(aCampos[15],'"','')	=	'128'
						SZ7->Z7_TPISEN	:=	'07'	//	Requisi็ใo Daer
				//		OBS: Aqui falta definir outros tipos de isen็ใo: Requisi็ใo SUSEPE, Requisi็ใo Prefeituras, Cใes e Gatos. Nใo efetuado porque nใo temos o c๓digo definido
				OtherWise
						SZ7->Z7_TPISEN	:=	'00'	//	Nใo Isento
			End	Case
			//Fim da Altera็ใo de 08/08/2019 por Dario Jr - REDEFINIวรO DO TIPO DE PASSAGEM
			SZ7->Z7_TARIFA 	:= Val(StrTran(aCampos[16],'"','')) //16-"Valor da Tarifa",
			SZ7->Z7_TAXA	:= Val(StrTran(aCampos[17],'"','')) //17-"Valor da Taxa de Embarque",
			SZ7->Z7_SEGURO  := Val(StrTran(aCampos[18],'"','')) //18-"Valor do Seguro",
			//Alterado em 15/12/2016 por Dario Jr - Multiplicar valor 'outros' pela quantidade de passagens, DE: 
			//SZ7->Z7_PEDAGIO := Val(StrTran(aCampos[19],'"',''))	//19-"Valor de Outros",	PARA:
			SZ7->Z7_PEDAGIO := Val(StrTran(aCampos[19],'"','')) * Val(StrTran(aCampos[20],'"',''))	//19-"Valor de Outros",
			SZ7->Z7_QUANT	:= Val(StrTran(aCampos[20],'"','')) //20-"Quantidade de Passagens"
			SZ7->Z7_SIT	    := StrTran(aCampos[21],'"','') //21-"Canc./Normal"
			SZ7->Z7_NDOCPG 	:= StrTran(aCampos[23],'"','') //23-"Documento"
			SZ7->Z7_DESC   	:= Val(StrTran(aCampos[24],'"','')) //24-"Valor de Desconto"
			SZ7->Z7_DATABAS := MsDate() 
			
			// Adicionado por Nicolas Chinellato 22/02/2016
			SZ7->Z7_TPMOV	:= "B"
			SZ7->Z7_HRREG 	:= StrTran(aCampos[11],'"','')
			SZ7->Z7_MODALID	:= "001"
			SZ7->Z7_PSG		:= cPsg
			
			//Alterado em 30/12/2016 por Dario Jr - Ajuste no cแlculo do valor total,
			// considerando que o Pedagio jแ foi multiplicado pela quantidade de passagens, DE: 
			//cTotal := Round(((SZ7->Z7_TARIFA + SZ7->Z7_TAXA + SZ7->Z7_SEGURO + SZ7->Z7_PEDAGIO) * SZ7->Z7_QUANT), 2),	PARA:
			cTotal := Round(((SZ7->Z7_TARIFA + SZ7->Z7_TAXA + SZ7->Z7_SEGURO) * SZ7->Z7_QUANT) + SZ7->Z7_PEDAGIO, 2)
			SZ7->Z7_TOTAL   := cTotal
			SZ7->Z7_TOTPSG 	:= cTotal
			
			//---------
			
			MsUnlock()
									
			Do While ( __lSx8 )
				ConfirmSX8()
			EndDo
			
			//alert("gravou SZ7")

			// Cria documento de saํda
			
			SZ7->(dbSetOrder(1))
			
			If SZ7->(dbSeek(xFilial("SZ7") + _cCod ))
				_nRegImp ++				
				If ! Alltrim(SZ7->Z7_PSG) == "P" .And. Alltrim(SZ7->Z7_SERIE) != "B11"
					//GeraSF2(cSerie + PADL(cNumDe,8,"0"),"SZ7")
					//alert("Inicia NF")
					U_GeraSF2(SZ7->(RecNo()),"SZ7")
					//alert("Gravou NF")
				EndIf		
			Else
				RollbackSx8()
				MsgAlert("Problema na importacao.", cRotina)	
			EndIf
		EndIf
		FT_FSKIP()
	EndDo

	FT_FUSE()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraSF2      บ Autor ณ Bruno Silva        บ Data ณ  18/01/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUnidade  TRS     	   บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRotina automatica para gerar Doc de saida.                  บฑฑ
ฑฑ?       	                                         	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบAnalista  ณ Data	   ณManutencao Efetuada                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบDario Jr  ณ 13/08/2019 ณ Adequa็ใo para gerar todas as notas do        บฑฑ
ฑฑบDario Jr  ณ 13/08/2019 ณ intervalo de bilhetes (Z7_INI -> Z7_FIN)      บฑฑ
ฑฑบ-----------------------------------------------------------------------บฑฑ
ฑฑบ          ณ   /  /     ณ                                               บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function GeraSF2(_nRecno, cTab, lManual)
	Local cNumNF := ""

	//Local cCamp  := IIF(cTab == 'SZ7' , 'Z7', 'Z5' )		 
	
	// Parametros 
	Local cTES		:=	Alltrim(GetMV("MV_SSZTES "))	// "509"
	Local cProduto	:=	Alltrim(GetMV("MV_SSZCODI"))	// "180000001038 " 
	Local cCliente	:=	Alltrim(GetMV("MV_SSZCLIE"))	// "00000001" 
	lOCAL cChvBpe	:=	""
	Private cSerie	:=	""
	Default lManual	:=	.F.
	Default cTab	:=	"SZ7"
	
	// Pergunta de confirmacao caso seja geracao manual
	If lManual
		If ! MsgYesNo("Deseja gerar uma nota para este registro?")
			Return
		EndIf
	EndIf		
			
	dbSelectArea("SF4")
	SF4->(dbSetOrder(1))
	If ! SF4->(dbSeek(xFilial("SF4") + cTES))
		Alert("TES nao encontrada, revise o parametro MV_SSZTES.")
	EndIf
	
	If cTab == "SZ7"
		dbSelectArea("SZ7")
		SZ7->(dbGoTo(_nRecno))
		// Valida se a nota ja foi gerada
		If ! Empty(ALLTRIM(SZ7->(Z7_NOTA + Z7_SERNOTA)))		
			If lManual
				MsgAlert("A nota " + SZ7->(Z7_NOTA + Z7_SERNOTA) + " ja foi gerada para este registro.")
			EndIf
			Return
		EndIf
		//	Alterado em 13/08/2019 por Dario Jr - Importar para o livro fiscal todas as passagens. Para isso, considera se SZ7->Z7_INI	= SZ7->Z7_FIN
		//	Como podemos ter um intervalo entre Z7_INI e Z7_FIN, esse intervalo ้ percorrido e gera um Doc. de Saํda para cada n๚mero do intervalo.
		cSerie := Alltrim(SZ7->Z7_SERIE)
		cChvBpe	:=	SZ7->Z7_CHVBPE
		If	SZ7->Z7_INI	= SZ7->Z7_FIN	
			cNumNF := Alltrim(SZ7->Z7_FIN)
			CRIASF2(_nRecno,cTab,lManual,cCliente,cSerie,cNumNF,cProduto,cTes,cChvBpe)		
		Else
			For n = Val(SZ7->Z7_INI)	To	Val(SZ7->Z7_FIN)
				cNumNF := STRZERO( n,9 )
				CRIASF2(_nRecno,cTab,lManual,cCliente,cSerie,cNumNF,cProduto,cTes,cChvBpe)
			Next
		EndIf
	EndIf
RETURN
/************************************************************************************/
/************************************************************************************/
STATIC FUNCTION CRIASF2(_nRecno,cTab,lManual,cCliente,cSerie,cNumNF,cProduto,cTes,cChvBpe)
	Local aCabec := {}
	Local aPergs := {}
	Local aLinha := {}
	Local aItens := {}
	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.

	dbSelectArea("SF2")
	SF2->(dbSetOrder(1)) // F2_DOC + F2_SERIE	
	
	dbSelectArea("SZ7")
	SZ7->(dbSetOrder(1))
	
	SZ5->(dbSetOrder(1))
		
	//dbSelectArea("SZ0")
	//SZ0->(dbSetOrder(1))
	// Monta vetores da SF2
	aAdd(aCabec,{"F2_TIPO"    , "N"})
	aAdd(aCabec,{"F2_DOC"     , cNumNF })
	aAdd(aCabec,{"F2_SERIE"   , cSerie})
	aAdd(aCabec,{"F2_CLIENTE" , Alltrim(cCliente)})
	aAdd(aCabec,{"F2_TIPOCLI" , "F"}) 
	aAdd(aCabec,{"F2_LOJA"    , "000"})
	aAdd(aCabec,{"F2_COND"    , "001"})
	aAdd(aCabec,{"F2_DUPL"    , cNumNF})
	aAdd(aCabec,{"F2_DESCONT" , 0 })		
	aAdd(aCabec,{"F2_FRETE"   , 0 })
	aAdd(aCabec,{"F2_DESPESA" , 0 })
	aAdd(aCabec,{"F2_SEGURO"  , 0 })
	//	Alterado em 08/08/2019 por Dario Jr - Adequa็ใo da Esp้cie dos Bilhetes de passagem Eletr๔nicos. De:
	//aAdd(aCabec,{"F2_ESPECIE" , "RMD" }). Para:
	aAdd(aCabec,{"F2_ESPECIE" , "BPE" })
	aAdd(aCabec,{"F2_PREFIXO" , cSerie })
	
	aAdd(aLinha,{"D2_ITEM"    , "01",Nil})
	aAdd(aLinha,{"D2_COD"     , Alltrim(cProduto) ,Nil})
	aAdd(aLinha,{"D2_UM"      , "UN",Nil})
	aAdd(aLinha,{"D2_TES"     , Alltrim(cTES),Nil}) 
	aAdd(aLinha,{"D2_CF"      , Alltrim(SF4->F4_CF),Nil})		
			
	// Posiciona no registro criado SZ7
	If cTab == "SZ7"		
		//SZ7->(dbGoTo(_nRecno))
		If ! _nRecno == SZ7->(RecNo())
			MsgAlert("Registro nใo encontrado na tabela de bilhetagem SZ7." ,cRotina)
			Return
		Else
			aAdd(aCabec,{"F2_VALBRUT" , SZ7->Z7_TOTAL})
			aAdd(aCabec,{"F2_VALMERC" , SZ7->Z7_TOTAL})
			aAdd(aCabec,{"F2_EMISSAO" , SZ7->Z7_DATA })
			//	Alterado em 03/09/2019 por Dario Jr. Motivo: Adequa็ใo para BPe:
			aAdd(aCabec,{"F2_CHVNFE" , cChvBpe })
			//Fim da altera็ใo em 03/09/2019 por Dario Jr. Motivo: Adequa็ใo para BPe:
			aAdd(aLinha,{"D2_QUANT"   , SZ7->Z7_QUANT ,Nil})
			aAdd(aLinha,{"D2_PRCVEN"  , SZ7->Z7_TOTAL/SZ7->Z7_QUANT ,Nil})
			aAdd(aLinha,{"D2_TOTAL"   , SZ7->Z7_TOTAL ,Nil})
			
			aAdd(aItens,aLinha)
		EndIf	
	EndIf

	lMsErroAuto := .F.
	lMsHelpAuto := .F.
	
	SF2->(dbGoTop())
	If ! SF2->(dbSeek(xFilial("SF2") + cNumNF + cSerie ))
		MSExecAuto({|x,y,z| mata920(x,y,z)},aCabec,aItens,3) //Inclusao
			
		If lMsErroAuto
			If lManual
				MostraErro()
			EndIf	
			MostraErro("C:\Temp\", "ErroNota-SZ7-"+ cValToChar(SZ7->(RecNo())) +".txt")
			// Grava erro no execauto
			If cTab == "SZ7"
				RecLock("SZ7", .F.)
					SZ7->Z7_PROCESS := "E"				
				MsUnlock()
			Else
				RecLock("SZ5", .F.)
					SZ5->Z5_PROCESS := "E"				
				MsUnlock()
			EndIf	
		Else
			If lManual
				MsgInfo("Nota " + cNumNF + cSerie + " gerada com sucesso.")
			EndIf
			// Grava confirmacao
			If cTab == "SZ7"
				RecLock("SZ7", .F.)
					SZ7->Z7_PROCESS := "S"
					SZ7->Z7_NOTA := cNumNF
					SZ7->Z7_SERNOTA := cSerie
				MsUnlock()			
			EndIf	
			
			// Executa reprocessamento da NF
			aPergs := {}
			//aAdd(aPergs,SZ0->Z0_DATA) //Data Inicial ?
			//aAdd(aPergs,SZ0->Z0_DATA) //Data Final ?
			aAdd(aPergs, 2 )          //Livro de ? 1=Entrada 2=Saida
			aAdd(aPergs,cNumNF)   //da Nota Fiscal ?              
			aAdd(aPergs,cNumNF)   //Ate a Nota Fiscal ?
			aAdd(aPergs,"RMD")        //Serie de ?
			aAdd(aPergs,"RMD")        //Serie ate ?
			aAdd(aPergs,"      ")     //Do Cliente/Forn. ?
			aAdd(aPergs,"ZZZZZZ")     //Ate 0 Cliente/Forn. ?
			aAdd(aPergs,"  ")         //Da Loja ?                     
			aAdd(aPergs,"ZZ")         //Ate a Loja ?
			aAdd(aPergs,cFilAnt)      //Da Filial ?                   
			aAdd(aPergs,cFilAnt)	  //Ate a Filial ?
			aAdd(aPergs,2)            //Utilizar Hist. Oper. Fiscal ? 
			aAdd(aPergs,2)            //Seleciona Filiais ?           
			
			//MATA930(.T.,aPergs)
		EndIf
	ELse
		If cTab == "SZ7"
			RecLock("SZ7", .F.)
				SZ7->Z7_PROCESS := "E"				
			MsUnlock()
		EndIf
	EndIf
	//	Inserido para elimnar o erro: 'Protheus Work area table fill (Max=1024)...'	
	dbCloseArea()
	
Return
/************************************************************************************/
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaArq     บ Autor ณ Bruno Silva        บ Data ณ  18/01/16บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUnidade  TRS     	   บ Contato ณ bruno.fernando@totvs.com.br        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณBusca o arquivo a ser importado                             บฑฑ 
ฑฑ?       	                                         	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Stadtbus                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบAnalista  ณ Data	   ณManutencao Efetuada                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ ฑฑ
ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BuscaArq()
	
	Local cDiret  := GETMV("MV_SARQBIL")
	
	Local aParamBox := {}
	Local cTitulo := "Sele็ใo de arquivo"
	Local aRet := {}
	Local bOk := {|| .T.}
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosx
	Local nPosy
	Local cLoad := ""
	Local lCanSave := .F.
	Local lUserSave := .F.
	Local nX := 0
	Local lValid := .F.
	Local cOpcao := ""
	Local cLayout := ""
	
	//aAdd(aParamBox,{2,"Tipo Importacao:",cArqLog, , ,"AllwaysTrue()",95,.T.,"" ,cDiret, GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY })
	aAdd(aParamBox,{2,"Tipo Importacao","Urbana",{"Urbana","Intermunicipal"},50,"",.F.})
	aAdd(aParamBox,{2,"Layout do Arquivo","Mass",{"Mass","Transdata", "Prodata"},50,"",.F.})  
	aAdd(aParamBox,{6,"Arquivo a importar:",cDiret, , ,"AllwaysTrue()",95,.T.,"Arquivos .TXT | *.TXT | Arquivos .XML | *.XML" ,cDiret, GETF_LOCALHARD + GETF_LOCALFLOPPY /*+ GETF_RETDIRECTORY*/ })
	While ! lValid
		If ParamBox(aParamBox, cTitulo, aRet, bOk, aButtons, lCentered, nPosx,nPosy,, cLoad, lCanSave, lUserSave)
			cOpcao  := Alltrim(aRet[1])
			cLayout := Alltrim(aRet[2])
			cDiret  := Alltrim(aRet[3])	
				
			If  	 (cLayout == "Mass" 	 .And.   (cOpcao == "Intermunicipal" .And. Upper(Right(cDiret, 3)) == "TXT" ) ) ;
				.Or. (cLayout == "Transdata" .And.   (cOpcao == "Urbana" 		 .And. Upper(Right(cDiret, 3)) == "XML" ) ) ;
				.Or. (cLayout == "Prodata"   .And.   (cOpcao == "Urbana" 		 .And. Upper(Right(cDiret, 3)) == "XML" ) )
									
				PUTMV("MV_SARQBIL", cDiret)
				lValid := .T.			
			Else
				MsgAlert("A extensao do arquivo ้ invแlida para o tipo da importa็ใo. Verifique e tente novamente.", cRotina)			
			EndIf
		Else
			cDiret := ""
			lValid := .T.	
		EndIf	
	EndDo

Return {cOpcao,cLayout, cDiret }
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function FB001SZ7()
	 
	Local _cAlias  := "SZ7"
	Local cTitulo := "Bilhetagem Intermunicipal"
	Local cFunExc := "U_RERPA02A()"
	Local cFunAlt := "U_RERPA02B()"
	
	AxCadastro(_cAlias, cTitulo, cFunExc, cFunAlt)

Return

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    FUNวรO: ImpUrbTran 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIวรO: Rotina de importacao de bilhetagem eletronica urbana XML- TRANSDATA 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nํcolas Vartha Chinellato  			DATA:  19/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
/*
	Obs: 
	
	Tag <operacoes> vai vir so uma <operacao> ou mais?

*/
Static Function ImpUrbTran()
	Local aDados	:= {}
	Local aOpera	:= {}
	Local aPassag	:= {}
	Local aPergs	:= {}
	
	// Gerar registros na SE5
	Local nI 		:= 0
	Local lDataSE5	:= .F.
	
	Local cAviso 	:= ""
	Local cBuffer	:= ""
	Local cErro  	:= ""
	Local cCod		:= ""
	
	Local nVtInf	:= 0
	Local nX		:= 0
	Local nY		:= 0
	Local nHdl
	
	Private oXml
	Private oDet
	Private oOper
	Private oPassag
	
	Private _Ret	:= {}
	
	dbSelectArea("SZ0")
	SZ0->(dbSetOrder(1))
	
	dbSelectArea("ST9")
	ST9->(DBOrderNickname("ZCODCAR   "))
	
	If Upper(Right(_cArq, 3) ) <> "XML"
		MsgInfo("Extensใo de arquivo incorreta para o Layout selecionado")
		Return
	EndIf
	
	nHdl := fOpen(_cArq,FO_READ+FO_SHARED)
	
	nTamFile := fSeek(nHdl,0,FS_END)
	fSeek(nHdl,0,FS_SET)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	//fClose(nHdl)

	cAviso := ""
	cErro  := ""

	oXml   := XmlParser(cBuffer,"_",@cAviso,@cErro)
	
	If oXml == Nil
		cAviso := ""
		cErro  := ""
		oXml   := XmlParserFile(cBuffer,"_",@cAviso,@cErro)
	EndIf
	
	oDet := oXml:_btcs:_btc

	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
	
	// Tag BTC
	For nX := 1 To Len(oDet)
		aDados := {}
		aFunc  := {}
		aAdd(aDados, oDet[nX]:_doc:TEXT  	 	)
		aAdd(aDados, oDet[nX]:_matdmtu:TEXT  	)
		
		// Nome do funcionario
		aAdd(aFunc , oDet[nX]:_nome:TEXT  	)
		
		aAdd(aDados, oDet[nX]:_data:TEXT  	 	)
		aAdd(aDados, oDet[nX]:_nome:TEXT  	 	)
		aAdd(aDados, oDet[nX]:_codigoTD:TEXT  	)
		
		aDados[3] := SubStr(aDados[3], 1, 4) + SubStr(aDados[3], 6, 2) + SubStr(aDados[3], 9, 2)
		aDados[3] := SToD(aDados[3])
		
		oOper := oDet[nX]:_operacoes:_operacao
		oOper := IIf(ValType(oOper)=="O", {oOper} ,oOper)
		
		// Tag Opera็๕es
		For nY := 1 to Len(oOper)
			aOpera := {}
			
			aAdd(aOpera, oOper[nY]:_codigoEmpresa:TEXT		)
			aAdd(aOpera, oOper[nY]:_veiculo:TEXT			)
			aAdd(aOpera, oOper[nY]:_linha:TEXT				)
			aAdd(aOpera, oOper[nY]:_roletaInicial:TEXT		)
			aAdd(aOpera, oOper[nY]:_roletaFinal:TEXT		)
			aAdd(aOpera, oOper[nY]:_totalPassageiros:TEXT	)
			aAdd(aOpera, oOper[nY]:_tarifaAtual:TEXT		)
			aAdd(aOpera, oOper[nY]:_Receita:TEXT			)
			
			oPassag := oOper[nY]:_passageiros:_passageiro
			oPassag := IIf(ValType(oPassag)=="O", {oPassag} ,oPassag)
			
			// Tipos de passageiross
			aPassag := {0,0,0,0}
			
			For nZ := 1 to Len(oPassag)				
				If oPassag[nZ]:_tipo:TEXT $ "1|2"
					aPassag[1] += Val( StrTran(oPassag[nZ]:_qtd:TEXT, ",", "." ))
				ElseIf oPassag[nZ]:_tipo:TEXT $ "3"
					aPassag[2] += Val( StrTran(oPassag[nZ]:_qtd:TEXT, ",", "." ))
				ElseIf oPassag[nZ]:_tipo:TEXT $ "5"
					aPassag[3] += Val( StrTran(oPassag[nZ]:_qtd:TEXT, ",", "." ))
				ElseIf oPassag[nZ]:_tipo:TEXT $ "10"
					aPassag[4] += Val( StrTran(oPassag[nZ]:_qtd:TEXT, ",", "." ))
				EndIf
			
			Next nZ
			
			nVtInf := aPassag[1] + aPassag[2]
			
			cCod := GetSxeNum("SZ0","Z0_COD")
			
			RecLock("SZ0", .T.)
			
			SZ0->Z0_FILIAL	:= xFilial("SZ0")
			SZ0->Z0_COD		:= cCod
		
			SZ0->Z0_MAT		:= aDados[2] //fBuscaNome(aFunc[1]) 
			SZ0->Z0_DATA	:= aDados[3]
			
			SZ0->Z0_CARRO	:= fBuscaST9(aOpera[2])
			SZ0->Z0_LINHA	:= fBuscaSZ3(aOpera[3],1)
						
			SZ0->Z0_ROLETAI	:= Val( StrTran(aOpera[4], ",", "." ))
			SZ0->Z0_ROLETAF	:= Val( StrTran(aOpera[5], ",", "." ))
			SZ0->Z0_QTPSG	:= Val( StrTran(aOpera[6], ",", "." ))
			
			// Busca as numera็oes das rotetas na ST9
			ST9->(DBOrderNickname("ZCODCAR   ")) // T9_ZCODCAR
			If ST9->(dbSeek(xFilial("ST9") + aOpera[2]))
			
				// Se houver iferen็a atualiza o campo Z0_DIFROLE 				
				If SZ0->Z0_ROLETAI != ST9->T9_ZROLETA				
					SZ0->Z0_DIFROLE := SZ0->Z0_ROLETAI - ST9->T9_ZROLETA					
				EndIf
			
				//SZ0->Z0_ROLETAI	:= ST9->T9_ZROLETA
				SZ0->Z0_ROLETAF	:= SZ0->Z0_ROLETAI + SZ0->Z0_QTPSG
				RecLock("ST9",.F.)
				ST9->T9_ZROLETA := SZ0->Z0_ROLETAF
				MsUnlock()
			EndIf	
						
			SZ0->Z0_VLPSG	:= Val( StrTran(aOpera[7], ",", "." ))
			SZ0->Z0_VLRARR	:= Val( StrTran(aOpera[8], ",", "." ))
			SZ0->Z0_VLRCAIX := Val( StrTran(aOpera[8], ",", "." ))
			
			SZ0->Z0_VTINFOR	:= nVtInf
			SZ0->Z0_VT_ELET	:= aPassag[1]
			SZ0->Z0_PE_ELET	:= aPassag[2]
			SZ0->Z0_ISENTOS	:= aPassag[3]
			SZ0->Z0_ID_100X	:= aPassag[4]
			
			SZ0->Z0_DTCONF	:= MsDate()
									
			SZ0->Z0_PROCESS	:= "N"
			//	--------------------------------------------------------------------------------
			//	Alterado em 28/11/18 por Dario Jr - preencher campo 'Z0_TLINHA'		
			SZ0->Z0_TLINHA	:=	fBuscaSZ3(aOpera[3],2)
			//	--------------------------------------------------------------------------------
			MsUnlock()
			
			ConfirmSX8()
			
			SZ0->(dbSetOrder(1))
			
			If SZ0->(dbSeek(xFilial("SZ0") + cCod ))
				nRec := SZ0->(RecNo())
				
				// Chama tela adicional para usuแrio informar dados
				//If DadosAdi(nRec) // Se verdadeiro o usuแrio cancelou a opera็ใo
				//	Return
				//EndIf
				
				SZ0->(dbGoTo(nRec))
				
				If Len(aDadosSE5) == 0
					aAdd(aDadosSE5, { DToS(SZ0->Z0_DATA), SZ0->Z0_VLRARR})
				Else
					For nI := 1 to Len(aDadosSE5)
						lDataSE5 := .T.
					
						If DToS(SZ0->Z0_DATA) == aDadosSE5[nI][1]
							lDataSE5 := .F.
							
							aDadosSE5[nI][2] += SZ0->Z0_VLRARR
						EndIf
					
					Next nI
					
					If lDataSE5
						aAdd(aDadosSE5, { DToS(SZ0->Z0_DATA), SZ0->Z0_VLRARR})
					EndIf
				EndIf
				
				_nRegImp ++			
			Else
				RollbackSx8()
				MsgAlert("Problema na importacao.", cRotina)
			EndIf		
		Next nY		
	Next nX
	//	--------------------------------------------------------------------------------
	//	Alterado em 28/11/18 por Dario Jr - Remover o arquivo tratado, para pasta 'processados'
	cNRedFil	:=	''
	Do Case
	 	Case	AllTrim(SM0->M0_CODFIL)	=	'010107'
	 		cNRedFil := 'Rosario_do_Sul'
	 	Case	AllTrim(SM0->M0_CODFIL)	=	'010109'
	 		cNRedFil := 'Luis_E_Magalhaes'
	 	Case	AllTrim(SM0->M0_CODFIL)	=	'010110'
	 		cNRedFil := 'Teutonia'
	End Case
	cDirDest	:=	CRIAPASTA('\TRANSDATA.BTC\PROCESSADOS\')
	cDirDest	:=	CRIAPASTA('\TRANSDATA.BTC\PROCESSADOS\' + Upper(cNRedFil) + '\')
	//	INSERE ARQUIVO NA PASTA DE DESTINO
	nHand	:=	FCreate( cDirDest )
	If	nHand	<>	-1
		FWrite(nHdl,@cBuffer,nTamFile)
		FClose( nHand )
		FErase( _cArq )
	EndIf
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	//	--------------------------------------------------------------------------------
Return 

// -- Busca codigo da matricula
Static Function fBuscaNome(cNomeFunc)

	Local cCodMat := ""	
	
	dbSelectArea("SRA")
	SRA->(dbSetOrder(3))
	//alert(cNomeFunc)
	If SRA->(dbSeek(xFilial("SRA") + cNomeFunc ))		
		cCodMat := Alltrim(SRA->RA_MAT)
		//alert(cCodMat) 		
	EndIf

Return cCodMat
//////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function DadosAdi(nRec)								
	Local aField	:= {}     
	Local aFolder	:= {}  
	Local aCpoEnch	:= {}
	Local aAlterEnch := {"Z0_KMINI", "Z0_KMFIM", "Z0_VLRARR"} 	//habilita estes campos para edi็ใo
	Local aPos 		:= {000,000,400,600} //posi็ใo da enchoice na tela
	Local cCmp		:= "Z0_VLRARR"
	Local cCampo	:= ""
	Local cCmps		:= ""
	Local nCount	:= 0
	Local nOpc		:= 4
	Local lMemoria 	:= .F.  
	Local lRet		:= .F.
	Local oDlg
	Local oEnch    
	
	Private Inclui	:= .F.
	
	// Campos a aparecerem na tela
	cCmps	+= "Z0_FILIAL|Z0_COD|Z0_MAT|Z0_DMAT|Z0_DATA|Z0_LINHA|Z0_CARRO|Z0_DLINHA|Z0_QTPSG|Z0_ROLETAI|Z0_ROLETAF|Z0_VLPSG|"
	cCmps	+= "Z0_VTINFOR|Z0_VT_ELET|Z0_PE_ELET|Z0_ID_100X|Z0_ISENTOS|Z0_DTCONF|Z0_VLRCAIX|Z0_KMINI|Z0_KMFIM|"
	
	/*Estrutura do vetor aField	
	[01] - Titulo	[02] - campo	[03] - Tipo			[04] - Tamanho	[05] - Decimal	
	[06] - Picture	[07] - Valid	[08] - Obrigat		[09] - Nivel	[10]- Inicializador Padrใo	
	[11]- F3        [12]- when		[13]- visual		[14]- chave		[15]- box	
	[16]- folder	[17]- nao alteravel	[18]- pictvar	[19]- gatilho*/       

	DbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZ0"))

	While !Eof() .And. SX3->X3_ARQUIVO == "SZ0"	
		If !(SX3->X3_CAMPO $ cCmps + "Z0_VLRARR") .And. X3Uso(SX3->X3_USADO)		
			aAdd(aCpoEnch,SX3->X3_CAMPO)	
		EndIf            	
		// Exemplo da estrutura do array aField	
		// aAdd(aField, {"Codigo", "A1_COD", "C", 6, 0, "@!", 'IIF(Empty(M->A1_LOJA),.T.,ExistChav("SA1",M->A1_COD+M->A1_LOJA,,"EXISTCLI"))', .F., 1, "", "", "", .F., .F., "", 1, .F., "", "S"})	
		If Alltrim(SX3->X3_CAMPO) == "Z0_VLRARR"
			cCampo := X3TITULO()
		EndIf
		
		If Alltrim(SX3->X3_CAMPO) $ cCmps
			aAdd(aField, {	X3TITULO(),;
							SX3->X3_CAMPO,;
							SX3->X3_TIPO,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_PICTURE,;	
							SX3->X3_VALID,; 	
							.F.,;			
							SX3->X3_NIVEL,;	
							SX3->X3_RELACAO,;
							SX3->X3_F3,;		
							SX3->X3_WHEN,;		
							.F.,;		
							.F.,;		
							SX3->X3_CBOX,;	
							Val(SX3->X3_FOLDER),;
							.F.,;		
							SX3->X3_PICTVAR,;
							SX3->X3_TRIGGER  })
		EndIf
		
		If Alltrim(SX3->X3_CAMPO) == "Z0_VLRCAIX"
			aAdd(aField, {	X3TITULO(),;
							SX3->X3_CAMPO,;
							SX3->X3_TIPO,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_PICTURE,;	
							SX3->X3_VALID,; 	
							.F.,;			
							SX3->X3_NIVEL,;	
							SX3->X3_RELACAO,;
							SX3->X3_F3,;		
							SX3->X3_WHEN,;		
							.F.,;		
							.F.,;		
							SX3->X3_CBOX,;	
							Val(SX3->X3_FOLDER),;
							.F.,;		
							SX3->X3_PICTVAR,;
							SX3->X3_TRIGGER  })
		EndIf	
		
		SX3->(dbSkip())
	EndDo 
	
	// Gambi, ignorar (tem q ter como ํndice o lugar do campo Z0_VLRCAIX)
	aField[22][1] := cCampo
	aField[22][2] := cCmp
	
	dbSelectArea("SZ0")
	RegToMemory("SZ0", .F.)

	DEFINE MSDIALOG oDlg TITLE "Complemento Bilhetagem URBANA" FROM 0,0 TO 380,600 PIXEL 
	oDlg:lMaximized := .F.
  
	//exemplo de utiliza็ใo da enchoice lendo as informa็๕es do SX3 - quando a variแvel lSX3 for .T.     
	oEnch := MsmGet():New("SZ0", nRec/*nReg*/,nOpc,/*aCRA*/,/*cLetras*/,/*cTexto*/,aCpoEnch,aPos,aAlterEnch,;
			 /*nModelo*/,/*nColMens*/,/*cMensagem*/, /*cTudoOk*/,oDlg,/*lF3*/,lMemoria,/*lColumn*/ ,;  
			 /*caTela*/,/*lNoFolder*/,/*lProperty*/,aField,/*aFolder*/,/*lCreate*/,; 
			 /*lNoMDIStretch*/,/*cTela*/, .T.)    

	//oEnchBox := MsmGet():New( cAlias1 /*cAlias*/, nReg /*nReg*/, nOpc /*nOpc*/, /*uPar4*/, /*uPar5*/, /*uPar6*/ , _aCpoOk /*aAcho*/,;
	//   aCoord /*aPos*/, _aAlterOk /*aCpos*/, 3 /*nModelo*/, /*uPar11*/, /*uPar12*/, /*uPar13*/, oDlg1 /*oWnd*/, .F. /*lF3*/, .T. /*lMemoria*/,;
	//  /*lColumn*/, /*caTela*/, /*lNoFolder*/, /*lProperty*/, /*aField*/, /*aFolder*/, /*lCreate*/, .F. /*lNoMDIStretch*/, /*uPar25*/ )			 

	oEnch:oBox:align := CONTROL_ALIGN_ALLCLIENT

	ACTIVATE MSDIALOG oDlg CENTER ;
	ON INIT EnchoiceBar(oDlg,{|| u_GrvDadAd(nRec),oDlg:End()},{|| lRet := .T.,u_DelSZ0(nRec), oDlg:End()})

Return(lRet)

///////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function DelSZ0(nRec)
	RecLock("SZ0", .F.)
	dbDelete()
	MsUnlock()
Return

////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function GrvDadAd(nRec)

	RecLock("SZ0", .F.)
	
	SZ0->Z0_VLRARR	:= M->Z0_VLRARR
	SZ0->Z0_KMINI	:= M->Z0_KMINI
	SZ0->Z0_KMFIM	:= M->Z0_KMFIM
	SZ0->Z0_DIFVLR	:= M->Z0_VLRARR - M->Z0_VLRCAIX
	MsUnlock()

Return 

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    FUNวรO: ImpUrbPro 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIวรO: Rotina de importacao de bilhetagem eletronica urbana XML- Prodata 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nํcolas Vartha Chinellato  			DATA:  19/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

Static Function ImpUrbPro()
	Local aVeic		:= {}
	Local aArq		:= {}
	Local aPsg		:= {}
	
	// Gerar registros na SE5
	Local nI 		:= 0
	Local lDataSE5	:= .F.

	Local cAviso 	:= ""
	Local cBuffer	:= ""
	Local cErro  	:= ""
	Local cCod		:= ""
	Local cMat		:= ""
	Local nHdl
	
	Local i		:= 0
	Local j		:= 0
	Local k		:= 0
	Local l		:= 0
	
	Private oXml
	Private oVeic	// GroupLevel2 Informa็๕es do Veํculo, e cobrador
	Private oArq	// GroupLevel3 Informa็๕es do arquivo
	Private oPsg	// GroupLevel4 Informa็๕es das passagens
	Private oText
	Private oField
	
	nHdl := fOpen(_cArq,FO_READ+FO_SHARED)
	
	nTamFile := fSeek(nHdl,0,FS_END)
	fSeek(nHdl,0,FS_SET)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)

	cAviso := ""
	cErro  := ""

	oXml   := XmlParser(cBuffer,"_",@cAviso,@cErro)
	
	If oXml == Nil
		cAviso := ""
		cErro  := ""
		oXml   := XmlParserFile(cBuffer,"_",@cAviso,@cErro)
	EndIf
	
	oVeic := oXml:_CrystalReport:_Group:_Group // xml tag GroupLevel2
	oVeic := IIf(ValType(oVeic)=="O", {oVeic} ,oVeic)
	
	For i := 1 to Len(oVeic)
		aVeic := {}

		oField := oVeic[i]:_GroupHeader:_Section:_Field // campos do cabe็alho GroupLevel2
		oField := IIf(ValType(oField)=="O", {oField} ,oField)
		
		//Adiciona os dados do cabe็alho
		aAdd(aVeic, oField[1]:_Value:TEXT)
		aAdd(aVeic, oField[6]:_Value:TEXT)
		aAdd(aVeic, oField[9]:_Value:TEXT)
		
		//oField := oVeic[i]:_GroupFooter:_Section:_Field // campos do rodap้ GroupLevel2
		//oField := IIf(ValType(oField)=="O", {oField} ,oField)		
		
		// Trata os valores
		aVeic[1] := fBuscaST9(aVeic[1])
		aVeic[2] := SubStr(aVeic[2], 1, 4) + SubStr(aVeic[2], 6, 2) + SubStr(aVeic[2], 9, 2)
		aVeic[2] := SToD(aVeic[2])
		
		oArq := oVeic[i]:_Group	// xml tag GroupLevel3
		oArq := IIf(ValType(oArq)=="O", {oArq} ,oArq)
		
		For j := 1 to Len(oArq)
			aArq := {}
			
			oField := oArq[j]:_GroupHeader:_Section:_Field // campos cabe็alho do GroupLevel3
			oField := IIf(ValType(oField)=="O", {oField} ,oField)
			
			//Adiciona os dados do cabe็alho
			aAdd(aArq, oField[1]:_Value:TEXT)	// Linha
			
			oField := oArq[j]:_GroupFooter:_Section:_Field // campos rodap้ do GroupLevel3
			oField := IIf(ValType(oField)=="O", {oField} ,oField)
			
			//Adiciona os dados do rodap้
			aAdd(aArq, Val(oField[1]:_Value:TEXT) )	// Qtd total de passagens
			
			// Trata os valores
			aArq[1] := fBuscaSZ3(aArq[1],1)
			
			oPsg := oArq[j]:_Group	// xml tag GroupLevel4
			oPsg := IIf(ValType(oPsg)=="O", {oPsg} ,oPsg)
			
			aPsg := {0,0,0,0}
			
			For k := 1 to Len(oPsg)
				oField := oPsg[k]:_GroupFooter:_Section:_Field // campos do GroupLevel4
				oField := IIf(ValType(oField)=="O", {oField} ,oField)

				cField := AllTrim(oField[1]:_Value:TEXT)
				
				If cField == "BOTOEIRAS"
					aPsg[1] += Val(oField[4]:_Value:TEXT)
				ElseIf cField == "ESCOLAR"
					aPsg[2] += Val(oField[3]:_Value:TEXT)
				ElseIf cField == "IDOSO"
					aPsg[3] += Val(oField[3]:_Value:TEXT)
				ElseIf "COMUM" $ cField .Or. "VALE" $ cField
					aPsg[4] += Val(oField[3]:_Value:TEXT)
				EndIf
				
			Next k
			
			// Gera SZ0
			cCod := GetSxeNum("SZ0","Z0_COD") 
			
			cMat := fBuscaSRA(aVeic[3])
			
			RecLock("SZ0", .T.)
			
			SZ0->Z0_FILIAL	:= xFilial("SZ0")
			SZ0->Z0_COD		:= cCod
			
			SZ0->Z0_CARRO	:= aVeic[1]
			SZ0->Z0_DATA	:= aVeic[2]
			
			SZ0->Z0_MAT		:= cMat	
			
			SZ0->Z0_LINHA	:= aArq[1]
			SZ0->Z0_QTPSG	:= aArq[2]
			
			SZ0->Z0_VLRARR	:= aPsg[1]
			SZ0->Z0_VLRCAIX := aPsg[1]
			SZ0->Z0_PE_ELET := aPsg[2]
			SZ0->Z0_ISENTOS := aPsg[3]
			SZ0->Z0_VT_ELET	:= aPsg[4]
			
			SZ0->Z0_VTINFOR := aPsg[2] + aPsg[4]
			
			SZ0->Z0_PROCESS	:= "N"
			
			MsUnlock()
			
			ConfirmSX8()
			
			SZ0->(dbSetOrder(1))
			
			If SZ0->(dbSeek(xFilial("SZ0") + cCod ))
				nRec := SZ0->(RecNo())
				
				// Chama tela adicional para usuแrio informar dados
				//If DadosAdi(nRec) // Se verdadeiro o usuแrio cancelou a opera็ใo
				//	Return
				//EndIf
				
				SZ0->(dbGoTo(nRec))
				
				If Len(aDadosSE5) == 0
					aAdd(aDadosSE5, { DToS(SZ0->Z0_DATA), SZ0->Z0_VLRARR})
				Else
					For nI := 1 to Len(aDadosSE5)
						lDataSE5 := .T.
					
						If DToS(SZ0->Z0_DATA) == aDadosSE5[nI][1]
							lDataSE5 := .F.
							
							aDadosSE5[nI][2] += SZ0->Z0_VLRARR
						EndIf
					
					Next nI
					
					If lDataSE5
						aAdd(aDadosSE5, { DToS(SZ0->Z0_DATA), SZ0->Z0_VLRARR})
					EndIf
				EndIf
					
				_nRegImp ++			
			Else
				MsgAlert("Problema na importacao.", cRotina)	
			EndIf
			
		Next j
		
	Next i
	
Return 

/*
Static Function GeraSE5(aDados)
	Local aArea 	:= GetArea()
	Local aDadosSE5	:= {}
	
	Local cCodBco	:= "CX1"
	Local cAgencia	:= "00001"
	Local cNumConta	:= fBuscarSA6(cCodBco + cAgencia)
	
	Local i 		:= 0
	
	dbSelectArea("SE5")
	SE5->(dbSetOrder(1))
	
	dbSelectArea("SZ0")
	SZ0->(dbSetOrder(1))
	
	For i := 1 to Len(aDados)
		RecLock("SE5", .T.)
		
		SE5->E5_FILIAL	:= xFilial("SE5")
		SE5->E5_MOEDA	:= "M1"
		SE5->E5_VALOR	:= aDados[i][2]
		SE5->E5_NATUREZ	:= "E0110101"
		SE5->E5_DATA	:= SToD(aDados[i][1])
		
		SE5->E5_BANCO	:= cCodBco
		SE5->E5_AGENCIA	:= cAgencia
		SE5->E5_CONTA	:= cNumConta					
				
		MsUnlock()
	Next i
	
Return
*/

// Busca Carro
Static Function fBuscaST9(cIndice)
	Local cRet := ""
	
	dbSelectArea("ST9")	
	//ST9->(dbSetOrder(18))
	ST9->(DBOrderNickname("ZCODCAR   "))
	If ST9->(MsSeek(xFilial("ST9") + cIndice))
		cRet := ST9->T9_CODBEM
	EndIf
	
Return cRet

// Busca Linha
Static Function fBuscaSZ3(cIndice,nTipoRet)
	Local cRet := ""
	
	dbSelectArea("SZ3")
	SZ3->(dbSetOrder(3))

	If SZ3->(MsSeek(xFilial("SZ3") + cIndice))
		If nTipoRet = 1
			cRet := SZ3->Z3_COD
		Elseif	nTipoRet = 2
			Do Case
				Case	SZ3->Z3_TIPO	=	'U'
					cRet := '1'	//	Urbano
				Case	SZ3->Z3_TIPO	=	'E'
					cRet := '2'	//	Rural
				Case	SZ3->Z3_TIPO	=	'R'
					cRet := '3'	//	Especial
			EndCase
		EndIf
	EndIf
	
Return cRet

// Busca Matrํcula
Static Function fBuscaSRA(cIndice)
	Local cRet := ""
	
	dbSelectArea("SRA")
	SRA->(dbSetOrder(3))
	
	If SRA->(MsSeek(xFilial("SRA") + cIndice))
		cRet := SRA->RA_MAT
	EndIf
	
Return cRet

Static Function fBuscarSA6(cIndice)
	Local cRet 	:= ""
	
	dbSelectArea("SA6")
	SA6->(dbSetOrder(1))
	
	If SA6->(MsSeek(xFilial("SA6") + cIndice))
		cRet := SA6->A6_NUMCON
	EndIf	
Return cRet
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function fImpSZ0()
	Local cQryUp	:= ""
	Local cQuery	:= ""
	Local cEnter 	:= CHR(13) + CHR(10)
	Local cInconsis	:= "N"
	Local nCntFor	:= 0
	
	cQuery += " SELECT * " + cEnter
	cQuery += " FROM " + RetSQLName("SZ0") + " SZ0 " + cEnter
	cQuery += " WHERE Z0_PROCESS = 'N' " + cEnter
	cQuery += "   AND D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND Z0_FILIAL = '" + xFilial("SZ5") + "' " + cEnter
	cQuery += " ORDER BY Z0_CARRO, Z0_ROLETAI " + cEnter
	
	cQryUp += " UPDATE " + RetSQLName("SZ0") + " " + cEnter
	cQryUp += "    SET Z0_PROCESS = 'S' "  + cEnter
	cQryUp += "  WHERE Z0_PROCESS = 'N' "  + cEnter
	cQryUp += "    AND D_E_L_E_T_ <> '*' " + cEnter
	
	MemoWrite("C:\Temp\FB101FAT.txt"  , cQuery)
	MemoWrite("C:\Temp\FB101FATUP.txt", cQryUp)
	
	TcQuery cQuery New ALIAS "_TRB"
	
	If SX3->(dbSeek("SZ0"))
		While(SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "SZ0") 
			If SX3->X3_TIPO == "D"
				TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
			End
			SX3->(dbSkip())
		EndDo
	EndIf
	
	dbSelectArea("SZ5")
	
	//U_sHOWtRB("_TRB")
	_TRB->(dbGoTop())
	
	While !_TRB->(EoF())
		cInconsis := "N"
		
		SZ5->(dbSetOrder(8))
		
		//If SZ5->(MsSeek( xFilial("SZ5") + _TRB->Z0_CARRO ) )
		//If dbSeek(xFilial("SZ5") + DtoS(_TRB->Z0_DATA) + _TRB->Z0_CARRO + STR(_TRB->Z0_ROLETAI,10,0))
		
		//	--------------------------------------------------------------------------------
		//	Alterado em 24/11/18 por Dario Jr - Objetivo: otimiza็ใo (demorava para abrir a janela de lan็amentos da tabela SZ5
		cQry := ""
		cQry := " SELECT TOP 1 Z5_ROLETAF "
		cQry += " FROM "+ RetSQLName("SZ5") +" SZ5 "
		cQry += " WHERE SZ5.D_E_L_E_T_ = '' "
		cQry += " AND Z5_FILIAL = '" + xFilial("SZ5") + "' "
		//cQry += " AND Z5_DATA = '" + DtoS(_TRB->Z0_DATA) + "' "
		cQry += " AND Z5_CARRO = '" + _TRB->Z0_CARRO + "' "
		cQry += " AND Z5_ROLETAI = '" + STR(_TRB->Z0_ROLETAI,10,0) + "' "
		cQry += " ORDER BY Z5_DATA,Z5_CARRO,Z5_ROLETAI DESC "
		aQry := {}
		aQry := U_Qry2Array(cQry)
		If Len(aQry) <> 0		
		

			If aQry[ 1,1 ] <> SZ5->Z5_ROLETAF
				cInconsis := "S"
			EndIf
			
			/*
			// Encontra o ๚ltimo registro ordenado da Linha
			While SZ5->Z5_CARRO == _TRB->Z0_CARRO .And. !SZ5->(EoF())
				SZ5->(dbSkip())
			EndDo			
			SZ5->(dbSkip(-1))
			// ----------------
			
			If _TRB->Z0_ROLETAI <> SZ5->Z5_ROLETAF
				cInconsis := "S"
			EndIf
			*/

			
		EndIf
		//	--------------------------------------------------------------------------------
		//	Alterado em 24/11/18 por Dario Jr - Objetivo: impedir duplicidade na tabela SZ5
		cQry := ""
		cQry := " SELECT SZ5.R_E_C_N_O_ "
		cQry += " FROM "+ RetSQLName("SZ5") +" SZ5 "
		cQry += " WHERE SZ5.D_E_L_E_T_ = '' "
		cQry += " AND Z5_FILIAL = '" + xFilial("SZ5") + "' "
		cQry += " AND Z5_DATA = '" + DtoS(_TRB->Z0_DATA) + "' "
		cQry += " AND Z5_CARRO = '" + _TRB->Z0_CARRO + "' "
		cQry += " AND Z5_ROLETAI = '" + STR(_TRB->Z0_ROLETAI,10,0) + "' "
		cQry += " ORDER BY Z5_COD "
		aQry := {}
		aQry := U_Qry2Array(cQry)
		If Len(aQry) = 0

		//dbSelectArea("SZ5")
		//dbSetOrder(8)
		//dbGotop()		
		//If !dbSeek(xFilial("SZ5") + DtoS(_TRB->Z0_DATA) + _TRB->Z0_CARRO + STR(_TRB->Z0_ROLETAI,10,0))
		
		
			//	-------
			RecLock("SZ5", .T.)
			
				// Percorre todos os campos da tabela SZ0
				For nCntFor := 1 To SZ5->(FCount())
				
					// Alimenta o campo da SZ0 com o respectivo da TRB
					If ( SZ5->(FieldName(nCntFor))== "Z5_FILIAL")
						&("SZ5->" + SZ5->(FieldName(nCntFor))) := xFilial("SZ5")
					ElseIf ( SZ5->(FieldName(nCntFor))== "Z5_INCO")
						&("SZ5->" + SZ5->(FieldName(nCntFor))) := cInconsis
					Else						
						If SZ0->(FieldPos(&("'"+"Z0"+ SubStr( (SZ5->(FieldName(nCntFor))), 3)+"'"))) > 0 // Verifico se o respectivo campo existe na SZ0
							If !Empty(&("_TRB->Z0" + SubStr( (SZ5->(FieldName(nCntFor))), 3)))
								&("SZ5->" + SZ5->(FieldName(nCntFor))) := &("_TRB->Z0" + SubStr( (SZ5->(FieldName(nCntFor))), 3))				
							EndIf
						EndIf	
					EndIf					
				Next nCntFor						
			MsUnlock()
			//	-------
		Else
			MSGINFO("Registro existente no Banco de Dados: "			+	CRLF	+	;
					"Data: "			+	DtoC(_TRB->Z0_DATA) 		+	CRLF	+	;
					"Carro: " 			+	_TRB->Z0_CARRO 				+ 	CRLF	+	;
					"Roleta Inicial: "	+	STR(_TRB->Z0_ROLETAI,10,0)					,	"IMPORTAวรO NรO EFETUADA"	)
			_nRegImp	:=	_nRegImp - 1
		EndIf
		//	--------------------------------------------------------------------------------
		_TRB->(dbSkip())
	EndDo
	
	TCSQLExec (cQryUp)
	
Return
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// -- Gera NF dos itens da SZ7
User Function GerLivSZ7()
	Local cQry
	Local nI
	Local aSZ7
	 	 	 
	cQry := " SELECT SZ7.R_E_C_N_O_ "
 	cQry += " FROM "+ RetSQLName("SZ7") +" SZ7 "
 	cQry += " WHERE SZ7.D_E_L_E_T_ = '' "
 	cQry += " AND Z7_PROCESS <> 'S' "
 	cQry += " AND Z7_NOTA + Z7_SERNOTA = '' "
 	cQry += " AND Z7_DATA BETWEEN '20160701' AND '20160731' " 	
 	cQry += " AND Z7_PROCESS <> 'E' "
 	cQry += " AND ((Z7_PSG = 'P' AND Z7_SERIE = 'B11') OR Z7_PSG = 'R') "
 	cQry += " ORDER BY Z7_COD " 	 	
 	
 	/*
 	SELECT * --SZ7.R_E_C_N_O_, Z7_COD
	FROM SZ7010 SZ7
	WHERE SZ7.D_E_L_E_T_ = ''
	AND Z7_PROCESS <> 'S'
	AND Z7_NOTA + Z7_SERNOTA = ''
	AND Z7_DATA BETWEEN '20160401' AND '20160430'
	AND ((Z7_PSG = 'P' AND Z7_SERIE = 'B11') OR Z7_PSG = 'R')
	*/
	 
 	aSZ7 := U_Qry2Array(cQry)
 	If Len(aSZ7) > 0 .and. MsgYesNo("Processar "+ cValToChar(Len(aSZ7)) + " registros?")
 		For nI := 1 To Len(aSZ7)
 			U_GeraSF2(aSZ7[nI,1],"SZ7", .F.)
 		Next
 	EndIf
 	
 	MsgInfo("Processo Finalizado.")
	
Return

// -- Gera array contendo as data e valores acumulados por dia e chama U_GeraSE1 
//    que recebe esses valores e gera o titulo a receber
User Function GerSE1SZ5()
	Local cQry
	Local nI
	Local nX
	Local aSZ5
	Local cEnt := CHR(13) + CHR(10) 		
	
	For nX := 1 To Len(aDadosSE5) 	
	 	 	 
		cQry := " SELECT DISTINCT(Z5_DATA) AS DATA, SUM(Z5_VLRARR) AS VALOR " + cEnt
	 	cQry += " FROM "+ RetSQLName("SZ5") +" SZ5 "  + cEnt
	 	cQry += " WHERE SZ5.D_E_L_E_T_ = '' " + cEnt
	 	cQry += " AND Z5_FILIAL = '"+ xFilial("SZ5") +"' "  + cEnt
	 	cQry += " AND Z5_PROCESS <> 'S' "  + cEnt
	 	cQry += " AND Z5_NOTA + Z5_SERNOTA = '' "  + cEnt
	 	//cQry += " AND Z5_DATA BETWEEN '20160501' AND '20160531' "  + cEnt
	 	cQry += " AND Z5_DATA BETWEEN '"+ aDadosSE5[nX][1] +"' AND '"+ aDadosSE5[nX][1] +"' "  + cEnt 	 	
	 	cQry += " AND Z5_PROCESS <> 'E' " + cEnt
	 	cQry += " GROUP BY Z5_DATA,Z5_NOTA, Z5_SERNOTA " + cEnt
		cQry += " ORDER by Z5_DATA " + cEnt 	
	 	
	 	MemoWrite("C:\Temp\GerSE1SZ5.txt", cQry)
	 	aSZ5 := U_Qry2Array(cQry)
	 	
	 	If Len(aSZ5) > 0// .and. MsgYesNo("Processar "+ cValToChar(Len(aSZ5)) + " registros?")
	 		For nI := 1 To Len(aSZ5) 			
	 			// tirar comentarios U_GeraSE1(STOD(aSZ5[nI,1]),aSZ5[nI,2], .F.) 		 		
	 		Next
	 	EndIf
 	Next
 	
 	//MsgInfo("Processo finalizado.")
	
Return
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
// Gera registro na SE1
User Function GeraSE1(sData, nValor, lManual)
	
	Local aArray := {} 
	Local cRotina := "Gera SE1 - SZ5"
	Local cQry
	Local cQryUp
	Local cEnt := CHR(13) + CHR(10) 
	Local aVal
	
	Private lMsErroAuto := .F.
	Default lManual := .F.
	Default nValor := 0
	
	//Alert(ValType(sData))
	
	If nValor == 0	
		// Gera o valor do dia
		nValor := 0
		cQry := " SELECT SUM(Z5_VLRARR) AS VALOR " + cEnt
	 	cQry += " FROM " + RetSQLName("SZ5") + " SZ5 "  + cEnt
	 	cQry += " WHERE SZ5.D_E_L_E_T_ = '' " + cEnt
	 	cQry += " AND Z5_FILIAL = '" + xFilial("SZ5") + "' "  + cEnt
	 	//cQry += " AND Z5_PROCESS <> 'S' "  + cEnt
	 	//cQry += " AND Z5_NOTA + Z5_SERNOTA = '' "  + cEnt
	 	cQry += " AND Z5_DATA = '" + DTOS(sData) +"' "  + cEnt 	
	 	cQry += " AND Z5_PROCESS <> 'E' " + cEnt	 	
	 	MemoWrite("C:\Temp\GeraSE1Valor.txt", cQry)
 		aVal := U_Qry2Array(cQry)
 		If Len(aVal) > 0
 			nValor := aVal[1,1]
 		Endif	
	Endif
	
	cNumSE1  := DTOS(sData)
	cNumSE1  := SubStr(cNumSE1,7,2) + SubStr(cNumSE1,5,2) + SubStr(cNumSE1,1,4) // DDMMAAAA
	cPrefSE1 := "BIL"
			
	dbSelectArea("SE1")
	SE1->(dbSetOrder(1))
	If ! SE1->(dbSeek(xFilial("SE1") + cPrefSE1 + cNumSE1 ))
				
		aArray := { { "E1_PREFIXO"  , cPrefSE1      , NIL },;
		            { "E1_NUM"      , cNumSE1       , NIL },;
		            { "E1_TIPO"     , "BIL"         , NIL },;
		            { "E1_NATUREZ"  , "E0110101"    , NIL },;
		            { "E1_CLIENTE"  , "000001  "    , NIL },;
		            { "E1_LOJA"     , "01  "        , NIL },;
		            { "E1_EMISSAO"  , sData         , NIL },;
		            { "E1_EMIS1"    , sData         , NIL },;
		            { "E1_VENCTO"   , sData         , NIL },;
		            { "E1_VENCREA"  , sData         , NIL },;
		            { "E1_VALOR"    , nValor        , NIL } }
			     		
			     	/*       
			          •	E1_NUM = Z5_DATA (DDMMAAAA);
					•	E1_TIPO = “BIL”
					•	E1_EMISSAO = Z5_DATA
						E1_EMIS1= Data da emissใo Z5_DATA;
					•	E1_VENCTO = Data da emissใo Z5_DATA;
					•	E1_VENCREA = Data da emissใo Z5_DATA;
					•	E1_CLIENTE = “000001”;
					•	E1_LOJA = “01”;
					•	E1_VALOR = Valor somat๓rio do dia das passagens Z5_VLRARR;
					•	E1_NATUREZ = “E0110101”;
					*/
			     		 
		MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)  // 3 - Inclusao, 4 - Altera็ใo, 5 - Exclusใo
			 	 
		If lMsErroAuto
			MsgAlert("Erro na gera็ใo do tํtulo n๚mero "+ cNumSE1 + ", prefixo "+ cPrefSE1 + ". Verifique a tela a seguir:" ,cRotina)	
			MostraErro()
			// RecLock("SZ5",.F.)
			// SZ5->Z5_PROCESS := "E"					
			// MsUnlock()
		Else		    
		    // Atualiza registro na SZ5		  
		    cQryUp := " UPDATE "+ RetSQLName("SZ5") +" SET " + cEnt
			cQryUp += " Z5_NOTA  = '"+ cNumSE1 +"', " + cEnt
			cQryUp += " Z5_SERNOTA = '"+ cPrefSE1 +"', " + cEnt
			cQryUp += " Z5_PROCESS = 'S' " + cEnt
			cQryUp += " WHERE D_E_L_E_T_ = '' " + cEnt
			cQryUp += " AND Z5_DATA = '"+ DTOS(sData) +"' " + cEnt
			cQryUp += " AND Z5_FILIAL = '"+ xFilial("SZ5") +"' " + cEnt
			
			MemoWrite("C:\Temp\GeraSE1UP.txt", cQryUp)
		    TCSQLExec (cQryUp)  
		    // RecLock("SZ5",.F.)
			// SZ5->Z5_PROCESS := "S"
			// SZ5->Z5_NOTA := cNumSE1
			// SZ5->Z5_SERNOTA := cPrefSE1			
		    // MsUnlock()
		    If lManual
		    	MsgInfo("Titulo n๚mero "+ cNumSE1 + ", prefixo "+ cPrefSE1 + " gerado com sucesso!" ,cRotina)
		    EndIf
		Endif
	ELse
		If lManual
			Alert("Titulo n๚mero "+ cNumSE1 + ", prefixo "+ cPrefSE1 + " ja estแ importado." ,cRotina)
		EndIf	
	Endif			
 
Return Nil
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////// FUNวรO QUE CRIA PASTAS DE ARQUIVOS NO WINDOWS	//////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

STATIC FUNCTION CRIAPASTA(cPasta)
// VERIFICA E CRIA A PASTA SE NรO EXISTIR

If !ExistDir(cPasta)
	If MakeDir(cPasta) <> 0
		Alert('Erro_003: Nใo foi possํvel criar o diret๓rio: ' + cPasta)
	Endif
Endif

RETURN(cPasta)
