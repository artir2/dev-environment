# Humanoid — miejsce na plan środowiska i symulatora

**Data:** 14 listopada 2026. **Status:** oczekuje na istniejący plan użytkownika. To szablon integracji, nie gotowa instrukcja instalacji.
**Powiązania:** [plan AI Full Stack](AI_FULL_STACK_DEVELOPMENT_PLAN.md), [gra Roblox](ROBLOX_DEVELOPMENT_PLAN.md).

## 1. Cel i zakres

Przygotować odtwarzalne środowisko symulacji humanoida na podstawie dokumentu, który użytkownik dostarczy później. Nazwa humanoida, symulator, system operacyjny, sprzęt, biblioteki i wymagania pozostają do ustalenia z tego dokumentu. Rozróżnić Roblox Humanoid od modelu robota do symulacji fizycznej; potwierdzić zamierzony zakres przy przyjęciu materiału.

Na tym etapie nie instalujemy zależności, nie wybieramy ROS 2, MuJoCo, Isaac Sim ani Gazebo i nie kupujemy GPU. Przykłady nazw nie są rekomendacją wyboru.

## 2. Przyjęcie dostarczonego planu

1. Zachować dokument źródłowy i wskazać jego ścieżkę, datę oraz wersję w tym pliku. Nie zastępować go domyślnym planem.
2. Wypisać cel demonstracji, model robota, format modelu, licencje i ograniczenia.
3. Zinwentaryzować host: OS, CPU, RAM, wolne miejsce, GPU/VRAM, sterownik, wirtualizacja i sposób dostępu do GUI. Oddzielić komputer lokalny od obecnego kontenera.
4. Sprawdzić oficjalną macierz zgodności: symulator, OS, sterownik, runtime GPU, Python i ewentualny middleware. Wskazać konflikty z obecnym środowiskiem.
5. Przygotować listę instalacji z wersjami, miejscem instalacji, wymaganymi uprawnieniami, rozmiarem pobrań i sposobem usunięcia. Wybrać host / osobne środowisko / kontener na podstawie wymagań.
6. Dopiero wtedy oszacować czas, koszty i zaplanować wykonanie zgodnie z zakresem dostarczonego planu.

## 3. Pola do uzupełnienia

| Pole | Stan |
|---|---|
| Dokument źródłowy / wersja | Oczekuje na dostarczenie |
| Cel pierwszego eksperymentu | Do ustalenia |
| Humanoid / pochodzenie modelu / licencja | Do ustalenia |
| Symulator / wersja / oficjalna instrukcja | Do ustalenia |
| Host, GPU, sterownik i dostęp graficzny | Do inwentaryzacji |
| Wymagania Python / middleware / kontener | Zależne od planu |
| Minimalny zasób CPU/RAM/VRAM/dysk | Zależny od symulatora |
| Instalacja / uruchomienie / logi / usunięcie | Do opracowania po analizie |
| Budżet czasu i kosztu | Nieoszacowany; poza budżetem Roblox i CNC |

## 4. Przewidywane bramki realizacji

- **H0 — analiza:** wymagania i zgodność potwierdzone dokumentacją, lista braków oraz decyzja o środowisku.
- **H1 — instalacja:** wersjonowany manifest zależności i powtarzalna instrukcja; instalacja nie narusza działających projektów.
- **H2 — smoke test:** start symulatora, załadowanie wskazanego modelu, krótka symulacja i zapis logów.
- **H3 — scenariusz kontrolny:** zdefiniowany stan początkowy, czas kroku, jednostki, seed tam, gdzie obsługiwany, oraz mierzalne oczekiwanie. Szczegóły zależą od dostarczonego planu.
- **H4 — odtworzenie:** druga sesja odtworzona według instrukcji; raport wersji, ograniczeń i pomiar czasu uruchomienia.

Osobno raportować działanie GUI, trybu bez GUI i akceleracji GPU, jeśli będą wymagane. Sam import biblioteki nie potwierdza działania symulacji. Po H0 ustalić, które bramki mają zastosowanie; trening i sterowanie rzeczywistym sprzętem wymagają osobnego zakresu.

## 5. Miejsce w ścieżce nauki

Przed dostarczeniem planu: brak obowiązkowych godzin. Po analizie: osobny blok pracy z jawnym wpływem na harmonogram CNC/Roblox. Można wykorzystać doświadczenie C++/Python i symulatorów BTS oraz ćwiczenia Linux, kontenerów, profilowania i odtwarzalnych eksperymentów. Nie zakładać, że kursy Roblox zastąpią naukę kinematyki, dynamiki lub sterowania.
