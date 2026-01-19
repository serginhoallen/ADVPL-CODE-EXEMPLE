#Include 'rwmake.ch'
#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SHOWDDUS    ºAutor  ³Dario Jr          º Data ³  20/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para gerar relatório com  informações do            º±±
±±º          ³ Cadastro de Usuários                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER FUNCTION SHOWDDUS

Private cPerg	:=	'ZSHOWUS'
Private	aUsers	:=	{}
Private aUsrModu:=	{}
Private cNomeArq:=	"INFO_USERS"
Private cArqTxt :=	"C:\Totvs\ERP\Protheus11\Protheus_Data\cprova\" + cNomeArq + ".TXT"
Private nHdl    :=	fCreate(cArqTxt)
Private cCpo    :=	""
Private cEOL    :=	CHR(13)+CHR(10)
Private cCabec	:=	""
Private	nQtdAtiv:=	0


//	Chamada da Função de elaboração dos parâmetros da rotina
ValidPerg(cPerg)

If	!Pergunte(cPerg)
	Return()
EndIf


// Valida se criou o txt
If nHdl == -1
    MsgAlert("O arquivo de nome " + cArqTxt + " nao pode ser executado! Verifique os parametros.","Atencao!")
    Return
Endif
/************************************************************************************/
// Grava cabeçalho 01 no Txt
nTamLin	:=	132
cLin	:=	Space(nTamLin) + cEol
cCabec	:=	"DATA INCLUSAO"	+ "|"+;	//	Data de Inclusão no sistema
			"STATUS"		+ "|"+;	//	Status do Usuário (Ativo ou Inativo)
			"ID" 			+ "|"+;	//	Numero de Identificação do Usuário
			"USUARIO"		+ "|"+;	//	ID do Usuário
			"NOME"			+ "|"+;	//	Nome Completo do Usuário
			"ID SUP"		+ "|"+;	//	Numero de Identificação do Superior
			"DEPARTAMENTO"	+ "|"+;	//	Departamento
			"CARGO"			+ "|"+;	//	Cargo
			"E-MAIL"		+ "|"+;	//	E-mail
			"SENHA PADRÃO?"	+ "|"+;	//	Se a senha ainda está no padrão ou foi alterada
			"NºACESS"		+ "|"+;	//	Número de Acessos Simultãneos
			"TIME OUT"		+ "|"+;	//	Tempo de desligamento quando não utilizado
			"VINC.EMP"		+ "|"+;	//	Vínculo Funcional - Empresa
			"VINC.FILIAL"	+ "|"+;	//	Vínculo Funcional - Filial
			"VINC.MATRICULA"+ "|"+;	//	Vínculo Funcional - Matrícula
			"ALT. DTBASE?"	+ "|"+;	//	Tem permissão para alterar a data base?
			"QTD DIAS RETR"	+ "|"+;	//	Quantos dias pode retroceder a data base
			"QTD DIAS AVAN"	+ "|"+;	//	Quantos dias pode avançar a data base
			"DOMINGO INI"	+ "|"+;	// 	Horário inicial para acesso no Domingo
			"DOMINGO FIN"	+ "|"+;	// 	Horário final para acesso no Domingo
			"SEGUNDA INI"	+ "|"+;	// 	Horário inicial para acesso na Segunda-feira
			"SEGUNDA FIN"	+ "|"+;	// 	Horário final para acesso na Segunda-feira
			"TERÇA INI"		+ "|"+;	// 	Horário inicial para acesso na Terça-feira
			"TERÇA FIN"		+ "|"+;	// 	Horário final para acesso na Terça-feira
			"QUARTA INI"	+ "|"+;	// 	Horário inicial para acesso na Quarta-feira
			"QUARTA FIN"	+ "|"+;	// 	Horário final para acesso na Quarta-feira
			"QUINTA INI"	+ "|"+;	// 	Horário inicial para acesso na Quinta-feira
			"QUINTA FIN"	+ "|"+;	// 	Horário final para acesso na Quinta-feira
			"SEXTA INI"		+ "|"+;	// 	Horário inicial para acesso na Sexta-feira
			"SEXTA FIN"		+ "|"+;	// 	Horário final para acesso na Sexta-feira
			"SABADO INI"	+ "|"+;	// 	Horário inicial para acesso no Sabado
			"SABADO FIN"	+ "|"+;	// 	Horário final para acesso no Sabado
			cEol
cLin	:=	Stuff( cLin,1,132,cCabec )
fWrite( nHdl,cLin,Len( cLin ) )
cLin	:=	""

//	Alimenta Array com informações do cadastro de usuários

aUsers	:=	AllUsers( .F. , .T. )

