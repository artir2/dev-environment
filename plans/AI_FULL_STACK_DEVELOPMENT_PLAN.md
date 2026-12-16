# Plan rozwoju AI Full Stack Developera — CNC Copilot, Roblox i przyszłe laboratorium humanoida

**Data:** 14 listopada 2026
**Profil:** ponad 10 lat doświadczenia jako Senior C++ Developer w Nokii; narzędzia i symulatory BTS; znajomość C++, Pythona i Rusta.
**Projekt główny:** [CNC Copilot — plan projektu SaaS](./CNC_COPILOT_PLAN.md).
**Horyzont:** 12 miesięcy, 10–12 godzin tygodniowo; 48 tygodni pracy i 4 tygodnie rezerwy.
**Budżet czasu ścieżki CNC:** 480–576 godzin. Terminy są względne wobec rozpoczęcia; nie zakładają pracy pełnoetatowej.
**Dodatkowa ścieżka praktyczna:** [Roblox — Dolina Wynalazców](ROBLOX_DEVELOPMENT_PLAN.md).
**Przyszłe rozszerzenie:** [humanoid — setup i instalacja symulatora](HUMANOID_SIMULATOR_SETUP_PLAN.md), po dostarczeniu istniejącego planu użytkownika.

## 1. Cel zawodowy i sposób realizacji

Docelowa rola: **Senior AI Software Engineer / AI Full Stack Engineer**, ze specjalizacją w narzędziach dla inżynierii i przemysłu. Alternatywna specjalizacja po zakończeniu planu: AI Platform Engineer, jeśli bardziej interesują Cię infrastruktura, wydajność i utrzymanie modeli.

Wykorzystuj doświadczenie w projektowaniu systemów, debugowaniu, testowaniu i symulacji. Rozwijaj przede wszystkim brakujące kompetencje: aplikacje webowe, pracę z danymi i modelami, ewaluację probabilistycznych odpowiedzi oraz operacje chmurowe. Wiedzę o CNC trzeba zdobyć osobno i weryfikować z ekspertem domenowym.

Po zakończeniu planu powinieneś samodzielnie:

- Zaprojektować frontend, backend, bazę i integrację z LLM.
- Zbudować RAG z kontrolą dostępu, wersjonowaniem źródeł i cytowaniami.
- Zmierzyć jakość, koszt i opóźnienie oraz wskazać przyczyny błędów.
- Rozróżniać problemy wymagające promptu, wyszukiwania, reguł lub fine-tuningu.
- Wdrożyć aplikację w AWS, odtworzyć dane i diagnozować awarie Linux/Kubernetes.
- Zautomatyzować proces z kontrolą uprawnień, ponowień i skutków ubocznych.
- Używać asystenta kodowania i samodzielnie zweryfikować jego wynik.

## 2. Powiązanie z planem CNC Copilot

Dokument źródłowy opisuje produkt i ryzyka biznesowe; ten dokument opisuje naukę i wykonanie techniczne. Nie zmienia zakresu ani założeń biznesowych źródła. Ceny, popyt i kosztorysy z planu CNC pozostają hipotezami do walidacji.

| Element planu CNC | Kompetencje rozwijane w projekcie | Termin w tej ścieżce |
|---|---|---|
| Wywiady, jeden przypadek użycia, prawo do źródeł | Product discovery, wymagania, pochodzenie danych | M1–M2; następnie regularnie |
| Frontend, API, konta i organizacje | TypeScript, React/Next.js, FastAPI, SQL, autoryzacja | M1–M3 |
| Ingest i cytowane odpowiedzi | Embeddingi, baza wektorowa, RAG, ewaluacja | M3–M5 |
| Kalkulator i checklisty | Reguły domenowe, jednostki, walidacja i testowanie | M5–M6, warunkowo |
| Usage ledger, limity, feedback | Projektowanie SaaS, idempotencja, pomiar kosztu | M6–M7 |
| Pilotaż | Operacje, jakość, rozmowy z użytkownikami | M7–M8, po spełnieniu bramek |
| Dokumenty organizacji i audyt | Izolacja tenantów, retencja, bezpieczeństwo | Podstawy od M2; rozszerzenie M8 |
| Kontenery i chmura | Linux, AWS, IaC, CI/CD | Linux od M1; AWS M7–M8 |
| Skalowanie i utrzymanie | Kubernetes, obserwowalność, odporność | M9–M10 |
| Przyszłe rozszerzenia | Eksperymenty modeli, ocena wartości | M11–M12; bez automatycznego rozszerzania MVP |

Osiem sprintów MVP z planu CNC to zakres prac produktowych. Przy nauce i 10–12 h tygodniowo rozkładamy go na około 7–8 miesięcy. Cztery miesiące z dokumentu źródłowego nie są obietnicą terminu dla tego trybu pracy. Płatny pilotaż zależy dodatkowo od źródeł, eksperta i partnerów.

**Granice projektu zachowane z planu CNC:** brak generowania i edycji NC, brak wysyłania poleceń do maszyn, PLC i DNC; obliczenia deterministyczne; źródła zatwierdzone przed ingestem; cytowania do konkretnego wydania i strony; brak zgadywania brakujących parametrów. Modele eksperymentalne nie trafiają do produktu bez oceny.

## 3. Organizacja tygodnia i kontrola postępu

| Aktywność | Czas tygodniowo | Wynik |
|---|---:|---|
| Kurs / dokumentacja | 2 h | Krótkie notatki i jedno ćwiczenie |
| Implementacja CNC Copilot | 5–6 h | Mała, działająca funkcja |
| Testy, ewaluacja, Linux / infrastruktura | 2 h | Raport albo odtworzony scenariusz awarii |
| Retrospektywa, demo lub rozmowa domenowa | 1–2 h | Decyzja i zadania na kolejny tydzień |

