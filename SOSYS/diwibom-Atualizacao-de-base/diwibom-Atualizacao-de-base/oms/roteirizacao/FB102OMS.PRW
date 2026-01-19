#Include 'rwmake.ch'
#Include 'topconn.ch'
#define SW_HIDE 0

User Function FB102OMS()
Local cCadastro := "Exportação CSV"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Private cPerg     := PADR("FB102OMS",LEN(SX1->X1_GRUPO))

ValidPerg()
                 
AADD(aSays," ")
AADD(aSays,"  Este programa tem como objetivo exportar dados para MOBILEIT. ")
AADD(aSays,"                                                                         ")
AADD(aSays," ")

pergunte(cPerg,.F.)

AADD(aButtons, { 5,.T.,{|| pergunte(cPerg,.T.)}} )
AADD(aButtons, { 1,.T.,{|| nOpca := 1,FechaBatch()  }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

//Bloco para seleção dos vendedores a processar
If nOpca == 1
	Processa({||_Gera()})
Endif
Return

Static Function _Gera()
Local _cQuery := ""
Local _cPula := CHR(13)+CHR(10)
Local _cStr :=""// "0000000;000000;0018939;0;0"+_cPula

//20130812 - alterado para nome do motorista DA3 por DA4

//_cQuery := " SELECT DA3_PLACA, DAI_CLIENT, DAI_COD, A1_DHRENTR FROM " //"SELECT DA3_PLACA, DAK_DATA, DAI_CLIENT, DAI_ROTEIR, DAI_NFISCA FROM "
_cQuery := " SELECT DA4_MAT, DAI_CLIENT, DAI_COD, A1_DHRENTR FROM "
_cQuery += RetSqlName("DAK")+" DAK, "
_cQuery += RetSqlName("DAI")+" DAI, "  //incluido     
//_cQuery += RetSqlName("DA3")+" DA3, " 
_cQuery += RetSqlName("DA4")+" DA4, " 
_cQuery += RetSqlName("SA1")+" SA1 "
_cQuery += " WHERE "+RetSqlCond("DAK")  
//_cQuery += "  "+RetSqlCond("SC6") 
_cQuery += " AND DAK.D_E_L_E_T_='' "
_cQuery += " AND DAI.D_E_L_E_T_='' " 
//_cQuery += " AND DA3.D_E_L_E_T_='' "
_cQuery += " AND DA4.D_E_L_E_T_='' "
_cQuery += " AND SA1.D_E_L_E_T_='' "
//_cQuery += " AND DAK_CAMINH=DA3_COD " 
_cQuery += " AND DAK_MOTORI=DA4_COD " 
_cQuery += " AND DAK_COD=DAI_COD "        
_cQuery += " AND DAK_SEQCAR=DAI_SEQCAR "
_cQuery += " AND DAI_CLIENT=A1_COD "
_cQuery += " AND DAI_NFISCA<>'' "
//_cQuery += " AND C6_CF IN ('5405', '5102', '5910') "
//_cQuery += " AND DA3_COD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
_cQuery += " AND DA4_COD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
_cQuery += " AND DAK_CAMINH BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
_cQuery += " AND DAK_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
//_cQuery += " GROUP BY DA3_PLACA, DAI_CLIENT, DAI_COD,A1_DHRENTR" //" GROUP BY DA3_PLACA, DAK_DATA, DAI_CLIENT, DAI_ROTEIR, DAI_NFISCA "
//_cQuery += " ORDER BY DA3_PLACA "
_cQuery += " GROUP BY DA4_MAT, DAI_CLIENT, DAI_COD,A1_DHRENTR" 
_cQuery += " ORDER BY DA4_MAT "
TcQuery _cQuery new Alias _TRB
_TRB->(dbgoTop())
Count to _nRec
ProcRegua(_nRec)                
_TRB->(dbgoTop())
Do While !_TRB->(EOF())
	IncProc()    
		_cStr += Alltrim(_TRB->DA4_MAT)+";"+padl(alltrim(_TRB->DAI_CLIENT),6,"0")+";"+Alltrim(_TRB->DAI_COD)+";"+Alltrim(_TRB->A1_DHRENTR)+_cPula
//		_cStr += Alltrim(_TRB->DA3_PLACA)+";"+padl(alltrim(_TRB->DAI_CLIENT),6,"0")+";"+Alltrim(_TRB->DAI_COD)+";"+Alltrim(_TRB->A1_DHRENTR)+_cPula
  //	_cStr += _TRB->DA3_PLACA+";"+_TRB->DAK_DATA+";"+_TRB->DAI_CLIENT+";"+_TRB->DAI_ROTEIR+";"+_TRB->DAI_NFISCA+_cPula   
  
	_TRB->(dbskip())
Enddo
_TRB->(dbclosearea())         


//_cStr += "0000000;000000;0018939;0;0"+_cPula

//Memowrite('C:\WAY\ROTA.TXT',_cStr)
Memowrite('\roteiros\mobileit\rota.csv',_cStr)   

/*conout("Envia ftp...")                
If MsgYesNo("Enviar arquivo para MobileIt via FTP?", "Envio via FTP")
	U_EnvMobIt('\roteiros\mobileit\rota.csv')    
	MsgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/guarda_rotas.php"))
	//msgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/impt_rotas.php"))
	U_MobItPost("http://mobileit.diwibom.com.br/diwibom/impt_rotas.php")

Endif */

Return()


Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02          DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   		DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
AADD(_aRegs,{cPerg, "01", "Emissão de:                   ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "", 			   "mv_par01", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "02", "Emissão até:                  ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "", 			   "mv_par02", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "03", "Motorista de:                 ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "", 			   "mv_par03", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD(_aRegs,{cPerg, "04", "Motorista até:                ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "", 			   "mv_par04", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD(_aRegs,{cPerg, "05", "Veiculo de:                   ", "",    "",    "mv_ch5", "C", 08, 0,  0,     "G", "", 			   "mv_par05", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})
AADD(_aRegs,{cPerg, "06", "Veiculo até:                  ", "",    "",    "mv_ch6", "C", 08, 0,  0,     "G", "", 			   "mv_par06", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}    //               1         2         3         4             1         2         3         4             1         2         3         4
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"Informar Data Inicial         ","",""}})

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
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return    

/*Static Function EnviaFTP()
  WinExec("C:\rotas.bat")
Return .T.*/

