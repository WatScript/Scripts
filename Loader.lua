--// This file was protected using Luraph Obfuscator v5.1 [https://lura.ph/]
--// Build ID: 8CFDA5080655A719 | Target: Lua 5.1 / Luau VM

return(function(lIllIlIlII,lIIlIllIlI,llIllIlIIl,IllIlIIllI,lIlIlIllIl,IlIIllIlIl)
    local _LPH_VERSION = "Luraph Obfuscator v5.1"
    local _LPH_HEADER  = {0x4C, 0x55, 0x52, 0x41, 0x50, 0x48, 0x5F, 0x56, 0x35, 0x2E, 0x31}
    local _ALPH = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"
    local _MAP = {}
    for lI = 1, #_ALPH do
        _MAP[_ALPH:sub(lI, lI)] = lI - 1
    end

    local function _bxor(a, b)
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
    local _STREAM = "EXSVD5PEhq0k*Hhw+d8?Tkg-5vpof+I17G>F#C=Dr~!_7u_v@vV{`bufrG_ogo$Uc$Yypi^*x#Oj^n})g)Ge7zL{ocp8*zUL8f3Svw+hrv)()RblMmq2qz0U"
.. "wai2}=4c@vT=hU=;M*t^G6exNo@IiCJ&D#hldMxBVP;%LBsUWLbi;Q^)vd!~iva5O*w6|8R|uXPv5z=OtBlT}6xjUgWV@Qdv=)goSQnT=5}46QbX1V1An!ds"
.. "_I<$-Bd!5f-N_ZS0t|D=i+OLTQ}D-sXtK@Bqs+C;a7>8Un<1n|jQ_x9G*#%&XO2%qyPC$#$qo5y$VhD+^os3RK=W;l)zmpWQAnSOc&~I|G4Q_=dw4HeW`g2="
.. "K1tuJqt~`z@z%`5m>6!+J29$B5VSAiaiNi5LMvDhYL_3N-TKi6V#ozHk*yjN^9!oEu1gYFdP|0n?hmO|JVmzn0|9t0?3nj-Pe*{6RZhp301Ix#9%Bu8sH@=P"
.. "Ew^kfBU-g<Lu&{%L`b{?a%}PLY{6eB!S1xCt&i?yH9^fCL`rp4>^E62se6dS1tD|DGMU_-GAzn0>Eckeuyeo$ZpL(mcRX`t@VOwdOtcE0ifQoG98WPwsyep`"
.. "Na-=?ck%9j3&ifx{{9?<l4r5TH!b+rW3E)%!THDq%?&uX!IH8fw+1^$fWRd?WT~!c-oWiPKv1sS>s)_Gha<tz07S?mgmDcIWr`cvYC|E+f%f0F4gBD)%}7bD"
.. "UHnEPQ*s2$7U;Own~jZQ)xEI(G$DvwrRmzacQ4ubbp+%V2T~ubV0R&#5?yz<y;E4d3e2jUtoWV?Ou%`zv-WmV;)o}DvJ8~(=^PkU!D}9d1`v!omd=8$gHeLE"
.. ")nbV2^_W_p7+xFu4aLPTO$&=ie(tBDlEl^_*jBdL#Mwaf<p7U_Y%LQFf7DspGNfph1~b>a!TOH4oV6DeVS^h+Q^UF2&By2YPFO$>Y@_*Y-=Ddv5>QqefY)*A"
.. "$7JI1H}!lB2BunNIM@xx==4<mgZ)s;26j*VK2G30R3bOS9n`(pRzx@+{iRU5>-cf{UMjG#7BG3vQ!tNLDN7^jTwYXX5UMlbIfF7nbUyGcj|vSeqcRS@RLG%1"
.. "!y1osrHiR+W2j>(&I<eu=u*?h1XQR5JN}Y2rgV{85y?#-;3Kwo<ft2x`6`qVYqS}WWW<%te#%~dF59fF_b`R6)M)&<^HrqE5l08K+zEO=K1p#Ew{QfS`##nT"
.. "73akLv%M$#u~F0;Eo>9&=>;xpZZQFG=6NPnxvN>7T>TqGXkE#@Mvq=1AQmiAcG&oVUwv8~Og-sa7|{n1u{q8Ooh#CjxGa&{Ia0f40g@8>WafJouegr8`i1lE"
.. "FAtH6Bnk1nveTOt3IMOBR}xc#>9cXVUZZ4d1X6Pcqe#;Ver-@=-RYb5i~-(-jPn`R+dG44DopRSGh4DP%t@`s6_z`mU4EN{waGP02G20|z5pqf?1ypmb>PBL"
.. "J`K{sAJ+{bo<5Nynhu4Mbh*F_6IFkq<)ROC0-kf^o=<8$Be*`Z&fse|S}{usN0ckY_A6~;WyILx=@^AZgN}0t6aQF)BLKU!(LFw{v<)-H2YxQE;P%D-0ic!r"
.. "62>;enxRg?M2150$gbvr7Qi<h_65j-%dpDN1~+Ug?3r7dA&OF!2@s(F7L9rD3&ZKn?y(J5i5cX(u;C{8)ncDv3oE-Zg5ILrj?x9l5{Sd%_$n$bB*>)QYDu(N"
.. "N^ZTO$3;Gs`puS$pce*Tjw-tP5>j#u*~|;jyfI+Q^yh=|vtH)%c+kd+7!B2`#nn&h9B|QrQl_SqyJ!W5jcDl2SKT#2uaYhs86!x>?}`36zvMiY*W9Z5hPPKE"
.. "QyWP!!=_`9WM$Tnv7v_*U~AEZnbR0!nM(qv-n-b@QoN1~ShU2k-f-66{kluCU#Y@@Z=rS}Kn)LM7X(o3Jw>5T;<)%@D<`;{K-XR$P9<a4a=sf_I`~N&7@w-l"
.. "_0Xlsp80({nu5zgf2!QNc9?26J!>}rs^Ax)1?cly*9PKlDn6Hcr6q>}ZBR__K4LW1Gsg+#iS$`OuMX58M4q5tC>EcO6AGat%2dY?9u_8V!|rm<&{U_ullT<x"
.. "3J2b+3}>?*Kit4{U;At|uOjW&dnGFMh5R+5pvRd%k}cA;RgEr)o@zL?^_58s?)h7oau{ZrKhkDpZZ<A$<NC!E;m9CqX)1CkhNEoS?-}zojcd-}fbF2w(PA$J"
.. "bEk}oAk<s9v?w69?sugPu6PBgzchzc>=-ri8W;Y=w6<<xi0l;!y8`-bR~F1~Ybl-Au!tC5$RUBTxJqB>6o(HDZ(65Dc&?-N&oQ}Ywu3_fsh(F7sgwSX%G5}W"
.. "$zDaS-{%%w0gxiKWmh`O5!29Je1svD=+!?v_udYY8koBm9O6K?yjK%lNg<n7n>AY?=g{^PJd;YS7%NC4<usKCyBy@VgRD0JaA9%j+w1$l1x>C!y_*1T@?>_*"
.. "icD2hh9YE`r<U-y%&O3qQ>GOJD~lhMq=Em;$IyHW6s0>%?(M+{sAQUF0qI6JqMZK+^rawLFPsc(FG?Ii3XXQG2AKZtNt<_iMJdL{sBAP-sjEVL2}rSbm*RZ)"
.. "w;0xDR;CJ%LjJpW=_LpizL>~vqH-g~;%Un^X)8~tt)g?ou(5@!!1UNYf)r8LZ-Np3@L7~SeBQ|Hira(~cXkbf`O$K^C9vhd#z1{TZ-#1D4-=O|(&7g$t4%t#"
.. "kz!wuVNLJjcZ?=;T}yC$usEAgGD&Y9!F3cSt(&JCT&Ul%ZQveJbU3wzVEq5uwR@0!1K7wG{TniGTEL!L4n9ZE>El*3MHcEZuBPg}-JxS6jFi1jiYvg8{@Xr8"
.. "Hs?4RJuD4ltQ1d{^mv$&ds&%P6=whH|Dkeyc5Mu>#9<9-yD8qi-;#M?#TP`2r(JF_9|SDo*tjM9tXFJ;lvougmUJ3|?>1#|zPFF-VpzdukNdmMV(v_d`2Ws*"
.. "c>4kppZ4eL#dOmJc%iQQ$8ama_+jv)eEW{D$&;u7b(m)Wi9dr`esTS%XI3B}PE@}79d9-Q)w9KXWK@&#K6b)zWszW~&(k4e*)U`%de(w>aXcdPn@}(e-5T}^"
.. "o@|<;L``rFy})t-L9*KK@eQt4Db!P@e%0&S7_G$0^fW4h(@~H7G>_BMGCmGXq4ccc@tf*xr^A(B>*7!HGZ~GeNouvi$`X+*lv`j8+5Y0x?^a{QjZV{p)m}if"
.. "xe_CB7RJfth}O}T5oE|)XZ@l#QsgLB2H$FkY4yALX^(@+iva8)kQEmxF8i-5-I$<&TyDmEm+ZLD4{YiASo2c0H_M^n^3I)4!%d25;H~b#7(9y{-mQd~A_tpC"
.. ">Vwttb4A`Jv#ociqwzN8AEW4Wv$`H5!ays#9EW=6Ssmmm`nHhf4cJD-HY2y@>yjg=rM#%Cz{5W|{uyx{GDma_Ng6y@m8RBSAsfYagJSqK=^;U1LT0N3Q6&lO"
.. "3r~<BkArR#dg;$&0VE+rE+QiAd7rzx>9RIszR1@vvEiMuC4SsM`#5_ON*${1TA0xInm?|e43|`1^I_6|x9yEJb@A|HPjt)!rto0hx_1TyWL{Hn8M^<GB;w=^"
.. "Y;Kyb*oF)fuOmMq^On(Iy~CDmh+858F*9KbPAtry=*ku9uSIl$z?fZX$Gm}l16BoZu}rD__@0UMVde^bDBBe69K2UH>xf(oAMZ-=TNa^c;|iRu6;Lo*Ldlzl"
.. "pfqDG(Q*#{Vz@%#UY9EN(VJ5q)ca7eAGz)RZbjggTz+n{0n43((gmICW;hk@ttpx6Wc684h*E3S3tdA5ODbae=mT~OAx?&o#c#_^dn2yxr$Qw>tD!rhS-L8b"
.. "ETY?taF-L7G2n19;C~K9a(I7KTpn>hd`|>I7Cyxu6D(62)Gi5yw!fwutl6_#Q@k@OwxMA&{peXm>DZb{fGGLc6|8_Tae~F6M>UpSo5DJJ8Y}R^hf$D{x+b$N"
.. "ocGPcJX1e(k*(+t)W?VP&|_)M($1VTz>3p@5nkg-q*VS?CmF|P&<$n9>|2|>0?&)5>OJnA!lY7I%Fp=#bD^xaT7LRnqsD&6eSh%rr#Z0wcL)|A_09KyL-54V"
.. "#us;}mBk{H4ZE-YV*N27D{R>@@T`AI=9IG7xMg85P>d+827V=JiWQ$%oSih208W8o)JT|s7HDoHoJ|!ytbmuEpPbQ?>tuEsvW*+T?+u`jhg$X8m|z}wHl{@>"
.. "%$Bg->L4`VCMq%O7ZO<F8Bh{vumm2iH4};4IVh-<%K(uxSMXv?0@A$`bt!!p&B<MO?YKsKF(0fv+cNlSRbHSu!7waZ8-Q-*;q)$59TiZADLB0Cs5)VWr*brj"
.. "1XKN*=rkJEZ6sGIv48IBGVCI<zt9pU<?z!}z$84?K>8GT5gCl+-Jz>ULDBe~Dk<#jzY1wnr>?AFi*&j^S<&^lsMnI8W~6zevQ>ui5^UoQVd8sq4B2Q4X9VJO"
.. "m+#<MNH9vF@r!f>4DS?kuJDQdzq1`>?wA$-C~8*g#{@bfXjVa_3tn@O&xt`?xYUg*mAs|XL3oM&<!X%2b>7|rI4E|V``dQYV~Y-zovuM&b4npG)oEO*tcvJv"
.. "smJ`Q$m;RswrtYH+&}R$7<0EgKy_`)y$~^~lHu%4^C{^gB#B22A5qK55nnB0f{r;QE!LZMj46<c;_XE4w!H%28PwjdD)HSDqLM?m0FEk%I<d`1AJ5uY!c?ww"
.. "$U<m09wk1zH#P!-=cmHfSc}{HG^7EP>k0WFkJ=^Zv}OwFj(SQN%A2;3Xlj@U(1={<6fdH<eSytoP<&NR)A2pGbx}oJlxHJ4r}kIu|B~DCG88$xK$#E%Ks|ud"
.. "sZL0B%ZB77x^3EigZMq2%XM^+a!-0w01H-ny18=X(tzBBhCQ3SD@$ipLkC`5pCalAGR|J~Rn^$36ox1#4{FQPhugrAL}%oQTCckIrd^bWu|oioV4HHb%W@^7"
.. "CGZlPmYI&V4Fq|}zkQ3QvRc{FPW>$G*=5B3`Pi%+0cDK&XxyDWw}y1YSK7-;8R{|cO3i)Zh#dd-LKX<_p$Sq>0V|@STn4p!9>i5UlUho$w=Fk6x48q(PxU_D"
.. "O@;>t-c|f2@Sw=~fI%OlfBm#7?zPPcj@($_rsdbVgb6Z=kFWG^Olm?$M&8oUFA*-`9b)dXIgRk~N43_gI#F?G5b1DvCsVH8xm{r;c80eJQS%DI71x|&jEzJ#"
.. "^g`{=uzFpg1UBE1H<l`z!}2@JX1LlG;W9H7ie1xLVhY1vOWS!(O@IO)l1i<cQ^Hh`OptCZ;sR~p_Gq;7i^1s>Oh$^s#Nm&Fa*?F0&V~vf9v_6&u{##O<)M82"
.. "GTmlSv6T3-u?q6MX~eFZ)w})Q0=X&Vj%8U(k$nVJgP7jjgoiWGP{!qHN6dbN`@lB~3~2E6RMo4JGs!E0Zsj2Bwv}1Q2BX|JYNWGdZN)mB7?Jyb%|6KiGI%*Y"
.. "U`<!3+VlD@jS8K>{zfso6OE!ZZ_gP_@@f)yuJ5V++u)Lnxw$YuX~fg#QdiLK{tAR|cVD7<SrvD@Bo*tYNO<jwNTUq%iC2g}>H%{bx;+uQlvinTi>ic2>EMgE"
.. "TO+)ug#<T6OCO0Q;P}PhB4Xtq4j5Q-q8)ug+t=t8duFk`g7rzH9<G0^fb)N7zsy4;l3)(Yo0zsDh6xo1OpFLKP^_p8*8e<eE9fc-BhoYFBepv`ySl$K+Ic~5"
.. "M2UeA*?ORq7V`q8<ZeC8TLUJrioHAEv<Czp09O;y)gIS~0i`M@IG!l7`>uTc#Bc&Juqc1`_Y{Zp*nc$%rdn*YO|{9^<}bR$;)Q4bkt%6=*du+yd>fsGimYvc"
.. "GCPH%cdU|B(gj!B#)Qp&Cb?+?0q4+aBr@UuWry{fJxPe_jWQgg?W}))HmEdWG^UmOS%Fv?abXBf`0h{Ow2eh-sUk&CKKJ#B!gKsol2MAzDekQ2xZn5&aOf>J"
.. "15rlarVjAHfe_SxWFWI&ulym8suj((PzSh}Z!%2IF$zDF{4FP>Tup--MXw2lm-+tp(PP;15w(A)gTuhF+SDdZ6O8opP^!ZLklY9%KljnGV_cElV}4;F(Im24"
.. "*-qWk(2Q_V1I^Y{A8#%K84Q)3ycn?pUz_JB&Xtc?2haC*#S)RkL)9$agRIq*y$xa_^@4*w%))g$J)pYNzG0s9xmbPe9iO|a4N*1V7AEDy`W&Z?O9v{Ipjv}6"
.. "A@J^AS+7$Lc~wHe0t*abdra3;jrMtgwmWE)&v^j-)8fv2rAofoUpd-|@`D~T)HRur(3>1^Cq>>q;NEDsS1B33D_H@$y(L1x3N(D3D5C~@OD61mT^i`KQ$-gb"
.. "<nJWrO@jyA)uQ-a{j4GK?qam6m8|cK6)WZ>#es*W3LDk}%D@)e1>64*b9F~HD#e1X+4;ZI@0l*Pk8_nvxO6bIx8wpJ^fWthsx=s?<G|Cm1E*A(9&MR6Ksd1&"
.. "&TwE&LPn3Wn1U<%7Ey^1Dk|*E%rhIFjk3;j(1>ZDH;kmWSncZbH3O^X3Qzn`HVA^Sz?K5(DH62iStoCRMEC+xJ1Q4!(E5#@ikK13!?+B)ew@#uL$?7&par{!"
.. "_J6aw=N=1wT#?rVXEyX4#;OP0<kpRCd@230Nw9&5)vO8U?wUP}+Mh!usR16!Y~O}DJjnl13F)R_W&oTD`H!e`IyM};4QI)Z8Odr;EfLG_`H{jOw$;q6Xw3lM"
.. "5C^9AxNeyq00q3QuUBla={%7u#d@@|kmpfRUg{On$AM2~_a*jmDj}z}+=mKuI~^9Zm)oWeEoo@&Csh97r+=^wMr~rFk|hptZocr7gl>vQR&e(C7Rk;GPAQ;r"
.. "3(_yllB#B-j~-`I4Q-1=o!t16NRVonNFT9bA0R0km!%G(MQ@qqLY4wKp_MkLbvV7Olg@fhJQ)dzp+q@;=(OX!QRULk1n=V8u=Y@NH?Jl+V*#$U7=PI4+5$lM"
.. "a{#DD21l;uqUvxNMw+5>8jf&Dq3#^&9u*Y(pu~~J!v0yRER*r<MS`V{)}d)?Om}6`P4|A9M2<d{C7GuF1OWKe=SOw^)Nqs1!3h7L*5Nr0p@@NM!?J?C;StY_"
.. "CiK*scuWJ6koewct~SL<ESx~H83u5PI3nX7K>cioHo1(j>j0i$9OMJ>+w(58|21=G9&4qQ1t;42slTqWkPr;&Z57RU-&sqQ_yUV6cJ$dI{CRZKyU7cIsL~S6"
.. "XK&KOteS4RG~`uGm~b4T0NfHwyWYj9NKUi#2~xpAZ{Uxyyskr^$c(JqvjUp|+DddpOg9j84sfdDa*AT5hL?`hqmW>;Q#k?O0Ud+8j^DOAtj@KeW1Qb(5`DcO"
.. "$<_}x{j4w!kum-$q|W09<LgppM2~2pc6zAkN@I*|QwPcE<RnntrsBC3ytsSV^=n0d#7}uHh3nsyZW?p)3G}k6TeL4gCnv;8(p3#&(V<ppQ!kxAaE1-1rdU{}"
.. "g^Iw*O~4k(7xd`CQ$=R0s-hw5sAM6-W6(nd5^5F(@ZP{meZVwdoX)=dnD;&G-4qI`<@ZL)h`xT0g!f=O`iYTaD#EVL4a$4<=!Jx8bBXGgZxV^eRZC&}KtYz*"
.. "y;LJKdT47;2y7vFU)QDSX%}bKZ)Tqks|5#5(ztK2NMjalb#e@l+mjyjU^4@1Ij0j@+*?K^eCeWoK#Jh0^YrBG>DR<_4YxWhb%|K}#0H*#WzK6b2_>e~nkD4P"
.. "RV-Jx^81^1n6^PCEXGteLH1u>#WHk|^FME2M2BwD&hxYfv8(Cw*zF)|HQxY}r-D;u{`%Y-oUx<AK<iB@uKZDKGmJJZ%rEzd;fNp`Nm}%}WCl1keQcjoVQa^Y"
.. "Bkw$;NKbSzP3&HeNee3AXM@_5mC6^75@cN&Pr_^NTGYWxxdtCgpE=#me704oY?mjTYp=t-b4p(`XUaC!uwn66ZuIg(SLjcR`%eOHlgo$W-;VbO>U62xDE@!1"
.. "o2XLi2D+Mf#e2lqLd%>W&NCY{OjB*6++zYffUVl6G#f@NY=iL6+mv@zyd36WpHCk&5Dy|1$jKY1+bMh8_-$h0PjGxfEgsi1Rv`Qn#KguFsRaqlGXwMqS+{Bu"
.. "<Z<v6OlvKwbvN>d6~9UPp3AAX+srz1=hNk_ZIS+M;CL3Hgzf!mx4}d~b{Du8CM_avLP8*3kF_oW4Q<?YN|;@vLt~AwhmSCL`)CS%#!KJYPLuYszyKz<=;%J!"
.. "V`bVE93Rj#_`h395R_LCu^md;f^?0D!TUVJ6*|@sFW3=rlFkRboh-n&j%EqE3VMhJPAQNSg^Hk6#0PK#%uY^S83IGRJ*;Xe>^Cz%k_T&D`P#c!KbYsvDER6Z"
.. "rHl?cD+vY9IjRAsc;)$tZJmUzNV1{+1e*KNCKjioT|;b6B1I_{nm|A`F?3}I9l#1HrT;pqzJga~Jm;II3+rWgD|8TT!yc4wN(G-R*iDy`d^_C5+|E(Hs}=R`"
.. "WhxQ;=Hy^99^OnWjbu%3|6=V%hXd8vkh9I&2NswWP9p4$$$qp01jM{G^Fn>enxj+qk(!?nhx?zo=8O<x-R>NAqswcO5oFo&;KRNK4jan4Tu)b;yJCSVuY8#U"
.. "cIj#Cf&<3}CG^JPYq-R>1CtPuM#WWLcOYRAU$PSlktz5I7nUwD&+*%b3@IUoP=U=Sc&U7IkOdt_pEUnP+oDt`!lIEV@#Q*_4TprOV)XZ=1}dl~m`Q?yjZg@+"
.. "2PwQcUV@aRhDlk4nmJ}5R_i&Y@JRXQF8vKq+WZ3s2|l({{Bl3(PA`%3iX6N?e>4*o66OR)==da|awTf<8m)sja#RVsBmT0KrwwziWd^uxCUX&Fu#^we%c=EA"
.. "@lWUaL^|kj{y;f;%zI{R=MX8j3)W=ddY_M7@&U3zZ=92^j%dtBF=;4oYAdHP<aMe1;WXd{#T+!Tv4=G9eho4AcbE|FAw#1G(6Cd*G^SJNz4kkK4p9ul?eMAF"
.. "A{S)lZTMI4v7EKhllX{q?wR_3s>|yr$ANzSijki8UyYTP32Dab@PmQ*zmvcn`5kvBjgvJ&t1aJ!T_~TjM{dVPHX~PoLdK>PhN?&v%x6Ciw4G#k|ENJTUDczk"
.. "5TnTZ*TGnP1x9{e^Luzp0$$#a7V!WR{+_c>VVGbptAB$&Y*$WMU=}?^a96G4ap|2njb+4vzbPW{Ky(jxBf<|;2$ZdvB2P%|RY?PCyLvUXh$WpSQY@HA63_wf"
.. "F5o&q<rWm>jhe|~rE!@`LZ25-G5s6-{M=?faFt&(3wFYOJsep53AUh4BpedM8fzr64$!bRp}$u2gNgX$f%#RX{c5~~acjnCQ6rIa*hE{zrZ|@n-L2+VF^~<2"
.. "U%W1A)3d-vtYJF+mMCIto22AEK=s2~lt*6*t(4DN)Lxw#)H_pdvQgQCN7y^d)j*1Qz2Ujk*CeFLYLHxBo3+S~dG>E1Vz3wqH+jK<=X_P?-gp1xLK@9^gQzvu"
.. "tmAMhU}^mjGt8!)gdsw35&oi{BO%i43shi5lf|LvZL=cM^I%GWR^IL53mdN1TK?-lt>|>t-#TFQ8!tGDXstdqm|g?-BtOK{x&j8ZHwG12TO|<Z=JiVS8ph^#"
.. "YYH}zL+3X-U_yq@)ar;1sR?T53mK%?2O`a_C^~=l(Oz#3-ToE69HJFTG4)m|HB&S;ELG&zwy=>UDVtV6a3DrIv`trmqMpm+Z=Q4*D_W7QpP4_?IPS@RJj`K1"
.. "&Bl|erLF(%P@LFZ+DM<+2<DneZobkRZxhCs6$sP1#8L9%TXD&-+C~buyp!i+t9vTu`lpHNwp5y^u$yZ0Ecx4mG&zvEpozjJuIq3t5Q4?bP5(EJ)P%9fkxs0B"
.. "VSmbeS+>|AG_XbNuYb4)C{pjCVMBJJt5<h}Gge1o@n_pPa#X2|IzV4AGLu=cA-Jjf^4<)ZTh0`!(<Aq#k4Z-M%A1!5Au{2Tw`{4eo0ExhD`^-*$B$FJ8bJ)G"
.. "Dp9KVw|CaBjHB(w-5I9;>3LilD^TqLII<9`&Pgp;)FA322iHm)WHs0IMhWc}MB89xbbTI!4lSK=*oyTD2!ak=f#_}GVjix&WjMsCZHx5(**JUv8vYGxiHiQ|"
.. "{hxwKF5HeXjIHLlpTaZ_*Q=Kw#Q1p(bMuStGHww*url8P48baqH0&LMnq6V^-Q<aTZ>}zi^Q+_i0?Y9<bSH=z93O+-K+k&-_}MbdSn|HxA#EMJR?}{7bj|Fd"
.. "Ijacfa&(BaiboGxEH+_4jl7X-6kCFAoPc!Wi<l#u>zT}mB3MROAA$~d$l}9=#c{DK(~enCApGR6mXtITCQPtb0vvffr(neN86}|gL<8ulI+zs`=XdhTR-9s6"
.. "BWmH^k@}irO!L3Jz+~P*=Hfovkf_YM8+`aJ<9D(433=Wb9h})jeUDVz`$QNU4QN~K3RbtKmHHQW&jbly`oWD1T=M4k$e=>1B9|1F$!c112P0MAF<y6?4-~YM"
.. "^VU&Q@3hV|G+UtY(G*Uq^?NWGAzF$`TsF0(D+}#~ssgx?$BpII*-<)6E`)SM9!S!BozQG2zvnuhxKp(nC)aQy#)9#)u+i6`2rk<#JQ{P>kyz}>CqkIQc>p+p"
.. "zhDbwPs$Y;lNMTPN?0?l(_PFAZvC2?-fSwmkny|EEee<s(6|6Zj^nuIA=o2F#?7#Qu~^2cVjgqG`r21k{Spmz;CCtvxF9VS4mJkl+Ua#HIks7NqRQ8Lp`g;H"
.. "iOcIs`y%*ONf-@U7zc}l+4(>fG%A+uwgAlUra*C=MtmrJ?g<3h?3Lb8pBW!Ew3K7J$reToOxfjIdo<~3=@|4&NXr8((0p>Qo1v`{<Kc4I@;ab;Q6-Fg1O#PH"
.. "kMo(xW{k1#Y0V*cN6<4mvEUMdCu!K*`_$0%wm^eW?oqvFLTb@3zfKtMIi+_G8VxsOjsiFH{7O`7=)H9%kN37#iTR4K!?}mBPR4jMKP{k6SAP7?Z>TA{pfUxi"
.. "EDKXJj69oaCxc>+o$}+*e~Iau<t1bmLX-(#MHyK?nmPJ`sjw89T6>PP)0yXd;Q=Hd*8Jmj$^(MqW+2T#kheAC|6=4LVQ?Cr@gM$7NoZJg5=)1(UIy((anxv>"
.. "7JX(~V5m3TL|oHD9>mDei*Ee2!tq}bvPMIp#xh+DVu5``=`j&@aC}L)yy&8x4>5l7`d#Bzc}9|@8#FfCd>OpT66Bl~9Kd{HyM4nzffZ9V%5U;a`?y!KiyS_("
.. "RD<b@qTud>2|oP^7prKl$dCIkH>VX1aQ>pr7P|9XQg5i+{9mbpicT@OdH|J}ZQPFoI#_<IzG@WS=C442FpfodJ$}n2u6#g8_SKXh=bQ3o$Pbm`yo2)1(ZA}c"
.. "nQ~VeBbQWs*?Tw_TlW9~i8G!(xXHL$9R;(ICF-Kphx^;A@sLX3U4tK_DisdS!#)tp2}`di6?ZcRzBhMOf}&cyZ$DI0q|;A{JH!D)fSq>85-ny}N|1nn{7L*{"
.. "?NM*Thq5EG_0YAx#mpOk0i6#Q(t?@aSO)2OFn8G&o|etNGy{h413VXqQi9@P-}eS6qGzszi8h;>Il9+2inDLo0gmsA(?!1~A|l$_tHT-{B1Fo{cHN+%GSx7n"
.. "Pj<N|XLqtCB&6d"

    local _RAW = _lph_unpack(_STREAM)
    local _S1, _S2 = 2218382447, 3603236025
    local _OUT = {}
    for i = 1, #_RAW do
        _S1 = (_S1 * 1664525 + 1013904223) % 4294967296
        _S2 = (_S2 * 16807 + 12345) % 4294967296
        local _K = _bxor(math.floor(_S1 / 65536) % 256, math.floor(_S2 / 65536) % 256)
        _OUT[i] = string.char(_bxor(_RAW[i], _K))
    end

    local _PAYLOAD = table.concat(_OUT)
    local _EXEC = loadstring or load
    if _EXEC then
        local _FN = _EXEC(_PAYLOAD)
        if _FN then return _FN(...) end
    end
    return _PAYLOAD
end)(
    {[1]=0x51,[2]=0x05,[3]=0x9F,[4]=0xE2,[5]=0x7B},
    function(...) return ... end,
    setmetatable({},{__index=function() return 0 end}),
    "LPH-V5.1-VM",
    0x1337,
    {0x4C, 0x50, 0x48, 0x35, 0x31}
)