#INCLUDE "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE "TOTVS.CH"
#define SW_HIDE 0
                   
// Programa que agura geração de arquivos, envio para ftp e execução de posts no portal
// é chamado na impressão de guias de cargas

User Function DWMOBIT()


Local _cRet := ""
private _cNotas1 := ""
private _cNotas2 := ""
private _cNotas3 := ""
private _cFilNotas := ""
private _xFIM    := chr(13)+chr(10)
Private cLin     := ""
Private cPerg	 := PADR("DWMOBIT", Len(SX1->X1_GRUPO), " ")

ValidPerg()

If Pergunte(cPerg,.T.) 
	
	//20150129 - verifica quais notas deve considerar baseado nos parametros enviados pelo relatório de guias de cargas
	If Empty(mv_par09) .and. !Empty(mv_par10)
		MsgAlert("Intervalo não definido, informe uma sequencia valida ou deixe em branco.", "Intervalo1")
	Elseif  !Empty(mv_par09) .and. !Empty(mv_par10) 
		nTemp := mv_par09
		While nTemp <= mv_par10
			_cFilNotas += nTemp+";"	
			nTemp := Soma1(nTemp)
		Enddo	
	Endif	
	
	If Empty(mv_par11) .and. !Empty(mv_par12)
		MsgAlert("Intervalo não definido, informe uma sequencia valida ou deixe em branco.", "Intervalo2")
	Elseif !Empty(mv_par11) .and. !Empty(mv_par12) 
		nTemp := mv_par11
		While nTemp <= mv_par12
			_cFilNotas += nTemp+";"	
			nTemp := Soma1(nTemp)
		Enddo
		
	Endif	
	
	If !Empty(mv_par13)
	   _cFilNotas += alltrim(mv_par13)
	Endif
	
	If !Empty(mv_par14)
	   _cFilNotas += alltrim(mv_par14)
	Endif
	
	If !Empty(mv_par15)
	   _cFilNotas += alltrim(mv_par15)
	Endif
	
	If !Empty(mv_par16)
	   _cFilNotas += alltrim(mv_par16)
	Endif
	
	If !Empty(mv_par17)
	   _cFilNotas += alltrim(mv_par17)
	Endif
	
	If !Empty(mv_par18)
	   _cFilNotas += alltrim(mv_par18)
	Endif
		
		
	/*20181128 - palhativo
	//Gera arquivo cliente
	Cliente()

	//Envia
 	U_EnvMobIt('\roteiros\mobileit\cliente.csv','cliente.csv')
   
		
	_cRet := U_MobItPost("http://mobileit.diwibom.com.br/diwibom/import_cli.php")
	MsgAlert(_cRet)
	If Upper(left(_cRet,19)) == "CLIENTES IMPORTADOS"
		//retorno positivo
	
		//Gera rota
		Rota()

		//envia rota
		U_EnvMobIt('\roteiros\mobileit\rota.csv')
	
		MsgInfo(U_MobItPost("http://mobileit.diwibom.com.br/diwibom/guarda_rotas.php"))
		
		U_MobItPost("http://mobileit.diwibom.com.br/diwibom/impt_rotas.php")
		
		
	Endif */
	
Endif

Return


Static Function Cliente()


Local cQuery   := ""
Local cArquivo := "\roteiros\mobileit\cliente.csv"
Local nHdl  := fcreate('\roteiros\mobileit\cliente.csv')

//20130005 - Alterado, pois para o MobileIt deve-se mandar os clientes presente no arquivo de Rota
cQuery := "SELECT DISTINCT(DAI_CLIENT), A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG, A1_VEND "
cQuery += " FROM "+RetSqlName("DAK") +" DAK"
cQuery += ", "+RetSqlName("DAI") +" DAI"
cQuery += ", "+RetSqlName("SA1") +" SA1  "
cQuery += " WHERE "+RetSqlCond("DAK")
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
If !Empty(_cFilNotas)
	cQuery += " AND DAI_NFISCA IN " + FormatIN(_cFilNotas,";")
Endif
cQuery += " GROUP BY DAI_CLIENT, A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG, A1_VEND "
cQuery += " ORDER BY DAI_CLIENT"

