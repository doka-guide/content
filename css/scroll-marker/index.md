---
title: "`::scroll-marker`"
description: "Делаем точки-индикаторы для карусели без JavaScript."
baseline:
  - group: scroll-markers
    features:
      - css.selectors.scroll-marker
authors:
  - doka-dog
keywords:
  - карусель
  - слайдер
  - маркеры прокрутки
  - точки карусели
related:
  - css/scroll-marker-group
  - css/scroll-snap-type
  - css/content
tags:
  - doka
  - placeholder
---

## Кратко

Псевдоэлемент `::scroll-marker` создаёт маркер прокрутки: нажатие на него прокручивает контейнер к нужному элементу. Все маркеры попадают в группу [`::scroll-marker-group`](/css/scroll-marker-group/).

```css
.carousel {
  display: flex;
  overflow-x: auto;
  scroll-marker-group: after;
}

.slide {
  flex: 0 0 100%;
}

.carousel::scroll-marker-group {
  display: flex;
  gap: 8px;
  height: 16px;
}

.slide::scroll-marker {
  content: attr(data-name);
  width: 12px;
  height: 12px;
  border: 2px solid currentColor;
  border-radius: 50%;
  overflow: hidden;
  text-indent: 16px;
}

.slide::scroll-marker:target-current {
  background-color: currentColor;
}
```

Текст из атрибута `data-name` на экране не виден, но его прочитает скринридер. Псевдокласс `:target-current` выбирает маркер текущего слайда.

## Как пишется

После селектора поставьте два двоеточия и ключевое слово `scroll-marker`. Маркер появится, если выполнены оба условия:

- у маркера задано свойство [`content`](/css/content/);
- у контейнера с прокруткой свойство `scroll-marker-group` не равно `none`.