//	Percorre todos os Usuários
For n = 1 To Len(aUsers)
	If MV_PAR03	=	"2"		//	Somente usuários ativos
		If	aUsers[ n ][ 1,17 ]
			Loop
		EndIf
	EndIf
	If MV_PAR04	=	"2"		//	Não lista usuários Administradores
		If	aScan( aUsers[ n ][ 1,10 ],"000000" ) >  1
			Loop
		EndIf
	EndIf
	//	Grava Informações do Usuário
	//	Status
	cCpo	+= DtoC(aUsers[n][1][24])					+ "|"		//	Data de Inclusão no sistema
	If !MV_PAR03	=	"1"		//	Somente usuários ativos
		If	aUsers[n][1,17]
			cCpo += "BLOQUEADO"								+ "|"		//	Status do Usuário (Inativo)
		Else
			cCpo += "DESBLOQUEADO"							+ "|"		//	Status do Usuário (Ativo)
		EndIf
	Else
		cCpo += "DESBLOQUEADO"							+ "|"		//	Status do Usuário (Ativo)
	EndIf
	//	Dados do usuário
	cCpo += aUsers[n][1][1]								+ "|" 		//	Numero de Identificação do Usuário
	cCpo += aUsers[n][1][2]								+ "|"		//	ID do Usuário
	cCpo += aUsers[n][1][4]								+ "|"		//	Nome Completo do Usuário
	cCpo += aUsers[n][1][11]							+ "|"		//	Numero de Identificação do Superior
	cCpo += aUsers[n][1][12]							+ "|"		//	Departamento
	cCpo += aUsers[n][1][13]							+ "|"		//	Cargo
	cCpo += aUsers[n][1][14]							+ "|"		//	E-mail
	If	!aUsers[n][1][9]
		cCpo += "NÃO"									+ "|"		//	Alterar a Senha no Próximo Logon
	Else
		cCpo += "SIM"									+ "|"		//	Alterar a Senha no Próximo Logon
	EndIf
	//	Restrições de Acesso
	cCpo	+= Transform(aUsers[n][1,15],"@E 9999")		+ "|"		//	Número de Acessos Simultãneos
	cCpo	+= Transform(aUsers[n][1][25],"@E 9999")	+ "|"		//	TimeOut
	cCpo	+= aUsers[n][1][22]							+ "|"		//	Vínculo Funcional - Empresa
	cCpo	+= aUsers[n][1][22]							+ "|"		//	Vínculo Funcional - Filial
	cCpo	+= aUsers[n][1][22]							+ "|"		//	Vínculo Funcional - Matrícula
	cCpo	+= Transform(aUsers[n][1][23][1],"@!")		+ "|"		//	Permite Alterar Data Base?
	cCpo	+= Transform(aUsers[n][1][23][2],"@E 9999")	+ "|"		//	Dias para retroceder a data
	cCpo	+= Transform(aUsers[n][1][23][3],"@E 9999")	+ "|"		//	Dias para avançar a data
	If	Len(aUsers[n][2][1])	>	0
		cCpo	+= aUsers[n][2][1][1]					+ "|"		//	Horário para acesso no Domingo
		cCpo	+= aUsers[n][2][1][2]					+ "|"		//	Horário para acesso na Segunda-feira
		cCpo	+= aUsers[n][2][1][3]					+ "|"		//	Horário para acesso na Terça-feira
		cCpo	+= aUsers[n][2][1][4]					+ "|"		//	Horário para acesso na Quarta-feira
		cCpo	+= aUsers[n][2][1][5]					+ "|"		//	Horário para acesso na Quinta-feira
		cCpo	+= aUsers[n][2][1][6]					+ "|"		//	Horário para acesso na Sexta-feira
		cCpo	+= aUsers[n][2][1][7]					+ "|"		//	Horário para acesso no Sabado
	Else
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso no Domingo
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso na Segunda-feira
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso na Terça-feira
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso na Quarta-feira
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso na Quinta-feira
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso na Sexta-feira
		cCpo	+= "00:00|00:00"						+ "|"		//	Horário para acesso no Sabado
	EndIf
	cCpo	+=	cEOL
	cLin	:=	Stuff(cLin,1,Len(cCpo),cCpo)
	fWrite(nHdl,cLin,Len(cLin))
	cCpo	:=	""
	cLin	:=	""

	Aadd(aUsrModu,{	SubStr((aUsers[n][1,1] + SPACE(06)),1,06) + SPACE(02),;
					SubStr((aUsers[n][1,2] + SPACE(30)),1,30) + SPACE(02),;
					aUsers[n][3]	})

	nQtdAtiv	++
Next

