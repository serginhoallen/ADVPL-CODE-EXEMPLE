#INCLUDE "UPDSPEED.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"

///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ AJVTE2     ³ Autor ³ Assis               ³ Data ³    03/2020 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Este programa tera o objetivo Ajustas Data de Vecto de Tit.  ³±±
//±±³          ³ a Pagar                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Parametro³ Nenhum.                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Parametro Pergunte ³ Fornecedor,Loja,dVectNew,dVIni,dVFim               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Retorno  ³ Nenhum                                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Leef                                                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Assis        ³ 270320 ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function AjVtE2() // Rotina para Ajustar data de Vencimento de titulos
   Local nn  := 0
   Local titulo := "Ajuste de Vencimento de Titulos Apagar"
   
   Private aSays     := { }
   Private aButtons  := { }
   Private cCadastro := OemToAnsi('Ajuste de Vencimento de Titulos Apagar')
   Private nOpca     := 0
   Private LFalias   := ""

   Private cArquivo    := GetTempPath()+'AjVcSE2.xml'
   Private cNomeAba    := "C_PAGAR"
   Private cNomeTab    := "Ajuste de Vencimento de Titulos Apagar"
   Private aPerg     := {}
   Private cPerg     := Pad("LFAJVCE2",Len(SX1->X1_GRUPO))
   if !(u_LfNewLg(@LFalias))
        DBSELECTAREA(LFalias)
   endif    
   //                  1        2                                      		    3       4     5   6       7       8    9     10   	 11   	 12    13    14     15
//Perguntas-- Grupo    Ordem    Perguntas                               	 Variavel  Tipo  Tam Dec   Variavel  GSC   F3   Def01   Def02 	Def03 Def04 Def05  Valid

   aAdd(   aPerg , {   "01", "Fornecedor?"            		  				, "mv_ch1", "C",  13 , 0 ,"MV_PAR01","G" ,"SA2A", "  "	,"  "	," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "02", "Loja?"                  						, "mv_ch2", "C",  13 , 0 ,"MV_PAR02","G" ,"SA22", "  "	,"  "	," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "03", "Vencimeto de?"           						, "mv_ch3", "D",  08 , 0 ,"MV_PAR03","G" ,"   ", "  "	,"  "	," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "04", "Até Vencimento?"        						, "mv_ch4", "D",  08 , 0 ,"MV_PAR04","G" ,"   ", "  "	,"  "	," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "05", "Nova Data de Vencimento ?"        		 	, "mv_ch5", "D",  08 , 0 ,"MV_PAR05","G" ,"   ", "  "	,"  "	," ","   ","    "  ,  "",""      } )
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.T.)
         Replace ;
         X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
         X1_Picture   With aPerg[nn,16]
         MsUnlock()
      End
   Next

   Pergunte(cPerg,.F.)

   AADD(aSays,OemToAnsi('Programa para de Ajustar o Vencimento dos Titulos a Pagar para uma unica Data.' ) )

   AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
   AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
   AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
   FormBatch( cCadastro, aSays, aButtons )
   If nOpca == 1
      Imprime(titulo)
   EndIf

Return Nil

