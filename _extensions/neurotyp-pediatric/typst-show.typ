#show: report.with(
$if(title)$
  title: "$title$",
$endif$
$if(name)$
  name: [$name$],
$endif$
$if(doe)$
  doe: [$doe$],
$endif$
$if(patient)$
  patient: [$patient$],
$endif$
$if(papersize)$
  paper: "$papersize$",
$endif$
$if(mainfont)$
  font: ("$mainfont$"),
  body-font: ("$mainfont$"),
$endif$
$if(sansfont)$
  heading-family: ("$sansfont$"),
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(letterhead-variant)$
  letterhead-variant: "$letterhead-variant$",
$endif$
$if(letterhead-name)$
  letterhead-name: "$letterhead-name$",
$endif$
$if(letterhead-title)$
  letterhead-title: "$letterhead-title$",
$endif$
$if(section-numbering)$
  sectionnumbering: "$section-numbering$",
$endif$
)
