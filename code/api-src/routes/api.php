<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\ProjectController;
use App\Http\Controllers\Api\TaskController;

// Authentication
Route::post('/login', [AuthController::class, 'login']);
Route::post('/logout', [AuthController::class, 'logout'])
    ->middleware('auth:sanctum');

// Project endpoints
Route::get('/projects', [ProjectController::class, 'index']);
Route::get('/projects/{project}', [ProjectController::class, 'show']);
Route::post('/projects', [ProjectController::class, 'store'])
    ->middleware('auth:sanctum');
Route::put('/projects/{project}', [ProjectController::class, 'update'])
    ->middleware('auth:sanctum');
Route::delete('/projects/{project}', [ProjectController::class, 'destroy']);

// Task endpoints
Route::get('/tasks', [TaskController::class, 'index']);
Route::get('/tasks/{task}', [TaskController::class, 'show']);
Route::post('/tasks', [TaskController::class, 'store'])
    ->middleware('auth:sanctum');
Route::put('/tasks/{task}', [TaskController::class, 'update'])
    ->middleware('auth:sanctum');
Route::delete('/tasks/{task}', [TaskController::class, 'destroy']);