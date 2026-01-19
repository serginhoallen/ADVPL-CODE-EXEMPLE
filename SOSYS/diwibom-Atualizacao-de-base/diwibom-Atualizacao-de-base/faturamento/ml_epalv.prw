#include "RWMAKE.CH"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_EPALV ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jan/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exportacao de dados para palmtop vendedores                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_EPALV()

@ 100,000 TO 350,540 DIALOG oDlg TITLE "Exportacao de dados para Palm - Vendedores"
@ 010,005 TO 060,265
@ 035,035 SAY "Esta Rotina permite a troca de dados entre o SIGA e o PALMTOP."
@ 070,020 BUTTON "_Exportar Arquivos"         SIZE 80,20 ACTION PROCESSA ({||U_ML_EXPV()})
@ 070,170 BUTTON "_Importar Arquivos"         SIZE 80,20 ACTION PROCESSA ({||U_ML_IPALV()})
@ 100,100 BUTTON "_Abandonar"                 SIZE 70,20 ACTION PROCESSA ({||U_ML_ZIPA()})
ACTIVATE DIALOG oDlg Centered

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ML_EXPV  ³ Autor ³  Eleandro Casagrande  ³ Data ³  Nov/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de exportacao dos dados para o palm vendedores        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ML_EXPV                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ML_EXPV()

_d1        := ctod("")
_d2        := ctod("")
cArqTRB    := "" 
cPerg      := Padr("EXPALV",Len(SX1->X1_GRUPO))
_xFIM      := chr(13)+chr(10)
cLin       := ""      
_cVendedor := ""

_ValidPerg()

If Pergunte(cPerg,.T.)
                   
   expvendedo ()
   
   if mv_par03 == 1       // clientes
      expcliente ()
   endif

   if mv_par04 == 1       // produtos/adicionais
      expproduto ()
   endif

   if mv_par05 == 1       // conservadora
      expconserv ()
   endif

   if mv_par06 == 1       // indenizacoes pagas e a pagar
      expindepag ()      
      expinpagar ()
   endif

   if mv_par07 == 1       // titulos
      exptitulos ()      
   endif

   if mv_par08 == 1       // grupos
      expgrupos ()      
   endif

   if mv_par09 == 1       // roteiros
      exproteiro ()
   endif
   
   if mv_par10 == 1       // litragem
      explitrage ()
   endif

   if mv_par11 == 1       // cond pagamento
      expcondpag ()
   endif

   if mv_par12 == 1       // contatos
      expcontato ()
   endif
   
   if mv_par13 == 1       // mensagens
      expmensage ()
   endif
      
   if mv_par14 == 1       // estados   
      // livre nao esta sendo utilizado
   endif

   if mv_par15 == 1       // motivo nao atendimento
      expmotnao ()
   endif
            
   if mv_par16 == 1       // Considera saldo a entregar do pedido de compra
      // livre nao esta sendo utilizado
   endif

   if mv_par17 == 1       // descricao da lista de preco
      expdescric ()
   endif

   if mv_par18 == 1       // lista de preco               
      explista ()
   endif

   if mv_par19 == 1   
      expdescgru()       // descontos por cliente e grupo
      expdescsub()       // descontos por cliente e subgrupo
      expdescpro()       // descontos por cliente e produto 
   endif
              
   if mv_par22 == 1 
      expcontrat ()       // contratos de clientes
   endif    

   if mv_par23 == 1 
      expmetasv  ()       // metas do vendedor    
   endif    

   if mv_par24 == 1 
      expconcor()         // concorrentes         
   endif    

   if mv_par26 == 1 
      expdias ()          // dias nao uteis       
   endif    

   if mv_par28 == 1 
      expcliex ()          // clientes exclusivos da concorrencia
   endif    

   if mv_par29 == 1 
      expclico ()          // clientes x concorrencia               
   endif    

   if mv_par37 == 1 
      expmetxre ()         // meta de venda x produto               
   endif    

   expmotind ()            // motivos das indenizacoes
   
   If mv_par40 == 1      
      expbongru()            // bonificacoes por grupo
   ElseIf mv_par40 == 3
      expbonval()            // bonificacoes por valor
   Else
      expbonmix()            // bonificacoes mix gold
   EndIf
   
   expmercha ()            // itens de merchandising
   expmerchc ()            // itens de merchandising por cliente
   expmarcac ()            // marca as conservadoras
   expmodelc ()            // modelo das conservadoras   
   expsituac ()            // situacao das conservadoras
   expfreque ()            // frequencia de entrega
   expprazoe ()            // prazo de entrega
   expconbon ()            // contratos de bonificacao
   expcanalc ()            // canal do cliente

	If ( mv_par04 == 1 )  //Produtos/Estoques Adicionais
		// impressao
		dbselectarea("_TRB")
		dbgotop()
		if !eof()
			Rel_FPROD()
		endif
		
		dbselectarea("_TRB")
		dbclosearea()
		Ferase(cArqTRB+".DBF")
		
	Endif


   MsgInfo("E x p o r t a ç ã o    C o n c l u í d a!","Aviso")

