function(codeType, content) { 
    if (codeType == 'printEtiqueta' || codeType == 'sendCodigo') {
        this.eventTarget.send(codeType, content);
    } else if (codeType == 'getProduto') {
        this.eventTarget.send(codeType, content);
    } else if (codeType == 'getLote') {
        this.eventTarget.send(codeType, content);
    }else{
        this.eventTarget.send(codeType, content);
    }
}