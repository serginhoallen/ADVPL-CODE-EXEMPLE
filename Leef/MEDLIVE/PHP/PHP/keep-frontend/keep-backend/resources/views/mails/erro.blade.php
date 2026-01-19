@extends('mails.layout')

@section('content')
    <div style="margin: 0 auto;">
        <p>Houveram erros no processo {{ $processo }}</p>
        @if (count($erros) > 0)
            <ul>
                @foreach ($erros as $erro)
                    <li>{{ $erro }}</li>
                @endforeach
            </ul>
        @endif
        <br>
        @if ($mensagem)
            <p style="word-wrap: break-word;">{{ $mensagem }}</p>
        @endif
    </div>
@endsection