Endif

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0
   
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG
	AADD(_aRegs,{cPerg, "01","Codigo Vendedor              ?" ,"", "","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg, "02","Vendedores                   ?" ,"", "","mv_ch2","N",01,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "03","Clientes                     ?" ,"", "","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "04","Produtos                     ?" ,"", "","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "05","Conservadora                 ?" ,"", "","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "06","Indenizacoes                 ?" ,"", "","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "07","Titulos                      ?" ,"", "","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "08","Grupos                       ?" ,"", "","mv_ch8","N",01,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "09","Roteiros                     ?" ,"", "","mv_ch9","N",01,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "10","Litragem                     ?" ,"", "","mv_cha","N",01,0,0,"C","","mv_par10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "11","Condicao pagamento           ?" ,"", "","mv_chb","N",01,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "12","Contatos                     ?" ,"", "","mv_chc","N",01,0,0,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "13","Mensagem                     ?" ,"", "","mv_chd","N",01,0,0,"C","","mv_par13","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "14","Estados                      ?" ,"", "","mv_che","N",01,0,0,"C","","mv_par14","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "15","Motivos                      ?" ,"", "","mv_chf","N",01,0,0,"C","","mv_par15","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "16","Cons. Pedido de Compra       ?" ,"", "","mv_chg","N",01,0,0,"C","","mv_par16","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "17","Descricao lista              ?" ,"", "","mv_chh","N",01,0,0,"C","","mv_par17","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "18","Lista de preco               ?" ,"", "","mv_chi","N",01,0,0,"C","","mv_par18","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "19","Descontos clientes           ?" ,"", "","mv_chj","N",01,0,0,"C","","mv_par19","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "20","Ano litragem de              ?" ,"", "","mv_chk","C",04,0,0,"G","","mv_par20","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "21","Ano litragem ate             ?" ,"", "","mv_chl","C",04,0,0,"G","","mv_par21","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "22","Contratos clientes           ?" ,"", "","mv_chm","N",01,0,0,"C","","mv_par22","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "23","Metas de venda               ?" ,"", "","mv_chn","N",01,0,0,"C","","mv_par23","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "24","Concorrentes                 ?" ,"", "","mv_cho","N",01,0,0,"C","","mv_par24","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "25","Produtos inativos            ?" ,"", "","mv_chp","N",01,0,0,"C","","mv_par25","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "26","Dias nao uteis               ?" ,"", "","mv_chq","N",01,0,0,"C","","mv_par26","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "27","Ano/Mes Dias N/Uteis         ?" ,"", "","mv_chr","C",06,0,0,"G","","mv_par27","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "28","Cli/Exclusiv Concorr         ?" ,"", "","mv_chs","N",01,0,0,"C","","mv_par28","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "29","Cliente X Concorren.         ?" ,"", "","mv_cht","N",01,0,0,"C","","mv_par29","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "30","Ano/Mes Metas de             ?" ,"", "","mv_chu","C",06,0,0,"G","","mv_par30","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "31","Ano/Mes Metas ate            ?" ,"", "","mv_chv","C",06,0,0,"G","","mv_par31","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "32","Taxa de Juros Mes            ?" ,"", "","mv_chx","N",05,2,0,"G","","mv_par32","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "33","Taxa de Multa Mes            ?" ,"", "","mv_chy","N",05,2,0,"G","","mv_par33","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "34","Semana (0,1,T)               ?" ,"", "","mv_chz","C",01,0,0,"G","","mv_par34","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "35","Setor  de                    ?" ,"", "","mv_chA","C",06,0,0,"G","","mv_par35","",   "","","","","","","","","","","","","","","","","","","","","","","","DA6",""})
	AADD(_aRegs,{cPerg, "36","Setor ate                    ?" ,"", "","mv_chB","C",06,0,0,"G","","mv_par36","",   "","","","","","","","","","","","","","","","","","","","","","","","DA6",""})
	AADD(_aRegs,{cPerg, "37","Metas Venda produto          ?" ,"", "","mv_chC","N",01,0,0,"C","","mv_par37","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "38","Ano/Mes Meta produto         ?" ,"", "","mv_chD","C",06,0,0,"C","","mv_par38","",   "","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "39","Conserv/indep/vend.          ?" ,"", "","mv_chE","N",01,0,0,"C","","mv_par39","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "40","Bonificacoes                 ?" ,"", "","mv_chF","N",01,0,0,"C","","mv_par40","Por Quantidade ?","","","","","Por Valor ?","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      DbSkip()
   enddo
   
   RestArea(_aArea)

Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identificacao dos vendedores                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expvendedo ()

dbselectarea("SA3")
procregua (lastrec ())
dbsetorder(1)
dbseek(xFilial("SA3") + mv_par01, .t. )
do while ! eof() .and. SA3->A3_FILIAL+SA3->A3_COD == xFilial("SA3")+mv_par01
   _cVendedor  := sa3 -> a3_cod

   incproc ("Exportando dados vendedor " + _cVendedor)
		
 	nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'VEND.TXT')
					
	cLin := StrZero(Val(SA3->A3_COD),3)
	cLin := cLIn + left(SA3->A3_NOME,20)
	cLin := cLIn + StrZero(mv_par32 * 100,4)
	cLin := cLIn + StrZero(mv_par33 * 100,4)
	cLin := cLIn + dtos(dDataBase)
	cLin := cLin + "N"
	cLin := cLin + "B"
	cLin := cLIn + "L"
	cLin := cLin + "S"
	cLin := cLin + strzero(SA3->A3_QTDVOL,4)
	cLin := cLin + "0000"
	cLin := cLin + StrZero(SA3->A3_VLRMIN * 100, 7)
	cLin := cLin + DTOS(SA3->A3_DTINIC)
	cLin := cLin + DTOS(SA3->A3_DTFINC)
	cLin := cLin + DTOS(SA3->A3_DTINII)
	cLin := cLin + DTOS(SA3->A3_DTFINI)
	cLin := cLin + SA3->A3_LIBINDE
	cLin := cLin + SA3->A3_CONTAG
	cLin := cLin + SA3->A3_SUGEST
				
	cLin := cLin + _xFIM

	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
  	fclose(nHdl)
            
   exit
	
enddo
				
return
           


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identificacao dos clientes                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expcliente ()
	
private _aAreaQry  := {}
private _aAreaQry2 := {}
private _lRotOk    := .F.
Private cTmpAlias  := ""
Private cTmpAlias2 := ""
private _sQuery    := ""
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CLIV.TXT')
		
DbSelectArea("SA1")
_sQuery := ""
_sQuery += " SELECT A1_COD, "
_sQuery += "        A1_LOJA, "
_sQuery += "        A1_NOME, "
_sQuery += "        A1_NREDUZ, "
_sQuery += "        A1_END, "
_sQuery += "        A1_CONTATO, "
_sQuery += "        A1_BAIRRO, "
_sQuery += "        A1_MUN, "
_sQuery += "        A1_EST, "
_sQuery += "        A1_TEL, "
_sQuery += "        A1_TEL1, "
_sQuery += "        A1_TEL2, "
_sQuery += "        A1_INSCR, "
_sQuery += "        A1_CGC, "
_sQuery += "        A1_COND, "
_sQuery += "        A1_LC, "
_sQuery += "        A1_RISCO, "
_sQuery += "        A1_TABELA, "
_sQuery += "        A1_ULTCOM, "
_sQuery += "        A1_DTCAD, "
_sQuery += "        A1_DTCANC, "
_sQuery += "        A1_POTENCI, "
_sQuery += "        A1_EMAIL, "
_sQuery += "        A1_EXCLUSI, "
_sQuery += "        A1_POSFREG, "
_sQuery += "        A1_METR, "
_sQuery += "        A1_CEP, "
_sQuery += "        A1_CODCAN, " //A1_CANAL, "
_sQuery += "        A1_INSCRM, "
_sQuery += "        A1_SOCIO1, "
_sQuery += "        A1_CPFSOC1, "
_sQuery += "        A1_SOCIO2, "
_sQuery += "        A1_CPFSOC2, "
_sQuery += "        A1_NOMBCO, "
_sQuery += "        A1_NUMAGE, "
_sQuery += "        A1_NUMCTA, "
_sQuery += "        A1_FREQUEN, "
_sQuery += "        A1_PRAZO, "
_sQuery += "        A1_LIBMIN, "
_sQuery += "        A1_OBRINVE
_sQuery += "   FROM "+RetSqlName('SA1')+" A1 "
_sQuery += "  WHERE A1.A1_FILIAL  = '"+xFilial('SA1')+"' "
_sQuery += "    AND A1.A1_VEND    = '"+_cVendedor+"' "
_sQuery += "    AND A1.A1_POSFREG <> 'N' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY A1_COD "
_sQuery := changequery(_sQuery)
TCQuery _sQuery NEW ALIAS "TEM"
TCSetField("TEM","A1_ULTCOM","D")
TCSetField("TEM","A1_DTCAD" ,"D")
TCSetField("TEM","A1_DTCANC","D")
		
Dbselectarea("TEM")
procregua (lastrec ())
_xCodAnt := "XXXXXX"
do While !Eof()
			
   incproc("Processando cliente... " + a1_cod )
			
   //EXPORTA SOMENTE OS CLIENTES DO ROTEIRO SELECIONADO
   If ALLTRIM(TEM->A1_POTENCI) == 'D' .And. !Empty(TEM->A1_ULTCOM)
   
	   _aAreaQry := GetArea()
	   cTmpAlias := GetNextAlias()
	   _sQuery := ""		
		_sQuery := " SELECT DA7.DA7_CLIENT "
		_sQuery += "   FROM "+RetSqlName('DA6')+" DA6, "
		_sQuery += "        "+RetSqlName('DA7')+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial('DA6')+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial('DA7')+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		if mv_par34 <> "T"
		   // semana 0,1,T
			_sQuery += "    AND RIGHT(RTRIM(DA6.DA6_REF),1) = '"+mv_par34+"' "
		endIf
		_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+mv_par35+"' AND '"+mv_par36+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND DA7.DA7_CLIENT = '"+TEM->A1_COD+"' "
		_sQuery += "    AND DA7.DA7_LOJA   = '"+TEM->A1_LOJA+"' "
		_sQuery := ChangeQuery(_sQuery)	
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias, .T., .F.)
		If !(cTmpAlias)->(Eof())
		   _lRotOK := .T.
		EndIf
		(cTmpAlias)->(DbCloseArea())
		RestArea(_aAreaQry)
		
		//O CLIENTE NAO ESTA NO ROTEIRO DEFINIDO
		//IGNORA E PEGA O PROXIMO
	   If !(_lRotOk)
	      DbSelectArea("TEM")
	      DbSkip()
	      Loop
	   EndIf
	   
   EndIf

	If _xCodAnt != A1_COD
		cLin := StrZero(VAL(A1_COD),8)
		cLin := cLin + Left(A1_NOME,40)
		cLin := cLin + Left(A1_NREDUZ+Replicate(Space(01),40),40)
		cLin := cLin + Left(A1_END,40)
		cLin := cLin + Left(A1_CONTATO,15)
		cLin := cLin + Left(A1_BAIRRO,20)
		cLin := cLin + Left(A1_MUN+Replicate(Space(01),20),20)
   		cLin := cLin + Left(A1_EST,2)
		cLin := cLin + Left(A1_TEL,15)
		cLin := cLin + Left(A1_INSCR,14)
		cLin := cLin + StrZero(Val(A1_CGC),14)
		cLin := cLin + StrZero(Val(A1_COND),3)
		cLin := cLin + IIf(A1_LC>99999999,"99999999",StrZero(A1_LC * 100,8))
		cLin := cLin + IIF(A1_RISCO=="A","0",iiF(A1_RISCO=="E","2","1"))
		cLin := cLin + left(A1_TABELA,3)
		cLin := cLin + Space(03)
		cLin := cLin + DTOS(A1_ULTCOM)
		cLin := cLin + left(A1_EMAIL,30)
		cLin := cLin + iif(empty(A1_DTCANC),"01","02")
		cLin := cLin + DTOS(A1_DTCAD)
		cLin := cLin + A1_POTENCI
		cLin := cLin + StrZero(ROUND(A1_METR,0) * 100, 6)
		cLin := cLin + A1_CEP
		cLin := cLin + left(A1_CODCAN + space(4),4)  //cLin + left(A1_CANAL + space(4),4)
		cLin := cLin + left(A1_TEL1,15)
		cLin := cLin + left(A1_TEL2,15)
		cLin := cLin + space(08)
		cLin := cLin + left(a1_inscrm , 18)
		cLin := cLin + left(a1_socio1 , 30)
		cLin := cLin + left(a1_cpfsoc1, 14)
		cLin := cLin + left(a1_socio2 , 30)
		cLin := cLin + left(a1_cpfsoc2, 14)
		cLin := cLin + left(a1_nombco , 30)
		cLin := cLin + left(a1_numage , 07)
		cLin := cLin + left(a1_numcta , 15)
		cLin := cLin + strzero(val(a1_frequen), 3 )
		cLin := cLin + strzero(val(a1_prazo)  , 3 )
		cLin := cLin + _bonifica (a1_cod, a1_loja)
		cLin := cLin + a1_libmin
		cLin := cLin + a1_obrinve
				
		cLin := cLin + _xFIM
				
		fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
				
	EndIf
			
	dbselectarea("TEM")
	_xCodAnt := A1_COD
	_lRotOk  := .F.
	dbskip()
			
enddo
		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identificacao das assistencias tecnicas - SubQuery          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT A1_COD, A1_NOME, A1_NREDUZ, A1_END, A1_CONTATO, A1_BAIRRO, "
cQuery := cQuery + "A1_EST, A1_TEL, A1_INSCR, A1_CGC, A1_COND, A1_LC, A1_RISCO, A1_TABELA, "
cQuery := cQuery + "A1_ULTCOM, A1_DTCAD, A1_DTCANC, A1_POTENCI, A1_EMAIL, A1_EXCLUSI, A1_POSFREG "
cQuery := cQuery + " FROM " + RetSqlName('SA1') + " A1, ("
cQuery := cQuery + " SELECT A1_MUN"
cQuery := cQuery + " FROM " + RetSqlName('SA1') + " A1"
cQuery := cQuery + " WHERE A1.A1_FILIAL   = '" + xFilial('SA1') + "'"
cQuery := cQuery + " AND   A1.A1_VEND     = '" + _cVendedor     + "'"
cQuery := cQuery + " AND   A1.A1_POSFREG <> 'N' "
cQuery := cQuery + " AND   A1.D_E_L_E_T_ = '' "
cQuery := cQuery + " GROUP BY A1_MUN) QUERY1"
cQuery := cQuery + " WHERE A1.A1_VEND = '101   ' "
cQuery := cQuery + " AND   A1.A1_POSFREG <> 'N' "
cQuery := cQuery + " AND A1.A1_MUN = QUERY1.A1_MUN"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "AST"
TCSetField("AST","A1_ULTCOM","D")
TCSetField("AST","A1_DTCAD","D")
TCSetField("AST","A1_DTCANC","D")
		
DbSelectArea("AST")
procregua (lastrec ())
	
_xCodAnt := "XXXXXX"

do While !Eof()
	
   incproc("Processando assistencia tecnica... " + a1_cod )
	
	If _xCodAnt != A1_COD
		cLin := StrZero(VAL(A1_COD),8)
		cLin := cLin + Left(A1_NOME,40)
		cLin := cLin + Left(A1_NREDUZ+Replicate(Space(01),40),40)
		cLin := cLin + Left(A1_END,40)
		cLin := cLin + Left(A1_CONTATO,15)
		cLin := cLin + Left(A1_BAIRRO,20)
		
		_A1_COD := A1_COD
		dbselectarea("SA1")
		dbsetorder(1)
		dbseek(xFilial("SA1")+_A1_COD)
		cLin := cLin + Left(SA1->A1_MUN+Replicate(Space(01),20),20)
		
		dbselectarea("AST")
		cLin := cLin + Left(A1_EST,2)
		cLin := cLin + Left(A1_TEL,15)
		cLin := cLin + Left(A1_INSCR,14)
		cLin := cLin + StrZero(Val(A1_CGC),14)
		cLin := cLin + StrZero(Val(A1_COND),3)
		cLin := cLin + IIf(A1_LC>99999999,"99999999",StrZero(A1_LC * 100,8))
		cLin := cLin + IIF(A1_RISCO=="A","0",iiF(A1_RISCO=="E","2","1"))
		cLin := cLin + left(A1_TABELA,3)
		cLin := cLin + Space(03)
		cLin := cLin + DTOS(A1_ULTCOM)
		cLin := cLin + left(A1_EMAIL,30)
		cLin := cLin + iif(empty(A1_DTCANC),"01","02")
		cLin := cLin + DTOS(A1_DTCAD)
		cLin := cLin + A1_POTENCI
		
		cLin := cLin + _xFIM
				
		fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
				
	EndIf
			
	_xCodAnt := A1_COD
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()
		
dbselectarea("AST")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Status de bonificacao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function _bonifica (_param1, _param2)

//comentada a pedido de Janine (28/12/07)

_sit    := "L"
//dbselectarea("SZZ")
//dbsetorder(2)
//dbseek(xFilial("SZZ") + _param1 + _param2 )
//do while ! eof () .and. xFilial("SZZ") + _param1 + _param2 == zz_filial + zz_cliente + zz_loja
//	if month(ddatabase) == month(zz_dtbonif) .and. year(ddatabase) == year(zz_dtbonif)
//		_sit := "B"
//	endif
//	dbselectarea("SZZ")
//	dbskip()
//enddo

//dbselectarea("TEM")

return(_sit)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Produtos e estoques adicionais                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expproduto ()
	
	Local _nSld     := 0
	Local _nSldped  := 0
	Local _nSldest  := 0
	Local _npercent := 0
	Local _nVenvend := 0
	Local _nVentota := 0
			
  	//------------------------
   // Cria arquivo temporario 
   aCampos := {}

   AADD(aCampos,{"TRB_CODPRO" ,"C",15,0})     // Codigo do produto
   AADD(aCampos,{"TRB_DESCRI" ,"C",40,0})     // Descricao do produto
   AADD(aCampos,{"TRB_QTDISP" ,"N",12,4})     // Quantidade disponivel  
   AADD(aCampos,{"TRB_DTBASE" ,"D",08,0})     // Database que foi gerado relatorio
	AADD(aCampos,{"TRB_QEST"   ,"N",12,2})     // Quantidade disponivel
	AADD(aCampos,{"TRB_QPEDC"  ,"N",12,2})     // Quantidade disponivel
	AADD(aCampos,{"TRB_QVEND"  ,"N",12,2})     // Quantidade disponivel
	AADD(aCampos,{"TRB_QNOTA"  ,"N",12,2})     // Quantidade disponivel
	

   cAlias  := "_TRB"
   cArqTRB := CriaTrab(aCampos,.T.)
   dbUseArea(.T.,,cArqTRB,cAlias,.F.)

   _d1:=_d2:=ctod("")
		
   @ 200, 300 TO 400, 620 DIALOG oDlg1 TITLE "Periodo de venda para considerar estoques"
	@ 010, 005 SAY "Data inicial"
	@ 010, 065 GET _d1  PICTURE "99/99/99"
	@ 025, 005 SAY "Data final"
	@ 025, 065 GET _d2  PICTURE "99/99/99"
		
	@ 083, 124 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Identificacao dos Produtos                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'PROD.TXT')
				
	dbselectarea("SB1")
	cQuery := "SELECT B1.B1_COD, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, "
	cQuery := cQuery + "B1.B1_GRUPO, B1.B1_QE, B1.B1_SUBGPO, B1.B1_DCONV, B5.B5_2CODBAR " //B1.B1_CODBAR,"
	cQuery := cQuery + "FROM "
	cQuery := cQuery + RetSqlName("SB1")+" B1, "
	cQuery := cQuery + RetSqlName("SB5")+" B5 " 
	cQuery := cQuery + "WHERE B1.B1_FILIAL  = '" + xfilial("SB1") + "' "
	cQuery := cQuery + "AND B1.D_E_L_E_T_ = '' "
	cQuery := cQuery + "AND B5.D_E_L_E_T_ = '' "
	cQuery := cQuery + "AND B1.B1_COD = B5.B5_COD "
	IF MV_PAR25 == 2
		// Exporta produtos inativos = "N"
		cQuery := cQuery + "AND   B1.B1_ATIVO   <> 'N' "
	ENDIF
	cQuery := cQuery + "AND   B1.B1_MSBLQL  <> '1' "
	cQuery := cQuery + "AND B1.B1_GRUPO < '0010' "
	cQuery := cQuery + "ORDER BY B1.R_E_C_N_0_ "
	cQuery := changequery(cquery)
	TCQuery cQuery NEW ALIAS "TEM"
	
	DbSelectArea("TEM")
   procregua (lastrec ())
	
	do while ! eof ()

      incproc("Processando produto... " + b1_cod )
			
		_B1_CODPRO := B1_COD
		_B1_DESPRO := B1_DESC
		
		cQuery := "SELECT D2.D2_COD AS CODPROD, SUM(D2.D2_QUANT) AS QUANT "
		cQuery := cQuery + " FROM "
		cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
		cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock),"
		cQuery := cQuery + RetSqlName("SA1") + " A1 (nolock),"
		cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock)"
		
		cQuery := cQuery + " WHERE D2.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND B1.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND A1.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND F2.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
		cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
		cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
		cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
		
		cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD"
		
		cQuery := cQuery + " AND D2.D2_CLIENTE = A1.A1_COD"
		cQuery := cQuery + " AND D2.D2_CLIENTE = F2.F2_CLIENTE"
		cQuery := cQuery + " AND D2.D2_LOJA = F2.F2_LOJA"
		cQuery := cQuery + " AND D2.D2_DOC = F2.F2_DOC"
		cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"
			
		cQuery := cQuery + " AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"'"
		cQuery := cQuery + " AND D2.D2_COD = '" + _b1_codpro + "' "
		cQuery := cQuery + " AND F2.F2_VEND1 = '" + _cVendedor + "' "
		
		cQuery := cQuery + " GROUP BY D2.D2_COD"
		cQuery := cQuery + " ORDER BY D2.D2_COD"
			
		cQuery := changequery(cquery)
		TCQuery cQuery NEW ALIAS "AA1"
			
		dbselectarea("AA1")
			
		_nVenvend := QUANT
		
		
		cQuery := "SELECT D2.D2_COD AS CODPROD, SUM(D2.D2_QUANT) AS QUANT "
		cQuery := cQuery + " FROM "
		cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
		cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock),"
		cQuery := cQuery + RetSqlName("SA1") + " A1 (nolock),"
		cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock)"
		
		cQuery := cQuery + " WHERE D2.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND B1.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND A1.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND F2.D_E_L_E_T_ = ''"
		cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
		cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
		cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
		cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
		
		cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD"
		
		cQuery := cQuery + " AND D2.D2_CLIENTE = A1.A1_COD"
		cQuery := cQuery + " AND D2.D2_CLIENTE = F2.F2_CLIENTE"
		cQuery := cQuery + " AND D2.D2_LOJA = F2.F2_LOJA"
		cQuery := cQuery + " AND D2.D2_DOC = F2.F2_DOC"
		cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"
		
		cQuery := cQuery + " AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"'"
		cQuery := cQuery + " AND D2.D2_COD = '" + _b1_codpro + "' "
		
		cQuery := cQuery + " GROUP BY D2.D2_COD"
		cQuery := cQuery + " ORDER BY D2.D2_COD"
		
		cQuery := changequery(cquery)
		TCQuery cQuery NEW ALIAS "AA2"
			
		dbselectarea("AA2")
			
		_nVentota := QUANT
		
		
		// Encontra o percentual para o estoque
		_nPercent := Round( (_nVenvend * 100 ) / _nVentota , 2 )
		
		
		if _nVenvend == 0 .or. _nVentota == 0
			// caso nao encontre vendas para o produto, determina-se 8% no momento da geracao
			_npercent := 8
		endif
		
		
		dbselectarea("TEM")
					
		_B1_COD   := B1_COD
		_B1_GRUPO := B1_GRUPO
		
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+_B1_COD+"01")
	   	
	   	If mv_par16 == 1 // considera saldo do pedido de compra
				_nSld    := sb2 -> b2_qatu + sb2->b2_salpedi
				_nSldped := sb2->b2_salpedi
				_nSldest := sb2->b2_qatu
			Else
				_nSld    := sb2 -> b2_qatu
				_nSldped := 0
				_nSldest := sb2->b2_qatu 
			Endif
			
		EndIf
		
		// Gera a quantidade disponivel conforme o percentual encontrado
		_cQtdDisp := strzero ((_nSld * _nPercent) / 100 , 12) + "00"
		
		//Troca_Segunda_Unidade

		DbSelectArea("TEM")
		cLin := Left(B1_COD,6)
		cLin := cLin + Left(B1_DESC+Space(40),40)
		cLin := cLin + Left(B1_UM+Space(02),2)
		cLin := cLin + StrZero(Val(B1_GRUPO),4)
		cLin := cLin + StrZero(Val(B1_SUBGPO),2)
		cLin := cLin + StrZero(B1_QE,3)
		cLin := cLin + _cQtdDisp
		cLin := cLin + StrZero(B1_DCONV * 100 , 14)
		cLin := cLin + IIF(B1_ATIVO=="S","A","I")
		cLin := cLin + Left(B5_2CODBAR,13) //B1_CODBAR
		cLin := cLin + _xFIM
		
		fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
		
      // cria registros no arquivo temporario
      dbselectarea("_TRB")
      reclock("_TRB", .t. )
      trb_codpro := tem -> b1_cod 
      trb_descri := tem -> b1_desc
      trb_qtdisp := val(_cQtdDisp) / 100
      trb_dtbase := dDatabase       
	   trb_qest   := _nSldest
		trb_qpedc  := _nSldped
		trb_qvend  := _nvenvend
		trb_qnota  := _nventota
      msunlock("_TRB")         
			
   	DbSelectArea("AA1")
		DbCloseArea()
			
		DbSelectArea("AA2")
		DbCloseArea()
			
		DbSelectArea("TEM")
		DbSkip()
			
	Enddo
		
	DbSelectArea("TEM")
	DbCloseArea()
		
	fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conservadoras                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expconserv ()
			
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONS.TXT')
		
