#INCLUDE "TOPCONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE "TBICONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ sendMail  ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2018/10/29	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao¦ Fonte para envio de workflow, chamar a funcao por job.      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
User Function sendMail(cCC,cBcc,cAssunto,cBody,cFile)
	Local _aParametros := {}
	_aParametros := {cCC,cBcc,cAssunto,cBody,cFile,cEmpAnt,cFilAnt} 
	
	StartJob("U_JobSendMail",GetEnvServer(),.F.,cCC,cBcc,cAssunto,cBody,cFile,cEmpAnt,cFilAnt)
	
return(.T.)


