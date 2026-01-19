#include "rwmake.ch"

User Function IPS003()
/*
SetPrvt("CPERG,_CPORTA,CCODP,PRODUTO,NOTA,_SALIAS")
SetPrvt("AREGS,I,J,")

/*
 IPS003   : Autor   : Paola       Data  22.05.07 
 Descrição : Rotina de impressao de etiquetas codigo de Barras          
           : do cadastro de produtos                                  
*/
cPerg      := "IPS003"  // Nome da Pergunte

/*
 Verifica as perguntas selecionadas
 mv_par01 == Codigo do Produto
 mv_par02 == Quantidade de etiquetas
 mv_par03 == Porta de saida COM1 / COM2 / LPT1 / LPT2
*/
ValidPerg()

IF ! Pergunte(cPerg,.T.)               // Pergunta no SX1
 Return
Endif
Processa({|| _Eti() })
Return

Static Function _Eti()
If     mv_par03 == 1
 _cPorta   := "COM1:9600,E,8,2" //"COM1:9600,e,7,2"  // Default
ElseIf mv_par03 == 2
 _cPorta    := "COM2:9600,e,7,2"
ElseIf mv_par03 == 3
 _cPorta    := "LPT1"
ElseIf mv_par03 == 4
 _cPorta    := "LPT2"
EndIf
// BUSCA CODIGO DE BARRAS DO PRODUTO NO SB1
cCodP := mv_par01 + space(4)
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cCodP)
PRODUTO:=LEFT(SB1->B1_CODBAR,12)
NOME   :=Left(Sb1->b1_desc,15)

MSCBPRINTER("S300",_cPorta,NIL,42,.f.,,,,,,.T.) //Seta tipo de impressora no padrao ZPL
            // 1      2     3   4  5   6    7   8   9   10
MSCBCHKSTATUS(.F.)
MSCBBEGIN(val(mv_par02),4) //Inicio da Imagem da Etiqueta
//MSCBGRAFIC(2.3,2.5,"LOGO") //Posiciona o logotio 
MSCBSAY(10,3,"NOME ","N","C","018,010",.t.) //Imprime Texto
MSCBSAY(13,6.5,"Químico Responsável Eng.Fernando Pozza","N","C","018,010",.t.)
MSCBSAY(15,6.5,"CRQ n. 05302092 - 5 Região","N","C","018,010",.t.)
MSCBSAY(18,6.5,"CNPJ:92678432/001-74","N","C","018,010",.t.)
MSCBLineH(01,10,80) //Monta Linha Horizontal
//MSCBSAY(25,2,"Codigo Interno","N","B","11,7")
//MSCBSAY(35,5,SB1->B1_COD,"N","E","28,15")
//MSCBSAY(4,12,"Descricao","N","B","11,7")
//MSCBSAY(4,16,SB1->B1_DESC,"N","F","26,13")
//MSCBLineH(01,20,80)


MSCBSAYBAR(6,4,PRODUTO,"N","E",4,.f.,.t.,.f.,,2,1,.f.,.f.,"1",.t.)
MSCBEND() //Fim da Imagem da Etiquet
MSCBCLOSEPRINTER()
Return

/*
 Funcao      : VALIDPERG    Autor : Fernando Alves         Data : 05/04/99 
 Descrição   : Verifica as perguntas incluindo-as caso não existam        
 Modificacoes: Julio Jacovenko, 10/12/99
 Motivo      : Para que a funcao fique generica
*/
Static Function ValidPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg :="IPS003"
aRegs :={}
aAdd(aRegs,{cPerg,"01","Produto                 ?","mv_cha","C",11,0,0,"G","","mv_par01","","ZZZZZZZZZZZzzzz","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Quantidade de etiquetas ?","mv_chb","C",3,0,0,"G","","mv_par02","","001","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Qual a Porta            ?","mv_chc","N",1,0,0,"C","","mv_par03","COM1","" ,"","COM2","","","LPT1","","","LPT2","","","",""})
For i:=1 to Len(aRegs)
 If !dbSeek(cPerg+aRegs[i,2])
  RecLock("SX1",.T.)
  For j:=1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
  MsUnlock()
 Endif
Next
dbSelectArea(_sAlias)
Return

*/
