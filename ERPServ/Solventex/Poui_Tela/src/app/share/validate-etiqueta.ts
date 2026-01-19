import { Etiqueta } from "../model/etiqueta";
import { msgInterface } from "./msg-interface";

export abstract class validateEtiqueta {
  static validateEtiqueta(etiqueta: Etiqueta): msgInterface {
    
    if (etiqueta.codigo == null || etiqueta.codigo == "") {
      return { erro: true, descricao: "Código não informado" };
    }else if (etiqueta.descricao == null || etiqueta.descricao == "") {
      return { erro: true, descricao: "Descrição não informada" };
    }else if (etiqueta.embalagem == null || etiqueta.embalagem == "") {
      return { erro: true, descricao: "Embalagem não informada" };
    }else if (etiqueta.lote == null || etiqueta.lote == "") {
      return { erro: true, descricao: "Lote não informado" };
    }else if (etiqueta.dataFabricao == null || etiqueta.dataFabricao == "") {
      return { erro: true, descricao: "Data de fabricação não informada" };
    }else if (etiqueta.dataValidade == null || etiqueta.dataValidade == "") {
      return { erro: true, descricao: "Data de validade não informada" };
    }else if (etiqueta.volume == null || etiqueta.volume == "") {
      return { erro: true, descricao: "Volume não informado" };
    }else if (etiqueta.peso == null || etiqueta.peso == "" ){
      return { erro: true, descricao: "Peso não informado" };
    }else if (etiqueta.diluente == null || etiqueta.diluente == "" ){
      return { erro: true, descricao: "Diluente não informado" };
    }else if (etiqueta.componente == null || etiqueta.componente == "" ){
      return { erro: true, descricao: "Componente não informado" };
    }else if (etiqueta.composicao == null || etiqueta.composicao == "") {
      return { erro: true, descricao: "Composição não informada" };
    }else if (etiqueta.partes == null || etiqueta.partes == "") {
      return { erro: true, descricao: "Partes não informadas" };
    }else if (etiqueta.parte == null || etiqueta.parte == "" ){
      return { erro: true, descricao: "Parte não informada" };
    }else if (etiqueta.gerador == null || etiqueta.gerador == "") {
      return { erro: true, descricao: "Gerador não informado" };
    }else if (etiqueta.cnpj == null || etiqueta.cnpj == "" ){
      return { erro: true, descricao: "CNPJ não informado" };
    }else if (etiqueta.observacao == null || etiqueta.observacao == "" ){
      return { erro: true, descricao: "Observação não informada" };
    }else if (etiqueta.qtdImpressao == null || etiqueta.qtdImpressao == 0) {
      return { erro: true, descricao: "Quantidade de impressão não informada" };
    }else if (etiqueta.impressora == null || etiqueta.impressora == "") {
      return { erro: true, descricao: "Impressora não informada" };
    }  
   return { erro: false, descricao:""}
  }

  static isValidDate(dateString: string): boolean {
    const date = new Date(this.converterData(dateString));
    return !isNaN(date.getTime());
  }
  static converterData(dataStr: string): string {
  const [dia, mes, ano] = dataStr.split('/');
  return `${ano}-${mes}-${dia}`;
}
}
