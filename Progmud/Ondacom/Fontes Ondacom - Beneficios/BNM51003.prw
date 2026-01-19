#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE   cEol   Chr(13)+Chr(10)

/*
###################################################################################
##Programa    # BNM51003        |Autor  | Adilson Silva      |Data | 12/04/2023  ##
###################################################################################
##Desc.       # Ponto de Entrada Para Gerar o Pagamento de Valores Adicionais    ##
##            # nas Férias                                                       ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

User Function BNM51003()

Local aOldAtu := {}
Local dDtBase := Ctod("")
Local cTpBen  := ParamIxb[1]
Local cCodBen := ParamIxb[2]
Local aTabela := aClone(ParamIxb[3])
Local nPos    := 0
Local nRet    := 0

If cTpBen $ "34"      // Refeição e Alimentação
   // Se Tiver Gratificação Procura as Férias no Mês. O Sinticado Já Está Posicionado
   If RCE->(RCE_GRBNFS + RCE_GRBNFN) > 0
      dbSelectArea( "SRH" )
      dbSetOrder( 2 )         // RH_FILIAL+RH_MAT+DTOS(RH_DATAINI)
      // Procura Pelas Férias Iniciando no Mês
      If dbSeek( SRA->(RA_FILIAL + RA_MAT) + MesAno(dDtRef) )
         dDtBase := SRH->RH_DATABAS
         dbSetOrder( 1 )         // RH_FILIAL+RH_MAT+DTOS(RH_DATABAS)+DTOS(RH_DATAINI)
         // Se Encontrou Verifica se é a Primeira Férias do Período (Somente Paga a Gratificação se For a Primeira)
         If dbSeek( SRA->(RA_FILIAL + RA_MAT) + Dtos(dDtBase) )
            If MesAno(SRH->RH_DATAINI) == MesAno(dDtRef)
               nRet := If(SRA->RA_MENSIND == "1", RCE->RCE_GRBNFS, RCE->RCE_GRBNFN)
            EndIf
         EndIf
      Else
         // Procura Pela Programação de Férias
         dbSelectArea( "SRF" )
         dbSetOrder( 1 )   // RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
         dbSeek( SRA->(RA_FILIAL + RA_MAT) )
         Do While !Eof() .And. SRF->(RF_FILIAL + RF_MAT) == SRA->(RA_FILIAL + RA_MAT)
            If SRF->RF_STATUS == "1"   // Período Aqauisitivo Ativo
               If !Empty(SRF->RF_DATAINI) .And. MesAno(SRF->RF_DATAINI) == MesAno(dDtRef)
                  nRet := If(SRA->RA_MENSIND == "1", RCE->RCE_GRBNFS, RCE->RCE_GRBNFN)
               EndIf
               Exit
            EndIf

            dbSkip()
         EndDo
      EndIf
   EndIf
EndIf

If nRet > 0
   // Procura Pela Definição do Beneficio
   nPos := aScan(aTabela,{|x| x[1]==cTpBen .And. x[2]==cCodBen})

   If ( SRA->RA_CATFUNC $ "EG" .Or. SRA->RA_TIPOADM $ "3A,3B,3C" )
      // Estagiárias e Menores Aprendizes Têm Direito a Metade do Benefício
      nRet := Round(nRet * 0.50, 2)
   ElseIf nPos > 0
      // Se Tiver o Número 2 na Descrição do Benefício Calcula Metade do Valor (DEFINICAO DO CLIENTE)
      If "2" $ aTabela[nPos,3]
         nRet := Round(nRet * 0.50, 2)
      EndIf
   EndIf
EndIf

RESTAREA( aOldAtu )

Return( nRet )
