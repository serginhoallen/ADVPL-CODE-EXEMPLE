#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_SZ9  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ordem de Servico Conservadoras                             ³±±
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

User Function ML_SZ9()

SetPrvt("CCADASTRO,AROTINA,")

aCores    := {}
cCadastro := "Ordem de Servico Conservadora"

AADD(aCores,{"Dtos(Z9_DATAFOS) == Dtos(Ctod(''))" ,"ENABLE"})    // OS Aberta
AADD(aCores,{"Dtos(Z9_DATAFOS) <> Dtos(Ctod(''))" ,"DISABLE"})   // OS Fechada

aRotina := {{ "Pesquisar"    ,"AxPesqui"                     , 0, 1} ,;
            { "Visualizar"   ,"AxVisual"                     , 0, 2} ,;
            { "Incluir"      ,"AxInclui"                     , 0, 3} ,;
            { "Alterar"      ,"AxAltera"                     , 0, 4} ,;
            { "Excluir"      ,"AxDeleta"                     , 0, 5} ,;
            { "Imprimir"     ,'U_DVIMPROS'                   , 0, 6} ,;
            { "Legenda"     , 'U_DVLEGSZ9'                   , 0, 3, 0} }

MBrowse( 06, 01, 22, 75,"SZ9",,,,,,aCores)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DvLegSz9  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DvLegSz9()

BrwLegenda("Ordem de Servico","Legenda",{{"ENABLE"   ,"OS Aberta"  },;
                                         {"DISABLE"  ,"OS Fechada" }})

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DvImprOS  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Ordem de Servico                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DvImprOS()

   
cPerg :=Padr("ML_SZ9",Len(SX1->X1_GRUPO))
ValidPerg()
pergunte(cPerg,.F.)

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro         ³
//³ mv_par01              Da OS                 ³
//³ mv_par02              Ate OS                ³
//³ mv_par03              Da Data OS            ³
//³ mv_par04              Ate Data OS           ³
//³ mv_par05              Aberta/Fechada/Todas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZ9"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir das Ordens de Servico")
cDesc2   := OemToAnsi("das conservadoras") 
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "REL_SZ9"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Ordens de Servico Conservadoras"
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

cQuery := "SELECT Z9.Z9_CODIGO, Z9.Z9_AFIXO, Z9.Z9_DESCRI, Z9.Z9_CLIENTE, Z9.Z9_LOJA, Z9.Z9_DATA, Z9.Z9_TAMPA, "
cQuery := cQuery + " Z9.Z9_VITRINE, Z9.Z9_LUMINOS, Z9.Z9_BACKLIG, Z9.Z9_RODIZIO, Z9.Z9_MTAMPA, "
cQuery := cQuery + " Z9.Z9_MSTAMPA, Z9.Z9_MITAMPA, Z9.Z9_BEQUIPA, Z9.Z9_GMUITO, Z9.Z9_GPOUCO, "
cQuery := cQuery + " Z9.Z9_ILAMPAD, Z9.Z9_CFORCA, Z9.Z9_DBLOQUE, Z9.Z9_GCABINE, Z9.Z9_FLECHA, "
cQuery := cQuery + " Z9.Z9_VAGUA, Z9.Z9_GMOTOR, Z9.Z9_FTAMPA, Z9.Z9_ADESIVA, Z9.Z9_RPREVEN, "
cQuery := cQuery + " Z9.Z9_ETAMPA, Z9.Z9_GAXETA, Z9.Z9_ABLIGHT, Z9.Z9_FBLIGHT, Z9.Z9_LBLIGHT, "
cQuery := cQuery + " Z9.Z9_DATAFOS, Z9.Z9_OBSERVA "
cQuery := cQuery + " FROM " 

cQuery := cQuery + RetSqlName("SZ9") + " Z9 (nolock)"

cQuery := cQuery + " WHERE Z9.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   Z9.Z9_FILIAL = '"+XFILIAL("SZ9")+"'"

cQuery := cQuery + " AND   Z9.Z9_CODIGO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery := cQuery + " AND   Z9.Z9_DATA   BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"

If ( mv_par05 == 1 )
   // OS Abertas
   cQuery := cQuery + " AND Z9.Z9_DATAFOS = '"+DTOS(CTOD(""))+"' "
elseif mv_par05 == 2   
   // OS Fechadas
   cQuery := cQuery + " AND Z9.Z9_DATAFOS <> '"+DTOS(CTOD(""))+"' "
EndIf

cQuery := cQuery + " ORDER BY Z9.Z9_CODIGO "
		
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP",.f.,.f.)