Każdy sprint trwa dwa tygodnie: 20–24 h. Maksymalnie jeden główny kurs i jeden temat uzupełniający jednocześnie. Estymacje nauki poniżej oznaczają wybrane fragmenty kursów, a nie ukończenie całych programów.

Co dwa tygodnie zapisz: ukończoną funkcję, wynik pomiaru, wykorzystane materiały, błąd popełniony przez AI, własne wyjaśnienie decyzji i następny krok. Co miesiąc wykonaj demo oraz jedno ćwiczenie bez asystenta kodowania.

Przy 5–6 h tygodniowo przyjmij około 20–24 miesięcy. Przy opóźnieniach najpierw odłóż dodatkową bazę wektorową, drugi framework agentowy i dodatkowy projekt telecom. Zachowaj ewaluację, kontrolę dostępu i podstawy operacyjne.

## 4. Stos technologiczny i decyzje do podjęcia

| Warstwa | Wybór roboczy | Zakres nauki |
|---|---|---|
| Frontend | TypeScript, React, Next.js | JS, komponenty, stan, formularze, routing, streaming, dostępność |
| Backend | Python, FastAPI, Pydantic | HTTP, async, kontrakty, walidacja, timeouty, anulowanie |
| Dane | PostgreSQL, migracje | SQL, transakcje, indeksy, tenant_id, historia zużycia |
| Wektory | Chroma w prototypie; ocena Qdrant przed pilotem | Podobieństwo, filtry, indeksy ANN, backup, usuwanie |
| Alternatywa wektorowa | PostgreSQL + pgvector jako jeden eksperyment porównawczy | Ocena, czy jedna baza upraszcza utrzymanie |
| Pliki i ingest | Prywatny object storage, parser PDF, kolejka i worker | Hash, wersja, strony, retry, dead-letter queue |
| LLM | Jeden dostawca na start, prosty interfejs wymiany | Odpowiedzi strukturalne, streaming, tool calling, koszty |
| Workflow | Najpierw jawny kod Python; później LangGraph, jeśli potrzebny | Stan, wznowienia, limity, zatwierdzanie operacji |
| ML | scikit-learn, PyTorch, Hugging Face | Baseline, trening, walidacja, fine-tuning, LoRA |
| Uruchomienie | Docker Compose → AWS ECS/Fargate; K8s jako kolejny etap | Sieć, tożsamość, CI/CD, metryki, rollback |
| IaC | Terraform | Stan, plan zmian, moduły, odtworzenie i usunięcie laboratorium |
| Obserwowalność | Logi strukturalne, OpenTelemetry, metryki / dashboard | Śledzenie pojedynczej odpowiedzi od API do źródeł |

To propozycje do sprawdzenia w projekcie, a nie wymóg instalacji wszystkich narzędzi. Wektory: zachowujemy kierunek Chroma → ocena Qdrant z planu CNC. W M4 sporządź ADR porównujący także pgvector; wybierz jeden backend dla pilota i unikaj utrzymywania trzech równocześnie. Oceń jakość, filtry tenantów, koszty, kopie i złożoność synchronizacji.

C++ i Rust stosuj tam, gdzie pomiar uzasadnia ich użycie: generator danych, parser lub benchmark. Modelowanie produktu i integracje rozwijaj głównie w Pythonie. Jeden komponent systemowy wystarczy do pokazania kompetencji.

## 5. Szczegółowy harmonogram CNC — 24 sprinty

### M1 — fundamenty aplikacji LLM i Linux

**Sprint 1, tygodnie 1–2: diagnoza umiejętności i zakres produktu**

- Wykonaj samodzielnie: małe API Python, zapytanie SQL, prosty komponent JS i diagnozę procesu Linux. Zapisz luki.
- Zdefiniuj jeden przypadek: wyszukiwanie znaczenia wybranych alarmów dla konkretnego sterowania i wydania dokumentacji.
- Przygotuj scenariusz rozmów z operatorami/technologami, rozpocznij 3–5 rozmów z puli 15–20 docelowych rozmów z planu CNC.
- Załóż rejestr źródeł: pochodzenie, właściciel, zakres użycia, wersja, język, status zatwierdzenia.
- Utwórz szkielet aplikacji, konfigurację środowiska, lint i prosty CI. Sekrety poza repozytorium.
- **Rezultat:** opis problemu, backlog, lista luk i działający endpoint health. Jeśli brak źródeł, przygotuj własny korpus demonstracyjny oznaczony jako syntetyczny.

**Sprint 2, tygodnie 3–4: pierwsza integracja z modelem**

- Poznaj tokenizację, okno kontekstu, sampling, różnicę między modelem bazowym i instrukcyjnym.
- Zbuduj CLI i API przyjmujące pytanie oraz jawnie przekazany fragment dokumentu.
- Wymuś schemat odpowiedzi: odpowiedź, dowody, brakujące dane, status odpowiedzi. Wynik zawsze waliduj.
- Dodaj timeout, limit długości, ograniczone retry i rejestr zużycia tokenów.
- Linux: procesy, sygnały, deskryptory, uprawnienia, zmienne środowiskowe, logi.
- **Rezultat:** demo na 20 własnych pytaniach i raport czasu/kosztu. Brak traktowania deklarowanej przez LLM pewności jako skalibrowanej miary jakości.

### M2 — full stack, konta i dane

