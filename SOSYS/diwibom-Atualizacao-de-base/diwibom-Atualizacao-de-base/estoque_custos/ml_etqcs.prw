#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_ETQCS ³ Autor ³ Jose Vergani          ³ Data ³ 31/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Etiqueta das convervadoras                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_ETQCS()

Local oOk 	   := LoadBitmap( GetResources(), "LBOK" )
Local oNo 	   := LoadBitmap( GetResources(), "LBNO" )

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

Private cPerg     := Padr("MLETQS",Len(SX1->X1_GRUPO))

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

// Privates das ListBoxes
Private aListBox1 := {}
Private oListBox1

//Verifica as perguntas selecionadas
_ValidPerg()
If Pergunte(cPerg,.T.)

   //-----------------
   // PROCESSA QUERY
   aAreaQry  := GetArea()
   cTmpAlias := GetNextAlias()
   _sQuery := ""
	_sQuery += " SELECT DISTINCT D2.D2_EMISSAO, "
	_sQuery += "        D2.D2_CLIENTE, "
	_sQuery += "        D2.D2_LOJA, "
	_sQuery += "        A1_CGC, "
	_sQuery += "        A1.A1_NOME, "
   _sQuery += "        A1.A1_END, "
   _sQuery += "        A1.A1_MUN, "
	_sQuery += "        D2.D2_PEDIDO, "
	_sQuery += "        C5.C5_CONSERV, "
	_sQuery += "        D2.D2_DOC, "
	_sQuery += "        F2.F2_VALBRUT "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1 ,"
	_sQuery += "        "+RetSqlName("SC5")+" C5 ,"
	_sQuery += "        "+RetSqlName("SD2")+" D2 ,"
	_sQuery += "        "+RetSqlName("SF2")+" F2  "
	_sQuery += "  WHERE A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND C5.D_E_L_E_T_ = '' "
	_sQuery += "    AND D2.D_E_L_E_T_ = '' "
	_sQuery += "    AND F2.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND C5.C5_FILIAL = '"+XFILIAL("SC5")+"' "
	_sQuery += "    AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"' "
	_sQuery += "    AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"' "
	_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
	_sQuery += "    AND D2.D2_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D2.D2_PEDIDO  = C5.C5_NUM "
	_sQuery += "    AND C5.C5_CONSERV != '' "
	_sQuery += "    AND F2.F2_DOC     = D2.D2_DOC "
	_sQuery += "    AND D2.D2_TIPO    = 'N' " 
	_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
	_sQuery += " ORDER BY C5.C5_CONSERV, "
	_sQuery += "          D2.D2_EMISSAO, "
	_sQuery += "          D2.D2_CLIENTE, "
	_sQuery += "          D2.D2_LOJA "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
	TcSetField(cTmpAlias,"D2_EMISSAO","D")
	Do While !(cTmpAlias)->(Eof())
      
      Aadd(aListBox1,{.F.,;
					       (cTmpAlias)->d2_emissao,; //"Emissao"
					       (cTmpAlias)->d2_cliente,; //"Cliente"
					       (cTmpAlias)->d2_loja,; //"Loja"
					       (cTmpAlias)->a1_nome,; //"Nome"
					       (cTmpAlias)->a1_end,; //"Endereco"
					       (cTmpAlias)->a1_mun,; //"Municipio"
					       (cTmpAlias)->a1_cgc,; //"CNPJ/CPF"
					       (cTmpAlias)->c5_conserv,; //"Pedido"
					       (cTmpAlias)->d2_doc,; //"Nota Fiscal"
					       (cTmpAlias)->c5_conserv,; //"Conservadora"
					       fBuscaCpo("ST9",1,xFilial("ST9")+(cTmpAlias)->c5_conserv,"T9_FABRICA" ),; //"Marca"
					       "",;//fBuscaCpo("ST9",1,xFilial("ST9")+(cTmpAlias)->c5_conserv,"T9_DESMOD" ),; //"Modelo"
					       fBuscaCpo("ST9",1,xFilial("ST9")+(cTmpAlias)->c5_conserv,"T9_CODBEM" ),; //Ativo Fixo"
					       (cTmpAlias)->f2_valbrut}) //"Valor Bruto"
	
	   (cTmpAlias)->(DbSkip())
	
	EndDo
	(cTmpAlias)->(DbCloseArea())
	RestArea(aAreaQry)
	
	//APRESENTA A TELA PARA A SELACAO DE NOTAS FISCAIS
	DEFINE MSDIALOG _oDlg TITLE "Selecao de Conservadoras" FROM 196,237 TO 585,924 PIXEL
	DEFINE SBUTTON FROM 182,004 TYPE 2 ENABLE OF _oDlg ACTION(_oDlg:End())
	DEFINE SBUTTON FROM 182,315 TYPE 6 ENABLE OF _oDlg ACTION( RptStatus({|| U_Imp_Etq(aListBox1) }) )
	//DEFINE SBUTTON FROM 182,315 TYPE 1 ENABLE OF _oDlg ACTION(lContinua :=.T. ,_oDlg:End())

	@ 004,004 ListBox oListBox1 Fields ;
		HEADER "","Emissao","Cliente","Loja","Nome","Endereco","Municipio","CNPJ/CPF","Pedido",;
		       "Nota Fiscal","Conservadora","Marca","Modelo","Ativo Fixo","Valor Bruto";
		Size 336,175 Of _oDlg Pixel;
		ColSizes 10,08,04,50,50,17,16,08,08,18,08,32,18,18;
	On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
	
	oListBox1:SetArray(aListBox1)

   oListBox1:bLine := {|| {If(aListBox1[oListBox1:nAT,1],oOk,oNo),;
									aListBox1[oListBox1:nAT,02],;
									aListBox1[oListBox1:nAT,03],;
									aListBox1[oListBox1:nAT,04],;
									aListBox1[oListBox1:nAT,05],;
									aListBox1[oListBox1:nAT,06],;
									aListBox1[oListBox1:nAT,07],;
									aListBox1[oListBox1:nAT,08],;
									aListBox1[oListBox1:nAT,09],;
									aListBox1[oListBox1:nAT,10],;
									aListBox1[oListBox1:nAT,11],;
									aListBox1[oListBox1:nAT,12],;
									aListBox1[oListBox1:nAT,13],;
									aListBox1[oListBox1:nAT,14],;
									aListBox1[oListBox1:nAT,15]}}

	ACTIVATE MSDIALOG _oDlg CENTERED

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_ETQCS  ºAutor  ³Microsiga           º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imp_Etq(aDados)

