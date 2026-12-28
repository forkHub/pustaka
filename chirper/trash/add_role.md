A simple role-column implementation works well for this app. It can distinguish an `admin` from a `user`.

## 1. Add a role column

Create a migration:

```powershell
php artisan make:migration add_role_to_users_table
```

Inside the generated migration:

```php
public function up(): void
{
    Schema::table('users', function (Blueprint $table) {
        $table->string('role')->default('user');
    });
}

public function down(): void
{
    Schema::table('users', function (Blueprint $table) {
        $table->dropColumn('role');
    });
}
```

Available roles will be:

- `admin`
- `user`

For stronger validation, add a database check constraint or restrict values in application code.

## 2. Update the user fillable fields

In `app/Models/User.php`, add `role` to the fillable attributes:

```php
#[Fillable(['name', 'email', 'password', 'role'])]
class User extends Authenticatable
{
}
```

Add role helper methods:

```php
public function isAdmin(): bool
{
    return $this->role === 'admin';
}

public function isUser(): bool
{
    return $this->role === 'user';
}
```

## 3. Seed the admin account

Update `database/seeders/DatabaseSeeder.php`:

```php
User::updateOrCreate(
    ['email' => 'admin@example.com'],
    [
        'name' => 'admin',
        'password' => 'admin',
        'role' => 'admin',
    ],
);
```

For regular users, the default role means you do not need to specify `role` when creating them.

## 4. Run the migration and seeder

```powershell
php artisan migrate
php artisan db:seed
```

## 5. Create role middleware

```powershell
php artisan make:middleware RoleMiddleware
```

Add it to `app/Http/Middleware/RoleMiddleware.php`:

```php
<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RoleMiddleware
{
    public function handle(Request $request, Closure $next, string $role): Response
    {
        if (! $request->user() || $request->user()->role !== $role) {
            abort(403);
        }

        return $next($request);
    }
}
```

Register it in `bootstrap/app.php`:

```php
->withMiddleware(function (Middleware $middleware) {
    $middleware->alias([
        'role' => \App\Http\Middleware\RoleMiddleware::class,
    ]);
})
```

## 6. Protect an admin route

In `routes/web.php`:

```php
Route::middleware(['auth', 'role:admin'])->group(function () {
    Route::get('/admin', function () {
        return 'Admin area';
    });
});
```

## 7. Use roles in Blade views

Example:

```blade
@if(auth()->user()?->isAdmin())
    <a href="/admin">Admin area</a>
@endif
```

## 8. Validate role input

If registration or role assignment is added later, validate it with:

```php
$validated = $request->validate([
    'role' => ['required', 'in:admin,user'],
]);
```

Do not allow a public registration endpoint to accept `role=admin` unless you deliberately add separate admin-only assignment logic.