Static Function Imprime(titulo)  // Função que gera a impressão e Ajusta Titulos. 

   Local aArea      := GetArea()
   Local cQuery     := ""
   Local dDataDe    := Ctod('')
   Local dDataAt    := Ctod('')
   Local dNewDt		:= ctod('')
   Local dVctDt		:= ctod('')
   Private oFWMsExcel
   Private oExcel


   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tipos de Fontes                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //                                 Nome Fonte     tam bold  underl italic
   Private cTitulo := "Titulos com ajustes de Vencimentos "
   Private cCabec1 := "Empresa: " + RTrim(SM0->M0_NOME) + " / " + "Filial: " + Alltrim(SM0->M0_FILIAL)
   Pergunte(cPerg,.F.)
   cForne   := MV_PAR01
   cLoja    := MV_PAR02
   dDataDe  := MV_PAR03
   dDataAt  := MV_PAR04
   dVctDt   := MV_PAR05
   dNewDt   := DataValida(MV_PAR05,.T.)
	cQuery := " SELECT E2_FILIAL   "
	cQuery += " ,E2_PREFIXO "
	cQuery += " ,E2_NUM "
	cQuery += " ,E2_PARCELA "
	cQuery += " ,E2_TIPO "
	cQuery += " ,E2_FORNECE "
	cQuery += " ,E2_LOJA "
	cQuery += " ,E2_VENCTO "
	cQuery += " ,E2_VENCREA "
	cQuery += " ,R_E_C_N_O_ "
	cQuery += " FROM " + RetSqlName("SE2") + " "
 	cQuery += " WHERE D_E_L_E_T_ <> '*' "
	cQuery += " AND E2_FORNECE ='" + cForne + "' "
	cQuery += " AND E2_LOJA = '"+ cLoja +"' "
	cQuery += " AND E2_SALDO > 0 "
	cQuery += " AND E2_EMISSAO < '"+DTOS(dNewDt)+"' " //  -- PARAMETRO 3 DATA DE NOVO VENCIMENTO DEVE SER MAIOR QUE A EMISSÃO
    cQuery += "  ORDER BY E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA "
    
    MEMOWRITE( "c:\temp\LFAJVCE2.SQL" ,cQuery ) // Grava query na pasta C:\TEMP
    
    //cQuery := ChangeQuery(cQuery)
    dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TSE2", .F., .T.) // executa query dos titulos a pagar 

   /////////////////////**********************************
   // Carrega a TRB
   UpLdTSE2(dNewDt,dVctDt)    // funcao que cria tabela Temp TRB
   /////////////////////**********************************
   //*************  Excel - Assis 47385 **************************
   // Criando o objeto que irá gerar o conteúdo do Excel
   oFWMsExcel := FWMSExcel():New()
   //*************************************************************
   dbSelectArea("TRB")
   TRB->(DbGoTop())
   Count to nRegistros
   dbSelectArea("TRB")
   TRB->(DbSetOrder(1))
   TRB->(DbGoTop())
   CabAJVc()
   Do While !(TRB->(Eof()))
      Printa_ITEM()
      DbSelectArea("TRB")
      TRB->(DbSkip())
   EndDo
   DbSelectArea("TSE2")
   TSE2->(DbCloseArea())
   TRB->(DbCloseArea())
   oFWMsExcel:Activate()
   oFWMsExcel:GetXMLFile(cArquivo)
   oExcel := MsExcel():New()            //Abre uma nova conexão com Excel
   oExcel:WorkBooks:Open(cArquivo)      //Abre uma planilha
   oExcel:SetVisible(.T.)               //Visualiza a planilha
   oExcel:Destroy()                     //Encerra o processo do gerenciador de tarefas
   RestArea(aArea)
Return Nil

Static Function CabAJVc  // Função que imprime o cabeçalho
//Alert("Cabeçalho do ")
      oFWMsExcel:AddworkSheet(cNomeAba)
      oFWMsExcel:AddTable(cNomeAba,cNomeTab)
// Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )	  
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"FILIAL" 	,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"PREFIXO"	,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"NUM"		,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"PARCELA"	,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"TIPO"		,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"FORNECE"	,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"LOJA"		,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"VENCTO"   ,1,4)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"VENCREA"  ,1,4)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"N.VECTO REAL"  ,1,4)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"REGISTRO E2",1,1)

Return Nil


static Function Printa_ITEM  // Função que imprime o Item.
   oFWMsExcel:AddRow(cNomeAba,cNomeTab,{;
   TRB->E2_FILIAL ,;
   TRB->E2_PREFIXO,;
   TRB->E2_NUM	  ,;
   TRB->E2_PARCELA,;
   TRB->E2_TIPO	   ,;
   TRB->E2_FORNECE,;
   TRB->E2_LOJA		,;
   dtoc(TRB->E2_VENCTO) ,;
   dtoc(TRB->E2_VENCREA) ,;
   dtoc(TRB->E2_VENCNEW) ,;
   STR(TRB->R_E_C_N_O_) ;
   })
