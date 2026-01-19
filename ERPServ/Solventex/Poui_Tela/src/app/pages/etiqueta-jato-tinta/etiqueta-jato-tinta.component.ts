import { Component, OnInit, signal } from '@angular/core';
import { PoBreadcrumbModule, PoButtonModule, PoComboOption, PoComboOptionGroup, PoFieldModule, PoLoadingModule, PoLookupColumn, PoNotificationService, PoWidgetModule } from '@po-ui/ng-components';
import { CommonModule } from '@angular/common';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Etiqueta } from '../../model/etiqueta';
import { validateEtiqueta } from '../../share/validate-etiqueta';
import { ProtheuslibService } from '../../service/protheuslib.service';
import { EtiquetaTambor } from '../../model/etiquetaTambor';
"@po-ui/ng-components";

@Component({
  selector: 'app-etiqueta-jato-tinta',
  standalone: true,
  imports: [CommonModule,FormsModule,ReactiveFormsModule,PoWidgetModule,PoFieldModule,PoButtonModule ,PoBreadcrumbModule,PoLoadingModule ],
   providers:[PoNotificationService],
  templateUrl: './etiqueta-jato-tinta.component.html',
  styleUrl: './etiqueta-jato-tinta.component.css'
})
export class EtiquetaJatoTintaComponent implements OnInit {


  
  isLoading: boolean = false
  result: string = '';
  options: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
  json: any = {};
  jsonLote: any = {};
  etiqueta  = signal<EtiquetaTambor>({});
    constructor(private poNotification: PoNotificationService,
                private protheuslibService: ProtheuslibService
    ){
  
    }

    ngOnInit(): void {
       this.options = [];
       this.etiqueta.set({
        codigo: '',
        descricao: '',
        pesoBruto: '',
        pesoLiquido: '',
        lote: '',
        datafabricacao: ''
      });
    }

 

  onClick() {
    if (this.validateEtiqueta()) {
        this.etiqueta().tipoEtiqueta = 'JATOTINTA';
        this.sendPrint(this.etiqueta())
    }
  }

  validateEtiqueta(): boolean {
    if (this.etiqueta().codigo == null || this.etiqueta().codigo?.trim() == ""){
      this.poNotification.error("Código é obrigatório");
      return false;
    }
    if (this.etiqueta().descricao == null || this.etiqueta().descricao?.trim() == ""){
      this.poNotification.error("Descrição é obrigatória");
      return false;
    }
    if (this.etiqueta().pesoBruto == null ){
      this.poNotification.error("Peso Bruto é obrigatório");
      return false;
    }
    if (this.etiqueta().pesoLiquido == null ){
      this.poNotification.error("Peso Líquido é obrigatório");
      return false;
    }
    if (this.etiqueta().lote == null || this.etiqueta().lote?.trim() == ""){
      this.poNotification.error("Lote é obrigatório");
      return false;
    }
    if (this.etiqueta().datafabricacao == null || this.etiqueta().datafabricacao?.trim() == ""){
      this.poNotification.error("Data de Fabricação é obrigatória");
      return false;
    }
    if (!validateEtiqueta.isValidDate(this.etiqueta().datafabricacao!)){
      this.poNotification.error("Data de Fabricação inválida");
      return false;
    }
    return true;
  }

  sendPrint(etiqueta: Etiqueta): void {
    this.isLoading = false;
    this.protheuslibService.printEtiqueta(etiqueta).subscribe({
      next: (result: string) => {  this.isLoading = false; },
      error: () => { this.isLoading = false }
    });
  }

  onInputChange() {
    this.isLoading = true;
      

    this.protheuslibService.sendCodigo(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {  
        this.json = JSON.parse(result);
        if (Object.keys(this.json).length === 0) {
          this.poNotification.error("Produto não encontrado");
          this.isLoading = false;
          return;
        }
        this.etiqueta().descricao = this.json.B1_DESC
        this.etiqueta().codigo = this.json.B1_COD
        this.isLoading = false;
        
      },
      error: () => { this.isLoading = false }
    });

    this.isLoading = true;
    this.protheuslibService.sendLote(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {
        this.jsonLote = JSON.parse(result);
        this.options = this.jsonLote.map((item: any) => ({
          label: item.label,
          value: item.value })
        );
        this.isLoading = false;
      },
      error: () => { this.isLoading = false }
    });

  }
 

 onSelectCustomer($event: any,arg1: string) {
    throw new Error('Method not implemented.');
 }
  changeEvent(arg0: string) {
    throw new Error('Method not implemented.'); 
  }
}
