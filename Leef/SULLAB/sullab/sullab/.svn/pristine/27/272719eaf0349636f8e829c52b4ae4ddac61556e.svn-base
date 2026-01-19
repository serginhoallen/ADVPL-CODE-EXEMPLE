#INCLUDE "PROTHEUS.CH"

// Contantes do array aListbox
#Define  C_TABELA   1
#Define  C_DESCTAB  2
#Define  C_QTDREG   3
#Define  C_CAMPO    4
#Define  C_DESCCAMP 5
#Define  C_INTEIROS 6
#Define  C_MAIORINT 7
#Define  C_RECMAINT 8
#Define  C_DECIMAL  9
#Define  C_MAIORDEC 10
#Define  C_RECMADEC 11
#Define  C_CONTEXTO 12
#Define  C_TAMARRAY 12
                              
// Constantes do array temporario de analise da base de dados                                 
#Define  A_CAMPO    1
#Define  A_POSLB    2
#Define  A_MAIORINT 3
#Define  A_RECMAINT 4
#Define  A_MAIORDEC 5
#Define  A_RECMADEC 6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AJUSTDEC ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/18/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta o tamanho e as casas decimais dos campos de         ³±±
±±³          ³ quantidade, valor unitario e valor total.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_AJUSTDEC()             			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function AJUSTDEC()
Local aPergs  := {}
Local oDlg
Private cPerg := "AJUD01"
     
// Valida usuario
If Upper(UsrRetName(RetCodUsr())) != "ADMINISTRADOR" .and. !u_VldGrpUsr( "ADMINISTRADORES" )
	Alert("Esta rotina deve ser executada por um usuario com direito de administrador do Protheus")
	Return NIL