/*
//Carga total
cQuery := "SELECT A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG "
cQuery += "FROM " + RetSqlTab("SA1") 
cQuery += "WHERE " + RetSqlDel("SA1")
cQuery += "ORDER BY A1_COD"
*/
TCQuery ChangeQuery(cQuery) New Alias Ali

COUNT TO nRows
ProcRegua(nRows)
Ali->(DBGoTop())


While !Ali->(EOF())
	
	/*coe;
	nome do cliente;
	endereço;
	numero;
	cidade;
	estado;
	latitude;
	longitude*/
	
	_cEnde := StrTran(Alltrim(Ali->A1_END), ";", ".")
	_cComple := StrTran(alltrim(Ali->A1_COMPLEM), ";", ".")
	_cLinE := ""	
	If AT(",",_cEnde) > 0 //se tem ","
		_cLinE := StrTran(_cEnde, ",", ";") + " " + _cComple +";"
	Else
		_cLinE := alltrim(Ali->A1_END)+";"  + " " + _cComple +";"
	Endif	
	
	//20160714 - buscar informações do vendedor e coordenador para incluir no arquivo de clientes
	DbSelectArea('SA3')
	SA3->(MsSeek(xFilial("SA3")+Ali->A1_VEND))
	_cNome := Alltrim(SA3->A3_NOME)
	_cEmail := Alltrim(SA3->A3_EMAIL)
	
	DbSelectArea('SA3')
	SA3->(MsSeek(xFilial("SA3")+SA3->A3_SUPER))
	_cNomCoo := Alltrim(SA3->A3_NOME)
	_cEmaiCoo := Alltrim(SA3->A3_EMAIL)
	
	
	
	cLin := padl(alltrim(Ali->A1_COD),6,"0")+";"+;
			Alltrim(Ali->A1_NREDUZ)+";"+;
			_cLinE + ;		
			Alltrim(Ali->A1_MUN) +";"+;
			alltrim(Ali->A1_EST)+";"+;
			transform(Ali->A1_DLATI,"@R 999.99999999999999") +";"+;
			transform(Ali->A1_DLONG,"@R 999.99999999999999") +";"+;
			_cNome+";"+;
			_cEmail+";"+;
			_cNomCoo+";"+;
			_cEmaiCoo +";"+;
			"OMAR"+";"+;
			"omar@diwibom.com.br"+";"+ ;
			"Rosa"+";"+;
			"cadastro@diwibom.com.br"+";"+ CHR(13)+CHR(10)
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	Ali->(DBSKIP())
	
enddo

Ali->(dbclosearea())

fclose(nHdl)

Return


Static Function Rota()


Local _cQuery := ""
Local _cPula := CHR(13)+CHR(10)
Local _cStr :=""
Local nHdl  := fcreate('\roteiros\mobileit\rota.csv')


_cQuery := " SELECT DA4_MAT, DAI_CLIENT, DAI_COD, A1_DHRENTR FROM "
_cQuery += RetSqlName("DAK")+" DAK, "
_cQuery += RetSqlName("DAI")+" DAI, "  //incluido
_cQuery += RetSqlName("DA4")+" DA4, "
_cQuery += RetSqlName("SA1")+" SA1 "
_cQuery += " WHERE "+RetSqlCond("DAK")
_cQuery += " AND DAK.D_E_L_E_T_='' "
_cQuery += " AND DAI.D_E_L_E_T_='' "
_cQuery += " AND DA4.D_E_L_E_T_='' "
_cQuery += " AND SA1.D_E_L_E_T_='' "
_cQuery += " AND DAK_MOTORI=DA4_COD "
_cQuery += " AND DAK_COD=DAI_COD "
_cQuery += " AND DAK_SEQCAR=DAI_SEQCAR "
_cQuery += " AND DAI_CLIENT=A1_COD "
_cQuery += " AND DAI_NFISCA<>'' "
_cQuery += " AND DAK_DATA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
_cQuery += " AND DA4_COD BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
_cQuery += " AND DAK_CAMINH BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
If !Empty(_cFilNotas)
	_cQuery += " AND DAI_NFISCA IN " + FormatIN(_cFilNotas,";")
