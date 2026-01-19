#Include 'Protheus.ch'

//Programa que gera arquivos para a integração com o sistema online de assistencias.
//Posteriormente esses arquivos deverão ser enviados automaticamente para o portal

User Function DWPOMS01()

cPerg := "DWPOMS01"
_ValidPerg()
If Pergunte (cPerg, .T.)

	If !Empty(mv_par01)
		
		Processa( {||Cliente()} , "Exportando registros dos Clientes..." )
		
		//modelos de adesivos
		Processa( {||Adesivos()} , "Exportando registros de Adevisos..." )
		
	Else
		MsgAlert("Informe o local para gravar os arquivos!")
	Endif

Endif

Return



Static Function Cliente()


Local cQuery   := ""
Local nHdl  := fcreate(alltrim(mv_par01)+'cliente.csv')

cQuery := "SELECT DISTINCT(DA7_CLIENT), A1_COD, A1_NREDUZ, A1_END, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG, "
cQuery += " A1_VEND, A1_TEL, A1_TEL1, A1_TEL2, A1_CELULAR "
cQuery += " FROM "+RetSqlName("DA7") +" DA7, "+RetSqlName("SA1") +" SA1  "
cQuery += " WHERE "+RetSqlCond("DA7")
cQuery += " AND DA7.D_E_L_E_T_='' "
cQuery += " AND SA1.D_E_L_E_T_='' "
cQuery += " AND DA7_CLIENT = A1_COD "
cQuery += " AND SA1.A1_COD BETWEEN '" + MV_PAR03 +"' and '"+ MV_PAR04+ "'"
cQuery += " ORDER BY DA7_CLIENT"

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"CLI",.F.,.T.)

Count to _nRec
ProcRegua(_nRec)
CLI->(dbgoTop())

Do While !CLI->(EOF())
	
	IncProc()
	
	/*coe;
	nome do cliente;
	endereço;
	numero;
	cidade;
	estado;
	latitude;
	longitude
	vendedor/rota
	telefone
	celular
	*/
	
	_cEnde := StrTran(Alltrim(CLI->A1_END), ";", ".")
	_cComple := StrTran(alltrim(CLI->A1_COMPLEM), ";", ".")
	_cLinE := ""	
	If AT(",",_cEnde) > 0 //se tem ","
		_cLinE := StrTran(_cEnde, ",", ";") + " " + _cComple +";"
	Else
		_cLinE := alltrim(CLI->A1_END)+";"  + " " + _cComple +";"
	Endif	
	
	cLin := padl(alltrim(CLI->A1_COD),6,"0")+";"+;
			Alltrim(CLI->A1_NREDUZ)+";"+;
			_cLinE + ;		
			Alltrim(CLI->A1_MUN) +";"+;
			alltrim(CLI->A1_EST)+";"+;
			transform(CLI->A1_DLATI,"@R 999.99999999999999") +";"+;
			transform(CLI->A1_DLONG,"@R 999.99999999999999") +";"+;
			alltrim(CLI->A1_VEND)+";"+;
			alltrim(CLI->A1_TEL)+";"+;
			alltrim(CLI->A1_TEL1)+";"+;
			alltrim(CLI->A1_TEL2)+";"+;
			alltrim(CLI->A1_CELULAR)+";"+ CHR(13)+CHR(10)
			
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	CLI->(DBSKIP())
	
enddo

CLI->(dbclosearea())

fclose(nHdl)

Return


Static Function Adesivos()

Local nHdl  := fcreate(alltrim(mv_par01)+'adesivos.csv')

//001=SPLASH DE LEITE;002=SWRIL;004=MAGNUM;005=VEK PREMIUM;006=SORVANE;007=SEM ADESIVO;008=MAGNUM/CORNETTO;999=OUTROS BENS      
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("T9_DADESIV")
	
	aAdev := Separa(SX3->X3_CBOX,';',.F.)
	
	for nx := 1 to Len(aAdev)
		cLin := Strtran(alltrim(aAdev[nx]),'=',';')+";"+ CHR(13)+CHR(10)
		
		fwrite(nHdl,cLin,Len(cLin))
	
	Next
	
Endif

fclose(nHdl)

Return


Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes Help
	aadd (_aRegsPerg, {01, "Local do arquivo XML?         ", "C", 60, 0,  "",   "DIR", {},    ""})
	aadd (_aRegsPerg, {02, "Gerar Clientes?   			  ", "N", 1,  0,  "",   "   ", {"Sim","Não"}, ""})
	aadd (_aRegsPerg, {03, "Cliente De ?                  ", "C", 6 , 0,  "",   "SA1", {},    ""})
	aadd (_aRegsPerg, {04, "Cliente Ate ?                 ", "C", 6 , 0,  "",   "SA1", {},    ""})
	aadd (_aRegsPerg, {05, "Gerar Modelo Adesivo          ", "N", 1,  0,  "",   "   ", {"Sim","Não"}, ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return
