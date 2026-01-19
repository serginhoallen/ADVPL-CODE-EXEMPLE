#Include "TOTVS.ch"
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
/*/{Protheus.doc} FntCst
Função para retornar uma tela com um TREE com os patch e updates do RPO.
@type function
@version 1.0
@author Daniel Assis
@since 11/16/2024
@return variant, Nulo
/*/
User Function FntCst()
	Local aFontes := {}
	private bBlkF7 := {|| UsrInf()}
	Private bBlkF8 := {|| LFInfSrv()}
	Private nPosica:=1
	Private mFChave := "strzero(nPosica,6)"
	private oDlgObj
	SetKey(VK_F8, bBlkF8)
	SetKey(VK_F7, bBlkF7 )
	aFontes := GetSrcArray("*.*", 3)
	If len(aFontes) > 0

		oDlgObj:=MSDialog():New( 10,10,600,1000,"RPO - Custom Fontes - |  F8-Server_Info",,,.F.,,,,,,.T.,,,.T. )
		oTree1:=DbTree():New(20,5,250,230,oDlgObj,,,.T.)
		oTree1:AddItem("RPO CUSTOM  - Qtd de.Fontes "+ str(len(aFontes)) +space(70)    				   ,cvaltochar(&mFChave), "FOLDER5" ,,,,1)
		nPosica++
		oTree1:AddTree("Fontes",.T.,"FOLDER5","FOLDER6"   ,,,cvaltochar(&mFChave))
		MsgRun( "Aguarde... Leitura do Custom.", , { || LFCSTM(aFontes)})
		oTree1:EndTree()
		oBtn2      := TButton():New( 08,05,"Sair ",oDlgObj,{||oDlgObj:End()},037,012,,,,.T.,,"",,,,.F. )
		LFPACT()
		oDlgObj:Activate(,,,.T.)
		SetKey(VK_F8, {||})
		SetKey(VK_F7, {||})
	else
		MsgStop("Nenhum fonte encontrado no RPO Custom.")
	Endif
Return

Static function UsrInf()
	Local aVetor:= {}
	Local oDlgMnt,oLbx
	Local aCabLB := {}
	SetKey(VK_F8, {||})
	SetKey(VK_F7, {||})
	aVetor:=GetUserInfoArray() //LFUsrInf()
	aadd(aCabLB,'usuário')
	aadd(aCabLB,'Computer ID')
	aadd(aCabLB,'ID da Thread')
	aadd(aCabLB,'Balance')
	aadd(aCabLB,'Rotina/Função')
	aadd(aCabLB,'Ambiente')
	aadd(aCabLB,'Data/hora')
	aadd(aCabLB,'Ativo (Thread)')
	aadd(aCabLB,'# Instruções')
	aadd(aCabLB,'instruções/sec')
	aadd(aCabLB,'Observações')
	aadd(aCabLB,'Memory(Bytes)')
	aadd(aCabLB,'ID DBAccess')
	aadd(aCabLB,'Id CTree')
	aadd(aCabLB,'Thread Type')
	aadd(aCabLB,'Inactive time')
	Define MSDialog  oDlgMnt Title "" From 0, 0 To 600, 900 Pixel
	oDlgMnt:cToolTip := "Tela da conexões do ambiente atual "+ GetEnvServer()
	oDlgMnt:cTitle   := "Monitor de usuários no Protheus."
