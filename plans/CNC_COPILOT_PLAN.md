# CNC Copilot — plan projektu SaaS

**Data opracowania:** 14 listopada 2026
**Status:** plan po przeglądzie technicznym i redakcyjnym z 14 listopada 2026, gotowy do walidacji i prototypowania. Pilotaż wymaga spełnienia bramek z sekcji 12; dokument nie potwierdza popytu ani gotowości produkcyjnej.

**Tryb realizacji:** jeden developer, 10–12 godzin tygodniowo, zgodnie z [planem rozwoju AI Full Stack](AI_FULL_STACK_DEVELOPMENT_PLAN.md). Ograniczony pilot: orientacyjnie miesiące 7–8, zależnie od źródeł, eksperta i partnerów.

> **Uwaga o źródłach:** część informacji została sprawdzona w publicznych stronach producentów i oficjalnych cennikach 14 listopada 2026 (linki w dokumencie). Nie udało się potwierdzić kompletnego zestawu bezpośrednich konkurentów CNC Copilot, ich cen, udziałów rynkowych ani wielkości rynku. Szacunki infrastruktury nadal są orientacyjnymi założeniami, nie wycenami dostawców.

## 1. Ocena biznesowa i pozycjonowanie

**Werdykt:** problem jest wiarygodny, ale sama idea nie dowodzi jeszcze popytu ani niskiej konkurencji. Istnieją dobrze rozwinięte produkty sąsiednie w zarządzaniu narzędziami/danymi oraz AI w CAM. Szansa może leżeć w wąskim, cytowanym asystencie shopfloor po polsku, lecz trzeba sprawdzić, czy zakłady zapłacą za niego niezależnie od istniejących systemów, portali producentów i ogólnych LLM. Najważniejsze bramki: legalne źródła, wiarygodność odpowiedzi i płatny pilot.

| Użytkownik | Potencjalny problem | Hipoteza wartości |
|---|---|---|
| Operator | Szukanie znaczenia alarmu w dokumentacji | Szybszy dostęp do właściwego fragmentu manuala |
| Ustawiacz | Dobór parametrów, drgania, łamanie narzędzia | Uporządkowane obliczenia i checklista |
| Technolog | Tolerancje, otwory, dobór procesu | Szybsza konsultacja z dokumentacją |
| Programista CNC | Różnice dialektów i cykli | Łatwiejsze wyszukiwanie informacji, bez generowania NC |
| Właściciel MŚP | Wiedza skupiona u niewielu pracowników | Mniejsze uzależnienie od pojedynczych ekspertów |

Hipotezy o kosztach przestoju, oszczędnościach i gotowości do płacenia należy sprawdzić w rozmowach z zakładami — nie traktować ich jako potwierdzonych danych rynkowych.

### Polska czy rynek globalny?

| Kierunek | Szansa | Wyzwanie |
|---|---|---|
| Polska / CEE | Lokalne rozmowy z zakładami, polski język, łatwiejsze pilotaże i partnerstwa | Wrażliwość cenowa; trzeba znaleźć płatny, częsty przypadek użycia |
| Europa Zachodnia | Potencjalnie większy ARPU i rozbudowana baza firm produkcyjnych | Konkurencja, języki, lokalne wymagania i koszt sprzedaży |
| Rynek globalny | Większy zasięg po potwierdzeniu produktu | Więcej dialektów, regulacji, źródeł i konkurentów |

**Rekomendowana sekwencja:** pilotaże w Polsce, następnie — po potwierdzeniu jakości i konwersji — testy w krajach sąsiednich, np. Czechach, Słowacji i Niemczech. To hipoteza strategiczna, nie wynik zweryfikowanego badania rynku.

## 2. Konkurencja — szybki przegląd publicznych ofert

Sprawdzono publiczne strony produktowe 14 listopada 2026. To przegląd jakościowy, nie pełen katalog rynku; pozycjonowanie i funkcje niżej opisują to, co deklarują sami dostawcy.

