#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO2     ºAutor  ³Microsiga           º Data ³  06/16/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

uSER FUNCTION job_AJUSTSDE()


RpcSetType(3)
RpcSetEnv("01", "01",,,"SX6")

cAliasTMP :=  "QrySDE"

BEGINSQL ALIAS cAliasTMP
	
	SELECT * FROM SDEERRO WHERE D_E_L_E_T_ = '' ORDER BY DE_FILIAL, DE_DOC, DE_ITEMNF, DE_SERIE, DE_FORNECE, DE_LOJA
	
ENDSQL

DBSelectArea(cAliasTMP)
While !eof()
	cChave := QrySDE->( DE_FILIAL+ DE_DOC+ DE_ITEMNF+ DE_SERIE+ DE_FORNECE+ DE_LOJA)
	nItem := 1
	While !eof() .and. cChave == DE_FILIAL+ DE_DOC+ DE_ITEMNF+ DE_SERIE+ DE_FORNECE+ DE_LOJA
		
		cSQL := "UPDATE SDEERRO SET DE_ITEM = '"+ STRZERO(nITEM,2) + "' WHERE R_E_C_N_O_ = " + STR(QRYSDE->R_E_C_N_O_)
		IF TCSQLEXEC(cSQL) <> 0
		   MSGAlert("Houve problemas no update") 
        endif
		nItem++              
		
		DBSelectArea(cAliasTMP)
		DBSkip()
	END
END

qrySDE->(DBCloseArea())

RETURN NIL
