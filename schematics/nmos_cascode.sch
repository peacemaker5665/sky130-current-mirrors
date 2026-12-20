v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -130 -50 -90 -50 {lab=VG1}
N -130 -50 -130 -20 {lab=VG1}
N -130 -150 -130 -120 {lab=VG2}
N -130 -150 -90 -150 {lab=VG2}
N -90 10 -0 10 {lab=0}
N -0 10 90 10 {lab=0}
N 90 -20 110 -20 {lab=0}
N 110 -20 110 10 {lab=0}
N 90 10 110 10 {lab=0}
N 90 -90 90 -50 {lab=#net1}
N -90 -20 -70 -20 {lab=0}
N -70 -20 -70 10 {lab=0}
N -90 -90 -90 -50 {lab=VG1}
N 90 -120 110 -120 {lab=0}
N -210 -210 -210 -90 {lab=#net2}
N -210 -210 -90 -210 {lab=#net2}
N -210 -30 -210 10 {lab=0}
N -210 10 -90 10 {lab=0}
N 90 -150 190 -150 {lab=#net3}
N 190 -150 190 -130 {lab=#net3}
N 190 -70 190 10 {lab=0}
N 110 10 190 10 {lab=0}
N 110 -120 110 -20 {lab=0}
N -90 -120 -70 -120 {lab=0}
N -70 -120 -70 -20 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -110 -20 0 0 {name=M1
W=8
L=0.6
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 70 -20 0 0 {name=M2
W=8
L=0.6
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -110 -120 0 0 {name=M3
W=8
L=0.6
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 70 -120 0 0 {name=M4
W=8
L=0.6
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {isource.sym} -90 -180 0 0 {name=I0 value=20u
}
C {vsource.sym} -210 -60 0 0 {name=VDD value=1.8 savecurrent=false}
C {gnd.sym} 0 10 0 0 {name=l1 lab=0}
C {lab_pin.sym} -130 -20 0 0 {name=p1 sig_type=std_logic lab=VG1}
C {lab_pin.sym} 50 -20 0 0 {name=p2 sig_type=std_logic lab=VG1}
C {lab_pin.sym} -130 -120 0 0 {name=p3 sig_type=std_logic lab=VG2}
C {lab_pin.sym} 50 -120 0 0 {name=p4 sig_type=std_logic lab=VG2}
C {vsource.sym} 190 -100 0 0 {name=Vout value=0.9 savecurrent=false}
C {code_shown.sym} -320 60 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