return






Static Function UpLdTSE2(d_dNweDt,d_dVctDt)
   Local aSTRU := {}   // Arquivo de Trabalho TRB Pedidos de Compra
   AADD( aSTRU, { "E2_FILIAL" 	, TamSX3("E2_FILIAL"	)[3],TamSX3("E2_FILIAL"	    )[1],TamSX3("E2_FILIAL"	    )[2]})
   AADD( aSTRU, { "E2_PREFIXO"	, TamSX3("E2_PREFIXO"	)[3],TamSX3("E2_PREFIXO"	)[1],TamSX3("E2_PREFIXO"	)[2]})
   AADD( aSTRU, { "E2_NUM"		, TamSX3("E2_NUM"		)[3],TamSX3("E2_NUM"		)[1],TamSX3("E2_NUM"		)[2]})
   AADD( aSTRU, { "E2_PARCELA"	, TamSX3("E2_PARCELA"	)[3],TamSX3("E2_PARCELA"	)[1],TamSX3("E2_PARCELA"	)[2]})
   AADD( aSTRU, { "E2_TIPO"		, TamSX3("E2_TIPO"		)[3],TamSX3("E2_TIPO"		)[1],TamSX3("E2_TIPO"		)[2]})
   AADD( aSTRU, { "E2_FORNECE"	, TamSX3("E2_FORNECE"	)[3],TamSX3("E2_FORNECE"	)[1],TamSX3("E2_FORNECE"	)[2]})
   AADD( aSTRU, { "E2_LOJA"		, TamSX3("E2_LOJA"		)[3],TamSX3("E2_LOJA"		)[1],TamSX3("E2_LOJA"		)[2]})
   AADD( aSTRU, { "E2_VENCTO"   , TamSX3("E2_VENCTO"    )[3],TamSX3("E2_VENCTO"     )[1],TamSX3("E2_VENCTO"     )[2]})
   AADD( aSTRU, { "E2_VENCREA"  , TamSX3("E2_VENCREA"   )[3],TamSX3("E2_VENCREA"    )[1],TamSX3("E2_VENCREA"    )[2]})
   AADD( aSTRU, { "E2_VENCNEW"  , TamSX3("E2_VENCREA"   )[3],TamSX3("E2_VENCREA"    )[1],TamSX3("E2_VENCREA"    )[2]})
   AADD( aSTRU, { "R_E_C_N_O_", "N",9,0})
   
  // Alert("CRiando TB temp")
   cARQ := CRIATRAB(aSTRU,.T.)
   cArq1 := CriaTrab( nil, .f. )
   DBUSEAREA(.T.,,cARQ,"TRB",.F.)
   DbSelectArea("TSE2")
   TSE2->(DbGoTop())
   
   
   oProcess:SetRegua1( TSE2->(RecCount()) )
   While TSE2->(!Eof())
        oProcess:IncRegua1( "Leitura do Titulo "+TSE2->E2_NUM) //"Atualizando Arquivos (SX2)..."
        sleep(60)
        DbSelectArea("TRB")
        RecLock("TRB",.T.)
        TRB->E2_FILIAL   	:= TSE2->E2_FILIAL
        TRB->E2_PREFIXO	:= TSE2->E2_PREFIXO
        TRB->E2_NUM		:= TSE2->E2_NUM
        TRB->E2_PARCELA	:= TSE2->E2_PARCELA
        TRB->E2_TIPO		:= TSE2->E2_TIPO	
        TRB->E2_FORNECE	:= TSE2->E2_FORNECE
        TRB->E2_LOJA		:= TSE2->E2_LOJA	
        TRB->E2_VENCTO		:= STOD(TSE2->E2_VENCTO)
        TRB->E2_VENCREA	    := STOD(TSE2->E2_VENCREA)
		TRB->E2_VENCNEW		:= d_dNweDt
        TRB->R_E_C_N_O_   	:= TSE2->R_E_C_N_O_
        msunlock()
        
        //  GRAVANDO LOG 
        DbSelectArea( LFalias )
        RecLock(LFalias,.T.)
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_FILIAL")     := TSE2->E2_FILIAL
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_PREFIXO")     := TSE2->E2_PREFIXO
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_NUM")	      := TSE2->E2_NUM
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_PARCELA")     := TSE2->E2_PARCELA
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_TIPO")	      := TSE2->E2_TIPO	
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_FORNECE")     := TSE2->E2_FORNECE
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_LOJA")	      := TSE2->E2_LOJA	
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_VENCTO")	  := STOD(TSE2->E2_VENCTO)
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_VENCREA")     := STOD(TSE2->E2_VENCREA)
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_VENCNEW")     := d_dVctDt
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_RECNO")       := TSE2->R_E_C_N_O_
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_USUARIO")     := UsrRetName(RetCodUsr())
		&(LFalias+"->"+SUBS(LFalias,2,2)+"_DATAALT")      :=date()
        &(LFalias+"->"+SUBS(LFalias,2,2)+"_HORAALT")      :=time()
        msunlock()
  	// Aqui fazer a grava na SE2 - Pelo RECNO gravado na TSE2.   JP. AQUI 
		// 
         DbSelectArea("SE2")
         SE2->(DbGoto(TSE2->R_E_C_N_O_))
         RecLock("SE2",.F.)
	     SE2->E2_VENCREA := d_dNweDt
		 SE2->E2_VENCTO  := d_dVctDt
		 MSUNLOCK()
		DbSelectArea("TSE2")
		TSE2->(DbSkip())
   EndDo
   DbSelectArea("TSE2")
