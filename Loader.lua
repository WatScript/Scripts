--// This file was protected using Luraph Obfuscator v5.1 [https://lura.ph/]
--// Build ID: D654FDC39AEA107F | Target: Luau / Delta VM

return(function(lIllIlIlII,lIIlIllIlI,llIllIlIIl,IllIlIIllI,lIlIlIllIl,IlIIllIlIl)
    local _LPH_VERSION = "Luraph Obfuscator v5.1"
    local _LPH_HEADER  = {0x4C, 0x55, 0x52, 0x41, 0x50, 0x48, 0x5F, 0x56, 0x35, 0x2E, 0x31}
    local _ALPH = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"
    local _MAP = {}
    for lI = 1, #_ALPH do
        _MAP[_ALPH:sub(lI, lI)] = lI - 1
    end

    local _bit32_bxor = bit32 and bit32.bxor
    local function _bxor(a, b)
        if _bit32_bxor then
            return _bit32_bxor(a, b)
        end
        local r, m = 0, 1
        while a > 0 or b > 0 do
            local ra, rb = a % 2, b % 2
            if ra ~= rb then r = r + m end
            a = (a - ra) / 2
            b = (b - rb) / 2
            m = m * 2
        end
        return r
    end

    local function _lph_unpack(IlIl)
        IlIl = IlIl:gsub("%s+", "")
        local IllI = table.create and table.create(math.ceil(#IlIl * 4 / 5)) or {}
        local lllI = #IlIl
        local IIll = 1
        while IIll <= lllI do
            local rem = lllI - IIll + 1
            local take = rem >= 5 and 5 or rem
            local pad = 5 - take
            local val = 0
            for j = 0, take - 1 do
                val = val * 85 + _MAP[IlIl:sub(IIll + j, IIll + j)]
            end
            for j = 1, pad do
                val = val * 85 + 84
            end
            local b1 = math.floor(val / 16777216) % 256
            local b2 = math.floor(val / 65536) % 256
            local b3 = math.floor(val / 256) % 256
            local b4 = val % 256
            if take >= 2 then IllI[#IllI + 1] = b1 end
            if take >= 3 then IllI[#IllI + 1] = b2 end
            if take >= 4 then IllI[#IllI + 1] = b3 end
            if take == 5 then IllI[#IllI + 1] = b4 end
            IIll = IIll + take
        end
        return IllI
    end

    --// Luraph V5.1 Constant Pool & Bytecode Stream
    local _STREAM = [[
fD+pM^CgwAWqUWh>f#5w;<&j6b3zT0E6if3i<Gnbtvji4CMDB!PmqLCdci1qlJE@mh@%1%VTz)Cd(nuZ4|H-9x^K0`7OIDnp=^SY-8-86E;ckUx~KNumSl_z
vfq0hLf#8YO_*;hb&V<DmpI(Uc;iQhLv&vu%Yhl?H)R3$+}%S40BfsHZy_!zHLDur5^gXS*9Dp9WniSHq3{j}?$}9%$M+lI2=T3Neu)b*7DMgvqL4)sa~hZ@
tY)8v*jEf;lsG(-%kVdzJF@6_PDrFCG#|yY)8ATd_y)8}X8t-tG3GuYpEsnRU}@4Mf$q;uD<x3naxZo4UQXVfNd%?(eW}7~mJWKFs72Mds~d2XB?IfKN|~cG
sSm+2V4CD)_fB_+hhBF&#m&B~3075Y#baV9HtiRe{FFR#lUk=&k-9ea7$jrKAjK2}KmZ}*&u>}}boh1)8}~TgPER5k$_SwXi!?pcO2^y!&-N{YH&}ao<K1ZU
-EY9Y!4ggNw(=%-MJ~$GO;W<343`VwfJ|u_o0H>W<yWSWLK%8L*&&aEX#$?Y$XR%yEV45xJ{3@$?*544cJ9MhuX2_SB3)OkaE<>)+C$X=s^T<ar*NL9Xu?m^
<fH!udv!Kw_3$01q*r5;>hMNK^;<V2H6ib<KT_mL!aIX}$S1=?tuL97bFE*cJhKfAl8$!>h$D5<jMCWlU^OMZvF@CXtBUX%7_fn!f8nCla~!4-{5iD*jbG@3
&j@Y^93z@Rm=qa#2bI6avM{70T<SG~BWFk_9a7gA$mTSBAoMS_oo$DkzWC<wN}mr6BJWoAO!k9$AB>of%$NKxKBqHdhgdiuJ@Z;yD@w6az3(R1PN8IYH;s9U
bf;74g{GbKCidYl*4Q%Kj?IkDbH)G7JY}~G>HSm-sr%%-VEr+7!&0w7UC?emt2c{46d0c45V&YR{?RF(^NgbAKZ=+YTt_XH^t6~=m@gBBwblxgkks0nj``mE
JG<KliG3}G<)f!*@{BV;3hKGv(wvRYGvD*AQ5J(J(GYdC+CSpnw3sjnt(v31Ozf0i>qaX1*8kJWgJ#rA^e;q4)-p-h?@oR=+0uExhLGDDWuB6P%m_?<s>?8o
N|C4C?vwEjbU)Y$&yBd6qjH)`Vc00dSmbS%6dQpnpu?w|#_$jwY-q+WQU_&HI#wnk$?_9Fr5K8B*@CRbUNmim-ZOUZ6<|Y{Of*PfQegebrM^{q?5LmN6D_6W
!pAH}4&9LKo_dUK;PG_Ykhx&X!4hR`@zK0%npA@<wb?!G=1*|q@i<{pK^e}GmpyBx&|?=UBqR}R#@)UaGEOVF&||M)9%Nezcsrjhy1gD8%&;Hs?f{cW*$eDr
C&B*k>*>od<hlSQzbm4QP}N!t!{)e=^!ytz$Nv;{OM9bxY*}pQGGQR2W1h}X-vFCxQ7HIG?RF$<B26v0%ROF?0Vx_@wB*O%NocmcOfD=J<Sj_&;sz26s4bL9
M5&x_TNxQ~Rel-(Q~}!>{$w$)&3WMi#d9V_TJ-%&ZG+RK_z8dQN?f}%!s&mv{B9agm;jC(#Qh%@AwTEppN~j=;gvEg@~ay2plmEjbc%OHMsNe+*I0)_cJNh!
ZsI2SBIZq+<wj~d0g>poUTNK;w|s8|l~D)ea1EtKyUDJP&IQf1ATwTe4JV=rAo>%b?=XNADl14pC0#n%D_I*t8s!jW*lv-#s1!F3^FI(?O?2d#W+XiAyICXp
W_SJf%cKf;wpaTX2-tupQ6Ea<`l=nnbfO-cn<H~#x1ht*Ve~@>W{{NM5XNvpi)%jSO>^8FLV3`<)xe|<IVAgCLcU<c(f|}#xc-^c8H?GBh#kW{E(ni0_$wY8
GY1Hj=kqus^IUl5Qy|inP=OEy%V-pMAL)ryolomC*{w>6fedk?d&xhPo8GneqX&&9c17MW0rKml<zIsQYoQb6?KNEL%8F(DT_HYrN^T<w=;J6PJ&1J7wA}_T
RW?fSB6p#iSyocfdVNN;sGAlbCC0P16{UvC4o(uP>z4b2LrWA~JXmr`xge|ICET<rKY>pgvXh1wR_L{K4}Pv!U>1ky&<<Q-<y8o1!+tw&4^kj3q5&N&NmSkB
;TeNTmOI*;1&~KEYJB`rQbko2s@<xEybx&EqzdE`VYzzV9Y`QM2Y{CifF30>dTQlRSLDEfY>VoX1T)hCUa^B{w?|gtr7y4$I#+Fe{)sp3yaYBymOfdz$5=eX
I=fDhkEa&Sxd!=Uv2}w*_GP=3NhFjtF|$-GsUZm$1=U+-UFYJ$k%;rB;A{MH>RsIMtHf*%U6Bqb1eSQ%8)<XGUYWX4aPHH8?EyXONK*NAsb8IQc)9-pn^&_X
V=<?njg0UcA$U?#9H>d0swzN=P|x2AmM}v<IaUK?_1OD2`%lSkK9r5({bg%ys27>nNjGMoEQ^<dm7>t+d-FasBM`q7#nJ{0y?|p_^y+|5=~CMy)xKFb|2)W~
P^R_}j9@4JCXNK}@1|kYsaGC2?SF!9r0s8CIuLum5XK(dAhTSx^<pe%v5niTKJ;*cI}S%j{4LmYST%dFb`c*ftgsKQRQ>7dH+d)!18V1`>4WcQjx@}pl^BPN
v={ybU8uE4ymS9)B;3OIHK6}D9{Kuh!six^Qi>ZgmVY@X;ex#$X~orBw|9G|yB4mDF!qdf5dj0CVNjhL%{@N;f!GD@slpvaEILehXZPv&3|o%>x1Xq>^U=IQ
?bN~K@xF_HwLi3*$PMmPW>intLUJX+c`)-2JKdVXL98RlG0bawA04Ut!%|-KNoW;S;IdCd;^`cLxO{8+L+2DR5`m&ubz@0N3@AFjz~Uu2>=@%3CUkUlru8CO
WHQRP13h_&xq}@)!2`ij4&6x}us*(ul=nTi`;<vbwVn`3ARBFAagW2DPwld!TS8rJU1*xMZ)#B2Fc<Y)ayt}|d1cT?V9yKFAbzhXi8FK~fB7cyQ>wXnJJA5<
>fzBw4h%m{)sUGZx?(~>SPN~gdR%X&wXkG?j|Ds;c+{`eqkdmnpe#<deUb%Xot;wSo<mOO#@Q{^;CyZ(4iIrF)0_$8S^UgGb}3kgDJfCxCv~(spL!*y$|p8O
GVOvhw5nFP<}E*<uLcVU#OAQ!^gF{AOh7S4b-In>sI(kPu$xg67+1Z-&^h=|Iyuo9W;J0jGUU4%4WdSL8wg$}e-#B+yM)lpFGD`Z%yI{{Cj7XO(F<p|9HkkJ
Gk38>)u+|%1UKCxe>Cf{!ryK4O!ux7%U3Y+U!zy8A~14@|8@|wZi=v!(kg>BwFmeMf@gE36?1OEt|eOctOm??V9PP?rI78ZhR$|U(g|{>m`nORqTk1VAs*8k
Ps6x*5dk~)bEDL>N<T_#kOnVG6g!C+Uug7U;CW?m@eG9-YOheocg@whh{}H*{RDAS_+APD)c^8oIl3Tu^~l>n`Cq+2o-^!-nm3Jm&2xxiY(qMi65`lM*9fr&
mx`$%PVUfcz|9kvSq-$26Se5U<phU{8SvIfS&>|V@ii^N=T(j4@IKBSL~uOSDwHwSVOQg8*#=M(h0i=!_JZy_fR^3%TF8s@12Bq|>xbQ9Q`XvO(LQV|6T73P
i?s|w!Z|^0qnJ8GA>7jRe0W%77(4!tL4e7P{rql9P4p7~hV`<!>v$_j%*2bg!CX+y6v|do_S_$z;QH2&{&>b~3V24ya+zi$>Ky@JO>4iAA{q5-Z`h-vtDztl
V2TfH?0Jh>0LdySfLdK;kqi8jR6^fj%}jXe(}TIK@>S9==)&nt)bWC$@_aw=9OAHgkozd<bTsmy=|4zjk;&CXIRujwQu7?YB@|x4_LBG{T!%v(RHB?13{}zR
q>xjCQ>lys6tB#NnoF7u@;30C${ms@Lg-}xVHEz6^oGQF(bDSvbqDR251p`M))Dt5Sez9f?sHa|0cA$+hZiF&w$grzwp*y3e5*O|BhSnFinSr)dA)%Tf}qlZ
o|2h4!&gs6{8|mKlA{@pL6B%d5aJCXHz-q<7AZeCHZH@_%hjdom(m@ercP~BU=sB*b=XYF*bi*z>nc{af@?`5B0cP$62rCoMi^~C=AgLII@5kI65~yyvC?p8
y%gY2?Cmc-yBlHrNCv3#S-PH4x_`C$o41~VjzVXrPYcq$=w)bw@XExN|J!*@fX8H)-uMkZx@t~7anfqaOQI&{=bQd!ohdGaOvPYKu+bBeCV^Iex-?E@eKm)X
uCdhE*mx@h4!J0!VD>b-G?0A?#=nu;tEwX8Ha86r-dzjAjQVM$iKiK9r*~i^^H|iJ3Ju>Tsy^zRGGu0zfj?9aG-+0JL0HJ?^koDpo%k(t$W^q$X1-Bu9;N%D
cm)Yz|EFW#7%i>&tH=H+VP;|N=m3KdvxX>J-(<)^bYa$&80?ts+K@D#y{{Y%VgWzrOCUY9T!D}@Ve6u;s{&JK66n<*@Rv9yT?9tA{~N#ghEaABFjBlGZZu`x
mxu8!m|YZy@)m92ish+^?pD83a5>tC$xWO}ZjGPb0^Ur!NL{JVLWb%%pKr1c3d0PVAJBVa`kEMNFkr#;1xHaJxt*~izGG4ROc+e`=jPr7H;c8UUtDI-%`iuN
hiKxoOQnu2rGE=Bt*hEj1=+jxw?@uRG|c(!mmpOAIi`(*AzjV7m99D?a!P!MVgBSu?%zZukqHP#wQ84pQ`l~Th+e&R&g#uZ#ue*ezWz_M+x_$x){bLKmAW7c
m%LfD(m}_$ol&c%vrBN@FE?yCd9hbcsJx=^t^8xn)mYAy{H`f@NsF!&Y3ofalj?51fecbc-JP%u7lxa4j8oe4ziH<Wn;SdTl0*~pW|82=3yMQ;oc^9ey6W0H
gh<Vl;>UntV`5WEziq*^ZX8Nj{)|)XTRo04-cqV$P=vllDrt9W@H2zF8fwX&jTt$T-<s*LLCSMkAEIWINew+;xRh-*S0T8y-A?o>m8Q-(#$kgB0FOqo-XJxQ
mmM|&K5t<kjIr6LMvN4H;tDyDhs@j&u`yBC?~M3Pp;RVft&{CfODB&c3xZ8sk1dn0cm|)Iv4RZMMjimfNsA6q>OM)<>cJG=!^hxPB?Kj_e}p06<rZ#WhA%rL
Q}GeowUnyKGnD=k;SWn4=l4E3O6zolM0T{HG0skGK#D*s+*Y<n{o5`&OXXkXgr}K~ySdxa%5FM{FLO0DNLn!kFF*W|rTNwE2a?eQJ_GK6V=4wQSJeKta^$5S
0JG-fY}{2;8x3PrZ{4~i&XLFA92q@Sei_`vy+xWofEo`D-Q#$85c#?fQma<jEPCwdBTbjnUp}t?ECE?aX<z1HeV}m*5KHJKGP_)RQrShC%2*0W%&uZOBYw~j
Yj4IcLCWRu^W&Vh$`7I;x5MT*P?OzHu#mu|fw^q|8DE3Fpi+$FKPt~9E>ZR+yfEJoV5B9_1#6V`>=WYWOmtAn$z~!Tr3I|JS+Npqj2O$<7A)4&TCBp!0BvfP
-LC>bx82i=WGsj-TE?P&75FnwbUP(~Sl^I=?oc7u{K^1pflk200X#z^on9_vJWq0M?PI?A^}4^TN*e|!N*%IbPSN!5%L?V_mL-WHqg4r&e{hIE!YUlSh&?%6
_s)+j^i0YfbKb;%A?^~qPM?7QT1}x)P|24W^@9)TQK}#;1)aZv++~hogdLd_Y}kTKs|rxMh|cX-GnM0VoAun~?!cNh-21W_%u-r!_-+lPP?#r&;{Nj^w=RGw
295><V+poYf&VzD*~$k@*K2{3f$@IGjz#_E|09cHA+{cOk25nk_}g&WC7b6W?o&|(p9B~QItq~th^yd*An)?q-Bp=$Vn@ru&2VFy06wpgrJN-aOGJ*-Eu^Y=
R!Zad##4k8ztZ(W{lfcqH-8w|b`B=w^_la{zV0vNIIIc|X!9XgsmcpM2^Y1gl%)|@qJgl9ExfJVG-<+0X(L<ff3rZA5o*wQG0UwcEZeVD*CoS}Uw4Ctc!tvb
Dhks76Kgh8Tos3nNya=G-I8-uFFuh`%kuuANu7d&yOF}T`n?4|ONHi#MV;%i$z)+w!=$0B(mPD@syuKTh^1a}0m}rp7KFvGD;f6{7Ajovc=7l8FBo_~S(AQE
sIlM2J4h@#Y}9Fm{8~u|{zfw@r1CHkNiFwkf|gu%>!XoZ&eOff=2<?Rx=x=t{jMBH<O0r39zf*+EtW?byJj)6P2@#7Xv#Q@^L%=#zjgsjc~NC4;66}58d^y3
P%M7{7t}$i*U~$P{a0Nb5Vi-Zk$nSAj$7dm1_{1cztRh-OCF}ha+Q=4j%*4<*F4CtX|u}bsJEZ!>*l0YdwIhEHm<pI{k28>Op%nkInR5EOI%ko<XWnd2@y!9
FM$rdrHLgiF4bX0^c@t-+x$<=N9cMb_5iAFfq9~QA<$(zcC%YHCH*tKKjH~Hjn8LqW4E(CeVv9_|D(-i3zDVyJ@!_QcxJz>MrNP`zE;tvPPsL%$p<-m2GB($
YvCTbI6FsL^%vBF3d04TpP`2IY7v+5@G^&Rm>Sk}c*d7vPqnq@;Mj}UbwPPc!_{!;QI+&RimP?aL3sn|F!BzgM#3l(n&*I2=;3rEP5Ue|1KNBo#Z4_m-|6P3
qm=#}A7#%#5usm0VcleDu93X$Q`H&Xo4CpOJIr73O02YX&h|L$4#XK%+}RHNMV+a@42f8R<@69h+w~9uvxJ4dW>iVyjh?z$D4=^n^auLQzLj6ITl*Z+MIKH-
5ex+X9xrEm={vRaJC@0<eNdg0_w0nk7WC@UqUtthB)e#Rke}xT5Xxz4On8_LrWRsqwJWZb*QwF|N`RUWg;i$`Ir~P99W9b7k(8_ou>@n3pFOtc7(V5zhV&d<
^vUNQgXtIc7Nx`rxhXp&*G;|J{>Q?%MSi7(ad~Zk^{6{O_O0?yTIAxtp$)WgoJm*YXQ3ssHlG@JBafGW(`I4&ZYL_T*sN*`(jjax<ydQ!e=D@8lI<{5#9zZ@
zd2RImJ$IHNGwoUmoXK9q$v{_3>^^wKclo6DbQTBVB*7ULYO&9^*e!2fN&+{ez$}hk3}=7w(yXnO%a6*d|Qe(T1~{})dwBJif1;~SCOoL3P#D#ZTctL4yZ(L
-Ra8#WaHK~1iHRqh*MI-Eo71&Xe1_#b4`TzdzTSptw6n;ejm$i_~B(!LXQp3E}U?s1RRW5pfHh*BTHsEHRLVceW3U#za(PANpg1PvuO=Dr<+5bQb3!a{eJy%
F5Zj9sX!33;zu2~o*LvI%NaW&B0?J=cv8X$*Y-)X;-VjD9QzkdKG0(1yz4NwBv_`HQ#aVb#+&4OL3=2*hvk6V*jVSx{hDEnVyH)K1@#U7TCZD?7R|S0Gtf3I
S2jI_y?-sc%>%^uNUuNIecEc&f$d<V(0oP&-)kJqImU-Do{>WZI^u;}fSh|~Wb|}@X%y0?1CZAMI96y~L@@C8R>eyqU5tudL`)GPz0;r<--7u6dCg<qKlBL9
XTiJYzb!IN%G&YV{MbM3@d><jx?gv*d9T`9Q^~P-a&%q7$UDYx5f4wFxeQSQa;b(`KTN@ocF^GF2I3J8rbOmuH}!9>q{^l59KD{AAF*+$fKo1v1$|^Ud7#E4
?;IPZleNNgSqD#afWOo*9gHkt{>X)jM$iVj8i(QeD-ku}=Jn<E-Lz<~QWh5E<I{dKmYKYn6E^R%Mw~j*==wt6oVdC@(#5|`L>MG<9q5=atFXe-@~}-Om1H2%
JVCAULf6s7UM7yXD3fY)n8)zlXTbU&tx*pUDAdvd$mq$7qIHLE_ee?1?yKD^&llMAZq9n&<1LTqjjiaHwN)s&XT~|JjZz^X{su_w|GZ#6>%dZDiAtq^9+IqP
ss~y2f%Ws$Oxw8|-uXVM+1G?1I1{$b8y5^y!BB;P3ydGrH+!KnuWBQ4^M1$JoodC<F=JWdZN(k1=zLpErPeZ@5v>Ea_ME=8P`_ZQ?lF`SF&8$kLO&nDp|IUV
bGe70f~2ipb4>sO)@*NS;5J&pgvBowogJL8YptTMD7>4#uyu;CX(WJZUfgwSc_r^6li>%<r;aWxn&q^U+HealSo-c<LrdVdA$svs-#DibLERn{N1!8|v3c*v
9RT#nd*y5$8?4?Uw2dymWPgQ#X%5vOwk?TE=Wi^!jR;oCX6$-)rTu{oaf7duzAWzP`W**JXPdieQ^6X0-vdEOuX<LA)Al_N8N~+iog(y6F>0Si+9-1(%ZT-(
AA!&m>{aT8j)wP!N-j&u9}>Gnoj~N+`CwGG6&}@N`f;uZhEz1T+3PS}Kgc4-QB0AiO?sq<6h)P1z~E`E2x591dr>`Eb0?yHxy#w!{A%*>f}#L`OvkCv`Y-Wl
cD21UrN;M2O9xbbB%ev^r{mx3Bx>@T;lzLfY5`%NGBAW-%&YYhKxQ|Jtcue3z0etb_h7d7--G)3*3o29T|wYRK?Shy<l;RuR-INXG#*0c$Nqrc^@lwZrbBoM
{qY48+&RVYE8!mNOT|+E-~$62($eSwsWX|H1*?#Ap@Ev;cM-+42?~=&msIjwFu<Ld?MV}Ds5xSP+A)eV8dpJ~YSR+0t7`sX^WQfO(0e(*PPHr!U9hQ22oAtH
ku6NA8qWYlfsxsn33K*`8o7^nky^GdeYMxI0%FA`7uLT@`cF;+7m0OEuZ^`4^)uRVW}v05R*6;KVE7CIwuMmTx+YRZ*1o#l$dAF+vUa2q!K$g|($Gn2K*Xm&
r>l(?1S{xfT&Bm7ulJLUI<)gmuFp2F!+|>dy3&p(QG#7CErr^&*lDE>Uv@^f;IBXLVq5pmy_(5c1rM{1%eAn?RhZ@YwbKJgN5I*%pzmBv!;y_ID<ozj5{JXI
f!0?<f$Fh-_AhH3ji@iqK&``jYEoIp_ncB%#0|H+w+TsHj@7!oG=Cy6;?isoG?~^fGobYPK6*YI?<SEiEAejK^t6HC&-k6y+=dzGJJ_4z*{W1}B@9iU1zg+m
KKMkbQG|YRPBru9Ioc|$mLi%4tVbst?2TBgR6;`@I99mQNosqoI^U>d8tOJ23Z}~8wJ`6lmyh_yZGHbb%_x__pL8w>P-+3S*h&e}rUbCqjLbNWF0W}X8jRg$
TqYkq9rq8XgXVV=bB=xRj^YvVMG_hs{WyqI4FXT)7|pdwTNtZ%5L#0Td|MxbDy;^~`nqj}lk<XAcS*W1HWMJd*Sm{R+(3|{jzPrZH?mvks~4mX#TTg*g;bEB
|5=*n42W%U>We_&M$Iz35lAT-$u~h{TmOmKrjch|7mwV9SdX@-xR(qREqQN*I*K-Q2@(t4a&458FSkFXp*PL#5(CPKnPu|%=wx({9qe`CiOYd4WN3XE+d^h|
^jgp99%4*EyS8EfCYef4i~P85TDLN&<5(#N)7=6JFv#4!5i|8}DgMaA{0u8ZnEcULF1ICTdpAcvuKmx#dZ>sK@{RNza}|qp2Kj*t5rR|{bnG9)m1#s<r%|+g
FhJ*+e}S?%mT))4V(rc!p~RseScN7i+n5`kjms3ss`W{>KoGD^4JlID=~6p^-Dw#o=^i|ozj%8e>~n1I2AU3Pk-C--$oP^zG=BNttC&brl2L7mjatN-J^qSS
w&s;Kb156DmC2UlRN54bn!{lL)*@Ey=VXeM((+7dY@*$9ZgD6X_^^o7KY-<dl}MeaaHF_FTy2?GGqfH<5DfEaLI#qX(^FPfcx9d!b>8EQzy))f>t|7;Jat}E
WLXcvTvG7|^@G&TTwF}ae^VT{g~a}~V*YDlFnxjPTCRulxW7%i&twW%5sS^S$;tx33DF2$*AgR?Nc%C;%><wrET+Lz`w@USc)K0`o^B7Kh~>cOVEsy~!Mf1@
y5G{H%xbz2v;xPkT1PV?uJL5N(Yj$O8|5m08A#{LS~l?`cQ7?J%v$y8saOd>l0x~oEWj;E-L>S49gok^C!m6!NGN#plZP-oR`++lnP~}*@-AYj&)=u(8?)}d
c*+l*t+D>tAlhX6Z~l)4g{Ptv-wgS<0wTk>=oJo=)gncK-WK!GM#3FHM!T;xdfH}3uS_1Ca88p1hI+?7%W8J%y!v&S8h)xCkw|<~kC~2Iq+WauY^BH1$_*Qf
;>-xi5_GcPrkaqmIp3-`Z40u6XN8;1&fEB27aoyn$W{r;zS^G~4?*GYSs^gsrCrJUpA*jzf+&-wD=^&PvBDQM%;II%Y&vrjQ+5(P4`dXD6LkU?dSw@gRv^}N
K7Hni>TqzsT#Hu&Xi{Y#bmIjFEskO&-^$Xhd&-vf&xW@5k&-5*P289@ADZn{Vb@e4iFgO6aL23O_7&CL`wD#1FZlAHdYuRp$*={9-RsiQr=j5@Z+>P6c4bhQ
I-&nI(+Bpecp#J6rsQ`OouWrgO5oK>D~ulT1y<cdxT9PZ2B1VIOB&Yf*Qoasffr!~!`}oBHQcKx(<|q$|N5DVe}`*c)Gz6<gbGQ`6Eg2B@ATwsfxC=7i}4!E
#OIm=h2n(by^RhBUJM@gDNfaUE~EnoXV(<87}aUE&Uo%<3#W(5)I!=cpg?v8=(G-CQ6^zzz$jgG0Se|1=}5L@gTzFV-od81=FsEeSa%hYvn=B@9s5$z-7MUl
s^)o(R*Ip~A&KVCrk{#c4Ezzqz=YrAbA0ZD@8b!!REt4_52^N)9qPUi`Rd7PuMTV=DksS~?glfHk?h0=K+O<XG$&cxed%~zbKz5wWGkmI9}VT7%*OezSF<o?
N?CbFQ7p-8QC*#<+jumqt+D@`sWm<G;pT$ZL!u#M%3nDQBnk#c5;%xg*wm26hxk>b+ZAUW@kM(`*pHG{!G~PYD(B7Ii=%LP;0lE@M?>l{B=#(%d*Nay<_VBM
E3Qd^2Lvg&r==V+b8ohq!H2w4Z#@Z`U+eDxffT&VOBv$btW*soeHF%zn83KOmtC}Ca529+c-ZPnosiKOdzT%g!Lh?G;3cIqoE7Ipu1Fe;Bh#r@G4*kkTu@Sg
YhtQ-E-*kfit&VN0$`@~QtBY%Zf(ICkE1663b9YA%}9px#vU3ABb0B?U?Eedx9Ysb$3}xY-5gHro?l7V-OgY(bO|Xn5+mQSdzDp;SCMdc_0%<#1X2P?puJ;9
gIFLZ&#M=;-o_Ldmu(cQhz=WW=xK2b^2d;c1!5}NGd(Z{Cmdg1*of)J(BosBlE7tV@_9u!S%U6rOzIj&Mn4xBMK|%Ntc|K_lAST%1P4(qxX^_^t?a=@RkK@J
Eh_!8*S#Lz?2kbIFlqrGyIU9!S5Kqnl8R1IQr<{#pzq0fOE*REPS?J9C<2fzj#%X?#s?{~PCWqE->~dQ)l+Njld?Of$nW+hB2#+H(Te5*bCD|0Kx<At9MT<m
kLCaM2BLL=-HocW&HLA7>E+^GxN8AgX2iGhFx<%=5KCW1rLvobp)YmfNvF9t%&qO+i5oa^?MA*;{7ZW9sG_}R=*!rtA0Qfg$NEQ13?`OgGzmbaT3ty?PnI|&
1h&2qr|7U4(|g1TDgTinJfoj@kk<(WW4Ntqx4gr|&T=J`E}L22{Xxe$%e-jN!iF@KZ;~xX3%B%9#RtBJDuGO5oca=<
]]

    local _RAW = _lph_unpack(_STREAM)
    local _S1, _S2 = 1552657725, 1041370723
    local _OUT = table.create and table.create(#_RAW) or {}
    for i = 1, #_RAW do
        _S1 = (_S1 * 1664525 + 1013904223) % 4294967296
        _S2 = (_S2 * 16807 + 12345) % 4294967296
        local _K = _bxor(math.floor(_S1 / 65536) % 256, math.floor(_S2 / 65536) % 256)
        _OUT[i] = string.char(_bxor(_RAW[i], _K))
    end

    local _PAYLOAD = table.concat(_OUT)
    local _EXEC = loadstring or load
    assert(type(_EXEC) == "function", "[Luraph V5.1] Executor loadstring unavailable")
    local _FN, _ERR = _EXEC(_PAYLOAD)
    assert(type(_FN) == "function", "[Luraph V5.1] Compile error: " .. tostring(_ERR))
    return _FN(...)
end)(
    {[1]=0x51,[2]=0x05,[3]=0x9F,[4]=0xE2,[5]=0x7B},
    function(...) return ... end,
    setmetatable({},{__index=function() return 0 end}),
    "LPH-V5.1-VM",
    0x1337,
    {0x4C, 0x50, 0x48, 0x35, 0x31}
)