Endif
_cQuery += " GROUP BY DA4_MAT, DAI_CLIENT, DAI_COD,A1_DHRENTR"
_cQuery += " ORDER BY DA4_MAT "
TcQuery _cQuery new Alias _TRB
_TRB->(dbgoTop())

Count to _nRec
ProcRegua(_nRec)
_TRB->(dbgoTop())

Do While !_TRB->(EOF())
	IncProc()
	_cStr := Alltrim(_TRB->DA4_MAT)+";"+padl(alltrim(_TRB->DAI_CLIENT),6,"0")+";"+Alltrim(_TRB->DAI_COD)+";"+Alltrim(_TRB->A1_DHRENTR)+_cPula
	fwrite(nHdl,_cStr,Len(_cStr))   // Grava a linha no arquivo	
	_TRB->(dbskip())
Enddo
_TRB->(dbclosearea())

FClose(nHdl)
//Memowrite('\roteiros\mobileit\rota.csv',_cStr)

Return


/*
//201150625
função para enviar para o mobileit a semana do cliente.
*/
User function DW_MOBSEMA()

//chama rotina para geração do arquivo.
RotaSemana()
//Ainda será definido como esse arquivo será gerado.... 

Return

Static Function RotaSemana()


Local _cQuery := ""
Local _cPula := CHR(13)+CHR(10)
Local _cStr :=""
Local nHdl  := fcreate('\roteiros\mobileit\rota_semana.csv')
Local cTmpAlias := GetNextAlias()

_sQuery := ""
_sQuery := " SELECT DA7.DA7_PERCUR, "
_sQuery += "        DA7.DA7_ROTA, "
_sQuery += "        DA7.DA7_SEQUEN, "
_sQuery += "        DA7.DA7_CLIENT "
_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
_sQuery += "        "+RetSqlName("DA7")+" DA7 "
_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
//_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+AllTrim(_cVendedor)+"0"+"' AND '"+AllTrim(_cVendedor)+"9"+"' "
//_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
//_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
_sQuery += " ORDER BY DA7_PERCUR, "
_sQuery += "          DA7_SEQUEN, "
_sQuery += "          DA7_CLIENT "

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

Count to _nRec
ProcRegua(_nRec)
(cTmpAlias)->(dbgoTop())

Do While !(cTmpAlias)->(EOF())
	
	IncProc()
	
	//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
	_Visita := substr((cTmpAlias)->DA7_PERCUR,4,1)
	
	
	If _Visita $ "01234"
		_Semana := "0"
	elseIf _Visita $ "56789"
		_Semana := "1"
	elseIf _Visita $ "ABCDE"
		_Semana := "2"
	elseIf _Visita $ "FGHIJ"
		_Semana := "3"
	EndIf
	
	_DiaSemana := substr((cTmpAlias)->DA7_PERCUR,4,1)
	
	do case
		case _DiaSemana $ "05AF"
			_Dia := "2"    // Seg
		case _DiaSemana $ "16BG"
			_Dia := "3"    // Ter
		case _DiaSemana $ "27CH"
			_Dia := "4"    // Qua
		case _DiaSemana $ "38DI"
			_Dia := "5"    // Qui
		case _DiaSemana $ "49EJ"
			_Dia := "6"    // Sex
	endcase
	
	
	sLin := StrZero(Val((cTmpAlias)->DA7_CLIENT),6)+";" //Codigo do cliente
	sLin += StrZero(Val( _Semana ),1)              //Codigo do Roteiro
	sLin += CRLF                                   //Quebra da linha e retorno do carro
	
	fwrite(nHdl,sLin,Len(sLin))
	
	(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())

Return







User function EnvMobIt(_cArquivo, _cNome)

Local sServer   := "www.diwibom.com.br"
Local cUser     := "mobileit"
Local cPass     := "d1m0b3*"
Local cRootPath := GetSrvProfString("rootpath","")
Local nPorta    := 21
Local _cFim := chr(13)+chr(10)
cRootPath := Substr(cRootPath,3,Len(cRootPath))

//GERA ARQUIVO INI PARA ENVIO FTP
If File("\temp\ftp_Mob.ini")
	fErase("\temp\ftp_Mob.ini")
