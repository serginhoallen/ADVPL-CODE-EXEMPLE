#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PURASB1   ºAutor  ³Josue Valente       º Data ³  14/07/2017 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao de campos no SB1: B1_CEST                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER LTDA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PURASB1()

	SetPrvt("CCOD,CDESCRI,CCAMPO,_DIRTEMP,CCONT")
      
	_dirTemp := "\ARQTEMP\"	//Upper( AllTrim( GetMV("MV_DIRTEMP") ) )
	cCod	:= Space(13)

    @ 150,001 TO 410,620 DIALOG oDlg TITLE OemToAnsi("ESTOQUE - Atualizacao de Campos no Cadastro de Produtos")
    @ 002,005 TO 110,305
    @ 010,010 Say OemToAnsi("Este Programa atualiza os campos B1_CEST") 
	@ 020,010 Say OemToAnsi("atraves de um arquivo previamente preparado \ARQTEMP\SB1CEST.DBF")

    @ 120,010 Say OemToAnsi("Confirme para Atualizar")
    @ 115,228 BUTTON "_Atualizar" SIZE 35,12 ACTION ATUALIZAVP()
    @ 115,268 BUTTON "_Sair"     SIZE 35,12 ACTION Close(oDlg)
    
    Activate Dialog oDlg Centered

Return(nil)

Static Function ATUALIZAVP()

	If !File(_dirTemp + "SB1CEST.DBF")
    	MsgAlert("Arquivo SB1CEST.DBF nao encontrado.","Atencao!")
    	Close(Odlg)
    	Return
 	Endif

	//Abrir arquivo origem
	IF SELECT("DES") # 0
   		DES->( DBCLOSEAREA() )
	ENDIF

	dbUseArea(.T.,"dbfcdxads",_dirTemp + "SB1CEST","DES")

	//criar indice no arquivo origem
	Index on DES->B1_CODBAD TO &(_dirTemp) + "DESINDX"

	dbGotop()

	Processa({|| RunCont()},"Atualizando Campos...")
	Return

	Static Function RunCont()
	ProcRegua(RecCount())

	cCont	:= 0

	Do While !EOF()

		IncProc()
				
		cCod		:= AllTrim(DES->B1_CODBAD)

		dbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek( xFilial("SB1") + cCod )
		
			cCont	:= cCont + 1

			Begin Transaction
				RecLock("SB1",.F.)
/*
					If SubStr(SB1->B1_DESC,1,5) <> "*DES*"
						SB1->B1_DESC	:= "*DES*" + SB1->B1_DESC
					Endif

					SB1->B1_HOMOL	:= "B"
					SB1->B1_TKPHOUT	:= "S"
*/
					SB1->B1_CEST	:= DES->B1_CEST		//"1"

				MsUnLock()  //dbUnlock()
			End Transaction

		Endif
		
		DbSelectArea("DES")
		dbSkip()		
			
	Enddo		

	MsgInfo(cCont,"QtdProc")

	Close INDEXES // Fecha Indice do VPADRAO
	DES->( DBCLOSEAREA() )

	Close(oDlg)

Return()
