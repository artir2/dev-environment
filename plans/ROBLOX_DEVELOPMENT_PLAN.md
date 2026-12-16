# Roblox — Dolina Wynalazców: plan gry, rozwoju i nauki

**Data:** 14 listopada 2026. **Status:** propozycja do realizacji; funkcje gry nie są jeszcze zaimplementowane.
**Powiązania:** [plan rozwoju AI Full Stack](AI_FULL_STACK_DEVELOPMENT_PLAN.md), [przyszłe laboratorium humanoida](HUMANOID_SIMULATOR_SETUP_PLAN.md), [procedura synchronizacji](../.github/procedures/roblox-sync.md).

## 1. Założenia i punkt wyjścia

Projekt wykorzystuje istniejącą scenę Roblox Studio. Na dostarczonym zrzucie widać dolinę, rzekę, mosty, budynki i plac z elementami konstrukcyjnymi. To inspiracja do projektu; zrzut nie potwierdza działania mechanik ani zawartości skryptów. Przed pracą wykonaj kopię miejsca i inwentaryzację modeli, skryptów oraz praw do assetów.

Repozytorium ma `../roblox/default.project.json` i trzy skrypty/moduły sprawdzające synchronizację. Rojo mapuje tylko `AIWorkspaceShared`, `AIWorkspaceServer` i `AIWorkspaceClient`. Mapa pozostaje w Studio. Samo istnienie konfiguracji nie potwierdza połączenia z uruchomionym Studio.

Cel edukacyjny: ukończyć małą grę sieciową, rozumieć kod Luau i kontrolować pracę agentów AI. AI wspiera tworzenie gry; NPC w MVP działa według jawnej maszyny stanów. Integracja LLM podczas rozgrywki jest opcjonalnym późniejszym eksperymentem.

## 2. Pełna koncepcja gry

**Tytuł roboczy: Dolina Wynalazców.** Przygodowa gra kooperacyjna z rozbudową osady, dla osób lubiących eksplorację, konstrukcje i krótkie zadania. Roboczo: 1–4 graczy na serwer, sesja 15–25 minut, sterowanie klawiaturą/myszą i dotykiem. To hipotezy do sprawdzenia w playtestach.

Gracz przybywa do opuszczonej stacji badawczej. Dolina ma uszkodzoną infrastrukturę: most, warsztat i instalację sygnałową. Odbudowa otwiera kolejne miejsca i odkrywa historię dawnych wynalazców. Pomaga robot o nazwie Iskra, który początkowo prowadzi po osadzie, a później wykonuje proste zadania transportowe.

**Filary:** widoczna zmiana świata po zadaniu; zrozumiała konstrukcja z gotowych projektów; współpraca bez obowiązku posiadania drużyny; robot o czytelnym zachowaniu. Styl: pogodna dolina, proste bryły, wyraźne punkty orientacyjne i komunikaty po polsku, z możliwością dodania angielskiego.

### Przebieg pierwszej sesji

1. Gracz pojawia się przy warsztacie i poznaje Iskrę. Otrzymuje jeden cel oraz wskaźnik miejsca docelowego.
2. Zbiera trzy skrzynki z częściami w pobliżu placu. Zebranie pokazuje postęp i uczy interakcji.
3. Przy stanowisku naprawczym przeznacza części na kładkę. Widzi zapowiedź zmiany i koszt.
4. Serwer zatwierdza naprawę. Kładka otwiera polanę za rzeką, a gracz otrzymuje odznaczenie w swoim dzienniku.
5. Gracz wraca do warsztatu, odblokowuje dekorację i widzi następny cel. Może kontynuować eksplorację lub zakończyć sesję.

**Pętla:** wybierz zlecenie → zbierz części / rozwiąż przeszkodę → wróć → napraw lub zbuduj → odbierz nagrodę → odblokuj cel. Każda wyprawa ma dawać samodzielny rezultat; powtarzanie zbierania nie powinno zastępować nowych wyzwań.

### Świat i zawartość docelowa

| Strefa | Zadania i mechanika | Etap |
|---|---|---|
| Plac warsztatowy | Tutorial, magazyn, tablica zleceń, dekoracje | MVP |
| Rzeka i kładka | Dostarczenie części, naprawa, dostęp do polany | MVP |
| Leśna polana | Poszukiwanie elementów, proste zagadki przełączników | Po MVP |
| Stacja na wzgórzu | Uruchamianie przekaźników, wspólna wyprawa | Po walidacji |
| Laboratorium Iskry | Tor przeszkód i ulepszenia zachowań robota | Rozszerzenie |

