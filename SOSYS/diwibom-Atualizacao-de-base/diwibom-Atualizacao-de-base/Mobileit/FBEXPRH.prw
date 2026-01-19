#INCLUDE "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"


///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | FBEXPMOBILEIT.prw    AUTOR |Landro M Guasso | DATA | 23/10/2012 |//
//+-----------------------------------------------------------------------------+//
//| DESCRICAO |Gera arquivo texto com informacoes dos Funcionarios p/ a Mobileit|//
//+-----------------------------------------------------------------------------+//
//| MANUTENCAO DESDE SUA CRIACAO                                                |//
//+-----------------------------------------------------------------------------+//
//| DATA     | AUTOR                | DESCRICAO                                 |//
//+-----------------------------------------------------------------------------+//
//|          |                      |                                           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////

User Function FBEXPRH ()


@ 100,000 TO 320,540 DIALOG oDlg TITLE "Gera arquivo texto para Mobileit"
@ 035,035 SAY "Esta rotina gera o arquivo texto conforme parametros estabelecidos"
@ 070,050 BMPBUTTON TYPE 1 ACTION U_FS_GETS()
@ 070,100 BMPBUTTON TYPE 2 ACTION oDlg:END()
ACTIVATE DIALOG oDlg Centered


RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GETX  ³ Autor ³ Leandro   ³ Data ³23/10/2012					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de exportacao dos dados                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function FS_GETS()

private _xFIM    := chr(13)+chr(10)
Private cLin     := ""
Private cPerg	 := PADR("FBEXPRH", Len(SX1->X1_GRUPO), " ")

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
±±³Funcao    ³ FS_EXPDAD ³ Autor ³ Leandro  ³ Data ³  							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exportacao dos dados                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_EXPDAD()

Local cQuery   := ""

nHdl  := fcreate('C:\mobileit\funcionarios.txt')  
  
conout("Envia ftp...")
EnviaFtp()

cQuery := " SELECT * FROM "+RetSqlName("SRA") +" SRA"
cQuery += " WHERE"
cQuery += " SRA.RA_ADMISSA BETWEEN '" +DTOS(MV_PAR03) +"' and '"+DTOS(MV_PAR04) + "'"
cQuery += " AND SRA.RA_FILIAL = '" + xFilial("SRA") +"'"
cQuery += " AND SRA.RA_MAT BETWEEN '" + MV_PAR01 +"' and '"+ MV_PAR02 + "'"
cQuery += " AND SRA.D_E_L_E_T_  <> '*'"
//cQuery += " AND SA1.A1_MSBLQL='2'"   
cQuery += " AND SRA.RA_SITFOLH<>'D'"
cQuery += " AND SRA.RA_SINDICA = '02'"
//cQuery += " AND SA1.A1_DLONG = ''"

cQuery+=  " ORDER BY SRA.RA_MAT"

TCQuery ChangeQuery(cQuery) New Alias Ali

COUNT TO nRows
ProcRegua(nRows)
Ali->(DBGoTop())                                               //gper100


While !Ali->(EOF())

	cLin :=  padl(alltrim(Ali->RA_MAT),6,"0")+";"+Alltrim(Ali->RA_NOME)+";"+ CHR(13)+CHR(10)
  //	IIF(AT(",", Alltrim(Ali->A1_END)) > 0, StrTran(Alltrim(Ali->A1_END), ",", ";"), Alltrim(Ali->A1_END)+";") +" "+iif(alltrim(Ali->A1_COMPLEM)="" , "", alltrim(Ali->A1_COMPLEM))+";"+Alltrim(Ali->A1_MUN) +";"+alltrim(Ali->A1_EST)+";"+transform(Ali->A1_DLATI,"@R 999.99999999999999") +";"+transform(Ali->A1_DLONG,"@R 999.99999999999999") +";"+ CHR(13)+CHR(10)
	//	cLin :=  Ali->A1_COD +";"+Alltrim(Ali->A1_NREDUZ)+";"+Alltrim(Ali->A1_END) +","+iif(alltrim(Ali->A1_COMPLEM)="" , "", alltrim(Ali->A1_COMPLEM) +"-")+alltrim(Ali->A1_BAIRRO) +"-"+Alltrim(Ali->A1_MUN) +";"+alltrim(Ali->A1_EST)+";"+alltrim(Ali->A1_DLATI) +";"+alltrim(Ali->A1_DLONG) +";"+ CHR(13)+CHR(10)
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
±±³Program   ³validperg ³ºAutor ³Leandro  Data ³   23/10/2012             º±±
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
AADD (_aRegs, {cPerg, "01", "Cod. Funcionario de  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",          "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SRA"   , ""})
AADD (_aRegs, {cPerg, "02", "Cod. Funcionario ate ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",          "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SRA"   , ""})
AADD (_aRegs, {cPerg, "03", "Data Admissao de ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",          "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "04", "Data Admissao ate?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",          "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Informe o Cod. Funcionario ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"02", {"Informe o Cod. Funcionario ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"03", {"Informe a Data de Adm- ", "issao inicial a ser consider-", "ado no filtro.                      "}})
AADD (_aHelps, {"04", {"Informe a Data de Adm- ", "issao final a ser considerad-", "a no filtro.                        "}})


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

Static Function EnviaFTP()
  WinExec("C:\mobileit\funcionarios.bat")
Return .T.