| Produkt / kategoria | Co deklaruje dostawca | Znaczenie dla CNC Copilot |
|---|---|---|
| [MachiningCloud](https://www.machiningcloud.com/) | Platforma do zarządzania narzędziami, planowania zleceń i integracji CAM; deklaruje certyfikowane dane producentów narzędzi, feeds & speeds oraz dokumentację setupu | Bliski substytut w dostępie do danych narzędzi i wiedzy zakładowej; publiczna strona sprawdzona nie dowodzi, że oferuje taki sam konwersacyjny asystent |
| [CloudNC CAM Assist](https://www.cloudnc.com/cam-assist) | AI wspierające strategie/ścieżki CAM, analizę machinability i parametry skrawania; integracje z pakietami CAM | Istotny konkurent sąsiedni dla programistów i doboru parametrów, ale inny główny workflow niż odpowiedzi na pytania shopfloor |
| [Siemens Eigen Engineering Agent](https://www.siemens.com/en-us/products/tia-portal/eigen-engineering-agent/) | Agent do zadań inżynierii automatyki w TIA Portal; strona Siemens deklaruje dostępność dla użytkowników TIA Portal | Potwierdza rozwój industrial AI/copilotów, lecz nie jest na podstawie tej strony bezpośrednim odpowiednikiem asystenta CNC |
| Portale producentów narzędzi i sterowań | Katalogi, dokumentacja i selektory produktów danego producenta | Konkurencja o tę samą czynność „znajdź odpowiedź”, nawet jeśli nie jest chatbotem; zakres, warunki dostępu i ceny trzeba porównać osobno |
| Ogólne LLM i wyszukiwarki | Użytkownicy mogą pytać narzędzia ogólne lub wyszukiwać dokumenty samodzielnie | Ważny substytut o niskim koszcie wejścia; przewaga CNC Copilot musi wynikać z poprawnych źródeł, kontekstu sterowania i kontroli ryzyka |

**Wniosek konkurencyjny:** nie ma podstaw, aby określać tę niszę jako „mało konkurencyjną”. W publicznie potwierdzonych przykładach są mocni gracze w sąsiednich workflow; nie udało się wiarygodnie wykazać, że istnieje (lub nie istnieje) bezpośredni, dominujący konkurent dla wielomarkowego, cytowanego asystenta CNC po polsku. Przed decyzją inwestycyjną należy przeprowadzić porównanie 10–15 produktów, również lokalnych i branżowych, z demonstracjami, cennikami i rozmowami z użytkownikami. Publiczne strony nie ujawniają udziałów rynkowych ani skuteczności wdrożeń.

**Źródła techniczne i rynkowe do dalszej weryfikacji:**

- [Eurostat — Structural Business Statistics](https://ec.europa.eu/eurostat/web/structural-business-statistics/overview) — statystyki struktury i wyników przedsiębiorstw, możliwy punkt startowy do oszacowania liczby firm; nie wyznaczają same z siebie rynku dla produktu CNC Copilot.
- Producenci sterowań: [FANUC](https://www.fanuc.eu/), [Siemens](https://www.siemens.com/), [Haas](https://www.haascnc.com/), [HEIDENHAIN](https://www.heidenhain.com/)
- Producenci narzędzi: [Sandvik Coromant](https://www.sandvik.coromant.com/), [Kennametal](https://www.kennametal.com/), [Walter](https://www.walter-tools.com/), [Seco](https://www.secotools.com/), [ISCAR](https://www.iscar.com/)
- Stack: [FastAPI](https://fastapi.tiangolo.com/), [Next.js](https://nextjs.org/), [Qdrant](https://qdrant.tech/) ([publiczny cennik](https://qdrant.tech/pricing/): darmowy tier opisany jako prototypowy, produkcja usage-based), [Chroma](https://www.trychroma.com/)

Nie podano TAM/SAM/SOM: należy je policzyć oddolnie po wybraniu segmentu, kraju, profilu zakładów i zweryfikowanej cenie, korzystając ze źródeł statystycznych oraz wywiadów sprzedażowych.

## 3. Rekomendacja MVP

Brief obejmuje trzy różne problemy, więc nie należy wdrażać ich równolegle bez walidacji. **Pierwszy pilot** powinien skupić się na jednym sterowaniu i ograniczonym zestawie częstych pytań, np. wybranych alarmach Fanuc, podstawowych G-code i odpowiedziach opartych na cytowanych źródłach. To pozwoli sprawdzić, czy użytkownicy wracają do produktu i czy można legalnie zbudować korpus.

### Etap A — minimalny zakres pierwszego pilota

- Wybrane alarmy jednej rodziny sterowania, dla określonej wersji i konfiguracji maszyny/OEM. Fanuc jest kandydatem; wybór zależy od rozmów i prawa do źródeł.
- Cytowane odpowiedzi z zatwierdzonego korpusu, doprecyzowanie lub odmowa przy braku dowodów.
- Konta, organizacje, kontrola dostępu, limity, historia, feedback i pomiar kosztów.
- Import dokumentów przez administratora. Upload klientów dopiero po wdrożeniu kontroli plików, uprawnień, retencji i usuwania.

### Etap B — rozszerzenia po walidacji etapu A

1. **CNC Knowledge Assistant:** rozszerzenie o podstawowe G-code, otwory i tolerancje; odpowiedź z cytowaniem źródła.
2. **Tooling Assistant:** jawne obliczenia Vc, RPM, Feed i Fz, z podaniem założeń oraz brakujących danych.
3. **Troubleshooting Assistant:** checklisty dla drgań, łamania wierteł i błędów wymiarowych.
4. Samodzielne dodawanie prywatnych dokumentów organizacji po przejściu testów izolacji i cyklu życia danych.

Dodawać kolejne moduły do pilota dopiero po uzyskaniu dostępu do zatwierdzonych danych i potwierdzeniu popytu. Dla każdej funkcji określić mierzalne kryterium akceptacji: poprawność odpowiedzi na testowym zbiorze pytań, kompletność cytowań, poprawność obliczeń lub użyteczność checklist.

### Poza zakresem MVP

- Generowanie lub edycja kodu NC.
- Wysyłanie poleceń do sterowań, PLC lub DNC.
- Analiza zdjęć, rysunków PDF, STEP/DXF i wycena części.
- Pełne pokrycie wszystkich producentów i modeli sterowań.
- Wykorzystanie katalogów lub manuali bez ustalonego prawa do ich przetwarzania.

Najwęższy sensowny start to ograniczony, zatwierdzony korpus dla jednego sterowania i cytowane odpowiedzi. Kalkulator oraz checklisty są warunkowe i nie blokują pierwszego pilota. Materiały syntetyczne służą do demonstracji technicznej, nie do potwierdzania jakości wiedzy CNC. Rozszerzenia OEM powinny zależeć od licencji i wyników pilotażu.

## 4. Architektura produkcyjna i RAG

| Warstwa | Proponowane rozwiązanie |
|---|---|
| Frontend | Next.js, React, TypeScript |
| API | Python, FastAPI |
| Modele | OpenAI lub Claude, przez warstwę abstrakcji umożliwiającą zmianę dostawcy |
| Embeddings | OpenAI embeddings albo sentence-transformers |
| Wektory | Chroma na prototyp; przed pilotem ADR porównujące Qdrant i PostgreSQL + pgvector. Jeden backend na podstawie jakości, izolacji, backupu i kosztu |
| Dane aplikacyjne | Zarządzany PostgreSQL; migracje, kopie zapasowe i retencja |
| Pliki | Prywatny S3-compatible object storage w regionie UE; szyfrowanie i ograniczona retencja |
| Zadania ingestu | Kolejka i worker, np. Redis z workerem; ponawianie i dead-letter queue |
| Uruchomienie | Kontenery w zarządzanym środowisku chmurowym; osobne środowiska dev/staging/prod, CI/CD i rollback |
| Dostęp i operacje | OIDC/OAuth, role tenantów, rate limiting, sekrety poza repozytorium, logi/metryki/alerty oraz procedura odtworzenia |
| PDF | Parser po przeglądzie licencji zależności; PyMuPDF warunkowo po ocenie zgodności AGPL lub pozyskaniu licencji komercyjnej. Osobno prawa do dokumentów |

Na start: modularny backend, osobny worker, jeden dostawca LLM i jawny workflow. Fine-tuning oraz autonomiczni agenci nie są wymagani do MVP. AWS jest kandydatem do hostingu, Kubernetes/EKS osobnym laboratorium lub późniejszą decyzją. Region UE dla plików nie przesądza o lokalizacji przetwarzania przez LLM.

### Przepływ RAG

1. Ingest tylko źródeł, których użycie zostało zatwierdzone. Rejestruj właściciela, URL/pochodzenie, wersję, język, datę pozyskania, podstawę użycia i ograniczenia retencji.
2. Waliduj typ, rozmiar i limit stron pliku; parsuj w odizolowanym workerze z limitami zasobów, bez wykonywania osadzonego kodu. Ekstrahuj tekst i strony; kieruj błędny lub skanowany PDF do kontrolowanego OCR/przeglądu zamiast indeksować niezweryfikowany tekst. Wersjonuj dokumenty i indeks, aby można było wycofać błędne lub nieaktualne wydanie.
3. Uwierzytelnij użytkownika, zastosuj limity i kontrolę dostępu tenantów. Oddziel indeks wiedzy produktu od prywatnych dokumentów organizacji.
4. Rozpoznaj rodzaj pytania: alarm, G-code, tolerancja, parametry lub troubleshooting. Dla obliczeń użyj przede wszystkim deterministycznego kalkulatora z walidacją jednostek i wymaganych danych; model nie powinien zgadywać brakujących parametrów.
5. Dla pytań dotyczących wiedzy wyszukaj dozwolone fragmenty, stosując filtry po sterowaniu, modelu, wersji, konfiguracji OEM i języku. Sam numer alarmu nie wystarcza do identyfikacji; brakujący kontekst wymaga doprecyzowania. Rozważ wyszukiwanie hybrydowe (tekstowe i wektorowe); oceniaj jego jakość na testach.
6. Wygeneruj odpowiedź tylko na podstawie dostępnych źródeł, dołącz cytowania prowadzące do dokumentu, wydania i strony, a przy braku wystarczających dowodów odmów lub poproś o doprecyzowanie.
7. Traktuj treść dokumentów i pytania jako niezaufane dane, nie instrukcje dla modelu. Nie wykonuj poleceń osadzonych w dokumentach; ogranicz ujawnianie danych między tenantami.
8. Waliduj po stronie serwera, czy cytowania odnoszą się do rzeczywiście pobranych, dozwolonych fragmentów. Osobno oceniaj, czy fragment wspiera twierdzenie. Sprzeczne źródła wymagają wyjaśnienia, nie arbitralnego wyboru przez model.
9. Rejestruj minimalne metadane potrzebne do jakości, kosztów i audytu; użytkownik może zgłosić błąd lub nieaktualne źródło.

Chunking rzędu 500–1000 tokenów z 10–15% overlapem to wyłącznie punkt startowy do eksperymentów. Dobór chunków, embeddingów, filtrów i ewentualnego rerankingu trzeba ocenić na zbiorze pytań CNC obejmującym również błędne/niejednoznaczne pytania i przypadki, w których system powinien odmówić.

## 5. Schemat danych

Poniższy zestaw to encje logiczne; szczegóły kolumn, indeksów i retencji należy ustalić przed implementacją.

| Tabela / encja | Przykładowa zawartość |
|---|---|
| `users`, `organizations`, `memberships` | Użytkownicy, tenanty i przypisania ról |
| `plans`, `subscriptions`, `usage_ledger` | Plan, stan subskrypcji, limity i naliczane zużycie; webhooki płatnicze muszą być idempotentne |
| `sources`, `documents`, `document_versions` | Pochodzenie, prawa/zgody, zakres użycia, wersja, język, hash, status i retencja |
| `document_chunks` | Tekst fragmentu, strona, metadane, wersja indeksu i identyfikator wektorowy |
| `tools`, `materials`, `parameter_sets` | Źródło, zakres zastosowania, jednostki, wersja i zatwierdzenie eksperckie danych |
| `conversations`, `messages`, `message_citations` | Wątki i odpowiedzi oraz relacje cytowań do konkretnych wersji fragmentów |
| `feedback`, `audit_log` | Oceny/zgłoszenia oraz istotne zdarzenia administracyjne |

Wektorowe rekordy powinny być powiązane z fragmentami w PostgreSQL. Każdy rekord należący do klienta musi mieć klucz tenant/org i być objęty autoryzacją po stronie serwera; testy muszą sprawdzać zarówno dostęp dozwolony, jak i odmowę dostępu między tenantami. Treść klienta nie może trafiać do wspólnego korpusu bez wyraźnej podstawy i zgody.

### Spójność indeksu i cykl życia danych

PostgreSQL jest źródłem prawdy o wersjach i uprawnieniach. Ingest musi być idempotentny. Nowy indeks publikuj po walidacji, zachowując możliwość rollbacku; zmiana embeddingów wymaga wersjonowania i przebudowy indeksu.

Wycofanie dokumentu blokuje jego nowe użycie i dostęp do treści także w historii; zachowaj jedynie dozwolone metadane audytu. Usuwanie obejmuje bazę, pliki, wektory i cache, z opisaną retencją kopii zapasowych. Cache uwzględnia organizację, uprawnienia, kontekst maszyny i wersje indeksu/modelu. Testy dostępu obejmują pliki, historię, cache i zadania workera.

## 6. Monetyzacja

Ceny z briefu należy traktować jako **hipotezy do przetestowania**.

| Plan | Cena testowa | Założenie |
|---|---:|---|
| Free | 0 zł | 20 pytań miesięcznie; aktywacja i feedback |
| Pro | 49 zł/mies. | Użytkownik indywidualny; wyższy limit i historia |
| Business | od 199 zł/mies. | Zweryfikować, czy cena dotyczy organizacji, czy użytkownika; określić liczbę stanowisk, limity, rolę administratora i obsługę |

Pierwszy pilot powinien mieć prostą ofertę organizacyjną z liczbą stanowisk, limitem i zakresem wsparcia. Trzy plany są hipotezami do testowania, nie obowiązkowym zakresem premiery.

Potencjalne późniejsze źródła przychodu: licencje dla zespołów, legalnie pozyskane pakiety wiedzy, wdrożenia lub środowisko dedykowane. Przed ustaleniem limitów trzeba zmierzyć koszt jednego zapytania, wykorzystanie Free, konwersję na płatne plany i churn. Sprawdzać marżę brutto po kosztach LLM, infrastruktury, płatności i wsparcia; ceny podawać jako netto/brutto dopiero po decyzji podatkowej i rynkowej.

## 7. Koszty — model API z publicznych cenników i budżet infrastruktury

Obliczenie porównuje dwa scenariusze stawek. **Scenariusz A to założenie:** $0.75 / 1M input i $4.50 / 1M output; podczas tego przeglądu nie potwierdzono tych stawek dla GPT-5.4 mini, dlatego nie są aktualną ofertą modelu. **Scenariusz B:** Claude Sonnet 4.6, $3 / 1M input i $15 / 1M output, potwierdzone w [cenniku Anthropic](https://platform.claude.com/docs/en/about-claude/pricing) 14 listopada 2026. Przed zakupem sprawdź model, dostępność, region i stawki, również w [cenniku OpenAI](https://developers.openai.com/api/docs/pricing/). Dobór modelu wymaga oceny jakości, nie tylko ceny.

Założenia ruchu — **scenariusz, nie prognoza**: 70% Free po 8 pytań/miesiąc oraz 30% płatnych użytkowników aktywnych po 40 pytaniach/miesiąc. Średnia: **17,6 pytania na MAU/miesiąc**. Założenie tokenów na pytanie: scenariusz oszczędny 2 000 input + 500 output; scenariusz większego kontekstu 5 000 input + 1 000 output. Koszt embeddingów zapytań, jednorazowego indeksowania dokumentów, cache, ponowień, moderation, podatków, transferu i narzutów dostawcy nie jest wliczony. Cenniki są w USD; brak przeliczenia na PLN.

| MAU | Pytania/mies. | Scenariusz A — założenie (USD/mies.) | Scenariusz B — Sonnet 4.6 (USD/mies.) |
|---:|---:|---:|---:|
| 100 | 1 760 | ok. $6.60–$14.52 | ok. $23.76–$52.80 |
| 1 000 | 17 600 | ok. $66–$145.20 | ok. $237.60–$528 |
| 10 000 | 176 000 | ok. $660–$1,452 | ok. $2,376–$5,280 |

MAU oznacza aktywnego użytkownika, nie organizację ani subskrypcję. Przychód Business licz na organizację, uwzględniając jej stanowiska i zużycie. Tabela nie dowodzi rentowności planów.

Wzór: `koszt_generacji = pytania × (tokeny_input × stawka_input + tokeny_output × stawka_output) / 1 000 000`. Input obejmuje instrukcje, historię, kontekst RAG i narzędzia. Output obejmuje wszystkie rozliczane tokeny wyjścia, w tym reasoning, jeśli model je nalicza.

Kwoty wynikają bezpośrednio z podanych stawek i wolumenu tokenów; rzeczywiste użycie może znacząco odbiegać od scenariuszy. W szczególności retrieval, długość cytowanych fragmentów, odpowiedzi wieloetapowe i dobór modelu podnoszą koszt.

| MAU | Orientacyjny budżet nie-LLM na infrastrukturę (PLN/mies.) |
|---:|---:|
| 100 | 400–1 200 zł |
| 1 000 | 2 000–6 000 zł |
| 10 000 | 15 000–45 000 zł |

Powyższe koszty nie-LLM są **niezweryfikowanym budżetem planistycznym**, a nie sumą wycenionych pozycji ani ofertą dostawcy. Nie można ich traktować jako wiarygodnego total cost of ownership, dopóki nie zostaną dobrane region, dostępność, retencja, wolumen plików, SLA, observability i konkretny hosting PostgreSQL/Qdrant/object storage. Nie obejmują wynagrodzeń, marketingu, podatków, opłat płatniczych ani wsparcia. Przed decyzją użyć kalkulatorów wybranego dostawcy oraz pomiarów z pilotażu; nie dodawać wprost kwot w USD i PLN bez przyjętego kursu walut.

Przed ustaleniem cen przygotuj arkusz pozycji: compute, baza, indeks, storage/backup, sieć, monitoring, OCR/ingest, modele, płatności, licencje i obsługa. Ustal wolumen plików, retencję i szczytową współbieżność; samo MAU nie wyznacza infrastruktury. Policz marżę na organizację i próg pokrycia kosztów stałych.

## 8. Licencje, bezpieczeństwo i odpowiedzialność

### Dokumentacja producentów

Nie zakładać, że publicznie dostępny PDF wolno masowo pobierać, indeksować i udostępniać komercyjnie. Dla każdego źródła zapisywać pochodzenie, wersję i podstawę użycia. Priorytetem są umowy/licencje, własne materiały albo treści klienta, do których klient ma prawa. Nie scrapować wbrew warunkom serwisu. Prawnik powinien ocenić warunki licencji, cytowania, prawa do baz danych i przetwarzania w SaaS.

Sprawdź także licencje bibliotek i modeli embeddingowych. [Dokumentacja PyMuPDF](https://pymupdf.readthedocs.io/en/latest/about.html#license-and-copyright) wskazuje AGPL i wariant komercyjny; zgodność planowanego użycia wymaga osobnej oceny przed wdrożeniem. Prawo do dokumentu nie zastępuje prawa do użycia oprogramowania.

### Odpowiedzialność i bezpieczeństwo maszyn

- Odpowiedzi są informacyjne, nie stanowią zatwierdzonej instrukcji technologicznej.
- Pokazywać założenia, zakres i źródła; przy niepełnych danych pytać uzupełniająco lub odmówić rekomendacji.
- Brak komunikacji write-path z maszyną i brak automatycznego stosowania parametrów.
- Operator lub technolog musi zweryfikować wskazówki.
- Przy ryzyku szkody, niepewności co do sterowania lub nieznanym kontekście produkt powinien preferować ostrożność i eskalację do człowieka.
- Warunki produktu, ograniczenia odpowiedzialności i ubezpieczenie wymagają konsultacji prawnej i brokerskiej.

### Prywatność

Minimalizować logowanie, szyfrować transmisję i dane, zapewnić separację tenantów, kontrolę retencji i usuwania. Przed użyciem zewnętrznego LLM ustalić warunki przetwarzania, retencję i transfery danych; kwestie RODO i AI Act zweryfikować z prawnikiem.

## 9. Roadmapa na 12 miesięcy

| Okres | Priorytet |
|---|---|
| Miesiące 1–2 | Wywiady, źródła, jeden przypadek użycia, frontend/API i konta organizacji |
| Miesiące 3–4 | Ingest, retrieval, cytowania i benchmark; ograniczony prototyp |
| Miesiące 5–6 | Ewaluacja ekspercka, izolacja i poprawki; moduły kalkulatora/checklist warunkowo |
| Miesiące 7–8 | AWS, koszty, restore i pilot po spełnieniu bramek; walidacja płatności |
| Miesiące 9–10 | Feedback i niezawodność; Kubernetes jako laboratorium |
| Miesiące 11–12 | Eksperymenty ML poza ścieżką krytyczną, portfolio i decyzja o dalszej komercjalizacji |

Terminy zakładają 10–12 h tygodniowo, zgodnie z [planem rozwoju](AI_FULL_STACK_DEVELOPMENT_PLAN.md). Analiza NC read-only, rysunki i kolejne sterowania wymagają osobnej decyzji po wynikach pilota.

## 10. Backlog MVP — osiem pakietów prac

1. **Odkrywanie i bramki danych:** wywiady, wybór jednego sterowania/przypadku użycia, weryfikacja praw do korpusu i kryteria akceptacji. Nie ingestować źródeł bez zgody.
2. **Fundamenty:** frontend/API, logowanie, organizacje/role, migracje PostgreSQL i bazowa telemetria.
3. **Ingest i wyszukiwanie:** wersjonowanie źródeł, parser, chunking, Chroma, indeks i narzędzie administracyjne.
4. **RAG:** odpowiedzi z cytowaniami, odmowa przy braku źródła, limity, ochrona przed instrukcjami w treści źródeł oraz zestaw testowy.
5. **Korpus pilotażowy:** wybrane alarmy jednego sterowania; ekspercka weryfikacja i testy retrieval, poprawności cytowań i odpowiedzi.
6. **Moduły warunkowe:** deterministyczny kalkulator i checklisty wyłącznie dla zatwierdzonych danych; testy jednostek, brakujących danych i bezpiecznej odmowy.
7. **Beta i komercjalizacja:** onboarding, feedback, usage ledger, billing/webhooki idempotentne, dashboard kosztów i obsługi zgłoszeń.
8. **Pilotaż i release gate:** pilotaż z wybranymi zakładami, poprawki jakości/security, backup-restore test, pomiar kosztu i decyzja go/no-go.

Pakiety określają kolejność zależności, nie osiem sprintów po dwa tygodnie. Przeplatają się z nauką w miesiącach 1–8. Estymację godzinową wykonaj po discovery; oczekiwanie na źródła, ekspertów i partnerów jest osobną zależnością. Jeśli te bramki się opóźnią, nie należy zastępować źródeł nieautoryzowanymi kopiami — przesunąć harmonogram lub użyć wyłącznie własnych/wyraźnie dozwolonych materiałów.

## 11. Ryzyka i pozyskanie pierwszych klientów

| Ryzyko | Odpowiedź |
|---|---|
| Brak prawa do użycia manuali/katalogów | Bramki licencyjne przed ingestem; własne treści lub licencjonowane źródła |
| Błędne lub niebezpieczne zalecenie | Kalkulator deterministyczny, zakresy, cytowania, testy i odmowa przy braku danych |
| Halucynacje, nieaktualne źródła lub błędne cytowania | Zbiór testowy, wersjonowanie, ocena trafności retrieval i audyt cytowań |
| Prompt injection lub zatrute dokumenty | Źródła zatwierdzane, tekst dokumentów traktowany jako niezaufany, brak narzędzi wykonawczych i testy adversarialne |
| Wyciek między tenantami lub u dostawcy LLM | Izolacja danych, kontrola dostępu, minimalizacja promptu, umowy/ustawienia retencji i testy bezpieczeństwa |
| Wysoki koszt LLM | Limity, cache, krótszy kontekst i pomiar kosztu na pytanie |
| Niska konwersja z Free | Rozmowy z użytkownikami i pilotaże płatne przed rozbudową produktu |

**GTM:** docelowo przeprowadzić 15–20 rozmów z zakładami. Przy ograniczonym czasie zacząć od 2–3 aktywnych design partnerów i zwiększać ich liczbę po pomiarze kosztu wsparcia. Testować pilotaże z mierzalnym celem, np. częstotliwością użycia i oceną odpowiedzi. Szukać kanałów przez dystrybutorów narzędzi, szkoły CNC, wydarzenia branżowe i treści edukacyjne. Nie używać niezweryfikowanych obietnic o gwarantowanym skróceniu przestojów.

**Metryki pilotażu:** liczba aktywnych zakładów, częstotliwość użycia, udział odpowiedzi z poprawnie wskazanym źródłem, oceny użytkowników, konwersja na płatny plan i koszt na pytanie. Cele liczbowe należy ustalić po zebraniu danych bazowych.

## 12. Bramki decyzji i odpowiedzialność

Jedna osoba może łączyć role, ale ocenę merytoryczną zapewnia kompetentny ekspert CNC. Jego dostępność jest zależnością projektu.

| Bramka | Wymagany dowód | Odpowiedzialność |
|---|---|---|
| G0 — zakres i dane | Jeden przypadek użycia, kontekst sterowania/OEM, zatwierdzone źródła i ekspert | Właściciel produktu + ekspert; warunki źródeł z doradcą |
| G1 — prototyp | Odtwarzalny ingest, wersje/strony, autoryzacja i raport retrieval | Developer |
| G2 — pilot | Ocena ekspercka, cytowania, testy izolacji, limity, monitoring, restore i zasady przetwarzania danych | Developer + ekspert + właściciel produktu |
| G3 — płatny pilot | Uzgodniona oferta i wsparcie, koszt jednostkowy, rozliczenia i feedback | Właściciel produktu + partnerzy |
| G4 — rozszerzenie | Powtarzalna wartość, koszt obsługi, brak nierozwiązanych krytycznych błędów i zatwierdzenie nowych źródeł | Właściciel produktu + ekspert |

### Protokół jakości przed G2

- Minimum 100 oznaczonych przypadków do iteracji, np. 50 rozwojowych / 20 walidacyjnych / 30 zamrożonych testowych. Grupuj parafrazy i rodziny alarmów, aby ograniczyć przeciek danych. Mała próba nie dowodzi bezpieczeństwa przemysłowego.
- Uwzględnij odpowiedzi dostępne w korpusie, pytania bez odpowiedzi, brak wersji/OEM, konflikt źródeł i prompt injection.
- Raportuj Recall@5, wsparcie twierdzeń przez cytowania, błędne odpowiedzi bez dowodów i zbędne odmowy. Podawaj licznik/mianownik i wersję danych/modelu/konfiguracji. Roboczy cel Recall@5: ≥90% dla pytań z odpowiedzią, do uzgodnienia po baseline.
- Każde cytowanie musi prowadzić do dozwolonej wersji i strony; ekspert osobno sprawdza jego związek z twierdzeniem.
- Znany krytyczny błąd merytoryczny i każde ujawnienie danych innej organizacji blokują release do poprawy i ponownego testu. Przejście testów nie gwarantuje braku wszystkich możliwych błędów.
- Kalkulator, jeśli włączony, przechodzi niezależne zatwierdzone przypadki referencyjne i walidację jednostek/brakujących danych; nie dobiera samodzielnie bezpiecznych parametrów obróbki.
- Test obciążenia określa współbieżność i długość odpowiedzi; raport obejmuje p95, błędy i koszt. Test restore podaje osiągnięte RPO/RTO. Progi uzgodnij przed pilotem.

### Decyzja biznesowa po pilocie

Roboczy eksperyment: 2–3 organizacje przez 4–6 tygodni od onboardingu. Przed startem ustal przypadki użycia i baseline czasu wyszukania odpowiedzi dotychczasowymi narzędziami. Mierz użycie, jakość, czas wsparcia i gotowość do zapłaty.

Warunek dalszej komercjalizacji: spełnienie G2, powtarzalne użycie i co najmniej jedna konkretna deklaracja płatnego pilota na uzgodnionych warunkach. To próg eksperymentu, nie dowód dopasowania produktu do rynku. Brak wartości lub dostępu do źródeł oznacza zmianę/zawężenie przypadku użycia; projekt edukacyjny może być kontynuowany bez deklaracji gotowości komercyjnej.

## Rekomendacja wykonawcza

Najpierw zweryfikować problem i licencje, następnie zbudować ograniczone MVP: **wybrane alarmy jednego sterowania, cytowane odpowiedzi, kontrola dostępu i feedback**. Kalkulator oraz checklisty dodawać warunkowo po walidacji podstawowej wartości. Nie generować NC ani nie integrować się sterująco z maszyną. Przed rozszerzeniem korpusu przeprowadzić audyt praw do dokumentacji, a przed skalowaniem — testy jakości, izolacji tenantów i rzeczywistych kosztów.

## Otwarte punkty do walidacji

- Aktualne funkcje, ceny, rynki i pozycjonowanie 10–15 konkurentów w Polsce, Europie i globalnie.
- Prawa do ingestu, embeddingów, przechowywania i cytowania dokumentacji każdego producenta.
- Gotowość operatorów i zakładów do płacenia oraz najczęstszy, kosztowny przypadek użycia.
- Rzeczywisty koszt zapytania przy ustalonym modelu, długości kontekstu i obciążeniu.
- Wymagania prawne, RODO, transfer danych do dostawców LLM oraz odpowiedzialność za rekomendacje.


## Zmiany po końcowym przeglądzie — 14 listopada 2026

- Oddzielono minimalny pilot od rozszerzeń i usunięto sprzeczność dotyczącą kalkulatora.
- Dostosowano harmonogram do 10–12 h tygodniowo i planu rozwoju.
- Dodano kontekst OEM/wersji, serwerową walidację cytowań i cykl życia danych.
- Rozdzielono MAU, organizacje i subskrypcje; oznaczono niepotwierdzoną stawkę scenariusza A.
- Dodano przegląd licencji parsera i modeli, bramki jakości i warunki decyzji biznesowej.
