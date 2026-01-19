#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB107FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  20/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ImportVisitInstance - importacao de visitas dos vendedores  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB107FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportVisitInstance_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdVisitInstance:= ""
Local cdVisitType:= ""
Local cdRegion:= ""
Local cdStore:= ""
Local cdCancelationReason:= ""
Local cdCreationReason:= ""
Local dtPlannedStart:= ""
Local dtPlannedEnd:= ""
Local cdStatus:= ""
Local nrSequence:= ""
Local dsComments:= ""
Local flHighImportance:= ""
Local Flexi1:= ""
Local Flexi2:= ""
Local cVisitInstance:= ""	//uso esta variavel para evitar que gere rotas repetidas

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00'
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	//envio as visitas do dia
	cQuery:= " SELECT * "
	cQuery+= " FROM "+RetSqlName("DA7")+" DA7, "+RetSqlName("SA1")+" SA1 "
   cQuery+= " WHERE DA7_CLIENT = A1_COD AND "
   cQuery+= "       DA7_LOJA = A1_LOJA AND "
   cQuery+= "       A1_MSBLQL = '2' AND "
   cQuery+= "       SA1.D_E_L_E_T_='' AND "
   cQuery+= "       SUBSTRING(RTRIM(LTRIM(DA7_ROTA)), 4, 1) = '"+cValToChar(GetDiaSemana(_dDataBase))+"' AND "
	cQuery+= "       "+RetSqlCond("DA7")+" AND " 
	cQuery+= "       "+RetSqlCond("SA1")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		cdVisitInstance:= Alltrim(&(cAli)->(DA7_PERCUR))+Alltrim(&(cAli)->(DA7_SEQUEN))+DtoS(_dDataBase)+Chr(9)
		cdVisitType:= "PLAN"+Chr(9)
		cdRegion:= Left(Alltrim(&(cAli)->(DA7_ROTA)), 3)+Chr(9)
		cdStore:= Alltrim(&(cAli)->(DA7_CLIENTE))+Chr(9)
		cdCancelationReason:= ""+Chr(9)
		cdCreationReason:= ""+Chr(9)
		dtPlannedStart:= Left(DtoS(_dDataBase), 4)+"-"+SubStr(DtoS(_dDataBase), 5, 2)+"-"+Right(DtoS(_dDataBase), 2)+Chr(9)
		dtPlannedEnd:= Left(DtoS(_dDataBase), 4)+"-"+SubStr(DtoS(_dDataBase), 5, 2)+"-"+Right(DtoS(_dDataBase), 2)+Chr(9)
		cdStatus:= "FINAL"+Chr(9)
		nrSequence:= &(cAli)->(DA7_SEQUEN)+Chr(9)
		dsComments:= ""+Chr(9)
		flHighImportance:= ""+Chr(9)
		Flexi1:= ""+Chr(9)
		Flexi2:= ""+Chr(9)
		cLinha:= cdVisitInstance+cdVisitType+cdRegion+cdStore+cdCancelationReason+cdCreationReason+dtPlannedStart+dtPlannedEnd+cdStatus+nrSequence+dsComments+flHighImportance+Flexi1+Flexi2
		
		//trato para que nao gere rotas repetidas
		cVisitInstance+= cdVisitInstance+"|"
		
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	&(cAli)->(dbCloseArea())
	
	//busco as vendas do dia e verifico se na data da visita existia rota
	cQuery:= " SELECT * "
	cQuery+= " FROM "+RetSqlName("SF2")+" SF2 "
	cQuery+= " WHERE F2_EMISSAO BETWEEN '"+DtoS(_dDataBase)+"' AND '"+DtoS(_dDataBase)+"' AND "
	//cQuery+= "       F2_DDTVISI BETWEEN '"+DtoS(_dDataBase)+"' AND '"+DtoS(_dDataBase)+"' AND "  //Solicitado pelo Gabriel nas férias do Diogo, só pode gerar as visitas do dia.
	cQuery+= "       F2_DDTVISI <> '' AND "
	cQuery+= "     "+RetSqlCond("SF2")

	cQuery+= " UNION ALL "

	cQuery+= " SELECT SF2.* "
	cQuery+= " FROM "+RetSqlName("SF2")+" SF2, " +RetSqlName("SFT")+" SFT "
   cQuery+= " WHERE FT_EMISSAO BETWEEN '"+DtoS(_dDataBase)+"' AND '"+DtoS(_dDataBase)+"'"
	cQuery+= "   AND SFT.D_E_L_E_T_ ='' "
	cQuery+= "   AND SF2.D_E_L_E_T_ ='' "
	cQuery+= "   AND FT_TIPO ='D' "
	cQuery+= "   AND FT_SERIE = F2_SERIE "
	cQuery+= "   AND FT_NFORI = F2_DOC AND "
	
	cQuery+= "     "+RetSqlCond("SF2")

	
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		//verifico se a visita foi planejada ou nao
		//If Empty(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI))))
			//se nao planejada	
			
			dbSelectArea("DA7")
			dbSetOrder(2)
			dbSeek(xFilial("DA7")+&(cAli)->(F2_CLIENTE)+&(cAli)->(F2_LOJA))
			
			//verifica se ja nao foi gerado um numero de rota com o mesmo codigo
			If Found()
			
				//faco a gravacao da visita gerada no cabecalho da NF
				//06/12/2012
				//dbSelectArea("SF2")
				//dbSetOrder(1)
				//dbSeek(xFilial("SF2")+&(cAli)->(F2_DOC)+&(cAli)->(F2_SERIE))
				//If Found()
				//	RecLock("SF2", .F.)
				//	SF2->F2_DVISITA:= Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_DDTVISI)
				//	MsUnLock()
				//EndIf
			
			 	If !Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_DDTVISI) $ cVisitInstance
				
					If Empty(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI))))
						//cdVisitInstance:= Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_DDTVISI)+Chr(9)
						cdVisitInstance:= Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_EMISSAO)+Chr(9)
						
						cdVisitType:= "NPLAN"+Chr(9)
					Else
						cdVisitInstance:= GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI)))+Chr(9)
						//cdVisitInstance:= GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_EMISSAO)))+Chr(9)
						cdVisitType:= "PLAN"+Chr(9)
					EndIf

					//faco a gravacao da visita gerada no cabecalho da NF
					//15/03/2012
					if !Empty(cdVisitInstance) //20130513 - se estiver em branco, quer dizer que nao foi encontrada a visita, e nem entra no loop abaixo
						dbSelectArea("SF2")
						dbSetOrder(1)
						dbSeek(xFilial("SF2")+&(cAli)->(F2_DOC)+&(cAli)->(F2_SERIE))
						If Found()
							RecLock("SF2", .F.)
							SF2->F2_DVISITA:= cdVisitInstance//Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_DDTVISI)
							MsUnLock()
						EndIf
					EndIf	
					//tratamento para nao gravar visitas repetidas
					If !cdVisitInstance $ cVisitInstance
					
						cdRegion:= Left(Alltrim(DA7->DA7_ROTA), 3)+Chr(9)
						cdStore:= Alltrim(DA7->DA7_CLIENTE)+Chr(9)
						cdCancelationReason:= ""+Chr(9)
						cdCreationReason:= ""+Chr(9)
						//dtPlannedStart:= Left(&(cAli)->(F2_DDTVISI), 4)+"-"+SubStr(&(cAli)->(F2_DDTVISI), 5, 2)+"-"+Right(&(cAli)->(F2_DDTVISI), 2)+Chr(9)
						//dtPlannedEnd:= Left(&(cAli)->(F2_DDTVISI), 4)+"-"+SubStr(&(cAli)->(F2_DDTVISI), 5, 2)+"-"+Right(&(cAli)->(F2_DDTVISI), 2)+Chr(9)

						//20210825
						dtPlannedStart:= Left(&(cAli)->(F2_EMISSAO), 4)+"-"+SubStr(&(cAli)->(F2_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(F2_EMISSAO), 2)+Chr(9)
						dtPlannedEnd:= Left(&(cAli)->(F2_EMISSAO), 4)+"-"+SubStr(&(cAli)->(F2_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(F2_EMISSAO), 2)+Chr(9)

						cdStatus:= "FINAL"+Chr(9)
						nrSequence:= DA7->DA7_SEQUEN+Chr(9)
						dsComments:= ""+Chr(9)
						flHighImportance:= ""+Chr(9)
						Flexi1:= ""+Chr(9)
						Flexi2:= ""+Chr(9)
						cLinha:= cdVisitInstance+cdVisitType+cdRegion+cdStore+cdCancelationReason+cdCreationReason+dtPlannedStart+dtPlannedEnd+cdStatus+nrSequence+dsComments+flHighImportance+Flexi1+Flexi2
						
						//trato para que nao gere rotas repetidas
						cVisitInstance+= cdVisitInstance+"|"
						
						FWrite(nHandle, cLinha+Chr(13)+Chr(10))
					EndIf
				EndIf
			EndIf
		
		&(cAli)->(dbSkip())
	EndDo
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetSemana ºAutor  ³Ezequiel Pianegonda º Data ³  20/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a semana (zero ou um)                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetSemana(dData)
Local nRet:= 0
/*nRet:= Val(Left(RetSem(dData),2))-IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 0, 1)
nRet:= IIF((nRet%2 == 0),1,0)*/

cSem := retSem(dData)
nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 1, 0)
//nRet := IIF((nSem%2 == 0),1,0)

//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invés de 1.
nRet := nSem%2

nRet := nRet-1

Return nRet

Static Function GetDiaSemana(dData)
Local nRet:= 0

If GetSemana(dData) == 0
	nRet:= Dow(dData)-2
Else
	nRet:= Dow(dData)+3
EndIf

Return nRet

Static Function GetRota(cCli, cLoj, dData)
Local cRota:= ""
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()

cQuery:= " SELECT * "
cQuery+= " FROM "+RetSqlName("DA7")+" DA7 "
cQuery+= " WHERE DA7_CLIENT = '"+cCli+"' AND "
cQuery+= "       DA7_LOJA = '"+cLoj+"' AND "
cQuery+= "       SUBSTRING(DA7_PERCUR, 4, 1) = '"+cValToChar(GetDiaSemana(dData))+"' AND "
cQuery+= "      "+RetSqlCond("DA7")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
cRota:= Alltrim(&(cAli)->(DA7_PERCUR))+Alltrim(&(cAli)->(DA7_SEQUEN))
If !Empty(cRota)
	cRota+= DtoS(dData)
EndIf
&(cAli)->(dbCloseArea())
RestArea(aArea)
Return cRota