return Nil



User Function LfNewLg(LFalias)
Local lRet := .T.
Private cLfAlias := ""
dbSelectArea( "SX2" )
dbSetOrder( 1 )
SX2->(DbGotop())
Do Whil !(SX2->(eof()))
    if alltrim(SX2->(X2_NOME))== "Log Ajuste Vecto SE2"
	   cLfAlias := SX2->(X2_CHAVE)
	   exit
	endif
	SX2->(DbSkip())
Enddo
if len(alltrim(cLfAlias))=0
	cLfAlias:=FSAtuSX2()
	FSAtuSX3(cLfAlias)
	FSAtuSIX(cLfAlias)
	lRet:=.F.
endif
LFalias:=cLfAlias
Return(lRet)
 
static function FSAtuSX2()
Local cVarCtTb:="123456789ABCDEFGHIJKLMNOPQRSTUVXZ"
Local nI := 0 
Local rcLfAlias:=""
	Local aEstrut   := {}
	Local aSX2      := {}


	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
				"X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
				"X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

	dbSelectArea( "SX2" )
	dbSetOrder( 1 )
	nI := 1
	Do while  nI <= Len( cVarCtTb )
	    rcLfAlias := "SZ"+Subs(cVarCtTb,nI,1)
	    //Alert("Verifica se Existe o Alias " + rcLfAlias )
		dbSelectArea( "SX2" )
		dbSetOrder( 1 )
		If !SX2->( dbSeek( rcLfAlias ) )
					  // Alert("Não Existe o Alias " + rcLfAlias )
			aAdd( aSX2, { ;
			rcLfAlias																	, ; //X2_CHAVE
			cPath																	, ; //X2_PATH
			rcLfAlias 																, ; //X2_ARQUIVO
			"Log Ajuste Vecto SE2"                                                         , ; //X2_NOME
			"Log Ajuste Vecto SE2"                                                         , ; //X2_NOMESPA
			"Log Ajuste Vecto SE2"                                                         , ; //X2_NOMEENG
			'E'																		, ; //X2_MODO
			''																		, ; //X2_TTS
			''																		, ; //X2_ROTINA
			''																		, ; //X2_PYME
			''																		, ; //X2_UNICO
			''																		, ; //X2_DISPLAY
			''																		, ; //X2_SYSOBJ
			''																		, ; //X2_USROBJ
			''																		, ; //X2_POSLGT
			'E'																		, ; //X2_MODOEMP
			'E'																		, ; //X2_MODOUN
			0																		} ) //X2_MODULO
			RecLock( "SX2", .T. )
         	//Alert("IRA DE " + STR(nI,3) + " Ate " + str(len(aSX2[1])) )
		     For nJ := 1 To Len( aSX2[1])
					If AllTrim( aEstrut[nJ] ) = "X2_ARQUIVO"
				       SX2->X2_ARQUIVO := SubStr( aSX2[1][nJ], 1, 3 ) + cEmpAnt +  "0"
					Else 
						_campo:=alltrim(aEstrut[nj])
						SX2->(&_CAMPO) :=  aSX2[1][nJ] 
         	           //Alert("X2 CAmpo  " + _campo + " GRAVADO " )
					EndIf
			Next nJ
			MsUnLock()
			nI := Len( cVarCtTb ) + 1
			exit
		Else 
		   if alltrim(SX2->(X2_NOME))== "Log Ajuste Vecto SE2"
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[1][12]  ) ), " ", "" ) )
				RecLock( "SX2", .F. )
				SX2->X2_UNICO := aSX2[1][12]
				MsUnlock()

				If MSFILE( RetSqlName( aSX2[1][1] ),RetSqlName( aSX2[1][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[1][1] ) + "|" + RetSqlName( aSX2[1][1] ) + "_UNQ" )
				EndIf

				AutoGrLog( STR0058 + aSX2[1][1] ) //"Foi alterada a chave única da tabela "
			EndIf

			RecLock( "SX2", .F. )
			For nJ := 1 To Len( aSX2[1] )
				If FieldPos( aEstrut[nJ] ) > 0
					If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[1][nJ] )
					EndIf

				EndIf
			Next nJ
			MsUnLock()
			endif
			nI := Len( cVarCtTb ) + 1
			exit
		endif
		nI++
	enddo 	
