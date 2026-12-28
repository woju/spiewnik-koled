project('spiewnik-koled',
    version: '2027-01~1')
version = meson.project_version().replace('.', '-')

context_prog = find_program('context')
lilypond_prog = find_program('lilypond')

subdir('bin')

context_cmd = [
    meson_context_wrapper_prog,
    '--context-prog', context_prog,
    '--path', '@CURRENT_SOURCE_DIR@',
    '--path', meson.project_build_root(),
    '--path', meson.project_source_root(),
    '--path', meson.project_source_root() / 'lib',
    '--private-dir', '@PRIVATE_DIR@',
    '--input', '@INPUT@',
    '--output', '@OUTPUT@',
]
if not get_option('debug')
    context_cmd += ['--mode', 'ndraft']
endif


conf = configuration_data()
conf.set('MESON_SOURCE_ROOT', meson.project_source_root())
conf.set('MESON_BUILD_ROOT', meson.project_build_root())
conf.set('MESON_PROJECT_VERSION', meson.project_version())
config_tex = configure_file(
    input: 'config.tex.in',
    output: 'config.tex',
    configuration: conf,
)
t_meson = files(
    't-meson.tex',
) + [
    config_tex
]

subdir('lilypond')

foreach suffix, params : {
    '': ['--mode=preprint', '--mode=interactive'],
    '-imp': [],
    '-preprint': ['--mode=preprint'],
}
    output = 'Śpiewnik_Kolęd@0@.pdf'.format(suffix)
    custom_target(output,
        input: 'Śpiewnik_Kolęd.tex',
        output: output,
        depends: [
            lily_scores,
        ],
        depend_files: [
            t_meson,
            files(
                'images/rysunki/bombka.pdf',
                'images/rysunki/choinka.pdf',
                'images/rysunki/świeczka.pdf',
                'images/rysunki/gwiazdka.pdf',
                'images/rysunki/dzwonek.pdf',
                'images/qr-spiewnik-koled.svg',
                'images/POL_COA_Lubomirski-bw.svg',
                'images/śnieg/Ice_cristal_-_heraldic_figure.svg',
                'images/narodzenie/166 - The Nativity of Our Lord.png',
            ),
        ],
        command: [
            context_cmd,
            '--mode=ndraft',
            params,
        ],
        build_by_default: true,
    )
endforeach

custom_target('okładka-imp.pdf',
    input: 'okładka.tex',
    output: 'okładka-imp.pdf',
    depend_files: [
        t_meson,
        'images/narodzenie/166 - The Nativity of Our Lord.png',
    ],
    command: context_cmd,
    build_by_default: true,
)

# vim: ts=4 sts=4 sw=4 et
