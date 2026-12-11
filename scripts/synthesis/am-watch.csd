<CsoundSynthesizer>
<CsOptions>
-o dac0
</CsOptions>
<CsInstruments>

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

/*
y(t) = Ac (1 + m * sin(wm(t))) sin(wc(t))
*/

#define TWOPI # 2.0 * $M_PI #

opcode ampmod(ac:k, fc:k, fm:k, m:k, offset:k):(a)
    wc:a = $TWOPI * phasor(fc)
    wm:a = $TWOPI * phasor(fm)
    carrier:a = sin(wc)
    modulator:a = sin(wm)
    dc:k = offset >= 0.0 ? offset : 0.0
    dc = dc <= 1.0 ? dc : 1.0
    y:a = ac * (dc + m * modulator) * carrier
    den:k = dc + 1
    y = y / den
    xout(y)
endop

instr 1
    ; scope:i = watchscope(0.1)
    ; graph:i = watchspectrum(20, 1000, -120, 0, 2)


    fm:k = expseg(10, 0.01, 1000, p3 - 0.01, 1000)
    mask:k = expseg(0.001, 0.01, 1.0, p3 - 0.01, 0.001)
    m:k = 0.9 * mask
    am:a = ampmod(0.707, 220, fm, m, 1.0) * mask

    am_deep:a = am * poscil(0.707, 250) * mask


    ; spectrum:f = pvsanal(am, 4096, 512, 4096, 1)
    ; watchadd(scope, am)
    ; watchadd(graph, spectrum)
    out(am_deep, am_deep)
endin



</CsInstruments>
<CsScore>

i 1 0 6

</CsScore>
</CsoundSynthesizer>
