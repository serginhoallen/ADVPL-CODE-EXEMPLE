#INCLUDE "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"


///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | FBEXPWAY.prw    AUTOR |Claudio H. Ferreira | DATA |  22/09/2011 |//
//+-----------------------------------------------------------------------------+//
//| DESCRICAO |Gera arquivo texto com informacoes dos Clientes para a WAY       |//
//+-----------------------------------------------------------------------------+//
//| MANUTENCAO DESDE SUA CRIACAO                                                |//
//+-----------------------------------------------------------------------------+//
//| DATA     | AUTOR                | DESCRICAO                                 |//
//+-----------------------------------------------------------------------------+//
//|          |                      |                                           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////

User Function FBEXPWAY ()


@ 100,000 TO 320,540 DIALOG oDlg TITLE "Gera arquivo texto para Way Data Solution"
@ 035,035 SAY "Esta rotina gera o arquivo texto conforme parametros estabelecidos"
@ 070,050 BMPBUTTON TYPE 1 ACTION U_FS_GETX()
@ 070,100 BMPBUTTON TYPE 2 ACTION oDlg:END()
ACTIVATE DIALOG oDlg Centered


RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GETX  ³ Autor ³ Claudio H. Ferreira   ³ Data ³22/09/2011  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de exportacao dos dados                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function FS_GETX()

private _xFIM    := chr(13)+chr(10)
Private cLin     := ""
Private cPerg	 := PADR("FBEXPWAY", Len(SX1->X1_GRUPO), " ")

ValidPerg()

If Pergunte(cPerg,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a exportacao dos dados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( {||fs_expdad()} , "Exportando registros..." )

Endif

msginfo("Processo concluido !","Aviso")

Close(oDlg)

RETURN




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_EXPDAD ³ Autor ³ Claudio H. Ferreira  ³ Data ³26/08/2011  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exportacao dos dados                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_EXPDAD()

Local cQuery   := ""

nHdl  := fcreate('\roteiros\way\arqWAY.csv')

cQuery := " SELECT * FROM "+RetSqlName("SA1") +" SA1"
cQuery += " WHERE"
//cQuery += " SA1.A1_DTCAD BETWEEN '" +DTOS(MV_PAR03) +"' and '"+DTOS(MV_PAR04) + "'"
cQuery += "  SA1.A1_FILIAL = '" + xFilial("SA1") +"'"
cQuery += " AND SA1.A1_COD BETWEEN '" + MV_PAR01 +"' and '"+ MV_PAR02 + "'"

/*cQuery += " AND SA1.A1_MUN NOT IN  ( "
cQuery += " 'CACEQUI', "
cQuery += " 'ROSARIO DO SUL', "
cQuery += " 'SAO GABRIEL', "
cQuery += " 'SANTA MARGARIDA DO SUL', "
cQuery += " 'VILA NOVA DO SUL', "
cQuery += " 'SAO SEPE', "
cQuery += " 'BAGE', "
cQuery += " 'DOM PEDRITO', "
cQuery += " 'SANTANA DO LIVRAMENTO') "*/

If !Empty(mv_par05) 
//	cQuery += " AND A1_ULTCOM >='"+DTOS(mv_par05)+"' "
	cQuery += " AND (A1_ULTCOM >='"+DTOS(mv_par05)+"' "
	cQuery += " OR SA1.A1_DTCAD BETWEEN '" +DTOS(MV_PAR03) +"' and '"+DTOS(MV_PAR04) + "' ) "
Else
	cQuery += " AND SA1.A1_COD BETWEEN '" + MV_PAR01 +"' and '"+ MV_PAR02 + "'"
Endif

cQuery += " AND A1_MSBLQL <> '1' "
//cQuery += " AND (A1_DLATI = 0 or A1_DLONG = 0)"

if mv_par06==1
	cQuery += " AND (A1_DLATI <> 0 and A1_DLONG <> 0)"
Endif


cQuery += " AND SA1.D_E_L_E_T_  <> '*'"

cQuery+=  " ORDER BY SA1.A1_COD"

TCQuery ChangeQuery(cQuery) New Alias Ali

COUNT TO nRows
ProcRegua(nRows)
Ali->(DBGoTop())                                               //gper100


While !Ali->(EOF())

		cLin :=  Ali->A1_COD +";"+;
		Alltrim(Ali->A1_NREDUZ) +";"+;
		If(Len(alltrim(Ali->A1_DDD)) == 2,Alltrim(Ali->A1_DDD),SUBSTR(Alltrim(Ali->A1_DDD),2)) +";"+;
		SUBSTR(Alltrim(Ali->A1_TEL), LEN(Alltrim(Ali->A1_TEL))-7) +";"+;
		RIGHT(Alltrim(Ali->A1_VEND),2)+";"+; //Classificacao - Valor Padrão
		"08:00;"+; //Horário Início Atendimento - Valor Padrão
		"18:00;"+; //Horário Fim Atendimento - Valor Padrão
		Alltrim(Ali->A1_END) + "," + iif(alltrim(Ali->A1_COMPLEM)="", "", alltrim(Ali->A1_COMPLEM) + ",")+alltrim(Ali->A1_BAIRRO) + "," +;
		Alltrim(Ali->A1_MUN) + "," + alltrim(Ali->A1_EST) +";" +;
		TRANSFORM(alltrim(Ali->A1_CEP),'@R 99999-999') + ";" +;
		alltrim(CVALTOCHAR(Ali->A1_DLATI)) +";"+;
		alltrim(CVALTOCHAR(Ali->A1_DLONG)) + CHR(13)+CHR(10)
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	Ali->(DBSKIP())
	
	
enddo

Ali->(dbclosearea())                                                           

fclose(nHdl)

If ! ApOleClient( 'MsExcel' )
	MsgStop( 'MsExcel nao instalado' )
Else
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( nHdl ) // Abre uma planilha
endif

RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³validperg ³ºAutor ³Claudio H. Ferreiraº Data ³   22/09/2011 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
Local _aArea  := GetArea()
Local _aRegs  := {}
Local _aHelps := {}

Local _i      := 0
Local _j      := 0

_aRegs = {}
//             GRUPO  ORDEM PERGUNT         			PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID           VAR01       DEF01         DEFSPA1 DEFENG1 CNT01 VAR02 DEF02        DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
AADD (_aRegs, {cPerg, "01", "Cod. Cliente de  ?" , "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",          "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "02", "Cod. Cliente ate ?" , "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",          "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "03", "Data Cadastro de ?" , "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",          "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "04", "Data Cadastro ate?" , "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",          "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "05", "Data Ultima Compra?", "",    "",    "mv_ch5", "D", 08, 0,  0,     "G", "",          "mv_par05", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "06", "Apenas com coorde.?", "",    "",    "mv_ch6", "N", 01, 0,  1,     "C", "",          "mv_par06", "Sim",        "",     "",     "",   "",   "Nao",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Informe o Cod. Cliente ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"02", {"Informe o Cod. Cliente ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"03", {"Informe a Data de Cad- ", "astro inicial a ser consider-", "ado no filtro.                      "}})
AADD (_aHelps, {"04", {"Informe a Data de Cad- ", "astro final a ser considerad-", "a no filtro.                        "}})
AADD (_aHelps, {"05", {"Informe a Data da Ulti-", "ima compra a ser considerada ", "                                    "}})


DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
Do While !Eof() .And. x1_grupo == cPerg
	If Ascan(_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		Reclock("SX1", .F.)
		Dbdelete()
		Msunlock()
	Endif
	Dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len(_aHelps)
	PutSX1Help ("P." + alltrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)
Return