cQuery := "SELECT T9.T9_CLIENTE, T9.T9_FABRICA, T9.T9_CODMOD, T9.T9_STSKIBN, T9.T9_CODIMOB, T9.T9_CODBEM, T9.T9_SERIE, T7.T7_NOME, T9.T9_NOME, A1.A1_VEND, T9.T9_HASTE "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('ST7')+" T7, "
cQuery := cQuery + RetSqlName('ST9')+" T9, "
cQuery := cQuery + RetSqlName('SA1')+" A1 "
cQuery := cQuery + "WHERE T7.T7_FABRICA = T9.T9_FABRICA "
cQuery := cQuery + "  AND T9.T9_CLIENTE = A1.A1_COD "
cQuery := cQuery + "  AND T9.T9_LOJACLI = A1.A1_LOJA "
if mv_par39 == 2
   // conservadoras independentes do vendedor Sim ou Nao
	cQuery := cQuery + "AND A1.A1_VEND      = '" + _cVendedor     + "' "
endif
cQuery := cQuery + "AND A1.A1_FILIAL   = '" + xfilial('SA1') + "' "
cQuery := cQuery + "AND T9.T9_FILIAL   = '" + xfilial('ST9') + "' "
cQuery := cQuery + "AND T7.T7_FILIAL   = '" + xfilial('ST7') + "' "
cQuery := cQuery + "AND T9.D_E_L_E_T_  = '' "
cQuery := cQuery + "AND T7.D_E_L_E_T_  = '' "
cQuery := cQuery + "AND A1.D_E_L_E_T_  = '' "
cQuery := changequery(cquery)
		
TCQuery cQuery NEW ALIAS "TEM"
		
dbselectarea("TEM")
procregua (lastrec ())
	
do While ! eof ()
		
	incproc("Processando Conservadoras cliente ..." + t9_cliente )
			
	cLin := StrZero(VAL(TEM->T9_CLIENTE),8)
	cLin := cLin + Left(TEM->T9_CODBEM,9) //,6)
	cLin := cLin + Left(TEM->T9_SERIE,8)
	cLin := cLin + LEFT(TEM->T9_FABRICA,6)
	cLin := cLin + LEFT(TEM->T9_CODMOD,6)
	cLin := cLin + LEFT(TEM->T9_STSKIBN,2)
	cLin := cLin + LEFT(TEM->T9_HASTE,1)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conservadoras assistencia tecnica                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
cQuery := "SELECT T9.T9_CLIENTE, T9.T9_FABRICA, T9.T9_CODMOD, T9.T9_STSKIBN, T9.T9_CODIMOB, T9.T9_CODBEM, T9.T9_SERIE, T7.T7_NOME, T9.T9_NOME, A1.A1_VEND "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('ST7')+" T7, "
cQuery := cQuery + RetSqlName('ST9')+" T9, "
cQuery := cQuery + RetSqlName('SA1')+" A1 "
cQuery := cQuery + "WHERE T7.T7_FABRICA = T9.T9_FABRICA "
cQuery := cQuery + "AND T9.T9_CLIENTE = A1.A1_COD "
cQuery := cQuery + "AND T9.T9_LOJACLI   = A1.A1_LOJA "
cQuery := cQuery + "AND A1.A1_VEND      = '101' "
cQuery := cQuery + "AND A1.A1_FILIAL    = '" + xfilial('SA1') + "' "
cQuery := cQuery + "AND T9.T9_FILIAL    = '" + xfilial('ST9') + "' "
cQuery := cQuery + "AND T7.T7_FILIAL    = '" + xfilial('ST7') + "' "
cQuery := cQuery + "AND T9.D_E_L_E_T_   = '' "
cQuery := cQuery + "AND T7.D_E_L_E_T_   = '' "
cQuery := cQuery + "AND A1.D_E_L_E_T_   = '' "
cQuery := changequery(cquery)
	
TCQuery cQuery NEW ALIAS "TEM"
		
DbSelectArea("TEM")
dbgotop()
procregua (lastrec ())
	
do While !Eof()
		
	incproc("Conservadoras das assitencias tecnicas..." + t9_cliente)
		
	cLin := StrZero(VAL(TEM->T9_CLIENTE),8)
	cLin := cLin + Left(TEM->T9_CODBEM,9) //,6)
	cLin := cLin + Left(TEM->T9_SERIE,8)
	cLin := cLin + LEFT(TEM->T9_FABRICA,6)
	cLin := cLin + LEFT(TEM->T9_CODMOD,6)
	cLin := cLin + LEFT(TEM->T9_STSKIBN,2)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
		
	DbSelectArea("TEM")
	DbSkip()
		
Enddo
		
DbSelectArea("TEM")
DbCloseArea()
		
fclose(nHdl)
		
return
                                               


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indenizacoes pagas                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expindepag()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'INDP.TXT')
		
cQuery := "SELECT ZD.ZD_CLIENTE, ZD.ZD_LOJA, ZD.ZD_NUMNF, ZD.ZD_EMINF, ZD.ZD_DTPGIND, "
cQuery := cQuery + "A1.A1_VEND, ZD.ZD_CODIGO, ZD.ZD_VALOR AS VALOR "
cQuery := cQuery + "FROM "+ RetSqlName('SZD')+" ZD, "
cQuery := cQuery + RetSqlName('SA1')+" A1 "
cQuery := cQuery + "WHERE ZD.ZD_CLIENTE = A1.A1_COD "
cQuery := cQuery + "AND ZD.ZD_LOJA      = A1.A1_LOJA "
cQuery := cQuery + "AND A1.A1_VEND      = '" + _cVendedor     + "' "
cQuery := cQuery + "AND ZD.ZD_FILIAL    = '" + xfilial('SZD') + "' "
cQuery := cQuery + "AND A1.A1_FILIAL    = '" + xfilial('SA1') + "' "
cQuery := cQuery + "AND ZD.D_E_L_E_T_   = '' "
cQuery := cQuery + "AND A1.D_E_L_E_T_   = '' "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
TCSetField("TEM","ZD_EMINF","D")
TCSetField("TEM","ZD_DTPGIND","D")

