<?php

namespace Database\Seeders;

use App\Models\Project;
use App\Models\Task;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        User::updateOrCreate(
            ['email' => 'demo@example.com'],
            [
                'name' => 'Demo User',
                'password' => 'password123',
            ]
        );

        $project = Project::updateOrCreate(
            ['name' => 'Website Development'],
            [
                'description' => 'Develop and launch a project tracking website.',
                'status' => 'active',
            ]
        );

        Task::updateOrCreate(
            [
                'project_id' => $project->id,
                'title' => 'Create homepage',
            ],
            [
                'description' => 'Design and develop the homepage.',
                'status' => 'pending',
                'due_date' => '2027-01-15',
            ]
        );

        Task::updateOrCreate(
            [
                'project_id' => $project->id,
                'title' => 'Test website',
            ],
            [
                'description' => 'Test the website functionality.',
                'status' => 'pending',
                'due_date' => '2027-01-20',
            ]
        );
    }
}