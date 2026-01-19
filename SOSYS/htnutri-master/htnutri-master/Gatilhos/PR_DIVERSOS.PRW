//{HT} ================================================================================
//{HT} 000062 = user function ponto(pProc)
//{HT} 000082 = User Function IniTab(cTab, cCampo, cValor)
//{HT} 000106 = User Function PMPos(pAlias, pOrdem, pAlvo, pRetorno)
//{HT} 000121 = User Function pic999(pPar,pCamp)
//{HT} 000151 = user function assoc(Cpcp, Apky, Aprt, Vpou)
//{HT} 000184 = user function PmSoNum(dado)
//{HT} 000209 = user function trunc(px)
//{HT} 000253 = user function pmsaldo
//{HT} 000267 = User function EtiPrt
//{HT} 000300 = Static Function EtiPrI(psent)
//{HT} 000343 = Static function EtiPrM(pCod)
//{HT} 000371 = User Function C(nTam)
//{HT} 000401 = USER FUNCTION SQL(pcAlias, pcCampos, pcAlvo, paRet)
//{HT} 000441 = static function pretty(pstr)
//{HT} 000475 = user function denovo
//{HT} 000482 = User Function SPFCLOSEX()
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "fileio.ch"
#INCLUDE "FWPrintSetup.ch"                         
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"
//*****************************************************************
user function ponto(pProc)
   //=====================================================//
   //NOMEAR: PR_DIVERSOS.PRW
   //NOMEFU: PONTO
   //INICIO: 00/00/00
   //APL001: identifica pontos de entrada conforme forem chamados.
   //CHM001: no inicio de cada ponto de entrada
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   //descomente aS linhaS abaixo, compile e execute normalmente.
   //Local cUserId  :=""
   //BEGIN SEQUENCE
   //   cUserId  :=USRRETNAME(RETCODUSR())
   //END SEQUENCE
   //alert(pProc+"-"+cUserId)