Postęp osobisty obejmuje ukończone zlecenia, odblokowane projekty i kosmetykę. Stan napraw świata w MVP należy do bieżącego serwera i resetuje się po jego zamknięciu. Gracz, który już ukończył tutorial, może pomagać innym bez ponownego naliczania pierwszej nagrody. Trwała wspólna osada i synchronizacja między serwerami wymagają osobnego projektu po MVP.

Zasoby: jeden typ części w MVP; później maksymalnie trzy rodzaje, jeśli tworzą ciekawe decyzje. Konstrukcje korzystają z gotowych punktów montażu. Każdy gracz może sam ukończyć wszystkie zadania MVP. Współpraca skraca drogę i dzieli aktywności, bez blokowania gracza solo.

Przegrana nie odbiera trwałego postępu: upadek powoduje powrót do bezpiecznego punktu. Robot po utknięciu ponawia wyznaczenie drogi, następnie wraca do punktu startowego z komunikatem. Zadania muszą obsługiwać śmierć postaci, respawn i wyjście uczestnika.

UI: pojedynczy aktywny cel, licznik części, przycisk interakcji, dziennik i jasny stan zapisu. Informacja nie opiera się wyłącznie na kolorze; przyciski mają czytelny rozmiar na telefonie. Dźwięki potwierdzają interakcję, ale nie są wymagane do ukończenia zadania.

MVP nie wymaga zakupów. Po potwierdzeniu wartości gry można rozważyć kosmetykę warsztatu; osobny etap obejmie projekt zakupów, obsługę potwierdzeń i przegląd aktualnych zasad platformy. Nie zakładamy przychodów ani konkretnej liczby graczy.

## 3. Zakres pierwszego wydania

**MVP:** jedna dolina, tutorial, trzy zlecenia (zbiórka, kładka, warsztat), jeden rodzaj części, dwa projekty konstrukcji, jeden NPC Iskra, prosty HUD, osobisty zapis i rozgrywka 1–4 osób. Jedno zlecenie może współdzielić mechanikę z tutorialem.

**Poza MVP:** swobodne budowanie, proceduralny świat, handel, PvP, otwarte dialogi LLM, fizyka robota przemysłowego, trening reinforcement learning, trwały wspólny świat, zewnętrzny backend i płatności. Rozszerzenia wprowadzaj pojedynczo po playteście podstawowej pętli.

Pierwszy kompletny przekrój gry: wejście → zebranie części → naprawa kładki → nagroda. Powinien działać przed dodaniem kolejnych zleceń, zapisu i ozdobników.

## 4. VS Code, Studio i organizacja kodu

Studio uruchamiaj na komputerze Windows; VS Code może pracować w obecnym kontenerze Linux. Kod edytuj na dysku, a modele, teren, UI i rozgrywkę sprawdzaj w Studio. Kroki połączenia są w [procedurze Rojo](../.github/procedures/roblox-sync.md).

1. Zapisz kopię istniejącego miejsca. Sprawdź nazwy trzech folderów Rojo i skrypty z importowanych modeli.
2. Sprawdź dostępność `.tools/rojo/rojo` i wersję zgodną z procedurą (7.6.1). Binarium ignorowane przez Git wymaga odtworzenia na nowym środowisku.
3. Otwórz `CPP.code-workspace`. W odczytanym `.vscode/tasks.json` brakuje zadań `Roblox: Start sync` i `Roblox: Check project`, mimo że procedura je wymienia. W etapie R0 dodaj je lub użyj poniższych poleceń z katalogu repozytorium.
4. Uruchom `.tools/rojo/rojo serve ../roblox/default.project.json`. Przekieruj prywatnie port TCP 34872 do komputera ze Studio; we wtyczce Rojo 7 połącz `localhost:34872`. Sam podgląd HTTPS z przeglądarki nie zapewnia połączenia.
5. Przejrzyj początkowy diff synchronizacji. Zmień skrypt kontrolny, zapisz i sprawdź komunikaty klienta oraz serwera w Output po Play.
6. Kontrola struktury: `.tools/rojo/rojo build ../roblox/default.project.json -o /tmp/roblox-validation.rbxlx`. Wynik jest małym miejscem walidacyjnym, nie kopią aktualnej mapy. Nie zastępuj nim sceny.
7. Następnie dodaj Luau Language Server, formatter StyLua i linter Selene zgodnie z aktualną dokumentacją. Sprawdź, które narzędzia rzeczywiście są dostępne, zanim wpiszesz je do wymaganych kontroli.

Synchronizacja w tym projekcie działa dysk → Studio i nie importuje aktualnej mapy. Nie uruchamiaj drugiego narzędzia synchronizującego te same skrypty równocześnie. Po poznaniu identyfikatora miejsca uzupełnij `servePlaceIds` zgodnie z procedurą.

