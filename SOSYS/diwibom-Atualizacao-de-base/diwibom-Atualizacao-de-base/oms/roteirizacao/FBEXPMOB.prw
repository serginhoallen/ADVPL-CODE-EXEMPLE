#INCLUDE "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE "TOTVS.CH"


///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | FBEXPMOBILEIT.prw    AUTOR |Landro M Guasso | DATA |  11/05/2012|//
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


User Function FBEXPMOB ()

                                             /*
20130506 - tela sem formatacao
@ 100,000 TO 320,540 DIALOG oDlg TITLE "Gera arquivo texto para Mobileit"
@ 035,035 SAY "Esta rotina gera o arquivo texto conforme parametros estabelecidos"
@ 070,050 BMPBUTTON TYPE 1 ACTION U_FS_GETZ()
@ 070,100 BMPBUTTON TYPE 2 ACTION oDlg:END()
ACTIVATE DIALOG oDlg Centered
                                               */
U_FS_GETZ()

RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GETX  ³ Autor ³ Leandro   ³ Data ³11/05/2011					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de exportacao dos dados                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function FS_GETZ()

private _xFIM    := chr(13)+chr(10)
Private cLin     := ""
Private cPerg	 := PADR("FBEXPMOB", Len(SX1->X1_GRUPO), " ")

ValidPerg()

