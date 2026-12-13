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
