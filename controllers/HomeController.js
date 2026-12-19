export default class HomeController {
  index() {
    const version = app().version();
    const node_version = process.version;
    return render('index', {
      version,
      node_version
    });
  }
}