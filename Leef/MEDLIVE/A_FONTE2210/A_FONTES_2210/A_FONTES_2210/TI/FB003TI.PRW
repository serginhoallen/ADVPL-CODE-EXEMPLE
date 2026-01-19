#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณANALISE   บAutor  ณPaulo Soares       บ Data ณ  24/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ |Altera todos os parametros do sistema para operar em modo 
homologa็ใoบฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

User Function FB003TI()
	If FwIsAdmin()
		If !Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
			If FWAlertNoYes("Voc๊ esta utilizando um ambiente de Homologa็ใo?", "Tํtulo FB003TI")
				If FWAlertNoYes("Voc๊ deseja alterar os param๊tros para Homologa็ใo?", "Tํtulo FB003TI")
                    //#######################################################
                    //                PARAMETROS CENTRAL XML
                    //########################################################
                    PUTMV("XM_TSSEXIS ", .F.)
                    PUTMV("XM_MDFEVPD  ", ' ')
                    PUTMV("XM_MDFEC00  ", 2)
                    PUTMV("XM_DIRPOP   ", .F.)  
                    PUTMV("XM_DIRPOP1    ", .F.)
                    //#######################################################
                    //                PARAMETROS KEEP
                    //########################################################
                 FWAlertSuccess("Parametros alterados com sucesso.", "Sucesso")

	            EndIf
	        EndIf
        Else     
        FWAlertInfo("Somente usuarios administradores podem realizar esta a็ใo.", "ATENวรO")
        EndIf
    EndIf   	
Return nil