dbselectarea("TEM")
procregua (lastrec ())
		
do while ! eof() 
			
	incproc("Indenizacoes Pagas Selecionadas..." + zd_codigo )
			
	cLin := StrZero(Val(TEM->ZD_CLIENTE),8)
	cLin := cLin + StrZero(Val(TEM->ZD_CODIGO),6)
	cLin := cLin + Dtos(TEM->ZD_DTPGIND)
	cLin := cLin + StrZero(TEM->VALOR * 100,9)
	cLin := cLin + TEM->ZD_NUMNF
	cLin := cLin + Dtos(TEM->ZD_EMINF)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indenizacoes a pagar                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expinpagar ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'INDA.TXT')
		
cQuery := "SELECT ZB.ZB_CLIENTE, ZB.ZB_LOJA, ZB.ZB_CODIGO, ZB.ZB_DATA, "
cQuery := cQuery + "A1.A1_VEND, ZB.ZB_SALDO AS SALDO "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZB')+" ZB, "
cQuery := cQuery + RetSqlName('SA1')+" A1 "
cQuery := cQuery + "WHERE ZB.ZB_CLIENTE = A1.A1_COD "
cQuery := cQuery + "AND ZB.ZB_LOJA      = A1.A1_LOJA "
cQuery := cQuery + "AND A1.A1_VEND      = '" + _cVendedor     + "' "
cQuery := cQuery + "AND ZB.ZB_FILIAL    = '" + xfilial('SZB') + "' "
cQuery := cQuery + "AND A1.A1_FILIAL    = '" + xfilial('SA1') + "' "
cQuery := cQuery + "AND ZB.D_E_L_E_T_  = '' "
cQuery := cQuery + "AND A1.D_E_L_E_T_  = '' "
cQuery := cQuery + "AND ZB.ZB_SALDO > 0.00 "
//cQuery := cQuery + "AND ZB.ZB_STATUS = '2' "
//cQuery := cQuery + "AND ZB.ZB_SITUA IN ('6','7') "
cQuery := cQuery + "AND ZB.ZB_SITUA IN ('09') "
cQuery := cQuery + "AND ZB.ZB_TIPO <> '003' "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
TCSetField("TEM","ZB_DATA","D")

dbselectarea("TEM")
procregua (lastrec ())
		
do while ! eof() 
			
	incproc("Indenizacoes a Pagar..." + zb_codigo )
	
	cLin := StrZero(Val(TEM->ZB_CLIENTE),8)
	cLin := cLin + StrZero(Val(TEM->ZB_CODIGO),6)
	cLin := cLin + Dtos(TEM->ZB_DATA)
	cLin := cLin + StrZero(TEM->SALDO * 100,9)
	cLin := cLin + "V"
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))
			
	dbselectarea("TEM")
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulos financeiro                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function exptitulos ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'TITU.TXT')
		
_CliAnt := ""
_NumAnt := ""
_PreAnt := ""
_ParAnt := ""
cQuery  := "SELECT E1.E1_CLIENTE, E1.E1_NUM, E1.E1_TIPO, E1.E1_PREFIXO, E1.E1_PARCELA,"
cQuery  := cQuery + " E1.E1_EMISSAO, E1.E1_VENCREA, E1.E1_VALOR "
cQuery  := cQuery + "FROM "+RetSqlName('SE1')+" E1 "
cQuery  := cQuery + "WHERE E1.E1_SALDO <> 0 "
cQuery  := cQuery + "AND   E1.E1_TIPO   <> 'NCC' "
cQuery  := cQuery + "AND   E1.E1_FILIAL   = '" + xfilial('SE1') + "' "
cQuery  := cQuery + "AND   E1.D_E_L_E_T_ = '' "
cQuery  := cQuery + "AND   E1_VEND1 = '" + AllTrim(_cVendedor)   + "' "
cQuery  := cQuery + "ORDER BY E1.E1_CLIENTE, E1.E1_NUM, E1.E1_PREFIXO, E1.E1_PARCELA "
		
cQuery  := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
TCSetField("TEM","E1_EMISSAO","D")
TCSetField("TEM","E1_VENCREA","D")

dbselectarea("TEM")
procregua (lastrec ())
		
do While ! eof ()
			
	incproc("Duplicatas Selecionadas..." + e1_cliente )
		
	If _CliAnt <> TEM->E1_CLIENTE .Or. _NumAnt <> TEM->E1_NUM .Or. _PreAnt <> TEM->E1_PREFIXO .Or. _ParAnt <> TEM->E1_PARCELA
		cLin :=        StrZero(Val(TEM->E1_CLIENTE),8)
		cLin := cLin + Iif(alltrim(TEM->E1_TIPO)=="CH","1","2")
		cLin := cLin + TEM->E1_NUM+TEM->E1_PREFIXO+IIF(Empty(TEM->E1_PARCELA),"0",TEM->E1_PARCELA)
		cLin := cLin + Dtos(TEM->E1_EMISSAO)
		cLin := cLin + Dtos(TEM->E1_VENCREA)
		_cValor :=     StrZero(TEM->E1_VALOR,12,2)
		_cValor :=     Substr(_cValor,5,5)+Right(_cValor,2)
			
		cLin := cLin + _cValor
		cLin := cLin + _xFIM
			
		fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo

	EndIf

	_CliAnt := TEM->E1_CLIENTE
	_NumAnt := TEM->E1_NUM
	_PreAnt := TEM->E1_PREFIXO
	_ParAnt := TEM->E1_PARCELA

  	dbselectarea("TEM")
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao grupos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expgrupos ()

	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'GRUP.TXT')

cQuery  := "SELECT BM.BM_GRUPO, BM.BM_DESC"
cQuery  := cQuery + "FROM "+RetSqlName('SBM')+" BM "
cQuery  := cQuery + "WHERE BM.BM_GRUPO <= '0007' "
cQuery  := cQuery + "AND   BM.BM_FILIAL  = '" + xfilial('SBM') + "' "
cQuery  := cQuery + "AND   BM.D_E_L_E_T_ = '' "
cQuery  := cQuery + "ORDER BY BM.BM_GRUPO "
		
cQuery  := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
procregua (lastrec ())

do While ! eof ()
			
	incproc("Processando grupos..." + bm_grupo )

	cLin := StrZero(Val(tem->BM_GRUPO),4)+Left(tem->BM_DESC,30)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo

  	dbselectarea("TEM")
	dbskip()
			
enddo

dbselectarea("TEM")
dbclosearea()

fclose(nHdl)

return	




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao roteiros                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function exproteiro ()
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'ROTE.TXT')
cQuery := ""		
cQuery := " SELECT DA7.DA7_PERCUR, "
cQuery += "        DA7.DA7_ROTA, "
cQuery += "        DA7.DA7_SEQUEN, "
cQuery += "        DA7.DA7_CLIENT "
cQuery += "   FROM "+RetSqlName('DA6')+" DA6, "
cQuery += "        "+RetSqlName('DA7')+" DA7 "
cQuery += "  WHERE DA6_FILIAL     = '"+xfilial('DA6')+"' "
cQuery += "    AND DA7_FILIAL     = '"+xfilial('DA7')+"' "
cQuery += "    AND DA6.D_E_L_E_T_ = '' "
cQuery += "    AND DA7.D_E_L_E_T_ = '' "
cQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
if mv_par34 <> "T"
   // semana 0,1,T
	cQuery += "    AND RIGHT(RTRIM(DA6.DA6_REF),1) = '"+mv_par34+"' "
endIf
cQuery += "    AND DA6.DA6_ROTA BETWEEN '"+mv_par35+"' AND '"+mv_par36+"' "
cQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
cQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
cQuery += " ORDER BY DA7_PERCUR, "
cQuery += "          DA7_SEQUEN, "
cQuery += "          DA7_CLIENT "
cQuery += ChangeQuery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

DbSelectArea("TEM")
procregua (lastrec ())
		
do While ! eof ()
			
	incproc("Clientes P/ Rota Selecionados... "+ tem->da7_client )
	
	//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
	
	_Visita := substr(TEM->DA7_PERCUR,4,1)
			
	if _Visita $ "01234"
		_Semana := "0"
	elseif _Visita $ "56789"
		_Semana := "1"
   elseif _Visita $ "ABCDE"
		_Semana := "2"
   elseif _Visita $ "FGHIJ"
		_Semana := "3"
	endif
			
	_DiaSemana := substr(TEM->DA7_PERCUR,4,1)
			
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
			
	cLin := StrZero(Val( _Semana ),1)
	cLin := cLin + _Dia
	cLin := cLin + StrZero(Val(TEM->DA7_CLIENT),8)
	cLin := cLin + StrZero(Val(TEM->DA7_SEQUEN),3)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo    

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return	                              




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao litragem                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function explitrage ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'LITR.TXT')

aCampos := {}
AADD(aCampos, { "XCLI","C", 6,0 })
AADD(aCampos, { "XANO","C", 4,0 })
AADD(aCampos, { "XGRU","C", 4,0 })
AADD(aCampos, { "XM01","N",14,0 })
AADD(aCampos, { "XM02","N",14,0 })
AADD(aCampos, { "XM03","N",14,0 })
AADD(aCampos, { "XM04","N",14,0 })
AADD(aCampos, { "XM05","N",14,0 })
AADD(aCampos, { "XM06","N",14,0 })
AADD(aCampos, { "XM07","N",14,0 })
AADD(aCampos, { "XM08","N",14,0 })
AADD(aCampos, { "XM09","N",14,0 })
AADD(aCampos, { "XM10","N",14,0 })
AADD(aCampos, { "XM11","N",14,0 })
AADD(aCampos, { "XM12","N",14,0 })
		
cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,"XCLI+XANO+XGRU",,,"Selecionando Registros...")
dbgotop()
		
		
cQuery :=" SELECT ZY_CLI, ZY_ANO, ZY_MES, "
cQuery := cQuery + " SUM(ZY_LITROS) AS LITROS, ZY_GRUPO "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SZY')+" ZY, "
cQuery := cQuery +   RetSqlName('SA1')+" A1  "
cQuery := cQuery + " WHERE ZY.ZY_CLI    = A1.A1_COD "
cQuery := cQuery + " AND ZY.ZY_LOJA     = A1.A1_LOJA "
cQuery := cQuery + " AND ZY.ZY_ANO BETWEEN '" + mv_par20 + "' AND '" + mv_par21 + "'"
cQuery := cQuery + " AND A1.A1_VEND     = '" + Alltrim(_cVendedor)     + "' "
cQuery := cQuery + " AND A1.A1_FILIAL   = '" + xfilial('SA1') + "' "
cQuery := cQuery + " AND ZY.ZY_FILIAL   = '" + xfilial('SZY') + "' "
cQuery := cQuery + " AND ZY.D_E_L_E_T_ = '' "
cQuery := cQuery + " AND A1.D_E_L_E_T_ = '' "
cQuery := cQuery + " GROUP BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
cQuery := cQuery + " ORDER BY ZY_CLI, ZY_GRUPO, ZY_ANO, ZY_MES "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
		
DbSelectArea("TEM")
procregua (lastrec ())
		
