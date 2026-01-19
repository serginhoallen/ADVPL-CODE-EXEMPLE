#include "rwmake.ch"

User Function QuisExportCad()

Public cCodCtb:=Space(2)
SetPrvt("CPERG,AREGS,I,J")

CbTxt    := ""
CbCont   := ""
tamanho  := "G"
limite   := 220
titulo   := PADC("Gera Arquivo EXP - Quisvi dos Cadastro de Cliente e Fornecedor - ",74)
cDesc1   := PADC("Este programa ira gerar arquivo texto com extensão EXP das",74)
cDesc2   := PADC("inf. necessárias para exportaçao do Faturamento e Compras.",74)
cDesc3   := ""
nomeprog := "QuisExportCad"
nLastKey := 0
lContinua:= .T.

@ 96,42 TO 323,505 DIALOG oDlg TITLE "Gera Arq.EXP"
cPerg    := "QEXCAD"
@ 30,20 Psay "Esta Rotina efetuara a Exportacao de dados das "
@ 50,20 Psay "Notas Fiscais para arquivos textos com extensão EXP."
@ 91,139 BMPBUTTON TYPE 5 ACTION Pergunte("QEXCAD")
@ 91,168 BMPBUTTON TYPE 1 ACTION GeraArq()
@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED

Return

Static function GeraArq()
************************

If mv_par01 == 1
	V_NOMPRV:= "c:\CLIENTE.EXP"
Else
	V_NOMPRV:= "c:\FORNECE.EXP"
EndIf

V_ALIAS := fCreate(V_NOMPRV)

If V_ALIAS == -1
	MsgBox("Nao foi possivel criar arquivo EXP!","Atencao!","STOP")
	return
Endif

If mv_par01 == 1
		
	dbSelectArea("SA1")
	dbGotop()

Else

	dbSelectArea("SA2")
	dbGotop()

EndIf

While !Eof()
	
	If mv_par01 == 1
		aLayC:= {}
		aadd(aLayC, SubStr(SA1->A1_COD,1,5))		// 01 CODIGO Código do Emitente ou Destinatário          INTEIRO(05) 1 5
		aadd(aLayC, SubStr(SA1->A1_NOME,1,40))		// 02 NOME Nome                                          CHARACTER(40) 6 45
		aadd(aLayC, SubStr(SA1->A1_END,1,30))		// 03 ENDERECO Endereço                                  CHARACTER(30) 46 75
		aadd(aLayC, SA1->A1_MUN+Space(15))			// 04 MUNICIPIO Município                                CHARACTER(30) 76 105
		aadd(aLayC, SA1->A1_CEP)					// 05 CEP Cep                                            CHARACTER(08) 106 113
		aadd(aLayC, SA1->A1_EST)					// 06 UF Unidade Federal                                 CHARACTER(02) 114 115
		aadd(aLayC, SA1->A1_CGC+Space(04))			// 07 CNPJ Cnpj                                          CHARACTER(18) 116 133
		aadd(aLayC, SA1->A1_INSCR)					// 08 INSC_ESTADUAL Inscrição Estadual                   CHARACTER(18) 134 151
		aadd(aLayC, "       ")						// 09 *** Sem Uso                                        INTEIRO(07) 152 158
		aadd(aLayC, "0")							// 10 CONTRIB Produtor Rural '1' = Sim '0' = Não         INTEIRO(01) 159 159
		aadd(aLayC, "      ")						// 11 COD_CONTABIL Código CONTÁBIL                       CHARACTER(6) 160 165
		aadd(aLayC, "S")							// 12 FLAG_CONT Contribuinte de ICMS 'S' = Sim 'N' = Não CHARACTER(1) 166 166
		aadd(aLayC, SA1->A1_TEL)					// 13 TELEFONE Telefone                                  CHARACTER(15) 167 181
		aadd(aLayC, "           ")					// 14 CPF                                                CHARACTER(11) 182 192
	Else
		aLayC:= {}
		aadd(aLayC, SubStr(SA2->A2_COD,1,5))		// 01 CODIGO Código do Emitente ou Destinatário          INTEIRO(05) 1 5
		aadd(aLayC, SubStr(SA2->A2_NOME,1,40))		// 02 NOME Nome                                          CHARACTER(40) 6 45
		aadd(aLayC, SubStr(SA2->A2_END,1,40))		// 03 ENDERECO Endereço                                  CHARACTER(30) 46 75
		aadd(aLayC, SA2->A2_MUN+Space(15))			// 04 MUNICIPIO Município                                CHARACTER(30) 76 105
		aadd(aLayC, SA2->A2_CEP)					// 05 CEP Cep                                            CHARACTER(08) 106 113
		aadd(aLayC, SA2->A2_EST)					// 06 UF Unidade Federal                                 CHARACTER(02) 114 115
		aadd(aLayC, SA2->A2_CGC+Space(04))			// 07 CNPJ Cnpj                                          CHARACTER(18) 116 133
		aadd(aLayC, SA2->A2_INSCR)					// 08 INSC_ESTADUAL Inscrição Estadual                   CHARACTER(18) 134 151
		aadd(aLayC, "       ")						// 09 *** Sem Uso                                        INTEIRO(07) 152 158
		aadd(aLayC, "0")							// 10 CONTRIB Produtor Rural '1' = Sim '0' = Não         INTEIRO(01) 159 159
		aadd(aLayC, "      ")						// 11 COD_CONTABIL Código CONTÁBIL                       CHARACTER(6) 160 165
		aadd(aLayC, "S")							// 12 FLAG_CONT Contribuinte de ICMS 'S' = Sim 'N' = Não CHARACTER(1) 166 166
		aadd(aLayC, SA2->A2_TEL)					// 13 TELEFONE Telefone                                  CHARACTER(15) 167 181
		aadd(aLayC, "           ")					// 14 CPF Cpf                                            CHARACTER(11) 182 192
	EndIf

	aadd(aLayC,Chr(13)+Chr(10))
	V_LINHA := ""
	For ii := 1 to Len(aLayC)
		V_LINHA := V_LINHA + aLayC[ii]
	Next
	If fWrite(V_ALIAS, V_LINHA, Len(V_LINHA)) <> Len(V_LINHA)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			fClose(V_ALIAS)
			Exit
		Endif
	Endif

	If mv_par01 == 1
		
		dbSelectArea("SA1")
		dbSkip()

	Else

		dbSelectArea("SA2")
		dbSkip()()

	EndIf
End

fClose(V_ALIAS)
Close(oDlg)

Return
