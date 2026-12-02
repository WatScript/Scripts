--// This file was protected using Luraph Obfuscator v5.1 [https://lura.ph/]
--// Build ID: 21A0C5A88304317D | Target: Luau / Lua 5.1 VM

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
        local IllI = {}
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
    local _STREAM = "IKaHAdut^Mf(v`j4*(u0N(pgRA}ScZI`Y?E)Jrf5xCz(KrkTd!#$t*Q$QkkbF2>v`eFK1bEk2T_5FimS*lseznMFIEG=x*%NpQGk9{Y#OZJ5csGC3|MSGlI@"
.. "%~qhWwOBSPK6Ibss5%`&ufeXfP!NFDZ_hk~`WyoRWv?(ewrujPANPv}v_j4~vd~krJ~}ZZCoQZ@+NlyKKFd!lmGEMX02LtmJj8ZM{h&WbA>VTS>v@SVpxxHA"
.. "=YcV&&0ITwoxkw^uINuU2}G5+k&{Va_6)H(j+io?hQcY0wwC%GP{<Ii6Q2m9{U~CDrdR_uK&C(!bsdUm&GCj>)w=Dzypu`St>80iSC@)vkTwg;DZ2)FM9rCs"
.. "<+OZzKZl=X_s4hvdIZ9cpMi;Ip4IYUWOy*o^%C~GVY-W8av_v$1r%|2jJ_fB7kMGr8ljkiL|UHzYF=}Ck<jNfAnzr*p4Re7Dw%i|UX%4G*TH#gF=in3Ti2LW"
.. "rUHgXQwt$Gt+8j43&!O%?orTIaP;w~9Xrtjml*v%2R6SM4PDa!f}E6{x5`O#S;NLqv`r1mXkq8M5NCN7*^oHzMGp2$i#m2uCIlwQ!qdY=W9>tZ5gppw69A3a"
.. "*O=c`#{3yhLgsI=r^t0()-=zvPM{+-P{aJuW86IhMKIZq&<fdfrWqY(9!GW)bGlH-VK&DavjS8iCyvHz?`{P^MeY1Iu`}O3w+Xmr_YO+gqgJ#U>=gAe+g<mc"
.. "0f;P3fUf-ajEG`$I^He(ltF66&9Mh&`c?E}e@=sGT%j{08$IKt?Yl^`neL&jB;Ber6#>6Vdyu-8=H<f2AD3eFe;UDQ5(P5{f_ptx+Gg93FFD=>=8j?ay|}W?"
.. "*>0=JZ=%7=czoPo#xTioaqZ0t^<Ss`K{gn0$P`h+48(r%x-u@-D(<<98u4EC3s&p{Adh8V@m7xQQYGY|Ye1hYx=3oTFAt4kh<W%Z51$d5>4(ZP`OyGkew(p_"
.. "*|nj{P_g80D`&aF;Tp6EO?zeKV1h0NAM1DK+k1qf^1(R%WFu#$sQ=I|GhQuM(k}8foqhE&2$c(Q_-$27+uYuLGvt>aasUye7r&|Xij@my)4%3gSm^4ERck|3"
.. "0ET=&ur;Z@5k8&bdg;mjM{9d9_?CAy4zK)}WNS>|Sim3zRN7l)%x2A%_enrf<}?#up=$0~5oe@%Zc7B7|K#jt@|E%WT1rXn#wgRx@DS?eHcyvef>BNdH&iAy"
.. "duA_3<7_T|{J>!CWv_@)$g|0c5gILSR<QbE(9C1bAdr5NP?HaQ^_OTaz}f-Y)uN5Ws2peV*C~jjm<3e<EB8$|ddJ_u<IpQq<|+!Qc7=k}Wejfus9r()3F9a;"
.. "7Ytux^I9*Nsp|)C_sjg()x@hdpIRkX_zl7%w`|NY-%;Gil2oip##tQG{7w+L^-Z5Mp;x~cWT+cyW!HrC^>pQDFM=&zmDq)H#0n>`A;N>FE*v?(Nr@L%2(?z!"
.. "cfv`hPoerRl0hu}5Y4l2o_j<8CclSHL_~M1tV+@QXC@x@%G_Fw0bRAuZ@oQaL)8_Lm~eH76#Fu=Qw8}gz~7c<ZXJxjMy_MhsX`_a3Ce%H1@|_(2-DDy(%lC*"
.. "|0kcZd~s&>p-7Hy)sfPd8`L;hbktaJFkYVq#Pe~!sq6Khr+h+sQ@$2~RBG$-KnHFH@e*Ye+*IpsqctAaa?%>9V0HyGyNs-)^{j!BGcKj>Qq;T9h{|*ElkLu8"
.. "sv!SA{|=Kt?1DL)K7S>_Qef28rXzX2)Hz-w$DMn5!cig5f~4`Mel-%*d+HT*1QY#-nTOh;)7#TX2~*)^5a~+4rW~brC{SG1Og&TMwODNm@4p=BOCRx5Kk8=m"
.. "#M-AH9v@__0~M*s^kJ+=RV&_K3YEFBxP3}bUz{e|P3ysw0ub~QOh+Y&?o?&oH1-B*w;*)WeikfH#lWTcne7y)UzH~4x8~tBdQ}j8EUz&7etMI}4j?10!{#@a"
.. "MeP{TmclxA-Ta4GcHBkZR1SkI8F@WTJlmR*f`hi#zPk1hSj`5<f0d$&62L9)*Bzd`!Gc;ep99Lo#%(nSTBDcRk7U?lfp5c&$^xSP@@)H+rkssJHDoNVm@z_}"
.. "sGsck?`Zca?&YN}c-jG)(Jnw-=AOVM@nUDGE*#2(e3C-x;d`k^r>t^3;)qfP`?{5{atBBlSev^uV;yP$AWhw>ku`9d@f0(v)9}tN;6H|iQaa`8!YFCnMf1^1"
.. "yg#`X&2A8O>@59Z^cp)$h4tjums8hsh}5vc$bgB^AMdmMUd2m#N3^HsboXXniJ>#PYt7SY@gEVeYiLQ3tsO|BsP9&`)a`GD+ZkBnNpQw@4^lmnr2KsAN-#bx"
.. "Q1>oV)?S8(3j(|hUqrv4=Ew5}Oo^vH_xoGZ!HWtSWplTYw+_8h>y}aOI`Aj0nr>~rFI-rLomBz}E&u1&#bW4H`iN+rB%^3rcG@lrcGkl$gv)i0$7qhx(nSd<"
.. "7M)MCSCaN|{t?B;XLP??3$5F(`qu{*vxT<lEAkoYQzk9>vQiM@3%WwbH2WP}Zh(?ED2dj=0`g(fn_05r;E!`~oAWjh7e9qVf(CckbzOD=M4rTjdTt72|I~sQ"
.. "U4WgfsEy3<#*_yVC(umT4N$WcR(QeV<0{?_Eq4;{4?LS+=g7NK?S=*#^!HqgvhxMO(TfGiF<&V@PxaT~VVJVYv&(iUe@9$?I<u1LrV~r(uX3B!Ki5@;y=P|J"
.. "PW09OPW(>E2&bM6-oK)1rs5&lFSAA!#`)_P0A*g&TII7ywf70bvUS*Uxu9({i%G=A`0Oau(dT+P$+0Evu3Jgs4<H8L)jnA>cZfOZ4(LxG<bI0to1<^0ti_Oy"
.. "9Q+f}-@>LyFOLPC3PmNIeL@5If&s;jdQEDH+}I{@bW;&cFckK~qZ}?<YrrT3_qDHvf-3@SI4jmaKD=V%c7%>{?yX+yAEL0P*X48)XaPWYT|;?(tw%O+4U$8#"
.. "Wrwz1a>SQvC~%G~nk3+*2D$VA;6++e2oaFE-GN_S;cIUht*Br)49AQXJInI|R`aM15=h%`q`+Mh1(2+nD=t`Ru3W|$5-bDF!opoc2FLXfa&(L}+~Pl1UzJMW"
.. "0(jE-0)BcXPPn4T9vHrq_BIhg_at>@)|b<M_S&12^|#QZd-r%kXpU~9HJTZJPz+OuUKGuw+#lxclF6fEZ!)XNY`yqv9=?m<cm69ypg?8V69hd22DU81@w0%r"
.. "&*u93R-hvgoGi{`sam|NRVAt~2shJrC2j7P5vsy1ijC8JDM$gPEJz}`jAzzq+$4k)j$kN%YH@2F!>&W?%G4ejM~ZB?@RyM`0}--s<CS!e<4&_EZzKGfnMG(I"
.. "FgS&b(0-v%?&nbm{tomHrL0+8L$uT~(`c4T<*;FSp1*=f3mF`eLYNQ+G@;GQFs;gVjkfoX)N3jsl|2g|Z?M|hLBkXsrD$&3$br5hBbx&1{3o8X+GMLyUBIW-"
.. "z{whSzsjV1kd0g(P0(m{4_c*7BlA|_2K-RG;b*hl3R;+@e>_+8CLM}(LQ^xOON%57q{)f89nFsQ?|}A%NmW~{A<8(&d6IiXMm;or9247S!=!)%yMfTAv7BWV"
.. "YN6xP!bWYFM>zZi*w?P2!F)6xm9b;UUxI7r)nmM$vR&Hks@YN|dt$uR4QK1gWGYXBmFXymiguOa{@@IX_{&RY8aG$AL**b%4Cpv+`dy(D6}4`^l)z}sp}wus"
.. "z*;}Wc1KAI4;!(qhQc8e!XF%kn_lMLJyO9}h8FYHaG;!$|Ea9sKPv@8t=E$?L~&Mq#X}d9wa?D<2d)^ciGQJJ6}9O>+6hp!xida0m;SImI(5cik+U53_t_ux"
.. "vI~FYnyeIg$9x1LE|!OnxoGlt!oQ=V1=7PQHF|&4v-F`&A2DVVQWldYB*YxGs`<Z;XA9DPU$ok(lv1HvG@N>H1LZB0$*RL)_@0`hKY*5F3Xt$4daHFy-y=gO"
.. "acboGqox5~kccpCZoSPUq3~a_DKw=)n~P76F#6uQsC!t&;k{QSwB?t9jt;;@xcuGs+;);i<gfFU0x+8ylPqM3K!>NIX0VDzJSAYP5h6*i<@f9apzHq^&)%{h"
.. "?otdyx+(v0HA`+uZr6KePz2P|u(kP#UHnUk+`zOpQONygCL9n^ym145ko4_Pt=mf2<q5Aoxud2ROr^UD5pXFmD@b!m5zmLAYl`1YHtDqx(91rO#Y!wk5DG!R"
.. "=i0ty+Hw4=&DHCArFI`vfkZ}(b^M_vLOgKi#w?Zixu03v+yf@e>bK`OG&0~gXWm)x4X$`lYzW~@tF!<{u@fcc`M@^+cqOe)kDrDZae&fcEVP}f6J|n<A=4|B"
.. "7NTU%f);M+_V$cLVZq-GQ&ry!^PU+6x!$R`{ula!^TgxeF2|iysN_y)|LOO3J&%*h&ppN{qitii8cm^E9+}S|lsO@Dp7+A57RqsP!n8vFaC%)Z)7)t*zrc%-"
.. "bVKVp(Q|T>fX}hN!x$!d)jS7<1q>!f9P0`=`kQ~hutzfY5n{&-;*AD*FEUXUzxI1ia(=JnBSEOI?TM7M85_`}WPxgB%ff#VaZ4f_<9)?Iabe8)ZQX#0%p}&%"
.. "6H3_1pE*jRX5RD|^RV=Cv=z(#wQ+$6c@j>*P4%&D)Mr#hrbL27Y*5I`!+CVj5k1d!(GMr5W=o4)^a}`km|JjEwW8qi3I#a#y<L(Q8));>seLX%rydh0q?Vii"
.. "ijSd>?UN1dO`dRjIYjElF-<-nV~d~4jqQm0J<<1*vEEV!ssQ^X5vFBxL)hN9v-{8-XN2vd>8paUHvf;Sw7MR<ou|G+lCT=jBR!U_?PF$SpIP<X`T-jHha$-j"
.. "15^tz6FIQ<oRo!`2i3>3i=e$(2JrMyK9k7adtrlQ`yzTxhSdx%4|kelUuOPY{jmhudURlKOL$_CGS|HG#NgV*IAu(fQOwC}gE8C#fGys?yF`fdZ|!WQL=WGm"
.. "w{=$rSQW}tbEUzKZ}q}-Ca^-|M@aw`^*y=z6fQnW+42-DWVy*R4FEEg+0QR}@Fn0RPb#MFV#^d^0PrJg;*FY9CrD8%P}tgB>%i?+D%vdnnmhaBEoBLyTn|=q"
.. "RIPyQ6B_+!>02Lvf!A<>KMZ|*v>~%xQ|M}x_*@j>4kB%=R2N%09ewY3=4+fo1Ul7|qVsf&dbyYS@3`*+0DNZwQ=zKP4!$Lqc18yt;D%3sr>3{W@=ns<<-`*9"
.. "ar#g%ol}@4A0wjufTng$q9P!1w<p}cwJC%xD!%0Z-gjFiigIk0!c?&^Y32>7*1G3GZL=)}4a_F7v}s-xRy{a+w?$lN@HJ@qcY7Ja?W>CFyH^Vp4-})wo;1Zj"
.. "f&r45pdt#LoF!OG>+@da<_FhOen9js-_RH(Y{&Zw;bVlz1S?(6a5|x+wlO{uQ)56;>WVIk^A2ZGQZRdu={Cnc5JVN@ojQnv=^sIe?M-D^JFU>-Z21e(Ib285"
.. "k<C6DTRIpj1L^EW@Y)qb0Du`*tDZ`3j99Lxd`fofBP;h#eB`PPnLhz*N3JLeL>eS3QHmjNo&sT)ANEl0mM)<2io+OKnA3hJ>U!Cq+Ggl2<8vWA_!%hkIFhDk"
.. "hX^0Ey6vVYa%=$6hK>5p+`;<xc&;x}2s83=-5($Jq1O<Q34E$ClcH@g?$U{r_11yJpF&|OjP`C%m;6DQncl!E;;7m4<0{555>6?_jZHO?-ZK7pP&WF$BIAm?"
.. "_)TK!50m^}cM^G4Pw!yOFozXQ43mj<o}N#4nx>PvQ%=V3iE3F&{R1EKJPRTJZ*;UAgKqo~?@95liBrY_+0FTV{%C7ZQ}adwUOcb7kGK2J??DLfh(ojh$>Cc6"
.. "wxdToWI^MFv!IZGG43u3N}4F&rL3@}9dDZaAAD=lU9q5}0yJA1V)=6b(AE7x<3ci^S`-Z^$3dQ}{>C04x}s2HZ&4K1Rm6lCv9mnnHUd8JOwCm-OPas<eCTD1"
.. "yN50a>IeQc6<GKro)qN4Qx_ya3(O_mYE(OLfmRjeL;o7U=lApFT#n#zA`N&>7o?j6q{+tGlFdqRuWy^Gybo-U_Loo945KKjx<mQ>=2-UAtA+Gf$FykAmEw4Y"
.. "%VJdvABs8Ct;@V|1#q@ELr6vhdK5S4><_;=%)K=b#TiQO7}R6IqYt&4-6%XDhKEIT_8e-L@P}0D8oGkv%A{$Q^|LWlT7=SoPECtYQEBsIRm{W*TDEp4gs;>+"
.. "!P6wdV1+0yeWcZ#gMC-4tw~ZK#KW2bJ9voTrHzB(GGf)$#Y3$uK24ZtL-^wxXN(9z2de1#8`%1fsdTaTpe9b}2s#Telwv?AfS_LRg1qf3b5@6?chR`2tH;Dx"
.. "1T=*51nz}MB+nYavN^nsV|s7gZ>fR3?C1=al|!(&>s)=);F<nr%j35NXSkn!$MyH7%vr)}{n9<^<1I3|b5LiXxA1?2P0*|-H9v8>r*3?+eQY@p8~@_y4s*J5"
.. "A)Hb>hmHUJW;uEQ|I}-=0Fw^d8-iXnZ*fBkGw!gw^*wD!Oq%)mj<hiAP2zZ;bZ<bN*6p=iSIyXov(ZcK+Odht$z_hZ_PmeezlTGIM+^}5G_JB88;McdR^=RT"
.. "G@>O|$qyyDr45@sZh19cAd_3t-8_wy0>;}i;INdxMJQH-<r~|b#ru6VF}=?uN}3G>nSW)mk^AU=Zu`MPCVa~_ue`rf!GY&N65NlF-2$eSzZ*#H&P9nNfq))C"
.. "VI6<@B_%aqH7oJFZRHyUTc`T+DIISUo+`r--WQ6rZFcpSG=fo#Bl*%F^7-SX$V?dqrKghJDwcU+)$ETre$(=?*=iDqv1j7I2psw{S+7*G-`%b#c+QJ<>q#a_"
.. "pm~aP3hFLdHgzF>Wu8*`OAl``2qdfPR7UUIAOq%|k5M}gp9AzvX07{w+!|TxWWaBCwf4IUyz|8=plY-3jz)Tu=1l?3vWH%xpj~=odJNOU3ivC6SM+P^9iNta"
.. "OdxHHo=_&_DmoZFW@97gPD3ImP<D|}7Y}_$Mhj`0ZlWa&=e;mRpchEoYs8fc6MnoNurkb$56TR|kX!N|&v5n^>PKbVBZ%dq=Vl!-38qkxQ&!P5!=GIbwSZCo"
.. "14Kokb5r*$decYGkvi~yhkA5s=Xy#F&@MEHWZMs@-;k@+jGTxTc4oTHZ&DTg{ykRPlv!)nliJ(#e2*-R774xF<W<ry{pV+T>yMRTk!-*HlYz;x^J<tJ;G8Il"
.. "ag03>LufiMzLws7E6j5FeCR;tuk-@gu%A&Ytu&Gd_@AtLYkaY2Hoj>@KtOO-CIz<Nn`fi7Fq@n2-!@>xu)55%h+;Y;GlQ#C4>g7sN+vwsZ7QI&0=$VoW{G4~"
.. "%qGz6Bk-0Vc4<t}>an`EDi>Pz*2D($$PLqpTSt%CeERHacALlrnt-MfPFOnsymE0;%o>o%E0K_qP03<nTdhR`d}CZDiqf5-fepSPgp^X7(p#v2;?asBaTRq}"
.. "yDH!WV2$sSP}GX-V=Jjexpa1+23pIg(!IW{Bl$NUcqIPW^pIOjkEK)QR|JZ^0vT#1zUxxiXr=?s`0QSq2lTx<LZ7pFpx0p@MGBmGq<TE{=)$<+ryBr-y97}*"
.. "AFDwDp9B^m^E|Snp)y{>6t_L2%LuwiWDq}OEM`mr9#5J%4BXnd2)^GjjoNKr_w>dOSC(onidKY%)RKgpDG4hcw;GhVO%D9-D3CSUV_YssQz^OUG3|vw-@n|!"
.. "0Jg0!ty*K502#GPryGPfwP34j6~>nTd`9xB{{F9zTinzrmHUI&r<yOS?oG2T;#A^m3;cYLeWcfo;~&&nQdih^5RiYxYw+BKNEgl^R*&1vbTRd%fAxoqD{q~e"
.. "8f&s$pBIS;I*$#QAt|Zu)v-crL&tfnxT44}DmdElxI-O*V1_&vXdRi+Ck(ma+!C`}wS3_L1MJVX(b=z}dNx51f&Bw$eM2$O^t8zLF3FDWg6ADbJ+pWBB$KY2"
.. "k>ZS;Fis3HE6^A6RLUw6Q%!QQVR;hbJpD5=T>d}zNV{B@P7!A%OHg-pp^owU6z{8k&F$Wof$fAroSi*3Bf9)@vC@7c02U&~DV+^FZcFHw)l$y^3)7IBmDS+{"
.. "FaL26Elmd^010%AAU^Uk?|<;>HdTS=hW?=a5%f<n=TN|0oXeEAgLoe*tcHT+_Yz~hCB&RqhydlLcnHRC-m=;fKdMrMn?Yg8KtW~d&tM7Lg<qiM4MX!vzw=rq"
.. "IPF2bal^T}ovwi;^HEjJw6s4G9^zsL$8xPH`_$CWlrh#bN?Vb|!zdky&n)+nx}&@IYW!>Z@V+v+;Ae#ExO0b3n4(eXuaW(P6OyIlo2qL<fV!tFhuxYnmj7uF"
.. "(l;IbL^jy;Z!jfo)q&XxHPDrwD9PqO+fb7~`UZne2xPr|UV)8`3ID<11tdaQg$ILx&>|Tw6R5Z)tDIzH=v@e`d%$SIYe9GP|Kn61=@{5t5YRSfH&IflRT)#4"
.. "XgZ63SLb61Nar!p7EeAn7VXO2fxGA=(1neG2<i8L&MhW??p|~ve$SNB@5`cdI44rE^gH;IO!g%ta&KoetiC)Qb)C978q;GUAh`%8gP7wK6YjT~>I+u$PIRYv"
.. "NB|pwE_jg;D#Nq6O(t41CVH`xV_7s#%O3b|BXZ>TmG1IFb?(+hmOXU`O5r^p{G@nv)?aSW%m(t>y1|2S({<x7r>uQ2#IFGHA6M<nB^=z|@z?z$?$FnSvg%L%"
.. "*?rd=5Q^W-GQ&R{hu-sL1BdN9aw+yOBDpPfz6#fnge+^1T&>?$>X>Y*am+xvw%;HjSM&=Cw%<a_qnf@+nZJr^k;F-uU#Z^8lt?@q`Xu|Vav7F{*r|XBH6U2k"
.. ">|Lw;m@Q1<&3y&2*znKE)y2G~T><-hYNAZ@Y-AZl@!F;pJ&KeX(Ung0XNqnYbA~+J`COI&vK)-%NSosdUZVyQd`a<SUhBST-~1t{CYtI+!8IV<x=eDXpoXJH"
.. "ODq+8!FUH?bB<M@|G5AA9ih|=#=2?Vvc?c^u8Hv8(QPwWrRb%MkTsq-@1^c(OhO8};w=*;a^rbulKLJG*49{u>%?UiJE@EuR98h%JIr{iM$bX$2qst#kT5^V"
.. "@^F^MB)^sC_w=~J1Y3*D%2t%4+4^T0I@0PX*}gQc5w->*Rg&Gn&mwMp6cKY-*Rae9-``8Xm_4u2Co{lh@ZYl4+A6BD1K_P28TBaRkTkj%+`O8@{k$)F-5oOn"
.. "BW0tDh;^>u#;+xwTY%6cY}(N}pc;0q2KVGa*$$REoq!JBT+caJHDujB`hjl`CBG1TZfMt3{d*#yHi@PGXG)^$ff3yjrIwTF!E@t^>M`KyYB8R;6y`m;(Br&q"
.. "Si{NVi#hpJlkK9RyqK+0cWv%`<-Fs`44itEmxOT|+Ix&;!F-bS_3<;Z2-CX#Nzr@pZ;WRC<GN?_->lR)WuF*JP951OK`#L#E|0gy|L6g%U>>`Qi4SlDtRVIT"
.. "S@^I>`o)8!muM;&>v$H`3{|7xWSzD~8@M!KUJ><T<zoULG;^L?(V)v7Xy(fI^tpp}KLZdmUH+Or%10yYrBw^T>BQ@)y-O9|UcRWFNmk}+xzJ%*mwyjaF)$|Z"
.. "1xIW8JzZSngK7d}GW0OSn!{EyM;o4EQY(%Lci+SJD$iWit3>MaMZwh!s;!U>rkF0M2B9aQ;f`Aq;vI9BGcGAYtiiT(*lm8iOvRz2EUe3{{vM1Gj0vRK>wr{;"
.. "Og9~l0XjTGx6cVB$j=2$DT3ZX^%3_%GJTp!yR#(3;q5s89_u9kQ@QSEPj3v+-MJ~4POiwk)}xl&F<mYyg^VsINKXuG?Awws3A0o!>!M^dLfrnu9TTu?xf$T$"
.. "11>6}p7S3I!~G{HVSn?%y(JbmlB4BqPlK5?qK}<M5(lC+$?aRGYrLI^m&R@#vM}r?WQcI-o#AyY^<>MLp=Ms@w(i8B9F3_bEDVal6F}MWW?X8!RUqX(%Yh=8"
.. "NBG|fnJe4Cw)I2IwGi$rMH`sdklI_R?H$Im#>YwQ7LP(IE{oN5Kt!FrBQxs3OwlCKqkPEJ58h8B|KCAYbvkMLuJKv=s|m#nnM>%XR4RI)WDB~WTNBaF9C;iD"
.. "@6$a|4Wc*@6bDfY84VQ~2*#&(v^jQr&Av}(m_<va5J0YAbbsCPM*GoVg+rbNVN+@Mg=ZN@0H@<iy}0D%ft#62dY$JgT_&It$Sw-I5S(V6n7L*)NnRJTivOc1"
.. "Uk2~0%gKW|`O#-lUC?M{2~E$XxjkKUM{L_e|C~n=wELP@;fC?}{@Iav(&5eSW&FLPko1dn64`Fcyw~{1YeN+d5=Y8SmwgCvJ`c^L^ES5-Ftx9YoGRvtibq@1"
.. "KFp+jx<#JJe1Ad+6acKo5dI1IVZBiTn|rwMmDGcbFZNKl_{%a%vLgnCfANU~@4c)nhnTESb{iIdW9y@5)fI-;-wL#+oLNoCD(*PTq+cSdW+DHl=oKOFhd7u5"
.. "n8kgJ*F}$?R@MYZMTKD=qC08Lv?CX8J&AqrWR~C^6}jy0dW5%1X}Sg)&`ok`aX+nnYM8ycd?n?bryiozFJ4LsSjvr#l$=SzaH36IGBKtF@M5#zg6+w~(mAnb"
.. "{zSwW?6J#SkH99Zq}#Y)c{gsKCBZ1?y)9HXTm4hUcaj4wYa;8fHp}ND-?Bn^9oSB+Mh|)RP%E5U6K^3<xnMB#=K8-b7yOQ3+X0sjesLZ5!45Oz@#}sR+{ut;"
.. "r`t%%iF<zlATydbc^&D)CgBLhQV`>9*n@dQ51DjMeN%t^UHfTt&0h%7BZI6cvWtrhvLYewIaDz<ag!{x2Ii^@D(+G08U2h@hhkGNOdjb6q8tY5Mwrw21vHg2"
.. "q0DYhqQ=`yj&YS|6cv6yJYMb$drPK;#lay4#_38iMHvJ?UP229t18{z{5Z>B5YfijW=N4@HZ!MTV6#=leo?!|NHhHdr68O5?RD<($RJf8Z1Dx57`|SBv*0)g"
.. "UQz(h<J^Bdf1_qvL82}2{HR9_*dCTG`I;UUcM3s99F20n>75K0M5o;fUvZ_Cwtf<j2ZZEdd8_iJj;!@pi>6WvT}a#C*}}A40^)P7q+U2VwYy7Ob3QE`t;ZR`"
.. "ULZ7aV0h)op{{7u(srAmml7;LmpC!4oN^KXIoAF#fQYZL<wz-1Mc{&f(X{Qb>Im1nn@<;XUR>&P9;^6NJS{sHr>1Nt@h#iZ?6M(??xxQ;f@^p@6lc{j{?Ub-"
.. "5|JC;W#a-r6=)#J^my@a(I?mtUaXIC-<~HaiioEqV=U9L?^t&;Lm~$TDbA-ve(?NGWKukwFd!<-KSRLHBtKzt&H<&o7@Y)tYTJm9BXFGPI0#c7I%824>)8H}"
.. "K36|ETt1pre&>`-G!grX#e@<Ajvj!KQ`D<XJ3IpRX+1MPyAjUy*P?TiP-E+8;7@#5iC+Gp1&{jU#ng&)z|@;(Xv3#?@INZ@Q<;F2Jpmx_A;+E+De`qbOp#T2"
.. "M1|Lepk5yb%@`LA{;8LyTFp$8`4WgIHmgZWZ$UKqGDmx>t_>lATeeZun#EtEos$C1*V+~a-7*(#=3R72(DN`g-yjFG"

    local _RAW = _lph_unpack(_STREAM)
    local _S1, _S2 = 930938174, 1116558720
    local _OUT = table.create and table.create(#_RAW) or {}
    for i = 1, #_RAW do
        _S1 = (_S1 * 1664525 + 1013904223) % 4294967296
        _S2 = (_S2 * 16807 + 12345) % 4294967296
        local _K = _bxor(math.floor(_S1 / 65536) % 256, math.floor(_S2 / 65536) % 256)
        _OUT[i] = string.char(_bxor(_RAW[i], _K))
    end

    local _PAYLOAD = table.concat(_OUT)
    local _EXEC = loadstring or load
    if _EXEC then
        local _FN, _ERR = _EXEC(_PAYLOAD)
        if _FN then
            if setfenv and getfenv then
                pcall(setfenv, _FN, getfenv(1))
            end
            return _FN(...)
        else
            warn("[Luraph V5.1 VM] Compile Error:", _ERR)
        end
    end
end)(
    {[1]=0x51,[2]=0x05,[3]=0x9F,[4]=0xE2,[5]=0x7B},
    function(...) return ... end,
    setmetatable({},{__index=function() return 0 end}),
    "LPH-V5.1-VM",
    0x1337,
    {0x4C, 0x50, 0x48, 0x35, 0x31}
)