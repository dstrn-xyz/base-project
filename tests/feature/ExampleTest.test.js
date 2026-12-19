import { test, describe, Tester } from 'dframework/testing';

describe('example suite', () => {
  test('returns successful response for home page', async () => {
    const res = await Tester.get('/');
    res.assertStatus(200);
    res.assertSee('welcome to dframework');
  });

  test('switches locale and renders localized home page', async () => {
    const switchRes = await Tester.get('/locale/ja');
    switchRes.assertStatus(302);

    const jaRes = await Tester.withHeaders({ 'accept-language': 'ja' }).get('/');
    jaRes.assertStatus(200);
    jaRes.assertSee('dframeworkへようこそ');
  });

  test('redirects to the previous page for unsupported locale', async () => {
    const res = await Tester.get('/locale/invalid');
    res.assertStatus(302);
  });
});