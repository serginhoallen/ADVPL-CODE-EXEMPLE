*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | A103BRCC | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 08/11/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Botao para importar rateios de uma planilha .csv salva 	 |*
*|               Este fonte possui outros pontos de entradas da Funcao		 |*	
*|				MATA103 afim de centralizar toda a operacao                  |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 08/11/2021  |      Criação da Tela e Importar    |*
*|                                       em excel, inserção para arrays e    |*
*| 										 outras validações                   |*
*+-------------------+-------------+-----------------------------------------+*


#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'




User Function A103BRCC()

Local aRet := {{'AUTOM',{|| imp_excel() },"Importar Excel"}}


Return (aRet)


Static Function imp_excel()

    Private oTelaIni
	Private cArquivo    :=	""
	Private cArquivo2   :=	""
	Private cArquivo3   :=	""
	Private oFile 	    := 	Nil
	Private oDest 	    := 	Nil
	Private oConfirm    := 	Nil
 

	@ 50,51 TO 180,351 DIALOG oTelaIni TITLE 'Importacao Excel'
	@ 002,002 TO 040,150 OF oTelaIni Pixel

	@ 005,008 Say "Arquivo de Importacao"  OF oTelaIni Pixel

	@ 014,008 MSGET  oFile VAR cArquivo WHEN .F. SIZE 100,09  OF oTelaIni Pixel

	@ 014,114 BUTTON "Abrir"    SIZE 30,11  ACTION (abrir_excel())             OF oTelaIni Pixel

	@ 050,59 BUTTON oConfirm PROMPT "Confirmar" 	SIZE 30,12 	ACTION (Ler_excel()) Message "Confirmar ImportaÃ§Ã£o"  OF oTelaIni Pixel

	Activate Dialog oTelaIni Centered        


Return 


Static Function abrir_excel()


private cTmp := getTempPath()
    
    cArquivo := tFileDialog( "Arquivos texto (*.csv) ", 'Selecao de Arquivos',, cTmp, .F., GETF_MULTISELECT ) 


Return



Static Function Ler_excel()

	Local cLinha := ""
    Local aDados := {}
    Local nI
	Local nSomaRateio := 0
	Local cRegra2 := ""
	Local cRegra1 := ""
	Static aItem

    If Empty(cArquivo)
        MsgStop("Por favor, verifique os locais dos arquivos ", "Erro")
        RETURN
	else 
		FT_FUse(cArquivo)
        FT_FGoTop()

        While !FT_FEOF()     //Leio
            cLinha := FT_FREADLN()
            IncProc("Lendo arquivo texto...") 
            AADD(aDados,Separa(cLinha,";",.T.))
            FT_FSKIP()
        End


		//Validação para rateio ser 100% e item contabil estar na CTD
		For nI := 2 to len(aDados)
			If !empty(aDados[nI][1])  
				nSomaRateio += val(Strtran(aDados[nI][1],",","."))
			endif

			If !Empty(aDados[nI][2])
				dbSelectArea("CTT")
				dbSetOrder(1)
				iF !(DBSEEK( XFILIAL("CTT")+ aDados[nI][2]) .AND. !A103VldCC({.T.,.T.,.T.,.T.})) .AND. !CTB105CC(aDados[nI][2])
					MsgStop("Centro de custo " + aDados[nI][2] + " nao existe e ", "Erro")
					Return
				else
					If !Empty(CTT->CTT_RGNV2)
						cRegra2 := CTT->CTT_RGNV2
					Endif

					If !Empty(CTT->CTT_CRGNV1)
						cRegra1 := CTT->CTT_CRGNV1
					Endif
				ENDIF
				CTT->(DbcloseArea())
			endif

			If !Empty(aDados[nI][3])
				dbSelectArea("CT1")
				dbSetOrder(1)
				If !CTB105CTA(aDados[nI][3]) .or. !(DBSEEK(XFILIAL("CT1")+ aDados[nI][3])) 
					MsgStop("Conta Contabil " + aDados[nI][3] + " nao existe ou nao é valido", "Erro")
					Return
				Else 
					If !Empty(cRegra2) .AND. !Empty(CT1->CT1_RGNV2)
						If cRegra2 <> CT1->CT1_RGNV2 
							MsgStop("Item " + aDados[nI][3] + " não esta amarrado com Centro de custo " + aDados[nI][2], "Erro")
							Return
						ENDIF
					Endif

						
					If !Empty(cRegra1) .AND. !Empty(CT1->CT1_RGNV1 )
						If cRegra1 <> CT1->CT1_RGNV1 
							MsgStop("Item " + aDados[nI][3] + " não esta amarrado com Centro de custo " + aDados[nI][2], "Erro")
							Return
						ENDIF
					ENDIF
					
				ENDIF
				CT1->(DbcloseArea())
			Endif

			If !Empty(aDados[nI][4])
				dbSelectArea("CTD")
				dbSetOrder(1)

				If !Ctb105Item(aDados[nI][4]) .or. !(DBSEEK( XFILIAL("CTD")+ aDados[nI][4])) 
					MsgStop("Não existe o item " + aDados[nI][4] + " ou não é valido", "Erro")
					Return
				else
					If !Empty(cRegra2) .AND. !Empty(CTD->CTD_CRGNV2)
						If cRegra2 <> CTD->CTD_CRGNV2
							MsgStop("Item " + aDados[nI][4] + " não esta amarrado com Centro de custo " + aDados[nI][2], "Erro")
							Return
						ENDIF
					ENDIF

					If !Empty(cRegra1) .AND. !Empty(CTD->CTD_CRGNV1)
						If cRegra1 <> CTD->CTD_CRGNV1
							MsgStop("Item " + aDados[nI][4] + " não esta amarrado com Centro de custo " + aDados[nI][2], "Erro")
							Return
						ENDIF
					ENDIF

				Endif
				CTD->(DbcloseArea())	
			ENDIF

			If !Empty(aDados[nI][5])
				If !Ctb105ClVl(aDados[nI][5])
					MsgStop("Não existe a Classe Valor " + aDados[nI][5] + " ou não é valido", "Erro")
					Return
				ENDIF
			Endif
			
		Next nI

		If nSomaRateio <> 100
			FWAlertError("A coluna Rateio não está com a soma igual 100%")
			Return 
		endif
		

		aItem := {}
		SB1->(DbSetOrder(1))
		SB1->(DBSEEK(xFilial("SB1") + aCols[nOrign][2]))
		For nI := 2 to len(aDados)
			If empty(aDados[nI][3])
				aDados[nI][3] := SB1->B1_CTACUST
			Endif
			If !empty(aDados[nI][1]) 
				
				aadd (aItem ,{ "0" + alltrim(STR(nI-1)),;
				val(Strtran(aDados[nI][1],",",".")),;
				aDados[nI][2],;
				aDados[nI][3],;
				aDados[nI][4],;
				aDados[nI][5],;
				"",;
				"SDE",;
				nI-2,;
				.F.})

				
			endif
		Next nI 

		SB1->(DbcloseArea())
		
		oTelaIni:End()
		FWAlertSuccess("O Rateio foi importado do excel com sucesso, clique em cancelar e em seguida recarregue" +;
		" a janela do rateio para conferencia dos itens","Sucesso" )
		
	endif

RETURN

User Function MT100RTX()

Local aColst:= ParamIXB[2]

If Valtype(aItem) == 'A'
	aColst:= aItem
Endif


Return aColst

User Function MT103FIM()

aItem := {}


Return 
