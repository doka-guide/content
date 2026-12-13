---
title: "Собственный конвертер шрифтов"
description: "Начните следующий проект с подготовки набора шрифтов."
authors:
  - igsekor
contributors:
  - solarrust
tags:
  - article
---

## Задача

Подготовка шрифтов — рутинная задача. Нужно учесть дизайн, скорость загрузки и поддержку нескольких языков. Делают это редко, поэтому каждый раз вспоминаешь, как работают инструменты, и что-то обязательно идёт не так.

Я предлагаю тратить время на разработку, а не на однообразные действия. Если что-то можно автоматизировать, я удержаться не могу.

## Готовое решение

Вам понадобится:

1. Терминал с оболочкой Bash: терминал на macOS или Linux, WSL (подсистема Linux для Windows).
1. Node.js — среда выполнения для языка JavaScript, о которой подробнее написано в статье «[Что такое Node.js](/tools/nodejs/)». Glyphhanger 7 работает на Node.js 22 начиная с 22.22.2, на 24 начиная с 24.15 и на Node.js 26 и новее.
1. [Glyphhanger](https://www.npmjs.com/package/glyphhanger/) — популярный инструмент для работы со шрифтами, который можно установить командой `npm install -g glyphhanger`. Вместе с ним установится Puppeteer — библиотека для управления браузером — и скачает Chrome. Через него Glyphhanger читает символы со страниц сайта.

Я использую заранее заготовленный скрипт для проектов. Например, если в проекте нужно использовать несколько вариаций шрифтов _Fira_ с поддержкой латиницы, кириллицы, кода и математических выражений, я использую вот такой скрипт _font.sh_:

```bash
#!/usr/bin/env bash

# Основной скрипт для генерации файлов шрифтов
GENERATE_FONT() {
  mkdir -p "$OUTPUTPATH"
  for i in "${!SUBSETNAMES[@]}"; do
    for j in "${!FORMATS[@]}"; do
      for k in "${!FILENAMES[@]}"; do
        NAME="${FILENAMES[k]}"
        FORMAT="${FORMATS[j]}"
        INPUT="$INPUTPATH/$NAME-subset.$FORMAT"
        OUTPUT="$OUTPUTPATH/$NAME-${SUBSETNAMES[i]}.$FORMAT"
        printf -- "%s -> %s\n" "$INPUT" "$OUTPUT"
        glyphhanger --allowlist="${SUBSETCODES[i]}" \
          --formats="$FORMAT" \
          --subset="$INPUTPATH/$NAME.$EXTENSION"
        mv "$INPUT" "$OUTPUT"
      done
    done
  done
}

# Глобальные переменные
# Названия наборов символов
SUBSETNAMES=(
  "Latin" "LatinSupplement" "LatinExtendedA" "LatinExtendedB"
  "GreekCoptic" "Cyrillic" "CyrillicSupplement"
  "GeneralPunctuation"
)

# Диапазоны кодов символов для каждого набора
SUBSETCODES=(
  "U+0000-007F" "U+0080-00FF" "U+0100-017F" "U+0180-024F"
  "U+0370-03FF" "U+0400-04FF" "U+0500-052F"
  "U+2000-206F"
)

# Форматы файлов. Для совсем старых браузеров добавьте "woff"
FORMATS=("woff2")

# Набор значений переменных для шрифта FiraSans
FILENAMES=(
  "FiraSans-Thin" "FiraSans-ThinItalic"
  "FiraSans-ExtraLight" "FiraSans-ExtraLightItalic"
  "FiraSans-Light" "FiraSans-LightItalic"
  "FiraSans-Regular" "FiraSans-Italic"
  "FiraSans-Medium" "FiraSans-MediumItalic"
  "FiraSans-SemiBold" "FiraSans-SemiBoldItalic"
  "FiraSans-Bold" "FiraSans-BoldItalic"
  "FiraSans-ExtraBold" "FiraSans-ExtraBoldItalic"
  "FiraSans-Black" "FiraSans-BlackItalic"
)
EXTENSION="ttf"
INPUTPATH="./service/fonts/Fira-Sans"
OUTPUTPATH="./src/fonts/Fira-Sans"
GENERATE_FONT

# Набор значений переменных для шрифта FiraCode
FILENAMES=(
  "FiraCode-Light" "FiraCode-Regular" "FiraCode-Medium"
  "FiraCode-SemiBold" "FiraCode-Bold"
)
EXTENSION="ttf"
INPUTPATH="./service/fonts/Fira-Code"
OUTPUTPATH="./src/fonts/Fira-Code"
GENERATE_FONT

# Набор значений переменных для шрифта FiraMath
FILENAMES=("FiraMath-Regular")
EXTENSION="otf"
INPUTPATH="./service/fonts/Fira-Math"
OUTPUTPATH="./src/fonts/Fira-Math"
GENERATE_FONT
```

Такой скрипт позволяет любому участнику проекта быстро сгенерировать или обновить набор шрифтов проекта. Исходники лежат в _./service/fonts/\<Название-Шрифта\>_, скрипт создаст нужные шрифты и положит в папку _./src/fonts/\<Название-Шрифта\>_.

Установите права на исполнение:

```bash
chmod 755 font.sh
```

Запустить скрипт можно так:

```bash
./font.sh
```

Скрипт использует массивы Bash, поэтому запускайте его через `./font.sh` или `bash font.sh`. В Linux команда `sh` часто запускает другую оболочку, например Dash, и скрипт там не сработает.

Скрипт собирает только WOFF2. Этот формат поддерживают все современные браузеры: Chrome с 36-й версии, Firefox с 39-й, Safari с 12-й, Edge с 14-й. Glyphhanger с шестой версии тоже по умолчанию создаёт только WOFF2.

Скрипт готовит только файлы шрифтов. Правила [`@font-face`](/css/font-face/) с `unicode-range` для каждого набора символов напишите в CSS сами: диапазоны те же, что в `SUBSETCODES`.

## Разбор решения

Обычно набор шрифтов собирают так:

1. проанализировать контент сайта, чтобы выбрать наборы символов и ускорить загрузку страницы;
1. выбрать шрифты по макету сайта;
1. придумать имена файлов;
1. скачать исходные файлы шрифтов с максимальным набором символов;
1. сгенерировать из них готовые файлы шрифтов.

Набор символов зависит от контента. Страница должна загружать только те символы и шрифты, которые на ней есть. Набор символов покажет тот же Glyphhanger:

```bash
glyphhanger https://doka.guide/
```

Команда выведет все символы с главной страницы Доки. Локальные файлы тоже можно посмотреть:

```bash
glyphhanger ./test.html
```

Символы в файлах шрифтов описывают по стандарту [Юникод](https://ru.wikipedia.org/wiki/Юникод). У каждого символа есть код — шестнадцатеричное число с префиксом `U+`. Например, `U+0410` — это буква «А». Диапазон записывают через дефис: `U+0400-04FF`. Не забывайте префикс `U+`: без него Glyphhanger прочитает `0400-04FF` как набор отдельных символов «0», «4», «-» и «F».

Все коды Юникод делит на блоки — непрерывные диапазоны с названиями, например «Кириллица» или «Латиница-1». Название подсказывает, для каких текстов блок нужен. В скрипте я беру диапазоны этих блоков, а их названия использую только как суффикс в имени файла. Блоки и их символы удобно смотреть в [справочнике символов](https://symbl.cc/ru/).

Проверьте, хватит ли вашему тексту блоков из `SUBSETCODES`:

- «Основная пунктуация» `U+2000-206F` нужна русскому тексту: там лежат тире, многоточие и кавычки-«лапки»;
- знаки «№» и «₽» лежат в других блоках, их диапазоны добавьте сами;
- для FiraMath добавьте блоки математических символов, например `U+2200-22FF`, иначе скрипт вырежет из шрифта математические знаки.

### Основа скрипта

В основе лежит функция, которая генерирует набор файлов с помощью Glyphhanger:

```bash
# Функция для генерации шрифтов
GENERATE_FONT() {

  # Создание папки для готовых шрифтов, если её ещё нет
  mkdir -p "$OUTPUTPATH"

  # Цикл для прохода по всем наборам символов
  for i in "${!SUBSETNAMES[@]}"; do

    # Цикл для прохода по всем форматам
    for j in "${!FORMATS[@]}"; do

      # Цикл для прохода по всем именам файлов шрифтов
      for k in "${!FILENAMES[@]}"; do

        # Короткие имена для текущего шрифта и формата
        NAME="${FILENAMES[k]}"
        FORMAT="${FORMATS[j]}"

        # Формирование имени файла на входе
        INPUT="$INPUTPATH/$NAME-subset.$FORMAT"

        # Формирование имени файла на выходе
        OUTPUT="$OUTPUTPATH/$NAME-${SUBSETNAMES[i]}.$FORMAT"

        # Вывод в терминал информации о сформированных файлах
        printf -- "%s -> %s\n" "$INPUT" "$OUTPUT"

        # Генерация шрифта с помощью glyphhanger
        glyphhanger --allowlist="${SUBSETCODES[i]}" \
          --formats="$FORMAT" \
          --subset="$INPUTPATH/$NAME.$EXTENSION"

        # Перемещение сформированного файла в новое место
        mv "$INPUT" "$OUTPUT"
      done
    done
  done
}
```

Шрифты Glyphhanger режет сам, через встроенную библиотеку HarfBuzz. Если в системе установлен [fontTools](https://github.com/fonttools/fonttools), Glyphhanger возьмёт его утилиту `pyftsubset`. Выбрать один из двух вариантов можно ключом `--engine=harfbuzz` или `--engine=pyftsubset`.

Вместо Glyphhanger в функцию можно подставить другой инструмент. Например, [sharp-cli](https://www.npmjs.com/package/sharp-cli/) сжимает картинки и готовит их в разных форматах и размерах. Для sharp-cli 6 нужен Node.js 20.10 или новее:

```bash
npx sharp-cli -i "./images/*.jpg" -o "./dist/{name}.webp" \
  resize 800 --withoutEnlargement
```

Команда уменьшит все JPEG-картинки из папки _images_ до 800 пикселей в ширину и сохранит их в WebP в папку _dist_. Ключ `--withoutEnlargement` не даёт растягивать картинки, которые и так меньше 800 пикселей в ширину.

### Подходы к реализации

Такую функцию можно использовать в скриптах, которые принимают аргументы командной строки. Достаточно считать аргументы, в которых передаются значения, например, имена папок для исходных и конечных файлов. Обработать аргументы можно так:

```bash
# Формирует пустой массив для аргументов
POSITIONAL_ARGS=()

# Запускает цикл прохода по всем аргументам
while [[ $# -gt 0 ]]; do
  case $1 in

    # Первый аргумент: ключ -i или --input-path
    -i|--input-path)
      INPUT_PATH="$2"
      shift # Сдвигает аргументы, отбрасывая ключ
      shift # Сдвигает аргументы, отбрасывая значение
      ;;

    # Второй аргумент: ключ -o или --output-path
    -o|--output-path)
      OUTPUT_PATH="$2"
      shift # Сдвигает аргументы, отбрасывая ключ
      shift # Сдвигает аргументы, отбрасывая значение
      ;;

    # Обработка ситуации, когда ключ неизвестен
    -*|--*)
      echo "Неизвестный ключ $1"
      exit 1
      ;;
    *)

      # Сохранение значений
      POSITIONAL_ARGS+=("$1") # Сохраняет значение аргумента
      shift # Сдвигает аргументы, отбрасывая сохранённый
      ;;
  esac
done

# Восстановление позиции аргументов
set -- "${POSITIONAL_ARGS[@]}"

# Для примера просто выведем аргументы на экран
echo "INPUT_PATH = ${INPUT_PATH}"
echo "OUTPUT_PATH = ${OUTPUT_PATH}"

# Если аргумент неизвестен, то надо об этом рассказать
if [[ -n $1 ]]; then
  echo "Аргумент неизвестен: $1"
fi
```

Теперь можно запустить командой:

```bash
bash script.sh -i digits -o alphabet
```

Автоматизируйте рутину сразу — в будущем это сэкономит много времени.