**Sprint 3, tygodnie 5–6: frontend i kontrakt API**

- Naucz się JS: obiekty, moduły, Promise, async/await; następnie typy TS i podstawy React.
- Zbuduj formularz pytania, wybór sterowania/wersji, listę źródeł, stan ładowania i obsługę błędów.
- Dodaj streaming odpowiedzi z możliwością przerwania; cytowania zatwierdzaj na podstawie zakończonego wyniku.
- **Rezultat:** działająca ścieżka przeglądarka → API → model. Użytkownik widzi błąd, brak danych i źródło.

**Sprint 4, tygodnie 7–8: PostgreSQL, tożsamość i Docker**

- Zaprojektuj users, organizations, memberships, conversations i messages; dodaj migracje.
- Zintegruj OIDC/OAuth z istniejącym dostawcą; przećwicz role i autoryzację po stronie API.
- Dodaj dwa testowe tenanty i sprawdź odmowę odczytu cudzej rozmowy.
- Uruchom frontend, API i PostgreSQL przez Compose; poznaj DNS kontenerów, porty i wolumeny.
- **Rezultat:** środowisko odtwarzalne z instrukcji, konta i test izolacji danych.

### M3 — źródła, ingest i pierwsze wyszukiwanie

**Sprint 5, tygodnie 9–10: pipeline dokumentów**

- Zbuduj sources, documents, document_versions i chunks z powiązaniem do organizacji lub korpusu wspólnego.
- Zachowuj identyfikator źródła, hash pliku, wydanie i stronę. Parsuj wyłącznie zatwierdzone materiały.
- Dodaj workera, idempotentny ingest, retry oraz status błędu; skan bez poprawnego tekstu skieruj do przeglądu.
- Przygotuj 50 pytań rozwojowych z oczekiwanym dokumentem/stroną i kategorią.
- **Rezultat:** powtórny import nie duplikuje danych; z odpowiedzi da się dojść do konkretnej wersji pliku.

**Sprint 6, tygodnie 11–12: embeddingi i baseline retrieval**

- Zaimplementuj baseline tekstowy oraz wektorowy w Chroma; poznaj cosine similarity i indeksy ANN.
- Dodaj filtry sterowania, wydania, języka i dostępu. Kontekst użytkownika ustala serwer.
- Porównaj trzy strategie chunkingu, w tym podział po sekcjach/alarmach. Zachowaj tabele z kontekstem.
- **Rezultat:** raport Recall@5 na zbiorze rozwojowym oraz przykłady błędów: zły model, zła wersja, niewłaściwy fragment.

### M4 — RAG i jakość wyszukiwania

**Sprint 7, tygodnie 13–14: odpowiedzi z dowodami**

- Zbuduj pipeline retrieval → kontekst → generacja → walidacja cytowań.
- Identyfikatory cytowań mapuj do pobranych fragmentów po stronie serwera; odrzucaj nieistniejące odwołania.
- Dodaj pytania doprecyzowujące dla brakującego sterowania/wersji i odmowę przy braku dowodów.
- **Rezultat:** odpowiedź wskazuje stronę i wydanie; system nie tworzy linków źródłowych z dowolnego tekstu modelu.

**Sprint 8, tygodnie 15–16: hybryda, reranking i wybór bazy**

- Porównaj wyszukiwanie tekstowe, wektorowe, hybrydowe i opcjonalny reranker na tych samych pytaniach.
- Wykonaj ograniczony benchmark Qdrant i pgvector na tym samym korpusie; wybierz backend pilota w ADR.
- Zmierz latency p50/p95, Recall@5, koszt ingestu i wpływ filtrów; zdefiniuj liczbę równoczesnych zapytań i sprzęt.
- **Rezultat:** powtarzalny raport i jedna utrzymywana konfiguracja. Reranker zostaje, jeśli poprawa jakości uzasadnia koszt/opóźnienie.

### M5 — ewaluacja, bezpieczeństwo danych i kalkulator

**Sprint 9, tygodnie 17–18: zestaw jakości i odporność**

- Rozbuduj zestaw do co najmniej 100 przypadków; przykładowo 50 do rozwoju, 20 do walidacji i 30 zamrożonych do oceny końcowej.
- Oznacz pytania poprawne, niejednoznaczne, bez źródła, ze złą wersją i próbą prompt injection. Mała próba nie potwierdza bezpieczeństwa produktu.
- Testuj wyciek między tenantami w API, retrieval, plikach, cache i historii. Testuj wycofanie dokumentu z wyników.
- Z ekspertem oceń merytoryczne twierdzenia i cytowania. Automatyczny LLM-as-judge jest pomocą, nie jedynym arbitrem.
- **Rezultat:** raport kategorii błędów, testy regresji i bramka blokująca znane naruszenia izolacji.

**Sprint 10, tygodnie 19–20: deterministyczne obliczenia**

- Jeśli dostępne są zatwierdzone wymagania domenowe, zbuduj kalkulator Vc/RPM/Feed/Fz z jawnymi jednostkami i wymaganymi danymi.
- Model może rozpoznać intencję i zebrać dane; obliczenia wykonuje kod z walidacją, a wynik zachowuje pochodzenie założeń.
- Testuj konwersje jednostek, zero/ujemne wartości, brakujące parametry i granice zakresu.
- **Rezultat:** kalkulator sprawdzony względem niezależnych przykładów zatwierdzonych przez eksperta. Bez danych domenowych sprint przeznacz na poprawę RAG; moduł pozostaje wyłączony.

### M6 — automatyzacja, checklisty i narzędzia AI