cAliasTrb   := GetNextAlias()
cString     := cAliasTrb
titulo      := "Etiquetas" 
cDesc1      := "Este programa ira emitir etiquetas notas fiscais conforme "
cDesc2      := "os parametros estabelecidos                               "
cDesc3      := "Especifico para a distribuidora Divibom."
tamanho     := "G"
aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nTipo       := 0
cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText       := " "
cbcont      :=0
cbtext      := space(10)
li       	:= 80
m_pag    	:=1
nomeprog 	:="ML_ETQCS"
wnrel    	:="ML_ETQCS"
nLastKey 	:= 0
_coluna  	:= 1
_aArqTrb 	:= {}

titulo  		:= "Etiquetas Notas Fiscais"

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

//CRIA O ARQUIVO TEMPORARIO PARA A IMPRESSAO
//CRIA ARQUIVO TEMPORARIO
u_ArqTrb ("Cria", cAliasTrb, {{"TRB_DATAE1" ,"D",08,0}, ;     // Data da emissao
 									   {"TRB_DATAE2" ,"D",08,0}, ;     // Data da emissao
  									   {"TRB_NOTAF1" ,"C",06,0}, ;     // Nota fiscal
   									{"TRB_NOTAF2" ,"C",06,0}, ;     // Nota fiscal
	 								   {"TRB_MARCA1" ,"C",20,0}, ;     // Marca do ativo
	  								   {"TRB_MARCA2" ,"C",20,0}, ;     // Marca do ativo
	   								{"TRB_MODEA1" ,"C",20,0}, ;     // Modelo to ativo
		 							   {"TRB_MODEA2" ,"C",20,0}, ;     // Modelo to ativo
		  							   {"TRB_CODCL1" ,"C",06,0}, ;     // Codigo do cliente
		   							{"TRB_CODCL2" ,"C",06,0}, ;     // Codigo do cliente
			 						   {"TRB_AFIXO1" ,"C",06,0}, ;     // Ativo Fixo
			  						   {"TRB_AFIXO2" ,"C",06,0}, ;     // Ativo Fixo
			   						{"TRB_NOMCL1" ,"C",50,0}, ;     // Nome do cliente
				 					   {"TRB_NOMCL2" ,"C",50,0}, ;     // Nome do cliente
				  					   {"TRB_LOJCL1" ,"C",02,0}, ;     // Loja do cliente
				   					{"TRB_LOJCL2" ,"C",02,0}, ;     // Loja do cliente
					 				   {"TRB_ENDCL1" ,"C",45,0}, ;     // Endereco do cliente
					  				   {"TRB_ENDCL2" ,"C",45,0}, ;     // Endereco do cliente
					   				{"TRB_CIDCL1" ,"C",35,0}, ;     // Cidade do cliente
						 			   {"TRB_CIDCL2" ,"C",35,0}, ;     // Cidade do cliente
						  			   {"TRB_CGCCL1" ,"C",14,0}, ;     // Cnpj do cliente
						   			{"TRB_CGCCL2" ,"C",14,0}, ;     // Cnpj do cliente
							 		   {"TRB_VALOR1" ,"N",12,2}, ;     // Valor da indenizacao
							  		   {"TRB_VALOR2" ,"N",12,2}}, ;     // Valor da indenizacao
	                           {}, ;
	                           _aArqTrb)

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
   Return
