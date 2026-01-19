#include "rwmake.ch"
#include "Protheus.Ch"
#INCLUDE "TOPCONN.CH"

User Function RH_Geraadto()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01



	If SRA->RA_PROCES = '00005'

			VAL_ADTO:= 	GETMV("MV_GPE001")

			//ALERT( "Log 1 Adiantamento: "+ cValToChar ( VAL_ADTO )+" DIAS TRAB "+cValToChar ( DIASTRAB )+" DIAS TRAB ADIANT "+cValToChar ( DIASTB ) )

			If day(SRA->RA_ADMISSA) > 10 .and. left(dtos(SRA->RA_ADMISSA),6) == left(dtos(ddatabase),6)
				VAL_ADTO:=0
			Endif

			If SRA->RA_SITFOLH =="A" .and. VAL_ADTO > 0
				VAL_ADTO:=0
				tipoAtestado := '|021|'

				dtIniMes := DTOS(FIRSTDAY(DDATABASE))
				dtFimMes := DTOS(LASTDAY(DDATABASE))

				_sQuery := ""
				_sQuery += "SELECT SR8.*"
				_sQuery += " FROM "+RETSQLName("SR8")+" SR8 "
				_sQuery += " LEFT JOIN "+RETSQLName("RCM")+" RCM "
				_sQuery += "        ON R8_TIPOAFA = RCM_TIPO "
				_sQuery += " WHERE SR8.D_E_L_E_T_ <> '*'"
				_sQuery += " AND R8_MAT = '" + SRA->RA_MAT + "'"
				_sQuery += "   AND RCM_CODSEF <> ''  "
				_sQuery += "   AND R8_DATAINI <= '"+dtFimMes+"' "
				_sQuery += "   AND ( R8_DATAFIM = '' OR R8_DATAFIM >= '" + dtIniMes + "' ) "

				tcquery _sQuery new alias _TRB2

				_trb2 -> (dbgoTop ())

				diasAfast := 0
				diasAtestado := 0

				do while !eof()
					r8TipoAfa := _trb2 -> R8_TIPOAFA	
					r8DtIni := _trb2 -> R8_DATAINI
					r8DtFim := _trb2 -> R8_DATAFIM

					if EMPTY(ALLTRIM(r8DtFim))
						r8DtFim = DTOS( Date() )
					endif
					
					if r8DtFim > dtFimMes
						r8DtFim := dtFimMes
					endif

					if r8DtIni < dtIniMes
						r8DtIni := dtIniMes
					endif

					if ( r8TipoAfa $ tipoAtestado )
						diasAtestado := diasAtestado + DateDiffDay( SToD(r8DtIni), SToD(r8DtFim) )
					else
						diasAfast := diasAfast + DateDiffDay( SToD(r8DtIni), SToD(r8DtFim) )
					endif

					_trb2->( dbSkip() )

				Enddo

				_trb2 -> (dbclosearea ())

				//ALERT( "Log 1.2 Adiantamento:  Dias Afastamento: "+ cValToChar (  diasAfast )+" Dias atestado: "+ cValToChar (  diasAtestado ) )

				if ( diasAfast <= 15 )
					VAL_ADTO:= 	GETMV("MV_GPE001")
				Endif

			Endif


            //ALERT( "Log 2 Adiantamento: "+ cValToChar ( VAL_ADTO ) )

			FGeraVerba('025',VAL_ADTO,0.00,CSEMANA, ,"V","A")

			BASE_INI:= (BASE_INI - ((SALARIO * SRA->RA_PERCADT)/100))

	Endif

Return
