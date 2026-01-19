#Include 'Protheus.ch'
/*/{Protheus.doc} SF2520E
Ponto de entrada antes da exclusao da NF de saida.
@since 19/12/2016
@version 1.0
/*/
// MACHADO 27/05/21
User Function SF2520E()
   Private basekeep:=""
    If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
       basekeep := "KEEP_MEDLIVE.."
    else
       basekeep := "KEEP_MEDLIVE_TESTES.."
    endif  
   
	//habilita registro da tabela de integracao do SPARK para faturar novamente.
	nStatus :=  TCSQLExec("UPDATE "+basekeep+"integracao_spark_retornos SET ret_protheus =  null,notafiscal= null,serie=null,upd_spark=null where notafiscal = '"+;
	alltrim(SF2->F2_DOC) + "' ") //AND serie = '"+alltrim(SF2->F2_SERIE)+"' ")


	if (nStatus < 0)
		//conout("TCSQLError() " + TCSQLError())
	endif
	fTracker()
Return


//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?//?hamada da funcao fTracker()          	     ?//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
Static function fTracker()
	Local aDados := {}


	if GetMV("FB_ATTRACK") == "S"





		DbSelectArea("SD2")
		DbSetOrder(3)
		DbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE, .f. )
		Do 	while SD2->D2_DOC + SD2->D2_SERIE == SF2->F2_DOC  + SF2->F2_SERIE .and. SD2->(!EOF())

			dbselectarea("SC5")
			SC5->(dbSetOrder(1))
			SC5->( MsSeek(xFilial("SC5") + SD2->D2_PEDIDO) )

			dbselectarea("SC6")
			SC6->(dbSetOrder(1))
			SC6->( MsSeek(xFilial("SC6") + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
			While !SC6->(EoF()) .AND. xFilial("SC6") + SD2->D2_PEDIDO + SD2->D2_ITEMPV  == SC6->(C6_FILIAL+C6_NUM+C6_ITEM)
				aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", SF2->F2_DOC, SF2->F2_SERIE, SC6->C6_QTDVEN, "Cancelamento de NF", CUSERNAME, dDatabase, time() })
				SC6->(dbSkip())
			EndDo

			if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
				u_FB212FAT(aDados)
			endif

			SD2->(DbSkip())
		Enddo

	endif

return
