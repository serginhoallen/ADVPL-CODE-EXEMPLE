<html>
    <body>
        <p>Olá, email automático de notificação de desligamento de colaborador: </p>
        <p><strong>Nome: </strong> {{ $colaborador->RA_NOME }}</p>
        <p><strong>Email: </strong> {{ strtolower($colaborador->RA_EMAIL) }}</p>
        <p>
            <strong>AD: </strong>
            @if ($bloqueios['active-directory'])
                Bloqueado via sistema.
            @else
                Desbloqueado
            @endif
        </p>
        <p>
            <strong>Firewall: </strong>
            @if ($bloqueios['pfsense'])
                Bloqueado via sistema.
            @else
                Desbloqueado
            @endif
        </p>

        <p><strong>Bionexo: </strong> Necessário bloquear usuário pela Bionexo.</p>
    </body>
</html>