do While !Eof()
			
	incproc("Processando Litragens..." + tem -> zy_grupo)
	
	dbselectarea("TMP")
	if !dbseek(TEM->ZY_CLI+TEM->ZY_ANO+TEM->ZY_GRUPO)
		RecLock("TMP",.t.)
		Replace XCLI WITH TEM->ZY_CLI
		Replace XANO WITH TEM->ZY_ANO
		Replace XGRU WITH TEM->ZY_GRUPO
		Replace XM01 WITH IIF(TEM->ZY_MES =="01", TEM->LITROS,0)
		Replace XM02 WITH IIF(TEM->ZY_MES =="02", TEM->LITROS,0)
		Replace XM03 WITH IIF(TEM->ZY_MES =="03", TEM->LITROS,0)
		Replace XM04 WITH IIF(TEM->ZY_MES =="04", TEM->LITROS,0)
		Replace XM05 WITH IIF(TEM->ZY_MES =="05", TEM->LITROS,0)
		Replace XM06 WITH IIF(TEM->ZY_MES =="06", TEM->LITROS,0)
		Replace XM07 WITH IIF(TEM->ZY_MES =="07", TEM->LITROS,0)
		Replace XM08 WITH IIF(TEM->ZY_MES =="08", TEM->LITROS,0)
		Replace XM09 WITH IIF(TEM->ZY_MES =="09", TEM->LITROS,0)
		Replace XM10 WITH IIF(TEM->ZY_MES =="10", TEM->LITROS,0)
   	Replace XM11 WITH IIF(TEM->ZY_MES =="11", TEM->LITROS,0)
		Replace XM12 WITH IIF(TEM->ZY_MES =="12", TEM->LITROS,0)
	Else
		RecLock("TMP",.f.)
		Replace XM01 WITH XM01 + IIF(TEM->ZY_MES =="01", TEM->LITROS,0)
		Replace XM02 WITH XM02 + IIF(TEM->ZY_MES =="02", TEM->LITROS,0)
		Replace XM03 WITH XM03 + IIF(TEM->ZY_MES =="03", TEM->LITROS,0)
		Replace XM04 WITH XM04 + IIF(TEM->ZY_MES =="04", TEM->LITROS,0)
		Replace XM05 WITH XM05 + IIF(TEM->ZY_MES =="05", TEM->LITROS,0)
		Replace XM06 WITH XM06 + IIF(TEM->ZY_MES =="06", TEM->LITROS,0)
		Replace XM07 WITH XM07 + IIF(TEM->ZY_MES =="07", TEM->LITROS,0)
		Replace XM08 WITH XM08 + IIF(TEM->ZY_MES =="08", TEM->LITROS,0)
		Replace XM09 WITH XM09 + IIF(TEM->ZY_MES =="09", TEM->LITROS,0)
		Replace XM10 WITH XM10 + IIF(TEM->ZY_MES =="10", TEM->LITROS,0)
		Replace XM11 WITH XM11 + IIF(TEM->ZY_MES =="11", TEM->LITROS,0)
		Replace XM12 WITH XM12 + IIF(TEM->ZY_MES =="12", TEM->LITROS,0)
	Endif
	
	msunlock()
			
	dbselectarea("TEM")
	dbskip()
	
enddo
		
dbselectarea("TEM")
dbclosearea()
		
dbselectarea("TMP")
dbgotop()
procregua (lastrec ())

Do While !EOF()
		
	incproc("Salvando Litragens..." + tmp->xcli )
	
	cLin := StrZero(Val(TMP->XCLI),8)
	cLin := cLin + TMP->XANO
	cLin := cLin + StrZero(Val(TMP->XGRU),4)
	cLin := cLin + StrZero(IIf(TMP->XM01 > 999999,999999,TMP->XM01 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM02 > 999999,999999,TMP->XM02 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM03 > 999999,999999,TMP->XM03 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM04 > 999999,999999,TMP->XM04 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM05 > 999999,999999,TMP->XM05 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM06 > 999999,999999,TMP->XM06 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM07 > 999999,999999,TMP->XM07 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM08 > 999999,999999,TMP->XM08 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM09 > 999999,999999,TMP->XM09 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM10 > 999999,999999,TMP->XM10 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM11 > 999999,999999,TMP->XM11 * 100),14)
	cLin := cLin + StrZero(IIf(TMP->XM12 > 999999,999999,TMP->XM12 * 100),14)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))
			
	DbSelectArea("TMP")
	DbSkip()
	
enddo

dbselectarea("TMP")

dbcloseArea()
ferase(cArq)
		
fclose(nHdl)
		
return       


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao condicao de pagamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expcondpag ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'PRAZ.TXT')
		
cQuery :=" SELECT E4_CODIGO, E4_DESCRI, E4_COND, E4_ACRSFIN "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SE4')+" E4 "
cQuery := cQuery + " WHERE E4.E4_FILIAL = '" + xfilial('SE4') + "' "
cQuery := cQuery + " AND E4.D_E_L_E_T_ = '' "
cQuery := cQuery + " ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"


dbselectarea("TEM")
dbgotop()
procregua (lastrec ())
		                     		
do while ! eof ()
			
	incproc("Condicoes de Pagamento..." + tem -> e4_codigo )
			
	cLin := StrZero(Val( tem -> E4_CODIGO),3)
	cLin := cLin + Left(tem -> E4_DESCRI+SPACE(30),30)
	cLin := cLin + StrZero(Val(tem -> E4_COND),3)
	cLin := cLin + StrZero(tem -> E4_ACRSFIN * 100,4)
	cLin := cLin + "B"+_xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()

enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
      
return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao contatos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expcontato ()
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONT.TXT')


cQuery :=" SELECT ZQ_COD, ZQ_NOME "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName('SZQ')+" ZQ "
cQuery := cQuery + " WHERE ZQ.ZQ_FILIAL = '" + xfilial('SZQ') + "' "
cQuery := cQuery + " AND ZQ.D_E_L_E_T_ = '' "
cQuery := cQuery + " ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		

do while ! eof ()
			
	incproc("Remetentes e destinatarios..." + tem -> zq_cod )
			
	cLin :=  StrZero(Val(tem -> ZQ_COD),3) + LEFT(tem -> ZQ_NOME+SPACE(20),20) + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao mensagens                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmensage ()


nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MENS.TXT')
		
cQuery := "SELECT Z0_CODIGO, Z0_DATA, Z0_HORA, Z0_MENS "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SZ0')+" Z0 "
cQuery := cQuery + "WHERE Z0.Z0_FILIAL = '" + xfilial('SZ0') + "' "
cQuery := cQuery + "AND   Z0.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   Z0.Z0_VEND = '" + _cVendedor + "' "
cQuery := cQuery + "AND   Z0.Z0_DATA >= '" +Dtos(dDataBase-7) +"' "
cQuery := cQuery + "ORDER BY Z0.Z0_VEND, Z0.Z0_DATA, Z0.Z0_HORA "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"
		
dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof() 
			
	incproc("Mensagens... " + tem -> z0_codigo )
			
	cLin := StrZero(Val(tem -> Z0_CODIGO),3)
	cLin := cLin + tem -> Z0_DATA
	cLin := cLin + Left(tem -> Z0_HORA,2)
	cLin := cLin + Substr(tem -> Z0_HORA,4,2)
	cLin := cLin + Left(tem -> Z0_MENS + Space(120),120) + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))
			
	dbselectarea("TEM")
	dbskip()
			
enddo

dbselectarea("TEM")
dbclosearea()

fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao motivo de nao atendimento                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmotnao ()
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MOTI.TXT')

cQuery := "SELECT X5_CHAVE, X5_DESCRI "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SX5')+" X5 "
cQuery := cQuery + "WHERE X5.X5_FILIAL = '" + xfilial('SX5') + "' "
cQuery := cQuery + "AND   X5.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   X5.X5_TABELA = 'A5' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
	
do while ! eof() 
	incproc("Motivos de nao Atendimento..." + tem -> x5_chave )
	cLin := StrZero(Val(tem ->X5_CHAVE),2) + Left(tem ->X5_DESCRI,40)
	cLin := cLin + iif(strzero(val(tem -> x5_chave),2)=="01","N","S")
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao descricao da lista de preco                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expdescric ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'LPRE.TXT')
		
cQuery := "SELECT DA0.DA0_CODTAB, DA0.DA0_DESCRI "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('DA0')+" DA0 "
cQuery := cQuery + "WHERE DA0.DA0_FILIAL = '" + xfilial('DA0') + "' "
cQuery := cQuery + "AND   DA0.DA0_ATIVO = '1' "
cQuery := cQuery + "AND   DA0.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY DA0.DA0_CODTAB "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	
	incproc("Descricao das listas de preco... " + tem -> da0_codtab )
			
	cLin := Left(tem -> DA0_CODTAB,3)
	cLin := cLin + Left(tem -> DA0_DESCRI+Space(30),30)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))
			
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()

fclose(nHdl)
		
return	




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao lista de precos                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function explista ()
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'PREC.TXT')
		
cQuery := "SELECT DA1.DA1_CODTAB, DA1.DA1_CODPRO, DA1.DA1_PRCVEN, B1.B1_DESC, B1.B1_UM, B1.B1_ATIVO, "
cQuery := cQuery + "B1.B1_GRUPO, B1.B1_QE "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('DA1')+" DA1,"
cQuery := cQuery + RetSqlName('DA0')+" DA0,"
cQuery := cQuery + RetSqlName('SB1')+" B1 "
cQuery := cQuery + "WHERE DA1.DA1_FILIAL = '" + xfilial('DA1') + "' "
cQuery := cQuery + "AND   DA0.DA0_FILIAL = '" + xfilial('DA0') + "' "
cQuery := cQuery + "AND    B1.B1_FILIAL  = '" + xfilial('SB1') + "' "
cQuery := cQuery + "AND   DA1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   DA0.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND    B1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   DA1.DA1_CODPRO = B1.B1_COD "
cQuery := cQuery + "AND   DA0.DA0_CODTAB = DA1.DA1_CODTAB "
cQuery := cQuery + "AND   DA0.DA0_ATIVO = '1' "
if mv_par25 == 2
	// produtos inativos = Nao (Envia somente ativos)
	cQuery := cQuery + "AND   B1.B1_ATIVO   <> 'N' "
endif
cQuery := cQuery + "AND   B1.B1_GRUPO    < 10 "
cQuery := cQuery + "ORDER BY DA1.DA1_CODTAB, DA1.DA1_CODPRO "
cQuery := changequery(cquery)
      
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
			
	incproc("Listas de preco... " + tem -> da1_codtab )
	
	cLin := Left(DA1_CODTAB,3)
	cLin := cLin + Left(DA1_CODPRO,6)
	cLin := cLin + STRZERO(DA1_PRCVEN * 100 , 7)
	cLin := cLin + STRZERO(0 * 100 , 7)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))
			
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()

fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao descontos por cliente e grupo de produtos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expdescgru ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'DESCG.TXT')
		
cQuery := "SELECT SZ3.Z3_CLIENTE, SZ3.Z3_GRUPO, SZ3.Z3_PARTDT, SZ3.Z3_INICIO, "
cQuery := cQuery + "SZ3.Z3_FIM "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZ3')+" SZ3 "
cQuery := cQuery + "WHERE SZ3.Z3_FILIAL = '" + xfilial('SZ3') + "' "
cQuery := cQuery + "AND   SZ3.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   SZ3.Z3_GRUPO <> '' "
cQuery := cQuery + "ORDER BY SZ3.Z3_CLIENTE "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"                

TCSetField("TEM","Z3_INICIO","D")
TCSetField("TEM","Z3_FIM","D")

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()

	incproc("Descontos cliente e grupo de produtos... " + tem -> z3_cliente )
	
	cLin := Left(Z3_CLIENTE,8)
	cLin := cLin + Left(Z3_GRUPO, 4)
	cLin := cLin + STRZERO(Z3_PARTDT , 4)
	cLin := cLin + DTOS(Z3_INICIO)
	cLin := cLin + DTOS(Z3_FIM)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo
		
dbselectarea("TEM")
dbclosearea()      

fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao descontos por cliente e sub-grupo                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expdescsub ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'DESCSG.TXT')
		
cQuery := "SELECT SZ3.Z3_CLIENTE, SZ3.Z3_GRUPO, SZ3.Z3_PARTDT, SZ3.Z3_INICIO,
cQuery := cQuery + "SZ3.Z3_FIM, SZ3.Z3_SUBGPO "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZ3')+" SZ3 "
cQuery := cQuery + "WHERE SZ3.Z3_FILIAL = '" + xfilial('SZ3') + "' "
cQuery := cQuery + "AND   SZ3.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   SZ3.Z3_SUBGPO <> '' "
cQuery := cQuery + "ORDER BY SZ3.Z3_CLIENTE "
cQuery := changequery(cquery)

TCQuery cQuery NEW ALIAS "TEM"

TCSetField("TEM","Z3_INICIO","D")
TCSetField("TEM","Z3_FIM","D")

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
			
	incproc("Desc p/cliente X sub-grupo... " +tem -> z3_cliente )
			
	cLin := Left(Z3_CLIENTE,8)
	cLin := cLin + Left(Z3_GRUPO, 4)
	cLin := cLin + Left(Z3_SUBGPO, 2)
	cLin := cLin + STRZERO(Z3_PARTDT , 4)
	cLin := cLin + DTOS(Z3_INICIO)
	cLin := cLin + DTOS(Z3_FIM)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo

dbselectarea("TEM")
dbclosearea()

fclose(nHdl)
		
return
        


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao descontos por cliente e produto                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expdescpro ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'DESCP.TXT')
		