Proponowana struktura wewnątrz istniejących mapowań (nowe pliki dopiero w implementacji):

```text
../roblox/src/shared/  Types.luau, GameConfig.luau, QuestDefinitions.luau
../roblox/src/server/  Bootstrap.server.luau, services/
../roblox/src/client/  Bootstrap.client.luau, controllers/
```

Usługi serwera: QuestService, InventoryService, ConstructionService, SaveService, NPCService. Kontrolery klienta: HUD, wejście i efekty. Małe moduły wydzielaj w miarę potrzeb; unikaj frameworka przed ukończeniem pierwszej pętli.

Serwer rozstrzyga zbiórkę, koszty, nagrody i konstrukcje. Klient przesyła intencję oraz identyfikator obiektu; serwer sprawdza typ argumentów, dystans, stan zadania, dostępność zasobów i częstotliwość wywołań. Definicje współdzielone nie zawierają sekretów. Kontrakty RemoteEvent dokumentuj przed implementacją.

Zapis osobisty: `schemaVersion`, części, ukończone zadania, odblokowane projekty i identyfikatory przyznanych nagród. Warstwa zapisu ma obsługiwać wersjonowanie, ograniczone retry, autosave oraz zamknięcie serwera. `UpdateAsync` pomaga aktualizować rekord, ale wymaga zaprojektowania współbieżności i ochrony sesji. Nie zapisuj wartości domyślnych po błędzie odczytu. Do czasu rozwiązania błędu zablokuj modyfikacje trwałego profilu lub zakończ sesję z komunikatem. Używaj osobnego testowego experience dla prób zapisu.

### 4.1. Setup środowiska — od czystego komputera do pierwszej synchronizacji

Docelowy przepływ: **GitHub ↔ Git w katalogu otwartym w VS Code → Rojo → Roblox Studio**. GitHub przechowuje wersje kodu; nie przesyła automatycznie zmian do Studio. Rojo synchronizuje zapisane pliki robocze, również przed commitem. Publikacja experience jest oddzielną czynnością w Studio.

| Element | Gdzie działa | Zadanie |
|---|---|---|
| Roblox Studio i wtyczka Rojo 7 | Windows | Scena, modele, podgląd synchronizacji i testy Play |
| VS Code Desktop i Git | Windows albo połączenie z kontenerem | Edycja plików, diff, branche i obsługa GitHub |
| Rojo CLI 7.6.1 | Tam, gdzie znajdują się edytowane pliki | Serwer synchronizacji i kontrolna budowa projektu |
| Repozytorium GitHub | Zdalnie | Historia kodu, przegląd zmian i odtworzenie źródeł |

**Instalacja i przygotowanie:**

