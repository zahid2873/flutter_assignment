# flutter_assignment

## setup

```
flutter pub get
flutter run
```

login with mock api, added another option to skip beacuse somtimes request became failed 

---

## how swipe works

used `GestureDetector(onHorizontalDragEnd)` instead of PageView.
PageView has its own horizontal drag recognizer which fights with
the vertical scroll — tried it first and got the jitter everyone
warns about. onHorizontalDragEnd only fires after the gesture
direction is already decided so there's no conflict.

velocity threshold is 200 to avoid switching tabs by accident
when the user is just scrolling vertically with a slight tilt.

---

## who owns the scroll

one `CustomScrollView`, one `ScrollController`, that's it.
everything lives inside it as slivers:

- SliverAppBar → the banner/search
- SliverPersistentHeader (pinned) → tab bar
- SliverToBoxAdapter → product grid

the product grid is a Column of Rows not a GridView because
GridView is itself a scrollable and nesting two scrollables
causes the same gesture problem as PageView.

NestedScrollView was the first thing I tried but it creates
two separate scroll positions internally and RefreshIndicator
can't reach the inner one properly.

scroll position isn't reset on tab switch because the same
ScrollController is reused — never touched when switching tabs.

---

## trade-offs

- all tabs share the same scroll offset (no per-tab memory).
  the spec said no jumping so this is intentional.

- Column renders everything at once, no virtualization.

- no slide animation between tabs since there's no PageView.
  clean scroll behavior > visual flourish felt like the right call here.
- uses dummy data for products.