cQuery := "SELECT SZ3.Z3_CLIENTE, SZ3.Z3_GRUPO, SZ3.Z3_PARTDT, SZ3.Z3_INICIO, "
cQuery := cQuery + "SZ3.Z3_FIM, SZ3.Z3_SUBGPO, SZ3.Z3_PRODUTO "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZ3')+" SZ3 "
cQuery := cQuery + "WHERE SZ3.Z3_FILIAL = '" + xfilial('SZ3') + "' "
cQuery := cQuery + "AND   SZ3.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   SZ3.Z3_PRODUTO <> '' "
cQuery := cQuery + "ORDER BY SZ3.Z3_CLIENTE "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"               

TCSetField("TEM","Z3_INICIO","D")
TCSetField("TEM","Z3_FIM","D")
	
dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		

do while ! eof ()
			
	incproc("Desconto cliente X produto... " + tem -> z3_cliente )
			
	cLin := Left(Z3_CLIENTE,8)
	cLin := cLin + Left(Z3_PRODUTO, 6)
	cLin := cLin + STRZERO(Z3_PARTDT , 4)
	cLin := cLin + DTOS(Z3_INICIO)
	cLin := cLin + DTOS(Z3_FIM)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
			
enddo

dbselectarea("TEM")
dbclosearea()

fclose(nHdl)
		
return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao contratos de clientes                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expcontrat ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONTC.TXT')

cQuery := "SELECT ZR_CLIENTE, ZR_CODIGO, ZR_DTINI, ZR_DTFIN, ZR_TOTAL, ZR_SALDO, ZR_META, "
cQuery := cQuery + "ZR_EXCLUS, ZR_COMPR, ZR_ADESAO, ZR_OUTROS "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZR') + " ZR ,"
cQuery := cQuery + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE ZR.ZR_FILIAL   = '" + xFilial('SZR') + "' "
cQuery := cQuery + "AND   A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
cQuery := cQuery + "AND   ZR.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   A1.A1_COD      = ZR.ZR_CLIENTE "
cQuery := cQuery + "AND   A1.A1_VEND     = '" + _cVendedor + "' "
cQuery := cQuery + "ORDER BY ZR_CLIENTE"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

TCSetField("TEM","ZR_DTINI","D")
TCSetField("TEM","ZR_DTFIN","D")

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
			
do while ! eof ()
		
	incproc("Contratos por cliente..." + tem -> zr_cliente )

	cLin := StrZero(VAL(ZR_CLIENTE),8)
   cLin := cLin +	ZR_CODIGO
   //cLin := cLin +	SPACE(30)
   //cLin := cLin +	SPACE(10)
	cLin := cLin + DTOS(ZR_DTINI)
	cLin := cLin + DTOS(ZR_DTFIN)
	cLin := cLin + STRZERO(ZR_TOTAL * 100 ,  9)
	cLin := cLin + STRZERO(ZR_SALDO * 100 ,  9)
   cLin := cLin +  STRZERO(ZR_META  * 100 , 14)
   cLin := cLin +  ZR_EXCLUS
   cLin := cLin +  ZR_COMPR
   cLin := cLin +  ZR_ADESAO

	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("TEM")
	dbskip()
	
enddo
	
dbselectarea("TEM")
dbclosearea()

fclose(nHdl)

//---------------------------------------------      		
// Bonificacoes pagas por contratos com cliente

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'BOCON.TXT')

cQuery := "SELECT ZS_CLIENTE, ZS_CODIGO, ZS_VALOR, ZS_NUMNF, ZS_LITROS, ZS_DTPGTO "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZS') + " ZS ,"
cQuery := cQuery + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE ZS.ZS_FILIAL   = '" + xFilial('SZS') + "' "
cQuery := cQuery + "AND   A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
cQuery := cQuery + "AND   ZS.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   A1.A1_COD      = ZS.ZS_CLIENTE "
cQuery := cQuery + "AND   A1.A1_VEND     = '" + _cVendedor + "' "
cQuery := cQuery + "ORDER BY ZS_CLIENTE"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "BOC"
TCSetField("BOC","ZS_DTPGTO","D")

dbselectarea("BOC")
dbgotop()
procregua (lastrec ())		                     		
			
do while ! eof ()
		
	incproc("Contratos pagos por cliente..." + boc -> zs_cliente )

	cLin := StrZero(VAL(ZS_CLIENTE),8)
   cLin := cLin +	ZS_CODIGO
   //cLin := cLin +	SPACE(30)
	//cLin := cLin + Dtos(ZS_DTPGTO)
	cLin := cLin + STRZERO(ZS_VALOR  * 100 ,  9)
   cLin := cLin + STRZERO(ZS_LITROS * 100 , 14)
   cLin := cLin + Dtos(ZS_DTPGTO)
   cLin := cLin + ZS_NUMNF
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
	dbselectarea("BOC")
	dbskip()
	
enddo
	
dbselectarea("BOC")
dbclosearea()                 

fclose(nHdl)

return

//Exportacao metas do vendedor
Static function expmetasv ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'META.TXT')

MsgRun("Aguarde... Ajustando Metas",,{||aju_meta(_cVendedor, mv_par30, mv_par31)})

cQuery := ""
cQuery += " SELECT ZN_MESANO, "
cQuery += "        ZN_VENDE, "
cQuery += "        ZN_GRUPO, "
cQuery += "        ZN_TOTAL, "
cQuery += "        ZN_ATING "
cQuery += " FROM " + RetSqlName('SZN') + " ZN"		
cQuery += " WHERE  ZN.D_E_L_E_T_ = '' "
cQuery += " AND   ZN.ZN_VENDE = '" + _cVendedor + "' "
cQuery += " AND   RIGHT(ZN.ZN_MESANO,4) + LEFT(ZN.ZN_MESANO,2) BETWEEN '" + mv_par30 + "' AND '" + mv_par31 + "' "
cQuery += " ORDER BY 1 "
cQuery := changequery(cQuery)
//MEMOWRITE("c:\query.txt",cQuery)
TCQuery cQuery NEW ALIAS "MET"

dbselectarea("MET")
dbgotop()
procregua (lastrec())

dbselectarea("MET")
DbGoTop()
do while !eof()

	incproc("Metas atingidas... " + zn_grupo )
	
	cLin := RIGHT(ZN_MESANO,4) + LEFT(ZN_MESANO,2)
	cLin := cLin + ZN_GRUPO
	cLin := cLin + STRZERO(ZN_TOTAL*1000, 13)
	cLin := cLin + STRZERO(ZN_ATING*1000, 13)
	cLin := cLin + _xFIM
		
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
				
	dbselectarea("MET")
	dbskip()
			
enddo
		
dbselectarea("MET")
dbclosearea()

fclose(nHdl)
		
return	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao concorrentes                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expconcor ()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONCO.TXT')
				
cQuery := "SELECT AC3.AC3_CODCON, AC3.AC3_NOME "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('AC3')+" AC3 "
cQuery := cQuery + "WHERE AC3.AC3_FILIAL = '" + xfilial('AC3') + "' "
cQuery := cQuery + "AND   AC3.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"               
		
dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
				
do while ! eof() 
			
	incproc("Concorrentes..." + tem -> ac3_codcon )
			
	cLin := StrZero(Val(tem ->AC3_CODCON),8)
	cLin := cLin + Left(tem ->AC3_NOME+SPACE(20),20)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)
		
return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao Dias nao uteis                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expdias ()  

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'DIAN.TXT')
		
cQuery := "SELECT ZG_DATA "
cQuery := cQuery + "FROM " + RetSqlName('SZG') + " ZG "
cQuery := cQuery + "WHERE ZG.ZG_FILIAL = '" + xFilial('SZG') + "' "
cQuery := cQuery + "AND   ZG.D_E_L_E_T_ <> '*' "
If !empty(mv_par27)
	cQuery := cQuery + "AND   LEFT(ZG.ZG_DATA," + str(len(alltrim(mv_par27)),1) + ") = '" + alltrim(mv_par27) + "' "
EndIf
cQuery := cQuery + "ORDER BY ZG_DATA "
cQuery := changequery(cquery)         

TCQuery cQuery NEW ALIAS "DIAN"

dbselectarea("DIAN")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Salvando dias uteis... " + zg_data )
	
	cLin := ZG_DATA
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
		
	dbselectarea("DIAN")
   dbskip()
			
enddo
		
dbselectarea("DIAN")
dbclosearea()

fclose(nHdl)

return

                                      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao clientes exclusivos da concorrencia              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expcliex ()  

		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CLCON.TXT')
		
cQuery := "SELECT ZH_CODIGO, "
cQuery += "       ZH_NOME, "
cQuery += "       ZH_NREDUZ, "
cQuery += "       ZH_END, "
cQuery += "       ZH_CONTATO, "
cQuery += "       ZH_BAIRRO, "
cQuery += "       ZH_MUN, "
cQuery += "       ZH_VEND, "
cQuery += "       ZH_UF, "
cQuery += "       ZH_TEL, "
cQuery += "       ZH_TEL1, "
cQuery += "       ZH_TEL2, "
cQuery += "       ZH_CGC, "
cQuery += "       ZH_COND, "
cQuery += "       ZH_LC, "
cQuery += "       ZH_TABELA, "
cQuery += "       ZH_EMAIL, "
cQuery += "       ZH_DTCAD, "
cQuery += "       ZH_CEP, "
cQuery += "       ZH_POTENCI, "
cQuery += "       ZH_CANAL, "
cQuery += "       ZH_ANIVER, "
cQuery += "       ZH_INSCR, "
cQuery += "       ZH_SOCIO1, "
cQuery += "       ZH_CPFSOC1, "
cQuery += "       ZH_SOCIO2, "
cQuery += "       ZH_CPFSOC2, "
cQuery += "       ZH_NOMBCO, "
cQuery += "       ZH_NUMAGE, "
cQuery += "       ZH_NUMCTA, "
cQuery += "       ZH_FREQUEN, "
cQuery += "       ZH_PRAZO "
cQuery += " FROM " + RetSqlName('SZH') + " ZH "
cQuery += " WHERE ZH.ZH_FILIAL = '" + xFilial('SZH') + "' "
cQuery += " AND   ZH.D_E_L_E_T_ = '' "
cQuery += " AND   ZH.ZH_VEND = '" + _cVendedor + "' "
cQuery += " ORDER BY ZH_NOME "
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "CLCONT"

TCSetField("CLCONT","ZH_DTCAD","D")
TCSetField("CLCONT","ZH_ANIVER","D")
		
DbSelectArea("CLCONT")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Clientes exclusivos da concorrencia... " + zh_codigo )
		
	cLin := StrZero(VAL(ZH_CODIGO),8)
	cLin := cLin + Left(ZH_NOME,40)
	cLin := cLin + left(ZH_NREDUZ,40)
	cLin := cLin + left(ZH_END,40)
	cLin := cLin + left(ZH_CONTATO,15)
	cLin := cLin + left(ZH_BAIRRO,20)
	cLin := cLin + left(ZH_MUN,20)
	cLin := cLin + ZH_UF
	cLin := cLin + left(ZH_TEL,20)
	cLin := cLin + ZH_INSCR
	cLin := cLin + ZH_CGC
	cLin := cLin + left(ZH_COND,3)
	cLin := cLin + IIf(ZH_LC>99999999,"99999999",StrZero(ZH_LC * 100,8))
	cLin := cLin + "0"
	cLin := cLin + ZH_TABELA
	cLin := cLin + SPACE(03)
	cLin := cLin + "00000000"
	cLin := cLin + left(ZH_EMAIL,30)
	cLin := cLin + "01"
	cLin := cLin + DTOS(ZH_ANIVER)
	cLin := cLin + ZH_POTENCI
	cLin := cLin + StrZero(ROUND(0,0) * 100, 6)
	cLin := cLin + ZH_CEP
	cLin := cLin + left(ZH_CANAL + space(4),4)
	cLin := cLin + left(ZH_TEL1,15)
	cLin := cLin + left(ZH_TEL2,15)
	cLin := cLin + Space(08)
	cLin := cLin + left(zh_inscr, 18)
	cLin := cLin + left(zh_socio1 , 30)
	cLin := cLin + left(zh_cpfsoc1, 14)
	cLin := cLin + left(zh_socio2 , 30)
	cLin := cLin + left(zh_cpfsoc2, 14)
	cLin := cLin + left(zh_nombco , 30)
	cLin := cLin + left(zh_numage , 07)
	cLin := cLin + left(zh_numcta , 15)
	cLin := cLin + strzero(val(zh_frequen), 3 )
	cLin := cLin + strzero(val(zh_prazo)  , 3 )			
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("CLCONT")
	dbskip()
			