**Sprint 11, tygodnie 21–22: kontrolowany workflow**

- Zaprojektuj routing pytania: wiedza, obliczenie, checklista, doprecyzowanie.
- Udostępnij modelowi wąskie narzędzia z walidowanymi argumentami. Dodaj limity kroków/czasu/kosztu i anulowanie.
- Checklisty oprzyj na zatwierdzonych materiałach; nie twórz autonomicznych instrukcji sterowania maszyną.
- **Rezultat:** deterministyczny workflow z testami ścieżek i obsługą awarii narzędzia; framework tylko jeśli upraszcza stan i wznowienia.

**Sprint 12, tygodnie 23–24: automatyzacja zaplecza**

- Zautomatyzuj import zatwierdzonego dokumentu → walidację → indeks staging → ewaluację → propozycję publikacji.
- Dodaj grupowanie feedbacku i propozycję zgłoszenia. Zewnętrzna publikacja pozostaje osobnym zatwierdzanym krokiem.
- Przećwicz lokalny serwer MCP z jednym narzędziem tylko do odczytu oraz porównaj go z bezpośrednim API.
- Wybierz jedno ćwiczenie w n8n, jeśli potrzebujesz automatyzacji integracji; nie dodawaj go jako kolejnej obowiązkowej warstwy produktu.
- **Rezultat:** workflow można ponowić po awarii bez podwójnego importu lub powielonych zdarzeń.

### M7 — AWS, infrastruktura jako kod i ekonomika

**Sprint 13, tygodnie 25–26: staging w AWS**

- Poznaj IAM, role, VPC, podsieci, security groups, TLS, S3, ECR oraz logi i metryki.
- Wdróż kontenery w ECS/Fargate i bazę zarządzaną, jeśli mieści się w budżecie; dobór usług opisz w ADR.
- Skonfiguruj sekrety, dostęp CI przez tożsamość krótkotrwałą i prywatne pliki.
- Opisz infrastrukturę Terraformem. Ustal budżet i alerty przed uruchomieniem zasobów.
- **Rezultat:** staging odtwarzalny z kodu; zapis kosztów i procedura usunięcia środowiska laboratoryjnego.

**Sprint 14, tygodnie 27–28: limity i naliczanie zużycia**

- Dodaj usage ledger, limity tenantów, feedback i dashboard: tokeny, błędy, liczba zapytań, koszt.
- Rozróżniaj zapytanie użytkownika, próbę wywołania i retry; nie naliczaj wielokrotnie tego samego zdarzenia biznesowego.
- Billing realizuj początkowo w sandboxie z idempotentnymi webhookami; płatności produkcyjne zależą od gotowości pilota.
- **Rezultat:** test ponowionego webhooka, przekroczonego limitu i przerwanego streamingu; własna kalkulacja kosztu 1000 zapytań.

### M8 — pilotaż i obsługa danych organizacji

**Sprint 15, tygodnie 29–30: bramka pilotażu**

- Przeprowadź przegląd jakości z ekspertem, kontroli dostępu, źródeł i konfiguracji przetwarzania danych.
- Przećwicz backup/restore, rollback aplikacji i przywrócenie poprzedniego indeksu.
- Ustal z partnerami zakres, zbierane metryki i sposób zgłaszania błędów. Nie wysyłaj zaproszeń automatycznie.
- **Rezultat:** ograniczony pilotaż, jeśli bramki są spełnione. W przeciwnym razie wewnętrzne demo i jawna lista blokad.

**Sprint 16, tygodnie 31–32: dokumenty prywatne i feedback**

- Dodaj kontrolowaną ścieżkę dokumentów organizacji, role, retencję i usuwanie w bazie, plikach oraz wektorach.
- Opisz zachowanie kopii zapasowych po żądaniu usunięcia i zakres audytu bez nadmiernego logowania treści.
- Zbierz wyniki sesji pilotażowych; popraw trzy najczęstsze problemy zamiast rozszerzać zakres sterowań.
- **Rezultat:** raport użyteczności i kosztu oraz decyzja o dalszym rozwijaniu SaaS. Brak partnerów nie blokuje nauki na własnych danych.

### M9 — Kubernetes

**Sprint 17, tygodnie 33–34: lokalny klaster**

- Ukończ wybrane ćwiczenia LFS158 i Kubernetes Basics na kind lub minikube.
- Wdróż API, frontend i worker; poznaj Deployment, Service, Job, ConfigMap, Secret, probes, requests i limits.
- Przećwicz discovery/DNS, ingress, storage, RBAC i ograniczanie ruchu sieciowego.
- **Rezultat:** lokalna instalacja z manifestów i opis różnicy między stanem pożądanym a faktycznym.

**Sprint 18, tygodnie 35–36: awarie i EKS**

- Wywołaj OOM, błędny image, wadliwą konfigurację, niedostępność usługi i przeciążenie workera.
- Dodaj Helm, kontrolowany rollout/rollback i eksperyment autoskalowania.
- Opcjonalnie uruchom krótki lab EKS po kalkulacji kosztu; usuń zasoby po ćwiczeniu i sprawdź pozostałe wolumeny/load balancery.
- **Rezultat:** pięć kart awarii z objawem, diagnozą, naprawą i zapobieganiem. Decyzja ECS versus EKS oparta na wymaganiach, nie samym celu nauki K8s.

### M10 — niezawodność i Linux w praktyce

**Sprint 19, tygodnie 37–38: obserwowalność i obciążenie**

