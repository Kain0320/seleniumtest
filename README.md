# 🤖 Automatizované UI Testy – Robot Framework & Selenium

Tento repozitář obsahuje automatizované UI testy pro starnku Collamium. Projekt slouží k automatickému testování uživatelského rozhraní přímo v prohlížeči a je postaven na nástroji **Robot Framework** s využitím **SeleniumLibrary**.

Aktuálně projekt pokrývá testování těchto modulů:
* **Account Settings** (Nastavení účtu)
* **Affiliate** (Partnerský program)
* atd**

## ✨ Architektura testů

Projekt je navržen tak, aby byl maximálně přehledný a snadno udržovatelný. Využíváme rozdělení do tří vrstev (obdoba Page Object Modelu):

1. **Test Cases (`test_*.robot`)**: Obsahují samotné scénáře (kroky testu) napsané ve srozumitelném jazyce.
2. **Keywords (`*_keywords.robot`)**: Obsahují "překlad" srozumitelných kroků do konkrétních Selenium příkazů (např. kliknutí na tlačítko, vypsání textu).
3. **Locators (`*_locators.robot`)**: Centrální slovníky (proměnné) obsahující XPath nebo CSS selektory. Pokud se na webu změní design, stačí upravit selektor na jednom místě zde.

---

## 🛠️ Co potřebuješ k běhu (Prerekvizity)

Než začneš, ujisti se, že máš na počítači nainstalováno:
* **Python** (verze 3.6 a novější)
* **pip** (správce balíčků pro Python)
* Prohlížeč (Google Chrome, Firefox...) a k němu odpovídající **WebDriver** (např. ChromeDriver) přidaný v systémové proměnné PATH.

---

## 🚀 Instalace

1. Naklonuj si tento repozitář:
   ```bash
   git clone [https://github.com/](https://github.com/)[TvojeJmeno]/[NazevRepozitare].git
   cd [NazevRepozitare]
