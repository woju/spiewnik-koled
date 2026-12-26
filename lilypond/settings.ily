\version "2.26.0"
\language "deutsch"

% most of this is stolen from https://wiki.contextgarden.net/LilyPond

#(ly:set-option (quote no-point-and-click))

#(set-global-staff-size 14)

#(define default-toplevel-book-handler
    print-book-with-defaults-as-systems)

#(define toplevel-book-handler
    (lambda ( . rest)
        (set! output-empty-score-list #f)
        (apply print-book-with-defaults rest)))

#(define toplevel-music-handler
    (lambda ( . rest)
        (apply collect-music-for-book rest)))

#(define toplevel-score-handler
    (lambda ( . rest)
        (apply collect-scores-for-book rest)))

#(define toplevel-text-handler
    (lambda ( . rest)
        (apply collect-scores-for-book rest)))

#(set! output-empty-score-list #t)

\paper {
    #(define dump-extents #t)
    indent = 0\mm
    ragged-bottom = ##t
    ragged-last-bottom = ##t
    print-page-number = ##f
    line-width = 110\mm
    oddFooterMarkup  = ##f
    oddHeaderMarkup  = ##f
    bookTitleMarkup  = ##f
    scoreTitleMarkup = ##f

    property-defaults.fonts.serif = "Linux Libertine"
    property-defaults.fonts.sans = "Linux Biolinum"
}

\layout {
    #(layout-set-staff-size 14)

    \override Staff.NoteHead.style = #'altdefault
    \override Score.RehearsalMark.self-alignment-X = #LEFT
    \set Staff.autoBeaming = ##f

    \context {
        \Score
        \remove "Bar_number_engraver"
        \override PaperColumn.keep-inside-line = ##t
        \ambitusAfter time-signature
    }

    \context {
        \Staff
        \remove "Bar_engraver"
    }

    \context {
        \Voice
        \consists "Ambitus_engraver"
        \omit NoteHead
        \omit Stem
        \omit Accidental
    }
}

% vim: tw=80 ts=4 sts=4 sw=4 et