//	@ 10, 10 Listbox  oLbx Var  cVar Fields Header 'usuário','Computer ID','ID da Thread','Balance','Rotina/Função','Ambiente','Data/hora','Ativo (Thread)','# Instruções','instruções/sec','Observações','Memory(Bytes)','ID DBAccess','Id CTree','Thread Type','Inactive time'  Size 200, 750 Of oDlgMnt Pixel
	@ 10, 10 Listbox  oLbx Fields Header 'usuário','Computer ID','ID da Thread','Balance','Rotina/Função','Ambiente','Data/hora','Ativo (Thread)','# Instruções','instruções/sec','Observações','Memory(Bytes)','ID DBAccess','Id CTree','Thread Type','Inactive time'  Size 700, 750 Of oDlgMnt Pixel
	oLbx:SetArray(  aVetor )
	oLbx:bLine := {|| { aVetor[oLbx:nAt, 1], aVetor[oLbx:nAt, 2], aVetor[oLbx:nAt, 3], aVetor[oLbx:nAt, 4],aVetor[oLbx:nAt, 5],aVetor[oLbx:nAt, 6],aVetor[oLbx:nAt, 7],aVetor[oLbx:nAt, 8],aVetor[oLbx:nAt, 9],aVetor[oLbx:nAt, 10],aVetor[oLbx:nAt, 11], aVetor[oLbx:nAt, 12], aVetor[oLbx:nAt, 13], aVetor[oLbx:nAt, 14],aVetor[oLbx:nAt, 15],aVetor[oLbx:nAt, 16]}}
	oLbx:lHScroll   := .T. // NoScroll
	@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action  oDlgMnt:End()  Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlgMnt
	Activate MSDialog  oDlgMnt Center
	SetKey(VK_F8, bBlkF8)
	SetKey(VK_F7, bBlkF7 )
return

Static Function LFCSTM(aFnt)
	Local nI
	Local aDatFnt:={}
	Local cTxtVar := ''
	For nI := 1 to len(aFnt)
		nPosica++
		aDatFnt := GetAPOInfo(aFnt[nI])
		cTxtVar:=Padr(aFnt[nI], 20, " ") + ' ' +alltrim(cvaltochar(aDatFnt[4]))+' ('+cvaltochar(aDatFnt[3])+')->Qtd.Linhas_Atv('+cvaltochar(GetLinesProg(aFnt[nI]))+').'
		oTree1:AddTreeItem(cTxtVar, "", , cvaltochar(&mFChave))
	Next
Return




Static function LFInfSrv()
	local aSrvrInfo := GetSrvInfo()
	local cDetails := ""
	local i := 0
	//U_LeefCSS(1)
	cDetails := 'Nome do servidor: ' + aSrvrInfo[01] + chr(13) + chr(10) // 'Nome do servidor' +
	cDetails += 'Sistema Operacional: ' + aSrvrInfo[02] + chr(13) + chr(10) // 'Sistema Operacional' +
	cDetails += 'Informações adicionais do sistema operacional: ' + aSrvrInfo[03] + chr(13) + chr(10) // 'Informações adicionais do sistema operacional' +
	cDetails += 'Memória: ' + aSrvrInfo[04] + chr(13) + chr(10) // 'Memória' +
	cDetails += 'Número de processadores: ' + aSrvrInfo[05] + chr(13) + chr(10) // 'Número de processadores' +
	cDetails += 'Velocidade do processador: ' + aSrvrInfo[06] + chr(13) + chr(10) // 'Velocidade do processador' +
	cDetails += 'Identificação do processador: ' + aSrvrInfo[07] + chr(13) + chr(10) // 'Identificação do processador' +
	cDetails += 'Local do sistema operacional: ' + aSrvrInfo[08] + chr(13) + chr(10) // 'Locale do sistema operacional' +
	cDetails += 'Nome do local do sistema operacional: ' + aSrvrInfo[09] + chr(13) + chr(10) // 'Nome do locale do sistema operacional' +
	cDetails += 'SMBIOS UUID/Host ID: ' + aSrvrInfo[10] + chr(13) + chr(10) // 'SMBIOS UUID/Host ID' +
	for i := 1 to len(aSrvrInfo[11])
		cDetails += " Nome da interface / MAC : " + alltrim(aSrvrInfo[11][i][1])+ ' / '+ aSrvrInfo[11][i][2] + chr(13) + chr(10) // Nome da interface
	next i
	msginfo(cDetails)
	//U_LeefCSS(0)
return


