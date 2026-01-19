@extends('mails.layout')

@section('content')
    <div style="margin: 0 auto;">
        <p>A ficha de cadastro do cliente {{ $ficha->observacoes }} foi rejeitada nas seguintes liberações</p>
        <ul>
            @if ($ficha->liber_financeira)
                <li>Liberação Financeira</li>
            @endif
            @if ($ficha->liber_comercial)
                <li>Liberação Comercial</li>
            @endif
            @if ($ficha->liber_tecnica)
                <li>Liberação Técnica</li>
            @endif
            @if ($ficha->liber_fiscal)
                <li>Liberação Fiscal</li>
            @endif
        </ul>
        <p>{{ $ficha->observacoes }}</p>
    </div>
@endsection