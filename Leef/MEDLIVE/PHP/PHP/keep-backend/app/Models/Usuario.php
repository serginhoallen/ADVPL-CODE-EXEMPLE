<?php

namespace App\Models;

use Tymon\JWTAuth\Contracts\JWTSubject;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\TI\Acesso;

class Usuario extends Authenticatable implements JWTSubject
{
    use HasRoles, Notifiable, SoftDeletes;

    protected $fillable = ['nome', 'username', 'password','username_verified_at','objectguid','telefone','ramal','cargo','foto','email','admin','setor','situacao','vendedor', 'nivel','ultimo_acesso','ldap','idsetor', 'adminDespesas'];
    protected $primaryKey = 'idusuario';
    protected $hidden = [ 'password', 'remember_token', 'objectguid'];
    protected $appends = [ 'idnucleo' ];

    public function acesso(){
        return $this->hasOne(Acesso::class, 'idusuario', 'idusuario');
    }

    public function setor() {
        return $this->belongsTo(TabelaGenerica::class, 'idsetor', 'id');
    }

    /**
     * Get the identifier that will be stored in the subject claim of the JWT.
     *
     * @return mixed
     */
    public function getJWTIdentifier()
    {
        return $this->getKey();
    }

    /**
     * Return a key value array, containing any custom claims to be added to the JWT.
     *
     * @return array
     */
    public function getJWTCustomClaims()
    {
        return [];
    }

    public function getDateFormat() {
        return 'Y-m-d H:i:s.u';
    }

    /**
     * Mutators
     */
    public function setFotoAttribute($foto) {
        if ($foto) {
            $path = $foto->store('public/usuarios');
            $this->attributes['foto'] = str_replace('public', 'storage', asset($path));
        }
    }

    public function getIdNucleoAttribute() {
        if ($this->vendedor) {
            return CRM\NucleoVendedor::firstOrNew(['codigo_protheus' => $this->vendedor])->idnucleo;
        }
        return null;
    }

    /**
     * Relacionamentos
     */
    public function permissaoUsuario() {
        return $this->hasMany(PermissaoUsuario::class, 'idusuario', 'idusuario');
    }
}
