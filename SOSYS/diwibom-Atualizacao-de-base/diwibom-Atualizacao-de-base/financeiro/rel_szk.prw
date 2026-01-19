#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  REL_SZK ³ Autor ³  Eleandro Casagrande  ³ Data ³ Jan/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Movimentacao de Conservadora                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function REL_SZK()

   
cPerg :=Padr("RELSZK",Len(SX1->X1_GRUPO))
_ValidPerg()
pergunte(cPerg,.F.)

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro         ³
//³ mv_par01              Codigo Mov  de        ³
//³ mv_par02              Codigo Mov ate        ³
//³ mv_par03              Data  de              ³
//³ mv_par04              Data ate              ³
//³ mv_par05              Numero de Vias        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZK"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir as movimentacoes")
cDesc2   := OemToAnsi("das conservadoras") 
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "REL_SZK"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
nTipo   := 0
titulo   := "Movimentacao de Conservadoras"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
aOrd     := {"Por Codigo"}

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

If nLastKey == 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Set Filter To
   Return
Endif
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Query temporária para impressao do relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( { ||_ApendDB() } )	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do relatorio                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail() })

dbclosearea("TMP")

Return(.T.)





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Query temporaria                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function _ApendDB

cQuery := "SELECT ZK.ZK_CODCLI, ZK.ZK_NOMCLI, ZK.ZK_NUMERO, ZK.ZK_SUB, ZK.ZK_TRO, ZK.ZK_REF, ZK.ZK_MEC, "
cQuery := cQuery + " ZK.ZK_OUT, ZK.ZK_INI, ZK.ZK_ABE, ZK.ZK_CON, ZK.ZK_DIV, ZK.ZK_EXC, "
cQuery := cQuery + " ZK.ZK_OU2, ZK.ZK_ADI, ZK.ZK_RET, ZK.ZK_RED, ZK.ZK_RTO, ZK.ZK_ENC, "
cQuery := cQuery + " ZK.ZK_PER, ZK.ZK_PAR, ZK.ZK_DEN, ZK.ZK_LIT, ZK.ZK_INA, ZK.ZK_MEL, "
cQuery := cQuery + " ZK.ZK_TRA, ZK.ZK_OU3, ZK.ZK_ENVIA, ZK.ZK_RETIRA, ZK.ZK_MAR, ZK.ZK_TIP, "
cQuery := cQuery + " ZK.ZK_NU, ZK.ZK_LOC, ZK.ZK_VIS, ZK.ZK_COL, ZK.ZK_ATFIXO, ZK.ZK_CIE, "
cQuery := cQuery + " ZK.ZK_INAT, ZK.ZK_PRE, ZK.ZK_OBS "
cQuery := cQuery + " FROM " 

cQuery := cQuery + RetSqlName("SZK") + " ZK (nolock)"

cQuery := cQuery + " WHERE ZK.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   ZK.ZK_FILIAL = '"+XFILIAL("SZK")+"'"

cQuery := cQuery + " AND   ZK.ZK_NUMERO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery := cQuery + " AND   ZK.ZK_PRE   BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"

cQuery := cQuery + " ORDER BY ZK.ZK_NUMERO "
		
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP",.f.,.f.)

TCSETFIELD("TMP","ZK_PRE","D")


return(.t.)
		




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail

dbselectarea("TMP")
count to _LASTREC
dbgotop()
setregua(_LASTREC)

nTipo := 15
li:=80

