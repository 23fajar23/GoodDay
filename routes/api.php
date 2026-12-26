<?php

use App\Http\Controllers\Callback_api;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

// API For Client
Route::post("rekening", [Callback_api::class, "user_cek_data_rekening"]);
Route::post("mutasi", [Callback_api::class, "cek_mutasi"]);

// Mini-lab endpoints (training practice)
Route::get('/health', function () {
    try {
        DB::connection()->getPdo();
        DB::select('SELECT 1');
        return response()->json([
            'status' => 'ok',
            'db' => 'connected',
        ], 200);
    } catch (\Throwable $e) {
        return response()->json([
            'status' => 'error',
            'db' => 'disconnected',
            'message' => $e->getMessage(),
        ], 500);
    }
});

Route::get('/items', function () {
    $items = DB::table('announcements')->orderBy('id', 'desc')->get();
    return response()->json(['data' => $items], 200);
});

Route::post('/items', function (Request $request) {
    $name = $request->input('name');
    $description = $request->input('description');
    if (!is_string($name) || trim($name) === '') {
        return response()->json(['error' => 'name is required'], 422);
    }
    $id = DB::table('announcements')->insertGetId([
        'name' => trim($name),
        'description' => is_string($description) ? $description : null,
        'created_at' => now(),
    ]);
    $item = DB::table('announcements')->where('id', $id)->first();
    return response()->json(['data' => $item], 201);
});
