#include "rwmake.ch"

User Function IPS011()
Local cAlias	:= "SE1"
Local Ccampo	:= SE1->E1_STATUS
Local cCpo   	:= SE1->E1_STATUS
Local cCampos   :={}
Local cInvert   :=.T.
Local cMarca    := "&"
Local cFuncao   := ""
Local cExpIni   :=""
Local cExpFim   := ""
Local Caval      :=  ""

Local cFuncao   := "EMPTY(SE1->E1_BAIXA)" 
//Local cMarca   

MarkBrow(cAlias,cCampo,cCpo,cCampos,cInvert,cMarca,cfuncao,"",cExpIni,cExpFim,cAval,cFuncao,  , ) 

/*
Local oDlg, oImport, oPath, oBtBrw, oBtOk, oBtCan

define msDialog oDlg title Alltrim( T_Files->T_DESC ) from 00,00 to 060,500 pixel

define sButton oBtOk  from 003,218 type 1 action (nOpcA := 1, oDlg:End()) enable of oDlg pixel
define sButton oBtCan from 018,218 type 2 action (nOpcA := 0, oDlg:End()) enable of oDlg pixel

@ 005, 005 CheckBox oImport	var lImport prompt 'Importar este arquivo'	size 060,08 of oDlg pixel when ( T_Files->T_OBRIG <> 'S' )

define sButton oBtBrw from 018,004 type 4 action ( cPath := cGetFile(cPath), oPath:Refresh() ) enable of oDlg pixel

@ 020, 035 msGet	oPath	var cPath									size 175,08 of oDlg pixel

activate msdialog oDlg center

if nOpcA == 1
	RecLock( "T_Files", .F. )
	T_Files->T_PATH	:= cPath
	T_Files->T_OK	:= if( lImport, cMarca, '' )
	T_Files->( msUnlock() )
endif
 */
Return