return(.t.)
		




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail

dbselectarea("TMP")
count to _LASTREC
dbgotop()
setregua(_LASTREC)

li:=80


do while  !eof() 
   
   for _ix:=1 to mv_par06

      _cCliente := Z9_CLIENTE
      _cLojClie := Z9_LOJA
      _cAtivoFx := Z9_AFIXO
   
      dbselectarea("SA1")
	   dbsetorder(1)
	   dbseek(xFilial("SA1")+_cCliente+_cLojClie)
		
   	dbselectarea("SZ8")
	   dbsetorder(1)
   	dbseek(xFilial("SZ8")+_cAtivoFx)

      
	   dbselectarea("TMP")

	   incproc()
    
   	if li>=60
	     	li:=00
         @ li, 020 PSAY "O R D E M   D E   S E R V I C O" + space(04) + "N. "+Z9_CODIGO + space(10) + "Data: "+dtoc(ddatabase) + space(10) + "Hora: "+time()
	      li:=li+1
	   endif

	   @ li, 010 PSAY "--------------------------------------------------------------------------------------------------------"   
      li:=li+1
	   @ li, 010 PSAY "DIVIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA - FONE (54) 218.3300    FAX (54) 218.3318 "
	   li:=li+1
   	@ li, 010 PSAY "--------------------------------------------------------------------------------------------------------"  
   	li:=li+1
   
   	@ li, 001 PSAY "   Marca: "+SZ8->Z8_FABRICA
	   @ li, 060 PSAY " Ativo Fixo: "+Z9_AFIXO 
	   li:=li+1
   	@ li, 001 PSAY "  Modelo: "+SZ8->Z8_MODELO
   	@ li, 060 PSAY "Temperatura:"
   	li:=li+1
   	@ li, 001 PSAY " Cliente: "+SA1->A1_NOME
   	@ li, 060 PSAY "     Codigo: "+Z9_CLIENTE+"-"+Z9_LOJA 
   	li:=li+1
   	@ li, 001 PSAY "Endereco: "+SA1->A1_END
      @ li, 060 PSAY "   Fantasia: "+"("+ALLTRIM(SA1->A1_NREDUZ)+")"
   	li:=li+1
   	@ li, 001 PSAY "  Bairro: "+SA1->A1_BAIRRO
   	@ li, 060 PSAY "        CEP: "+SA1->A1_CEP
   	li:=li+1
   	@ li, 001 PSAY "  Cidade: "+SA1->A1_MUN
   	@ li, 060 PSAY "         UF: "+SA1->A1_EST
   	li:=li+1
   	@ li, 001 PSAY "  Fone 1: "+SA1->A1_TEL
   	@ li, 060 PSAY "     Fone 2: "+SA1->A1_TEL1
   	li:=li+1
   	@ li, 001 PSAY "Ponto de referencia:"
   	@ li, 060 PSAY "       Tipo: "+SZ8->Z8_TIPO 
   	li:=li+1                                
      @ li, 001 PSAY "Vendedor: "+SA1->A1_VEND
      @ li, 060 PSAY "  Potencial: "+SA1->A1_POTENCI
      li:=li+1
	   @ li, 010 PSAY "--------------------------------------------------------------------------------------------------------"   
  	   li:=li+1
	   @ li, 010 PSAY "DEFEITO(S) EXPOSTO(S) PELO CLIENTE"
	   li:=li+1
      @ li, 010 PSAY "--------------------------------------------------------------------------------------------------------"   
	   li:=li+1   
     
      _lin1:=_lin2:=_lin3:=_lin4:=""
      _v01:=_v02:=_v03:=_v04:=_v05:=_v06:=_v07:=_v08:=_v09:=_v10:=_v11:=_v12:=_v13:=;
      _v14:=_v15:=_v16:=_v17:=_v18:=_v19:=_v20:=_v21:=_v22:=_v23:=_v23:=_v25:=_v26:=_v27:=""
      _salto:=0
      
      Monta() 
            
      if !empty(_lin1)
	      @ li, 001 PSAY "  ) "+_lin1
       	li:=li+1 
      else
         _salto:=_salto+1 	
   	endif
   	if !empty(_lin2)
       	@ li, 001 PSAY "  ) "+_lin2
       	li:=li+1
      else
         _salto:=_salto+1 	
      endif 	
      if !empty(_lin3)
      	@ li, 001 PSAY "  ) "+_lin3
       	li:=li+1
      else
         _salto:=_salto+1 	
      endif
      if !empty(_lin4) 	
      	@ li, 001 PSAY "  ) "+_lin4
       	li:=li+1
      else 	
         _salto:=_salto+1 	
      endif
      li:=li+_salto
      
     	li:=li+1
	   @ li, 001 PSAY Replicate("-",113)
      li:=li+1 
      @ li, 001 PSAY "CODIGO          |  DESCRICAO DAS PECAS UTILIZADAS                          | QUANT   |  VALOR R$       "
      li:=li+1
      @ li, 001 PSAY "                |                                                          |         |                 "
      li:=li+1
	   @ li, 001 PSAY "________________|__________________________________________________________|_________|_________________"
  	   li:=li+1
      @ li, 001 PSAY "                |                                                          |         |                 "
      li:=li+1
      @ li, 001 PSAY "________________|__________________________________________________________|_________|_________________"
      li:=li+1
      @ li, 001 PSAY "                |                                                          |         |                 "
      li:=li+1
      @ li, 001 PSAY "________________|__________________________________________________________|_________|_________________"
      li:=li+1
      @ li, 001 PSAY "                |                                                          |         |                 "
      li:=li+1
      @ li, 001 PSAY "________________|__________________________________________________________|_________|_________________"
      li:=li+1
      @ li, 001 PSAY "                |                                                          |         |                 "
      li:=li+1
      @ li, 001 PSAY "________________|__________________________________________________________|_________|_________________"

	   li:=li+2   
      @ li, 001 PSAY "        AUTORIZACAO DO CLIENTE                |       Pecas Utilizadas     |___________________________"      
      li:=li+1
      @ li, 001 PSAY "                                              |                            |                           "
      li:=li+1
      @ li, 001 PSAY "     ____________________________             |  Mao de Obra e Servico     |___________________________"
      li:=li+1
      @ li, 001 PSAY "                 NOME                         |                            |                           "
	   li:=li+1
  	   @ li, 001 PSAY "                                              |          Quilometragem     |___________________________"
  	   li:=li+1
	   @ li, 001 PSAY "                                              |                            |                           "
      li:=li+1
	   @ li, 001 PSAY "     ____________________________             |                 Visita     |___________________________"
    	li:=li+1
	   @ li, 001 PSAY "              ASSINATURA                      |                            |                           "
   	li:=li+1
	   @ li, 001 PSAY "                                              |                Ajustes     |___________________________"
   	li:=li+1
	   @ li, 001 PSAY "                                              |                            |                           "
   	li:=li+1
	   @ li, 001 PSAY "                                              |                 Outros     |___________________________"
   	li:=li+1
	   @ li, 001 PSAY "                                              |                            |                           "
   	li:=li+1
   	@ li, 001 PSAY "  Data:                                       |                  TOTAL     |___________________________"
   
                            
	   li:=li+2
      @ li, 001 PSAY Replicate("-",113)
	   li:=li+1
      @ li, 001 PSAY "LIGA COM:__________________________ GRAUS / DESLIGA COM ________________________ GRAUS"	   
	   li:=li+1
	    
	   @ li, 001 PSAY "Pecas a serem repostas a Assistencia:"
  	   li:=li+2
  	   @ li, 001 PSAY "_______________________________________________________________________________________________________"
      li:=li+2
      @ li, 001 PSAY "_______________________________________________________________________________________________________"

      li++
      li++
      @ li, 001 PSAY "Historico de servicos realizados no equipamento"
      li++
      @ li, 001 PSAY alltrim(SZ8->Z8_TRAB1) + iif(!empty(alltrim(SZ8->Z8_TRAB2)), "/" + alltrim(SZ8->Z8_TRAB2), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB3)), "/" + alltrim(SZ8->Z8_TRAB3), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB4)), "/" + alltrim(SZ8->Z8_TRAB4), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB5)), "/" + alltrim(SZ8->Z8_TRAB5), "") + ;    
                                              iif(!empty(alltrim(SZ8->Z8_TRAB6)), "/" + alltrim(SZ8->Z8_TRAB6), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB7)), "/" + alltrim(SZ8->Z8_TRAB7), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB8)), "/" + alltrim(SZ8->Z8_TRAB8), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB9)), "/" + alltrim(SZ8->Z8_TRAB9), "") + ;
                                              iif(!empty(alltrim(SZ8->Z8_TRAB10)),"/" + alltrim(SZ8->Z8_TRAB10), "")        
       
      li:=li+2
      @ li, 001 PSAY "Observacoes e/ou Historico de Indenizacoes:"
      li:=li+1
       
      dbselectarea("SZB")
      dbsetorder(2)
      dbseek(xFilial("SZB")+_cCliente+_cLojClie)
      do while ! eof() .and. xFilial("SZB")+_cCliente+_cLojClie == ZB_FILIAL+ZB_CLIENTE+ZB_LOJA
         if _cAtivofx <> ZB_AFIXO
            dbselectarea("SZB")
            dbskip()
            loop
         endif       
         @ li, 001 PSAY dtoc(ZB_DATA) + SPACE(03) + Transform(ZB_TOTAL, "99,999,999.99")
         li:=li+1    
         dbselectarea("SZB")
         dbskip()
      enddo

      //li:=li+2
      li:=li+1
      @ li, 001 PSAY "__________________________________________________________________________________________________________"
      li:=li+1
      @ li, 001 PSAY "Nome do tecnico:                                Assinatura:                              Data Atendimento:"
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
static Function ValidPerg
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Codigo OS de       ?","Codigo OS de       ?","Codigo OS de       ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ9",""})
AADD(aRegs,{cPerg,"02","Codigo OS ate      ?","Codigo OS ate      ?","Codigo OS ate      ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ9",""})
AADD(aRegs,{cPerg,"03","Data OS de         ?","Data OS de         ?","Data OS de         ?","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data OS ate        ?","Data OS ate        ?","Data OS ate        ?","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Status da OS       ?","Status da OS       ?","Status da OS       ?","mv_ch5","N",01,0,0,"C","","mv_par05","Aberta","","","","","Fechada","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Numero de vias     ?","Numero de vias     ?","Numero de vias     ?","mv_ch6","N",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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



static function Monta

_v01 := iif(Z9_TAMPA=="S","AS TAMPAS GRUDAM / NAO ABREM / ","")
_v02 := iif(Z9_VITRINE=="S","LAMPADA VEK VITRINE / ","")
_v03 := iif(Z9_LUMINOS=="S","LAMPADA VEK LUMINOSO / ","")
_v04 := iif(Z9_BACKLIG=="S","LAMPADA BACKLIGHT / ","")
_v05 := iif(Z9_RODIZIO=="S","RODIZIO / ","")
_v06 := iif(Z9_MTAMPA=="S","MOLDURA TAMPA / ","")
_v07 := iif(Z9_MSTAMPA=="S","PUXADOR SUP TAMPA / ","")
_v08 := iif(Z9_MITAMPA=="S","PUXADOR INF TAMPA / ","")
_v09 := iif(Z9_BEQUIPA=="S","BARULHO NO EQUIP / ","")
_v10 := iif(Z9_GMUITO=="S","GELA MUITO / ","")
_v11 := iif(Z9_GPOUCO=="S","GELA POUCO / ","")
_v12 := iif(Z9_ILAMPAD=="S","INTERRUPTOR DA LAMP / ","")
_v13 := iif(Z9_CFORCA=="S","CABO FORCA / ","")
_v14 := iif(Z9_DBLOQUE=="S","DEGELO BLOQUEADO / " ,"")
_v15 := iif(Z9_GCABINE=="S","GELO GABINETE / ","")
_v16 := iif(Z9_FLECHA=="S","FLECHA / ","")
_v17 := iif(Z9_VAGUA=="S","VAZAMENTO AGUA / ","")
_v18 := iif(Z9_GMOTOR=="S","GRADE MOTOR / ","")
_v19 := iif(Z9_FTAMPA=="S","FECHADURA TAMPAS / ","")
_v20 := iif(Z9_ADESIVA=="S","ADESIVAR / ","")
_v21 := iif(Z9_RPREVEN=="S","REVISAO PREVENTIVA / ","")
_v22 := iif(Z9_ETAMPA=="S" ,"ESTICADOR TAMPA / ","")
_v23 := iif(Z9_GAXETA=="S" ,"GAXETA / ","")
_v24 := iif(Z9_ABLIGHT=="S","ACRILICO BACKLIGHT / ","")
_v25 := iif(Z9_FBLIGHT=="S","FOTO BACKLIGHT / ","")
_v26 := iif(Z9_LBLIGHT=="S","LATERAL BACKLIGHT / ","")
_v27 := alltrim(Z9_OBSERVA)

_lin1:= _v01 + _v02 + _v03 + _v04 + _v05 + _v06 + _v07
_lin2:= _v08 + _v09 + _v10 + _v11 + _v12 + _v13 + _v14
_lin3:= _v15 + _v16 + _v17 + _v18 + _v19 + _v20 + _v21
_lin4:= _v22 + _v23 + _v24 + _v25 + _v26 + _v27


return