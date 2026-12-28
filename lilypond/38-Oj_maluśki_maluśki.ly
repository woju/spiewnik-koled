\version "2.26"
\include "settings.ily"

\layout {
    \context {
        \Staff
        \remove "Time_signature_engraver"
    }
}

\new Staff {
    \clef treble
    \key e \major

    h cis''
}
