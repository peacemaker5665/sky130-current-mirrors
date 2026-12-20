v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -190 80 -90 80 {lab=0}
N -90 -40 -90 -10 {lab=VDD}
N 30 -40 30 -10 {lab=VDD}
N -90 80 30 80 {lab=0}
N 30 20 120 20 {lab=VOUT}
N -130 -10 -130 20 {lab=VG}
N -130 20 -90 20 {lab=VG}
C {sky130_fd_pr/pfet_01v8.sym} -110 -10 0 0 {name=M1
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
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 10 -10 0 0 {name=M2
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
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} -190 50 0 0 {name=VDD value=1.8 savecurrent=false}
C {isource.sym} -90 50 0 0 {name=I0 value=20u}
C {gnd.sym} -90 80 0 0 {name=l1 lab=0}
C {code_shown.sym} -350 140 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
op
dc vout 0 1.8 0.001
let iout=i(vout)

let iout_ua=iout*1e6

plot iout
.endc"}
C {lab_pin.sym} 120 20 2 0 {name=p1 sig_type=std_logic lab=VOUT}
C {lab_pin.sym} -130 -10 0 0 {name=p2 sig_type=std_logic lab=VG}
C {vsource.sym} 30 50 0 0 {name=Vout value=0.9 savecurrent=false}
C {lab_pin.sym} -190 20 1 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -90 -40 1 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 30 -40 1 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -10 -10 3 0 {name=p6 sig_type=std_logic lab=VG}