Return(rcLfAlias)




Static Function FSAtuSX3(cLfAlias)
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local nI        := 0
	Local nJ        := 0
	Local nPosArq   := 0
	Local nPosCpo   := 0
	Local nPosOrd   := 0
	Local nPosSXG   := 0
	Local nPosTam   := 0
	Local nPosVld   := 0
	Local nSeqAtu   := 0
	Local nTamSeek  := Len( SX3->X3_CAMPO )




	AutoGrLog( STR0055 + " SX3" + CRLF ) //"Ínicio da Atualização"

	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
				{ "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
				{ "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
				{ "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
				{ "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
				{ "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
				{ "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

	//
	// Campos Tabela YA2
	//
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'FILIAL'															, ; //X3_CAMPO
	    TamSX3("E1_FILIAL")[3]																		, ; //X3_TIPO
		TamSX3("E1_FILIAL")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_FILIAL")[2]																		, ; //X3_DECIMAL
		"Filial"	                                                            , ; //X3_TITULO
		"Filial"						    									, ; //X3_TITSPA
		"Filial"															    , ; //X3_TITENG
		"Filial do Sistema"												        , ; //X3_DESCRIC
		"Filial do Sistema"												        , ; //X3_DESCSPA
		"Filial do Sistema"												        , ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		''																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'PREFIXO'															, ; //X3_CAMPO
	    TamSX3("E1_PREFIXO")[3]																		, ; //X3_TIPO
		TamSX3("E1_PREFIXO")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_PREFIXO")[2]																		, ; //X3_DECIMAL
		"Prefixo"	                                                                , ; //X3_TITULO
		"Prefixo"		    				    									, ; //X3_TITSPA
		"Prefixo"			    												    , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME


	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'NUM'															, ; //X3_CAMPO
	    TamSX3("E1_NUM")[3]																		, ; //X3_TIPO
		TamSX3("E1_NUM")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_NUM")[2]																		, ; //X3_DECIMAL
		"Titulo"	                                                                , ; //X3_TITULO
		"Titulo"						    									    , ; //X3_TITSPA
		"Titulo"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'PARCELA'															, ; //X3_CAMPO
	    TamSX3("E1_PARCELA")[3]																		, ; //X3_TIPO
		TamSX3("E1_PARCELA")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_PARCELA")[2]																		, ; //X3_DECIMAL
		"Parcela"	                                                                , ; //X3_TITULO
		"Parcela"						    									    , ; //X3_TITSPA
		"Parcela"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'TIPO'															, ; //X3_CAMPO
	    TamSX3("E1_TIPO")[3]																		, ; //X3_TIPO
		TamSX3("E1_TIPO")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_TIPO")[2]																		, ; //X3_DECIMAL
		"Tipo"	                                                                , ; //X3_TITULO
		"Tipo"						    									    , ; //X3_TITSPA
		"Tipo"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'FORNECE'															, ; //X3_CAMPO
	    TamSX3("E2_FORNECE")[3]																		, ; //X3_TIPO
		TamSX3("E2_FORNECE")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_FORNECE")[2]																		, ; //X3_DECIMAL
		"Fornecedor"	                                                                , ; //X3_TITULO
		"Fornecedor"						    									    , ; //X3_TITSPA
		"Fornecedor"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'LOJA'															, ; //X3_CAMPO
	    TamSX3("E2_LOJA")[3]																		, ; //X3_TIPO
		TamSX3("E2_LOJA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_LOJA")[2]																		, ; //X3_DECIMAL
		"Loja"	                                                                , ; //X3_TITULO
		"Loja"						    									    , ; //X3_TITSPA
		"Loja"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCTO'															, ; //X3_CAMPO
	    TamSX3("E2_VENCTO")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCTO")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCTO")[2]																		, ; //X3_DECIMAL
		"Vecimento"	                                                                , ; //X3_TITULO
		"Vecimento"						    									    , ; //X3_TITSPA
		"Vecimento"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCREA'															, ; //X3_CAMPO
	    TamSX3("E2_VENCREA")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCREA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCREA")[2]																		, ; //X3_DECIMAL
		"Vencimento Real"	                                                                , ; //X3_TITULO
		"Vencimento Real"						    									    , ; //X3_TITSPA
		"Vencimento Real"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCNEW'															, ; //X3_CAMPO
	    TamSX3("E2_VENCREA")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCREA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCREA")[2]																		, ; //X3_DECIMAL
		"Novo Vecimento  "	                                                                , ; //X3_TITULO
		"Novo Vecimento  "						    									    , ; //X3_TITSPA
		"Novo Vecimento  "															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'RECNO'															, ; //X3_CAMPO
	    'N'	, ; //X3_TIPO
		9	, ; //X3_TAMANHO
		0	, ; //X3_DECIMAL
		"Registro SE2"	                                                                , ; //X3_TITULO
		"Registro SE2"						    									    , ; //X3_TITSPA
		"Registro SE2"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'USUARIO'															, ; //X3_CAMPO
	    'C'					, ; //X3_TIPO
		15		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Novo Vecimento  "	                                                                , ; //X3_TITULO
		"Novo Vecimento  "						    									    , ; //X3_TITSPA
		"Novo Vecimento  "															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'DATAALT'															, ; //X3_CAMPO
	    'D'					, ; //X3_TIPO
		8		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Data da Alteracao"	                                                                , ; //X3_TITULO
		"Data da Alteracao"						    									    , ; //X3_TITSPA
		"Data da Alteracao"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'HORAALT'															, ; //X3_CAMPO
	    'C'					, ; //X3_TIPO
		8		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Hora da Alteracao"	                                                                , ; //X3_TITULO
		"Hora da Alteracao"						    									    , ; //X3_TITSPA
		"Hora da Alteracao"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

	oProcess:SetRegua2( Len( aSX3 ) )

	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""

	For nI := 1 To Len( aSX3 )

		//
		// Verifica se o campo faz parte de um grupo e ajusta tamanho
		//
		If !Empty( aSX3[nI][nPosSXG] )
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					AutoGrLog( STR0061 + aSX3[nI][nPosCpo] + STR0062 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
					STR0063 + SXG->XG_GRUPO + "]" + CRLF ) //" por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf

		SX3->( dbSetOrder( 2 ) )

		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
			aAdd( aArqUpd, aSX3[nI][nPosArq] )
		EndIf

		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
			Conout("Campo --> " + AllToChar(aSX3[nI][nPosCpo]))
			//
			// Busca ultima ocorrencia do alias
			//
			If ( aSX3[nI][nPosArq] <> cAliasAtu )
				cSeqAtu   := "00"
				cAliasAtu := aSX3[nI][nPosArq]

				dbSetOrder( 1 )
				SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
				dbSkip( -1 )

				If ( SX3->X3_ARQUIVO == cAliasAtu )
					cSeqAtu := SX3->X3_ORDEM
				EndIf

				nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			EndIf

			nSeqAtu++
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

			RecLock( "SX3", .T. )
			For nJ := 1 To Len( aSX3[nI] )
				If nJ == nPosOrd  // Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
					Conout("Campo --> " + AllToChar(aEstrut[nJ][1]))
				ElseIf aEstrut[nJ][2] > 0
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

			AutoGrLog( STR0064 + aSX3[nI][nPosCpo] ) //"Criado campo "

		EndIf

		oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

	Next nI

	AutoGrLog( CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


Static Function FSAtuSIX(cLfAlias)
	Local aEstrut   := {}
	Local aSIX      := {}
	Local lAlt      := .F.
	Local lDelInd   := .F.
	Local nI        := 0
	Local nJ        := 0

	AutoGrLog( STR0055 + " SIX" + CRLF ) //"Ínicio da Atualização"

	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
				"DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

	//
	// Tabela YA0
	//
	aAdd( aSIX, { ;
		cLfAlias																	, ; //INDICE
		'1'																		, ; //ORDEM
		right(cLfAlias,2) +'_FILIAL+'+right(cLfAlias,2) +'_NUM+'+right(cLfAlias,2) +'_PARCELA+'+right(cLfAlias,2) +'_FORNECE+'+right(cLfAlias,2) +'_LOJA+'+right(cLfAlias,2) +'_HORAALT'								                    , ; //CHAVE
		"Funcao"											                    , ; //DESCRICAO
		"Funcao"											                    , ; //DESCSPA
		"Funcao"											                    , ; //DESCENG
		'U'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ

	//
	// Tabela YA2
	//
	//
	// Atualizando dicionário
	//
	oProcess:SetRegua2( Len( aSIX ) )

	dbSelectArea( "SIX" )
	SIX->( dbSetOrder( 1 ) )

	For nI := 1 To Len( aSIX )
		lAlt    := .F.
		lDelInd := .F.

		If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
			AutoGrLog( STR0083 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Índice criado "
		Else
			lAlt := .T.
			aAdd( aArqUpd, aSIX[nI][1] )
			If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
				StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
				AutoGrLog( STR0143 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Chave do índice alterado "
				lDelInd := .T. // Se for alteração precisa apagar o indice do banco
			EndIf
		EndIf

		RecLock( "SIX", !lAlt )
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		MsUnLock()

		dbCommit()

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
		EndIf

		oProcess:IncRegua2( STR0085 ) //"Atualizando índices..."

	Next nI

	AutoGrLog( CRLF + STR0060 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL