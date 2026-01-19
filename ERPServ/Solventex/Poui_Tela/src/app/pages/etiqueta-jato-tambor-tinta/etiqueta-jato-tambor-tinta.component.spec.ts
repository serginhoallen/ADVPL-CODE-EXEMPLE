import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaJatoTamborTintaComponent } from './etiqueta-jato-tambor-tinta.component';

describe('EtiquetaJatoTamborTintaComponent', () => {
  let component: EtiquetaJatoTamborTintaComponent;
  let fixture: ComponentFixture<EtiquetaJatoTamborTintaComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaJatoTamborTintaComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(EtiquetaJatoTamborTintaComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
