#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_LGC    º Autor ³ Jose Vergani       º Data ³  22/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa de exportacao de dados em excel para importacao   º±±
±±º          ³ pelo LOG Center                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍCÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Divibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_LGC()
   
   Local _aArea       := GetArea()
   Local cCadastro    := "Integracao Excel - Autotrack"
	Local aSays        := {}
	Local aButtons     := {}
	Local nOpca        := 0
	Local lPerg        := .T.
   
   Private _cVendedor := ""
   Private _aRota     := {}
	Private _aParada   := {}
	
	AADD(aSays,"Este programa tem como objetivo gerar uma planilha com as informacoes de   ")
	AADD(aSays," roteiro de cada vendedor para montar a integracao Microsiga x Autotrack.  ")
	AADD(aSays,"Verifique os parametros antes de executar esta rotina.                     ")
	AADD(aSays,"TI Divibom                                                                 ")
	
	AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
		Processa( { |lEnd| Continua() } )
	Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_LGC    ºAutor  ³Microsiga           º Data ³  02/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Continua()
   
   Local _aArea     := GetArea()
   Local _sSeq 	  := "001"
   Local cTmpAlias  := ""
   Local _sQuery    := ""
   Local nX         := 0
   Local _cCpf      := ""
   Local _nMct      := 0
   Local _sVeiculo  := ""
   Local aAreaQry   := {}
   
   //Repete o processo para gerar para as 14 rotas
   For nX := 1 To 14
      
      _cVendedor := StrZero(nX,3)+Space(3)
      
      Do Case
         Case nX == 01
            _sCpf 	  := "001.099.380-03"
            _nMct      := 4173
            _sVeiculo  := "ILD-7601"
         Case nX == 02
         	_sCpf 	  := "643.204.050-72"
            _nMct      := 1127
            _sVeiculo  := "IKY-9680"
         Case nX == 03
         	_sCpf 	  := "904.617.110-87"
            _nMct      := 1137
            _sVeiculo  := "IKY-3922"
         Case nX == 04
         	_sCpf 	  := "686.747.400-49"
            _nMct      := 3778
            _sVeiculo  := "IOH-1561"
         Case nX == 05
         	_sCpf 	  := "741.703.840-91"
            _nMct      := 3622
            _sVeiculo  := "INY-4944"
         Case nX == 06
         	_sCpf 	  := "487.348.610-68"
            _nMct      := 1093
            _sVeiculo  := "INR-6002"
         Case nX == 07
         	_sCpf 	  := "444.528.700-82"
            _nMct      := 1550
            _sVeiculo  := "ILD-7670"
         Case nX == 08
         	_sCpf 	  := "905.537.480-68"
            _nMct      := 2543
            _sVeiculo  := "IJM-1320"
         Case nX == 09
         	_sCpf 	  := "628.500.160-04"
            _nMct      := 3534
            _sVeiculo  := "ILD-7619"
         Case nX == 10
         	_sCpf 	  := "938.827.930-15"
            _nMct      := 772
            _sVeiculo  := "IOB-5331"
         Case nX == 11
         	_sCpf 	  := "881.743.520-15"
            _nMct      := 1134
            _sVeiculo  := "IMB-2638"
         Case nX == 12
         	_sCpf 	  := "591.756.050-15"
            _nMct      := 3752
            _sVeiculo  := "IMB-2605"
         Case nX == 13
         	_sCpf 	  := "973.851.230-15"
            _nMct      := 3271
            _sVeiculo  := "ILD-7666"
         Case nX == 14
         	_sCpf 	  := "933.865.169-04"
            _nMct      := 2547
            _sVeiculo  := "IKQ-7540"
      EndCase
      
      AADD(_aRota, { _sSeq,;       //Numero da Viagem
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99") ,; //CNPJ Gestora
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Solicitante
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Transportadora
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Embarcador
	                  "470.345.480-72",; //CPF Responsavel
	                  "470.345.480-72",; //CPF Usuario Criador
	                  _sVeiculo,; //Placa Veiculo
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Proprietaria do veiculo
	                  _nMct,; //MCT Veiculo
	                  "ABC-1234",; //Placa Carreta
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Proprietaria da Carreta
	                  _sCpf,; //CPF Motorista
	                  Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),; //CNPJ Proprietaria do Motorista
	                  "INICIO DE VIAGEM",; //Nome do Evento de Origem
	                  "DIVIBOM",; //Local do Evento de Origem
	                  DTOC(dDataBase)+Space(1)+TIME(),; //Previsao do Evento de Saida Origem
	                  1,; //KM Rodados Origem
	                  "FIM DE VIAGEM",; //Nome do Evento de Destino
	                  "DIVIBOM",; //Local do Evento de Destino
	                  DTOC(dDataBase)+Space(1)+TIME(),; //Previsao de Saida Destino
	                  1000,; //Km Rodados Destino
	                  SPACE(1)}) //Macro Saida
      
      aAreaQry := GetArea()
	   cTmpAlias := GetNextAlias()
	   _sQuery := ""
		_sQuery := " SELECT DA7.DA7_CLIENT "
		_sQuery += "   FROM "+RetSqlName('DA6')+" DA6, "
		_sQuery += "        "+RetSqlName('DA7')+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial('DA6')+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial('DA7')+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
	   _sQuery += " ORDER BY RIGHT(RTRIM(DA6.DA6_REF),1), "
	   _sQuery += "          DA6.DA6_ROTA, "
	   _sQuery += "          DA7.DA7_SEQUEN "
		_sQuery := ChangeQuery(_sQuery)
		DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias, .T., .F.)
		Do While !(cTmpAlias)->(Eof())
		   
		   AADD(_aParada, { _sSeq,;    //Numero da Viagem
			                 "PARADA",; //Nome do Evento 
			                 (cTmpAlias)->DA7_CLIENT,; //Local do Evento da Parada
			                 DTOC(dDataBase)+Space(1)+TIME(),; //Previsao de Chegada na Parada
			                 DTOC(dDataBase)+Space(1)+TIME(),; //Previsao de Saida na Parada
			                 1}) //KM Rodados na Parada

		   AADD(_aParada, { _sSeq,;      //Numero da Viagem
		                    "REINICIO",; //Nome do Evento 
			                 (cTmpAlias)->DA7_CLIENT,; //Local do Evento da Parada
			                 DTOC(dDataBase)+Space(1)+TIME(),; //Previsao de Chegada na Parada
			                 DTOC(dDataBase)+Space(1)+TIME(),; //Previsao de Saida na Parada
			                 1}) //KM Rodados na Parada
		                  
		   (cTmpAlias)->(DbSkip())
		   
		EndDo
		(cTmpAlias)->(DbCloseArea())
		RestArea(aAreaQry)
		
		_sSeq := Soma1(_sSeq)
   
   Next nX
   
   RestArea(_aArea)
   
   //u_showarray(_aRota)
   //u_showarray(_aParada)
   
   _Excel()
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ML_LGC     ³ Autor ³Jose Vergani          ³ Data ³ 25/02/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Exporta a planilha de trabalho para o Excel                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Divibom                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _Excel()
   
   Processa( { || _GeraExcel() } )
   Processa( { || _GeraRota()  } )
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ML_LGC     ³ Autor ³Jose Vergani          ³ Data ³ 25/02/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Divibom                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _GeraExcel()