do while  !eof() 
   
   for _ix:=1 to mv_par05

      _cCliente := ZK_CODCLI
   
      dbselectarea("SA1")
	   dbsetorder(1)
	   dbseek(xFilial("SA1")+_cCliente)
		     
	   dbselectarea("TMP")

	   incproc()
    
   	if li>=60
   	   @ 001, 000 PSAY Chr(27)+"0"                    // 1/8 Matricial ( 1/6 = chr(27)+"2"
			@ 001, 000 PSAY Chr(15)                        // Compressao de Impressao
			
	     	li:=02
         @ li, 020 PSAY "M O V I M E N T A C A O   D E   C O N S E R V A D O R A S" + space(04) + "N. "+ZK_NUMERO + space(05) + "Data: "+dtoc(ddatabase) + " - " + "Hora: "+time()
	      li:=li+1
	   endif

	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
      li:=li+1
	   @ li, 010 PSAY "DIVIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA - FONE (54) 218.3300    FAX (54) 218.3318 "
	   li:=li+1
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
   	li:=li+1
   
   	@ li, 010 PSAY " Cliente: "+SA1->A1_NOME
   	@ li, 075 PSAY "     Codigo: "+ZK_CODCLI
   	li:=li+1
   	@ li, 010 PSAY "Endereco: "+SA1->A1_END
      @ li, 075 PSAY "   Fantasia: "+"("+ALLTRIM(SA1->A1_NREDUZ)+")"
   	li:=li+1
   	@ li, 010 PSAY "  Bairro: "+SA1->A1_BAIRRO
   	@ li, 075 PSAY "        CEP: "+SA1->A1_CEP
   	li:=li+1
   	@ li, 010 PSAY "  Cidade: "+SA1->A1_MUN
   	@ li, 075 PSAY "         UF: "+SA1->A1_EST
   	li:=li+1
   	@ li, 010 PSAY "  Fone 1: "+SA1->A1_TEL
   	@ li, 075 PSAY "     Fone 2: "+SA1->A1_TEL1
   	li:=li+1
   	@ li, 010 PSAY "    CNPJ: "+SA1->A1_CGC
   	@ li, 075 PSAY "  Inscricao: "+SA1->A1_CGC 
   	li:=li+1                                
      @ li, 010 PSAY "Vendedor: "+SA1->A1_VEND
      @ li, 075 PSAY "  Potencial: "+SA1->A1_POTENCI
      li:=li+1
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
  	   li:=li+1
	   @ li, 010 PSAY "TIPO DE CLIENTE    CANAL       POTENCIAL          LITRAGEM                  NUMERO DE CONSERVADORAS             "  
	   li:=li+1               	   
	   @ li, 010 PSAY iif(SA1->A1_EXCLUSI=="K","Exclusivo","Dividido")
	   @ li, 030 PSAY SA1->A1_CODCAN
	   @ li, 030 PSAY SA1->A1_LITRAG
	   @ li, 042 PSAY SA1->A1_POTENCI
	   li:=li+1
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   	   
	   li:=li+3        	                       
	   
	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "DADOS DA SUBSTITUICAO"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	        
      @ li, 010 PSAY "( " + iif(ZK_SUB=="S", "S", "N") + " ) " + "SUBSTITUICAO DE CONSERVADORA NO CLIENTE"
      @ li, 075 PSAY "( " + iif(ZK_REF=="S", "S", "N") +" ) " + "CONSERVADORA CONDENADA PELA REFRIGERACAO"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_TRO=="S", "S", "N") +" ) " + "TROCA DE RAZAO SOCIAL"
      @ li, 075 PSAY "NOME DO MECANICO  "+ZK_MEC 
	   li:=li+1   
      @ li, 075 PSAY "( " + iif(ZK_OUT=="S", "S", "N") +" ) " + "OUTROS"
	   li:=li+2                                                          
	   
	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "DADOS DE ENVIO CONSERVADORA"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
      @ li, 010 PSAY "( " + iif(ZK_INI=="S", "S", "N") +" ) " + "ENVIO DE CONSERVADORA (INICIO DO CLIENTE)"
      @ li, 075 PSAY "( " + iif(ZK_DIV=="S", "S", "N") +" ) " + "CONQUISTA CLIENTE COM DIVISAO"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_ABE=="S", "S", "N") +" ) " + "ABERTURA DE PONTO VIRGEM"
      @ li, 075 PSAY "( " + iif(ZK_EXC=="S", "S", "N") +" ) " + "OBTENCAO DE EXCLUSIVIDADE"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_CON=="S", "S", "N") +" ) " + "CONQUISTA CLIENTE EXCLUSIVO CONCORRENCIA"
      @ li, 075 PSAY "( " + iif(ZK_OU2=="S", "S", "N") +" ) " + "OUTROS"
	   li:=li+1                                                          	   	   	   
      @ li, 010 PSAY "( " + iif(ZK_ADI=="S", "S", "N") +" ) " + "ADICAO DE CONSERVADORA NO CLIENTE"
	   li:=li+2                                                                                     
	   
	      
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "DADOS DE RETIRADA DE CONSERVADORA"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
      @ li, 010 PSAY "( " + iif(ZK_RET=="S", "S", "N") +" ) " + "RETIRADA DE CONSERVADORA NO CLIENTE (SEM REPOSICAO)"
      @ li, 075 PSAY "( " + iif(ZK_DEN=="S", "S", "N") +" ) " + "CONSERVADORA CONDENADA PELA REFRIGERACAO"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_RED=="S", "S", "N") +" ) " + "REDUCAO NA QUANTIDADE DE CONSERVADORAS NO CLIENTE"
      @ li, 075 PSAY "( " + iif(ZK_LIT=="S", "S", "N") +" ) " + "RECOLHIDA POR NAO ATINGIR LITRAGEM"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_RTO=="S", "S", "N") +" ) " + "RETIRADA CONSERV P/CONSERTO E RETORNO AO CLIENTE"
      @ li, 075 PSAY "( " + iif(ZK_INA=="S", "S", "N") +" ) " + "RECOLHIDA POR INADIMPLENCIA"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_ENC=="S", "S", "N") +" ) " + "CLIENTE ENCERRANDO ATIVIDADES"
      @ li, 075 PSAY "( " + iif(ZK_MEL=="S", "S", "N") +" ) " + "MELHORAR EQUIPAMENTO NO CLIENTE"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_PER=="S", "S", "N") +" ) " + "PERDA DE CLIENTE PELA CONCORRENCIA"
      @ li, 075 PSAY "( " + iif(ZK_TRA=="S", "S", "N") +" ) " + "TRANSFERENCIA DO EQUIPAMENTO PARA OUTRO CLIENTE"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_PAR=="S", "S", "N") +" ) " + "CLIENTE PAROU DE TRABALHAR COM SORVETE"
      @ li, 075 PSAY "( " + iif(ZK_OU3=="S", "S", "N") +" ) " + "OUTROS"  
	   li:=li+2
      
            
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "DADOS DE ENVIO/ADICAO OU RETIRADA/SUBSTITUICAO CONSERVADORA"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_ENVIA=="S", "S", "N") +" ) "  + "ENVIAR AO CLIENTE"
      @ li, 075 PSAY "MARCA: " + ZK_MAR
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_RETIRA=="S", "S", "N") +" ) " + "RETIRAR NO CLIENTE"
      @ li, 075 PSAY "TIPO: " + ZK_TIP
	   li:=li+2   


	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "SOMENTE PARA CONSERVADORAS ENVIADAS OU ADICIONADAS"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
      @ li, 010 PSAY "( " + iif(ZK_NU=="N", "N", "U") +" ) " + "NOVA OU USADA"
      @ li, 075 PSAY "LOCALIZACAO: " + iif (ZK_LOC=="P","PORTA","OUTROS")
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_VIS=="S", "S", "N") +" ) " + "VISIVEL DA RUA"
      @ li, 075 PSAY "COLOCAR: " + iif (ZK_COL=="T","TRANCA",iif(ZK_COL=="H","HASTE","AMBAS") )
	   li:=li+2   	   
	   
	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
	   @ li, 010 PSAY "SOMENTE PARA CONSERVADORAS RETIRADAS OU SUBSTITUIDAS"
	   li:=li+1               	   
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
	   li:=li+1               	   
      @ li, 010 PSAY "ATIVO FIXO: " + iif (ZK_ATFIXO=="S", "SUBSTITUI", "RETIRA" )
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_CIE=="S", "S", "N") +" ) " + "CLIENTE CIENTE DA RETIRADA"
	   li:=li+1   
      @ li, 010 PSAY "( " + iif(ZK_INAT=="S", "S", "N") +" ) " + "INATIVAR CLIENTE/ROTEIRO"
	   li:=li+1   
      @ li, 010 PSAY "DATA PREVISTA PARA RETIRADA "+DTOC(ZK_PRE)
	   li:=li+1   
      @ li, 010 PSAY "OBSERVACOES: "+ SUBSTR( ZK_OBS , 1, 100 )
	   li:=li+1   
      @ li, 010 PSAY SUBSTR(ZK_OBS,101,100)      
	   li:=li+1   
      li:=li+1
	   @ li, 010 PSAY "----------------------------------------------------------------------------------------------------------------"   
      li:=li+1
      @ li, 001 PSAY "."

	   dbselectarea("TMP")

      li:=80
      
   next _ix   

   //setprc(0,0)

   SetPgEject(.F.)

   dbselectarea("TMP")
   dbskip()  

enddo

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return 





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function _ValidPerg()
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Codigo Mov  de     ?","Codigo OS de       ?","Codigo OS de       ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ9",""})
AADD(aRegs,{cPerg,"02","Codigo Mov ate     ?","Codigo OS ate      ?","Codigo OS ate      ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ9",""})
AADD(aRegs,{cPerg,"03","Data  de           ?","Data OS de         ?","Data OS de         ?","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data ate           ?","Data OS ate        ?","Data OS ate        ?","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Numero de vias     ?","Numero de vias     ?","Numero de vias     ?","mv_ch5","N",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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