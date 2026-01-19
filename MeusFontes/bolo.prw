user function bolo()

	Private cFesta    := ""
	Private cPessoas  := ""
	Private cBolo     := ""
	Private cGosta    := ""

	if fwalertyesno("O bolo é de coco?","Bolo")
		cBolo := "Coco"

		validafesta(cBolo)

		if cFesta == "Ruim"
			alert("A festa é ruim")
		endif

		if cBolo == "Coco"
			alert("O bolo é ruim")
		endif

		if cPessoas == "Ninguem"
			alert("Ninguem vai vir mesmo")
		endif

		if cGosta == "Ninguem"
			alert("Ninguem gosta de bolo de coco")
		endif
	endif

return

static function validafesta(cBolo)

	if cBolo == "Coco"
		cFesta := "Ruim"
		cBolo  := "Ruim"
		cPessoas := "Ninguem"
		cGosta := "Ninguem"
	endif


return
