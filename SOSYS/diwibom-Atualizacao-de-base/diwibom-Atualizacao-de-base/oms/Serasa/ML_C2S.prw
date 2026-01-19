#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_C2S    บ Autor ณ Jose Vergan        บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Programa criado para gerar um arquivo de dados para o SERA-บฑฑ
ฑฑบ          ณ SA. Sera utilizado para atualizar o cadastro de clientes   บฑฑ
ฑฑบ          ณ conforme a Receita Federal (processo da NF-e)              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo paa empresa Diwibom Ltda.                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ML_C2S()

Local cCadastro := "Criacao de Arquivo - Informacoes para o SERASA)"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

AADD(aSays,"   Este programa tem como objetivo criar um arquivo texto com os da- ")
AADD(aSays,"   dos dos clientes da Diwibom para a analise do SERASA. Esta anali- ")
AADD(aSays,"   se ้ necessแria para o processo de implanta็ใo da NF-e.           ")

AADD(aButtons, { 1,.T.,{|| nOpca :=  1, If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Gera_Arq() } )
Endif

Return

//FUNCAO QUE GERA O ARQUIVO PARA O SERASA
Static Function Gera_Arq()
   
   Local _aArea    := GetArea()
   Local cTmpAlias := GetNextAlias()
   Local _sQuery   := ""
   Local nHdl1     := fCreate('C:\FISICA.TXT',0)
   Local nHdl2     := fCreate('C:\JURIDICA.TXT',0)
   Local _xFim     := CHR(13)+CHR(10)
   Local sLin      := ""
   
   cAlias  := GetNextAlias()
   _sQuery := " SELECT SA1.A1_CGC, "
   _sQuery += "        SA1.A1_PESSOA, "
   _sQuery += "        SA1.A1_NOME "
   _sQuery += "   FROM "+RetSqlName("SA1")+" SA1 "
   _sQuery += "  WHERE SA1.D_E_L_E_T_ = '' "
   _sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
   _sQuery += "    AND SA1.A1_MSBLQL  <> 1 "
   _sQuery += " ORDER BY SA1.A1_PESSOA "
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())
	   
	   IncProc("Processando cliente... " + ALLTRIM((cTmpAlias)->A1_NOME) )
	   
	   //CRIA UM ARQUIVO PARA CLIENTES DO TIPO JURIDICO
	   If ALLTRIM((cTmpAlias)->A1_PESSOA) == "J"
	      sLin := ""
	      sLin := ALLTRIM((cTmpAlias)->A1_CGC)
	      sLin += _xFim
	      fwrite(nHdl2,sLin,Len(sLin))
	   Else
	      //CRIA UM ARQUIVO PARA CLIENTES DO TIPO FISICA
	      sLin := ""
	      sLin := ALLTRIM((cTmpAlias)->A1_CGC)
	      sLin += _xFim
	      fwrite(nHdl1,sLin,Len(sLin))
	   EndIf
	   
	   (cTmpAlias)->(DbSkip())
	   
	EndDo
   (cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
	fclose(nHdl1)
	fclose(nHdl2)

Return
