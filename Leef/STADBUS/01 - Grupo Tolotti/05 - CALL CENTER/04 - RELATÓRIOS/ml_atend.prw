#INCLUDE "rwmake.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_ATEND ³ Autor ³ Eleandro Casagrande   ³ Data ³ Nov/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emissao do atendimento telemarketing                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ML_ATEND()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros        ³
//³ mv_par01      // Atendimento                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString := "SUC"
cDesc1  := "Este programa tem como objetivo, Imprimir os atendimentos"
cDesc2  := "do call center conforme parametro selecionado"
cDesc3  := ""
tamanho := "P"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLATEN",Len(SX1->X1_GRUPO))
titulo  := "Atendimento"
wnrel   := "ML_ATEND"
nTipo   := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.t.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif
                                      
#IFDEF WINDOWS
   RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 23/07/01 ==>    RptStatus({|| Execute(RptDetail)})
   Return
   Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo     := IIF(aReturn[4]==1,15,18)
li        := 80
m_pag     := 1
_aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:=""
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890


dbselectarea("SUC")
dbsetorder(1)
if ! dbseek(xFilial("SUC") + mv_par01 )
   alert("Atendimento nao cadastrado !!!")
   return
endif   

li:=03

do while ! eof () .and. xFilial("SUC") + mv_par01 == UC_FILIAL + UC_CODIGO

   incregua()              

   cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)           
     
   @ li, 025 psay "A T E N D I M E N T O: " + mv_par01
   li++
   @ li, 000 psay replicate("-",080)
   li++
   
   @ li, 000 psay "Codigo"
   @ li, 010 psay "Data"
   @ li, 025 psay "Linha"
   @ li, 035 psay "Horario"
   @ li, 045 psay "Funcionario"
   li++                   
   @ li, 000 psay suc -> uc_codigo
   @ li, 010 psay suc -> uc_data
   
   if !empty(suc -> uc_linha)
      @ li, 025 psay suc -> uc_linha
   else   
      @ li, 025 psay suc -> uc_intermu
   endif   
   
   @ li, 035 psay suc -> uc_horlin
   @ li, 045 psay posicione("SRA",1,xFilial("SRA")+suc->uc_colab,"RA_NOME")
      
   li++
   
   @ li, 000 psay replicate("-",80)
   
   li++
   
   //IMPRESSAO DAS INFORMACOES DO USUARIO QUE GEROU O ATENDIMENTO
   _aArea := GetArea()
   dbselectarea("SUD")
   dbsetorder(1)
   dbseek(xFilial("SUD") + mv_par01)
   
   @ li, 000 psay "Usuario"
   @ li, 031 psay "Endereco"
   @ li, 072 psay "Fone"
   
   li++
   
   @ li, 000 psay Left(AllTrim(sud->ud_cliente),30)
   @ li, 031 psay Left(AllTrim(sud->ud_enderec),40)
   @ li, 072 psay Left(AllTrim(sud->ud_foneusu),8)
   
   RestArea(_aArea)
   
   li++
   li++
     
   @ li, 000 psay replicate("-",25)+"Descricao da Reclamacao"+replicate("-",32)
   li++
            
	_cMemo := MSMM(SUC->UC_CODOBS, 80)
	For i := 1 To MlCount(_cMemo, 80) 
       @ li, 001 psay MemoLine(_cMemo,80,i)
	   li++
	Next

   li++
   li++
   
   
   @ li, 000 psay replicate("-",25)+"Posicao da Empresa"+replicate("-",37)
   li++
            
	_cMemo := MSMM(SUC->UC_CODMOT, 80)
	For i := 1 To MlCount(_cMemo, 80) 
       @ li, 001 psay MemoLine(_cMemo,80,i)
	   li++
	Next
         
   li++
   li++
        
   @ li, 000 psay replicate("-",080)
   li++

   dbselectarea("SUD")
   dbsetorder(1)
   dbseek(xFilial("SUD") + mv_par01)
   
   
   @ li, 000 psay "Data do retorno"
   @ li, 025 psay "Responsavel"   
   @ li, 045 psay "Classificacao"
   li++                        
   @ li, 000 psay suc -> uc_dtencer
   
   //busca a descricao da ocorrencia
   @ li, 045 psay LEFT(alltrim( posicione("SU9",2,xFilial("SU9") + sud->ud_ocorren, "U9_DESC" ) ), 35)
      
   li++
   @ li, 000 psay replicate("-",080)
   li++
   li++
   
   @ li, 000 psay "(   ) Procede           (   ) Advertencia Verbal            (   ) Suspensao"
   li++
   @ li, 000 psay "(   ) Nao procede       (   ) Advertencia por Escrito       (   ) Termino Contrato"
   
   li++
   li++
   li++
   
   @ li, 000 psay "Visto das partes envolvidas em  ____/____/____"   
   li++
   li++   
   li++   
   li++   
   @ li, 000 psay "Motorista"   
   li++
   li++
   li++        
   @ li, 000 psay "__________________________________"


   li++
   li++   
   @ li, 000 psay "Cobrador"
   @ li, 040 psay "Administracao"
   li++
   li++
   li++
   @ li, 000 psay "__________________________________"
   @ li, 040 psay "__________________________________"
   

   li++
   li++
   li++   
   @ li, 000 psay replicate("-",27)+"Versao do Reclamado"+replicate("-",34)
   li++
   li++
   li++
   li++
   li++
   li++
   @ li, 000 psay replicate("-",080)

            
   li++ 
    
   dbselectarea("SUC")
   dbskip()
enddo


Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)


Return




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Atendimento        ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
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


