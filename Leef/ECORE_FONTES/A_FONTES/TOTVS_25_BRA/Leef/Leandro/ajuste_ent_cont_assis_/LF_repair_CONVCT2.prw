#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'
#DEFINE ENTER chr(13)+chr(10)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : CONVCT2                                                     ±±
±± Autor     : Leandro - Leef                                              ±±
±± Data      : 24/01/2024                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina q gera gera lancamento moeda 5                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
User Function RpairCT2
	Local nAtual := 0
// Declaracao de variavel
	Local aEmp:= {'01','02','03','05'}
	local cQuery := ''
	local aCmpAju := {}
	// CT2_CCC as 'cc',
	// CT2_ITEMC as 'office' ,
	// CT2_CLVLCR as 'area' ,
	// CT2_EC05CR  as 'country',
	// CT2_EC06CR as 'region' ,
	// CT2_EC07CR  as 'role',
	// CT2_EC08CR as 'employee',
	// CT2_EC09CR as 'category' ,
	// CT2_CLORCC as 'classe' ,
	// CT2_OPERC as 'operacao' ,
	// CT2_EC10C as 'account',
	// CT2_UNORCC as 'customer_ID',
	aCmpAju:={}
	aadd(aCmpAju,{'CT2_CCC',''})
	aadd(aCmpAju,{'CT2_ITEMC',''})
	aadd(aCmpAju,{'CT2_CLVLCR',''})
	aadd(aCmpAju,{'CT2_EC05CR',''})
	aadd(aCmpAju,{'CT2_EC06CR',''})
	aadd(aCmpAju,{'CT2_EC07CR',''})
	aadd(aCmpAju,{'CT2_EC08CR',''})
	aadd(aCmpAju,{'CT2_EC09CR',''})
	aadd(aCmpAju,{'CT2_CLORCC',''})
	aadd(aCmpAju,{'CT2_OPERC',''})
	aadd(aCmpAju,{'CT2_EC10C',''})
	aadd(aCmpAju,{'CT2_UNORCC',''})
	aadd(aCmpAju,{'CT2_CCD',''})
	aadd(aCmpAju,{'CT2_ITEMD',''})
	aadd(aCmpAju,{'CT2_CLVLDB',''})
	aadd(aCmpAju,{'CT2_EC05DB',''})
	aadd(aCmpAju,{'CT2_EC06DB',''})
	aadd(aCmpAju,{'CT2_EC07DB',''})
	aadd(aCmpAju,{'CT2_EC08DB',''})
	aadd(aCmpAju,{'CT2_EC09DB',''})
	aadd(aCmpAju,{'CT2_CLORCD',''})
	aadd(aCmpAju,{'CT2_OPERD',''})
	aadd(aCmpAju,{'CT2_EC10D',''})
	aadd(aCmpAju,{'CT2_UNORCD',''})
	//cQuery := "SELECT * FROM "+ RetSqlName("CT2") +" WHERE CT2_DATA BETWEEN '20240101' AND '20240131' AND CT2_DC IN ('1','2','3') AND CT2_MOEDLC = '01' AND D_E_L_E_T_ <> '*' AND CT2_FILIAL = '" + xFilial("CT2") + "' "
	cQuery := "SELECT CT2.R_E_C_N_O_ CT2RECNO, CT2.* FROM "+ RetSqlName("CT2") +" CT2 WHERE CT2_DATA BETWEEN '20240101' AND '20240131' AND CT2_DC IN ('1','2','3') AND CT2_MOEDLC = '05' AND D_E_L_E_T_ <> '*' AND CT2_ROTINA = 'CONVCT2'"
	IF Select("TRB") <> 0
		DbSelectArea("TRB")
		DbCloseArea()
	ENDIF
	//crio o novo alias
	cQuery  :=  ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
	DbselectArea("TRB")
	TRB->(dbGoTop())

	//Conta quantos registros existem, e seta no tamanho da r?ua
	Count To nTotal
	ProcRegua(nTotal)
	TRB->(dbGoTop())
	While !(TRB->(Eof()))
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		nRgMoed5:=TRB->CT2.R_E_C_N_O_
		CT2->(Dbsetorder(1))
		CT2->(Dbgotop())
		If (Dbseek(TRB->CT2_FILIAL+TRB->CT2_DATA+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+TRB->CT2_LINHA+TRB->CT2_TPSALD+TRB->CT2_EMPORI+TRB->CT2_FILORI+"01"))
			For nnCt2 := 1 to len (aCmpAju)
				cCmpCt2:='(CT2)->'+aCmpAju[nnCt2,1]
				aCmpAju[nnCt2,2]:=&(cCmpCt2)
			next
		endif
		CT2->(Dbgoto(nRgMoed5))
		if RecLock("CT2",.T.)
			For nnCt2 := 1 to len (aCmpAju)
				cCmpCt2:='(CT2)->'+aCmpAju[nnCt2,1]
				if Empty(&(cCmpCt2)) .and. !(Empty(aCmpAju[nnCt2,2]))
					&(cCmpCt2) := aCmpAju[nnCt2,2]
				endif
			next
			MSUNLOCK
		endif

		TRB->(Dbskip())
	Enddo
    DbSelectArea("TRB")
    DbCloseArea()
Return

inicio 22:36 - Analise das tabelas CT2010, ct2050,
Executando querys.,
23:15 Não tem como chegar nos itens das notas, ou nas account via registros gerado no fonte do leandro, no maximo 
percorrer o historico para ver as notas,, margem para erro muito alta.
00:15 no apsdu, replicando a query dele com a moeda 05 , 
00:39 testando a busca do registro origem (Moeda 1) via seek setorder 1 da CT2, todos os campos deste indice foram gravados.
01:12 Inicio de testes do seexk faendo a troca de moeda, 
01:47 Criando  o fonte paracom query igual ao convct2, porem com moeda 5 e gravando o recno, 
02:05 Dando um seek oreder 1 com a moeda  01, 
02:10 apos posiciona no registro da moeda1 
pega os dados dos campos fornecidos pelo inácio, usando uma array bidimensiona, 
[X,1]  - nome do campos 
[x,2] - para armazenar o conteudo do registro da moeda 01
Notei que faltam os campos de débito.
adicionado campos "D" na array .
02:50 fonte pronto, validar amanhã .
