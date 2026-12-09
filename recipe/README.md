Mer repository-n http.get-ov harcum e uxarkum serverin (/recipes hascein) u dnum e 10 vayrkyan timeout, vor ete servery kaxvi, anverj chspasenq։

Heto stugum enq statusCode-y՝ ete 200 chi, uremn mi ban en chi u error enq qcum։

Ete amen inch ok e, serveric ekac response.body-n (vory uxxaki erkar text e) jsonDecode-ov sarqum enq sovorakan Dart-i list։

Verjum et listi amen mi tarri vra kanchum enq Recipe.fromJson-y u stanum enq patrast List<Recipe>, vory arden talis enq ekranin vor cuyc ta։

Inchu e petq jsonDecode

Serveric ekac patasxany (response.body) galis e uxxaki vorpes sovorakan String (text)։ Dra mejic menq chenq karox miangamic vercnel recipe.name kam recipe.rating։ jsonDecode-y et texty veracum e haskanali strukturayi (Map u List), vor karoxananq dashterov dimel u sarqel Recipe obyektner։

Inchu e details ejy stanum miayn id-n, voch te amboxj Recipe-n

Vorovhetev glxavor ejum karox e sax tvyalnery chlinen kam hin linen։ Erb details ejy stanum e miayn id-n, inqy arandzin fetchRecipeById(id) harcumov serveric berum e et konkret baghadratomsi amboxj u tarmacvac tvyalnery։ Baci dranic, ayspes aveli harmar e՝ ete hetagayum uzenanq et ejy bacel urish texic kam linkov, menak id-n imanaly heriq e։

Inch sxalner karox en linel, ev ov e dranq cuyc talis ogtatirojy

Karox en linel tarber sxalner՝ orinak internet chlini, servery 10 vayrkyanum chpatasxani (timeout), serveric 200-ic tarber status ga (orinak 404 kam 500), kam JSON-i mej tvyalnery sxal tipov gan։ Es sax sxalnery brnvum u qcvum en repository-i mej, isk ogtatirojy dranq cuyc e talis ekranin gtnvox FutureBuilder-y՝ ErrorView widget-i mijocov 
(vortex naev «Krkin porcek» kochaky ka)։
# Baxadratomser (Flutter Recipe App — Part 2)

Flutter bjjayin havelvac՝ baxadratomseri cucakov, sirelineri karavarmamb (`Provider`), sxalneri mshakmamb (`RecipeException` + `ErrorView`), `Hero` ev `AnimatedScale` animacianerov, `SliverAppBar`-ov ev `IndexedStack` navigaciayov։

## Himnakan hnaravorutyunner

* **State Management (`Provider`)**: `FavoritesProvider` (`ChangeNotifier`)՝ `Set<int>`-ov sirvac baxadratomseri ID-nery pahelu hamar, `context.select` ev `context.read` ogtagorcmamb։
* **API ev sxalneri mshakum**: `ApiRecipeRepository` (`http` + `10s` timeout), loger (`📡 GET /recipes → 200 · 30 բաղադրատոմս`) ev `RecipeException`՝ interneti, timeout-i, `404` ev serveri sxalneri hstak haxordagrutyunnerov։
* **UI ev animacianer**:
  * 2 syunakov `GridView` (`RecipeCard`)՝ mug gradientov, `⭐` gnahatakanov, ropenerov ev `Hero` nkarov։
  * `FavoriteButton`՝ `AnimatedScale` animaciayov։
  * `FavoritesScreen`՝ datark vichaki ekranov ev sirelineric hanelis `SnackBar` («Chexarkel» kochakov)։
  * `RecipeDetailsScreen`՝ `CustomScrollView` + `SliverAppBar`, `Chip`-er, `✓` baxadrichner ev `CircleAvatar` qayler։
  * `HomeScreen`՝ `NavigationBar`, `Badge` sirelineri qanakov ev `IndexedStack`։

## Gorcarkum ev stugum

```bash
flutter pub get
flutter analyze
flutter runfi 