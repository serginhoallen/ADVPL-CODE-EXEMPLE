#include "rwmake.ch"        
#include "Topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AJUSTSRZ ºAutor  ³Cesar Chena         º Data ³ 06/05/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta tabela SRZ para eliminacao de duplicidades          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AJUSTSRZ()

Private _aAreaOld := GetArea()

@ 96,42  TO 343,505 DIALOG oDlg1 TITLE oemtoansi("Ajuste da tabela SRZ")
@ 08,10  TO 94,222
@ 21,14  SAY "Este programa tem como objetivo o ajuste da tabela SRZ"    SIZE 200,15
@ 30,14  SAY "eliminando duplicidades"                                   SIZE 200,15
@ 39,14  SAY "RUST/RESINAR"                                              SIZE 200,15
                      
/****** Object:  Index [SRZ010_UNQ]    Script Date: 05/06/2009 18:38:23 ******/
/*
CREATE UNIQUE NONCLUSTERED INDEX [SRZ010_UNQ] ON [dbo].[SRZ010] 
(
	[RZ_FILIAL] ASC,
	[RZ_CC] ASC,
	[RZ_MAT] ASC,
	[RZ_PD] ASC,
	[RZ_TPC] ASC,
	[RZ_TIPO] ASC,
	[R_E_C_D_E_L_] ASC
)WITH (PAD_INDEX  = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF) ON [PRIMARY]
*/

@ 101,135 BMPBUTTON TYPE 1 ACTION Processa({|| Processo(.T.)})   // ImpSis(.T.)
@ 101,165 BMPBUTTON TYPE 2 ACTION Processa({|| Processo(.F.)})   // ImpSis(.F.)   //Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED

RestArea(_aAreaOld)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ IMPSIS   ºAutor  ³Cesar Chena         º Data ³  27/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importacao dos dados                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atmosfera                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Processo(vlValor)  

IF vlValor == .T.

	Close(oDlg1)

	Use \TEMP\SRZ011.DBF New Shared Alias SRZ1
	IF neterr() == .T.
		Alert("Nao foi possivel abrir o arquivo SRZ011.DBF !!!")
		Return (nil)
	Endif
	Index on RZ_FILIAL+RZ_CC+RZ_MAT+RZ_PD+RZ_TPC+RZ_TIPO to \TEMP\SRZ1

	Use \TEMP\SRZ010.DBF New Shared Alias SRZ
	IF neterr() == .T.
		Alert("Nao foi possivel abrir o arquivo SRZ010.DBF !!!")
		Return (nil)
	Endif
	INDEX ON RZ_FILIAL+RZ_CC+RZ_MAT+RZ_PD+RZ_TPC+RZ_TIPO TO \TEMP\SRZ

	dbSelectArea("SRZ1")

	/*	    
	// Filtra dados se necessario
	vpTmpInd := criatrab(Nil,.F.)
	cFilTemp := 'CAMPO8 >= MV_PAR01 .AND. CAMPO8 <= MV_PAR02'	
	DbSelectArea("DAD")
	IndRegua("DAD",vpTmpInd,"CAMPO8+CAMPO7+CAMPO1+CAMPO3+CAMPO2",,cFilTemp,"Preparando arquivo de dados...")
	DbGoTop()
	*/
	
	ProcRegua(SRZ1->(RecCount()))

	While !SRZ1->(eof())
		
        // importa registros
		IncProc("Importando registros...")
		_RZ_FILIAL  := SRZ1->RZ_FILIAL
		_RZ_CC      := SRZ1->RZ_CC
		_RZ_PD      := SRZ1->RZ_PD
		_RZ_HRS     := SRZ1->RZ_HRS
		_RZ_VAL     := SRZ1->RZ_VAL
		_RZ_OCORREN := SRZ1->RZ_OCORREN				
		_RZ_TIPO    := SRZ1->RZ_TIPO
		_RZ_TPC     := SRZ1->RZ_TPC
		_RZ_MAT     := SRZ1->RZ_MAT

		// grava dados unicos no SRZ oficial
		
		dbSelectArea("SRZ")
		If !dbseek(_RZ_FILIAL,_RZ_CC,_RZ_MAT,_RZ_PD,_RZ_TPC,_RZ_TIPO,.t.)
			If RecLock("SRZ",.T.)        
				SRZ->RZ_FILIAL  := _RZ_FILIAL  
				SRZ->RZ_CC	    := _RZ_CC     
				SRZ->RZ_PD	    := _RZ_PD     
				SRZ->RZ_HRS     := _RZ_HRS    
				SRZ->RZ_VAL     := _RZ_VAL    
				SRZ->RZ_OCORREN := _RZ_OCORREN				
				SRZ->RZ_TIPO    := _RZ_TIPO   
				SRZ->RZ_TPC     := _RZ_TPC    
				SRZ->RZ_MAT     := _RZ_MAT
				MsUnlock()
        	Endif
		Endif
	
		dbSelectArea("SRZ1")
		SRZ1->(DbSkip())
	
	End
Else

	Close(oDlg1)

Endif

SRZ->(DbCloseArea())
SRZ1->(DbCloseArea())

// EXCLUI ARQUIVO TEMPORARIO
//Ferase(vpTmpInd+OrdBagExt())

Return