Endif
nHdl  := fcreate('\temp\ftp_Mob.ini')
cLin :=  cUser  + _cFim
cLin +=  cPass+ _cFim
cLin += "binary" + _cFim
cLin += "hash" + _cFim
cLin += "cd diwibom" + _cFim    
If !_cNome == Nil
	cLin += "delete " + _cNome + _cFim    
Endif
cLin += "put \\srv-01"+cRootPath+_cArquivo + _cFim
cLin += "bye"+ _cFim

fwrite(nHdl,cLin,Len(cLin))
fclose(nHdl)

WaitRun("ftp -i -s:\\srv-01"+cRootPath+"\temp\ftp_Mob.ini "+sServer, SW_HIDE )

Return

User function MobItPost(_cUrl)
/*
MobileIt
http://mobileit.diwibom.com.br/diwibom/import_cli.php
http://mobileit.diwibom.com.br/diwibom/guarda_rotas.php
http://mobileit.diwibom.com.br/diwibom/impt_rotas.php
*/

Local cUrl := _cUrl
Local nTimeOut := 120
Local aHeadOut := {}
Local cHeadRet := ""
Local sPostRet := ""
aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
sPostRet := HttpPost(cUrl,"","",nTimeOut,aHeadOut,@cHeadRet)
if !empty(sPostRet)
//	conout("HttpPost Ok")
	varinfo("WebPage", sPostRet)
else
//	conout("HttpPost Failed.")
	varinfo("Header", cHeadRet)
Endif

Return sPostRet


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
AADD (_aRegs, {cPerg, "01", "Cod. Cliente de   ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",  "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "02", "Cod. Cliente ate  ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",  "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SA1"   , ""})
AADD (_aRegs, {cPerg, "03", "Emissao Rota  de  ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",  "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "04", "Emissao Rota  ate ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",  "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   ""   , ""})
AADD (_aRegs, {cPerg, "05", "Motorista de:      ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",  "mv_par05", "",    		"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD (_aRegs, {cPerg, "06", "Motorista até:     ", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",  "mv_par06", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",     ""})
AADD (_aRegs, {cPerg, "07", "Veiculo de:        ", "",    "",    "mv_ch7", "C", 08, 0,  0,     "G", "",  "mv_par07", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})
AADD (_aRegs, {cPerg, "08", "Veiculo até:       ", "",    "",    "mv_ch8", "C", 08, 0,  0,     "G", "",  "mv_par08", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA3",     ""})
AADD (_aRegs, {cPerg, "09","Intervalo Nota De  ?", "",    "",    "mv_ch9", "C", 09, 0,  0,     "G", "",  "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
AADD (_aRegs, {cPerg, "10","Intervalo Nota Ate ?", "",    "",    "mv_cha", "C", 09, 0,  0,     "G", "",  "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
AADD (_aRegs, {cPerg, "11","Intervalo Nota De  ?", "",    "",    "mv_chb", "C", 09, 0,  0,     "G", "",  "mv_par11", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
AADD (_aRegs, {cPerg, "12","Intervalo Nota Ate ?", "",    "",    "mv_chc", "C", 09, 0,  0,     "G", "",  "mv_par12", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
AADD (_aRegs, {cPerg, "13","Notas Especificas  ?", "",    "",    "mv_chd", "C", 30, 0,  0,     "G", "",  "mv_par13", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD (_aRegs, {cPerg, "14","Notas Especificas  ?", "",    "",    "mv_che", "C", 30, 0,  0,     "G", "",  "mv_par14", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD (_aRegs, {cPerg, "15","Notas Especificas  ?", "",    "",    "mv_chf", "C", 30, 0,  0,     "G", "",  "mv_par15", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD (_aRegs, {cPerg, "16","Notas Especificas  ?", "",    "",    "mv_chg", "C", 30, 0,  0,     "G", "",  "mv_par16", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD (_aRegs, {cPerg, "17","Notas Especificas  ?", "",    "",    "mv_chh", "C", 30, 0,  0,     "G", "",  "mv_par17", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD (_aRegs, {cPerg, "18","Notas Especificas  ?", "",    "",    "mv_chi", "C", 30, 0,  0,     "G", "",  "mv_par18", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})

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