If Pergunte(cPerg,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a exportacao dos dados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( {||fs_expdad()} , "Exportando registros..." )
	msginfo("Processo concluido !","Aviso")
Endif



//Close(oDlg)   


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

//20130506 - nHdl  := fcreate('C:\WAY\cliente.txt')  
nHdl  := fcreate('\roteiros\mobileit\cliente.csv')  
  
//conout("Envia ftp...")
//EnviaFtp()

/*cQuery := " SELECT * FROM "+RetSqlName("SA1") +" SA1"
cQuery += " WHERE"
cQuery += " SA1.A1_DTCAD BETWEEN '" +DTOS(MV_PAR03) +"' and '"+DTOS(MV_PAR04) + "'"
cQuery += " AND SA1.A1_FILIAL = '" + xFilial("SA1") +"'"
cQuery += " AND SA1.A1_COD BETWEEN '" + MV_PAR01 +"' and '"+ MV_PAR02 + "'"
cQuery += " AND SA1.D_E_L_E_T_  <> '*'"
cQuery += " AND SA1.A1_MSBLQL='2'"   
//cQuery += " AND SA1.A1_DLATI = ''"
//cQuery += " AND SA1.A1_DLONG = ''"
cQuery+=  " ORDER BY SA1.A1_COD"    */


/*SELECT DISTINCT(DAI_CLIENT), A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG
FROM DAK010 DAK, DAI010 DAI, SA1010 SA1 
WHERE DAK.DAK_FILIAL = '00'   
 AND DAK.D_E_L_E_T_='' 
 AND DAI.D_E_L_E_T_=''  
 AND SA1.D_E_L_E_T_='' 
 AND DAK_COD=DAI_COD    
 AND DAK_SEQCAR=DAI_SEQCAR 
 AND DAI_CLIENT=A1_COD 
 AND DAI_NFISCA<>'' 
 AND DAK_DATA BETWEEN '20130904' AND '20130904' 
 AND SA1.A1_COD BETWEEN '      ' and 'ZZZZZZ'
 GROUP BY DAI_CLIENT, A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG
 ORDER BY DAI_CLIENT*/    
 
 
 //20130005 - Alterado, pois para o MobileIt deve-se mandar os clientes presente no arquivo de Rota

cQuery := "SELECT DISTINCT(DAI_CLIENT), A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG "
cQuery += "FROM "+RetSqlName("DAK") +" DAK, "+RetSqlName("DAI") +" DAI, "+RetSqlName("SA1") +" SA1  "
cQuery += "WHERE "+RetSqlCond("DAK")  
cQuery += " AND DAK.D_E_L_E_T_='' " 
cQuery += " AND DAI.D_E_L_E_T_='' " 
cQuery += " AND SA1.D_E_L_E_T_='' "
cQuery += " AND DAK_COD = DAI_COD  "  
cQuery += " AND DAK_SEQCAR = DAI_SEQCAR " 
cQuery += " AND DAI_CLIENT = A1_COD "
cQuery += " AND DAI_NFISCA <> '' " 
cQuery += " AND SA1.A1_COD BETWEEN '" + MV_PAR01 +"' and '"+ MV_PAR02 + "'"
cQuery += " AND DAK_DATA BETWEEN '" +DTOS(MV_PAR03) +"' and '"+DTOS(MV_PAR04) + "'"
cQuery += " AND DAK_MOTORI BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
cQuery += " AND DAK_CAMINH BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += " GROUP BY DAI_CLIENT, A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG "
cQuery += " ORDER BY DAI_CLIENT "


TCQuery ChangeQuery(cQuery) New Alias Ali

COUNT TO nRows
ProcRegua(nRows)
Ali->(DBGoTop())                                             


While !Ali->(EOF())

	cLin :=  padl(alltrim(Ali->A1_COD),6,"0")+";"+Alltrim(Ali->A1_NREDUZ)+";"+;
	IIF(AT(",", Alltrim(Ali->A1_END)) > 0, StrTran(Alltrim(Ali->A1_END), ",", ";"), Alltrim(Ali->A1_END)+";") +" "+iif(alltrim(Ali->A1_COMPLEM)="" , "", alltrim(Ali->A1_COMPLEM))+";"+Alltrim(Ali->A1_MUN) +";"+alltrim(Ali->A1_EST)+";"+transform(Ali->A1_DLATI,"@R 999.99999999999999") +";"+transform(Ali->A1_DLONG,"@R 999.99999999999999") +";"+ CHR(13)+CHR(10)
	//	cLin :=  Ali->A1_COD +";"+Alltrim(Ali->A1_NREDUZ)+";"+Alltrim(Ali->A1_END) +","+iif(alltrim(Ali->A1_COMPLEM)="" , "", alltrim(Ali->A1_COMPLEM) +"-")+alltrim(Ali->A1_BAIRRO) +"-"+Alltrim(Ali->A1_MUN) +";"+alltrim(Ali->A1_EST)+";"+alltrim(Ali->A1_DLATI) +";"+alltrim(Ali->A1_DLONG) +";"+ CHR(13)+CHR(10)
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	Ali->(DBSKIP())
	
enddo

Ali->(dbclosearea())                                                           

fclose(nHdl)
  

/*If MsgYesNo("Enviar arquivo para MobileIt via FTP?", "Envio via FTP")
	U_EnvMobIt('\roteiros\mobileit\cliente.csv')
    msgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/import_cli.php"))     
    
    
	
Endif*/

/*
If ! ApOleClient( 'MsExcel' )
	MsgStop( 'MsExcel nao instalado' )
Else
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( nHdl ) // Abre uma planilha
endif
  */


RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³validperg ³ºAutor ³Leandro  Data ³   11/05/2012             º±±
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
AADD (_aRegs, {cPerg, "01", "Cod. Cliente de  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",          "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "02", "Cod. Cliente ate ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",          "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "03", "Emissao Rota  de ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",          "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "04", "Emissao Rota  ate?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",          "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "05", "Motorista de:      ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "", 			   "mv_par05", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD (_aRegs, {cPerg, "06", "Motorista até:     ", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "", 			   "mv_par06", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD (_aRegs, {cPerg, "07", "Veiculo de:        ", "",    "",    "mv_ch7", "C", 08, 0,  0,     "G", "", 			   "mv_par07", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})
AADD (_aRegs, {cPerg, "08", "Veiculo até:       ", "",    "",    "mv_ch8", "C", 08, 0,  0,     "G", "", 			   "mv_par08", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Informe o Cod. Cliente ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"02", {"Informe o Cod. Cliente ", " a ser considerado no filtro.", "                                    "}})
AADD (_aHelps, {"03", {"Informe a data da rota ", " inicial a ser considerado   ", "no  filtro.                         "}})
AADD (_aHelps, {"04", {"Informe a data da rota ", " final   a ser considerado   ", "no  filtro.                         "}})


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
  WinExec("C:\cliente.bat")
Return .T. 


                  


User function EnProMob()
                                                                                 
      
//U_EnvMobIt('\roteiros\mobileit\cliente.csv')
//U_EnvMobIt('\roteiros\mobileit\rota.csv')

msgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/import_cli.php"))

MsgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/guarda_rotas.php"))

msgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/impt_rotas.php"))

Return

