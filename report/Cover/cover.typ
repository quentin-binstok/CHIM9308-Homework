// HOW TO USE
// 1. Change the variables just below (Class, Title1, Title2, Date)
// 2. Change the name and surname of the professor on line 6à
// 3. Do the same with the TAs, and the students


#let Class = [CHIM9308 - Physical chemistry]
#let Semester = [Fall 2025]
#let Prof_name = [Leyh]
#let Prof_surname = [Bernard]

#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 2.5cm),
  numbering: none, // Suppress page numbering on title page
)

#set text(size: 11pt)

#set align(center)

// Title page content
#v(1fr)

// Main university heading
#text(size: 18pt, weight: "bold", smallcaps[University of Liège])
#v(1.5cm)

// Faculty heading  
#text(size: 16pt, weight: "bold", smallcaps[Faculty of Applied Sciences])
#v(0.5cm)

// Course heading
#text(size: 14pt, smallcaps[#Class])
#v(0.5cm)

// Horizontal rule
#line(length: 100%, stroke: 0.5mm + black)
#v(0.2cm)

// Main title
#text(size: 20pt, weight: "bold")[Homework]
// #v(0.05cm)
// #text(size: 18pt, weight: "bold")[Question 5]
#v(0.2cm)

// Horizontal rule
#line(length: 100%, stroke: 0.5mm + black)
#v(1.5cm)

// Author information in two columns
#grid(
  columns: (1fr, 1fr),
  gutter: 2cm,
  align: (left, right),
  [
    #text(size: 14pt, style: "italic")[Professor]
    #linebreak()
    #text(size: 14pt, smallcaps[#Prof_name] + [ #Prof_surname])
  ],
  [
    #text(size: 14pt, style: "italic")[Student]
    #linebreak()
    #text(size: 14pt, smallcaps[Binstok] + [ Quentin])
  ]
)

#v(3fr)

// University logo
// Note: Update this path to your actual logo file
#image("uLIEGE_Faculte_SciencesAppliquees_Logo.png", width: 70%)
#v(1cm)

#v(1fr)

// Date
#text(size: 14pt)[#Semester]

#v(1fr)
