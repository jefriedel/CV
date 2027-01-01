// LOCAL EDIT: font-header, color-accent, color-link and color-text fall back to _brand.yml
// (typography.headings, color.primary, color.link, color.foreground). typst-template.typ also
// has local edits marked "LOCAL EDIT" (state-color-text). Redo both after updating the extension.
#show: resume.with(
$if(title)$
  title: [$title$],
  title-meta: "$title-meta$$if(title-meta)$$else$$title$$endif$",
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(author)$
  author: (
    firstname: unescape_text("$author.firstname$"),
    lastname: unescape_text("$author.lastname$"),
    address: unescape_text("$author.address$"),
    position: unescape_text("$author.position$"),
    contacts: ($for(author.contacts)$(
      text: unescape_text("$it.text$"),
      url: unescape_text("$it.url$"),
      icon: unescape_text("$it.icon$"),
    )$sep$, $endfor$),
  ),
  author-meta: "$author.firstname$" + " " + "$author.lastname$",
$endif$
$if(profile-photo)$
  profile-photo: unescape_text("$profile-photo$"),
$endif$
$if(style.font-header)$
  font-header: ("$style.font-header$",),
$elseif(brand.typography.headings.family)$
  font-header: $brand.typography.headings.family$,
$endif$
$if(style.font-text)$
  font-text: ("$style.font-text$",),
$elseif(brand.typography.base.family)$
  font-text: $brand.typography.base.family$,
$endif$
$if(style.color-accent)$
  color-accent: rgb("$style.color-accent$"),
$else$
  color-accent: brand-color.primary,
$endif$
$if(style.color-link)$
  color-link: rgb("$style.color-link$"),
$else$
  color-link: brand-color.link,
$endif$
$if(style.color-text)$
  color-text: rgb("$style.color-text$"),
$else$
  color-text: brand-color.foreground,
$endif$
$if(keywords)$
  keywords: [$for(keywords)$$keywords$$sep$, $endfor$],
  keywords-meta: ($for(keywords)$"$keywords$"$sep$, $endfor$),
$endif$
)