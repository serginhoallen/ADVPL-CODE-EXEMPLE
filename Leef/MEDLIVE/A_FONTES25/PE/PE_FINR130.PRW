#Include 'Protheus.ch'

USER FUNCTION F130QRY  // inclui + parametros na query de FINR130
   // Leef Tecnologia - Paulo Machado - 09/05/19
   // Chamado 38384
   // -----------------------------------------
   // foram incluidos parametros 44 e 45 direto no SX1 para que apareçam no relatorio padrão no FINR130
   // este ponto de entrada verifica se os parametros ainda estão lá (caso haja alguma atualização)
   // e se estiverem, monta uma condição complementar e retorna neste ponto.
   // Grupo de Pergunta: FIN130
   // 44 Data PDD De ?   Data  MV_PAR44
   // 45 Data PDD Ate ?  Data  MV_PAR45
   // Caso estes parametros tenham que ser recriados ajuste o código abaixo com as variaveis corretas.
   // -----------------------------------------   
   local F130AREA:=getarea()
   local f130ret :=""
   dbselectarea("SX1")
   dbsetorder(1) // grupo+ordem
   dbseek('FIN130    44')
   if alltrim(sx1->x1_pergunt)=="Data PDD De ?"
      f130ret:=" AND (SE1.E1_DTPDD>='"+dtos(MV_PAR44)+"' AND SE1.E1_DTPDD<='"+dtos(MV_PAR45)+"')"
   else
      msgalert("Solicite que sejam criados parametros conforme ponto de entrada F130QRY", "Falha na personalização do Relatório")
   endif          
   restarea(f130area)
Return f130ret