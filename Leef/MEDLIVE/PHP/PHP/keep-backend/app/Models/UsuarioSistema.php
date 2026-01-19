<?php

namespace App\Models;

use Illuminate\Support\Facades\Crypt;

class UsuarioSistema extends KeepModel {
    protected $fillable = [ 'idsistema','idusuario','usuario','password','password_changed' ];
    protected $guarded = ['id'];
    protected $table = 'usuarios_sistemas';
    protected $primaryKey = 'id';
    protected $hidden = ['password'];

    public function setPasswordAttribute($value) {
        $this->attributes['password'] = Crypt::encryptString($value);
    }

    public function getPasswordAttribute($value) {
        return Crypt::decryptString($value);
    }

    public function usuario_keep() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function sistema() {
        return $this->belongsTo(Sistema::class, 'idsistema', 'id');
    }
}