Endif

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG}
aAdd(aPergs,{ "Campos ajustados?     ","Campos ajustados?     ","Campos ajustados?     ","mv_ch1","N",1 ,0,0,"C","","mv_par01","Quantidade","Quantidade","Quantidade","","","Valor Unitario","Valor Unitario","Valor Unitario","","","Valor Total","Valor Total","Valor Total","","","","","","","","","","","","","" })
aAdd(aPergs,{ "Tipo de processamento?","Tipo de processamento?","Tipo de processamento?","mv_ch2","N",1 ,0,0,"C","","mv_par02","Apenas compara","Apenas compara","Apenas compara","","","Ajusta","Ajusta","Ajusta","","","","","","","","","","","","","","","","","","" })
aAdd(aPergs,{ "Analisa base de dados?","Analisa base de dados?","Analisa base de dados?","mv_ch3","N",1 ,0,0,"C","","mv_par03","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","","","" })
aAdd(aPergs,{ "Inteiros"              ,"Inteiros"              ,"Inteiros"              ,"mv_ch4","N",20,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
aAdd(aPergs,{ "Decimais"              ,"Decimais"              ,"Decimais"              ,"mv_ch5","N",20,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
AjustaSx1( cPerg, aPergs )

// Monta a tela para o processamento
DEFINE MSDIALOG oDlg TITLE OemToAnsi( "Ajuste de decimais" ) FROM 148,66 TO 364,568 PIXEL
	@ 12,17 TO 76,236 LABEL OemtoAnsi("Objetivo") OF oDlg PIXEL 
	@ 21,22 SAY OemToAnsi("Este programa realiza o ajuste das casas decimais dos campos de quantidade, valor unitario e valor total do sistema Protheus. O ajuste será armazenado no diretório \protheus_data\cfglog e será necessário efetivar a manutenção do dicionário de dados no módulo Configurador.") OF oDlg PIXEL Size 208,48

	DEFINE SBUTTON FROM 082,017 TYPE 1  ENABLE OF oDlg ACTION LeParametros()
	DEFINE SBUTTON FROM 082,050 TYPE 2  ENABLE OF oDlg ACTION ( oDlg:End() )
ACTIVATE DIALOG oDlg CENTER
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LeParametr³ Autor ³ Expedito Mendonca Jr  ³ Data ³26/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao chamada pelo botao OK na tela inicial de            ³±±
±±³          ³ processamento. Le os parametros para o processamento.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LeParametros()           			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function LeParametros()
Local cMsg,aCampos,lContinua := .T.
Private cDir := "\cfglog\"
Private cArqLog
       
// Abre a tela com as perguntas do processamento
If !Pergunte(cPerg,.T.)
	Return NIL
Endif  

// Define arquivo de log
If mv_par02 == 1 .and. mv_par03 == 1	// Comparacao e Analise base
	If mv_par01 == 1		// Quantidade
		cArqLog := "LOGQUANT"
	Elseif mv_par01 == 2	// Valor unitario
		cArqLog := "LOGVLUNIT"
	Else					// Valor total
		cArqLog := "LOGVLTOT"
	Endif
	lContinua := MsgYesNo( "Este processamento pode ser demorado, confirma? (Arquivo de analise a ser gerado: "+cDir+cArqLog + ")" )	
Endif	   
        
// Executa rotina de processamento correspondente aos parametros
If mv_par01 == 1		// Quantidade

	// Define os campos de quantidade
	aCampos := DefCpoQuant()
	
	If mv_par02 == 1  			// Comparacao 
 		If lContinua	
			Processa( { |lEnd| CompCampos(@lEnd,aCampos) } , "Aguarde...","Comparando campos de quantidade..." , .T. )
		Endif	
	Else						// Ajuste                                                 
		Processa( {||AjustCampos(aCampos,"Quantidade")}, "Aguarde...","Ajustando decimais de campos de quantidade...")	
	Endif
	
Elseif mv_par01 == 2	// Valor unitario

	// Define os campos de valor unitario
	aCampos := DefCpoVlrUnit()
	
	If mv_par02 == 1
 		If lContinua	
			Processa( { |lEnd| CompCampos(@lEnd,aCampos) } , "Aguarde...","Comparando campos de valor unitario..." , .T. )		
		Endif	
	Else
		Processa( {||AjustCampos(aCampos,"Valor Unitario")}, "Aguarde...","Ajustando decimais de campos de valor unitario...")		
	Endif	                                                                                                    
	
Else					// Valor total

	// Define os campos de valor total
	aCampos := DefCpoVlrTot()
	
	If mv_par02 == 1
 		If lContinua	
			Processa( { |lEnd| CompCampos(@lEnd,aCampos) } , "Aguarde...","Comparando campos de valor total..." , .T. )				
		Endif	
	Else
		Processa( {||AjustCampos(aCampos,"Valor Total")}, "Aguarde...","Ajustando decimais de campos de valor total...")		
	Endif	                                                                                                    
		
Endif

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CompCampos³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa o processamento de comparacao dos campos de        ³±±
±±³          ³ quantidade ou valor unitario ou valor total do sistema     ³±±
±±³          ³ Protheus.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CompCampos()             			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array com os campos                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function CompCampos(lEnd,aCampos)
Local nI,nQtdTab,cTabTmp,nList

Local _cSX3 	:= GetNextAlias()

Private oListBox,aListBox := {}
Private nMaiorInt,nMaiorDec
Private cTimeIni := Time()

// Define total de registros a serem processados
ProcRegua(Len(aCampos))

// Preenche configuracoes dos campos

//dbSelectArea("SX3")
//dbSetOrder(2)		// X3_CAMPO

OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
lOpen := Select(_cSX3) > 0
If (lOpen)
dbSelectArea(_cSX3)
(_cSX3)->(dbSetOrder(1)) //X3_CAMPO
	
For nI := 1 to Len(aCampos)     
	
	// Verifica se foi cancelado o processamento
	If lEnd
		Alert("Processamento cancelado!")
		Exit
	Endif
	
	If (_cSX3)->(dbSeek(aCampos[nI]) //SX3->(dbSeek(aCampos[nI],.F.))
		
		// Adiciona linha na listbox
		aAdd(aListBox,Array(C_TAMARRAY))
		
		nList	:= Len( aListBox )
		
		aListbox[nList,C_TABELA] 	:= DefTab(aCampos[nI])
		aListbox[nList,C_DESCTAB] 	:= POSICIONE("SX2",1,aListbox[nList,C_TABELA],"X2_NOME")
		aListbox[nList,C_QTDREG] 	:= QtdRegTab(aListbox[nList,C_TABELA])
		aListbox[nList,C_CAMPO] 	:= aCampos[nI]
		aListbox[nList,C_DESCCAMP]	:= &("(_cSX3)->X3_DESCRIC")
		aListbox[nList,C_INTEIROS]	:= &("(_cSX3)->X3_TAMANHO") - &("(_cSX3)->X3_DECIMAL") - IIF(&("(_cSX3)->X3_DECIMAL")>0,1,0)
		aListbox[nList,C_MAIORINT]	:= 0
		aListbox[nList,C_RECMAINT]	:= 0	
		aListbox[nList,C_DECIMAL]	:= &("(_cSX3)->X3_DECIMAL")
		aListbox[nList,C_MAIORDEC]	:= 0
		aListbox[nList,C_RECMADEC]	:= 0
		aListbox[nList,C_CONTEXTO]	:= &("(_cSX3)->X3_CONTEXT")
		
	Else
		Alert("Campo "+aCampos[nI]+" nao encontrado, este campo será ignorado!")
	Endif	
		
	IncProc()
Next

(_cSX3)->(dbCloseArea())
EndIf
         
If !lEnd
	
	// Analisa base de dados 
	If mv_par03 == 1		
		Processa( { |lEnd| AnBase(@lEnd,aListBox) } , "Aguarde...","Analisando base de dados..." , .T. )
	Endif	
	                         
	If !lEnd
	
		// Calcula a quantidade de tabelas alteradas
		aSort(aListBox,,,{|x,y| X[C_TABELA] < Y[C_TABELA] } )
		nQtdTab := 0
		nI := 1
		Do While nI <= Len(aListBox)
			cTabTmp := aListBox[nI,C_TABELA]
			nQtdTab++
			Do While nI <= Len(aListBox) .and. aListBox[nI,C_TABELA] == cTabTmp
				nI++
			Enddo
		Enddo
		
		// Calcula maior inteiro
		aSort(aListBox,,,{|x,y| X[C_MAIORINT] > Y[C_MAIORINT] } )	
		nMaiorInt := aListBox[1,C_MAIORINT]
		
		// Calcula maior decimal
		aSort(aListBox,,,{|x,y| X[C_MAIORDEC] > Y[C_MAIORDEC] } )			
		nMaiorDec := aListBox[1,C_MAIORDEC]
		
		// Classifica o array pelos inteiros e decimais
		// alterado por Luciano Corrêa em 27/01/14 para ordenar por tabela + campo....
		//aSort(aListBox,,,{|x,y| Strzero(X[C_INTEIROS],10)+Strzero(X[C_DECIMAL],10)+X[C_CAMPO] < Strzero(Y[C_INTEIROS],10)+Strzero(Y[C_DECIMAL],10)+Y[C_CAMPO] } )
		
		aListBox	:= aSort(aListBox,,,{|x,y| X[C_TABELA]+X[C_CAMPO] < Y[C_TABELA]+Y[C_CAMPO] } )
		
		// Gera arquivo de log
		CriaLog()
		
		// Exibe os tamanhos dos campos
		DEFINE MSDIALOG oDlg TITLE "Comparacao de campos" FROM 0,0 TO 450,1000 PIXEL
		
		@ 010,010 SAY "Quantidade de Campos: "+Alltrim(Str(Len(aListBox))) OF oDlg PIXEL
		@ 010,110 SAY "Quantidade de Tabelas: "+Alltrim(Str(nQtdTab)) OF oDlg PIXEL
		If mv_par03 == 1		// Analisa base de dados
			@ 010,210 SAY "Maior Inteiro: "+Alltrim(Str(nMaiorInt)) OF oDlg PIXEL		
			@ 010,280 SAY "Maior Decimal: "+Alltrim(Str(nMaiorDec)) OF oDlg PIXEL		
			@ 010,340 SAY "Hora Inicial: "+cTimeIni+"  Hora Final: "+Time() OF oDlg PIXEL				
			
			@ 20,03 LISTBOX oListBox FIELDS HEADER "Tabela","Desc.Tabela","Registros","Campo","Desc.Campo","Inteiros","> Conteudo Int.","Recno > Cont.Int","Decimal","> Conteudo Dec.","Recno > Cont.Dec" SIZE 495,190 OF oDlg PIXEL
			oListBox:SetArray(aListBox)
			oListBox:bLine := { || 	{ aListBox[oListBox:nAt,C_TABELA],;
									  aListBox[oListBox:nAt,C_DESCTAB],;
									  aListBox[oListBox:nAt,C_QTDREG],;
									  aListBox[oListBox:nAt,C_CAMPO],;
									  aListBox[oListBox:nAt,C_DESCCAMP],;
			  						  aListBox[oListBox:nAt,C_INTEIROS],;						  
									  aListBox[oListBox:nAt,C_MAIORINT],;
									  aListBox[oListBox:nAt,C_RECMAINT],;						  
									  aListBox[oListBox:nAt,C_DECIMAL],;
									  aListBox[oListBox:nAt,C_MAIORDEC],;
									  aListBox[oListBox:nAt,C_RECMADEC] } } 				
									  
		Else

			@ 20,03 LISTBOX oListBox FIELDS HEADER "Tabela","Desc.Tabela","Registros","Campo","Desc.Campo","Inteiros","Decimal" SIZE 495,190 OF oDlg PIXEL
			oListBox:SetArray(aListBox)
			oListBox:bLine := { || 	{ aListBox[oListBox:nAt,C_TABELA],;
									  aListBox[oListBox:nAt,C_DESCTAB],;
									  aListBox[oListBox:nAt,C_QTDREG],;
									  aListBox[oListBox:nAt,C_CAMPO],;
									  aListBox[oListBox:nAt,C_DESCCAMP],;
			  						  aListBox[oListBox:nAt,C_INTEIROS],;						  				  
									  aListBox[oListBox:nAt,C_DECIMAL] } } 						
		 
		Endif	
					

								  				
		ACTIVATE MSDIALOG oDlg CENTERED
		
	Endif	

Endif

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustCampo³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa o processamento de ajuste dos campos de quantidade ³±±
±±³          ³ ou valor unitario ou valor total do sistema Protheus.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustQuant()             			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array com os campos                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustCampos(aCampos,cTipoAjuste)
Local nI,nJ,nQtdCampos,cCampoSX3
Local nTam,nDec
Private cDir := "\cfglog\"
Private cArqSX3 := "sx3x31"+cEmpAnt+".dtc"
Private cIndSX3 := "sx3x31"+cEmpAnt+".cdx"
Private cArqXXA := "xxax31"+cEmpAnt+".dtc"

// Valida os parametros
If mv_par04 == 0 .or. mv_par05 == 0 
	Alert("Favor preencher os inteiros e a decimal para os campos serem alterados.")
	Return NIL
Endif

// Define o tamanho e as decimais
nTam := mv_par04+mv_par05+1
nDec := mv_par05

// Mensagem de confirmacao
If !MsgYesNo( "Confirma ajuste nos campos de "+cTipoAjuste+" com as seguintes configuracoes: Tamanho = "+alltrim(str(nTam))+" Decimais = "+alltrim(str(nDec))+" ?")
	Return NIL
Endif

// Valida arquivo temporario sx3
If !File(cDir+cArqSX3)
	CriaArq("SX3")
Endif
   
// Valida arquivo temporario xxa
If !File(cDir+cArqXXA)
	CriaArq("XXA")
Endif

// Define total de registros a serem processados
ProcRegua(Len(aCampos))

// Abre o arquivo do diretorio \cfglog para armazenar as alteracoes no dicionario de dados
&("dbUseArea(.T.,"CTREECDX",cDir+cArqSX3,'X3TMP',.T.,.F.)")
If File(cDir+cIndSX3)
	dbSetIndex(cDir+cIndSX3)
Endif

// Valida se algum campo ja se encontra no SX3 temporario
If VldX3TMP(aCampos)

	//////dbSelectArea("SX3")
	nQtdCampos := fCount()
	
	// Grava os campos no arquivo temporario
	For nI := 1 to Len(aCampos)
	
		// Posiciono o arquivo SX3
		dbSelectArea("SX3")
		dbSetOrder(2)		// X3_CAMPO
		If dbSeek(aCampos[nI],.F.)
		
			// Gravo o arquivo temporario
			dbSelectArea("X3TMP")
			Reclock("X3TMP",.T.)
				For nJ := 1 to nQtdCampos
					cCampoSX3 := FieldName(nJ)
					X3TMP->(&cCampoSX3) := SX3->(&cCampoSX3)
				Next  
				X3TMP->X3_TAMANHO 	:= nTam
				X3TMP->X3_DECIMAL 	:= nDec
				X3TMP->X3_PICTURE	:= u_PictNum(nTam,nDec)
				X3TMP->_F_L_A_G		:= "1"
				X3TMP->_R_E_C_N_O	:= SX3->(Recno())
				X3TMP->_M_0_E_M_P	:= cEmpAnt
			MsUnlock()
			
		Else
			Alert("Campo "+aCampos[nI]+" nao encontrado, este campo será ignorado!")
		Endif	
	
		IncProc()
	Next
	
	MsgInfo("Processamento finalizado, verificar arquivo "+cDir+cArqSX3+" e efetivar a manutencao no dicionario de dados via modulo Configurador")
	
Endif	

dbSelectArea("X3TMP")
dbCloseArea()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VLDX3TMP  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se algum campo ja se encontra no SX3 temporario     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldX3Tmp(ExpA1)             			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array com os campos                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL - Retorna .T. se nao encontrar ocorrencia no arquivo  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function VldX3TMP(aCampos)
Local nI,lRet := .T.
                   
dbSelectArea("X3TMP")
For nI := 1 to Len(aCampos)
	Locate For X3_CAMPO = aCampos[nI]		// Usa o locate porque, neste momento, nao temos o indice
	If Found()
		Alert("Atencao, o campo "+aCampos[nI]+" ja se encontra no arquivo "+cDir+cArqSX3+". Favor efetivar a manutencao no dicionario de dados no modulo Configurador para depois realizar este processamento.")
		lRet := .F.
		Exit
	Endif	
Next

Return lRet

                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_PICNUM  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a mascara de campos numericos, de acordo com o     ³±±
±±³          ³ tamanho e as decimais									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_PictNum(ExpN1,ExpN2)   			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Tamanho                                            ³±±
±±³          ³ ExpN2 - Decimais                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC - Mascara de campo numerico, com separadores de       ³±±
±±³          ³        milhares e decimais.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function PictNum(nTam,nDec)
Local nInt
Local cInt,cIntTmp,cDec
Local nI

// Texto das decimais
cDec := "."+Replicate("9",nDec)

// Quantidade de digitos inteiros          
nInt := nTam - nDec - IIF(nDec>0,1,0)
                     
// Texto dos digitos inteiros
cIntTmp := Replicate("9",nInt)
cInt := ""
nSeparador := 0
For nI := nInt to 1 step -1
	cInt := Substr(cIntTmp,nI,1)+cInt
	nSeparador++
	If nSeparador == 3
		cInt := ","+cInt
		nSeparador := 0
	Endif
Next

Return "@E "+cInt+cDec
              
               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaArq   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivos temporarios do SX3 e do XXA na pasta         ³±±
±±³          ³ \cfglog.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaArq()                			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function	CriaArq(cSX)
Local aEstrut
                  
dbSelectArea(cSX)
aEstrut := DbStruct()

If aScan( aEstrut , { |x| x[1] == "_F_L_A_G" } ) == 0
	aAdd(aEstrut,{ "_F_L_A_G"   , "C" , 1 , 0 } )
Endif	
If aScan( aEstrut , { |x| x[1] == "_R_E_C_N_O" } ) == 0
	aAdd(aEstrut,{ "_R_E_C_N_O" , "N" , 10 , 0 } )
Endif
If aScan( aEstrut , { |x| x[1] == "_M_0_E_M_P" } ) == 0
	aAdd(aEstrut,{ "_M_0_E_M_P" , "C" , 2 , 0 } )
Endif
If cSX == "SX3"
   	If aScan( aEstrut , { |x| x[1] == "X3_HELP" } ) == 0
		aAdd(aEstrut,{ "X3_HELP"    , "M" , 10 , 0 } )
	Endif
	dbCreate(cDir+cArqSX3,aEstrut,"CTREECDX")		
Else
	dbCreate(cDir+cArqXXA,aEstrut,"CTREECDX")		
Endif	
		
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_VLDGRPUS³ Autor ³ Expedito Mendonca Jr  ³ Data ³03/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o usuario faz parte do grupo de usuarios       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_VLDGRPUSR(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Nome do grupo de usuarios                          ³±±
±±³          ³ ExpC2 - Nome do usuario                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL - Indica se o usuario faz parte do grupo de usuarios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function VLDGRPUSR(cNomGrp,cNomUsr)
Local aCodGrupos,nI,lRet
Default cNomUsr := ""

If Empty( cNomUsr )
	cNomUsr := UsrRetName( RetCodUsr() )
EndIf

// Verifica os grupos de usuarios a qual o usuario pertence
lRet := .F.
aCodGrupos := UsrRetGrp(cNomUsr)
For nI := 1 to Len(aCodGrupos)
	If Upper(Alltrim(GrpRetName(aCodGrupos[nI]))) == Upper(cNomGrp)
		lRet := .T.
		Exit
	Endif
Next

Return lRet

       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DEFTAB    ³ Autor ³ Expedito Mendonca Jr  ³ Data ³11/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define a tabela de acordo com o campo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DefTab(ExpC1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Nome do campo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC - Alias da tabela                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function DefTab(cCampo)
Local cTab
Local nPosUnderline := at("_",cCampo)

If nPosUnderline == 3
	cTab := "S"+Substr(cCampo,1,2)
Else
	cTab := Substr(cCampo,1,3)
Endif

Return cTab
                                             
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QTDREGTAB ³ Autor ³ Expedito Mendonca Jr  ³ Data ³11/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define a quantidade de registros da tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QtdRegTab(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Alias da tabela                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN - Quantidade de registros da tabela                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function QtdRegTab(cTab)
Local nQtdReg
Local cAreaAnt := alias()

dbSelectArea(cTab)
nQtdReg := Lastrec()

dbSelectArea(cAreaAnt)
Return nQtdReg

                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ANBASE   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³11/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analisa a base de dados de acordo com o tamanho e as       ³±±
±±³          ³ decimais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AnBase(ExpL1,ExpA1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - Flag de cancelamento do processamento              ³±±
±±³          ³ ExpA1 - Array aListBox                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AnBase(lEnd,aListBox)
Local nI,nJ,cTabTmp
Local aCpoTab
                      
// Ordena pelas tabelas
aSort(aListBox,,,{|x,y| X[C_TABELA] < Y[C_TABELA] } )

ProcRegua(Len(aListBox))
nI := 1
Do While nI <= Len(aListBox)
	cTabTmp := aListBox[nI,C_TABELA]
	aCpoTab := {}
	Do While nI <= Len(aListBox) .and. aListBox[nI,C_TABELA] == cTabTmp
	
		// Verifica se foi cancelado o processamento
		If lEnd
			Alert("Processamento cancelado!")
			Exit
		Endif	
	    
		If aListBox[nI,C_CONTEXTO] != "V"
			aAdd(aCpoTab,{aListBox[nI,C_CAMPO],nI,0,0,0,0})
		Endif	
		nI++
		IncProc()
	Enddo 
	
	// Verifica se foi cancelado o processamento
	If lEnd
		Exit
	Endif	

	Processa( { |lEnd| AnTab(@lEnd,cTabTmp,aCpoTab) } , "Aguarde...","Analisando tabela "+cTabTmp+" ..." , .T. )	
	
	// Verifica se foi cancelado o processamento	
	If lEnd
		Exit
	Endif
	
	// Atualiza dados da analise
	For nJ := 1 to Len(aCpoTab)
		aListbox[ aCpoTab[nJ,A_POSLB] , C_MAIORINT ]	:= aCpoTab[nJ,A_MAIORINT]
		aListbox[ aCpoTab[nJ,A_POSLB] , C_RECMAINT ]	:= aCpoTab[nJ,A_RECMAINT]		
		aListbox[ aCpoTab[nJ,A_POSLB] , C_MAIORDEC ]	:= aCpoTab[nJ,A_MAIORDEC]
		aListbox[ aCpoTab[nJ,A_POSLB] , C_RECMADEC ]	:= aCpoTab[nJ,A_RECMADEC]		
	Next
		
Enddo

Return NIL   

                
// Analisa tabela
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ANTAB    ³ Autor ³ Expedito Mendonca Jr  ³ Data ³11/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analisa a tabela de dados de acordo com o tamanho e as     ³±±
±±³          ³ decimais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AnTab(ExpL1,ExpC1,ExpA1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - Flag de cancelamento do processamento              ³±±
±±³          ³ ExpC1 - Alias da tabela                                    ³±±
±±³          ³ ExpA1 - Campos a serem analisados                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AnTab(lEnd,cTabela,aCpoTab)
Local cAreaAnt := alias()
Local nI
Local nInt,nDec

dbSelectArea(cTabela)
dbGoTop()
ProcRegua(Lastrec())
//Alert(cTabela)
Do While !Eof()

	// Verifica se foi cancelado o processamento
	If lEnd
		Alert("Processamento cancelado!")
		Exit
	Endif	
               
	For nI := 1 to Len(aCpoTab)
		
		nInt := INT( &(aCpoTab[nI,A_CAMPO]) )
//		Alert(nInt)
		nDec := &(aCpoTab[nI,A_CAMPO]) - nInt
//		Alert(nDec)
		
		cInt := Alltrim(Str(nInt))
//		Alert(cInt)
		cDec := Alltrim(Str(nDec))
//		Alert(cDec)
		
		nQtdDigInt := Len(cInt)
//		Alert(nQtdDigInt)
		nQtdDigDec := IIF(nDec==0,0,Len(Strtran(cDec,"0.","")))
//		Alert(nQTdDigDec)
		     
		// Atualiza maior digito inteiro
		If nQtdDigInt > aCpoTab[nI,A_MAIORINT]
			aCpoTab[nI,A_MAIORINT] := nQtdDigInt
			aCpoTab[nI,A_RECMAINT] := Recno()
		Endif
		
		// Atualiza maior digito decimal
		If nQtdDigDec > aCpoTab[nI,A_MAIORDEC]
			aCpoTab[nI,A_MAIORDEC] := nQtdDigDec
			aCpoTab[nI,A_RECMADEC] := Recno()			
		Endif		
	
	Next

	dbSkip()
	IncProc()	
Enddo

dbSelectArea(cAreaAnt)
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaLog  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³11/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria tabela de log                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaLog()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function CriaLog()
Local aEstrut := {}
Local cDir := "\cfglog\"
Local cArqLog
Local nI  

If mv_par01 == 1		// Quantidade
	cArqLog := "LOGQUANT"
Elseif mv_par01 == 2	// Valor unitario
	cArqLog := "LOGVLUNIT"
Else					// Valor total
	cArqLog := "LOGVLTOT"
Endif	

aAdd(aEstrut,{ "TABELA"   , "C" , 3 , 0 } )
aAdd(aEstrut,{ "DESCTAB"  , "C" , 30 , 0 } )
aAdd(aEstrut,{ "QTDREG"   , "N" , 12, 0 } )
aAdd(aEstrut,{ "CAMPO"    , "C" , 10 , 0 } )
aAdd(aEstrut,{ "DESCCAMP" , "C" , 25, 0 } )
aAdd(aEstrut,{ "INTEIROS" , "N" , 12 , 0 } )
aAdd(aEstrut,{ "MAIORINT" , "N" , 12 , 0 } )
aAdd(aEstrut,{ "RECMAINT" , "N" , 12 , 0 } )
aAdd(aEstrut,{ "DECIMAL"  , "N" , 12, 0 } )
aAdd(aEstrut,{ "MAIORDEC" , "N" , 12, 0 } )
aAdd(aEstrut,{ "RECMADEC" , "N" , 12, 0 } )
aAdd(aEstrut,{ "MAIINTGER" , "N" , 12, 0 } )
aAdd(aEstrut,{ "MAIDECGER" , "N" , 12, 0 } )

// Abre o arquivo de log e limpa-o!!!!
If !File(cDir+cArqLog)
	dbCreate(cDir+cArqLog,aEstrut,"CTREECDX")
Endif
dbUseArea(.T.,"CTREECDX",cDir+cArqLog,'LOG',.F.,.F.)
If Alias() == "LOG"
	Zap
Endif	

For nI := 1 to Len(aListBox)
	Reclock("LOG",.T.)	
		LOG->TABELA 	:= aListBox[nI,C_TABELA]
		LOG->DESCTAB	:= aListBox[nI,C_DESCTAB]
		LOG->QTDREG		:= aListBox[nI,C_QTDREG]
		LOG->CAMPO		:= aListBox[nI,C_CAMPO]
		LOG->DESCCAMP	:= aListBox[nI,C_DESCCAMP]
		LOG->INTEIROS	:= aListBox[nI,C_INTEIROS]
		LOG->MAIORINT	:= aListBox[nI,C_MAIORINT]
		LOG->RECMAINT	:= aListBox[nI,C_RECMAINT]
		LOG->DECIMAL	:= aListBox[nI,C_DECIMAL]
		LOG->MAIORDEC	:= aListBox[nI,C_MAIORDEC]
		LOG->RECMADEC	:= aListBox[nI,C_RECMADEC] 
		If nI == 1
			LOG->MAIINTGER := nMaiorInt
			LOG->MAIDECGER := nMaiorDec
		Endif
	MsUnlock()
Next

dbCloseArea()
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DefCpoQuan³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para inicializar array com os campos de QUANTIDADE  ³±±
±±³          ³ a serem considerados.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DefCpoQuant()            			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA - Array com os campos de quantidade                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function DefCpoQuant()
Local aCampos

aCampos := {}
// SA5
aAdd(aCampos,"A5_QUANT01")
aAdd(aCampos,"A5_QUANT02")
aAdd(aCampos,"A5_QUANT03")
aAdd(aCampos,"A5_QUANT04")
aAdd(aCampos,"A5_QUANT05")
aAdd(aCampos,"A5_QUANT06")
aAdd(aCampos,"A5_QUANT07")
aAdd(aCampos,"A5_QUANT08")
aAdd(aCampos,"A5_QUANT09")
aAdd(aCampos,"A5_QUANT10")
aAdd(aCampos,"A5_QUANT11")
aAdd(aCampos,"A5_QUANT12")
// SB1
aAdd(aCampos,"B1_LM")
aAdd(aCampos,"B1_ESTSEG")
aAdd(aCampos,"B1_EMIN")
aAdd(aCampos,"B1_LE")
aAdd(aCampos,"B1_EMAX")
aAdd(aCampos,"B1_LOTVEN")
// SB2
aAdd(aCampos,"B2_QFIM")
aAdd(aCampos,"B2_QATU")
aAdd(aCampos,"B2_QEMP")
aAdd(aCampos,"B2_QEMPN")
aAdd(aCampos,"B2_RESERVA")
aAdd(aCampos,"B2_QPEDVEN")
aAdd(aCampos,"B2_NAOCLAS")
aAdd(aCampos,"B2_SALPEDI")
aAdd(aCampos,"B2_QTNP")
aAdd(aCampos,"B2_QNPT")
aAdd(aCampos,"B2_QTER")
aAdd(aCampos,"B2_QFIM2")			// 2a UM
aAdd(aCampos,"B2_QACLASS")
aAdd(aCampos,"B2_QEMPSA")
aAdd(aCampos,"B2_QEMPPRE")
aAdd(aCampos,"B2_SALPPRE")
aAdd(aCampos,"B2_QEMP2")			// 2a UM
aAdd(aCampos,"B2_QEMPN2")		// 2a UM
aAdd(aCampos,"B2_RESERV2")		// 2a UM
aAdd(aCampos,"B2_QPEDVE2")		// 2a UM
aAdd(aCampos,"B2_QEPRE2")		// 2a UM
aAdd(aCampos,"B2_QFIMFF")
aAdd(aCampos,"B2_SALPED2")		// 2a UM
aAdd(aCampos,"B2_QEMPPRJ")
aAdd(aCampos,"B2_QEMPPR2")		// 2a UM 
aAdd(aCampos,"B2_QTSEGUM")
// SB3
aAdd(aCampos,"B3_Q01")
aAdd(aCampos,"B3_Q02")
aAdd(aCampos,"B3_Q03")
aAdd(aCampos,"B3_Q04")
aAdd(aCampos,"B3_Q05")
aAdd(aCampos,"B3_Q06")
aAdd(aCampos,"B3_Q07")
aAdd(aCampos,"B3_Q08")
aAdd(aCampos,"B3_Q09")
aAdd(aCampos,"B3_Q10")
aAdd(aCampos,"B3_Q11")
aAdd(aCampos,"B3_Q12")
aAdd(aCampos,"B3_MEDIA")
// SB6
aAdd(aCampos,"B6_QUANT")
aAdd(aCampos,"B6_QTSEGUM")		// 2a UM
aAdd(aCampos,"B6_QULIB")
aAdd(aCampos,"B6_SALDO")
// SB7
aAdd(aCampos,"B7_QUANT")
aAdd(aCampos,"B7_QTSEGUM")		// 2a UM
// SB8
aAdd(aCampos,"B8_QTDORI")
aAdd(aCampos,"B8_SALDO")
aAdd(aCampos,"B8_EMPENHO")
aAdd(aCampos,"B8_QEMPPRE")
aAdd(aCampos,"B8_QACLASS")
aAdd(aCampos,"B8_SALDO2")		// 2a UM
aAdd(aCampos,"B8_QTDORI2")		// 2a UM
aAdd(aCampos,"B8_EMPENH2")		// 2a UM
aAdd(aCampos,"B8_QEPRE2")		// 2a UM
aAdd(aCampos,"B8_QACLAS2")		// 2a UM
// SB9
aAdd(aCampos,"B9_QINI")			
aAdd(aCampos,"B9_QISEGUM")		// 2a UM
// SBC
aAdd(aCampos,"BC_QUANT")
aAdd(aCampos,"BC_QTSEGUM")		// 2a UM
aAdd(aCampos,"BC_QTDDEST")
aAdd(aCampos,"BC_QTDDES2")		// 2a UM
// SBF
aAdd(aCampos,"BF_QUANT")
aAdd(aCampos,"BF_EMPENHO")
aAdd(aCampos,"BF_QEMPPRE")
aAdd(aCampos,"BF_QTSEGUM")		// 2a UM
aAdd(aCampos,"BF_EMPEN2")		// 2a UM
aAdd(aCampos,"BF_QEPRE2")		// 2a UM
// SBH
aAdd(aCampos,"BH_QUANT")
// SBJ
aAdd(aCampos,"BJ_QINI")
aAdd(aCampos,"BJ_QISEGUM")		// 2a UM
// SBK
aAdd(aCampos,"BK_QINI")
aAdd(aCampos,"BK_QISEGUM")		// 2a UM
// SBL
aAdd(aCampos,"BL_DEMANDA")
aAdd(aCampos,"BL_QTDFOR1")
aAdd(aCampos,"BL_QTDFOR2")
aAdd(aCampos,"BL_QTDFOR3")
aAdd(aCampos,"BL_QTDFOR4")
// SBZ
aAdd(aCampos,"BZ_EMIN")
aAdd(aCampos,"BZ_ESTSEG")
aAdd(aCampos,"BZ_LE")
aAdd(aCampos,"BZ_LM")
aAdd(aCampos,"BZ_EMAX")
// SC0
aAdd(aCampos,"C0_QUANT")
aAdd(aCampos,"C0_QTDORIG")
aAdd(aCampos,"C0_QTDPED")
aAdd(aCampos,"C0_QTDELIM")
// SC1
aAdd(aCampos,"C1_QUANT")
aAdd(aCampos,"C1_QTSEGUM")		// 2a UM
aAdd(aCampos,"C1_QUJE")
aAdd(aCampos,"C1_QUJE2")			// 2a UM
aAdd(aCampos,"C1_QTDORIG")
// SC2
aAdd(aCampos,"C2_QUANT")
aAdd(aCampos,"C2_QTSEGUM")		// 2a UM
aAdd(aCampos,"C2_QUJE")
aAdd(aCampos,"C2_PERDA")
aAdd(aCampos,"C2_QTUPROG")
// SC3
aAdd(aCampos,"C3_QUANT")
aAdd(aCampos,"C3_QTSEGUM")		// 2a UM
aAdd(aCampos,"C3_QUJE")
aAdd(aCampos,"C3_QTIMP")
// SC4
aAdd(aCampos,"C4_QUANT")	
// SC6
aAdd(aCampos,"C6_QTDVEN")
aAdd(aCampos,"C6_QTDLIB")
aAdd(aCampos,"C6_QTDLIB2")		// 2a UM
aAdd(aCampos,"C6_SLDALIB")
aAdd(aCampos,"C6_UNSVEN")		// 2a UM
aAdd(aCampos,"C6_QTDENT")
aAdd(aCampos,"C6_QTDENT2")		// 2a UM
aAdd(aCampos,"C6_QTDRESE")
aAdd(aCampos,"C6_QTDEMP")
aAdd(aCampos,"C6_QTDEMP2")		// 2a UM
// SC7
aAdd(aCampos,"C7_QUANT")
aAdd(aCampos,"C7_QTSEGUM")		// 2a UM
aAdd(aCampos,"C7_QUJE")
aAdd(aCampos,"C7_QTDACLA")
aAdd(aCampos,"C7_QTDSOL")
// SC8
aAdd(aCampos,"C8_QUANT")
aAdd(aCampos,"C8_QTDCTR")
aAdd(aCampos,"C8_QTSEGUM")		// 2a UM    
// SC9
aAdd(aCampos,"C9_QTDLIB")
aAdd(aCampos,"C9_QTDRESE")
aAdd(aCampos,"C9_QTDLIB2")		// 2a UM
// SCE
aAdd(aCampos,"CE_QUANT")
// SCK 
aAdd(aCampos,"CK_QTDVEN")
// SCL
aAdd(aCampos,"CL_QUANT")
aAdd(aCampos,"CL_QTDVEN")
// SCP
aAdd(aCampos,"CP_QUANT")
aAdd(aCampos,"CP_QTSEGUM")		// 2a UM
aAdd(aCampos,"CP_QUJE")
aAdd(aCampos,"CP_SALBLQ")
// SCQ
aAdd(aCampos,"CQ_QUANT")
aAdd(aCampos,"CQ_QTSEGUM")		// 2a UM
aAdd(aCampos,"CQ_QTDISP")
// SCT
aAdd(aCampos,"CT_QUANT")
// SCY
aAdd(aCampos,"CY_QUANT")
aAdd(aCampos,"CY_QTSEGUM")		// 2a UM
aAdd(aCampos,"CY_QUJE")
aAdd(aCampos,"CY_QTDACLA")
aAdd(aCampos,"CY_QTDSOL")
// SD1
aAdd(aCampos,"D1_QUANT")
aAdd(aCampos,"D1_QTSEGUM")		// 2a UM
aAdd(aCampos,"D1_QTDEDEV")
aAdd(aCampos,"D1_QTDPEDI")
// SD2
aAdd(aCampos,"D2_QUANT")
aAdd(aCampos,"D2_QTSEGUM")		// 2a UM
aAdd(aCampos,"D2_QTDEDEV")
aAdd(aCampos,"D2_QTDEFAT")
aAdd(aCampos,"D2_QTDAFAT")
// SD3
aAdd(aCampos,"D3_QUANT")
aAdd(aCampos,"D3_QTSEGUM")		// 2a UM
aAdd(aCampos,"D3_PERDA")
aAdd(aCampos,"D3_CUSTO1")
// SD4
aAdd(aCampos,"D4_QTDEORI")
aAdd(aCampos,"D4_QSUSP")
aAdd(aCampos,"D4_QUANT")
aAdd(aCampos,"D4_QTSEGUM")		// 2a UM
aAdd(aCampos,"D4_SLDEMP")
aAdd(aCampos,"D4_SLDEMP2")

// SD5
aAdd(aCampos,"D5_QUANT")
aAdd(aCampos,"D5_QTSEGUM")		// 2a UM
// SD6
aAdd(aCampos,"D6_QUANT")
// SD7
aAdd(aCampos,"D7_QTDE")
aAdd(aCampos,"D7_SALDO")
aAdd(aCampos,"D7_QTSEGUM")		// 2a UM
aAdd(aCampos,"D7_SALDO2")		// 2a UM
// SDA
aAdd(aCampos,"DA_QTDORI")
aAdd(aCampos,"DA_SALDO")
aAdd(aCampos,"DA_EMPENHO")
aAdd(aCampos,"DA_QTSEGUM")		// 2a UM
aAdd(aCampos,"DA_QTDORI2")		// 2a UM
aAdd(aCampos,"DA_EMP2")
// SDB
aAdd(aCampos,"DB_QUANT")
aAdd(aCampos,"DB_EMPENHO")
aAdd(aCampos,"DB_QTSEGUM")		// 2a UM
aAdd(aCampos,"DB_EMP2")			// 2a UM
aAdd(aCampos,"DB_QTDORI")
// SDC
aAdd(aCampos,"DC_QUANT")
aAdd(aCampos,"DC_QTDORIG")
aAdd(aCampos,"DC_QTSEGUM")		// 2a UM
// SDD
aAdd(aCampos,"DD_QUANT")
aAdd(aCampos,"DD_SALDO")
aAdd(aCampos,"DD_QTDORIG")
aAdd(aCampos,"DD_QTSEGUM")		// 2a UM
aAdd(aCampos,"DD_SALDO2")		// 2a UM
// SFT
aAdd(aCampos,"FT_QUANT")
// SG1
//aAdd(aCampos,"G1_QUANT")		// alterado por Luciano Correa em 27/01/2014 - a estrutura de produtos precisa manter 6 decimais para precisão de cálculo...
// SG4
//aAdd(aCampos,"G4_QUANT")		// alterado por Luciano Correa em 27/01/2014 - a estrutura de produtos precisa manter 6 decimais para precisão de cálculo...
// SG7
aAdd(aCampos,"G7_QUANT")
// SGG
//aAdd(aCampos,"GG_QUANT")			// alterado por Luciano Correa em 27/01/2014 - a estrutura de produtos precisa manter 6 decimais para precisão de cálculo...
//aAdd(aCampos,"GG_QTSEGUM")		// alterado por Luciano Correa em 27/01/2014 - a estrutura de produtos precisa manter 6 decimais para precisão de cálculo...
// SH6
aAdd(aCampos,"H6_QTDPROD")
aAdd(aCampos,"H6_QTDPERD")
aAdd(aCampos,"H6_PERDANT")
aAdd(aCampos,"H6_QTDPRO2")		// 2a UM
// SH8
aAdd(aCampos,"H8_QUANT")
// SHC
aAdd(aCampos,"HC_QUANT")
// SHD
aAdd(aCampos,"HD_QUANT")
// SJ3
aAdd(aCampos,"J3_QUAR01")
aAdd(aCampos,"J3_QUAR02")
aAdd(aCampos,"J3_QUAR03")
aAdd(aCampos,"J3_QUAR04")
aAdd(aCampos,"J3_QUAR05")
aAdd(aCampos,"J3_QUAR06")
aAdd(aCampos,"J3_QUAR07")
aAdd(aCampos,"J3_QUAR08")
aAdd(aCampos,"J3_QUAR09")
aAdd(aCampos,"J3_QUAR10")
aAdd(aCampos,"J3_QUAR11")
aAdd(aCampos,"J3_QUAR12")
// SL2
aAdd(aCampos,"L2_QUANT")
// SL3
aAdd(aCampos,"L3_QUANT01")
aAdd(aCampos,"L3_QUANT02")
aAdd(aCampos,"L3_QUANT03")
aAdd(aCampos,"L3_QUANT04")
aAdd(aCampos,"L3_QUANT05")
aAdd(aCampos,"L3_QUANT06")
aAdd(aCampos,"L3_QUANT07")
aAdd(aCampos,"L3_QUANT08")
aAdd(aCampos,"L3_QUANT09")
aAdd(aCampos,"L3_QUANT10")
aAdd(aCampos,"L3_QUANT11")
aAdd(aCampos,"L3_QUANT12")
// SLR
aAdd(aCampos,"LR_QUANT")
// STL
aAdd(aCampos,"TL_QUANTID")
// SU3
aAdd(aCampos,"U3_QTMIN")
// SUB
aAdd(aCampos,"UB_QUANT")
// AB5
aAdd(aCampos,"AB5_QUANT")
// AB8
aAdd(aCampos,"AB8_QUANT")
// ABG
aAdd(aCampos,"ABG_QUANT")
// AFA
aAdd(aCampos,"AFA_QUANT")
// CNB
aAdd(aCampos,"CNB_QUANT")
// CNE
aAdd(aCampos,"CNE_QTDSOL")
aAdd(aCampos,"CNE_QTAMED")
aAdd(aCampos,"CNE_QUANT")
aAdd(aCampos,"CNE_QTDORI")
// DA1
aAdd(aCampos,"DA1_QTDLOT")

Return aCampos


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DefCpoVlrU³ Autor ³ Expedito Mendonca Jr  ³ Data ³21/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para inicializar array com os campos de VALOR UNIT. ³±±
±±³          ³ a serem considerados.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DefCpoVlrUnit()          			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA - Array com os campos de valor unitario               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function DefCpoVlrUnit()
Local aCpoVlrUnit

aCpoVlrUnit := {}
// SA5
aAdd(aCpoVlrUnit,"A5_PRECO01")
aAdd(aCpoVlrUnit,"A5_PRECO02")
aAdd(aCpoVlrUnit,"A5_PRECO03")
aAdd(aCpoVlrUnit,"A5_PRECO04")
aAdd(aCpoVlrUnit,"A5_PRECO05")
aAdd(aCpoVlrUnit,"A5_PRECO06")
aAdd(aCpoVlrUnit,"A5_PRECO07")
aAdd(aCpoVlrUnit,"A5_PRECO08")
aAdd(aCpoVlrUnit,"A5_PRECO09")
aAdd(aCpoVlrUnit,"A5_PRECO10")
aAdd(aCpoVlrUnit,"A5_PRECO11")
aAdd(aCpoVlrUnit,"A5_PRECO12")
// SA7
aAdd(aCpoVlrUnit,"A7_PRECO01")
aAdd(aCpoVlrUnit,"A7_PRECO02")
aAdd(aCpoVlrUnit,"A7_PRECO03")
aAdd(aCpoVlrUnit,"A7_PRECO04")
aAdd(aCpoVlrUnit,"A7_PRECO05")
aAdd(aCpoVlrUnit,"A7_PRECO06")
aAdd(aCpoVlrUnit,"A7_PRECO07")
aAdd(aCpoVlrUnit,"A7_PRECO08")
aAdd(aCpoVlrUnit,"A7_PRECO09")
aAdd(aCpoVlrUnit,"A7_PRECO10")
aAdd(aCpoVlrUnit,"A7_PRECO11")
aAdd(aCpoVlrUnit,"A7_PRECO12")
// SB1
aAdd(aCpoVlrUnit,"B1_PRV1")
aAdd(aCpoVlrUnit,"B1_CUSTD")
aAdd(aCpoVlrUnit,"B1_UPRC") 
// SB2
aAdd(aCpoVlrUnit,"B2_CM1")
aAdd(aCpoVlrUnit,"B2_CM2")
aAdd(aCpoVlrUnit,"B2_CM3")
aAdd(aCpoVlrUnit,"B2_CM4")
aAdd(aCpoVlrUnit,"B2_CM5")
aAdd(aCpoVlrUnit,"B2_CMFIM1")
aAdd(aCpoVlrUnit,"B2_CMFIM2")
aAdd(aCpoVlrUnit,"B2_CMFIM3")
aAdd(aCpoVlrUnit,"B2_CMFIM4")
aAdd(aCpoVlrUnit,"B2_CMFIM5")
aAdd(aCpoVlrUnit,"B2_CMRP1")
aAdd(aCpoVlrUnit,"B2_CMRP2")
aAdd(aCpoVlrUnit,"B2_CMRP3")
aAdd(aCpoVlrUnit,"B2_CMRP4")
aAdd(aCpoVlrUnit,"B2_CMRP5")
// SB6
aAdd(aCpoVlrUnit,"B6_PRUNIT")
// SB8
aAdd(aCpoVlrUnit,"B8_PRCLOT")
// SB9
aAdd(aCpoVlrUnit,"B9_CUSTD")
aAdd(aCpoVlrUnit,"B9_CM1")
aAdd(aCpoVlrUnit,"B9_CM2")
aAdd(aCpoVlrUnit,"B9_CM3")
aAdd(aCpoVlrUnit,"B9_CM4")
aAdd(aCpoVlrUnit,"B9_CM5")
// SBZ
aAdd(aCpoVlrUnit,"BZ_UPRC")
aAdd(aCpoVlrUnit,"BZ_CUSTD")
// SC1
aAdd(aCpoVlrUnit,"C1_VUNIT")
aAdd(aCpoVlrUnit,"C1_PRECO")
// SC3
aAdd(aCpoVlrUnit,"C3_PRECO")
aAdd(aCpoVlrUnit,"C3_AVISTA")
// SC6
aAdd(aCpoVlrUnit,"C6_PRCVEN")
aAdd(aCpoVlrUnit,"C6_PRUNIT")
// SC7
aAdd(aCpoVlrUnit,"C7_PRECO")
// SC8
aAdd(aCpoVlrUnit,"C8_AVISTA")
aAdd(aCpoVlrUnit,"C8_PRECO")
// SC9
aAdd(aCpoVlrUnit,"C9_PRCVEN")
// SCK
aAdd(aCpoVlrUnit,"CK_PRCVEN")
aAdd(aCpoVlrUnit,"CK_PRUNIT")
// SCY
aAdd(aCpoVlrUnit,"CY_PRECO")
// SD1
aAdd(aCpoVlrUnit,"D1_VUNIT")
aAdd(aCpoVlrUnit,"D1_PRUNDA")
// SD2
aAdd(aCpoVlrUnit,"D2_PRCVEN")
aAdd(aCpoVlrUnit,"D2_PRUNIT")
aAdd(aCpoVlrUnit,"D2_VARPRUN")
aAdd(aCpoVlrUnit,"D2_PRUNDA")
// SD3
aAdd(aCpoVlrUnit,"D3_CMRP")
aAdd(aCpoVlrUnit,"D3_CMFIXO")
// SD6
aAdd(aCpoVlrUnit,"D6_VRUNIT")
aAdd(aCpoVlrUnit,"D6_PRCREF")
// SFT
aAdd(aCpoVlrUnit,"FT_PRCUNIT")
// SGA
aAdd(aCpoVlrUnit,"GA_PRCVEN")
// SL2
aAdd(aCpoVlrUnit,"L2_VRUNIT")
aAdd(aCpoVlrUnit,"L2_PRCTAB")
// SLR
aAdd(aCpoVlrUnit,"LR_VRUNIT")
aAdd(aCpoVlrUnit,"LR_PRCTAB")
// SU2
aAdd(aCpoVlrUnit,"U2_PRECO") 
// SUB
aAdd(aCpoVlrUnit,"UB_VRUNIT")
aAdd(aCpoVlrUnit,"UB_PRCTAB")
// DA1
aAdd(aCpoVlrUnit,"DA1_PRCBAS")
aAdd(aCpoVlrUnit,"DA1_PRCVEN")
// AAN
aAdd(aCpoVlrUnit,"AAN_VLRUNI")
// AFA
aAdd(aCpoVlrUnit,"AFA_CUSTD")
// AB5
aAdd(aCpoVlrUnit,"AB5_VUNIT")
aAdd(aCpoVlrUnit,"AB5_PRCLIS")
// AB8
aAdd(aCpoVlrUnit,"AB8_VUNIT")
aAdd(aCpoVlrUnit,"AB8_PRCLIS")
// CNB
aAdd(aCpoVlrUnit,"CNB_VLUNIT")
// CNE
aAdd(aCpoVlrUnit,"CNE_VLUNIT")
aAdd(aCpoVlrUnit,"CNE_VUNORI")
// Especificos
aAdd(aCpoVlrUnit,"UB_PRCFOB")
aAdd(aCpoVlrUnit,"C6_PRCFOB")
aAdd(aCpoVlrUnit,"D2_PRCFOB")
aAdd(aCpoVlrUnit,"DA1_PRRICM")

Return aCpoVlrUnit


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DefCpoVlrT³ Autor ³ Expedito Mendonca Jr  ³ Data ³28/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para inicializar array com os campos de VALOR TOTAL ³±±
±±³          ³ a serem considerados.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DefCpoVlrTot()           			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA - Array com os campos de valor total                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function DefCpoVlrTot()
Local aCpoVlrTot

aCpoVlrTot := {}

// SB2
aAdd(aCpoVlrTot,"B2_VFIM1")
aAdd(aCpoVlrTot,"B2_VFIM2")
aAdd(aCpoVlrTot,"B2_VFIM3")
aAdd(aCpoVlrTot,"B2_VFIM4")
aAdd(aCpoVlrTot,"B2_VFIM5")
aAdd(aCpoVlrTot,"B2_VATU1")
aAdd(aCpoVlrTot,"B2_VATU2")
aAdd(aCpoVlrTot,"B2_VATU3")
aAdd(aCpoVlrTot,"B2_VATU4")
aAdd(aCpoVlrTot,"B2_VATU5")
// SB9
aAdd(aCpoVlrTot,"B9_VINI1")
aAdd(aCpoVlrTot,"B9_VINI2")
aAdd(aCpoVlrTot,"B9_VINI3")
aAdd(aCpoVlrTot,"B9_VINI4")
aAdd(aCpoVlrTot,"B9_VINI5")
// SC2
aAdd(aCpoVlrTot,"C2_VINI1")
aAdd(aCpoVlrTot,"C2_VINI2")
aAdd(aCpoVlrTot,"C2_VINI3")
aAdd(aCpoVlrTot,"C2_VINI4")
aAdd(aCpoVlrTot,"C2_VINI5")
aAdd(aCpoVlrTot,"C2_VFIM1")
aAdd(aCpoVlrTot,"C2_VFIM2")
aAdd(aCpoVlrTot,"C2_VFIM3")
aAdd(aCpoVlrTot,"C2_VFIM4")
aAdd(aCpoVlrTot,"C2_VFIM5")
// SD1
aAdd(aCpoVlrTot,"D1_CUSTO")
aAdd(aCpoVlrTot,"D1_CUSTO2")
aAdd(aCpoVlrTot,"D1_CUSTO3")
aAdd(aCpoVlrTot,"D1_CUSTO4")
aAdd(aCpoVlrTot,"D1_CUSTO5")
// SD2
aAdd(aCpoVlrTot,"D2_CUSTO1")
aAdd(aCpoVlrTot,"D2_CUSTO2")
aAdd(aCpoVlrTot,"D2_CUSTO3")
aAdd(aCpoVlrTot,"D2_CUSTO4")
aAdd(aCpoVlrTot,"D2_CUSTO5")
// SD3
aAdd(aCpoVlrTot,"D3_CUSTO1")
aAdd(aCpoVlrTot,"D3_CUSTO2")
aAdd(aCpoVlrTot,"D3_CUSTO3")
aAdd(aCpoVlrTot,"D3_CUSTO4")
aAdd(aCpoVlrTot,"D3_CUSTO5")

Return aCpoVlrTot


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSx1    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 25/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica/cria SX1 a partir de matriz para verificacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Siga                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ := 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next
