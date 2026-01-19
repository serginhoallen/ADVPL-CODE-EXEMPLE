<html>
    <head>
        <style>
            table, th, td {
                border: 1px solid grey;
                border-collapse: collapse;
            }
        </style>
    </head>
    <body>
        <p>Prezado (a), </p>
        <p>Segue relatório de interações semanal. </p>
        <p>Fabricante: {{ $dados[0]['reg']->fabricante->nome }} </p>
        <br>
        @include('mails.integracoes.relatoriorecorrencia.table', ['dados' => $dados])
        <br>
        <p>Att. Gepeto</p>
    </body>
</html>
