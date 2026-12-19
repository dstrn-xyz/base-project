Route.get('/', 'HomeController@index').name('home');
Route.get('/locale/:locale', 'LocaleController@set').name('locale.set');