Static Function LFPACT
	Local aData := {}
	Private aDatPat:=array(6)
	Private nNiv :=0
	Private nRaiz := 1
	Private nItem := 0
	Private cPastaFontes := ''
	Private cPastaPatch  := ''
	Private lFistLoop := .T.
	Private cStatusFirst :=''
	Private mcChave:="StrZero(nRaiz, 3)+'.'+StrZero(nItem, 6)"
	Private oTreePct := Nil
	aDatPat[1]:="Nome do patch "
	aDatPat[2]:="Data de geração do patch : "
	aDatPat[3]:="Build de geração do patch : "
	aDatPat[4]:="Data de aplicação do patch : "
	aDatPat[5]:="Build de aplicação do patch : "
	aDatPat[6]:="Número de programas no patch : "
	aData := GetRpoLog()
	cTitTela:="RPO - Analise de Patchs |F8-Server_Info"// |F9-Fontes_Custom|"
	oTreePct:= DbTree():New(,,,,oDlgObj,,,.T.)
	oTreePct:nTop 		:= oTree1:nTop
	oTreePct:nLeft 	:= oTree1:nLeft + oTree1:nWidth  + 10
	oTreePct:nWidth 	:= oTree1:nWidth
	oTreePct:nHeight := oTree1:nHeight
	oTreePct:AddItem("RPO  - Ambiente : "+ alltrim(GetEnvServer()) +space(70)    				   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Versão : "+ alltrim(+cValtoChar(aData[1][1]))+ ' - ' + GetBuild()   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Data   : "+cValtoChar(aData[1][2])   ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	nItem++
	oTreePct:AddItem("Qtd de Pacths :"+cValtoChar(aData[2])      ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	aBkp :=Aclone(aData)
	nLen:= Len(aBkp)
	aDel(aBkp,2)
	aDel(aBkp,1)
	Asize(aBkp,(nLen - 2))
	nLenBkp:=Len(aBkp)
	nNiv:=2
	if nLenBkp > 0
		nRaiz++
		nItem:=0
		cPastaPatch:=&mcChave
		oTreePct:AddTree("Patchs",.T.,"FOLDER5","FOLDER6"   ,,,cPastaPatch)
		MsgRun( "Aguarde... Leitura Detalhada dos Patch's e Fontes.", , { || u_TreeArr(aBkp) })
		oTreePct:Endtree()
	else
		nItem++
		oTreePct:AddItem("NEnhum Pacote Aplicado :" ,cvaltochar(&mcChave), "FOLDER5" ,,,,1)
	endif
return


user Function TreeArr(aArrDad)
	local kk       := 1
	Local cPaiCargo := oTreePct:GetCargo()
	Local cChave:=''
	Local cNiv:=''
	Local lSumRaiz:=.F.
	if lFistLoop
		nItem := 0
		lFistLoop := .F.
		cStatusFirst := cValtoChar(nNiv) + '|' + cPaiCargo + '|' + cValtoChar(nRaiz)+ '|' + iif(ValType(aArrDad[kk]) == 'A', alltrim(cValtoChar( aArrDad[kk,1])) , alltrim(cValtoChar( aArrDad[kk])) )
		conout(cStatusFirst)
	endif
	For kk:=1 to LEn(aArrDad)
		if kk > 30
			EXit
		endif
		cChave:=cvaltochar(&mcChave)
		cNiv:=cValtoChar(nNiv)
		lSumRaiz:=.F.
		if ValType(aArrDad[kk]) == 'A'
			if nNiv == 2
				nNiv++
				nRaiz++
				nItem:=0
				lSumRaiz:=.T.
				cChave:=cvaltochar(&mcChave)
				oTreePct:AddTree(/* + ' - ' + cNiv+' '+cChave */"Pacth : " + aArrDad[kk,1],.T.,"FOLDER5","FOLDER6",,,cChave)
			elseif nNiv == 3  .and. KK ==7
				nNiv++
				nRaiz++
				nItem := 0
				lSumRaiz:=.T.
				cChave:=cvaltochar(&mcChave)
				//Alert("Fontes - Niv= "+cNiv+" cCchave = " + cChave + CRLF + "Macro cChave = " + cvaltochar(&mcChave) )
				oTreePct:AddTree(/* + ' - ' + cNiv+' '+cChave */"Fontes "+" - ",.T.,"FOLDER5","FOLDER6",,,cChave)
				cPastaFontes:=cChave
				nTot:=(Len(aArrDad)-2)
				ListFnt(aArrDad,kk,nTot)
				kk:=nTot
				nNiv--
				nRaiz--
				oTreePct:EndTree()
				exit
//				oTreePct:TreeSeek(cCargoAtu+"."+cSubCargo)
//				oTreePct:Refresh()
//				oTreePct:SetFocus()
			elseif nNiv == 4
			endif
//			oTreePct:AddItem("Tipo->"+ValType(aArrDad[kk]) +"(Pai-"+cPaiCargo+")  Cargo("+ cNCargo + ")  Nivel-" + cValtoChar(nNiv),cNCargo, "FOLDER6",,,,nNiv)
			//oTreePct:TreeSeek(cNCargo)
//			nNiv++
			U_TreeArr(aArrDad[kk])
			//	nNiv--
			if nNiv==2
				oTreePct:EndTree()
			endif
			if lSumRaiz
				nRaiz--
			endif

		elseif ValType(aArrDad[kk]) $ 'CDN'
			if nNiv == 3  .and. kk < 7
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:AddTreeItem(aDatPat[kk]+ ' ' +alltrim(cValtochar(aArrDad[kk])) /* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv<3
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[kk]))/* + ' - ' + cNiv+' '+cChave */, "", , cChave)
			elseif nNiv == 4 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:TreeSeek(cPastaFontes)
				oTreePct:Refresh()
				oTreePct:SetFocus()
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */ , "", , cChave)
			elseif nNiv == 5 .and. kk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				oTreePct:TreeSeek(cPastaFontes)
				oTreePct:Refresh()
				oTreePct:SetFocus()
				oTreePct:AddTreeItem(alltrim(cValtochar(aArrDad[1]))+' '+alltrim(cValtochar(aArrDad[2]))/* + ' - ' + cNiv+' '+cChave */, "", ,cChave)
			endif
		endif
	NExt
	nNiv--
	if nNiv == 2
//		oTreePct:EndTree()
//		oTreePct:TreeSeek(cPastaPatch) // Retorna ao primeiro n¬ßvel
	endif
REturn

static Function ListFnt(aArrayF,nIni,nFim)
	Local lk:=1
	Local cChave :=''
	Local cNiv := ''
	Default nIni := 1
	Default nFim := len(aArrayF)
	For lk:=nIni to nFim
		if ValType(aArrayF[lk]) == 'A'
			ListFnt(aArrayF[lk])
		else
			if lk == 2
				nItem++
				cChave:=cvaltochar(&mcChave)
				cNiv:=cValtoChar(nNiv)
				oTreePct:AddTreeItem(/* + ' - ' + cNiv+' '+cChave */alltrim(cValtochar(aArrayF[1]))+' '+alltrim(cValtochar(aArrayF[2])), "", , cChave)
			endif
		endif
	Next
Return


User Function LFUsrInf(aServers,cEnv)
	local oSrv     := nil
	local aUsers        := {}
	local nIdx          := 0
	local aTmp          := {}
	Default aServers    := {"127.0.0.1", 1234}
	Default cEnv        := GetEnvServer()
// neste caso, quero apenas o balance, que me retorna todos os slaves conectados.
// aadd(aServers, {"192.100.100.5", 1234})
// voce pode também adicionar outros servers fora do balance, como servers de web ou workflows.
//aadd(aServers, {"127.0.0.1", 7001})
//aadd(aServers, {"127.0.0.1", 7002})
// etc [...]
	if aServers[1,1] == "127.0.0.1" .and.  aServers[1,2]  == 1234
		aUsers:= GetUserInfoArray()
	else
		For nIdx       := 1 to len(aServers)
			// conecta no slave via rpc
			oSrv           := rpcconnect(aServers[nIdx,1], aServers[nIdx,2], cEnv, "01", "01")
			if valtype(oSrv) == "O"
				oSrv:callproc("RPCSetType", 3)
				// chama a funcao remotamente no server, retornando a lista de usuarios conectados
				aTmp           := oSrv:callproc("GetUserInfoArray")
				aadd(aUsers  , aclone(aTmp))
				aTmp           := nil
				// limpa o ambiente
				oSrv:callproc("RpcClearEnv")
				// fecha a conexao
				rpcdisconnect(oSrv)
			else
				return "Falha ao obter a lista de usuarios."
			endif
		Next nIdx
	endif
// varinfo("usr",aUsers)
Return(aUsers)

/*/{Protheus.doc} CFG10EGR
O ponto de entrada CFG10EGR permite outros tratamentos específicos no momento da gravação de inclusão/alteração/exclusão dos parâmetros (SX6). O ponto de entrada é disparado após confirmar a tela de edição do parâmetro. Programa Fonte APCFG10E.PRW /b Sintaxe CFG10EGR - Tratamentos específicos no momento da gravação dos parâmetros. ( < ParamIXB> )
@type function
@version 1.0
@author Daniel Assis
@since 10/27/2023
/*/
User Function CFG10EGR()
	Local cCodUser   := ParamIXB[1] //Codigo do Usuario
	Local cNomeUser  := ParamIXB[2] //Nome do Usuario
	Local cOperacao  := ParamIXB[3] //Operacao ("3"=Inclusao; "4"=Alteracao; "5"=Exclusao)
	Local cParametro := ParamIXB[4] //Parametro
	Local aAlter     := ParamIXB[5] //Array bi-dimensional contendo as alteracoes realizadas
//Estrutura do array "aAlter"
// * Obs.: Cada linha do array se refere a um determinado conteudo que sofreu alteracao
//aAlter[Linha][01]: Campo alterado
//aAlter[Linha][02]: Valor anterior
//aAlter[Linha][03]: Valor atual alterado
// [ codigo com tratamentos aqui... ]
Return Nil





//   TCSqlToArr( < cQuery >, < aResult >, [ aBinds ], [ aSetFields ], [ aQryStru ] )
//   Parâmetros
//   cQuery	caractere	String contendo a query a ser executada.	X	
//   aResult	vetor	Array multi-dimensional vazio, informado por referencia, onde serão alimentados os resultados.	X	
//   aBinds	vetor	Array opcional, com os valores para bind na query original -- somente deve ser informado caso a query utilize marcadores de parâmetro "?"	
//   
//   aSetFields	vetor	Array multi-dimensional opcional, com os valores dos campos de tratamento de tipo diferenciado de retorno -- equivalente ao uso da função TCSetField() após abrir uma Query.	
//   
//   aQryStru	vetor	Array multi-dimensional opcional, para ser alimentado com a estrutura de campos retornada pela query -- equivalente ao uso da função DbStruct() em um alias de Query.	
//   
//   Retorno
//   nRet	numérico	0 (zero) em caso de sucesso, ou um numero negativo em caso de falha. Detalhes da falha podem ser obtidos com a função TCSqlError().
//   Observações
//   Atenção
//   
//   Esta função está disponivel em builds de Totvs Application Server iguais ou superiores a 20.3.1.0, e requer um DBACcess atualizado, com build igual ou superior a 22.1.1.0
//   
//   Exemplos
//    USER FUNCTION TEST()
//    Local cQuery := "SELECT R_E_C_N_O_ AS RECNO, A1_ULTVIS FROM SA1010 WHERE A1_FILIAL = ? AND A1_COD = ? AND A1_LOJA = ? ORDER BY 1"
//    Local aReturn := {}
//    Local aBinds := {}
//    Local aSetFields := {}
//    
//    aadd(aBinds,"01") // Filial
//    aadd(aBinds,"000001") // Codigo
//    aadd(aBinds,"1") // Loja
//    
//    // Ajustes de tratamento de retorno
//    aadd(aSetFields,{"RECNO","N",16,0})
//    aadd(aSetFields,{"A1_ULTVIS","D",8,0})
//    
//    nRet := TCSqlToArr(cQuery,@aReturn,aBinds,aSetFields)
//    
//    If nRet < 0
//      MSgStop(tcsqlerror(),"Falha ao executar a Query")
//    Else
//      VarInfo("aReturn",aReturn)
//      MsgInfo("Verifique os valores retornados no console","Ok")
//    Endif
//    
//    RETURN


/*/{Protheus.doc} LFRETAUD
Rotina para executar a leitura do Audit log do rotheus, 
@type function
@version 1.0
@author Daniel Assis
@since 11/22/2023
@param cTab, character, Alias da Tabela a ser analisada
@param cBaseExt, character, Base de DAdos no mesmo server em caso do audittral estar instalado em outra base.
@param nOper, numeric, Codigo da Operação onde 1=Inclusão , 2-Alteração 3-Exclusão 
@return variant, Array contendo o movimento da tabela 
/*/
User function LFRETAUD(cTab,cBaseExt,nOper)
	Local cExtAud	:= "_TTAT_LOG"
	Local cDBTAB	:= ''
	Local cTabEmp := ''

	Default cTab 	:= "SA1"
	Default BaseExt	:= ""
	Default nOper	:= 2
	DEfault cWhere  := ''
	Default cCampo  := ''
	cTabEmp :=  RetSQLName(cTab)
	cDBTAB	:= iif(empty(BaseExt),cTabEmp+cExtAud,BaseExt+'.dbo.'+cTabEmp+cExtAud)

	cQRYTMP:=" SELECT '02-ALTERACAO' OPER,  "
	cQRYTMP+=" TMPALIA.TTAT_OPERATI,  "
	cQRYTMP+=" TMPALIA.TTAT_RECNO,  "
	cQRYTMP+=" TMPALIA.TTAT_FIELD,  "
	cQRYTMP+=" TMPALIA.TTAT_COLD,  "
	cQRYTMP+=" TMPALIA.TTAT_CNEW,  "
	cQRYTMP+=" TMPALIA.TTAT_USER,  "
	cQRYTMP+=" TMPALIA.TTAT_PROGRAM,  "
	cQRYTMP+=" TMPALIA.TTAT_DELET,  "
	cQRYTMP+=" TO_CHAR(TMPALIA.TTAT_DTIME, 'DD-MON-YYYY HH24:MI:SSxFF') TTAT_DTIME  "
	cQRYTMP+=" FROM "+cDBTAB+" TMPALIA  "
	cQRYTMP+=" WHERE "
	if nOper == 2
		cQRYTMP+=" TMPALIA.TTAT_COLD is not null  "
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW is not null  "
		cQRYTMP+=" AND TMPALIA.TTAT_COLD <> TMPALIA.TTAT_CNEW  "
	elseif nOper == 1
		cQRYTMP+=" TMPALIA.TTAT_COLD is null  "
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW is not null  "
	endif
	if !(Empty(cCampo))
		cQRYTMP+=" AND TMPALIA.TTAT_FIELD = '"+cCAMPO+"'  "
	endif
	if !(Empty(cWhere))
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW = 'L'  "
		cQRYTMP+=" AND TMPALIA.TTAT_FIELD NOT IN ('CP_OK')  "
	endif
	cQRYTMP+=" AND TMPALIA.TTAT_DTIME >= '"+dtos(dDataIni)+"'  "
	TCQUERY cQRYTMP NEW ALIAS 'TMPTRB'
	(TMPTRB)->(dbgotop())
	if !((TMPTRB)->(eof()))
		do while !((TMPTRB)->(eof()))
			aadd(aRetorno,{;
				(TMPTRB)->(OPER),;
				(TMPTRB)->(TTAT_OPERATI),;
				(TMPTRB)->(TTAT_RECNO),;
				(TMPTRB)->(TTAT_FIELD),;
				(TMPTRB)->(TTAT_COLD),;
				(TMPTRB)->(TTAT_CNEW),;
				(TMPTRB)->(TTAT_USER),;
				(TMPTRB)->(TTAT_PROGRAM),;
				(TMPTRB)->(TTAT_DELET),;
				(TMPTRB)->(TTAT_DTIME)})
			(TMPTRB)->(DbSkip)
		enddo
	endif
	(TMPTRB)->(dbclosearea())
return(aRetorno)
