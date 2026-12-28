settings_ily = files('settings.ily')

#lily_scores = {}
lily_scores = []
foreach input : [
    # :r !ls *.ly|sed -e "s/^/    '/" -e "s/$/',/"
    '01-Ach_ubogi_żłobie.ly',
    '02-Anioł_pasterzom_mówił.ly',
    '03-A_cóż_z_tą_Dzieciną.ly',
    '04-A_wczora_z_wieczora.ly',
    '05-Bóg_się_rodzi.ly',
    '06-Bracia_patrzcie_jeno.ly',
    '07-Cicha_noc.ly',
    '08-Dlaczego_dzisiaj_wśród_nocy_dnieje.ly',
    '09-Do_szopy_hej_pasterze.ly',
    '10-Dzisiaj_w_Betlejem.ly',
    '11-Gdy_się_Chrystus_rodzi.ly',
    '12-Gdy_śliczna_Panna.ly',
    '13-Gore_gwiazda_Jezusowi.ly',
    '14-Gwiazdka_na_wschodzie.ly',
    '15-Hej_w_dzień_Narodzenia.ly',
    '16-Jezusa_narodzonego.ly',
    '17-Jezus_malusieńki.ly',
    '18-Lulajże_Jezuniu.ly',
    '19-Mędrcy_świata.ly',
    '20-Mizerna_cicha.ly',
    '21-Nowy_Rok_bieży.ly',
    '22-O_gwiazdo_betlejemska.ly',
    '23-Pasterze_mili_coście_widzieli.ly',
    '24-Pójdźmy_wszyscy_do_stajenki.ly',
    '25-Przybieżeli_do_Betlejem.ly',
    '26-Triumfy_Króla_niebieskiego.ly',
    '27-W_dzień_Bożego_Narodzenia.ly',
    '28-Wesołą_nowinę.ly',
    '29-Wśród_nocnej_ciszy.ly',
    '30-W_żłobie_leży.ly',
    '31-Z_narodzenia_Pana.ly',
    '32-A_czemuż_mój_Jezus.ly',
    '33-Ach_witajże_pożądana.ly',
    '34-Dnia_jednego_o_północy.ly',
    '35-Jezu_śliczny_kwiecie.ly',
    '36-Nad_Betlejem_w_ciemną_noc.ly',
    '37-Nie_było_miejsca_dla_Ciebie.ly',
    '38-Oj_maluśki_maluśki.ly',
    '39-Pastorałka_od_serca_do_ucha.ly',
    '40-Północ_już_była.ly',
    '41-Przystąpmy_do_szopy.ly',
    '42-Szczęśliwa_kolebko.ly',
    '43-Świeć_gwiazdeczko.ly',
    '44-Święta_Panienka_Syna_usypiała.ly',
    '45-Zaśnij_Dziecino.ly',
]
    basename = input.split('.')[0]
    output = '@0@.pdf'.format(basename)
    t = custom_target(output,
        input: input,
        output: output,
        depend_files: settings_ily,
        command: [
            lilypond_prog,
            '-dbackend=cairo',
            '-dwarning-as-error',
            '-dtall-page-formats=pdf',
            '-dseparate-page-formats=pdf',
            '-daux-files',
            '-ddelete-intermediate-files',
            '-I', '@CURRENT_SOURCE_DIR@',
            '--output', meson.current_build_dir(),
            '@INPUT@'
        ],
    )
#   lily_scores += {basename: t}
    lily_scores += [t]
endforeach