return .t.
//******************************************************************//
User Function IniTab
   //=====================================================//
   //NOMEAR: PR_DIVERSOS.PRW
   //NOMEFU: INITAB
   //INICIO: 00/00/00
   //APL001: inicializa uma tabela recém criada pelo SIGACFG
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
	Private cCampo     := Space(10)
	Private cTab       := Space(3)
	Private cValor     := Space(10)
	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oBtn1","oGet1","oGet2","oGet3")
	oDlg1      := MSDialog():New( 092,232,398,632,"Inicializador de Tabelas",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 036,032,{||"Tabela"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2      := TSay():New( 056,032,{||"Campo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay3      := TSay():New( 084,032,{||"Conteudo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oBtn1      := TButton():New( 112,076,"Inicializa!",oDlg1,{||initab2()},037,012,,,,.T.,,"",,,,.F. )
	oGet1      := TGet():New( 032,068,{|u| If(PCount()>0,cTab:=u,cTab)},oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cTab",,)
	oGet2      := TGet():New( 052,068,{|u| If(PCount()>0,cCampo:=u,cCampo)},oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCampo",,)
	oGet3      := TGet():New( 080,068,{|u| If(PCount()>0,cValor:=u,cValor)},oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cValor",,)
	oDlg1:Activate(,,,.T.)
Return
static function IniTab2
   if empty(cTab) .or. empty(cCampo) .or. empty(cValor)
      alert("Use u_initab(cAlias, cCampo, cValor)")
      return .t.
   endif
   begin sequence
	   dbselectarea(cTab)
	   reclock(cTab,.t.)
	   replace &cCampo with cValor
	   msunlock()
   	alert("Ok, tabela inicializada")
   end sequence	
Return
//******************************************************************//
User Function PMPos(pAlias, pOrdem, pAlvo, pRetorno)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: PMPOS
   //INICIO: 00/00/00
   //APL001: substitui o posicione()
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   PmPosRet:=Posicione(pAlias, pOrdem, pAlvo, pRetorno)
Return alltrim(pmPosRet)
//******************************************************************//
User Function pic999(pPar,pCamp)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: PIC999(PPAR,PCAM
   //INICIO: 01/09/2009
   //APL001: valida para que a string contenha somente algarismos numericos.
   //CHM001:
   //DEP001:
   //PAR001: pPar = string   pCamp= nome do campo validado (opcional)
   //ALT001:
   //=====================================================//
   lRet:=.t.
   if pcamp==NIL
      pcamp:=""
   endif
   xPar:=alltrim(pPar)
   FPar:=""
   for i:=1 to len(xPar)
      rPar:=substr(xPar,i,1)
      if rpar$"0123456789"
         fPar+=rPar
      endif
   next
   if len(xpar)<>len(fPar)
      alert(" O Campo "+pcamp+" so permite NUMEROS !")
      lret:=.f.
   endif
return lRet
//******************************************************************//
user function assoc(Cpcp, Apky, Aprt, Vpou)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: ASSOC(CPCP, APKY
   //INICIO: 00/00/00
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001: quais parametros usa
   //PAR001: Cpcp = campo a ser analizado
   //PAR001: Apky = array com chave de busca
   //PAR001: Aprt = array com retorno em caso de chave encontrada
   //PAR001: Vpou = elemento (string ou valor) para retorno em caso de chave nao encontrada
   //ALT001:
   //=====================================================//
   local alvo, cont, posi:=0
   for cont:=1 to len(Apky)
      alvo:=left(Cpcp,len(Apky[CONT]))
      posi:=ascan(aPRT,alvo)
      if posi>0
         exit
      endif
   next
   if posi==0
      if Vpou==NIL
         return ""
      else
         return Vpou
      endif
   endif
return Aprt[posi]
//******************************************************************//
user function PmSoNum(dado)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: PMSONUM(DADO)
   //INICIO: 00/00/00
   //APL001: retira mascaras de strings de numeros
   //APL001: ex: pmsonum("(51) 671-7341") => 516717341
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   if     valtype(dado)=="N";dado:=str(dado,14,2)
   elseif valtype(dado)=="D";dado:=dtoc(dado)
   endif
   dado:=alltrim(dado)
   r   :=""
   for i:=1 to len(dado)
      if substr(dado,i,1)$"0123456789"
         r+=substr(dado,i,1)
      endif
   next
return r
//*************************************************
user function trunc(px)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: TRUNC(PX)
   //INICIO: 00/00/00
   //APL001:  arredonda para 2 decimais com criterio para baixo.
   //APL001:  exemplo trunc(0,025750) => 0,03
   //APL001:          trunc(0,025)    => 0,02
   //APL001:  0-5 pra baixo       6-9 pra cima
   //APL001:  no normal do advpl, o 5 já é pra cima.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   local an[16]
   x:=strtran(str(px,16,6),".","")
   afill(an,0)
   for e:=15 to 1 step -1
      an[e]:=val(substr(x,e,1))
   next
   for e:=15 to 2 step -1
      if an[e]<10 .and. e==11
         exit
      elseif an[e]<10 .and. e==10
         exit
      endif
      if an[e]>5
         an[e-1]:=an[e-1]+1
         an[e]:=0
      elseif an[e]==5
         an[e]:=0
      endif
   next
   x:=""
   for e:=1 to 9
      x+=str(an[e],1,0)
   next
   x+="."
   for e:=10 to 15
      x+=str(an[e],1,0)
   next
return val(x)
//******************************************************************//
user function pmsaldo
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: PMSALDO
   //INICIO: 00/00/00
   //APL001: RETORNA O SALDO DEVEDOR DO FORNECEDOR COMO CLIENTE.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
return posicione("SA1",1,se2->e2_filial+posicione("SA2",1,se2->e2_filial+se2->e2_fornece,"A2_CLIENTE"),"A1_MSALDO")
//*******************************************************************
User function EtiPrt
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: ETIPRT
   //INICIO: 00/00/00
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private nulteti    := 0
   Private numeti     := 0
   SetPrvt("oFont1","oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oBtn1","oGet1","oGet2")
   DBSELECTAREA("sa1")
   dbsetorder(1)
   dbgotop()
   nulteti:=sa1->a1_salfin
   oFont1     := TFont():New( "MS Sans Serif",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )
   oDlg1      := MSDialog():New( 088,232,343,547,"oDlg1",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 004,008,{||"GERADOR DE ETIQUETAS DE"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,136,008)
   oSay2      := TSay():New( 032,008,{||"Para impressão em impressoras ZEBRA"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
   oSay3      := TSay():New( 044,008,{||"Etiquetas de 10,5x7,6 cm horizontal."},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,140,008)
   oSay4      := TSay():New( 072,008,{||"Quantidade a Imprimir"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oSay5      := TSay():New( 060,008,{||"Ultima Etiqueta"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 016,004,{||"IDENTIFICAÇÃO DE VISITANTES"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,148,008)
   oBtn1      := TButton():New( 096,052,"IMPRIME",oDlg1,{||EtiPrI(numeti)},037,012,,,,.T.,,"",,,,.F. )
   oGet1      := TGet():New( 060,072,{|u| If(PCount()>0,nulteti:=u,nulteti)},oDlg1,060,008,'9999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nulteti",,)
   oGet2      := TGet():New( 076,072,{|u| If(PCount()>0,numeti:=u,numeti)},oDlg1,060,008,'9999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","numeti",,)
   oDlg1:Activate(,,,.T.)
Return
//******************************************************************//
Static Function EtiPrI(psent)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: ETIPRI(PSENT)
   //INICIO: 00/00/00
   //APL001: IMPRIME ETIQUETAS PARA IDENTIFICACAO DE TERCEIROS.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   //
   Local cPorta   := "LPT1"
   alert("IMPRESSAO NA LPT1")
   ALERT("SE NECESSARIO MAPEIE NET USE LPT1 \\COMPUTADOR\IMPRESSORA /PERSISTENT:YES")
   MSCBPRINTER("S500-8" ,cPorta , , ,.F., , , , , , .T., )
   for e:=1 to psent
      barra:=etiprm(nulteti+e)
      MSCBCHKSTATUS(.F.)
      MSCBBEGIN(1,6,)
      MSCBBOX(30,04,102,75,10)
      //      co li  123456789012345678901234567890123456789012                 alt lar
      MSCBSAY(35,10,"* * * * * * GRUPO HTNUTRI * * * * * * * "  ,"N" ,"0" ,"030,030")
      MSCBSAY(35,15,"IDENTIFICACAO DE PRESTADORES DE SERVICO "  ,"N" ,"0" ,"025,025")
      MSCBSAY(35,25," Apresente esta identificacao ao entrar "  ,"N" ,"0" ,"030,030")
      MSCBSAY(35,30,"e sair da empresa."         ,"N" ,"0" ,"030,030")
      MSCBSAY(40,40,"     Utilize corretamente seu equipamento de","N" ,"0" ,"025,025")
      MSCBSAY(35,45,"seguranca. E proibida a entrada de pessoas :","N" ,"0" ,"025,025")
      MSCBSAY(35,50,"alcoolizadas, de bermudas, chinelos-de-dedo ","N" ,"0" ,"025,025")
      MSCBSAY(35,55,"ou camisa tipo regata."            ,"N" ,"0" ,"025,025")
      MSCBSAYBAR(38, 60, barra , "N", "MB07" ,10,.F.,.T.,.F., ,3 ,1.2, , , , )
      MSCBEND()
   next
   MSCBCLOSEPRINTER()
   DBSELECTAREA("sa1")
   dbsetorder(1)
   dbgotop()
   reclock("sa1",.f.)
   sa1->a1_salfin:=nulteti+psent
   msunlock()
   nulteti:=sa1->a1_salfin
RETURN()
//******************************************************************//
Static function EtiPrM(pCod)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: ETIPRM(PCOD)
   //INICIO:
   //APL001: GERA DIGITO DE CONTROLE PARA CODIGO DE BARRAS COM 10 DÍGITOS. (9+1)
   //CHM001:
   //DEP001:
   //PAR001: PCOD=NUMERO DE 1 A 999,999,999
   //ALT001:
   //=====================================================//
   local x, e, anum, pcods
   pcods :=padl(pcod,9,"0")
   anum :=0
   x  :=5
   for e:=1 to 9
      anum+=(val(substr(pcods,e,1)))*x
      x+=1
      if x>7
         x:=2
      endif
   next
   anum:=mod(anum,11)
   if anum>9
      anum:=0
   endif
return pcods+str(anum,1,0)
//******************************************************************//
User Function C(nTam)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: C(NTAM)
   //INICIO: 24/10/08
   //APL001: manter o Layout independente da resolucao horizontal do Monitor do Usuario.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nHRes := oMainWnd:nClientWidth // Resolucao horizontal do monitor
   If nHRes == 640 // Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
      nTam *= 0.8
   ElseIf (nHRes == 798).Or.(nHRes == 800) // Resolucao 800x600
      nTam *= 1
   Else // Resolucao 1024x768 e acima
      nTam *= 1.28
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Tratamento para tema "Flat"³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If "MP8" $ oApp:cVersion
      If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
         nTam *= 0.90
      EndIf
   EndIf
Return Int(nTam)
//******************************************************************//
USER FUNCTION SQL(pcAlias, pcCampos, pcAlvo, paRet)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: SQL
   //INICIO: 00/00/00
   //APL001: realiza um seek sem indice e retorna um valor
   //APL002: exemplo : SQL("CC2" , "CC2_EST+CC2_MUN" ,A1_EST+A1_MUN , {"CC2_CODMUN"}) ou
   //APL003: SQL("CC2" , "CC2_EST+CC2_MUN" ,A1_EST+A1_MUN , {"CC2_EST","CC2_CODMUN"})
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local cstring:="SELECT "
   local i:=0
   local sqlarea:=getarea()
   FOR i:=1 to len(paret)
      cstring:=cstring+paret[i]
      if i<len(paret)
         cstring:=cstring+", "
      endif
   next
   if len(pcalias)==3
      cstring:=cstring+" FROM "+pcalias+"010 WHERE D_E_L_E_T_=' ' AND "+pcCampos+"='"+pcAlvo+"' "
   else
      cstring:=cstring+" FROM "+pcalias+" WHERE D_E_L_E_T_=' ' AND "+pcCampos+"='"+pcAlvo+"' "
   endif
   cQuery := ChangeQuery(cString)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.T.,.T.)
   dbgotop()
   Retorno:={}
   for i:=1 to len(paret)
      aadd(retorno,&("SQL->"+paret[i]))
   next
   dbselectarea("SQL")
   dbclosearea()
   restarea(sqlarea)
return retorno
//******************************************************************//
static function pretty(pstr)
   //=====================================================//
   //NOMEAR: USOGERAL.PRW
   //NOMEFU: PRETTY
   //INICIO: 02/01/2012
   //APL001: Retorna um string com a primeira letra maiúscula em cada palavra e demais minusculas
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local mystr :=lower(alltrim(pstr))
   local myret :=upper(left(mystr,1))
   local cont :=0
   local mychar:=""
   local lup :=.f.
   mystr:=strtran(mystr,"  "," ") // elimina espaços duplos se houverem
   mystr:=alltrim(mystr)
   for cont:=2 to len(mystr)
      mychar:=substr(mystr,cont,1)
      if mychar==" "
         myret+=mychar
         lup:=.t.  // o proximo será maiusculo
      else
         if lup
            lup:=.f.
            myret+=upper(mychar)
         else
            myret+=mychar
         endif
      endif
   next
return MYRET
//******************************************************************//
user function denovo
   // Aviso para Mara-RH para qnão escolher o espelho do ponto errado
   // machado/vilmar 03/01/14
   alert("De novo ?")
return .t.
//******************************************************************//
User Function SPFCLOSEX()
   // para recuperar a senha do Admin
   // 01. Renomear seu arquivo de senha sigapss e abrir sistema para ser recriado com user => admin e senha => em branco.
   // 02. Abrir SIGACFG e ir no formulas.
   // 04. Com formulas aberto, clicar em incluir e digitar a função U_SPFCLOSEX().
   // 05. Sem fechar o formulas, deletar o arquivo sigapss.
   // 06. Com seu arquivo renomeado anteriormente, voltar o nome para o padrão do sistema.
   // 07. Voltar ao SIGACFG, fechar o formulas e ir até o cadastro de usuário.
   // 08. Alterar senha.
   // PS: SIGAPSS fica na pasta /system/ do sistema.
   SPF_CLOSE("SIGAPSS.SPF")
   alert('OK, agora execute o passo 05 e seguintes !')
Return( Nil )
//******************************************************************//
user function htsx1(cperg, aperg)  
   //GRUPO  ,ORDEM  ,PERGUNT,VARIAVL,TIPO   ,TAMANHO,DECIMAL,PRESEL ,GSC    ,VALID  ,VAR01  ,DEF01  ,DEF02  ,DEF03  ,F3      
   //        01      02      03      04      05      06      07      08      09      10      11      12      13      14  
   DbSelectArea("SX1")
   DbSetOrder(1)      
   cPerg:=padr(cPerg,10)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO  := cPerg       
         SX1->X1_ORDEM  := aPerg[nn,01]
         SX1->X1_PERGUNT:= aPerg[nn,02]
         SX1->X1_VARIAVL:= aPerg[nn,03]
         SX1->X1_TIPO   := aPerg[nn,04]
         SX1->X1_TAMANHO:= aPerg[nn,05]
         SX1->X1_DECIMAL:= aPerg[nn,06]
         SX1->X1_PRESEL := aPerg[nn,07]
         SX1->X1_GSC    := aPerg[nn,08]
         SX1->X1_VALID  := aPerg[nn,09]
         SX1->X1_VAR01  := aPerg[nn,10]
         SX1->X1_DEF01  := APERG[nn,11]
         SX1->X1_DEF02  := APERG[nn,12]
         SX1->X1_DEF03  := APERG[nn,13]
         SX1->X1_F3     := aPerg[nn,14]
         MsUnlock()
      End   
   next
return .t.   
//******************************************************************//           
User function hverao
	alert("Função desativada. Ative em PR_DIVERSOS.PRW")
	return .t.
	// seta SPED000->MV_HRVMDFE:=1  - machado - hermes 19/10/17 enquanto a totvs não corrige.
   cQuery := "UPDATE SPED000"
   cQuery += " SET CONTEUDO= '1'"
   cQuery += " WHERE PARAMETRO='MV_HRVMDFE'"
   TcSqlExec(cQuery)
   alert('Horario de verão ativado!')     
   TMSA190()
return .t.
//******************************************************************//           
user function fixcfop  
	alert("Função desativada. Ative em PR_DIVERSOS.PRW")
	return .t.
	// corrige bug que deixa UF em branco nas notas e cfo errada. - Machado/Elton/Martiele - 20/02/18
	// chamado do menu principal fiscal/miscelaneas/
   cQuery:="SELECT F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE "
   cQuery+=" FROM SF1010 WHERE F1_EST='' AND D_E_L_E_T_=' '"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   dbGoTop()
   DO WHILE !EOF()
      DBSELECTAREA("SA2")
      dbsetorder(1)
      dbseek("  "+TMP->F1_FORNECE)
      if found()
         pd:=if(sa2->a2_est=="RS",'1','2')
         //******************************
         dbselectarea("SF3")
         DBSETORDER(5)  // filial+serie+nfiscal+cliefor+loja      
         alvo:=TMP->F1_filial+TMP->F1_serie+TMP->F1_DOC+TMP->F1_FORNECE
         dbseek(alvo)
         do while alvo=sf3->f3_filial+sf3->f3_serie+sf3->f3_nfiscal+sf3->f3_cliefor .and. !eof()
         	reclock("SF3",.f.)
         	sf3->f3_estado:=sa2->a2_est
         	sf3->f3_cfo:=pd+substr(sf3->f3_cfo,2,4)
         	msunlock()
            dbskip()
	      enddo
	      //******************************
         dbselectarea("SF1")
         DBSETORDER(1)  // filial+doc+serie+fornece+loja
         alvo:=TMP->F1_filial+TMP->F1_DOC+TMP->F1_serie+TMP->F1_FORNECE
         dbseek(alvo)
       	reclock("SF1",.f.)
        	sf1->f1_est:=sa2->a2_est
        	msunlock()                      
        	//******************************
         dbselectarea("SD1")
         DBSETORDER(1)  // filial+doc+serie+fornece+loja
         alvo:=TMP->F1_filial+TMP->F1_DOC+TMP->F1_serie+TMP->F1_FORNECE
         dbseek(alvo)
         do while alvo=sd1->d1_filial+sd1->d1_doc+sd1->d1_serie+sd1->d1_fornece .and. !eof()
         	reclock("SD1",.f.)
         	sd1->d1_cf:=pd+substr(sd1->d1_cf,2,4)
         	msunlock()
            dbskip()
	      enddo
         //******************************
         dbselectarea("SFT")
         DBSETORDER(1)  // filial+tipomov+serie+nfiscal+cliefor+loja      
         alvo:=TMP->F1_filial+"E"+TMP->F1_serie+TMP->F1_DOC+TMP->F1_FORNECE
         dbseek(alvo)
         do while alvo=sft->ft_filial+"E"+sft->ft_serie+sft->ft_nfiscal+sft->ft_cliefor .and. !eof()
         	reclock("SFT",.f.)
         	sft->ft_estado:=sa2->a2_est
         	sft->ft_cfop:=pd+substr(sft->ft_cfop,2,4)
         	msunlock()
            dbskip()
	      enddo
	      //******************************
      endif
      dbselectarea("TMP")
      dbskip()
   ENDDO                 
   dbselectarea("TMP")
   dbclosearea()
	alert('feito')
return
//******************************************************************//           
//******************************************************************//           