- Połącz trace API, kolejki, wyszukiwania i LLM; redaguj dane wrażliwe w telemetryce.
- Zdefiniuj robocze SLI/SLO na podstawie pomiarów: dostępność, p95, odsetek błędów i świeżość indeksu.
- Przetestuj 1/5/10 równoczesnych sesji z ustaloną długością pytań i odpowiedzi. Rozdziel czas modelu od retrieval.
- **Rezultat:** raport wąskiego gardła i jedna optymalizacja zweryfikowana pomiarem.

**Sprint 20, tygodnie 39–40: systemy i odtwarzanie**

- Linux: systemd, journalctl, ss, lsof, strace, tcpdump; diagnoza CPU, RAM, deskryptorów, DNS i TLS.
- Zmierz pełne odtworzenie staging z kopii; ustal osiągane RPO/RTO, zamiast deklarować je bez testu.
- Jeśli profilowanie uzasadnia, zbuduj jeden komponent C++ lub Rust i porównaj z Pythonem na tych samych danych.
- **Rezultat:** runbook incydentu i odtworzenia oraz raport porównawczy. Bez wąskiego gardła komponent systemowy pozostaje osobnym laboratorium.

### M11 — uczenie modeli i fine-tuning

**Sprint 21, tygodnie 41–42: fundamenty ML/PyTorch**

- Uzupełnij wektory, macierze, prawdopodobieństwo, entropię, pochodne, gradient i cross-entropy.
- Wytrenuj małą sieć: dane, batch, autograd, optimizer, walidacja, overfitting, zapis checkpointu.
- Przygotuj zadanie klasyfikacji intencji CNC; porównaj reguły, TF-IDF + klasyfikator i LLM z przykładami.
- Rozdziel podobne szablony pytań między zbiory na poziomie rodzin, aby ograniczyć przeciek danych.
- **Rezultat:** macro-F1, wyniki klas, confusion matrix, koszt i latency dla baseline'ów.

**Sprint 22, tygodnie 43–44: dostrajanie i wnioskowanie**

- Dostrój mały model; wykonaj ograniczony eksperyment LoRA na modelu instrukcyjnym, jeśli zasoby i licencja pozwalają.
- Ucz formatowania lub klasyfikacji; aktualną wiedzę źródłową nadal dostarczaj przez RAG.
- Porównaj prompt, RAG tam, gdzie zadanie wymaga wiedzy, i fine-tuning na odpowiednio rozdzielonych zadaniach/testach.
- Sprawdź pamięć, czas treningu, kwantyzację i lokalne inference; wynajmij GPU tylko na ograniczony eksperyment, jeśli potrzebne.
- **Rezultat:** model card, pochodzenie danych, parametry eksperymentu i decyzja wdrożyć/odrzucić. Brak poprawy jest pełnoprawnym wynikiem.

### M12 — portfolio i gotowość zawodowa

**Sprint 23, tygodnie 45–46: wydanie demonstracyjne**

- Zamroź zakres, uruchom ewaluację końcową i przygotuj publiczne demo wyłącznie z dopuszczonymi materiałami.
- Opisz architekturę, model zagrożeń, koszty, ograniczenia, wyniki i trzy kluczowe ADR.
- Nagraj krótkie demo: poprawna odpowiedź, brak danych, izolacja organizacji, awaria i jej diagnoza.
- **Rezultat:** portfolio możliwe do oceny przez inną osobę z instrukcji, bez przekazywania sekretów.

**Sprint 24, tygodnie 47–48: transfer umiejętności i rozmowy techniczne**

- Przygotuj opis projektu do CV po polsku i angielsku, oparty wyłącznie na rzeczywistych pomiarach.
- Przećwicz system design: RAG dla wielu organizacji, idempotentny ingest, wybór bazy, awaria LLM i budżet.
- Opcjonalny mini-projekt: zastosuj gotowy pipeline do syntetycznych logów BTS i napisz generator C++/Rust. Limit: jeden sprint, bez budowy drugiego SaaS.
- Wybierz dalszą specjalizację: produkt AI, platforma AI lub inference/performance.
- **Rezultat:** portfolio, lista dowodów kompetencji i następny plan na 3 miesiące.

## 6. Materiały online i ćwiczenia

Linki prowadzą do materiałów autorów, dokumentacji lub organizatorów. To wybrane rozdziały do realizacji z projektem. Dostępność płatnych modułów i ceny należy sprawdzić przed zakupem; plan nie wymaga zakupu całego zestawu.

