
#INCLUDE "rwmake.ch"
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ХХХХХХХХХХ-ХХХХХХХХХХАХХХХХХХ-ХХХХХХХХХХХХХХХХХХХХАХХХХХХ-ХХХХХХХХХХХХХЄ±±
±±?Programa  ? NCTBM001 ? Autor ? Diego Bueno        ? Data ?  03/06/14   ?±±
±±ГХХХХХХХХХХяХХХХХХХХХХ ХХХХХХХњХХХХХХХХХХХХХХХХХХХХ ХХХХХХњХХХХХХХХХХХХХ?±± 
±±?Descricao ? Permitir a atualizaБ"o de parametros de bloqueios dos modu-?±±
±±?          ? los FINANCEIRO, COMPRAS e ESTOQUE.                         ?±±
±±ГХХХХХХХХХХяХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХ?±±
±±?Uso       ?                                                            ?±±
±±"ХХХХХХХХХХњХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХХє±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
/*/
User Function NCTBM002()

Private _dDatafin := ctod("")
_dDataFin := Getmv("MV_DATAFIN")
_dDataEst := Getmv("MV_DBLQMOV") 
_dDataFis := Getmv("MV_DATAFIS")

@ 100,110 to 360,554 Dialog Odlg Title "Data limite para Movimentaзхes Financeiras,Estoque e Fiscais"
@ 05, 10 TO 055, 213
@ 60, 10 TO 100, 218 
@ 10, 13 SAY "Financeiro          "
@ 28, 13 SAY "Livros Fiscais      "
@ 46, 13 SAY "Estoque/Custos      "
@ 70, 13 SAY "Observaзгo : Este bloqueio serб aplicado somente a filial corrente devendo"
@ 80, 13 SAY "ser ajustado individualmente. Nгo permitirб lancamentos inferiores a data."
@ 90, 13 SAY "Lembre-se, ao bloquear nao serгo permitidas movimentaзхes. "

@ 08, 80 GET _dDataFin        SIZE 40, 7 
@ 26, 80 GET _dDataFis        SIZE 40, 7
@ 44, 80 GET _dDataEst        SIZE 40, 7 

DEFINE SBUTTON FROM 110,150 TYPE 2 ENABLE OF oDlg ACTION ( oDlg:End() ) 
DEFINE SBUTTON FROM 110,180 TYPE 1 ENABLE OF oDlg ACTION AtuaPar() 
ACTIVATE MSDIALOG oDlg CENTERED 

Return()


STATIC FUNCTION ATUAPAR()
if msgyesno("Confirma atualizaзгo dos parвmetros ? ")
	putmv("MV_DATAFIN",_dDataFin)
	putmv("MV_DATAREC",_dDataFin)
	putmv("MV_DBLQMOV",_dDataEst)		
	putmv("MV_DATAFIS",_dDataFis)
   oDlg:End()
Endif
Return