#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PNM090END  ºAutor ³ Diego Bueno        º Data ³  10/1/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos o fechamento do Ponto.                ±±
±±º          ³ Utilizado para gravar a escala especifica da Concebra.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PNM090END
Local aArea    := GetArea()
Local aAreaSRA := SRA->( GetArea() )
Local aAreaSPF := SRF->( GetArea() )

	Processa( {|| AtualizaSPF() }, "Aguarde...", "Atualizando Escala Específica da Concebra nos histórico de Troca de Turno...",.F.)

RestArea(aAreaSRA)
RestArea(aAreaSPF)
RestArea(aArea)
Return NIl


Static Function AtualizaSPF()
Local cFilDe 	  := mv_par01
Local cFilAte	  := mv_par02
Local dNextPerIni := ( dPerFim + 1 )

	DbSelectArea("SPF")
	SPF->(DbSetOrder(1)) //PF_FILIAL+PF_MAT+DTOS(PF_DATA)
	
	DbSelectArea("SRA")
	SRA->(DbSetOrder(1))

	ProcRegua(SRA->(Reccount()) )

	if SRA->(DbSeek(mv_par01))

		While !SRA->(EOF()) .And. SRA->RA_FILIAL <= cFilAte

			If ! Empty(SRA->RA_XESCALA)

				IncProc("Processando matrícula: " + SRA->RA_FILIAL + "-" + SRA->RA_MAT)
	
				dNextTroca	:= Max( dNextPerIni , SRA->RA_ADMISSA )
				cNextPer	:= Dtos( dNextTroca )
				If SPF->( DbSeek( ( SRA->RA_FILIAL + SRA->RA_MAT + cNextPer ) , .F. ) )
					
					Reclock("SPF",.F.)
					
						if Empty(SPF->PF_ESCALAD)
							SPF->PF_ESCALAD := SRA->RA_XESCALA
						endif
						if Empty(SPF->PF_ESCALAP)
							SPF->PF_ESCALAP := SRA->RA_XESCALA
						endif
						
					MsUnlock()
					
				endif
			
			endif
			
			SRA->(DbSkip())
		End

	Endif

Return NIL
