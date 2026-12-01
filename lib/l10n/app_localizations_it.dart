// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class LIt extends L {
  LIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Sims Mod Manager';

  @override
  String get brandTitle => 'Mod Manager';

  @override
  String get brandSubtitle => 'per The Sims e SimCity';

  @override
  String get navLibrary => 'Libreria';

  @override
  String get navShop => 'The Exchange';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get shopAlphaBadge => 'ALPHA';

  @override
  String get shopTagline => 'Mod dalla community, installate con un clic.';

  @override
  String shopListingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod sugli scaffali',
      one: '1 mod sugli scaffali',
    );
    return '$_temp0';
  }

  @override
  String get shopRefresh => 'Aggiorna';

  @override
  String get shopPublish => 'Pubblica le tue mod';

  @override
  String get shopLoadFailedTitle => 'The Exchange non risponde';

  @override
  String get shopLoadFailedBody =>
      'Non siamo riusciti a caricare gli scaffali. Controlla la connessione e riprova.';

  @override
  String get shopRetry => 'Riprova';

  @override
  String get shopEmptyTitle => 'Gli scaffali sono ancora vuoti';

  @override
  String get shopEmptyBody =>
      'The Exchange ha appena aperto i battenti e nessuno ha ancora pubblicato niente. È nuovo di zecca. Crei mod? Inaugura tu gli scaffali!';

  @override
  String get shopAllGames => 'Tutti i giochi';

  @override
  String get shopShowAllGames => 'Mostra tutti i giochi';

  @override
  String shopEmptyGameTitle(String game) {
    return 'Ancora niente per $game';
  }

  @override
  String shopEmptyGameBody(String game) {
    return 'Altri giochi hanno già mod sugli scaffali, ma per $game non ha ancora pubblicato nessuno. Ne hai una? Tocca a te inaugurare lo scaffale!';
  }

  @override
  String shopBy(String author) {
    return 'di $author';
  }

  @override
  String get shopInstalled => 'Installata';

  @override
  String get shopUpdate => 'Aggiorna';

  @override
  String get shopUpdateBadge => 'aggiornamento';

  @override
  String shopUpdatesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delle tue mod hanno una nuova versione su The Exchange',
      one: '1 delle tue mod ha una nuova versione su The Exchange',
    );
    return '$_temp0';
  }

  @override
  String get shopUpdateHeading => 'C’è una nuova versione di questa mod';

  @override
  String shopUpdateBody(String version, String author) {
    return '$author ha pubblicato la v$version su The Exchange. Aggiornando sostituisci i file che hai adesso.';
  }

  @override
  String get shopUpdateSeeListing => 'Vedi la scheda';

  @override
  String get shopInstalling => 'Installazione…';

  @override
  String get shopInstallNotes => 'Note di installazione';

  @override
  String get shopCreatorNudge =>
      'Crei mod? Pubblicare su The Exchange è gratis, e i giocatori installano il tuo lavoro con un clic.';

  @override
  String shopNeedsFolder(String game) {
    return 'Prima configura la cartella dei mod di $game. La scheda Libreria ti guida passo passo.';
  }

  @override
  String shopVariations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varianti',
      one: '1 variante',
    );
    return '$_temp0';
  }

  @override
  String get shopSaveFile => 'Scarica';

  @override
  String get shopSaving => 'Download in corso…';

  @override
  String get shopSaved => 'Salvato';

  @override
  String get shopSaveHint =>
      'Installa mette i file dritti nella tua cartella mod. Scarica salva solo il file, dove vuoi tu.';

  @override
  String get shopRequires => 'Richiede questi pacchetti';

  @override
  String get shopRequirementMet => 'Installato';

  @override
  String get shopRequirementDisabled => 'Disattivato';

  @override
  String get shopRequirementMissing => 'Non installato';

  @override
  String get shopRequirementUnknown => 'Non verificato';

  @override
  String get shopRequirementsNote =>
      'Puoi installarlo lo stesso — semplicemente non farà granché finché non hai i pacchetti.';

  @override
  String get shopRequirementsOffNote =>
      'Uno di questi è disattivato. Riattivalo dalla scheda Pacchetti.';

  @override
  String get shopRequirementsUnknownNote =>
      'Non siamo riusciti a controllare i pacchetti di questo gioco su questo computer, quindi questa è la parola di chi l’ha creato.';

  @override
  String get shopDestination => 'Installa in';

  @override
  String get shopVariationPick => 'Scegli una variante';

  @override
  String get shopBack => 'Torna agli scaffali';

  @override
  String get shopCopyLink => 'Copia link';

  @override
  String get shopLinkCopied => 'Link copiato';

  @override
  String get shotOpen => 'Clicca per ingrandire';

  @override
  String get shotClose => 'Chiudi';

  @override
  String get shotPrevious => 'Precedente';

  @override
  String get shotNext => 'Successiva';

  @override
  String get sidebarGames => 'GIOCHI';

  @override
  String sidebarNotInstalled(String detail) {
    return 'non installato · $detail';
  }

  @override
  String sidebarModCount(int count, String detail) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod',
      one: '1 mod',
    );
    return '$_temp0 · $detail';
  }

  @override
  String get updateAvailable => 'Aggiornamento disponibile';

  @override
  String updateClickToDownload(String version) {
    return 'v$version: clicca per scaricare';
  }

  @override
  String get storage => 'Spazio';

  @override
  String storageInMods(String size) {
    return '$size di mod';
  }

  @override
  String storageFreeOf(String free, String total) {
    return '$free liberi su $total';
  }

  @override
  String dropToInstall(String game) {
    return 'Lascia qui per installare in $game';
  }

  @override
  String get dropFolders => 'cartelle';

  @override
  String scanningMods(int done, int total) {
    return 'Stiamo guardando dentro le mod, tra immagini e conflitti… $done di $total';
  }

  @override
  String get skip => 'Salta';

  @override
  String libraryTitle(String game) {
    return 'Libreria di $game';
  }

  @override
  String modsShown(int count, String era) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod in vista',
      one: '1 mod in vista',
    );
    return '$_temp0 · $era';
  }

  @override
  String get learnMore => 'Scopri di più';

  @override
  String get dismiss => 'Chiudi';

  @override
  String get searchMods => 'Cerca mod…';

  @override
  String get viewGrid => 'Griglia';

  @override
  String get viewSmallGrid => 'Schede piccole';

  @override
  String get viewList => 'Elenco';

  @override
  String get viewFolders => 'Cartelle';

  @override
  String get sortTooltip => 'Ordina';

  @override
  String get sortByName => 'Nome (A–Z)';

  @override
  String get sortByRecent => 'Modificate di recente';

  @override
  String get sortByAdded => 'Aggiunte di recente';

  @override
  String get sortBySize => 'Prima le più grandi';

  @override
  String get sortDisabledLast => 'Le disattivate in fondo';

  @override
  String showHiddenMods(int count) {
    return 'Mostra le mod nascoste ($count)';
  }

  @override
  String get exportModList => 'Esporta l\'elenco delle mod…';

  @override
  String get moreFilters => 'Altri filtri';

  @override
  String get libraryRefresh => 'Aggiorna';

  @override
  String get libraryRootFolder => 'Cartella Mods';

  @override
  String get selectionTooltip => 'Seleziona';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionate',
      one: '1 selezionata',
    );
    return '$_temp0';
  }

  @override
  String get selectionSelectAll => 'Seleziona tutto';

  @override
  String get selectionClear => 'Deseleziona';

  @override
  String get selectionEnable => 'Attiva';

  @override
  String get selectionDisable => 'Disattiva';

  @override
  String selectionProgress(int done, int total) {
    return '$done di $total';
  }

  @override
  String selectionDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Disinstallare $count mod?',
      one: 'Disinstallare 1 mod?',
    );
    return '$_temp0';
  }

  @override
  String selectionDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tutti i $count file verranno eliminati dal disco. Non si torna indietro.',
      one: 'Il file verrà eliminato dal disco. Non si torna indietro.',
    );
    return '$_temp0';
  }

  @override
  String get selectionMove => 'Sposta in…';

  @override
  String get newFolder => 'Nuova cartella';

  @override
  String newFolderIn(String folder) {
    return 'Dentro $folder';
  }

  @override
  String get newFolderHint => 'Nome della cartella';

  @override
  String get create => 'Crea';

  @override
  String get move => 'Sposta';

  @override
  String moveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dove sposto $count mod?',
      one: 'Dove sposto 1 mod?',
    );
    return '$_temp0';
  }

  @override
  String get moveBody =>
      'I file cambiano cartella sul disco. Non cambia nient’altro: quello che è disattivato resta disattivato.';

  @override
  String get installFolderTitle => 'Quale cartella?';

  @override
  String installFolderBody(String game) {
    return 'Dove finiscono i file dentro la tua cartella mod di $game.';
  }

  @override
  String get installFolderChoose => 'Scegli';

  @override
  String get installFolderEmpty =>
      'Ancora nessuna sottocartella. Creane una, o lascia tutto nella cartella mod.';

  @override
  String get folderEmptySection => 'Qui non c’è ancora niente';

  @override
  String get install => 'Installa';

  @override
  String filePickerModsLabel(String game) {
    return 'Mod di $game';
  }

  @override
  String get filePickerImagesLabel => 'Immagini';

  @override
  String get installWhereTitle => 'Dove deve andare?';

  @override
  String installWhereBody(String game) {
    return '$game legge le mod da più cartelle. L’app può capirlo dal file, oppure glielo dici tu.';
  }

  @override
  String get installWhereSorted => 'Decidi tu';

  @override
  String get installWhereSortedDesc =>
      'Segue le cartelle che arrivano nel download e sistema il resto per tipo di file.';

  @override
  String get installWhereRemember => 'Non chiedere più';

  @override
  String get destinationSims1Downloads =>
      'Oggetti, hack e quasi tutti i download.';

  @override
  String get destinationSims1Global =>
      'Modifiche che cambiano tutto il gioco base.';

  @override
  String get destinationSims1Objects =>
      'Modifiche ai file degli oggetti del gioco stesso.';

  @override
  String get destinationSims1Skins =>
      'Pelli e teste di tutti i giorni. Compaiono in Crea un Sim.';

  @override
  String get destinationSims1SkinsBuy =>
      'Vestiti in vendita nei negozi dei lotti comunitari.';

  @override
  String get destinationSims1Walls => 'Rivestimenti per pareti.';

  @override
  String get destinationSims1Floors => 'Pavimenti.';

  @override
  String get destinationSims1Roofs => 'Texture per i tetti.';

  @override
  String get prefAskWhereTitle => 'Chiedi dove installare';

  @override
  String get prefAskWhereDesc =>
      'Questo gioco legge le mod da più di una cartella. Scegli la cartella ogni volta invece di lasciar decidere all’app';

  @override
  String get statTotal => 'Totale';

  @override
  String get statEnabled => 'Attive';

  @override
  String get statDisabled => 'Disattive';

  @override
  String get statConflicts => 'Conflitti';

  @override
  String get statTotalTooltip =>
      'Tutte le mod in questa cartella, attive o no.';

  @override
  String get statTotalTooltipClear =>
      'Tutte le mod in questa cartella. Clicca per togliere ricerca e filtri.';

  @override
  String get statEnabledTooltip => 'Le mod che il gioco carica.';

  @override
  String get statEnabledTooltipActive =>
      'Stai vedendo solo le mod attive. Clicca per rivederle tutte.';

  @override
  String get statDisabledTooltip =>
      'Mod che stanno nella cartella ma sono spente.';

  @override
  String get statDisabledTooltipActive =>
      'Stai vedendo solo le mod disattive. Clicca per rivederle tutte.';

  @override
  String get conflictTooltipActive =>
      'Stai vedendo solo le mod in conflitto. Clicca per rivederle tutte.';

  @override
  String get conflictTooltip =>
      'Mod attive che hanno lo stesso nome file di un’altra mod attiva, che sono installate in più versioni, o che sovrascrivono le stesse risorse di gioco. Il gioco tiene solo la copia che carica per ultima: a volte è voluto (mod correttive), spesso no.';

  @override
  String get conflictTooltipClickHint => 'Clicca per vedere solo queste mod.';

  @override
  String get filterAll => 'Tutte';

  @override
  String get emptyFiltered => 'Nessuna mod corrisponde ai filtri';

  @override
  String get emptyNoMods => 'Ancora nessuna mod';

  @override
  String get emptyFilteredHint =>
      'Prova a cancellare la ricerca o a scegliere un altro filtro.';

  @override
  String emptyNoModsHint(String path) {
    return 'La cartella sotto osservazione è questa:\n$path';
  }

  @override
  String get openFolder => 'Apri cartella';

  @override
  String get conflictBadge => 'conflitto';

  @override
  String get duplicateBadge => 'copia';

  @override
  String modInFolder(String folder) {
    return 'in $folder';
  }

  @override
  String get modInModsFolder => 'nella cartella Mods';

  @override
  String setupFoundNoModsFolder(String game) {
    return '$game c’è, ma non ha ancora una cartella mod';
  }

  @override
  String setupNotFound(String game) {
    return 'Cartella delle mod di $game non trovata';
  }

  @override
  String get setupFoundNoModsFolderBody =>
      'La cartella del gioco è su questo computer, solo che non contiene ancora una cartella per le mod. Creala qui sotto, oppure indicane una a mano.';

  @override
  String get setupNotFoundBody =>
      'Forse il gioco non è installato, forse si trova in un posto insolito, oppure la sua cartella delle mod non esiste ancora.';

  @override
  String get foundOnThisComputer => 'TROVATO SU QUESTO COMPUTER';

  @override
  String get chooseFolder => 'Scegli cartella…';

  @override
  String get createItForMe => 'Creala tu';

  @override
  String willBeCreatedAt(String path) {
    return 'Verrà creata in:\n$path';
  }

  @override
  String get checkAgain => 'Controlla di nuovo';

  @override
  String get useThis => 'Usa questa';

  @override
  String get enabled => 'Attiva';

  @override
  String get disabled => 'Disattiva';

  @override
  String get showInFileManager => 'Mostra nel gestore file';

  @override
  String get thumbnailSetTooltip => 'Scegli un’immagine per questa mod';

  @override
  String get thumbnailChangeTooltip => 'Scegli un’altra immagine';

  @override
  String get thumbnailClearTooltip => 'Rimuovi questa immagine';

  @override
  String get uninstallMod => 'Disinstalla la mod';

  @override
  String uninstallConfirmTitle(String title) {
    return 'Disinstallare $title?';
  }

  @override
  String uninstallConfirmBody(String path) {
    return 'Il file verrà eliminato dal disco:\n$path';
  }

  @override
  String uninstallConfirmBodyKept(String path) {
    return 'Puoi recuperarla da «Disinstallate di recente» per 30 giorni:\n$path';
  }

  @override
  String selectionDeleteBodyKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Puoi recuperarle tutte e $count da «Disinstallate di recente» per 30 giorni.',
      one: 'Puoi recuperarla da «Disinstallate di recente» per 30 giorni.',
    );
    return '$_temp0';
  }

  @override
  String get deleteFolderBodyKept =>
      'La cartella sparisce, sottocartelle comprese. Puoi recuperare le sue mod da «Disinstallate di recente» per 30 giorni, ma tutto il resto è perso per sempre.';

  @override
  String get prefKeepRemovedTitle =>
      'Conserva le mod disinstallate per 30 giorni';

  @override
  String get prefKeepRemovedDesc =>
      'Così puoi recuperarle. Se lo disattivi vengono eliminate subito e lo spazio si libera';

  @override
  String sectionRemovedMods(String game) {
    return 'DISINSTALLATE DI RECENTE · $game';
  }

  @override
  String get removedModsTitle => 'Disinstallate di recente';

  @override
  String get removedModsMenu => 'Disinstallate di recente…';

  @override
  String get removedModsDesc =>
      'Hai cambiato idea? Le mod che disinstalli restano qui per 30 giorni';

  @override
  String get removedModsShow => 'Mostra';

  @override
  String get removedModsEmpty =>
      'Per ora non c’è niente. Le mod che disinstalli aspettano qui 30 giorni, nel caso le rivolessi.';

  @override
  String get removedModsRestore => 'Recupera';

  @override
  String get removedModsRestoreAll => 'Recupera tutte';

  @override
  String get removedModsErase => 'Elimina tutte per sempre';

  @override
  String removedModsEraseConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Eliminare tutte e $count le mod per sempre? Non si torna indietro.',
      one: 'Eliminare questa mod per sempre? Non si torna indietro.',
    );
    return '$_temp0';
  }

  @override
  String errorBulkRestoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod non si sono potute recuperare',
      one: '1 mod non si è potuta recuperare',
    );
    return '$_temp0 - forse c’è già un file con quel nome, o la cartella è protetta da scrittura.';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get uninstall => 'Disinstalla';

  @override
  String conflictSameFileHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre $count mod attive sono esattamente lo stesso file:',
      one: 'Un’altra mod attiva è esattamente lo stesso file:',
    );
    return '$_temp0';
  }

  @override
  String conflictSameNameHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre $count mod attive hanno lo stesso nome file:',
      one: 'Un’altra mod attiva ha lo stesso nome file:',
    );
    return '$_temp0';
  }

  @override
  String conflictVersionHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre $count mod attive sembrano versioni diverse di questa mod:',
      one: 'Un’altra mod attiva sembra una versione diversa di questa mod:',
    );
    return '$_temp0';
  }

  @override
  String conflictResourcesHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Altre $count mod attive sovrascrivono le stesse risorse di gioco:',
      one: 'Un’altra mod attiva sovrascrive le stesse risorse di gioco:',
    );
    return '$_temp0';
  }

  @override
  String sharedResources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risorse in comune',
      one: '1 risorsa in comune',
    );
    return '$_temp0';
  }

  @override
  String get conflictSameFileBody =>
      'La scansione dei duplicati ha letto questi file e combaciano byte per byte: non sono due mod che litigano, è lo stesso download finito più volte nella tua cartella. Tienine una ed elimina il resto: nel gioco non cambia niente e ti riprendi lo spazio.';

  @override
  String get conflictSameNameBody =>
      'Due nomi identici di solito vogliono dire che la stessa mod è installata due volte, o che i pacchetti di due creator si pestano i piedi. Il gioco carica le risorse che si sovrappongono in un ordine imprevedibile: tienine una e disattiva o elimina il resto.';

  @override
  String get conflictVersionBody =>
      'Avere più versioni della stessa mod installate fa sì che il gioco carichi le risorse che si sovrappongono in un ordine imprevedibile: tieni la più recente e disattiva o elimina le altre.';

  @override
  String get conflictResourcesBody =>
      'Questi pacchetti contengono risorse con gli stessi identificatori, quindi il gioco tiene solo la copia che carica per ultima. Può essere voluto (le mod correttive e gli override coprono di proposito le risorse di un’altra mod), ma tra mod che non c’entrano nulla significa che una delle due smette di funzionare senza dire niente: tieni quella che vuoi e disattiva le altre.';

  @override
  String get conflictIgnore => 'Ignora';

  @override
  String get conflictIgnoreTooltip =>
      'Se questo conflitto è voluto, nascondilo. La mod non cambia in nulla, e puoi rimettere l\'avviso da questa pagina o dalle impostazioni.';

  @override
  String get conflictRestore => 'Rimetti';

  @override
  String advisoryBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dei tuoi mod hanno problemi noti',
      one: 'Uno dei tuoi mod ha un problema noto',
    );
    return '$_temp0';
  }

  @override
  String get advisoryShow => 'Dai un\'occhiata';

  @override
  String get advisoryShowAll => 'Mostra tutti i mod';

  @override
  String get advisoryBadge => 'problema';

  @override
  String get advisoryBrokenHeading => 'Questo mod è segnalato come rotto';

  @override
  String get advisoryBrokenBody =>
      'Altri giocatori segnalano che questo manda in crash il gioco. Disattivarlo è il modo più veloce per capire se è lui il colpevole.';

  @override
  String get advisoryOutdatedHeading =>
      'C\'è una versione più recente di questo mod';

  @override
  String get advisoryOutdatedBody =>
      'La versione che hai è proprio quella che dà problemi. Scaricare l\'ultima del creator dovrebbe sistemare tutto.';

  @override
  String get advisoryCautionHeading => 'Da tenere d\'occhio';

  @override
  String get advisoryCautionBody =>
      'Per la maggior parte funziona, ma ogni tanto fa i capricci. Vale la pena disattivarlo se stai cercando un problema.';

  @override
  String advisorySince(String since) {
    return 'Da $since';
  }

  @override
  String get advisoryOpenLink => 'Apri la pagina del creator';

  @override
  String get advisorySource => 'Segnalato da altri giocatori, non dal gioco.';

  @override
  String modInDirectory(String dir) {
    return 'in $dir';
  }

  @override
  String get factVersion => 'Versione';

  @override
  String get factFormat => 'Formato';

  @override
  String get factSize => 'Dimensione';

  @override
  String get factType => 'Tipo';

  @override
  String get factModified => 'Modificata';

  @override
  String get factDownloads => 'Download';

  @override
  String get factIgnoredConflicts => 'Ignorati';

  @override
  String ignoredConflictsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conflitti',
      one: '1 conflitto',
    );
    return '$_temp0';
  }

  @override
  String get statusHeading => 'Stato';

  @override
  String get statusEnabledBody =>
      'Questa mod è attiva: il gioco la caricherà al prossimo avvio.';

  @override
  String statusDisabledBody(String marker) {
    return 'Questa mod è disattivata: il file resta sul disco con il contrassegno «$marker» così il gioco lo salta. Puoi riattivarla quando vuoi, non viene eliminato niente.';
  }

  @override
  String get fileOnDisk => 'File sul disco';

  @override
  String get insideThePackage => 'Dentro il pacchetto';

  @override
  String resourcesTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risorse in tutto',
      one: '1 risorsa in tutto',
    );
    return '$_temp0';
  }

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionModManagement => 'GESTIONE DELLE MOD';

  @override
  String get sectionAppearance => 'ASPETTO';

  @override
  String get sectionLanguage => 'LINGUA';

  @override
  String get sectionPrivacy => 'PRIVACY';

  @override
  String sectionModsFolder(String game) {
    return 'CARTELLA MOD · $game';
  }

  @override
  String sectionGameCaches(String game) {
    return 'CACHE DEL GIOCO · $game';
  }

  @override
  String sectionIgnoredConflicts(String game) {
    return 'CONFLITTI IGNORATI · $game';
  }

  @override
  String sectionShopFolder(String game) {
    return 'THE EXCHANGE · $game';
  }

  @override
  String get prefShopFolderTitle => 'Dove finiscono i mod di The Exchange';

  @override
  String prefShopFolderDesc(String folder) {
    return 'Le installazioni vanno in $folder';
  }

  @override
  String get sectionFeedback => 'FEEDBACK';

  @override
  String get sectionAbout => 'INFORMAZIONI';

  @override
  String get prefWarnConflictsTitle => 'Avvisa dei conflitti';

  @override
  String get prefWarnConflictsDesc =>
      'Segnala le mod attive che ripetono un nome file o che sovrascrivono le stesse risorse di gioco di un’altra mod';

  @override
  String get prefConflictKindsTitle => 'Di quali conflitti avvisare';

  @override
  String get prefConflictKindsDesc =>
      'Disattiva i tipi che non vuoi vedere segnalati. Gli altri restano come sono';

  @override
  String get conflictKindSameFile => 'Copie identiche';

  @override
  String get conflictKindSameName => 'Stesso nome file';

  @override
  String get conflictKindVersions => 'Versioni diverse';

  @override
  String get conflictKindResources => 'Risorse condivise';

  @override
  String get prefConfirmDeleteTitle => 'Chiedi conferma prima di disinstallare';

  @override
  String get prefConfirmDeleteDesc =>
      'Chiedi prima di eliminare dal disco il file di una mod';

  @override
  String get prefShowDisabledTitle => 'Mostra le mod disattivate';

  @override
  String get prefShowDisabledDesc =>
      'Tiene le mod disattivate visibili nella libreria invece di nasconderle';

  @override
  String get prefDisabledSuffixTitle => 'Marcatore delle mod disattivate';

  @override
  String get prefDisabledSuffixDesc =>
      'Quello che viene aggiunto al nome del file quando disattivi una mod. Cambialo per farlo combaciare con un altro gestore (CC Magic usa .off); l’app legge comunque entrambi, e le mod già disattivate tengono il nome che hanno';

  @override
  String get prefDisabledSuffixInvalid =>
      'Serve un punto e qualche lettera o numero, tipo .off';

  @override
  String get prefExperimentalPacksTitle =>
      'Interruttori pacchetti sperimentali';

  @override
  String get prefExperimentalPacksDesc =>
      'Permette di disattivare i pacchetti di questo gioco. Non provato su questa edizione, e un vicinato giocato con un pacchetto può rompersi senza: fai prima una copia dei salvataggi';

  @override
  String get prefScanArtworkTitle => 'Analizza dentro le mod';

  @override
  String get prefScanArtworkDesc =>
      'Guarda dentro i file delle mod mentre la libreria carica, per tirarne fuori le immagini, capire cosa contengono e trovare le mod che sovrascrivono le stesse risorse';

  @override
  String get prefSoundEffectsTitle => 'Effetti sonori';

  @override
  String get prefSoundEffectsDesc =>
      'Riproduce i suoni classici dell’interfaccia di The Sims su clic, interruttori e avvisi';

  @override
  String get prefAnalyticsTitle => 'Condividi dati d’uso anonimi';

  @override
  String get prefAnalyticsDesc =>
      'Invia statistiche d’uso e segnalazioni di crash anonime per aiutare a migliorare l’app. Non include mai nomi di mod, percorsi di file o qualsiasi cosa personale';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeDesc =>
      'Chiaro o scuro. «Sistema» segue l’impostazione del tuo computer.';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get appThemeTitle => 'Tema dell’app';

  @override
  String get appThemeDesc =>
      'L’aspetto di tutta l’app. Resta lo stesso, qualunque gioco tu stia gestendo.';

  @override
  String get appThemeDefault => 'Predefinito';

  @override
  String get languageTitle => 'Lingua dell’app';

  @override
  String get languageDesc =>
      'Scegli in che lingua vedere l’app. «Sistema» segue la lingua del tuo computer.';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get translatorsTitle => 'Tradotto da';

  @override
  String get translatorsDesc =>
      'L’app parla dodici lingue grazie a questi simmer.';

  @override
  String get sectionStartup => 'AVVIO';

  @override
  String get prefDefaultGameTitle => 'Gioco all’avvio';

  @override
  String get prefDefaultGameDesc => 'Con quale libreria parte l’app';

  @override
  String get defaultGameAuto => 'Automatico';

  @override
  String get prefSetupGuideTitle => 'Guida iniziale';

  @override
  String get prefSetupGuideDesc =>
      'Rifai il giro delle domande del primo avvio';

  @override
  String get onboardingReplay => 'Rifallo';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingSkipIntro => 'Salta l’intro';

  @override
  String get onboardingBack => 'Indietro';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingFinish => 'Apri la libreria';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Ciao! Sistemiamo tutto';

  @override
  String get onboardingWelcomeBody =>
      'Due domande veloci e le tue mod sono pronte. Ci vuole meno di un minuto, e tutto si può cambiare dopo nelle Impostazioni.';

  @override
  String get onboardingGamesTitle => 'Stiamo cercando i tuoi giochi';

  @override
  String get onboardingGamesBody =>
      'Guardiamo nei soliti posti per ogni gioco e per la cartella da cui legge le mod.';

  @override
  String get onboardingScanning => 'Sto ancora cercando…';

  @override
  String onboardingGamesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giochi trovati',
      one: '1 gioco trovato',
      zero: 'Ancora niente',
    );
    return '$_temp0';
  }

  @override
  String onboardingGameMods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod già installate',
      one: '1 mod già installata',
      zero: 'Cartella mod pronta',
    );
    return '$_temp0';
  }

  @override
  String get onboardingGameMissing => 'Non è su questo computer';

  @override
  String get onboardingNoGamesTitle => 'Non abbiamo trovato niente';

  @override
  String get onboardingNoGamesBody =>
      'Nessun problema. Indica tu una cartella mod nelle Impostazioni e funziona tutto uguale.';

  @override
  String get onboardingFavoriteTitle => 'A quale giochi di più?';

  @override
  String get onboardingFavoriteBody =>
      'L’app si aprirà sempre su questo gioco. Puoi passare da un gioco all’altro quando vuoi dalla barra laterale.';

  @override
  String get onboardingLookTitle => 'Fallo tuo';

  @override
  String get onboardingLookBody =>
      'Tutta l’app indossa l’aspetto che scegli, qualunque gioco tu stia gestendo. Scegli come deve apparire e come deve suonare.';

  @override
  String get onboardingLibraryTitle => 'Come si legge la tua libreria';

  @override
  String get onboardingLibraryBody =>
      'Due cose da decidere adesso, perché cambiano quello che la libreria ti mostra.';

  @override
  String get onboardingDoneTitle => 'Tutto pronto!';

  @override
  String get onboardingDoneBody =>
      'La tua libreria è carica e ti aspetta. Trascina un file mod sulla finestra quando vuoi installarne una, e cambia tutto questo nelle Impostazioni.';

  @override
  String get folderNotFound => 'Non trovata. Scegli una cartella';

  @override
  String get folderNotLocated =>
      'Il gioco (o la sua cartella delle mod) non è stato trovato automaticamente';

  @override
  String folderSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod',
      one: '1 mod',
    );
    return '$_temp0 · $size sul disco';
  }

  @override
  String get customFolder => 'cartella personalizzata';

  @override
  String get change => 'Cambia…';

  @override
  String get resetToAuto => 'Torna ad automatica';

  @override
  String createDefaultFolderAt(String path) {
    return 'Crea la cartella predefinita (con i file che servono al gioco) in:\n$path';
  }

  @override
  String get createFolder => 'Crea cartella';

  @override
  String get alsoFoundOnThisComputer => 'Trovate anche su questo computer:';

  @override
  String get clearCacheTitle => 'Svuota i file di cache';

  @override
  String clearCacheDesc(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina $count file di cache ($size)',
      one: 'Elimina 1 file di cache ($size)',
    );
    return '$_temp0 così i contenuti appena aggiunti o rimossi si vedono; il gioco li ricostruisce al prossimo avvio';
  }

  @override
  String get clearCaches => 'Svuota la cache';

  @override
  String get ignoredConflictsTitle => 'Conflitti che stai ignorando';

  @override
  String ignoredConflictsDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count conflitti che hai detto all\'app di non segnalare più. Rimettili per rivederli nella libreria',
      one:
          'Un conflitto che hai detto all\'app di non segnalare più. Rimettilo per rivederlo nella libreria',
    );
    return '$_temp0';
  }

  @override
  String get ignoredConflictsReset => 'Rimettili tutti';

  @override
  String get reportBugTitle => 'Segnala un bug';

  @override
  String get reportBugDesc =>
      'Apre una segnalazione su GitHub con versione dell’app, sistema operativo e gioco attuale già compilati';

  @override
  String get reportBugButton => 'Segnala…';

  @override
  String get suggestFeatureTitle => 'Proponi una funzione';

  @override
  String get suggestFeatureDesc =>
      'Ti manca qualcosa? Dicci cosa renderebbe migliore il gestore di mod';

  @override
  String get suggestFeatureButton => 'Proponi…';

  @override
  String get wikiTitle => 'Guida e FAQ';

  @override
  String get wikiDesc =>
      'Come installare le mod, sistemare il rilevamento delle cartelle e altro ancora, sulla wiki del progetto';

  @override
  String get wikiButton => 'Apri la wiki';

  @override
  String aboutTagline(String version, String series) {
    return 'Versione $version · Gestore di mod per $series';
  }

  @override
  String updateIsAvailable(String version) {
    return 'La versione $version è disponibile';
  }

  @override
  String get noUpdateFound => 'Nessun aggiornamento';

  @override
  String get updateCheckFailed =>
      'Non riesco a raggiungere GitHub. Riprova tra un po\'.';

  @override
  String getVersion(String version) {
    return 'Scarica la v$version';
  }

  @override
  String get checkingForUpdates => 'Controllo…';

  @override
  String get checkForUpdates => 'Cerca aggiornamenti';

  @override
  String get categoryPackage => 'Pacchetto';

  @override
  String get categoryScript => 'Script';

  @override
  String get categoryObject => 'Oggetto';

  @override
  String get categoryArchive => 'Archivio';

  @override
  String get categorySkin => 'Skin';

  @override
  String get categoryTexture => 'Texture';

  @override
  String get categoryWall => 'Muro';

  @override
  String get categoryFloor => 'Pavimento';

  @override
  String get categoryWorld => 'Mondo';

  @override
  String get categorySettings => 'Impostazioni';

  @override
  String get contentCasParts => 'elementi CAS';

  @override
  String get contentObjects => 'oggetti';

  @override
  String get contentTunings => 'tuning';

  @override
  String get contentBehaviors => 'comportamenti';

  @override
  String get contentTextTables => 'tabelle di testo';

  @override
  String get contentTextures => 'texture';

  @override
  String get contentMeshes => 'mesh';

  @override
  String get modKindCas => 'CAS';

  @override
  String get modKindBuildBuy => 'Costruzioni';

  @override
  String get modKindGameplay => 'Gameplay';

  @override
  String get modKindScript => 'Script';

  @override
  String errorNoModFiles(String extensions, String name) {
    return 'Nessun file di mod ($extensions) dentro $name.';
  }

  @override
  String errorUnreadableArchive(String name) {
    return '$name non è un archivio che l’app riesca a leggere.';
  }

  @override
  String errorNoUnpacker(String format, String name) {
    return 'Su questo computer non c’è niente che sappia aprire gli archivi $format. Estrai $name per conto tuo e installa i file che ci sono dentro.';
  }

  @override
  String errorNoUnpackerLinux(String format, String name) {
    return 'Su questo computer non c’è niente che sappia aprire gli archivi $format. Installa p7zip e riprova, oppure estrai $name per conto tuo e installa i file che ci sono dentro.';
  }

  @override
  String errorNoUnpackerLinuxRar(String format, String name) {
    return 'Su questo computer non c’è niente che sappia aprire gli archivi $format. Installa p7zip o unrar e riprova, oppure estrai $name per conto tuo e installa i file che ci sono dentro.';
  }

  @override
  String errorUnpackFailed(String name) {
    return 'Non è stato possibile estrarre $name. Potrebbe avere una password, essere una parte di un archivio diviso o un download danneggiato. Estrailo a mano e installa i file che ci sono dentro.';
  }

  @override
  String errorSims3PackUnreadable(String name) {
    return '$name non è un pacchetto di The Sims 3 che questa app riesca a leggere.';
  }

  @override
  String errorSims3PackWorld(String name) {
    return '$name è un mondo, non contenuto personalizzato. Installalo con il Launcher di The Sims 3: il gioco tiene i mondi fuori dalla cartella delle mod.';
  }

  @override
  String errorSims3PackLibrary(String name) {
    return '$name è un lotto o una famiglia, non contenuto personalizzato. Installalo con il Launcher di The Sims 3: finisce nella tua Libreria nel gioco.';
  }

  @override
  String errorInstallFailed(String name, String reason) {
    return 'Non è stato possibile installare «$name»: $reason. Se continua a non funzionare, estrailo a mano e installa i file che ci sono dentro.';
  }

  @override
  String errorInstallFailedRaw(String name, String reason) {
    return 'Non è stato possibile installare «$name»: $reason';
  }

  @override
  String errorFileInUseDelete(String name) {
    return 'Non è stato possibile eliminare «$name»: lo sta usando un altro programma (il gioco è aperto?) oppure è protetto da scrittura. Chiudi quello che lo sta usando e riprova.';
  }

  @override
  String errorFileInUseRename(String name) {
    return 'Non è stato possibile rinominare «$name»: lo sta usando un altro programma (il gioco è aperto?) oppure è protetto da scrittura. Chiudi quello che lo sta usando e riprova.';
  }

  @override
  String errorFileNameTaken(String name) {
    return 'In quella cartella c’è già un “$name”. Rinomina uno dei due e riprova.';
  }

  @override
  String errorFolderNameBad(String name) {
    return '“$name” non va bene come nome di cartella. Provane uno senza barre e senza caratteri che il sistema tiene per sé.';
  }

  @override
  String errorFolderTooDeep(int levels) {
    return 'Il gioco guarda solo $levels cartelle in profondità dentro la cartella delle mod, quindi nulla di più in basso verrebbe caricato.';
  }

  @override
  String errorBulkMoveFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod non si sono potute spostare',
      one: '1 mod non si è potuta spostare',
    );
    return '$_temp0 - forse le sta usando un altro programma (il gioco è aperto?), sono protette da scrittura, o nella cartella c’è già un file con lo stesso nome.';
  }

  @override
  String errorBulkToggleFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod non si sono potute cambiare',
      one: '1 mod non si è potuta cambiare',
    );
    return '$_temp0 - forse le sta usando un altro programma (il gioco è aperto?) o sono protette da scrittura.';
  }

  @override
  String errorBulkRemoveFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod non si sono potute eliminare',
      one: '1 mod non si è potuta eliminare',
    );
    return '$_temp0 - forse le sta usando un altro programma (il gioco è aperto?) o sono protette da scrittura.';
  }

  @override
  String errorFileMissing(String name) {
    return '«$name» non è più nella cartella dei mod: forse un altro programma l’ha spostato o eliminato.';
  }

  @override
  String errorFileWriteRefused(String name, String reason) {
    return 'Non è stato possibile modificare «$name»: $reason. Se i tuoi mod stanno su un’unità di rete o rimovibile, controlla che sia ancora collegata e non di sola lettura.';
  }

  @override
  String get requirementMedievalModLoader =>
      'The Sims Medieval non può eseguire mod di script o core senza il file loader della community nella cartella Game\\Bin del gioco. I contenuti personalizzati funzionano lo stesso, il resto no.';

  @override
  String get requirementSims4ModsOff =>
      'Il gioco ha contenuti personalizzati e mod disattivati nelle sue Opzioni di gioco, quindi non sta caricando niente. Riattivali da Opzioni → Opzioni di gioco → Altro e riavvia il gioco.';

  @override
  String get requirementSims4ScriptModsOff =>
      'Qui hai delle mod di script, ma il gioco ha «Consenti mod di script» disattivato nelle Opzioni di gioco. Gli aggiornamenti lo resettano.';

  @override
  String get requirementGetFile => 'Dove trovarlo';

  @override
  String tooDeepBanner(int count, int levels) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ci sono $count mod',
      one: 'C’è una mod',
    );
    return '$_temp0 in una sottocartella che il gioco non legge. Scende solo di $levels cartelle: spostale più in alto e funzioneranno.';
  }

  @override
  String get tooDeepShow => 'Fammi vedere';

  @override
  String get duplicatesFind => 'Trova i mod doppioni';

  @override
  String duplicatesScanning(int done, int total) {
    return 'Sto leggendo i mod che potrebbero essere doppioni… $done di $total';
  }

  @override
  String get duplicatesStop => 'Ferma';

  @override
  String duplicatesBanner(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod sono lo stesso identico file di un altro',
      one: 'Un mod è lo stesso identico file di un altro',
    );
    return '$_temp0 - sono $size che ti riprendi.';
  }

  @override
  String get duplicatesShow => 'Mostrameli';

  @override
  String get duplicatesSelectExtras => 'Spunta le copie in più';

  @override
  String get duplicatesClean => 'Qui non c’è niente di doppio.';

  @override
  String get duplicatesDismiss => 'Ok';

  @override
  String tagTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tag di $count mod',
      one: 'Tag di questo mod',
    );
    return '$_temp0';
  }

  @override
  String get tagBody =>
      'I tuoi tag, per ritrovare le cose dopo. Toccane uno per metterlo o toglierlo.';

  @override
  String get tagHint => 'Nuovo tag';

  @override
  String get tagAdd => 'Aggiungi';

  @override
  String get tagDone => 'Fatto';

  @override
  String get tagHeading => 'Tag';

  @override
  String get tagAddFirst => 'Aggiungi un tag';

  @override
  String tagRemove(String tag) {
    return 'Togli «$tag»';
  }

  @override
  String get selectionTag => 'Tagga…';

  @override
  String get selectionHide => 'Nascondi dalla libreria';

  @override
  String get selectionUnhide => 'Mostra di nuovo nella libreria';

  @override
  String folderAlsoReading(String folders) {
    return 'Il tuo gioco legge anche $folders, quindi i mod che stanno lì sono in questa libreria pure loro.';
  }

  @override
  String errorFolderUnreadable(String folder) {
    return 'Non è stato possibile aprire «$folder». Scegli una cartella su un disco che questo computer riesce a raggiungere: un telefono, una fotocamera o un’unità di rete scollegata non possono ospitare i tuoi mod.';
  }

  @override
  String errorNoWriteAccess(String folder) {
    return 'L’app non ha il permesso di scrivere in «$folder». Il sistema protegge quella cartella: dai al tuo account l’accesso in scrittura, o scegli un’altra cartella nelle Impostazioni.';
  }

  @override
  String get errorThumbnailUnreadable =>
      'Quel file non è un’immagine che l’app sa disegnare. Prova con un PNG o un JPEG.';

  @override
  String errorThumbnailTooBig(String limit) {
    return 'Quell’immagine è troppo grande: il massimo è $limit MB. Prova con una copia più piccola.';
  }

  @override
  String get folderReadOnlyBanner =>
      'Questa cartella dei mod è di sola lettura, quindi installare e rimuovere mod non funzionerà finché il tuo account non potrà scriverci.';

  @override
  String get elevatedNoDropBanner =>
      'Stai eseguendo come amministratore, quindi Windows non ti fa trascinare i file sulla finestra. Usa il pulsante Installa: quello funziona ancora.';

  @override
  String errorShopDownload(String name) {
    return '«$name» non si è scaricata da The Exchange. Controlla la connessione e riprova.';
  }

  @override
  String errorShopNoModFiles(String name) {
    return 'Dentro “$name” non c’è niente che questo gioco possa installare. Forse non è nemmeno una mod - usa Scarica per salvare il file dove vuoi tu.';
  }

  @override
  String get errorShopListingNotFound =>
      'Quella mod non è più su The Exchange. Forse è stata tolta.';

  @override
  String get errorShopListingUnknownGame =>
      'Quella mod è per un gioco che questa versione dell’app non conosce ancora. Prova ad aggiornare.';

  @override
  String errorPackToggleFailed(String pack) {
    return 'Non sono riuscito a cambiare $pack. Chiudi il gioco e riprova.';
  }

  @override
  String get errorPackNoUserData =>
      'Non trovo la cartella delle impostazioni del gioco, quindi non c’è dove segnare quali pacchetti saltare. Avvia il gioco una volta prima.';

  @override
  String get errorPackNeedsAdmin =>
      'Windows non ha lasciato che l’app lo cambiasse. Riavviala come amministratore e riprova.';

  @override
  String get errorPackNotSupported =>
      'Su questo sistema i pacchetti non si possono attivare o disattivare.';

  @override
  String get errorPackIsTheGame =>
      'Quello è il pacchetto da cui parte il gioco, quindi deve restare attivo.';

  @override
  String get errorPackToggleRefused =>
      'Non sono riuscito a cambiare quel pacchetto. Chiudi il gioco e riprova.';

  @override
  String get eraClassic => 'Classico';

  @override
  String get eraNightlife => 'Nightlife';

  @override
  String get eraAmbitions => 'Ambitions';

  @override
  String get eraModern => 'Moderno';

  @override
  String get eraMedieval => 'Medievale';

  @override
  String get navPacks => 'Pacchetti';

  @override
  String get packsScanning => 'Sto cercando i tuoi pacchetti…';

  @override
  String get packsEmptyTitle => 'Nessun pacchetto trovato';

  @override
  String packsEmptyBody(String game) {
    return 'O $game non è installato dove l’app riesce a vederlo, oppure non ci sono ancora pacchetti accanto.';
  }

  @override
  String get packsRescan => 'Controlla di nuovo';

  @override
  String packsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacchetti installati',
      one: '1 pacchetto installato',
    );
    return '$_temp0';
  }

  @override
  String packsSummaryWithOff(int count, int off) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacchetti attivi',
      one: '1 pacchetto attivo',
    );
    return '$_temp0, $off disattivati';
  }

  @override
  String get packsOff => 'Disattivato';

  @override
  String get packsInstalled => 'Installato';

  @override
  String get packsNeedAdmin =>
      'Attivare e disattivare questi pacchetti richiede i permessi di amministratore, perché è lì che il gioco tiene il suo elenco. Riavvia l’app come amministratore per cambiarli: intanto il trascinamento smette di funzionare, quindi conviene tornare indietro dopo.';

  @override
  String get packsExperimentalTitle => 'Disattivarli è sperimentale';

  @override
  String get packsExperimentalOff =>
      'Funziona come ha sempre funzionato su questo gioco, ma nessuno l’ha provato su questa edizione, e un vicinato con cui hai giocato con un pacchetto può rompersi se lo apri senza. Vederli non fa danni. Attiva gli interruttori sperimentali nelle Impostazioni se vuoi provarci lo stesso.';

  @override
  String get packsExperimentalOn =>
      'Fai prima una copia dei tuoi vicinati. Un vicinato con cui hai giocato con un pacchetto può rompersi se lo apri senza, e da qui non si torna indietro: riattivare il pacchetto non sempre recupera il salvataggio.';

  @override
  String packsRestartNotice(String game) {
    return 'Riavvia $game perché abbia effetto. I tuoi pacchetti restano installati comunque.';
  }

  @override
  String packsAllOwnedSims4(String expansions, String gamePacks) {
    return '$expansions espansioni. $gamePacks game pack. Comprati tutti, certo.';
  }

  @override
  String get packKindExpansions => 'Espansioni';

  @override
  String get packKindGamePacks => 'Game Pack';

  @override
  String get packKindStuffPacks => 'Stuff Pack';

  @override
  String get packKindKits => 'Kit';

  @override
  String get packKindFreePacks => 'Pacchetti gratuiti';

  @override
  String get navSaves => 'Salvataggi';

  @override
  String get savesScanning => 'Lettura dei tuoi salvataggi…';

  @override
  String get savesEmptyTitle => 'Nessun salvataggio trovato';

  @override
  String savesEmptyBody(String game) {
    return 'Quando giochi a $game e salvi, i tuoi mondi compaiono qui: famiglie, foto e tutto il resto.';
  }

  @override
  String get savesRescan => 'Cerca di nuovo';

  @override
  String savesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salvataggi trovati',
      one: '1 salvataggio trovato',
    );
    return '$_temp0';
  }

  @override
  String savesLastSaved(String date) {
    return 'Ultimo salvataggio: $date';
  }

  @override
  String get savesShowInFolder => 'Mostra nella cartella';

  @override
  String savesBackups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backup',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String get savesTabHouseholds => 'Famiglie';

  @override
  String get savesTabAlbum => 'Album fotografico';

  @override
  String get savesTabStats => 'Statistiche';

  @override
  String savesNeighborhood(int number) {
    return 'Quartiere $number';
  }

  @override
  String get savesOtherHouseholds => 'PNG e altre famiglie';

  @override
  String savesSimCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sim',
      one: '1 Sim',
    );
    return '$_temp0';
  }

  @override
  String get savesFunds => 'Fondi';

  @override
  String get savesRooms => 'Stanze';

  @override
  String savesBedsBaths(int beds, int baths) {
    return '$beds camere · $baths bagni';
  }

  @override
  String savesByCreator(String name) {
    return 'di $name';
  }

  @override
  String get savesMembers => 'Membri';

  @override
  String get savesRelationships => 'Relazioni';

  @override
  String get savesUnknownSim => 'Sim sconosciuto';

  @override
  String get savesStatSims => 'Sim';

  @override
  String get savesStatHouseholds => 'Famiglie';

  @override
  String get savesStatNetWorth => 'Patrimonio';

  @override
  String get savesStatWorlds => 'Mondi';

  @override
  String get savesStatPhotos => 'Foto';

  @override
  String savesAcrossHouseholds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count famiglie',
      one: 'in 1 famiglia',
    );
    return '$_temp0';
  }

  @override
  String savesPlayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giocate',
      one: '1 giocata',
    );
    return '$_temp0';
  }

  @override
  String get savesSizeOnDisk => 'Spazio su disco';

  @override
  String get savesLifeStages => 'Fasi della vita';

  @override
  String get savesTopSkills => 'Abilità più alte in questo salvataggio';

  @override
  String get savesSaveInfo => 'File di salvataggio';

  @override
  String get savesLastSavedLabel => 'Ultimo salvataggio';

  @override
  String get savesGameVersion => 'Versione del gioco';

  @override
  String get savesDescription => 'Descrizione';

  @override
  String get savesAgeInfant => 'Neonato';

  @override
  String get savesAgeBaby => 'Bebè';

  @override
  String get savesAgeToddler => 'Bimbo';

  @override
  String get savesAgeChild => 'Bambino';

  @override
  String get savesAgeTeen => 'Adolescente';

  @override
  String get savesAgeYoungAdult => 'Giovane adulto';

  @override
  String get savesAgeAdult => 'Adulto';

  @override
  String get savesAgeElder => 'Anziano';

  @override
  String get savesGenderMale => 'Maschio';

  @override
  String get savesGenderFemale => 'Femmina';

  @override
  String get savesSkillCooking => 'Cucina';

  @override
  String get savesSkillMechanical => 'Meccanica';

  @override
  String get savesSkillCharisma => 'Carisma';

  @override
  String get savesSkillBody => 'Corpo';

  @override
  String get savesSkillLogic => 'Logica';

  @override
  String get savesSkillCreativity => 'Creatività';

  @override
  String get savesSkillCleaning => 'Pulizia';

  @override
  String get savesPersonalityNeat => 'Ordinato';

  @override
  String get savesPersonalityOutgoing => 'Estroverso';

  @override
  String get savesPersonalityActive => 'Attivo';

  @override
  String get savesPersonalityPlayful => 'Giocherellone';

  @override
  String get savesPersonalityNice => 'Gentile';

  @override
  String get savesZodiacAries => 'Ariete';

  @override
  String get savesZodiacTaurus => 'Toro';

  @override
  String get savesZodiacGemini => 'Gemelli';

  @override
  String get savesZodiacCancer => 'Cancro';

  @override
  String get savesZodiacLeo => 'Leone';

  @override
  String get savesZodiacVirgo => 'Vergine';

  @override
  String get savesZodiacLibra => 'Bilancia';

  @override
  String get savesZodiacScorpio => 'Scorpione';

  @override
  String get savesZodiacSagittarius => 'Sagittario';

  @override
  String get savesZodiacCapricorn => 'Capricorno';

  @override
  String get savesZodiacAquarius => 'Acquario';

  @override
  String get savesZodiacPisces => 'Pesci';

  @override
  String get savesAspirationRomance => 'Romanticismo';

  @override
  String get savesAspirationFamily => 'Famiglia';

  @override
  String get savesAspirationFortune => 'Fortuna';

  @override
  String get savesAspirationPopularity => 'Popolarità';

  @override
  String get savesAspirationKnowledge => 'Conoscenza';

  @override
  String get savesAspirationGrowUp => 'Crescita';

  @override
  String get savesAspirationPleasure => 'Piacere';

  @override
  String get savesAspirationGrilledCheese => 'Toast al formaggio';

  @override
  String get savesRelCrush => 'cotta';

  @override
  String get savesRelLove => 'innamorati';

  @override
  String get savesRelEngaged => 'fidanzati';

  @override
  String get savesRelMarried => 'sposati';

  @override
  String get savesRelFriends => 'amici';

  @override
  String get savesRelBestFriends => 'migliori amici';

  @override
  String get savesRelSteady => 'coppia fissa';

  @override
  String get savesRelEnemies => 'nemici';

  @override
  String get savesPhotoFamilyPortrait => 'Ritratto di famiglia';

  @override
  String get savesPhotoLot => 'Lotto';

  @override
  String get savesPhotoSim => 'Ritratto di Sim';

  @override
  String get savesPhotoSnapshot => 'Istantanea';

  @override
  String get savesProperty => 'Patrimonio';

  @override
  String get savesGhost => 'fantasma';

  @override
  String savesCareerLevel(String career, int level) {
    return '$career · livello $level';
  }

  @override
  String get savesSpeciesLargeDog => 'cane';

  @override
  String get savesSpeciesSmallDog => 'cane piccolo';

  @override
  String get savesSpeciesCat => 'gatto';

  @override
  String get savesOccultVampire => 'vampiro';

  @override
  String get savesOccultZombie => 'zombie';

  @override
  String get savesOccultWerewolf => 'licantropo';

  @override
  String get savesOccultPlantSim => 'PlantSim';

  @override
  String get savesOccultAlien => 'alieno';

  @override
  String get savesOccultServo => 'servo';

  @override
  String get savesOccultWitch => 'strega';

  @override
  String get savesOccultBigfoot => 'Bigfoot';

  @override
  String get savesOccultFairy => 'fata';

  @override
  String get savesOccultGenie => 'genio';

  @override
  String get savesOccultMermaid => 'sirena';

  @override
  String get savesLotResidential => 'Residenziale';

  @override
  String get savesLotCommunity => 'Lotto comunitario';

  @override
  String get savesLotDorm => 'Dormitorio';

  @override
  String get savesLotSecretSociety => 'Società segreta';

  @override
  String get savesLotGreekHouse => 'Casa greca';

  @override
  String get savesLotHotel => 'Hotel';

  @override
  String get savesLotSecret => 'Lotto segreto';

  @override
  String get savesLotBusiness => 'Attività';

  @override
  String get savesLotApartment => 'Appartamento';

  @override
  String savesGpa(String gpa) {
    return 'media $gpa';
  }

  @override
  String savesSemester(int number) {
    return 'semestre $number';
  }

  @override
  String savesPredestinedHobby(String hobby) {
    return 'Nato per $hobby';
  }

  @override
  String get savesHobbyCuisine => 'Cucina';

  @override
  String get savesHobbyArts => 'Arte e artigianato';

  @override
  String get savesHobbyFilm => 'Cinema e letteratura';

  @override
  String get savesHobbySports => 'Sport';

  @override
  String get savesHobbyGames => 'Giochi';

  @override
  String get savesHobbyNature => 'Natura';

  @override
  String get savesHobbyTinkering => 'Bricolage';

  @override
  String get savesHobbyFitness => 'Fitness';

  @override
  String get savesHobbyScience => 'Scienza';

  @override
  String get savesHobbyMusic => 'Musica e ballo';

  @override
  String get savesTieMother => 'madre';

  @override
  String get savesTieFather => 'padre';

  @override
  String get savesTieSpouse => 'sposato con';

  @override
  String savesTieSibling(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fratelli',
      one: 'fratello',
    );
    return '$_temp0';
  }

  @override
  String savesTieChild(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'figli',
      one: 'figlio',
    );
    return '$_temp0';
  }

  @override
  String get savesInterestPolitics => 'Politica';

  @override
  String get savesInterestMoney => 'Denaro';

  @override
  String get savesInterestEnvironment => 'Ambiente';

  @override
  String get savesInterestCrime => 'Crimine';

  @override
  String get savesInterestEntertainment => 'Intrattenimento';

  @override
  String get savesInterestCulture => 'Cultura';

  @override
  String get savesInterestFood => 'Cibo';

  @override
  String get savesInterestHealth => 'Salute';

  @override
  String get savesInterestFashion => 'Moda';

  @override
  String get savesInterestSports => 'Sport';

  @override
  String get savesInterestParanormal => 'Paranormale';

  @override
  String get savesInterestTravel => 'Viaggi';

  @override
  String get savesInterestWork => 'Lavoro';

  @override
  String get savesInterestWeather => 'Meteo';

  @override
  String get savesInterestAnimals => 'Animali';

  @override
  String get savesInterestSchool => 'Scuola';

  @override
  String get savesInterestToys => 'Giocattoli';

  @override
  String get savesInterestSciFi => 'Fantascienza';

  @override
  String get savesInterestMusic => 'Musica';

  @override
  String get savesInterestOutdoors => 'Aria aperta';

  @override
  String get setupHelpSims1 =>
      'Il primissimo The Sims tiene i contenuti personalizzati dentro la sua cartella di installazione, non in Documenti: gli oggetti vanno in una cartella Downloads accanto all’eseguibile del gioco (per esempio C:\\Program Files (x86)\\Maxis\\The Sims\\Downloads), e questa app smista gli altri tipi da sola: le skin (.skn/.cmx/.bmp) vanno in GameData\\Skins, muri e pavimenti in GameData\\Walls e GameData\\Floors. La Legacy Collection del 2025 funziona allo stesso modo dalla sua cartella di installazione (EA Games\\The Sims Legacy, oppure Steam\\steamapps\\common\\The Sims Legacy Collection). Se il gioco è installato altrove (un altro disco, una libreria Steam personalizzata), scegli a mano la sua cartella Downloads.';

  @override
  String get setupHelpSims2 =>
      'The Sims 2 carica i contenuti personalizzati da Documenti > EA Games > The Sims 2 > Downloads (la Ultimate Collection usa «The Sims 2 Ultimate Collection», la Legacy Collection del 2025 usa «The Sims 2 Legacy»). La cartella potrebbe non esistere finché non la crei o non installi un contenuto la prima volta. All’avvio del gioco rispondi «Sì» alla richiesta sui contenuti personalizzati così i download sono abilitati.';

  @override
  String get setupHelpSims3 =>
      'The Sims 3 non crea la cartella delle mod da solo: gli serve il «framework» della community, cioè una cartella Mods > Packages dentro Documenti > Electronic Arts > The Sims 3, più un file Resource.cfg che dica al gioco di leggerla. Questa app può creare entrambi per te. Nelle installazioni da disco o con Wine la cartella può stare dentro il pacchetto del gioco; usa «Scegli cartella» per indicarla.';

  @override
  String get setupHelpSims4 =>
      'The Sims 4 carica le mod da Documenti > Electronic Arts > The Sims 4 > Mods. Il gioco crea questa cartella al primo avvio, quindi avvialo una volta se non c’è. Poi, dentro il gioco, attiva Opzioni > Opzioni di gioco > Altro > «Abilita contenuti personalizzati e mod» (e «Consenti mod script» per i file .ts4script) e riavvia il gioco.';

  @override
  String get setupHelpSimsMedieval =>
      'The Sims Medieval carica le mod dalla sua cartella di installazione, non da Documenti: una cartella Mods > Packages accanto ai file del gioco (per esempio C:\\Program Files (x86)\\Origin Games\\The Sims Medieval), più un file Resource.cfg nella cartella di installazione che dica al gioco di leggerla. Questa app può creare entrambi per te (sotto Programmi Windows potrebbe chiedere i permessi di amministratore). La cartella Documenti > Electronic Arts > The Sims Medieval contiene solo i salvataggi; le mod messe lì non fanno nulla. Per installazioni con Wine/CrossOver o una libreria Steam personalizzata, usa «Scegli cartella» e indica la cartella Mods > Packages dentro l’installazione.';

  @override
  String get prefSubfoldersTitle => 'Le cartelle includono le sottocartelle';

  @override
  String get prefSubfoldersDesc =>
      'Una cartella mostra anche tutto quello che sta sotto. Disattivato, cc e cc/defaults sono due scaffali separati.';

  @override
  String deleteFolderTitle(String folder) {
    return 'Eliminare $folder?';
  }

  @override
  String get deleteFolderBody =>
      'La cartella e tutto quello che contiene sparisce, sottocartelle comprese. Non si può annullare.';

  @override
  String deleteFolderMods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mod verranno eliminati',
      one: '1 mod verrà eliminato',
    );
    return '$_temp0';
  }

  @override
  String get deleteFolderEmpty => 'Non contiene nessun mod.';

  @override
  String get deleteFolder => 'Elimina cartella';

  @override
  String get hideFolder => 'Nascondi cartella';

  @override
  String get unhideFolder => 'Mostra di nuovo la cartella';

  @override
  String triviaTitle(String game) {
    return 'Il plumbob lo sa · $game';
  }

  @override
  String get triviaContextLibrary => 'Sembra che tu stia guardando i tuoi mod';

  @override
  String get triviaContextSaves => 'Sembra che tu sia nei tuoi salvataggi';

  @override
  String get triviaContextPacks =>
      'Sembra che tu stia sistemando i tuoi pacchetti';

  @override
  String triviaCounter(int index, int total) {
    return 'Curiosità $index di $total';
  }

  @override
  String get triviaOpen => 'Chiedi al plumbob';

  @override
  String get triviaClose => 'Non adesso';

  @override
  String get triviaPrevious => 'Curiosità precedente';

  @override
  String get triviaNext => 'Curiosità successiva';

  @override
  String get triviaAnother => 'Un’altra';

  @override
  String get triviaToSettings =>
      'Ti basta? Spegni il plumbob nelle Impostazioni';

  @override
  String get prefTriviaTitle => 'Curiosità del plumbob';

  @override
  String get prefTriviaDesc =>
      'Lascia che il plumbob spunti ogni tanto con una curiosità sul gioco in cui ti trovi';

  @override
  String get triviaCategoryOrigins => 'Origini';

  @override
  String get triviaCategoryDesign => 'Design';

  @override
  String get triviaCategoryLore => 'Lore';

  @override
  String get triviaCategoryDeath => 'Morte';

  @override
  String get triviaCategoryMusic => 'Musica';

  @override
  String get triviaCategoryCheats => 'Trucchi';

  @override
  String get triviaCategoryRecords => 'Record';

  @override
  String get triviaCategoryModding => 'Modding';

  @override
  String get triviaCategoryLanguage => 'Lingua';

  @override
  String get triviaCategoryCommunity => 'Community';

  @override
  String get triviaSeriesLlama =>
      'Maxis una volta ha fatto votare tutto lo studio per scegliere una mascotte non ufficiale. I candidati erano una felce, una tenia bovina e un lama. Ha vinto il lama, e da allora continua a spuntare in ogni gioco.';

  @override
  String get triviaSeriesSimlish =>
      'Il simlish è nato davanti al microfono. A Stephen Kearin e Gerri Lawlor davano spunti tipo “affamato” o “solo” e loro improvvisavano come doveva suonare, per ore.';

  @override
  String get triviaSeriesCheats =>
      'rosebud e klapaucius danno §1.000 ciascuno. Rosebud viene da Quarto potere; Klapaucius è un robot costruttore della Ciberiade di Stanisław Lem, un libro che Will Wright cita come influenza fin dai tempi di SimCity.';

  @override
  String get triviaSeriesRecords =>
      'Il Guinness riconosce The Sims come la serie per PC più venduta di sempre. Ha superato i 125 milioni di copie più di dieci anni fa ed è stata tradotta in 60 lingue.';

  @override
  String get triviaSeriesGoths =>
      'I Goth sono una delle famiglie più longeve dei videogiochi. Mortimer e Bella compaiono in ogni capitolo principale dal 2000 in poi.';

  @override
  String get triviaSeriesReaper =>
      'Il Tristo Mietitore ha una biografia che il gioco normale non ti mostra mai. Tra le altre cose, dice qual è il suo gruppo preferito: gli Styx.';

  @override
  String get triviaSeriesSimCity =>
      'The Sims è nato da SimCity. Will Wright continuava a voler zoomare sulle personcine per cui la città veniva costruita.';

  @override
  String get triviaSeriesLegacy =>
      'A gennaio 2025 EA ha rimesso in vendita The Sims e The Sims 2 come Legacy Collections, con tutte le espansioni. Sono correzioni di compatibilità, non remaster, quindi entrambi si giocano esattamente come prima.';

  @override
  String get triviaSeriesPlumbob =>
      'Il diamante verde è stato scritto in tre modi: PlumbBob in The Sims, Plum Bob in The Sims 2 e plumbob da The Sims 4 in poi. Maxis dice che durante lo sviluppo si usavano tutti e tre.';

  @override
  String get triviaSeriesModScene =>
      'La scena dei mod è vecchia quasi quanto la serie. Editor di skin e di oggetti giravano già pochi mesi dopo l’uscita del primo gioco nel 2000, molto prima che esistessero strumenti ufficiali.';

  @override
  String get triviaSeriesConflicts =>
      'Un conflitto è più semplice di come suona. Due mod rivendicano la stessa risorsa, si caricano entrambi, e vince quello che il gioco legge per ultimo. Non si è rotto niente, uno è solo passato davanti.';

  @override
  String get triviaSeriesPackage =>
      'Un file .package è un archivio DBPF, cioè Database Packed File. Maxis usa lo stesso contenitore da SimCity 4, ed è per questo che un solo strumento apre vent’anni di contenuti personalizzati.';

  @override
  String get triviaSeriesRename =>
      'Spegnere un mod rinominandolo è il trucco più vecchio della scena. Il gioco carica solo ciò che riconosce, quindi un package rinominato resta esattamente dov’è e sta zitto.';

  @override
  String get triviaSeriesSaves =>
      'I salvataggi di The Sims sono vicinati, non slot. Le famiglie, i lotti, i ricordi e i pettegolezzi stanno tutti in un’unica cartella, che cresce finché continui a giocare.';

  @override
  String get triviaSeriesPacks =>
      'Spegnere un pacchetto non sposta nemmeno un file. Ogni gioco della serie tiene altrove il proprio elenco di cosa caricare, una riga di impostazioni o una chiave di registro, e nascondere un pacchetto vuol dire solo modificare quell’elenco.';

  @override
  String get triviaSims1Dollhouse =>
      'The Sims è nato come simulatore di architettura chiamato Project Dollhouse. I sim sono stati aggiunti solo perché il giocatore potesse giudicare se in quella casa si vivesse bene.';

  @override
  String get triviaSims1Oakland =>
      'Will Wright perse la casa nell’incendio di Oakland del 1991. Ricostruire una casa da zero, mobili ed elettrodomestici e abitudini, è stato il seme del gioco.';

  @override
  String get triviaSims1Toilet =>
      'I dirigenti non si fecero convincere dal pitch e lo liquidarono come un “gioco del cesso”, perché ai sim serviva il bagno.';

  @override
  String get triviaSims1HomeTactics =>
      'Prima di diventare The Sims era stato presentato come Home Tactics: The Experimental Domestic Simulator. Anche quella versione non piacque ai gruppi di prova.';

  @override
  String get triviaSims1Myst =>
      'Nel 2002 The Sims superò Myst e divenne il gioco per PC più venduto di tutti i tempi.';

  @override
  String get triviaSims1Simlish =>
      'Il simlish è stato improvvisato dai doppiatori giocando con pezzi di ucraino, navajo, tagalog ed estone, e tenuto privo di significato di proposito, così la lingua non invecchia mai.';

  @override
  String get triviaSims1Architecture =>
      'Gli strumenti di costruzione erano così insoliti per il 2000 che c’è chi non ha mai piazzato un sim e usava il gioco come software di architettura gratuito.';

  @override
  String get triviaSims1Audience =>
      'Cosa insolita per l’epoca, la maggioranza del pubblico era femminile, e in parte è per questo che il suo marketing non somigliava a nient’altro sullo scaffale.';

  @override
  String get triviaSims1Cowplant =>
      'La mucca-pianta ha debuttato qui, con il nome scientifico Laganaphyllis Simnovorii, e da allora si mangia i sim in sordina a ogni generazione.';

  @override
  String get triviaSims1Plumbob =>
      'La parola plumbob viene dal filo a piombo, quel peso appuntito che i muratori appendono a uno spago per trovare la verticale. Questo era un gioco di architettura prima di ogni altra cosa.';

  @override
  String get triviaSims1Release =>
      'Il gioco è uscito il 4 febbraio 2000 e ha venduto più di qualunque previsione EA avesse fatto.';

  @override
  String get triviaSims1Edith =>
      'Ogni oggetto del gioco è stato programmato in un linguaggio chiamato SimAntics, con uno strumento interno battezzato Edith in onore di Edith Bunker: il primo personaggio mai creato per The Sims.';

  @override
  String get triviaSims1Expansions =>
      'Sette espansioni in tre anni e mezzo, una in primavera e una in autunno, da Livin’ Large nell’agosto 2000 a Makin’ Magic nell’ottobre 2003.';

  @override
  String get triviaSims1Unleashed =>
      'Unleashed ha portato gli animali nella serie nel 2002 e si è preso il premio di gioco di simulazione dell’anno agli Interactive Achievement Awards.';

  @override
  String get triviaSims1Clown =>
      'Il Clown Tragico arriva per tirare su un sim triste che possiede il suo quadro. È clamorosamente incapace, e la battuta sta tutta lì.';

  @override
  String get triviaSims1Llama =>
      'Il manuale cartaceo originale conteneva un libro intitolato Making the Most of Your Llama. Nessuno l’ha mai spiegato.';

  @override
  String get triviaSims1Superstar =>
      'Superstar permetteva a un sim di fare l’attore, il modello o il cantante, con tanto di barra della fama, undici anni prima che The Sims 4 riprovasse con la celebrità.';

  @override
  String get triviaSims1Catalogue =>
      'Mentre ricostruiva casa dopo l’incendio, Will Wright continuava a chiedersi quali parti di una casa fossero indispensabili e quali potessero aspettare. Quella domanda è più o meno il catalogo della modalità compra.';

  @override
  String get triviaSims2Aging =>
      'The Sims 2 è stato il primo della serie in cui i sim invecchiavano, morivano di vecchiaia e trasmettevano la genetica. Occhi, naso e mento arrivano da entrambi i genitori.';

  @override
  String get triviaSims2Memories =>
      'Ogni sim porta con sé un elenco di ricordi nascosto. Assistere a una morte, a un primo bacio o a una promozione viene registrato e influenza l’umore più avanti.';

  @override
  String get triviaSims2Bella =>
      'Bella Goth sparisce da Pleasantview all’inizio del gioco, e in vent’anni quella sparizione non ha mai avuto una spiegazione ufficiale.';

  @override
  String get triviaSims2Strangetown =>
      'Bella ricompare viva a Strangetown, senza il minimo ricordo di Pleasantview. Maxis ha detto che entrambe le Bella sono reali e si è fermata lì.';

  @override
  String get triviaSims2FamilyTrees =>
      'I vicinati di The Sims 2 poggiano su un vero albero genealogico: Pleasantview, Strangetown e Veronaville sono legati da matrimoni e chiacchiere.';

  @override
  String get triviaSims2Plead =>
      'Il Tristo Mietitore si può supplicare. Parlagli al momento giusto e potrebbe restituirti il sim, ogni tanto in cambio di qualcun altro.';

  @override
  String get triviaSims2ReaperRomance =>
      'Ci si può fidanzare con il Tristo Mietitore. Se giochi bene le tue carte, da quella relazione nasce un bebè fantasma.';

  @override
  String get triviaSims2Satellite =>
      'Un sim che guarda le stelle ha una probabilità piccolissima di essere colpito da un satellite in caduta. È una delle morti più rare della serie.';

  @override
  String get triviaSims2Therapist =>
      'Il crollo dell’aspirazione manda il sim dal terapeuta, una delle poche volte in cui il gioco rompe la propria quarta parete per far ridere.';

  @override
  String get triviaSims2WantsFears =>
      'Desideri e paure muovono l’intero gioco. La barra dell’aspirazione reagisce con la stessa forza a ciò che il sim temeva e a ciò che sperava.';

  @override
  String get triviaSims2FaceSculpt =>
      'Il gioco è uscito con un sistema completo di scultura di viso e corpo, ed è per questo che i volti di The Sims 2 sembrano ancora più vari di quelli dei capitoli successivi.';

  @override
  String get triviaSims2Aliens =>
      'Il rapimento alieno capita solo ai sim maschi che guardano le stelle troppo a lungo, e sì, tornano incinti.';

  @override
  String get triviaSims2FreezerBunny =>
      'Il Freezer Bunny è stato disegnato dall’artista Emmy Toyonaga per The Sims 2 ed è comparso la prima volta nascosto dentro un congelatore di un lotto comunitario. Da allora viene infilato di nascosto in ogni gioco.';

  @override
  String get triviaSims2SocialBunny =>
      'Il Coniglio Sociale ha sostituito il Clown Tragico e, a differenza del clown, funziona davvero. In tanti hanno trovato la versione efficace ancora più inquietante.';

  @override
  String get triviaSims2Giveaway =>
      'A luglio 2014 EA ha regalato la Ultimate Collection su Origin, riscattabile con il codice I-LOVE-THE-SIMS. Per il decennio successivo, fino alla Legacy Collection, quel regalo è stato l’unica copia in circolazione.';

  @override
  String get triviaSims3SunsetValley =>
      'Sunset Valley è la Pleasantview di The Sims 2 circa 25 anni prima, quindi puoi conoscere i nonni di sim con cui hai già giocato.';

  @override
  String get triviaSims3Founders =>
      'Sunset Valley è stata fondata dai Goth e tirata su dai Landgraab. Puoi giocare Mortimer Goth da bambino e vederlo conoscere Bella Bachelor.';

  @override
  String get triviaSims3OpenWorld =>
      'The Sims 3 ha eliminato del tutto le schermate di caricamento. L’intera città viene simulata insieme, con ogni sim che invecchia e lavora sullo sfondo.';

  @override
  String get triviaSims3Simulation =>
      'Tutti i sim della città vengono simulati insieme, ed è per questo che un salvataggio di lunga data rallenta. Il gioco sta portando avanti in silenzio vite che non hai mai incontrato.';

  @override
  String get triviaSims3CreateAStyle =>
      'Crea uno Stile permetteva di ricolorare e ridecorare quasi qualsiasi oggetto, una funzione così esigente da non essere mai più tornata.';

  @override
  String get triviaSims3Exchange =>
      'The Sims 3 è uscito con uno scambio online vero, dove si condividevano lotti, sim e fantasie direttamente dal launcher.';

  @override
  String get triviaSims3Downloads =>
      'Solo nella prima settimana i giocatori hanno scaricato più di sette milioni di oggetti fatti dalla community proprio da quel launcher.';

  @override
  String get triviaSims3Traits =>
      'I tratti hanno sostituito i vecchi cursori della personalità, e alcuni, come Cleptomane e Pazzo, infrangono in sordina le regole della vita normale.';

  @override
  String get triviaSims3Kleptomaniac =>
      'Un sim cleptomane torna a casa con i mobili degli altri, senza che nessuno glielo chieda, e continua finché non te ne accorgi.';

  @override
  String get triviaSims3Simlish =>
      'Katy Perry, Lily Allen, Depeche Mode e decine di altri artisti hanno reinciso le proprie canzoni in simlish per le colonne sonore.';

  @override
  String get triviaSims3Townies =>
      'Siccome il mondo aperto simulava anche i sim fuori dallo schermo, capitava spesso di scoprire che gli abitanti si erano sposati e avevano avuto figli senza alcun intervento tuo.';

  @override
  String get triviaSims3Store =>
      'Il Sims 3 Store ha finito per vendere più oggetti di quanti ne contenesse il gioco stesso all’uscita.';

  @override
  String get triviaSims3Launch =>
      'The Sims 3 ha venduto 1,4 milioni di copie nella prima settimana, a giugno 2009, il lancio su PC più grosso che EA avesse mai avuto.';

  @override
  String get triviaSims4Flies =>
      'Morire di mosche è una cosa vera. Lascia un lotto abbastanza sporco e uno sciame si porta via il tuo sim.';

  @override
  String get triviaSims4Emotions =>
      'Qui sono le emozioni a muovere tutto. Un sim Ispirato dipinge meglio; uno Furioso può morire di rabbia.';

  @override
  String get triviaSims4EmotionDeaths =>
      'Un sim può morire dal ridere, di rabbia e di imbarazzo. In questo capitolo l’emozione non è decorazione, è un pericolo.';

  @override
  String get triviaSims4CreateASim =>
      'Crea un Sim ha sostituito i cursori con il tirare e spingere direttamente sul viso, ed è per questo che in The Sims 4 un volto si fa in un attimo.';

  @override
  String get triviaSims4Launch =>
      'The Sims 4 è uscito senza piscine e senza bambini piccoli. Sono tornati entrambi gratis, con una patch, dopo lunghe pressioni dei giocatori.';

  @override
  String get triviaSims4Worlds =>
      'Willow Creek e Oasis Springs erano gli unici due mondi al lancio, a settembre 2014. Oggi sono decine, e quasi tutti sono arrivati con un pacchetto.';

  @override
  String get triviaSims4Gender =>
      'Il genere è stato sbloccato del tutto con una patch del 2016: qualsiasi sim può indossare qualsiasi vestito, avere qualsiasi voce e restare incinto oppure no.';

  @override
  String get triviaSims4Newcrest =>
      'Newcrest è uscito completamente vuoto di proposito. Quindici lotti, nessun edificio e un invito aperto alla community a riempirlo.';

  @override
  String get triviaSims4Naming =>
      'Nomi di vicinato come Willow Creek e Oasis Springs seguono una regola della casa che viene dalla vecchia Maxis: due parole inglesi semplici, niente grafie inventate.';

  @override
  String get triviaSims4Goths =>
      'Anche qui c’è la famiglia Goth, il che ne fa una delle più longeve dei videogiochi, presente in ogni capitolo principale.';

  @override
  String get triviaSims4FreeToPlay =>
      'Il gioco base è diventato gratuito a ottobre 2022, su PC, PlayStation e Xbox in contemporanea. I pacchetti sono rimasti a pagamento.';

  @override
  String get triviaSims4Mccc =>
      'MC Command Center, il primo mod che quasi tutti installano in The Sims 4, ha superato i 14 milioni di download solo su CurseForge. Deaderpool lo aggiorna dal 2015.';

  @override
  String get triviaSims4Twallan =>
      'MCCC esiste grazie a The Sims 3. Riprende da dove Master Controller e Story Progression di Twallan si erano fermati, portando un’idea di oltre dieci anni fa dentro un motore nuovo.';

  @override
  String get triviaSims4Deaths =>
      'Un sim può essere ucciso da una mucca-pianta, da un distributore automatico, da uno stereo a forma di lama e da una risata. Non tutto insieme.';

  @override
  String get triviaMedievalWatcher =>
      'Qui non sei una famiglia, sei l’Osservatore: una divinità benevola che spinge eroi in giro per un regno invece di gestire la giornata di una casa.';

  @override
  String get triviaMedievalHeroes =>
      'Un regno ospita fino a dieci sim eroi divisi in dieci professioni, e ognuno sale dal livello 1 al 10 guadagnando nuove abilità e titoli via via più altisonanti.';

  @override
  String get triviaMedievalStocks =>
      'Ogni eroe si sveglia con due responsabilità e una scadenza. Saltarle troppe volte viene punito, e vale anche per il monarca, che può finire alla gogna.';

  @override
  String get triviaMedievalAmbition =>
      'Scegli un’Ambizione per l’intero regno prima di cominciare, e le missioni che accetti vengono valutate rispetto a quella. È la cosa più vicina a una condizione di vittoria che The Sims abbia mai avuto.';

  @override
  String get triviaMedievalQuests =>
      'Questa è una conversione totale, non uno spin-off. Il sandbox lascia il posto a una catena di missioni, ed è per questo che è l’unico gioco di The Sims che si può davvero finire.';

  @override
  String get triviaMedievalPirates =>
      'Pirates and Nobles, dell’agosto 2011, è l’unica espansione che abbia mai avuto: falchi e pappagalli, mappe del tesoro e pale, e una guerra tra due fazioni appena arrivate.';

  @override
  String get triviaMedievalProxy =>
      'Il gioco non è mai stato pensato per caricare mod. I mod di script e di core hanno bisogno del proxy d3dx9_31.dll della community dentro Game/Bin prima che il gioco li degni di uno sguardo, mentre i contenuti personalizzati funzionano anche senza.';

  @override
  String get triviaMedievalEngine =>
      'Gira sul motore di The Sims 3, ed è per questo che il Resource.cfg e i file .package sembrano così familiari a chi ha già moddato quel gioco.';

  @override
  String get navCreations => 'Creazioni';

  @override
  String creationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creazioni',
      one: '1 creazione',
      zero: 'Non hai ancora salvato niente',
    );
    return '$_temp0';
  }

  @override
  String get creationsScanning =>
      'Sto leggendo i tuoi lotti e le tue famiglie…';

  @override
  String get creationsRefresh => 'Aggiorna';

  @override
  String get creationsAll => 'Tutto';

  @override
  String get creationsBack => '← Torna a tutto';

  @override
  String get creationsNoneOfKind => 'Qui non c’è niente di quel tipo.';

  @override
  String get creationsEmptyTitle => 'Qui non c’è ancora niente';

  @override
  String get creationsEmptyBody =>
      'I lotti, le stanze, le famiglie e i sim che salvi nel gioco finiscono qui — e lo stesso vale per quello che scarichi e trascini sulla finestra.';

  @override
  String creationsBy(String creator) {
    return 'di $creator';
  }

  @override
  String get creationsWhoLivesHere => 'CHI ARRIVA INSIEME';

  @override
  String get creationsShowInFolder => 'Mostra nella cartella';

  @override
  String get creationsDelete => 'Elimina';

  @override
  String creationsDeleteTitle(String name) {
    return 'Eliminare “$name”?';
  }

  @override
  String get creationsDeleteBody =>
      'Sparisce dalla cartella del gioco per sempre. Non si torna indietro.';

  @override
  String creationsFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get creationKindLot => 'Lotto';

  @override
  String get creationKindRoom => 'Stanza';

  @override
  String get creationKindHousehold => 'Famiglia';

  @override
  String get creationKindSim => 'Sim';

  @override
  String get creationFolderSims4Tray => 'Tray';

  @override
  String get creationFolderSims3Library => 'Library';

  @override
  String get creationFolderSims2LotCatalog => 'Raccolta lotti e case';

  @override
  String get creationFolderSims2SavedSims => 'Sim impacchettati';

  @override
  String creationFolderSims1Houses(String number) {
    return 'Vicinato $number';
  }

  @override
  String creationBadFileName(String name) {
    return '“$name” ha caratteri che questo sistema non accetta nel nome di un file, quindi il gioco non lo troverebbe mai. Rinominalo e riprova.';
  }

  @override
  String creationFileInUse(String name) {
    return '“$name” è in uso. Chiudi il gioco e riprova.';
  }

  @override
  String get creationSims1PickLot =>
      'The Sims 1 numera i lotti in base alla posizione sulla mappa, quindi una casa deve prendere il posto di un lotto che c\'è già - e cancella quello che ci sta sopra. Scegli tu il lotto: fanne una copia e poi rinomina il download con il numero House di quel lotto nella cartella Houses.';

  @override
  String creationInstallFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quei $count file non sono stati aggiunti.',
      one: 'Quel file non è stato aggiunto.',
    );
    return '$_temp0';
  }

  @override
  String creationRemoveFailed(String name) {
    return 'Non è stato possibile eliminare “$name”.';
  }

  @override
  String get creationsAdd => 'Aggiungi';

  @override
  String get creationsAdding => 'Aggiunta in corso…';

  @override
  String creationsPickerLabel(String game) {
    return 'Lotti, stanze, famiglie e sim di $game';
  }

  @override
  String get creationsNothingToAdd =>
      'Lì dentro non c’era nessun lotto, stanza, famiglia o sim che questo gioco possa usare. I contenuti personalizzati e le mod passano dalla libreria.';

  @override
  String get householdEdit => 'Modifica';

  @override
  String get householdEditTitle => 'Modifica nucleo familiare';

  @override
  String householdEditBody(String name) {
    return 'Cambia quello che il salvataggio dice di «$name».';
  }

  @override
  String get householdEditName => 'Nome';

  @override
  String get householdEditFunds => 'Soldi';

  @override
  String householdEditFundsMax(String max) {
    return 'Fino a $max, il massimo che questo gioco regge.';
  }

  @override
  String get householdEditSave => 'Salva';

  @override
  String get householdEditNotice =>
      'Chiudi prima il gioco: riscrive il suo salvataggio quando esce. Una copia del file viene tenuta prima di ogni modifica.';

  @override
  String get errorSaveEditHouseholdGone =>
      'Quel nucleo familiare non è più nel salvataggio. Aggiorna la lista e riprova.';

  @override
  String errorSaveEditUnreadable(String file) {
    return '«$file» non è fatto come l’app sa riscriverlo, quindi non è stato cambiato niente.';
  }

  @override
  String errorSaveEditVerification(String file) {
    return 'Il «$file» riscritto non si è riletto come doveva, quindi è stato buttato. Il tuo salvataggio è intatto.';
  }

  @override
  String get errorSaveEditUnsupported =>
      'I salvataggi di questo gioco si leggono, ma non si modificano.';

  @override
  String whatsNewEyebrow(String version) {
    return 'Novità nella $version';
  }

  @override
  String get whatsNewAlsoSince => 'Anche in questo aggiornamento';

  @override
  String get whatsNewDismiss => 'Si parte';

  @override
  String get whatsNew300RootTitle => 'I mod che vanno nelle cartelle del gioco';

  @override
  String get whatsNew300RootBody =>
      'Mondi, ritocchi grafici e caricatori di script non hanno mai funzionato dalla cartella Mods. Ora si installano direttamente nelle cartelle che il gioco legge, e ciò che sostituiscono viene messo da parte, così disinstallando ti torna l’originale.';

  @override
  String get whatsNew300PacksTitle =>
      'Gli annunci possono dire di quali pacchetti hanno bisogno';

  @override
  String get whatsNew300PacksBody =>
      'Chi pubblica può indicare i pacchetti per cui un mod è stato creato, e The Exchange li confronta con i tuoi prima dell’installazione. È sempre un avviso, mai una porta chiusa.';

  @override
  String get whatsNew300ContainersTitle =>
      'Uno zip pieno di file .sims3pack funziona e basta';

  @override
  String get whatsNew300ContainersBody =>
      'Trascina l’intero set sulla finestra. I contenitori di The Sims 3 dentro un archivio vengono aperti dove si trovano, e installi tutto in una volta.';

  @override
  String get whatsNew300SimCityTitle => 'SimCity 3000, 4, Societies e 2013';

  @override
  String get whatsNew300SimCityBody =>
      'Quattro giochi in più nella barra laterale. SimCity 4 legge entrambe le cartelle Plugins, mantiene l’ordine di caricamento dettato dai nomi di cartelle e file e non tocca nulla di ciò che ha installato sc4pac. Nelle impostazioni puoi nascondere i giochi a cui non giochi.';

  @override
  String get whatsNew300CatalogTitle =>
      'Migliaia di mod per SimCity 4 da sfogliare';

  @override
  String get whatsNew300CatalogBody =>
      'The Exchange ora mostra anche i canali di sc4pac accanto ai nostri annunci, con il credito al progetto che li cura. Un download arriva con tutto ciò da cui dipende oppure non arriva affatto, e quando un host non lascia scaricare a un’app, il pulsante te lo dice subito.';

  @override
  String get whatsNew300ThemeTitle => 'Scegli l’aspetto che preferisci';

  @override
  String get whatsNew300ThemeBody =>
      'Prima l’app cambiava colore in base al gioco aperto. Ora scegli l’aspetto che preferisci nelle impostazioni e resta quello, qualunque gioco tu stia gestendo.';

  @override
  String get categoryLot => 'Lotto';

  @override
  String get categoryModel => 'Modello';

  @override
  String get categoryDescription => 'Descrizione';

  @override
  String get categoryBuilding => 'Edificio';

  @override
  String get setupHelpSimCity4 =>
      'SimCity 4 legge i plugin da due cartelle insieme: Documenti > SimCity 4 > Plugins (la tua, quella che questa app gestisce) e una cartella Plugins dentro l\'installazione del gioco. I nomi di cartelle e file sono l\'ordine di caricamento, quindi lascia stare la struttura con cui è arrivato il download: per questo sc4pac usa cartelle numerate e gli override si chiamano «zzz...». I plugin DLL si caricano solo dalla radice di una cartella Plugins, mai da una sottocartella, quindi l\'app li mette lì per te. Quello che ha installato sc4pac resta di sc4pac: lo elenca lui, non questa app.';

  @override
  String get setupHelpSimCity2013 =>
      'SimCity carica i mod in .package da SimCityUserData > Packages dentro l\'installazione del gioco (di solito sotto Programmi, quindi Windows può chiedere i permessi di amministratore). Questa app gestisce solo quella cartella. Il gioco legge anche la sua cartella SimCityData, ma lì c\'è il contenuto di Maxis: un mod che deve caricarsi prima dei pacchetti del gioco va messo lì a mano. Molti mod sono solo per l\'offline: provali su una città che puoi permetterti di perdere.';

  @override
  String get setupHelpSimCity3000 =>
      'SimCity 3000 carica gli edifici personalizzati (file .bld, fatti col Building Architect Tool) da una cartella Buildings dentro l\'installazione del gioco. È piatta: un edificio in una sottocartella non viene mai caricato. Gli edifici arrivati col gioco qui sono nascosti, così non li cancelli per sbaglio. Le patch di risoluzione e compatibilità che modificano SC3U.exe stesso non le installa questa app; segui le loro istruzioni.';

  @override
  String get setupHelpSimCitySocieties =>
      'SimCity Societies tiene i contenuti personalizzati in Documenti > SimCity Societies > Import, dove li mette anche il Package Installer del gioco. Questa app può creare la cartella per te. I contenuti arrivano come file .SCSPack: è l\'estensione che cerca il gioco stesso. Attenzione: Societies è nato per essere modificato, non per caricare mod impacchettati - quasi tutto quello che faceva la scena era editare il C# e l\'XML dentro la cartella Data del gioco, che questa app non tocca mai.';

  @override
  String get sectionManagedGames => 'Giochi';

  @override
  String prefManageGameTitle(String game) {
    return 'Gestisci $game';
  }

  @override
  String get prefManageGameDesc =>
      'Mostralo nella barra laterale. Nascondere un gioco ne conserva tutte le impostazioni.';

  @override
  String get errorLastManagedGame =>
      'È l\'unico gioco rimasto nella tua barra laterale, quindi deve restare. Attivane un altro prima se vuoi nasconderlo.';

  @override
  String catalogCount(int count) {
    return '$count mod';
  }

  @override
  String catalogCuratedBy(String project) {
    return 'Catalogo di $project';
  }

  @override
  String get catalogOpenPage => 'Apri la pagina';

  @override
  String catalogBlocked(String host) {
    return '$host non lascia scaricare alle app. Prendilo dalla pagina del mod.';
  }

  @override
  String get catalogUnresolvedNote =>
      'Questo non si riesce a leggere dal catalogo.';

  @override
  String get catalogDependencies => 'Arriva con';

  @override
  String catalogFileCount(int count) {
    return '$count file';
  }

  @override
  String catalogDownloading(int current, int total) {
    return 'Sto scaricando $current di $total';
  }

  @override
  String get catalogWarningTitle => 'Attenzione';

  @override
  String get catalogConflictsTitle => 'Va in conflitto con';

  @override
  String catalogSourceFailed(String source) {
    return 'Non riesco a raggiungere $source';
  }

  @override
  String get catalogEmpty => 'Non c’è niente che corrisponda.';

  @override
  String get catalogRefresh => 'Ricarica il catalogo';

  @override
  String get catalogOptions => 'Opzioni';

  @override
  String catalogBy(String author) {
    return 'di $author';
  }

  @override
  String get errorCatalogUnreachable =>
      'Non riesco a raggiungere il catalogo. Controlla la connessione e riprova.';

  @override
  String get errorCatalogUnreadable =>
      'Il catalogo ha risposto con qualcosa che questa versione non sa leggere.';

  @override
  String errorCatalogDownloadFailed(String host) {
    return '$host ha rifiutato il download.';
  }

  @override
  String get errorCatalogInstallFailed =>
      'Qualcosa è andato storto durante l’installazione.';

  @override
  String get errorCatalogInstallCancelled => 'Installazione annullata.';

  @override
  String get catalogLoading => 'Sto caricando il catalogo…';

  @override
  String get catalogBack => '← Torna al catalogo';

  @override
  String get catalogPromoTitle => 'Hai fatto una mod?';

  @override
  String get catalogPromoBody =>
      'Mettila su The Exchange: si installa con un clic, ha una pagina e un link tutti suoi, e chi ce l’ha già viene avvisato degli aggiornamenti.';
}
