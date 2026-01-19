#include "Protheus.ch"
#include "TopConn.ch"

User function LfAjusta
	Local aPergs   := {}
	local cUsuOk   :="000308/000264"  // leonardo/machado leef
	Local cArquivo := SPACE(150)
	Local aRet	   := {}
	local nHandle  := 0
	local cLine    := ""
	local cDocum   := space(9)
	local dDataLf  := ddataBase
	LOCAL cFilialX := ""
	local lArqOk   := .f.
	private cfilsdb:=xfilial("SDB")
	private cfilsd5:=xfilial("SD5")
	private cfilsb8:=xfilial("SB8")
	//--------------------------------
	if !retcodusr()$cUsuOk
       alert("Esta Rotina so pode ser executada por Lenoardo ou Machado Leef")
       RETURN
    endif   
	//--------------------------------
	aadd( aPergs , {1,"Data de Lancamento", dDataLf  , "", "" , "", ""   , 50, .T.})
	aAdd( aPergs , {1,"Documento"         , cDocum   , "", "" , "", ".T.", 50, .T.})
	aAdd( aPergs , {6,"Arquivo"           , cArquivo , "", "" , "" , 90 ,.T.,"Arquivos .TXT |*.TXT","C:\",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE})
	If !ParamBox(aPergs ,"Importação para SDB e SD5",aRet)
		Aviso("Processo cancelado")
	EndIf
	//--------------------------------
	cArquivo:=alltrim(aRet[3])
	if !file(carquivo)
		alert("Arquivo inválido")
		return
	endif
	nHandle := FT_FUse(cArquivo)
	if nHandle = -1
		alert("Nao foi possivel abrir o arquivo")
		return
	endif
	FT_FGoTop()
	While !FT_FEOF()
//formato esperado - use foxit e salve pdf como txt.
//0        1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6        7          8
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//----------------------- Page 1-----------------------
// FL PRODUTO                                    | AMZ    | CONTROLE | CONTROLE     |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE | STATUS     
//                                                                                                                   SDB                                       SD5
//                                               |        | ENDERECO | LOTE/SUBLOTE |             FISICA |       POR ENDERECO |        A ENDERECAR |   POR LOTE/SUBLOTE |            
// 0101           10385232                       | EX     | SIM      | LOTE         |               2,00 |               1,00 |               0,00 |               1,00 | SB2xSBFxSB8 

		cLine     := FT_FReadLn()
		//
		if !lArqOk
		   if substr(cLine, 025, 006)=="Page 1"
		      lArqOk:=.t.
		   endif  
		endif
		cFilialX := substr(cLine,002,004)
		if cFilialX==cFilSDB .and. lArqOk
			citem   := "001"
			cproduto:= substr(cLine,017,015)
			clocal  := substr(cLine,050,002)
			clocaliz:= ultend(cproduto)
			aUltLot := ultlot(cproduto)
			clotectl:= aUltLot[1]
			ddtvalid:= aUltLot[2]
			cdoc    := aRet[2]
			corigem := "SD3"
			ddata   := aRet[1]
			//
			cqbase    := substr(cLine,090,013)
			cqdb      := substr(cLine,111,013)
			cqd5      := substr(cLine,153,013)
			//
			cqbase    :=strtran(cqbase,".","")
			cqbase    :=strtran(cqbase,",",".")
			cqdb      :=strtran(cqdb  ,".","")
			cqdb      :=strtran(cqdb  ,",",".")
			cqd5      :=strtran(cqd5  ,".","")
			cqd5      :=strtran(cqd5  ,",",".")
			//
			nqbase    := val(cqbase)
			nqdb      := val(cqdb)
			nqd5      := val(cqd5)
			//
			cdbtm     := if(nqbase>nqdb, "499", "999")
			cd5tm     := if(nqbase>nqd5, "499", "999")
			//
			if nqbase<>nqdb
				dbselectarea("SDB")
				reclock("SDB", .t.)
				sdb->db_filial :=cFilialX
				sdb->db_item   :=citem
				sdb->db_produto:=cproduto
				sdb->db_local  :=clocal
				sdb->db_localiz:=clocaliz
				sdb->db_lotectl:=clotectl
				sdb->db_doc    :=cdoc
				sdb->db_tm     :=cdbtm
				sdb->db_origem :="SD3"
				sdb->db_quant  :=if(nqbase>nqdb, nqbase-nqdb, nqdb-nqbase)
				sdb->db_data   :=dData
				msunlock()
			endif
			if nqbase<>nqd5
				dbselectarea("SD5")
				reclock("SD5", .t.)
				sd5->d5_filial :=cFilialX
				sd5->d5_produto:=cproduto
				sd5->d5_local  :=clocal
				sd5->d5_doc    :=cdoc
				sd5->d5_data   :=ddata
				sd5->d5_origlan:=cd5tm
				sd5->d5_quant  :=if(nqbase>nqd5, nqbase-nqd5, nqd5-nqbase)
				sd5->d5_lotectl:=clotectl
				sd5->d5_dtvalid:=ddtvalid
				msunlock()
			endif
		ENDIF
		FT_FSKIP()
	Enddo
	FT_FUSE()
	alert("Fim da Importação")
Return
//------------------------------------------------
static function ultend(cproduto)
	local cret:=""
	cqry:="SELECT MAX(R_E_C_N_O_) AS RECNO, DB_LOCALIZ"
	cqry+=" FROM "+retsqlname("SDB")+" DB"
	cqry+=" WHERE DB_FILIAL='"+cfilsdb+"' AND DB_PRODUTO='"+cproduto+"'"
	cqry+=" AND D_E_L_E_T_<>'*'"
	cqry+=" GROUP BY DB_LOCALIZ"
	tcquery cqry new alias "xend"
	dbgotop()
	cret:=xend->db_localiz
	dbclosearea()
return cret
//------------------------------------------------
static function ultlot(cproduto)
	local cret:={"",ctod("")}
	cqry:="SELECT MAX(D5.R_E_C_N_O_) AS RECNO, D5_LOTECTL"
	cqry+="	FROM "+retsqlname("SD5")+" D5"
	cqry+="  WHERE D5_FILIAL='"+cfilsd5+"'"
	cqry+="	AND D5_PRODUTO='"+cproduto+"'"
	cqry+="	AND D_E_L_E_T_<>'*'"
	cqry+="	GROUP BY D5_LOTECTL"
	tcquery cqry new alias "xend"
	dbgotop()
	if !empty(xend->d5_lotectl)
		cret[1]:=xend->d5_lotectl
	endif
	dbclosearea()
	if !empty(cret[1])
		dbselectarea("SB8")
		dbsetorder(5)  // filial+produto+lote
		dbseek(cfilsb8+cproduto+cret[1])
		cret[2]:=sb8->b8_dtvalid
	endif
return cret
//------------------------------------------------

