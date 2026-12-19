/**
 * minimal user seeder
 */

export async function run() {
  await table('users').insert([
    { email: 'user@example.com', password: 'password' }
  ]);
}