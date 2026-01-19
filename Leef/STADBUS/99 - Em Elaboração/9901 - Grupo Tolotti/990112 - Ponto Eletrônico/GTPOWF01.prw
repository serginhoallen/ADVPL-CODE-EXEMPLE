#include "totvs.ch"
#include "protheus.ch"
#Include "TopConn.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGTPOWF01     บ Autor ณ DARIO JR	       บ Data ณ	  03/06/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณWorkflow Personalizado para envio de e-mail de relat๓rios	  บฑฑ 
ฑฑ?       	                                         	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data	   ณManutencao Efetuada                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบ          ณ  /  /   ณ                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
/*/{Protheus.doc} GTPOWF01
Workflow Personalizado para envio de e-mail de relat๓rios
@type function
@author DARIO JR
@since 03/06/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
USER FUNCTION	GTPOWF01(cFunction)
Do Case
/*********************************************************************************************************************/
	/*	01	WORKFLOW PARA ENVIO DE MENSAGEM DE E-MAIL COM RELATำRIO DE IRREGULARIDADES NO REGISTRO DE PONTO
			Esse Workflow serแ chamado a partir de Schedule.
			Os endere็os de e-mail devem ser informados no parโmetro 'GT_POWF01',separados por ponto e vํrgula.
	*/	
	/*********************************************************************************************************************/
	CASE	cFunction	=	'RelPont'
	/*
		aAdd( aPerg , { "01", "Matricula De..?" , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SRA"})
		aAdd( aPerg , { "02", "Matricula Ate.?" , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SRA"})
		aAdd( aPerg , { "03", "C.Custo De....?" , "mv_ch3", "C",  9 , 0 ,"MV_PAR03","G" ,"CTT"})
		aAdd( aPerg , { "04", "C.Custo Ate...?" , "mv_ch4", "C",  9 , 0 ,"MV_PAR04","G" ,"CTT"})
		aAdd( aPerg , { "05", "Data De.......?" , "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,""   })
		aAdd( aPerg , { "06", "Data Ate......?" , "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,""   })
   */
   //	Chamada

END CASE


RETURN()
