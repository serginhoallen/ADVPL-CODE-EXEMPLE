#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} CALLFUNC
Dialog para facilitar a chamada de funções e expressões sem precisar abrir todo o ERP
@type function
@version 
@author Marcelo Alberto Lauschner
@since 03/07/2020
@return return_type, return_description
/*/
User Function CALLFUNC()

	Private cFunc := Space(50)
	Private cProg := Space(10)
	Private cForm := space(2500)
	Private aTabelas := {"SX1","SX2","SX3","SX6","SX5","SB1","SB8"}


	If (Select("SM0") == 0)
		RPCSetEnv("01","0101","spark","spark#77" ,"COM"/*cEnvMod*/,/*cFunName*/,aTabelas)
	Endif

    DEFINE MSDIALOG oDlg1 Title OemToAnsi("Digite o nome da Função.") FROM 001,001 TO 360,650 PIXEL
	@ 011,006 Say "Função: " Pixel of oDlg1
	@ 010,050 MsGe cfunc Size 150,10 Pixel Of oDlg1
	
    @ 031,006 Say "Programa" Pixel of oDlg1
	@ 030,050 MsGet cProg Size 250,10 Pixel Of oDlg1
	
    @ 051,006 Say "Expressão Advpl" Pixel of oDlg1
	@ 050,050 Get cForm of oDlg1 MEMO Size 250,100 Pixel
	
    @ 160,050 BUTTON "Confirma" Size 70,10 Action (ExecFun())	Pixel Of oDlg1
	@ 160,150 BUTTON "Cancela" Size 70,10 Action (oDlg1:End())	Pixel Of oDlg1
	
	ACTIVATE MsDialog oDlg1 Centered

Return


Static Function  ExecFun()

	
	If !Empty(cFunc)
		If !Empty(cProg)
			MsgInfo("Somente uma função pode ser executada por vez","Erro ")
			Return
		Endif
	
		&("U_"+cfunc+IIf(At("(",cFunc)==0,"()",""))
	Endif

	If !Empty(cProg)
		&(cProg+"()")
	Endif
	
	If !Empty(cForm)
		fExecuta()
	Endif

Return


Static Function fExecuta()
    
    Local aArea    := GetArea()
    Local cFormula := Alltrim(cForm)
    Local cError   := ""
    Local bError   := ErrorBlock({ |oError| cError := oError:Description})
    
    //Se tiver conteúdo digitado
    If ! Empty(cFormula)
        //Inicio a utilização da tentativa
        Begin Sequence
            &(cFormula)
        End Sequence
         
        //Restaurando bloco de erro do sistema
        ErrorBlock(bError)
         
        //Se houve erro, será mostrado ao usuário
        If ! Empty(cError)
            MsgStop("Houve um erro na fórmula digitada: "+Chr(13)+cError, "Atenção")
        EndIf
    EndIf
     
    RestArea(aArea)
Return




Static Function SchedDef()

	// aReturn[1] - Tipo

	// aReturn[2] - Pergunte

	// aReturn[3] - Alias

	// aReturn[4] - Array de ordem

	// aReturn[5] - Titulo

Return { "R", "PARAMDEF", "SA1", {"Codigo", "Nome"}, "Título" }