Endif

//Inicia a impressao das etiquetas
For nX := 1 To Len(aDados)

   If aDados[nX,1] == .T.
      
      DbSelectArea(cAliasTrb)
	   If _coluna == 1
	      reclock(cAliasTrb, .T. )
	      (cAliasTrb)->trb_datae1 := aDados[nX,2]
	      (cAliasTrb)->trb_notaf1 := aDados[nX,10]
	      (cAliasTrb)->trb_marca1 := aDados[nX,12]
	      (cAliasTrb)->trb_modea1 := aDados[nX,13]
	      (cAliasTrb)->trb_codcl1 := aDados[nX,3]
	      (cAliasTrb)->trb_afixo1 := aDados[nX,14]
	      (cAliasTrb)->trb_nomcl1 := aDados[nX,5]
	      (cAliasTrb)->trb_lojcl1 := aDados[nX,4]
	      (cAliasTrb)->trb_endcl1 := aDados[nX,6]
	      (cAliasTrb)->trb_cidcl1 := aDados[nX,7]
	      (cAliasTrb)->trb_cgccl1 := aDados[nX,8]
	      (cAliasTrb)->trb_valor1 := aDados[nX,15]
	      msunlock(cAliasTrb)
	   Else
	      reclock(cAliasTrb, .F. )
	      (cAliasTrb)->trb_datae2 := aDados[nX,2]
	      (cAliasTrb)->trb_notaf2 := aDados[nX,10]
	      (cAliasTrb)->trb_marca2 := aDados[nX,12]
	      (cAliasTrb)->trb_modea2 := aDados[nX,13]
	      (cAliasTrb)->trb_codcl2 := aDados[nX,3]
	      (cAliasTrb)->trb_afixo2 := aDados[nX,14]
	      (cAliasTrb)->trb_nomcl2 := aDados[nX,5]
	      (cAliasTrb)->trb_lojcl2 := aDados[nX,4]
	      (cAliasTrb)->trb_endcl2 := aDados[nX,6]
	      (cAliasTrb)->trb_cidcl2 := aDados[nX,7]
	      (cAliasTrb)->trb_cgccl2 := aDados[nX,8]
	      (cAliasTrb)->trb_valor2 := aDados[nX,15]
	      msunlock(cAliasTrb)
	      
	      _coluna:=0
	          
	   EndIf
       
	   _coluna++
   
   EndIf
   
Next nX


//-------------------------
// Impressao
li:=00
dbselectarea(cAliasTrb)
(cAliasTrb)->(dbgotop())
do while ! (cAliasTrb)->(Eof())
      
   @ li, 000 psay (cAliasTrb)->trb_datae1
   @ li, 020 psay "AFixo: "+(cAliasTrb)->trb_afixo1
           
   @ li, 050 psay (cAliasTrb)->trb_datae2
   @ li, 070 psay "Afixo: "+(cAliasTrb)->trb_afixo2

   li++
      
   @ li, 000 psay (cAliasTrb)->trb_modea1
   @ li, 050 psay (cAliasTrb)->trb_modea2

   li++

   @ li, 000 psay left((cAliasTrb)->trb_nomcl1,35)+" - "+(cAliasTrb)->trb_codcl1 
   @ li, 050 psay left((cAliasTrb)->trb_nomcl2,35)+" - "+(cAliasTrb)->trb_codcl2 

   li++

   @ li, 000 psay (cAliasTrb)->trb_endcl1
   @ li, 050 psay (cAliasTrb)->trb_endcl2

   li++
   
   @ li, 000 psay left((cAliasTrb)->trb_cidcl1,24)
   @ li, 026 psay "Valor: "+transform((cAliasTrb)->trb_valor1,"@E 99,999.99")
   
   @ li, 050 psay left((cAliasTrb)->trb_cidcl2,24)
   @ li, 076 psay "Valor: "+transform((cAliasTrb)->trb_valor2,"@E 99,999.99")

     
   li++
   li++
   
   (cAliasTrb)->(DbSkip())
EndDo

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
	
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
	
	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg,"01","Emissao nota de     ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"02","Emissao nota ate    ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
                    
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
      dbskip ()
   enddo
   
   restarea(_aArea)
Return