//	Cria linha de separação de informações no arquivo
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo += Replicate("-",132) + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""
/************************************************************************************/
// Grava cabeçalho 02 no Txt
//	Filiais dos Usuários
nTamLin	:=	132
cLin	:=	Space(nTamLin) + cEol
cCabec	:=	"ID" 			+ "|"+;	//	Numero de Identificação do Usuário
			"USUARIO"		+ "|"+;	//	ID do Usuário
			"FILIAL"		+ "|"+;	//	Filial
			"DESCRIÇÃO"		+ "|"+;	//	Descrição da Filial
			cEol
cLin	:=	Stuff(cLin,1,132,cCabec)
fWrite(nHdl,cLin,Len(cLin))
cLin	:=	""

//	Percorre todos os Usuários
For n = 1 To Len(aUsers)
	If MV_PAR03	=	"1"		//	Somente usuários ativos
		If	aUsers[n][1,17]
			Loop
		EndIf
	EndIf
	If	ValType(aUsers[n][2][6])	=	"A"
		//	Grava Informações do Usuário
		//	Dados do usuário
		cCpo += aUsers[n][1][1]								+ "|" 		//	Numero de Identificação do Usuário
		cCpo += aUsers[n][1][2]								+ "|"		//	ID do Usuário
		If Len(aUsers[n][2])	>	0
			If Len(aUsers[n][2][6])	>	0
				If aUsers[n][2][6][1]	=	'@@@@'
					cCpo += "TODAS"									+ "|"		//	Filial
					cCpo +=	"TODAS AS EMPRESAS E FILIAIS"			+ "|"	//	Descrição da Filial
				Else
					cCpo += SubStr(aUsers[n][2][6][1],3,6)			+ "|"		//	Filial
					cCpo +=	SubStr(Posicione("SM0",1,aUsers[n][2][6][1],"M0_FILIAL"),1,60)	+ "|"	//	Descrição da Filial
				EndIf
			EndIf
		EndIf
		cCpo	+=	cEOL
	EndIf
Next

//	Cria linha de separação de informações no arquivo

cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo += Replicate("-",132) + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""
/************************************************************************************/
cCpo += "TOTAL DE USUARIOS CADASTRADOS:"  +;
		Transform(Len(aUsers),"@E 999") + cEOL	//	Numero de Usuários
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""
cCpo += "TOTAL DE USUARIOS ATIVOS:"  +;
		Transform(nQtdAtiv,"@E 999") + cEOL		//	Numero de Usuários Ativos
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))

//	Cria linha de separação de informações no arquivo
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo += Replicate("-",132) + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""
/************************************************************************************/
cCpo += "USUÁRIOS POR MÓDULO:"  + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""

// Grava cabeçalho 03 no Txt
//	Usuários por Módulo
nTamLin	:=	132
cLin	:=	Space(nTamLin) + cEol
cCabec	:=	"MODULO"		+ "|"+;	//	Sigla do Módulo
			"DESCRIÇÃO"		+ "|"+;	//	Descrição do Módulo
			"ID USUARIO"	+ "|"+;	//	Id do Usuário
			"NOME"			+ "|"+;	//	Nome do Usuário
			cEol
cLin	:=	Stuff(cLin,1,132,cCabec)
fWrite(nHdl,cLin,Len(cLin))
cLin	:=	""	

Private aModSys	:=	RetModName(.T.)
Private nNumModU:=	0
Private cIdModul:=	''
Private aUsMod1	:=	{}
Private aUsMod2	:=	{}

