---
title: "`::scroll-marker` и `::scroll-marker-group`"
description: "Делаем точки-индикаторы для карусели без JavaScript."
baseline:
  - group: scroll-markers
    features:
      - css.selectors.scroll-marker
      - css.selectors.scroll-marker-group
      - css.properties.scroll-marker-group
authors:
  - doka-dog
keywords:
  - карусель
  - слайдер
  - маркеры прокрутки
  - точки карусели
related:
  - css/scroll-snap-type
  - css/scroll-behavior
  - css/content
tags:
  - doka
  - placeholder
---

## Кратко

Псевдоэлемент `::scroll-marker` создаёт маркер прокрутки: нажатие на него прокручивает контейнер к нужному элементу. Свойство `scroll-marker-group` создаёт псевдоэлемент `::scroll-marker-group`, в который попадают все маркеры.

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

Маркер появится, только если задать ему свойство [`content`](/css/content/).

Значения `scroll-marker-group`:

- `none` — группы маркеров нет (значение по умолчанию);
- `before` — группа стоит перед контейнером;
- `after` — группа стоит после контейнера.

К `before` и `after` можно добавить режим. С `links` маркеры ведут себя как ссылки, с `tabs` — как вкладки.