Local cDirDocs   := MsDocPath()
Local aStru      := {}
Local cArquivo   := CriaTrab(,.F.)
Local cPath      := AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf      := Chr(13)+Chr(10)
Local nX
Local _xNAOCOPIA := "FLAG/_TOTAL/FIM"

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
		
	// Leitura da Matriz
	For nX := 1 To Len(_aRota)
	   
	   IncProc("Aguarde! Gerando arquivo de integração com Excel...")
	   
	   For nY := 1 To Len(_aRota[nX])
	   
		   If VALTYPE(_aRota[nX,nY]) == "N"
		      fWrite(nHandle, Transform(_aRota[nX,nY],"@E 999,999,999,999") + ";" )
		   Else
		      fWrite(nHandle, _aRota[nX,nY] + ";" )
		   EndIf
		   
	   Next nY
	   
	   fWrite(nHandle, cCrLf ) // Pula linha
	   
	Next nX
	
	IncProc("Aguarde! Abrindo o arquivo...")
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If !ApOleClient( 'MsExcel' )
		MsgAlert( 'MsExcel nao instalado' )
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
	
Else
	
	MsgAlert( "Falha na criação do arquivo" )
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ML_LGC     ³ Autor ³Jose Vergani          ³ Data ³ 25/02/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Divibom                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _GeraRota()

Local cDirDocs   := MsDocPath()
Local aStru      := {}
Local cArquivo   := CriaTrab(,.F.)
Local cPath      := AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf      := Chr(13)+Chr(10)
Local nX
Local _xNAOCOPIA := "FLAG/_TOTAL/FIM"

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
		
	// Leitura da Matriz
	For nX := 1 To Len(_aParada)
	   
	   IncProc("Aguarde! Gerando arquivo de integração com Excel...")
	   
	   For nY := 1 To Len(_aParada[nX])
	      
	      If VALTYPE(_aParada[nX,nY]) == "N"
		      fWrite(nHandle, Transform(_aParada[nX,nY],"@E 999,999,999,999") + ";" )
		   Else
		      fWrite(nHandle, _aParada[nX,nY] + ";" )
		   EndIf
	   Next nY
	   
	   fWrite(nHandle, cCrLf ) // Pula linha
	   
	Next nX
	
	IncProc("Aguarde! Abrindo o arquivo...")
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If !ApOleClient( 'MsExcel' )
		MsgAlert( 'MsExcel nao instalado' )
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
	
Else
	
	MsgAlert( "Falha na criação do arquivo" )
	
Endif

Return