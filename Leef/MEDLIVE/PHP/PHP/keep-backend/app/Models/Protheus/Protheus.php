<?php

namespace App\Models\Protheus;

use Illuminate\Database\Eloquent\Builder;
use Awobaz\Compoships\Database\Eloquent\Model;
use App\Helpers\SearchableTrait;
use Illuminate\Support\Arr;
use DB;

class Protheus extends Model {
    use \Awobaz\Compoships\Compoships, SearchableTrait;

    protected $filtros = [];
    protected $scopefilters = [];

    public $incrementing = false;

    public static function boot() {
        parent::boot();

        self::creating(function(&$model){
            $model->setAttribute('R_E_C_N_O_', intval($model->withoutGlobalScope('semdeletados')->max('R_E_C_N_O_') + 1));
            foreach ($model->attributes as $key => $value) {
                if (empty($value)) {
                    Arr::forget($model->attributes, $key);
                }
            }
            return true;
        });

        self::updating(function($model){
            foreach ($model->attributes as $key => $value) {
                if ($value === null) {
                    Arr::forget($model->attributes, $key);
                }
            }
        });

        self::retrieved(function($model){
            foreach ($model->attributes as $key => $value) {
                if (is_string($value)) {
                    $model->attributes[$key] = trim($value);
                }
                if(in_array($key, (@$model->datesCustom ?? []))) {
                    $model->attributes[$key] = date('Y-m-d', strtotime($value));
                }
            }
        });

        static::addGlobalScope('semdeletados', function (Builder $builder) {
            $table = $builder->getModel()->getTable();
            $builder->where($table . '.D_E_L_E_T_', '<>', '*');
        });
    }

    public function scopeNoLock($query) {
        return $query->from(DB::raw(self::getTable() . ' with (nolock)'));
    }

    public function getFiltros() {
        return $this->filtros;
    }

    public function getScopeFiltros() {
        return $this->scopefilters;
    }
}
