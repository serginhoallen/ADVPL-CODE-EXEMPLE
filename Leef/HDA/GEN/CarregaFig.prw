#Include 'Protheus.ch'
#Include 'rwmake.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑณPrograma  ณ CARREGAFIG ณAutor ณClaudio H. Ferreira    ณData  ณ05/08/14 ณฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Faz a leitura da figura para impressao de etiquetas        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณJBluz                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/


User Function CARREGAFIG()

	LOCAL X1 := ''
	LOCAL L := 0
	LOCAL F_BLOCK := 1
	LOCAL cbuffer := space(F_BLOCK)
	LOCAL POS := 0
	local ARQDES := ""
	Local _cCmd := ""

	ARQDES := "LOGO"
	nHandle := FOPEN("LOGO.BMP")


	DO WHILE FREAD(NHANDLE, @CBUFFER, F_BLOCK) <> 0
		X1 := X1 + CBUFFER
		cbuffer = space(F_BLOCK)
	ENDDO

	_cCmd:=  CHR(2) + 'IGB'+ ARQDES + CHR(13) + X1 + chr(13)

alert(_cCmd)
	FCLOSE(nHandle)

RETURN _cCmd