| Materiał | Kiedy | Zakres i ćwiczenie | Budżet pracy z materiałem |
|---|---|---|---:|
| [Hugging Face LLM Course](https://huggingface.co/learn/llm-course/en/chapter1/1) | M1, M3, M11 | Tokenizacja, Transformers, dane, fine-tuning; uruchom model i wyjaśnij pipeline | 20–28 h |
| [Full Stack Open](https://fullstackopen.com/en/) | M2–M4 | Wybrane części JS/React/TS i testowania; buduj UI CNC przy backendzie Python | 24–32 h |
| [Next.js Learn](https://nextjs.org/learn) | M2 | Routing i granice klient/serwer; dodaj widok historii | 4–6 h |
| [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/) | M1–M3 | Walidacja, zależności, błędy i bezpieczeństwo; kontrakt odpowiedzi CNC | 6–8 h |
| [Introduction to Linux — LFS101](https://training.linuxfoundation.org/training/introduction-to-linux/) | M1–M2, M10 | Wybierz luki administracyjne; przeprowadź diagnozę procesu i sieci | 6–10 h |
| [Docker — Get started](https://docs.docker.com/get-started/) | M2 | Obrazy, sieci i Compose; odtwórz cały stos | 4–6 h |
| [DeepLearning.AI — Retrieval Augmented Generation](https://www.deeplearning.ai/courses/retrieval-augmented-generation) | M3–M5 | Architektura i ewaluacja RAG; raport retrieval i generacji | 10–14 h |
| [Chroma Docs](https://docs.trychroma.com/) / [Qdrant Docs](https://qdrant.tech/documentation/) / [pgvector](https://github.com/pgvector/pgvector) | M3–M4 | Wspólny benchmark i wybór jednego backendu | 5–7 h |
| [Hugging Face Agents Course](https://huggingface.co/learn/agents-course/en/unit0/introduction) | M6 | Narzędzia, workflow i ewaluacja; kontrolowany routing CNC | 8–10 h |
| [Model Context Protocol](https://modelcontextprotocol.io/docs/getting-started/intro) | M6 | Kontrakty i uprawnienia; lokalne narzędzie tylko do odczytu | 2–4 h |
| [AWS — ścieżka Architect](https://aws.amazon.com/training/learn-about/architect/) | M7–M8 | IAM, sieć, storage, compute i niezawodność; staging | 12–16 h |
| [AWS Workshops](https://workshops.aws/) | M7–M8 | Wybierz jeden warsztat kontenerowy lub Bedrock; odtwórz jedną funkcję projektu | 3–5 h |
| [Terraform Tutorials](https://developer.hashicorp.com/terraform/tutorials) | M7 | Plan, stan i cykl życia; środowisko laboratoryjne | 4–6 h |
| [Introduction to Kubernetes — LFS158](https://training.linuxfoundation.org/training/introduction-to-kubernetes/) i [Kubernetes Basics](https://kubernetes.io/docs/tutorials/kubernetes-basics/) | M9 | Wdrożenie, aktualizacja, skalowanie i awarie | 12–16 h |
| [PyTorch — Learn the Basics](https://docs.pytorch.org/tutorials/beginner/basics/intro.html) | M11 | Pełny mały eksperyment treningowy | 6–8 h |
| [Hugging Face PEFT](https://huggingface.co/docs/peft/index) | M11 | LoRA, zapis adaptera i porównanie z bazowym modelem | 3–5 h |

Na 14.11.2026 potwierdzono w przeglądarce zakres LLM Course, Full Stack Open i LFS158; materiały RAG zostały odnalezione w poprzednim przeglądzie, ale ponowne pobranie strony zwróciło HTTP 403. Pozostałe odnośniki są oficjalnymi punktami wejścia; nie oznacza to potwierdzenia aktualnej ceny ani ukończenia kursu. Łączny zakres materiałów przekracza bazowe 2 h tygodniowo: część ćwiczeń kursowych realizuj w czasie implementacji tej samej funkcji; pozostałe traktuj jako referencję, bez podwójnego liczenia godzin.

## 7. Jak ćwiczyć korzystanie z AI

Wybierz jednego głównego asystenta kodowania i jedno narzędzie konwersacyjne do wyjaśnień. Porównania narzędzi ogranicz do konkretnego zadania i dostępnych kont. Nie zakładaj stałej przewagi jednego modelu.

Proces każdej większej zmiany:

1. Sam zapisz problem, ograniczenia i kryteria akceptacji.
2. Poproś AI o warianty rozwiązania i wskazanie brakujących danych.
3. Zleć małą zmianę; przejrzyj diff i zależności.
4. Sprawdź działanie na niezależnych danych, błędach i przypadkach brzegowych.
5. Wyjaśnij sam kod i kompromisy, a następnie zapisz wykryte błędy AI.

Ćwiczenia rotacyjne: diagnoza timeoutu; przegląd migracji SQL; plan testu izolacji tenantów; wygenerowanie danych syntetycznych z etykietą pochodzenia; analiza profilu CPU; przygotowanie ADR. Dane wygenerowane przez AI podlegają przeglądowi i nie zastępują niezależnego testu eksperckiego.

Mierz czas zadania, liczbę poprawek, błędy znalezione przez człowieka i zdolność odtworzenia rozwiązania bez AI. Nie mierz postępu liczbą wygenerowanych linii.

## 8. Metryki i bramki akceptacji

Poniższe liczby to **robocze cele edukacyjne**, nie dowód gotowości do bezpiecznego zastosowania przemysłowego. Po pierwszych pomiarach uzgodnij progi pilota z ekspertem i partnerami. Wyniki podawaj z liczebnością próby, wersją modelu, danych i konfiguracji.

| Obszar | Pomiar / robocza bramka |
|---|---|
| Retrieval | Recall@5: czy oczekiwany fragment znalazł się w pięciu wynikach; roboczy cel ≥90% dla pytań z odpowiedzią w korpusie |
| Cytowania | 100% identyfikatorów rozwiązuje się do dozwolonego dokumentu/wersji/strony; osobno ocena, czy fragment wspiera twierdzenie |
| Merytoryka | Ekspert ocenia poprawność i kompletność; znany błąd krytyczny blokuje pilota do wyjaśnienia i poprawy |
| Brak wiedzy | Osobno licz błędne odpowiedzi bez dowodu oraz zbędne odmowy; sprawdzaj pytania spoza korpusu i niejednoznaczne |
| Kalkulator | Wszystkie zatwierdzone przypadki referencyjne i testy jednostek/brakujących danych przechodzą |
| Izolacja | Wszystkie zaplanowane testy dostępu między tenantami przechodzą; każde potwierdzone ujawnienie blokuje release |
| Wydajność | p50/p95 osobno dla retrieval, pierwszego tokenu i pełnej odpowiedzi; z określonym obciążeniem |
| Koszt | Koszt odpowiedzi i 1000 zapytań obejmuje LLM, embeddingi, reranking, retry oraz udział kosztów stałych |
| Odtwarzanie | Udany test restore bazy, plików i indeksu; zmierzone RPO/RTO |
| Wartość produktu | Powroty użytkowników, oceny i gotowość do pilota; próg biznesowy po rozmowach i pomiarach bazowych |

Kamienie milowe:

- **Po M2:** samodzielnie budujesz pełną ścieżkę web/API/SQL i diagnozujesz błąd HTTP.
- **Po M4:** potrafisz uzasadnić jakość retrieval i wybór magazynu wektorów.
- **Po M6:** masz ograniczony prototyp CNC i kontrolowany workflow narzędzi.
- **Po M8:** staging w AWS, pomiar kosztów i pilot albo udokumentowane blokady.
- **Po M10:** wdrożenie K8s, scenariusze awarii i odtworzenie danych.
- **Po M12:** portfolio i porównanie metod ML/LLM z niezależnym testem.

## 9. Koszty, zależności i warianty awaryjne

Budżet ustal przed uruchomieniem usług. Plan nie przyjmuje aktualnych cen API, AWS ani GPU. Najpierw oszacuj, następnie porównaj rachunek z pomiarami. Podziel wydatki na naukę, prototyp, pilota i eksperymenty GPU.

- Korzystaj lokalnie z Compose i kind/minikube, dopóki nie potrzebujesz środowiska zewnętrznego.
- Alert budżetowy nie zatrzymuje zasobów. Sprawdzaj koszty EKS, bazy, NAT, storage, load balancerów i logów po laboratorium.
- Nie kupuj GPU przed uruchomieniem małego eksperymentu i ustaleniem wymagań pamięci.
- Jeśli brak źródeł CNC: kontynuuj technikę na własnym korpusie syntetycznym, bez przedstawiania go jako zweryfikowanej wiedzy produkcyjnej.
- Jeśli brak eksperta: rozwijaj produkt demonstracyjny; nie deklaruj jakości zaleceń CNC ani gotowości pilota.
- Jeśli brak klientów: wykonaj kolejne rozmowy i ocenę problemu przed dodaniem kolejnych modułów.
- Jeśli brak środków na AWS/EKS: zachowaj IaC i test lokalny; zaznacz, że wdrożenie chmurowe nie zostało wykonane.
- Przegląd warunków danych i wymagań prawnych z planu CNC jest osobną zależnością przed pilotażem; ten plan nie stanowi analizy prawnej.

## 10. Artefakty końcowe i certyfikacja

Docelowe artefakty to wymagania na przyszłe sprinty, nie deklaracja istnienia tych plików:

| Artefakt | Co powinien zawierać |
|---|---|
| README i instrukcja demo | Zakres, uruchomienie, dane demonstracyjne, ograniczenia |
| Architektura i ADR | Baza wektorowa, routing LLM, hosting ECS/EKS, sposób wersjonowania |
| Rejestr źródeł | Pochodzenie, wersje, zakres użycia i status zatwierdzenia |
| Zestaw ewaluacyjny | Rozdzielone zbiory, etykiety eksperta, raport i regresje |
| Runbook | Diagnoza awarii, rollback, backup i odtworzenie |
| Raport kosztu i obciążenia | Założenia, pomiary, konfiguracja, ograniczenia |
| Model card | Dane, licencja, trening, metryki i decyzja wdrożeniowa |
| Demo i opis do CV | Rzeczywiste funkcje oraz liczby wynikające z pomiarów |

Certyfikacja jest opcjonalna. Po praktyce wybierz jeden kierunek: AWS architecture albo Kubernetes application development/administration. Przed zakupem sprawdź aktualny egzamin i sylabus. Przy ograniczonym czasie priorytet mają działający system i raporty, następnie egzamin.

## 11. Lista startowa — pierwsze 14 dni

- [ ] Ustalić stałe bloki 10–12 h tygodniowo i termin pierwszego demo.
- [ ] Wykonać diagnozę Python/SQL/JS/Linux i zapisać luki.
- [ ] Wybrać jeden przypadek CNC oraz partnera do oceny domenowej.
- [ ] Przygotować pytania do rozmów; przeprowadzić pierwsze 3–5 rozmów, jeśli partnerzy dostępni.
- [ ] Utworzyć rejestr źródeł; zatwierdzić materiały lub przygotować korpus syntetyczny.
- [ ] Przygotować 20 pytań, w tym niejednoznaczne i bez odpowiedzi.
- [ ] Uruchomić szkielet FastAPI, health i podstawowy CI.
- [ ] Przeczytać wybrane wprowadzenie LLM Course i tutorial walidacji FastAPI.
- [ ] Zrobić demo, zapisać wyniki oraz zakres sprintu 2.

## 12. Dziennik realizacji

| Sprint / data | Dostarczony wynik | Pomiar / dowód | Luka / blokada | Następna decyzja |
|---|---|---|---|---|
| 1 / do ustalenia | — | — | — | Potwierdzenie przypadku użycia i źródeł |

Aktualizuj plan co miesiąc na podstawie czasu, wyników ewaluacji i walidacji produktu. Zmiana terminów powinna wynikać z zakresu i zależności; ukończenie kursu samo w sobie nie oznacza ukończenia etapu.


## 13. Roblox — rozwój gry i nauka z agentami AI

Pełny opis produktu, architektury, środowiska i ośmiu sprintów zawiera [plan Roblox](ROBLOX_DEVELOPMENT_PLAN.md). Projekt **Dolina Wynalazców** wykorzystuje widoczną na zrzucie dolinę jako bazę kooperacyjnej gry o odbudowie osady. Pętla: wyprawa → części → naprawa → nagroda → nowe miejsce. Pierwszy działający przekrój to zebranie części i naprawa kładki. Docelowe MVP obejmuje trzy zlecenia, dwa projekty konstrukcji, zapis osobisty i NPC Iskrę.

### 13.1. Budżet i kolejność

Bazowe 12 miesięcy i 480–576 h w sekcjach 1–12 dotyczą CNC. Roblox wymaga dodatkowo **96–128 h** (16 aktywnych tygodni po 6–8 h) i 2–4 tygodni rezerwy kalendarzowej. Nie wliczamy tych godzin drugi raz jako kursów lub ćwiczeń CNC.

**Wariant domyślny przy stałych 10–12 h tygodniowo:** zachowaj kolejność CNC z sekcji 5 i realizuj Roblox w osobnym bloku po niej. Przy wykorzystaniu pełnego tygodniowego budżetu Roblox zajmie orientacyjnie 8–13 aktywnych tygodni plus rezerwa; sprinty prowadź według godzin i kryteriów, nie sztywnych dat. Łącznie obie ścieżki: 576–704 h, orientacyjnie 15–17 miesięcy z rezerwami. Humanoid nie jest w tej estymacji.

Jeśli chcesz zacząć od gry, przenieś cały blok Roblox przed M1; harmonogram CNC zacznie się odpowiednio później. Przy pracy równoległej 6–8 h na Roblox pozostawia z 10–12 h tylko 2–6 h na CNC, więc pierwotny termin roczny przestaje obowiązywać. Utrzymanie tempa obu projektów wymagałoby 16–20 h tygodniowo. Aktualizuj termin według faktycznego podziału czasu.

### 13.2. Nauka przez kolejne etapy

| Etap | Umiejętności | Dowód postępu i transfer do AI Full Stack |
|---|---|---|
| R0: środowisko | Studio, Rojo, VS Code, granice synchronizacji | Odtworzone połączenie; praktyka środowisk zdalnych |
| R1: interakcja | Luau, typy, moduły, zdarzenia | Własny moduł bez AI; kontrakty i odpowiedzialności |
| R2: pierwsza pętla | Serwer autorytatywny, walidacja remote, stan zadania | Odrzucenie fałszywej nagrody; analogia do walidacji API |
| R3: UX i zadania | HUD, dotyk, tutorial, maszyny stanów | Nowa osoba kończy zadanie; test użyteczności |
| R4: zapis | Współbieżność, wersje danych, retry, obsługa awarii | Powrót postępu i brak nadpisania po błędzie odczytu |
| R5: robot NPC | Roblox Humanoid, pathfinding, diagnostyka stanu | Robot wraca po utknięciu; projektowanie odpornego workflow |
| R6: jakość | Test wieloklientowy, profilowanie, nadużycia | Raport dla 1/2/4 klientów; pomiary zamiast deklaracji |
| R7: odbiór | Playtest, metryki, dokumentacja, demo | 3–5 sesji i decyzja o dalszym zakresie |

Materiały oraz ćwiczenia przypisano do sprintów w planie Roblox. Tygodniowo w jego budżecie: 1,5–2 h nauki, 3–4 h kodu, 1–1,5 h testów i 0,5 h notatek. Przyspieszenie kalendarza nie oznacza pomijania testów ani samodzielnego sprawdzianu raz na sprint.

### 13.3. Agenci AI i portfolio

Stosuj proces z sekcji 7. Role projektanta, implementatora, recenzenta i tutora mogą być wykonywane kolejno jednym narzędziem. Mały zakres plików, kryteria odbioru i raport faktycznie wykonanych kontroli są wymagane przy każdym zadaniu. Nie utożsamiaj udanego builda Rojo z testem w Studio.

Portfolio Roblox obejmie demo, źródła, instrukcję synchronizacji, kontrakty remote, scenariusze awarii i dziennik błędów AI. Pokazuje projektowanie gry sieciowej oraz współpracę z agentami; kompetencje RAG, web i chmury nadal potwierdza projekt CNC. Gra nie wymaga LLM w runtime ani zewnętrznego backendu w MVP.

## 14. Furtka na plan humanoida i symulatora

Przygotowano [miejsce na dołączenie istniejącego planu](HUMANOID_SIMULATOR_SETUP_PLAN.md). Status: oczekiwanie na dokument użytkownika. Nie wybrano symulatora, modelu robota, GPU ani stosu instalacyjnego. Roblox Humanoid jest komponentem postaci w grze; nie oznacza gotowego środowiska robotyki.

Po dostarczeniu dokumentu: zachowaj źródło → zinwentaryzuj sprzęt i cel → sprawdź zgodność wersji w oficjalnej dokumentacji → przygotuj konkretne kroki instalacji i usunięcia → wykonaj test uruchomienia oraz odtworzenia. Następnie dodaj estymację i terminy do tego planu. Do tego czasu ścieżka nie zużywa obowiązkowego budżetu i nie blokuje CNC ani Roblox.

Transfer wiedzy: Python/C++, Linux, kontenery, profilowanie, maszyny stanów i powtarzalne eksperymenty. Kinematykę, dynamikę i sterowanie dodamy dopiero w zakresie wynikającym z dostarczonego planu. Instalacja symulatora, trening modelu i sterowanie realnym robotem to oddzielne rezultaty, wymagające osobnych kryteriów odbioru.
