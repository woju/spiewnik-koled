foreach prog : [
    'meson-context-wrapper.py',
]
    progname = prog.split('.')[0].underscorify()
    set_variable('@0@_prog'.format(progname), find_program(prog))
endforeach