1. Zainstaluj Studio na Windows i zaloguj się do właściwego konta Roblox. Zapisz datowaną kopię istniejącego miejsca `.rbxl` lub `.rbxlx` poza katalogami zarządzanymi przez Rojo.
2. Zainstaluj VS Code Desktop oraz Git. Otwórz istniejący checkout `CPP.code-workspace`; na nowym komputerze sklonuj właściwe repozytorium przez **Git: Clone**. Przy kontenerze otwórz ten sam checkout przez odpowiednie połączenie zdalne. Nie utrzymuj dwóch niezależnych kopii kodu do tej samej sesji Studio.
3. Sprawdź `git --version`, `git status --short` i `git remote -v`. Jeśli remote nie istnieje, skonfiguruj go dopiero po ustaleniu adresu repozytorium. Zaloguj GitHub przez VS Code lub systemowy menedżer poświadczeń; nie wpisuj tokenów do plików projektu ani adresu remote.
4. Pobierz Rojo **7.6.1** z [oficjalnego wydania](https://github.com/rojo-rbx/rojo/releases/tag/v7.6.1), dobierając system i architekturę. W obecnym kontenerze odtwórz binarium `.tools/rojo/rojo` i uprawnienie wykonywania. W lokalnym Windows użyj `rojo.exe` i odpowiednio dostosuj ścieżki poleceń. Nie uruchamiaj `rojo init` na istniejącym projekcie.
5. Opcjonalnie zainstaluj rozszerzenie Rojo do VS Code. Rozszerzenie nie dodaje CLI do `PATH`, więc polecenia terminala wymagają osobnej instalacji CLI. Przyszłe przypięcie wersji przez Rokit wymaga dodania konfiguracji i uzgodnienia ścieżek z zadaniami workspace; obecny plan korzysta z istniejącego binarium.
6. Na Windows zainstaluj oficjalną wtyczkę **Rojo 7**, korzystając z [instrukcji instalacji](https://rojo.space/docs/v7/getting-started/installation/). Instalacja wtyczki z CLI wewnątrz kontenera Linux nie instaluje jej w Studio na Windows.
7. W terminalu kontenera uruchom poniższe kontrole i serwer z katalogu głównego repozytorium. `serve` pozostaw uruchomione. Dwa zadania VS Code wymienione w sekcji 4 pozostają do dodania w R0; do tego czasu używaj terminala.

```bash
.tools/rojo/rojo --version
.tools/rojo/rojo build ../roblox/default.project.json -o /tmp/roblox-validation.rbxlx
.tools/rojo/rojo serve ../roblox/default.project.json
```

**Połączenie ze Studio:**

- Przy Rojo uruchomionym lokalnie na Windows połącz wtyczkę z `localhost:34872`.
- Przy obecnym kontenerze przekieruj TCP `34872` w panelu **Ports** VS Code Desktop na komputer Windows. Zachowaj port prywatny. Gdy lokalny numer jest zajęty, użyj innego lokalnego portu i wpisz go we wtyczce. Zostaw `serveAddress: 127.0.0.1`; nie wystawiaj serwera publicznie.
- Otwórz kopię właściwego miejsca w Studio, połącz wtyczkę i przejrzyj diff. Zmiany powinny dotyczyć wyłącznie trzech folderów `AIWorkspace…`. Nie akceptuj nieoczekiwanego usuwania zawartości; najpierw sprawdź projekt i nazwy folderów.
- Po poznaniu identyfikatora miejsca dodaj `servePlaceIds: [PLACE_ID]` zgodnie z [formatem projektu](https://rojo.space/docs/v7/project-format/). Wpisz rzeczywisty identyfikator miejsca, nie universe ID.

### 4.2. Co jest synchronizowane i gdzie zapisywać zmiany

| Źródło w repozytorium | Miejsce w Studio |
|---|---|
| `../roblox/src/shared/` | `ReplicatedStorage/AIWorkspaceShared` |
| `../roblox/src/server/` | `ServerScriptService/AIWorkspaceServer` |
| `../roblox/src/client/` | `StarterPlayer/StarterPlayerScripts/AIWorkspaceClient` |

Pliki `.server.luau` są skryptami serwera, `.client.luau` skryptami klienta, a `.luau` modułami. Kod w tych folderach edytuj w VS Code. Ręczne poprawki w ich odpowiednikach w Studio przenieś na dysk przed ponowną synchronizacją. Aktualne mapowanie nie eksportuje zmian Studio do Git.

Teren, budynki, modele i UI poza tymi folderami pozostają w Studio. Dotyczy to również przyszłych paczek elementów do budowy map: samo dodanie Rojo nie zapisze ich w repozytorium. Dla własnych modeli zaplanuj oddzielne eksporty `.rbxm`/`.rbxmx`, pliki źródłowe oraz ewidencję praw do tekstur i dźwięków. Nowe mapowanie assetów w Rojo dodawaj osobno, po próbie na kopii sceny. Przy dużych plikach binarnych rozważ Git LFS; przed użyciem sprawdź limity i dostępność w repozytorium.

### 4.3. Codzienny obieg VS Code → GitHub → Studio

1. Sprawdź `git status --short`. Przy czystym drzewie pobierz zmiany przez `git pull --ff-only`; przy lokalnych zmianach najpierw świadomie je zabezpiecz. Nie resetuj cudzej pracy. Nowe zadanie realizuj na osobnym branchu.
2. Uruchom Rojo i połącz Studio. Edytuj kod w VS Code, zapisz plik i sprawdź wynik synchronizacji. `git push` nie jest potrzebny do tego podglądu.
3. Wykonaj build kontrolny oraz Play w Studio. Sprawdź osobno komunikaty klienta i serwera, a dla mechanik sieciowych także kilku klientów.
4. Przejrzyj diff w **Source Control**. Dodaj do stage wyłącznie pliki zadania; przy obecnych licznych zmianach roboczych nie używaj bezrefleksyjnie `git add .`. Do Git trafiają źródła Luau, projekt Rojo, dokumentacja i uzgodnione konfiguracje; `.tools/` pozostaje ignorowane.
5. Po decyzji autora wykonaj commit i push brancha, a następnie przegląd/PR. Ten dokument opisuje procedurę — nie zleca agentowi wykonania commita, push ani publikacji. Na drugim komputerze pobierz branch i uruchom jego lokalny serwer Rojo.
6. Zmiany sceny zapisz oddzielnie w Studio i w kopii miejsca. Przy wersji demonstracyjnej odnotuj SHA commita kodu oraz nazwę kopii mapy. Publikuj do Roblox dopiero po testach i osobnej decyzji; push do GitHub nie aktualizuje opublikowanej gry. Automatyczny deployment przez Open Cloud nie należy do R0.

### 4.4. Odbiór konfiguracji i diagnoza

R0 uznaj za zakończone po wykonaniu i zapisaniu wyników:

- CLI zgłasza wersję 7.6.1, a kontrolny build kończy się powodzeniem.
- Wtyczka łączy się z właściwym serwerem i pokazuje oczekiwany zakres synchronizacji.
- Tymczasowa zmiana tekstu w `SyncCheck.server.luau` jest widoczna w Studio po zapisaniu pliku. Po Play Output pokazuje `[AIWorkspace] Server scripts synced successfully.` oraz `[AIWorkspace] Client scripts synced successfully.` dla oryginalnych skryptów; po próbie przywróć tekst kontrolny.
- Mapa i obiekty poza mapowaniem pozostają zachowane. Po ponownym uruchomieniu serwera da się ponownie połączyć Studio.
- Źródła można odtworzyć z brancha GitHub, a scenę z opisanej kopii. Faktyczną próbę commit/push/pull wykonaj dopiero w ramach zatwierdzonego obiegu zmian; do tego czasu oznacz ją jako niewykonaną.

| Objaw | Co sprawdzić |
|---|---|
| Brak polecenia Rojo | Ścieżka do CLI, system binarium i uprawnienia; rozszerzenie VS Code nie zapewnia `PATH` |
| Studio nie łączy się | Działający `serve`, zgodność wersji głównej wtyczki, przekierowanie TCP i lokalny numer portu |
| Jest tylko adres podglądu HTTPS | Otwórz środowisko w VS Code Desktop z forwardingiem TCP albo użyj lokalnego tunelu SSH |
| Plik nie zmienia się w Studio | Zapis na dysku, właściwy checkout i plik projektu, stan połączenia oraz ścieżka w jednym z trzech mapowań |
| Znikają ręczne zmiany skryptów | Edytuj źródła na dysku; nie traktuj Studio jako drugiego źródła tych samych skryptów |
| Po `pull` scena jest stara | Git odtwarza obecnie kod; otwórz właściwą kopię mapy i połącz Rojo |

Podstawa workflow: [Roblox — Rojo](https://create.roblox.com/docs/projects/rojo). Instrukcja operacyjna pozostaje w `.github/procedures/roblox-sync.md`; konfiguracja w `../roblox/default.project.json`. Opisany setup wymaga ręcznej próby połączenia i Play na komputerze ze Studio.

## 5. Praca z agentami AI

Role można realizować kolejno jednym agentem: projektant doprecyzowuje kryteria, implementator zmienia kod, recenzent analizuje diff, a tutor sprawdza rozumienie. Nie wymaga to kupowania kilku narzędzi ani uruchamiania agentów jednocześnie. Konta i dostępność narzędzi sprawdzaj oddzielnie od instalacji.

Każde zadanie zawiera: cel gracza, dozwolone pliki, kontrakt klient–serwer, kryteria odbioru i sposób sprawdzenia. Agent czyta `AGENTS.md`, `.github/AI.md`, własny profil oraz procedurę Roblox. Prompty wielokrotnego użytku przechowuj w `.github/prompts/`; szczegóły operacyjne w `.github/`.

Przykład zlecenia: „Dodaj serwerową obsługę zebrania części w `../roblox/src/server/` i typ komunikatu w shared. Serwer sprawdza dystans i jednorazowość zebrania. Odrzuć błędny identyfikator i spam. Pokaż diff, wykonane kontrole oraz scenariusz Studio dla dwóch klientów. Nie zmieniaj mapy”.

Cykl: własny opis → propozycja AI → mały diff → przegląd → kontrole statyczne/build → test Studio → własne wyjaśnienie. Recenzent sprawdza zwłaszcza granicę zaufania, ponowienie nagrody, wycieki połączeń zdarzeń i respawn. Raport odróżnia test wykonany od proponowanego. Budowa Rojo nie sprawdza działania API Roblox ani rozgrywki.

Mierz czas, liczbę poprawek i wykryte błędy. Raz na sprint wykonaj ćwiczenie bez AI. Ewentualne przyszłe połączenie agenta ze Studio wymaga osobnego sprawdzenia dostępnych narzędzi i uprawnień; obecny plan zakłada Rojo oraz ręczny Play.

## 6. Harmonogram z nauką — 8 sprintów

**Budżet:** 16 aktywnych tygodni × 6–8 h = 96–128 h. To szacunek początkującego w Roblox z doświadczeniem programistycznym. Rezerwa: 2–4 tygodnie kalendarzowe. Nauka i testy są zawarte w godzinach. Podział tygodnia: 1,5–2 h dokumentacji, 3–4 h implementacji, 1–1,5 h testów i 0,5 h notatek.

| Sprint | Nauka i ćwiczenie | Dostarczona funkcja | Kryterium odbioru |
|---|---|---|---|
| R0 / tyg. 1–2 | Studio Explorer, DataModel, Rojo, typy skryptów; prześledź klient i serwer | Kopia mapy, CLI i wtyczka Rojo, forwarding TCP, obieg GitHub, backlog, uzupełnienie zadań VS Code | Kryteria sekcji 4.4: zmiana z VS Code widoczna w Studio, oba komunikaty Play i opis odtworzenia kodu oraz sceny |
| R1 / tyg. 3–4 | Luau: tabele, moduły, typy, zdarzenia, sprzątanie połączeń | Serwerowa zbiórka części i interakcje | Dwa klienty nie dostają tej samej części; odległa próba odrzucona |
| R2 / tyg. 5–6 | Maszyna stanów, RemoteEvent, walidacja i debugowanie | Pełna pętla naprawy kładki z nagrodą | Działa solo i w dwie osoby; powtórzenie żądania nie duplikuje nagrody |
| R3 / tyg. 7–8 | UI, wejście dotykowe, lokalizacja, oddzielenie widoku od stanu | Tutorial, HUD, trzy zlecenia, dwa projekty | Nowy tester kończy tutorial bez instrukcji autora; czytelny ekran telefonu |
| R4 / tyg. 9–10 | DataStore, pcall, retry, migracje, współbieżność | Osobisty zapis i komunikaty awarii | Postęp wraca po ponownym wejściu; błąd odczytu nie nadpisuje profilu |
| R5 / tyg. 11–12 | Roblox Humanoid, PathfindingService, stany NPC | Iskra: bezczynność, podejście, prowadzenie i powrót | NPC obsługuje przeszkodę, brak ścieżki i wyjście gracza bez zapętlenia |
| R6 / tyg. 13–14 | Test wieloklientowy, profiler, testy nadużyć | Poprawki sieci, respawnu, UI i wydajności | Test 1/2/4 klientów, brak znanych duplikacji i blokujących błędów |
| R7 / tyg. 15–16 | Playtest, analiza lejka, dokumentacja wydania | Kandydat MVP, demo i lista dalszych decyzji | 3–5 sesji testowych, raport problemów, instrukcja powrotu do poprzedniej wersji |

Jeśli nie ukończysz pętli w R2, ogranicz zawartość R3 zamiast rozbudowywać świat. Problemy zapisu lub utraty nagród mają pierwszeństwo przed kosmetyką. Publikacja jest osobną decyzją po odbiorze kandydata MVP.

## 7. Materiały i sprawdziany wiedzy

Źródła są oficjalną dokumentacją Roblox, Luau lub Rojo. Czytaj wybrane sekcje bezpośrednio przy zadaniu; budżet nauki mieści się w sprintach.

| Materiał | Sprint | Sprawdzian |
|---|---|---|
| [Onboarding programisty](https://create.roblox.com/docs/onboarding/developers) i [narzędzia zewnętrzne](https://create.roblox.com/docs/projects/external-tools) | R0 | Wyjaśnij podział Studio / dysk / serwer / klient |
| [Rojo: instalacja](https://rojo.space/docs/v7/getting-started/installation/) i [format projektu](https://rojo.space/docs/v7/project-format/) | R0 | Odtwórz połączenie i wskaż zakres mapowania |
| [Luau](https://luau.org/) i [scripting Roblox](https://create.roblox.com/docs/scripting) | R1–R2 | Napisz moduł walidacji bez AI i wyjaśnij jego typy |
| [Granica klient–serwer](https://create.roblox.com/docs/scripting/security/client-server-boundary) | R2, R6 | Pokaż odrzucenie sfałszowanego żądania |
| [UI](https://create.roblox.com/docs/ui) | R3 | Popraw HUD po teście telefonu |
| [Data stores](https://create.roblox.com/docs/cloud-services/data-stores) | R4 | Wyjaśnij zachowanie po błędzie odczytu i dwóch aktualizacjach |
| [Pathfinding](https://create.roblox.com/docs/characters/pathfinding) | R5 | Zademonstruj reakcję NPC na zablokowaną drogę |
| [Tryby testowania Studio](https://create.roblox.com/docs/studio/testing-modes) | R0–R7 | Odtwórz błąd na serwerze i dwóch klientach |

Przegląd internetowy 14.11.2026 potwierdził dokumentację workflow Rojo/narzędzi zewnętrznych, onboarding i DataStore. Pozostałe linki są punktami wejścia do nauki; wersje narzędzi i ich dostępność sprawdź przy instalacji. Obowiązującą konfiguracją repozytorium pozostaje procedura Rojo.

## 8. Odbiór i dalszy rozwój

Przed MVP zapisz wyniki scenariuszy: podwójna zbiórka, spam remote, niewłaściwy typ argumentu, brak części, dwóch budowniczych, śmierć w zadaniu, wyjście gracza, ponowne wejście, awaria odczytu/zapisu i NPC bez drogi. Czystą logikę nagród, kosztów i przejść stanów testuj niezależnie; usługi silnika oraz replikację sprawdzaj w Studio.

Robocze cele: co najmniej 4 z 5 nowych testerów kończy tutorial bez podpowiedzi autora; 30 minut sesji czterech klientów bez blokady i nieobsłużonych błędów w Output; brak utraty danych w zaplanowanych scenariuszach awarii. To bramki małego prototypu, nie dowód niezawodności na dużą skalę. Raportuj liczebność próby.

Wydajność: wybierz komputer i telefon referencyjny; zapisz FPS, czas klatki, pamięć oraz liczbę obiektów/NPC przed optymalizacją. Roboczy cel 30 FPS na wybranym telefonie potwierdź pomiarem na urządzeniu, bo sam emulator rozmiaru ekranu tego nie dowodzi.

Po sesjach mierz: czas do pierwszej naprawy, miejsce porzucenia tutorialu, ukończenie zleceń i opinie o robocie. Zbieraj minimalne zdarzenia techniczne, bez treści rozmów. Następna decyzja: poprawić pętlę, dodać jedną strefę lub zakończyć prototyp jako portfolio.

Artefakty końcowe: instrukcja uruchomienia, wersjonowane źródła Luau, kopia miejsca z datą i wersją kodu, kontrakty remote, raport testów, film demo oraz dziennik nauki. Repozytorium samych skryptów nie odtwarza całej sceny; kopię mapy i sposób jej przechowywania trzeba opisać osobno.

## 9. Furtka do humanoida i symulatora

Iskra korzystająca z Roblox `Humanoid` to mechanika gry. Laboratorium symulacji robota humanoidalnego jest osobną ścieżką opisaną w [szablonie przyjęcia planu](HUMANOID_SIMULATOR_SETUP_PLAN.md). Nie wybieramy teraz silnika, modelu robota ani GPU. Po dostarczeniu Twojego dokumentu wykonamy analizę wymagań, plan instalacji i test uruchomienia.

Wiedza wspólna: maszyny stanów, układy współrzędnych, diagnostyka, scenariusze testowe i telemetryka. Kod Luau i zachowania Roblox nie przenoszą się automatycznie na sterowanie fizycznym robotem. Ta zależność nie blokuje MVP gry.


## 10. TODO — lista zadań do odhaczania

`[ ]` oznacza zadanie otwarte, `[x]` — wykonane i sprawdzone. Odhaczaj zadania dopiero po zapisaniu wyniku kontroli. Potwierdzenie builda dotyczy obecnego kontenera; nie potwierdza działania Studio. Kolejność realizacji: R0 → R1 → R2, potem kolejne sprinty. Opcjonalna paczka modeli nie jest warunkiem ukończenia gry.

### R0 — środowisko, Rojo i GitHub

- [x] Potwierdzić wersję lokalnego CLI: `.tools/rojo/rojo --version` → 7.6.1 (14.11.2026).
- [x] Zbudować projekt kontrolny: `rojo build` → `/tmp/roblox-validation.rbxlx`, bez błędów (14.11.2026; pełne polecenie w sekcji 4.1).
- [ ] Zapisać datowaną kopię aktualnej mapy i zanotować miejsce przechowywania.
- [ ] Spisać istniejące modele, skrypty oraz pochodzenie i prawa do assetów.
- [ ] Otworzyć workspace w VS Code Desktop z dostępem do tego checkoutu.
- [ ] Sprawdzić Git, adres remote i uwierzytelnienie GitHub bez zapisywania sekretów w repozytorium.
- [ ] Sprawdzić odtworzenie Rojo 7.6.1 na świeżym środowisku według sekcji 4.1.
- [ ] Zainstalować wtyczkę Rojo 7 na komputerze Windows ze Studio.
- [ ] Dodać zadania VS Code `Roblox: Start sync` i `Roblox: Check project`; sprawdzić ich uruchamianie.
- [ ] Uruchomić serwer Rojo i prywatny forwarding TCP portu 34872.
- [ ] Połączyć Studio, przejrzeć diff i potwierdzić zakres trzech folderów `AIWorkspace…`.
- [ ] Zmienić skrypt kontrolny w VS Code i potwierdzić aktualizację w Studio; przywrócić tekst po próbie.
- [ ] Uruchomić Play i zapisać wynik kontroli komunikatów klienta i serwera.
- [ ] Potwierdzić zachowanie mapy oraz ponowne połączenie po restarcie Rojo.
- [ ] Uzupełnić `servePlaceIds` po ustaleniu identyfikatora właściwego miejsca.
- [ ] Wybrać narzędzia Luau i sprawdzić dostępność Language Server, StyLua oraz Selene.
- [ ] Po zatwierdzeniu zmian sprawdzić obieg branch → commit → push → pull; potwierdzić odtworzenie kodu i osobnej kopii sceny.

### R1–R2 — pierwsza działająca pętla gry

- [ ] Opisać kontrakty komunikatów klient–serwer dla zbiórki i naprawy.
- [ ] Dodać definicje części, kosztu naprawy i nagrody.
- [ ] Zaimplementować serwerową zbiórkę części z kontrolą dystansu i jednorazowości.
- [ ] Dodać interakcję i informację o liczbie zebranych części.
- [ ] Dodać naprawę kładki z serwerową walidacją kosztu i stanu budowy.
- [ ] Przyznać nagrodę dokładnie raz; obsłużyć ponowienie żądania.
- [ ] Sprawdzić pełną pętlę solo i z dwoma klientami.
- [ ] Sprawdzić spam, błędne argumenty, zbyt duży dystans i równoczesną zbiórkę/naprawę.

### R3 — tutorial, zadania i interfejs

- [ ] Dodać pojedynczy aktywny cel, wskaźnik miejsca i licznik części.
- [ ] Przygotować trzy zlecenia i dwa projekty konstrukcji.
- [ ] Dodać dziennik postępu i jasne komunikaty ukończenia.
- [ ] Sprawdzić sterowanie dotykowe oraz czytelność na telefonie.
- [ ] Przeprowadzić próbę tutorialu z nowym testerem bez podpowiedzi autora.

### R4 — trwały zapis

- [ ] Utworzyć osobne testowe experience do prób DataStore.
- [ ] Zdefiniować schemat profilu, wersję danych i identyfikatory odebranych nagród.
- [ ] Dodać odczyt, autosave, zapis przy zamknięciu oraz ograniczone retry.
- [ ] Zaprojektować ochronę sesji i współbieżnych aktualizacji.
- [ ] Zablokować nadpisanie profilu wartościami domyślnymi po błędzie odczytu.
- [ ] Sprawdzić ponowne wejście, awarie odczytu/zapisu i brak duplikacji nagród.

### R5 — robot Iskra

- [ ] Zaimplementować stany: bezczynność, podejście, prowadzenie i powrót.
- [ ] Dodać obsługę zablokowanej drogi, ponowienie ścieżki i powrót awaryjny.
- [ ] Sprawdzić zachowanie po śmierci postaci i wyjściu gracza.

### R6–R7 — testy i kandydat MVP

- [ ] Wykonać scenariusze odbioru z sekcji 8 dla 1, 2 i 4 klientów.
- [ ] Usunąć blokujące błędy, duplikacje nagród i przypadki utraty danych.
- [ ] Zmierzyć wydajność na wybranym komputerze i fizycznym telefonie.
- [ ] Przeprowadzić 3–5 sesji playtestów i zapisać liczebność próby oraz wyniki.
- [ ] Sprawdzić cel tutorialu: co najmniej 4 z 5 nowych testerów kończy go samodzielnie.
- [ ] Wykonać 30-minutową sesję czterech klientów bez blokad i nieobsłużonych błędów.
- [ ] Przygotować instrukcję uruchomienia, raport testów, demo i listę znanych ograniczeń.
- [ ] Powiązać kopię mapy z SHA wersji kodu i opisać powrót do poprzedniej wersji.
- [ ] Podjąć decyzję o publikacji oraz dalszym zakresie po analizie playtestów.

### Opcjonalnie — paczka elementów do budowy map

- [ ] Wybrać jeden produkt testowy, np. modułowe mosty i wyposażenie warsztatu.
- [ ] Porównać podobne oferty i porozmawiać z potencjalnymi użytkownikami przed ustaleniem ceny.
- [ ] Przygotować 10–15 własnych modułów o spójnym stylu.
- [ ] Sprawdzić skalę, pivoty, dopasowanie do siatki, kolizje i liczbę części.
- [ ] Przygotować eksporty modeli, scenę pokazową, miniatury i instrukcję po angielsku.
- [ ] Udokumentować autorstwo i prawa do wszystkich elementów paczki.
- [ ] Sprawdzić aktualne wymagania Creator Store i możliwość założenia konta sprzedawcy.
- [ ] Po osobnej decyzji opublikować produkt testowy i zebrać opinie przed rozbudową oferty.
