v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -150 -30 -70 -30 {lab=VBIAS}
N -150 -30 -150 -0 {lab=VBIAS}
N -150 -0 -110 0 {lab=VBIAS}
N -280 30 -70 30 {lab=0}
N -280 -90 -280 -30 {lab=#net1}
N -280 -90 -70 -90 {lab=#net1}
N 60 30 140 30 {lab=0}
N 140 0 140 30 {lab=0}
N 60 0 140 0 {lab=0}
N 140 30 200 30 {lab=0}
N 60 -30 200 -30 {lab=VOUT}
N -70 -0 -70 30 {lab=0}
N -110 -0 -110 50 {lab=VBIAS}
N -110 50 20 50 {lab=VBIAS}
N 20 0 20 50 {lab=VBIAS}
N -70 30 60 30 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -90 0 0 0 {name=M1
W=2
L=0.15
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
C {sky130_fd_pr/nfet_01v8.sym} 40 0 0 0 {name=M2
W=2
L=0.15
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
C {gnd.sym} -70 30 0 0 {name=l1 lab=0}
C {vsource.sym} 200 0 0 0 {name=Vout value=0.77035 savecurrent=false}
C {isource.sym} -70 -60 0 0 {name=I0 value=20u}
C {lab_pin.sym} -150 0 0 0 {name=p1 sig_type=std_logic lab=VBIAS}
C {lab_pin.sym} 60 -30 1 0 {name=p2 sig_type=std_logic lab=VOUT}
C {code_shown.sym} -310 90 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
dc Vout 0 1.8 0.001
let iout = -i(Vout)
let iref = -i(vdd)
let iout_ua = iout*1e6
let iref_ua = iref*1e6
plot iout_ua iref_ua
.endc"}
C {vsource.sym} -280 0 0 0 {name=VDD value=1.8 savecurrent=false}