enddo
		
dbselectarea("CLCONT")
dbclosearea()

fclose(nHdl)
		
return	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao clientes x concorrencia                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expclico ()  
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONCL.TXT')
		
cQuery := "SELECT A1_COD, A1_CODCONC "
cQuery := cQuery + "FROM " + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
cQuery := cQuery + "AND   A1.A1_VEND     = '" + _cVendedor     + "' "
cQuery := cQuery + "AND   A1.A1_POSFREG <> 'N' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   A1.A1_CODCONC <> SPACE(06)"
cQuery := cQuery + "ORDER BY A1_COD"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "CONCL"
		
DbSelectArea("CONCL")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Salvando Concorrente X cliente... " + concl -> a1_cod)
			
	cLin := StrZero(VAL(A1_COD),8)
	cLin := cLin + StrZero(VAL(A1_CODCONC),8)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("CONCL")
	dbskip()
		
enddo
		
dbselectarea("CONCL")
dbclosearea()

fclose(nHdl)

return




	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao motivo da indenizacao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmotind ()  
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MOTIN.TXT')
		
cQuery := "SELECT Z4_COD, Z4_DESCRI, Z4_OBRATIV "
cQuery := cQuery + "FROM " + RetSqlName('SZ4') + " Z4 "
cQuery := cQuery + "WHERE Z4.Z4_FILIAL   = '" + xFilial('SZ4') + "' "
cQuery := cQuery + "AND   Z4.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY Z4_COD"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "MOTIN"
		
DbSelectArea("MOTIN")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof()
	Incproc("Salvando Motivos de indenizacao... " + z4_cod )
	
	cLin := StrZero(VAL(Z4_COD),3)
	cLin := cLin + Left(Z4_DESCRI,40)           
	cLin := cLin + Z4_OBRATIV
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("MOTIN")
	dbskip()
			
enddo
		
dbselectarea("MOTIN")
dbclosearea()

fclose(nHdl)

return
		
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao bonificacao por grupo e quantidade               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expbongru()

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'BOGRP.TXT')
nHdl2  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'VOGRP.TXT')
		
cQuery := "SELECT ZI_GRUPO, "
cQuery := cQuery + "ZI_QTVEN, "
cQuery := cQuery + "ZI_QTBON, "
cQuery := cQuery + "ZI_CODPRO, "
cQuery := cQuery + "ZI_SUBGRP "
cQuery := cQuery + "FROM " + RetSqlName('SZI') + " ZI "
cQuery := cQuery + "WHERE ZI.ZI_FILIAL   = '" + xFilial('SZI') + "' "
cQuery := cQuery + "AND   ZI.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY ZI_GRUPO"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "BOGRP"
		
dbselectarea("BOGRP")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Bonificacao por grupo QTDE... " + zi_grupo )
			
	cLin := StrZero(VAL(ZI_GRUPO),4)
	cLin := cLin + StrZero(ZI_QTVEN * 100 , 14)
	cLin := cLin + StrZero(ZI_QTBON * 100 , 14)
	cLin := cLin + LEFT(ZI_CODPRO, 06)
	cLin := cLin + StrZero(Val(ALLTRIM(ZI_SUBGRP)),2)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("BOGRP")
	dbskip()
			
enddo
		
dbselectarea("BOGRP")
dbclosearea()

fclose(nHdl)
fclose(nHdl2)
				
return	
	


//Exportacao bonificacao por grupo e valor
static function expbonval ()  

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'VOGRP.TXT')
nHdl2 := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'BOGRP.TXT')
		
cQuery := "SELECT ZP_GRUPO, ZP_VALOR, ZP_QTDBONI, ZP_CODPRO, ZP_SUBGRP "
cQuery := cQuery + "FROM " + RetSqlName('SZP') + " ZP "
cQuery := cQuery + "WHERE ZP.ZP_FILIAL   = '" + xFilial('SZP') + "' "
cQuery := cQuery + "AND   ZP.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY ZP_GRUPO"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "VOGRP"
		
dbselectarea("VOGRP")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Salvando Bonificacao por grupo VALOR... " + zp_grupo )

	cLin := StrZero(VAL(ZP_GRUPO),4)
	cLin := cLin + StrZero(ZP_VALOR*100,07)
	cLin := cLin + StrZero(ZP_QTDBONI*100,14)
	cLin := cLin + LEFT(ZP_CODPRO,06)
	cLin := cLin + StrZero(VAL(ALLTRIM(ZP_SUBGRP)),2)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("VOGRP")
	dbskip()
			
enddo
		
dbselectarea("VOGRP")
dbclosearea()

fclose(nHdl)
fclose(nHdl2)
		
return	
	
	     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao itens merchandising                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmercha ()  
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MERC.TXT')
cQuery := "SELECT B1.B1_COD, B1.B1_DESC "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SB1')+" B1 "
cQuery := cQuery + "WHERE B1.B1_FILIAL  = '" + xfilial('SB1') + "' "
cQuery := cQuery + "  AND B1.D_E_L_E_T_ = '' "
cQuery := cQuery + "  AND B1.B1_TIPO = 'ME' "
cQuery := cQuery + "ORDER BY B1.B1_COD "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "MER"

DbSelectArea("MER")
dbgotop()
procregua (lastrec ())		                     		
		                                                                        
do while ! eof ()
	incproc("Salvando itens de merchandising... " + b1_cod )
			
	cLin := LEFT(B1_COD,15)
	cLin := cLin + Left(B1_DESC,40)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectArea("MER")
	dbskip()
			
enddo
		
dbselectarea("MER")
DbCloseArea()      

fclose(nHdl)
		
return
	
	
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao itens merchandising por cliente                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmerchc ()  
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MCLI.TXT')
		
cQuery := "SELECT ZO_CLIENTE, ZO_PRODUTO, ZO_QUANT, ZO_DATA "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZO')+" ZO,"
cQuery := cQuery + RetSqlName('SA1')+" A1 "
cQuery := cQuery + "WHERE ZO.ZO_FILIAL   = '" + xFilial('SZO') + "' "
cQuery := cQuery + "AND   A1.A1_FILIAL   = '" + xfilial('SA1') + "' "
cQuery := cQuery + "AND   A1.A1_COD      = ZO_CLIENTE "
cQuery := cQuery + "AND   A1.A1_VEND     = '" + _cVendedor     + "' "
cQuery := cQuery + "AND   A1.A1_POSFREG <> 'N' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   ZO.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY ZO_CLIENTE"				
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "MCLI"
TCSetField("MCLI","ZO_DATA","D")
		
DbSelectArea("MCLI")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Salvando itens merchandising X cliente... " + ZO_CLIENTE )
		
	cLin := StrZero(VAL(ZO_CLIENTE),8)
	cLin := cLin + Strzero(ZO_QUANT,4)
	cLin := cLin + LEFT(ZO_PRODUTO, 15)
	cLin := cLin + DTOS(ZO_DATA)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("MCLI")
	dbskip()
			
enddo
		
dbselectarea("MCLI")
dbclosearea()
		
fclose(nHdl)
		
return
	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao marcas das conservadoras                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmarcac ()  
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MARCA.TXT')
		
cQuery := "SELECT T7_FABRICA, T7_NOME "
cQuery := cQuery + "FROM " + RetSqlName('ST7') + " T7 "
cQuery := cQuery + "WHERE T7.T7_FILIAL   = '" + xFilial('ST7') + "' "
cQuery := cQuery + "AND   T7.T7_FABRICA >= '000100' "
cQuery := cQuery + "AND   T7.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY T7_FABRICA"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "MARCA"
		
DbSelectArea("MARCA")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()

	Incproc("Salvando marcas das conservadoras... " +left(t7_nome,10) )
			
	cLin := LEFT(T7_FABRICA,6)
	cLin := cLin + Left(T7_NOME,40)
	cLin := cLin + _xFIM
			
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("MARCA")
	dbskip()
			
enddo
		
DbSelectArea("MARCA")
DbCloseArea()
		
fclose(nHdl)
		
return
	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao modelo da conservadoras                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmodelc ()  

nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'MODC.TXT')

cQuery := "SELECT X5_CHAVE, X5_DESCRI "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SX5')+" X5 "
cQuery := cQuery + "WHERE X5.X5_FILIAL = '" + xfilial('SX5') + "' "
cQuery := cQuery + "AND   X5.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   X5.X5_TABELA = 'ZC' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		
	
do while ! eof() 

	incproc("Modelo das conservadoras..." + tem -> x5_chave )

	cLin := LEFT(tem -> X5_CHAVE,6) + Left( tem -> X5_DESCRI,40)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)

			
return
	

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao situacao das conservadoras                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expsituac ()  
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'SITCO.TXT')
	
cQuery := "SELECT X5_CHAVE, X5_DESCRI "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SX5')+" X5 "
cQuery := cQuery + "WHERE X5.X5_FILIAL = '" + xfilial('SX5') + "' "
cQuery := cQuery + "AND   X5.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   X5.X5_TABELA = 'Z3' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		

do while ! eof() 

	incproc("Situacao das conservadoras..." + tem -> x5_chave )

	cLin := LEFT(SX5->X5_CHAVE,2)+Left(SX5->X5_DESCRI,40)
	cLin := cLin + _xFIM

	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()
		
fclose(nHdl)

return	




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao metas de venda x realizado                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static function expmetxre ()  	
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'METAP.TXT')
 
	
cQuery := "SELECT ZM_VEND, ZM_ANOMES, ZM_COD, ZM_ESTCXS, ZM_ATICXS "
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSqlName('SZM')+" ZM,"
cQuery := cQuery + RetSqlName('SB1')+" B1 "
cQuery := cQuery + "WHERE ZM.ZM_FILIAL  = '" + xFilial('SZM') + "' "
cQuery := cQuery + "AND   B1.B1_FILIAL  = '" + xFilial('SB1') + "' "
cQuery := cQuery + "AND   ZM.ZM_VEND    = '" + _cVendedor + "' "
cQuery := cQuery + "AND   B1.B1_COD     = ZM.ZM_COD "
cQuery := cQuery + "AND   ZM.ZM_ANOMES  = '" + mv_par38 + "' "
cQuery := cQuery + "AND   ZM.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   B1.D_E_L_E_T_ = '' "
cQuery := cQuery + "ORDER BY 1"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "METAP"				
				
DbSelectArea("METAP")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()

	incproc("Meta de Vendas X Realizado..." + zm_anomes )
	
	cLin := ZM_ANOMES
	cLin := cLin + LEFT(ZM_COD, 6)
	cLin := cLin + STRZERO(ZM_ESTCXS, 13)
	cLin := cLin + STRZERO(ZM_ATICXS, 13)
	cLin := cLin + _xFIM
		
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("METAP")
	dbskip()
			
enddo
		
dbselectarea("METAP")
dbclosearea()
		
fclose(nHdl)
		
return
	
	   
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao frequencia de visita                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expfreque ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'FREVI.TXT')
	
cLin := "001"+"SEMANAL"
cLin := cLin + _xFIM
	
cLin := "002"+"BISEMANAL"
cLin := cLin + _xFIM
	
cLin := "003"+"QUINZENAL 0"
cLin := cLin + _xFIM
	
cLin := "004"+"QUINZENAL 1"
cLin := cLin + _xFIM
	
Fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
	
fclose(nHdl)

return
	

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao prazo de entrega                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expprazoe ()
	
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'PRZEN.TXT')
	
cQuery := "SELECT X5_CHAVE, X5_DESCRI "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName('SX5')+" X5 "
cQuery := cQuery + "WHERE X5.X5_FILIAL = '" + xfilial('SX5') + "' "
cQuery := cQuery + "AND   X5.D_E_L_E_T_ = '' "
cQuery := cQuery + "AND   X5.X5_TABELA = 'Z9' "
cQuery := cQuery + "ORDER BY 1 "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TEM"

dbselectarea("TEM")
dbgotop()
procregua (lastrec ())		                     		

do while ! eof() 

	incproc("Prazos de entrega..." + tem -> x5_chave )

   cLin := StrZero(Val(SX5->X5_CHAVE),3)+Left(SX5->X5_DESCRI,40)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("TEM")
	dbskip()
	
enddo

dbselectarea("TEM")
dbclosearea()

fclose(nHdl)

