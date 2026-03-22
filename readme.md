Poland Unemployment Analysis / Analiza trendów bezrobocia w Polsce PL version below / Polska wersja poniżej

English Version Business Objective The main goal of this project was a comprehensive analysis of the unemployment rate in Poland over recent years and the construction of a fully automated data model. The project involved transforming raw reports from Statistics Poland into an interactive analytical dashboard supporting data-driven decisions.

Architecture and Tech Stack SQL Server T-SQL Power BI DAX

The entire data transformation process was designed following the Shift Left principle. Core data cleaning operations and business logic mapping were pushed upstream to the database engine layer, significantly reducing the load on the visualization tool.

Data Engineering and Solved Problems Raw statistical files required extensive preparation before being loaded into the model. Key technical challenges and solutions implemented include:

Chronological axis sorting: Power BI defaulted to alphabetical sorting for Polish month names. This was fixed natively in SQL by creating a continuous time axis using a CASE statement and safe string concatenation, successfully bypassing INT and VARCHAR data type precedence errors.

Utilizing CTEs to isolate specific metrics from a single raw dataset.

Visual Layer and Modeling The data model connects directly to optimized SQL views. Automatic aggregations were replaced with explicit DAX measures, ensuring full control over blank value handling and accurate average trend calculations over time.

Key Analytical Insights Based on the created model, the following business conclusions were drawn:

Over the analyzed years, Poland has maintained an unemployment rate close to the EU average of around 6 percent.

Historically, the highest unemployment persists in less urbanized regions with smaller city centers, such as podkarpackie, świętokrzyskie, lubelskie, warmińsko-mazurskie, kujawsko-pomorskie, podlaskie, and zachodniopomorskie.

Regions with large urban centers perform significantly better. A standout example is the wielkopolskie region with an unprecedented average of 3.17 percent. Other strong performers include śląskie, małopolskie, mazowieckie, and dolnośląskie. A clear historical division into Poland A and B is visible here.

Voivodeships located along the western border perform noticeably better than their eastern counterparts.

The opolskie region serves as a perfect macroeconomic barometer. Changes in this region accurately reflect the average trend for the entire country.

Polska Wersja Cel biznesowy projektu Głównym celem tego projektu była kompleksowa analiza stopy bezrobocia w Polsce na przestrzeni ostatnich lat oraz budowa w pełni zautomatyzowanego modelu danych. Projekt polegał na przekształceniu surowych raportów z Głównego Urzędu Statystycznego w interaktywny dashboard analityczny wspierający podejmowanie decyzji.

Architektura i wykorzystane technologie SQL Server T-SQL Power BI Język DAX

Cały proces transformacji danych został zaprojektowany zgodnie z zasadą Shift Left. Główne operacje czyszczenia i mapowania logiki biznesowej zostały przeniesione na poziom silnika bazy danych, co znacząco odciążyło warstwę wizualizacyjną.

Proces inżynierii danych i rozwiązane problemy Surowe pliki statystyczne wymagały odpowiedniego przygotowania przed załadowaniem do modelu. Główne wyzwania techniczne i wdrożone rozwiązania obejmowały:

Sortowanie osi czasu: Narzędzie domyślnie sortowało polskie nazwy miesięcy alfabetycznie. Zjawisko to naprawiono bezpośrednio w SQL, tworząc ciągłą oś czasu za pomocą instrukcji CASE, co pozwoliło ominąć błędy priorytetu typów danych między wartościami liczbowymi i tekstowymi.

Wykorzystanie wyrażeń CTE do separacji konkretnych wskaźników z jednego surowego zbioru danych.

Warstwa wizualna i modelowanie Zbudowany model danych opiera się na bezpośrednim połączeniu z widokami zoptymalizowanymi na serwerze. Automatyczne mechanizmy agregacji zostały zastąpione jawnymi miarami w DAX, co zagwarantowało kontrolę nad obsługą wartości pustych i poprawne wyliczanie średnich trendów.

Kluczowe wnioski analityczne Na podstawie zbudowanego modelu wyciągnięto następujące wnioski biznesowe:

Polska na przestrzeni badanych lat utrzymuje stopę bezrobocia w okolicach średniej unijnej wynoszącej około 6 procent.

Historycznie najwyższe bezrobocie utrzymuje się w województwach mniej zurbanizowanych z niewielkimi ośrodkami miejskimi, takimi jak podkarpackie, świętokrzyskie, lubelskie, warmińsko-mazurskie, kujawsko-pomorskie, podlaskie oraz zachodniopomorskie.

Najlepsze wyniki notują województwa z dużymi ośrodkami miejskimi. Wyjątkowym przypadkiem jest województwo wielkopolskie z bezprecedensową średnią na poziomie 3,17 procent. Dobrze radzą sobie również regiony śląskie, małopolskie, mazowieckie i dolnośląskie. Widać tu wyraźny historyczny podział na Polskę A i B.

Województwa położone przy zachodniej granicy radzą sobie zauważalnie lepiej niż ich wschodnie odpowiedniki.

Województwo opolskie stanowi doskonały barometr makroekonomiczny. Zmiany w tym regionie idealnie odzwierciedlają średni trend dla całego kraju.

