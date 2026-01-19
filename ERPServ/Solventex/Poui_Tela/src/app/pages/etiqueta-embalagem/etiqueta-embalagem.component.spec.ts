import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaEmbalagemComponent } from './etiqueta-embalagem.component';

describe('EtiquetaEmbalagemComponent', () => {
  let component: EtiquetaEmbalagemComponent;
  let fixture: ComponentFixture<EtiquetaEmbalagemComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaEmbalagemComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaEmbalagemComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