return
	
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao contrato de bonificacao do cliente               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expconbon ()                                                
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CONBF.TXT')
		
cQuery := "SELECT ZR_CLIENTE, ZR_LOJA, ZR_TOTAL AS TOTAL, ZR_SALDO AS SALDO, SUM(ZS_VALOR) AS VLRPAGO "
cQuery := cQuery + "FROM " + RetSqlName('SZR') + " ZR, "
cQuery := cQuery +           RetSqlName('SZS') + " ZS, "
cQuery := cQuery +           RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE ZR.ZR_FILIAL   = '" + xFilial('SZR') + "' "
cQuery := cQuery + "  AND ZS.ZS_FILIAL   = '" + xFilial('SZS') + "' "
cQuery := cQuery + "  AND A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
cQuery := cQuery + "  AND ZR.D_E_L_E_T_ = '' "
cQuery := cQuery + "  AND ZS.D_E_L_E_T_ = '' "
cQuery := cQuery + "  AND A1.D_E_L_E_T_ = '' "
cQuery := cQuery + "  AND ZR.ZR_CLIENTE  = ZS.ZS_CLIENTE "
cQuery := cQuery + "  AND ZR.ZR_LOJA     = ZS.ZS_LOJA "
cQuery := cQuery + "  AND ZR.ZR_CLIENTE  = A1.A1_COD "
cQuery := cQuery + "  AND ZR.ZR_LOJA     = A1.A1_LOJA "
cQuery := cQuery + "  AND A1.A1_VEND     = '" + _cVendedor + "' "
//cQuery := cQuery + "  AND ZR.ZR_SALDO > 0 "
cQuery := cQuery + " GROUP BY ZR_CLIENTE, ZR_LOJA, ZR_TOTAL, ZR_SALDO "
cQuery := cQuery + " ORDER BY ZR_CLIENTE"
	
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "BONC"
		
DbSelectArea("BONC")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Contrato bonificacao cliente... " + zr_cliente )
			
	cLin := StrZero(VAL(ZR_CLIENTE),8)
	cLin := cLin + STRZERO(TOTAL , 9)
	cLin := cLin + STRZERO(VLRPAGO , 9)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("BONC")
	dbskip()
			
enddo
		
dbselectarea("BONC")
dbclosearea()

fclose(nHdl)

return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportacao canal de distribuicao do cliente                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static function expcanalc ()                                                
		
nHdl  := fcreate('\EXPORTA\'+AllTrim(_cVendedor)+'\'+AllTrim(_cVendedor)+'CANAL.TXT')

cQuery := "SELECT X5_CHAVE, X5_DESCRI"
cQuery += " FROM " + RetSqlName('SX5') + " SX5"
cQuery += " WHERE X5_TABELA = 'ZE'"
cQuery += " AND SX5.D_E_L_E_T_ = '' "
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "CANAL"
		
DbSelectArea("CANAL")
dbgotop()
procregua (lastrec ())		                     		
		
do while ! eof ()
	incproc("Canal do cliente... " + x5_chave )
			
	cLin := left(CANAL->X5_CHAVE,4)
	cLin := cLin + Left(CANAL->X5_DESCRI,40)
	cLin := cLin + _xFIM
	
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
			
	dbselectarea("CANAL")
	dbskip()
			
enddo
		
dbselectarea("CANAL")
dbclosearea()

fclose(nHdl)

return




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zipar os arquivos gerados                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function ML_ZIPA()

	//local aLista
	
	
	
	//If len(aLista) > 0
	//	MsgRun("Aguarde... Compactando Arquivo(s):  "+cNum,,{||TrataArqs(1,cNum)})
	//Else
	//	alert("Nao ha arquivos a compactar na pasta do vendedor "+ALLTRIM(mv_par01)+" !")
	//Endif

	Close(oDlg)

Return

//COMPACTA OS ARQUIVOS E APAGA DA PASTA
//PARA NAO HAVER PROBLEMAS COM A PROXIMA
//GERACAO DE ARQUIVOS
Static Function TrataArqs()
	
	WaitRun("PKZIP.EXE -ex \exporta\"+Alltrim(mv_par01)+"REM \exporta\"+Alltrim(mv_par01)+"\"+Alltrim(mv_par01)+"*.txt",0) //executa compactação minimizado
	_UpLoad(Alltrim(mv_par01)+"REM.ZIP", ALLTRIM(mv_par01)) // envia para o ftp
	AEVAL(DIRECTORY("\exporta\"+Alltrim(mv_par01)+"\"), { |aFile| FERASE("\exporta\"+Alltrim(mv_par01)+"\*.*"+aFile[1])}) //apaga todos arquivos da pasta
	
Return

//FAZ O UPLOAD DOS ARQUIVOS PARA O FTP DA DIVIBOM
//AUTOMATIZANDO TODO O PROCESSO
Static Function _UpLoad()
   
   Local cServer   := 'ftp.microsiga.com.br'
	Local cFile		 := ""
	Local cDir		 := ""
	Local aFiles    := {}
	
	
   
Return


//-----------------------
Static Function Rel_FPROD

cString :="_TRB"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="produtos gerados para cada vendedor"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RELPRD",Len(SX1->X1_GRUPO))
titulo  :="Produtos Gerados p/ Vendedor "+_cVendedor
wnrel   :="Rel_fprod"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFProd()})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao de impressao                                                    º±±
±±º                                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RptFProd()

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "CODIGO     DESCRICAO DO PRODUTO              QPALM    QEST     QPC  QVEN    QTNF"
cabec2 := "Periodo p/nf de venda: " + DTOC(_D1) +" ate " + DTOC(_D2)
li := 60
DbSelectArea("_TRB")
DbGoTop()
Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 000 psay _trb->trb_codpro   picture "@!"
	@ li, 012 PSAY substr(_trb->trb_descri,1,28)   picture "@!"
	@ li, 041 PSAY _trb->trb_qtdisp   picture "@E 999,999.99"
	@ li, 052 PSAY _trb->trb_qest   picture "@E 999,999"
	@ li, 060 PSAY _trb->trb_qpedc   picture "@E 999,999"
	@ li, 067 PSAY _trb->trb_qvend   picture "@E 99,999"
	@ li, 073 PSAY _trb->trb_qnota   picture "@E 9999,999"
	li++
	
	DbSelectArea("_TRB")
	DbSkip()
	
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_EPALV  ºAutor  ³Microsiga           º Data ³  06/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function aju_meta(_sVend, _dDtIni, _dDtFim)
   
   Local _aAreaQry  := {}
   Local _aAreaQry2 := {}
   Local cAliasTmp  := ""
   Local cAliasTmp2 := ""
   Local _sQuery    := ""
   Local _cMes      := SUBSTR(_dDtIni,5,2)
   Local _cAno      := SUBSTR(_dDtIni,1,4)
   Local _dIni      := CTOD("01/"+_cMes+"/"+_cAno)
   Local _dFim      := LastDay(_dIni)
   
   //TOTAL FATURADO - ALIMENTA A COLUNA DE METAS ATINGIDAS
   _aAreaQry := GetArea()
   cAliasTmp := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT A1.A1_VEND, "
   _sQuery += "        D2.D2_GRUPO AS GRUPO, "
   //_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
   //Troca_Segunda_Unidade
   _sQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS "
   _sQuery += " FROM "+RetSqlName("SD2")+" D2, "
   _sQuery += "      "+RetSqlName("SB1")+" B1, "
   _sQuery += "      "+RetSqLName("SA1")+" A1, "
   _sQuery += "      "+RetSqlName("SF4")+" F4 "
   _sQuery += " WHERE D2.D_E_L_E_T_ = '' "
   _sQuery += "   AND B1.D_E_L_E_T_ = '' "
   _sQuery += "   AND A1.D_E_L_E_T_ = '' "
   _sQuery += "   AND F4.D_E_L_E_T_ = '' "
   _sQuery += "   AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' "
   _sQuery += "   AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
   _sQuery += "   AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' "
   _sQuery += "   AND F4.F4_FILIAL  = '"+xFilial("SF4")+"' "
   _sQuery += "   AND D2.D2_COD     = B1.B1_COD "
   _sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD "
   _sQuery += "   AND D2.D2_LOJA    = A1.A1_LOJA "
   _sQuery += "   AND D2.D2_TES     = F4.F4_CODIGO "
   _sQuery += "   AND F4.F4_CALCLIT = 'S' "
   //_sQuery += "   AND D2.D2_LOCAL   = '01' "
   //_sQuery += "   AND D2.D2_TIPO    = 'N' "
   //_sQuery += "   AND D2.D2_QTDEDEV = 0 "
	_sQuery += "   AND D2.D2_QUANT > 0 "
   _sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
   _sQuery += "   AND A1.A1_VEND    = '"+_sVend+"' "
   _sQuery += "   AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
   _sQuery += "   AND B1.B1_ENVDMIS = 'S' "
   _sQuery += " GROUP BY A1.A1_VEND, "
   _sQuery += "       D2.D2_GRUPO "
   _sQuery += " ORDER BY A1.A1_VEND, "
   _sQuery += "       D2.D2_GRUPO "   
   _sQuery := ChangeQuery(_sQuery)
   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.f.)
   Do While !(cAliasTmp)->(Eof())
      
      incproc("ajustando vendas grupo: "+ALLTRIM((cAliasTmp)->grupo))
      
      DbSelectArea("SZN")
      DbSetOrder(1)
      If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp)->grupo)
         RecLock("SZN",.F.)
         SZN->ZN_ATING := (cAliasTmp)->LITROS
         MsUnlock("SZN")
      EndIf
      
      (cAliasTmp)->(DbSkip())
      
   EndDo
   (cAliasTmp)->(DbCloseArea())
   RestArea(_aAreaQry)
   
   //TOTAL DEVOLVIDO - ALIMENTA A COLUNA DE METAS ATINGIDAS
   _aAreaQry2 := GetArea()
   cAliasTmp2 := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT A3.A3_COD, "
   _sQuery += "        D1.D1_GRUPO AS GRUPO, "
   //_sQuery += "        SUM(D1.D1_QTSEGUM) AS DEVOLU "
   //Troca_Segunda_Unidade
   _sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS DEVOLU "
   _sQuery += "FROM "+RetSqlName("SD1")+" D1, "
   _sQuery += "     "+RetSqlName("SA1")+" A1, " 
   _sQuery += "     "+RetSqlName("SB1")+" B1, "
   _sQuery += "     "+RetSqlName("SA3")+" A3 "
   _sQuery += "WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
   _sQuery += " AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
   _sQuery += " AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
   _sQuery += " AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "  
   _sQuery += " AND D1.D_E_L_E_T_ = '' "
   _sQuery += " AND A1.D_E_L_E_T_ = '' "
   _sQuery += " AND B1.D_E_L_E_T_ = '' "
   _sQuery += " AND A3.D_E_L_E_T_ = '' "
   _sQuery += " AND D1.D1_FORNECE = A1.A1_COD "
   _sQuery += " AND D1.D1_LOJA    = A1.A1_LOJA "
   _sQuery += " AND A1.A1_VEND    = A3.A3_COD "
   _sQuery += " AND D1.D1_TIPO    = 'D' "
   _sQuery += " AND D1.D1_CF      = '1411' "
   _sQuery += " AND D1.D1_COD     = B1.B1_COD "
   _sQuery += " AND D1.D1_LOCAL   = '01' "
   _sQuery += " AND B1.B1_ENVDMIS = 'S' "
   _sQuery += " AND D1.D1_DTDIGIT BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
   _sQuery += " AND A1.A1_VEND    = '"+_sVend+"' "
   _sQuery += " GROUP BY A3.A3_COD, "
   _sQuery += "       D1.D1_GRUPO "
   _sQuery += " ORDER BY A3.A3_COD, "
   _sQuery += "       D1.D1_GRUPO "   
   _sQuery := ChangeQuery(_sQuery)
   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.f.)
   Do While !(cAliasTmp2)->(Eof())
      
      incproc("ajustando devolucoes grupo: "+ALLTRIM((cAliasTmp2)->grupo))
      
      DbSelectArea("SZN")
      DbSetOrder(1)
      If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp2)->grupo)
         RecLock("SZN",.F.)
         SZN->ZN_ATING := SZN->ZN_ATING - (cAliasTmp2)->DEVOLU
         MsUnlock("SZN")
      EndIf
      
   	(cAliasTmp2)->(DbSkip())
   
   EndDo
   (cAliasTmp2)->(DbCloseArea())
   RestArea(_aAreaQry2)
   
Return