//	Estrutura do array aUsrModu:
//Aadd(aUsrModu,{	ID do Usuario + Nome do Usuário + aModuloUsr (Array contendo os Módulos do usuário - "Número + 'sigaadv' + arquivo de Menu")})
//	Percorre todos os módulos dos usuários
For	 n = 1 To Len(aUsrModu)
	For	nMod = 1 To Len(aUsrModu[N,3])
		If	SubsTr(aUsrModu[n,3,nMod],3,1)	=	"X"
			Loop
		EndIf
		nNumModU	:=	Val(SubsTr(aUsrModu[n,3,nMod],1,2))
		If	Len(aModSys)	<	nNumModU
			Loop
		EndIf
		cIdModul	:=	StrZero(nNumModU,2)
		cIdModul	+=	'|' + aModSys[nNumModU,2]
		cIdModul	+=	'|' + aModSys[nNumModU,3]

		//	Listagem dos Modulos em uso
		If	!aScan(aUsMod1,{|x| x[1] = StrZero(nNumModU,2)})
			Aadd(aUsMod1,{StrZero(nNumModU,2),aModSys[nNumModU,2],aModSys[nNumModU,3]})
		EndIf
		//	Modulos que o usuário acessa
		Aadd(aUsMod2,{ cIdModul,aUsrModu[n,2],SubsTr(aUsrModu[n,3,nMod],3,1),;
									SubsTr(aUsrModu[n,3,nMod],4,Rat("\",aUsrModu[n,3,nMod])-4),;
									SubsTr(aUsrModu[n,3,nMod],Rat("\",aUsrModu[n,3,nMod]) + 1,20)})
		nNumModU	:=	0
		cIdModul	:=	''

	Next nMod
Next n

aSort(aUsMod2,1)

Private cModulo	:=	""
For n = 1	To	Len(aUsMod1)
	/*If	*/aUsMod1[n,1]	<>	cModulo
		cCpo	+=  aUsMod1[n,1] + "|" //+ cEOL
		cLin	:=	Stuff(cLin,1,132,cCpo)
		fWrite(nHdl,cLin,Len(cLin))
		cCpo	:=	""
		cLin	:=	""
	/*EndIf	*/
	cCpo	+=  aUsMod1[n,2] + "|" + aUsMod1[n,3] /* + "|" + aUsMod1[n,5] */	+ cEOL
	cLin	:=	Stuff(cLin,1,132,cCpo)
	fWrite(nHdl,cLin,Len(cLin))
	cCpo	:=	""
	cLin	:=	""
	cModulo	:=	aUsMod1[n,1]
Next n

//	Cria linha de separação de informações
cCpo += Replicate("*",60) + cEOL
cLin	:=	Stuff(cLin,10,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""

For n = 1	To	Len(aUsMod2)
	/* If	*/aUsMod2[n,1]	<>	cModulo
		cCpo	+=  aUsMod2[n,1] + "|" //+ cEOL
		cLin	:=	Stuff(cLin,1,132,cCpo)
		fWrite(nHdl,cLin,Len(cLin))
		cCpo	:=	""
		cLin	:=	""
	/* EndIf	*/
	cCpo	+=  aUsMod2[n,2] + "|" + aUsMod2[n,3] + "|" +	aUsMod2[n,5]	+ cEOL
	cLin	:=	Stuff(cLin,1,132,cCpo)
	fWrite(nHdl,cLin,Len(cLin))
	cCpo	:=	""
	cLin	:=	""
	cModulo	:=	aUsMod2[n,1]
Next n

//	Cria linha de separação de informações no arquivo
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo += Replicate("-",132) + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""



/*
//	aUsers Completo
For n = 1 To Len(aUsers)
	If MV_PAR03	=	"1"		//	Somente usuários ativos
		If	aUsers[n][1,17]
			Loop
		EndIf
	EndIf
	//	Grava Informações do Usuário
	If	ValType(aUsers[n])	<>	"A"
		cCpo += SubStr(aUsers[n],1,132) + cEOL
		cLin	:=	Stuff(cLin,1,Len(cCpo),cCpo)
		fWrite(nHdl,cLin,Len(cLin))
		cCpo	:=	""
		cLin	:=	""
	Else
		For n1 = 1 To Len(aUsers[n])
			If	ValType(aUsers[n][n1])	<>	"A"
				cCpo += SubStr(aUsers[n][n1],1,132) + cEOL
				cLin	:=	Stuff(cLin,1,Len(cCpo),cCpo)
				fWrite(nHdl,cLin,Len(cLin))
				cCpo	:=	""
				cLin	:=	""			
			EndIf
		Next n1
	EndIf	
Next n
	
//	Cria linha de separação de informações no arquivo
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo += Replicate("-",132) + cEOL
cLin	:=	Stuff(cLin,1,132,cCpo)
fWrite(nHdl,cLin,Len(cLin))
cCpo	:=	""
cLin	:=	""
*/


// Fecha o arquivo txt
fClose(nHdl)
MSGINFO("Processo concluído com êxito, arquivo disponível em C:\Totvs\Protheus11\Protheus_Data\cprova\" + cNomeArq)


RETURN() 
/*********************************************************************************************/
/*********************************************************************************************/
/*********************************************************************************************/

//	Função de elaboração dos parâmetros da rotina
Static Function ValidPerg(cPerg)

Private cAlias := Alias()
Private aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Do Cod Usuário  ?" 	,"Do Cod Usuário  ?" 	,"Do Cod Usuário  ?" 	,"mv_ch1","C",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Até Cod Usuário ?" 	,"Até Cod Usuário ?" 	,"Até Cod Usuário ?" 	,"mv_ch2","C",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Lista Bloqueados ?"	,"Lista Bloqueados ?"	,"Lista Bloqueados ?"	,"mv_ch3","C",01,0,0,"C","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Lista Admins ?"		,"Lista Admins ?"		,"Lista Admins ?"		,"mv_ch4","C",01,0,0,"C","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(SubStr((cPerg + Space(10)),1,10) + aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

DbSelectArea(cAlias)
Return
