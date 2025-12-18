#!/bin/bash
# simple-1c-setup.sh
# Просто создаем пользователей и даем права группе

echo "=== ПРОСТОЙ СКРИПТ СОЗДАНИЯ ПОЛЬЗОВАТЕЛЕЙ 1С ==="

# Проверяем root
if [[ $EUID -ne 0 ]]; then
   echo "Запустите с sudo!"
   exit 1
fi

# 1. Создаем группу
echo "1. Создаем группу '1c-users'..."
groupadd 1c-users 2>/dev/null || echo "Группа уже есть"

# 2. Создаем пользователей (первые 5 как пример)
echo "2. Создаем пользователей..."

# Функция создания
create_user() {
    local login="$1"
    local password="$2"
    local full_name="$3"
    
    if id "$login" &>/dev/null; then
        echo "  $login: уже есть, обновляем пароль"
        echo "$login:$password" | chpasswd
    else
        useradd -m -s /bin/bash -c "$full_name" -G 1c-users "$login"
        echo "$login:$password" | chpasswd
        echo "  $login: создан"
    fi
}

# Пользователи
# 1
create_user "abrazumovaev" "7t#-R4WJ" "Абразумова Елена Владимировна"

# 2
create_user "abramychevams" "X_tFe%R8" "Абрамычева Марина Сергеевна"

# 3
create_user "averianovaav" "-7aV%Jp+" "Аверьянова Александра Витальевна"

# 4
create_user "ageenkoti" "Gt_Z4%aB" "Агеенко Тамара Юрьевна"

# 5
create_user "azharenkovav" "B@@-Au)3" "Ажарёнков Алексей Владимирович"

# 6
create_user "aleksandrovsa" "3xnZ-w\$U" "Александров Сергей Андреевич"

# 7
create_user "alekseevaen" "EJ4-+aBX" "Алексеева Елена Николаевна"

# 8
create_user "andreevae" "-c#fUmZ9" "Андреев Андрей Евгеньевич"

# 9
create_user "andrianovank" "(7gX8b-v" "Андрианова Наталия Константиновна"

# 10
create_user "anikinamv" "WA-9hX()" "Аникина Мария Вадимовна"

# 11
create_user "antonovass" "-Ymz2~g^" "Антонова Светлана Сергеевна"

# 12
create_user "antoshkinaem" "Z^vUZ6Y_" "Антошкина Елена Михайловна"

# 13
create_user "arkhipovaoa" "Z-RHqQ2+" "Архипова Ольга Алексеевна"

# 14
create_user "babenkoia" "ijmD7+y-" "Бабенко Ираида Алексеевна"

# 15
create_user "babushkinati" "J7*-N#8d" "Бабушкина Татьяна Юрьевна"

# 16
create_user "balakirevvv" "f~Zy@(-3" "Балакирев Владимир Владелинович"

# 17
create_user "balandinms" "-8*~nwG!" "Баландин Максим Сергеевич"

# 18
create_user "baranovavn" "-PR(6mjA" "Баранова Валентина Николаевна"

# 19
create_user "baranovaev" "Jt-2^a3D" "Баранова Елена Владимировна"

# 20
create_user "basaikhinana" "m_2i@unU" "Басайхина Надежда Александровна"

# 21
create_user "belovaoa" "6J-F)NuH" "Белова Ольга Александровна"

# 22
create_user "berezhnaiais" "_F#8$ygB" "Бережная Юлия Сергеевна"

# 23
create_user "berezinali" "6(euVDa_" "Березина Любовь Юрьевна"

# 24
create_user "bikmetovaem" "PTJ_$U3r" "Бикметова Елизавета Михайловна"

# 25
create_user "bogatkovaen" "*3BJ*_tW" "Богаткова Елена Николаевна"

# 26
create_user "bogachevati" "h_6(rTYQ" "Богачева Татьяна Юрьевна"

# 27
create_user "bogdanovaoa" "zu$P_7G)" "Богданова Ольга Александровна"

# 28
create_user "borzovana" "-b-NCG4*" "Борзова Наталия Александровна"

# 29
create_user "botovaov" "*kcK4C*_" "Ботова Оксана Владимировна"

# 30
create_user "brantav" "Jbx@E-d9" "Брант Анжелла Владимировна"

# 31
create_user "bromotvv" "G-%rcNN6" "Бромот Вероника Валерьевна"

# 32
create_user "buzniana" "h)_KZF6Z" "Бузня Наталья Александровна"

# 33
create_user "bulyginaen" ")~_P9+qZ" "Булыгина Елена Николаевна"

# 34
create_user "bursinaav" "6u$__HKa" "Бурсина Анастасия Валентиновна"

# 35
create_user "bykovaiv" "3$!Y4xE_" "Быкова Яна Викторовна"

# 36
create_user "varentsovpp" "!GJt-6px" "Варенцов Павел Павлович"

# 37
create_user "vasilinetsmi" "aKXr#6_a" "Василинец Мария Игоревна"

# 38
create_user "vasilevas" "nF_7a~hx" "Васильев Артем Сергеевич"

# 39
create_user "vasilevamn" "fz_F_)6J" "Васильева Мария Николаевна"

# 40
create_user "vasilchikovaea" "nkP8Q!Z-" "Васильчикова Елена Александровна"

# 41
create_user "verkhogliadovvv" "2)wW^_)h" "Верхоглядов Владимир Валентинович"

# 42
create_user "vekhterav" "hwMX(_6~" "Вехтер Анна Владимировна"

# 43
create_user "vinogradovavv" "x2-Y~e)7" "Виноградова Виктория Владимировна"

# 44
create_user "voinovaa" "_h9RgN@u" "Войнов Александр Алексеевич"

# 45
create_user "volkovaev" "2c_wdJ&M" "Волкова Евгения Владимировна"

# 46
create_user "volkovalv" "~L-giL7t" "Волкова Любовь Владимировна"

# 47
create_user "volkovasv" "6M)MF_r*" "Волкова Светлана Викторовна"

# 48
create_user "voroninasv" "u~pe9-Ah" "Воронина Светлана Викторовна"

# 49
create_user "gaevskiiii" "HQ73cx-%" "Гаевский Игорь Ярославович"

# 50
create_user "gapochkinaev" "8*j8Gw_r" "Гапочкина Евгения Владиславовна"

# 51
create_user "gasenmi" "2(EXuw-a" "Гасен Марина Юрьевна"

# 52
create_user "golubevama" "d-wUY7v^" "Голубева Марина Александровна"

# 53
create_user "gorokhovaia" "fRh!a4)_" "Горохова Ирина Александровна"

# 54
create_user "grekhovaav" "&6*PAe_p" "Грехова Антонина Владимировна"

# 55
create_user "grekhovaei" "-22mQG%r" "Грехова Екатерина Ивановна"

# 56
create_user "grigorevann" "8##_6QqZ" "Григорьева Наталия Николаевна"

# 57
create_user "griaznovank" "wir!^-6G" "Грязнова Надежда Константиновна"

# 58
create_user "gubanovsv" "PZ4Cgj%_" "Губанов Сергей Владимирович"

# 59
create_user "gubanovais" "7E&Kj_*u" "Губанова Ирина Сергеевна"

# 60
create_user "gusevaev" "-!7yG+2p" "Гусева Екатерина Витальевна"

# 61
create_user "gushchinalv" "7+tHc_uB" "Гущина Людмила Владимировна"

# 62
create_user "davydovana" "D~eEh7-k" "Давыдова Наталья Александровна"

# 63
create_user "danilinaom" "8X-i~6kG" "Данилина Оксана Михайловна"

# 64
create_user "danilovala" "-8tF(Gr^" "Данилова Любовь Александровна"

# 65
create_user "dezhkinaev" "3-kyMqN%" "Дежкина Евгения Вячеславовна"

# 66
create_user "delitsynaaa" "Knxi-6p#" "Делицына Анна Александровна"

# 67
create_user "denisovmi" "Nw6*u-Av" "Денисов Михаил Игоревич"

# 68
create_user "denisovata" "4L+_2kRX" "Денисова Татьяна Александровна"

# 69
create_user "domanovagv" "(C+7Ax-2" "Доманова Галина Васильевна"

# 70
create_user "drozdaa" "6ay_n$P^" "Дрозд Анастасия Алексеевна"

# 71
create_user "drozdovasv" "drP67$-K" "Дроздова Светлана Валентиновна"

# 72
create_user "diudiukinvv" "MRtz8-N!" "Дюдюкин Владислав Валерьевич"

# 73
create_user "erokhinka" "K4k+J_iX" "Ерохин Кирилл Алексеевич"

# 74
create_user "zheltukhinaps" "ty(-8BCF" "Желтухина Полина Сергеевна"

# 75
create_user "zadvornovala" "r_P^fi6u" "Задворнова Лидия Александровна"

# 76
create_user "zaprudnovaae" "+*VPt_N7" "Запруднова Анна Евгеньевна"

# 77
create_user "zelentsovka" "ixN-w*%8" "Зеленцов Кирилл Александрович"

# 78
create_user "zelentsovapp" "c^z_4R7*" "Зеленцова Полина Павловна"

# 79
create_user "zimnukhovaea" "_bu4W$EP" "Зимнухова Елена Авенировна"

# 80
create_user "zubeevaos" "9VNz-^tF" "Зубеева Ольга Сергеевна"

# 81
create_user "ivanovaa" "_jU-@Cp3" "Иванов Андрей Анатольевич"

# 82
create_user "ivanovanv" "ig7#4PW-" "Иванова Наталья Владимировна"

# 83
create_user "ignatevavv" "y6XJp-v+" "Игнатьева Валентина Вячеславовна"

# 84
create_user "ieromonakhovaka" "9cEz(_ep" "Иеромонахова Ксения Александровна"

# 85
create_user "iziumnikovaak" "Wh3U-iv$" "Изюмникова Анастасия Константиновна"

# 86
create_user "iziumnikovass" "_UFYf+8n" "Изюмникова Светлана Сергеевна"

# 87
create_user "isupovavv" "#^qN7a_A" "Исупова Виктория Витальевна"

# 88
create_user "kazadaevasn" "7_$ex+EC" "Казадаева Светлана Николаевна"

# 89
create_user "kamkosi" "u-Jmq#2@" "Камко Светлана Юрьевна"

# 90
create_user "karandashovpn" "W_jT7&6U" "Карандашов Павел Николаевич"

# 91
create_user "karateevaan" "8j-@jmAk" "Каратеева Александра Николаевна"

# 92
create_user "kardailskaiata" "^~w-T7_z" "Кардаильская Татьяна Александровна"

# 93
create_user "kardailskiiav" "qmA-e$a8" "Кардаильский Андрей Валентинович"

# 94
create_user "karelinnv" "bMB2)2_9" "Карелин Никита Валерьевич"

# 95
create_user "karulinann" "96)VJNi_" "Карулина Надежда Николаевна"

# 96
create_user "karginaes" "X_3i@w$M" "Карьгина Екатерина Сергеевна"

# 97
create_user "kasatkinaav" "Vf_y)G7-" "Касаткина Анастасия Васильевна"

# 98
create_user "katiushinaed" "3%xh-HC$" "Катюшина Екатерина Дмитриевна"

# 99
create_user "kiselevaiv" "^(-2iaWn" "Киселева Ирина Валентиновна"

# 100
create_user "kiselevapv" "ffV-j6@3" "Киселева Полина Владимировна"

# 101
create_user "kishchenkovaao" "i2RM&pe_" "Кищенкова Александра Олеговна"

# 102
create_user "klimovaev" ")U2-#h+T" "Климова Елена Вячеславовна"

# 103
create_user "klimovaiv" "Jx8c-6*P" "Климова Юлия Витальевна"

# 104
create_user "klinovapn" "f7pp_CL^" "Клинова Полина Николаевна"

# 105
create_user "kozlovaia" "_JL)*Ur7" "Козлова Ирина Алексеевна"

# 106
create_user "kozlovaiv" "EaZ3t_^k" "Козлова Ирина Викторовна"

# 107
create_user "kozlovamv" "a-^8ZEb!" "Козлова Марина Владимировна"

# 108
create_user "kozlovasv" "_i~7M^W#" "Козлова Светлана Витальевна"

# 109
create_user "kokliaginaop" "*_zDQ3PX" "Коклягина Ольга Павловна"

# 110
create_user "kokorkinais" "*Jf8JJt_" "Кокоркина Юлия Сергеевна"

# 111
create_user "kolkolovaos" "2H!F_&xh" "Колколова Ольга Сергеевна"

# 112
create_user "komlevaas" "CM@zP7-$" "Комлева Анастасия Сергеевна"

# 113
create_user "korabelnikovasn" "%tEpf_b6" "Корабельникова Светлана Николаевна"

# 114
create_user "korsunovams" "8&Uh_D+-" "Корсунова Марина Сергеевна"

# 115
create_user "korulinaav" "!L3)-At$" "Корулина Алёна Валерьевна"

# 116
create_user "korchevtsevda" "Kh_6c%!P" "Корчевцев Данил Алексеевич"

# 117
create_user "kostinanv" "KGPY6@-c" "Костина Наталья Владимировна"

# 118
create_user "kostylevama" "it2q)bP-" "Костылева Мария Анатольевна"

# 119
create_user "kotominais" "Z*@9c+_T" "Котомина Юлия Сергеевна"

# 120
create_user "koshkinaea" "vK#-&z&6" "Кошкина Елена Александровна"

# 121
create_user "krasnovav" "x-2Ui$P+" "Краснов Алексей Владимирович"

# 122
create_user "kruglovii" "+$d-)p6B" "Круглов Юрий Игоревич"

# 123
create_user "kruglovavg" "_cE^Uez6" "Круглова Валентина Геннадьевна"

# 124
create_user "kuvaevan" "3_dDQ47^" "Куваев Алексей Николаевич"

# 125
create_user "kudriavtsevaoa" "_~7hF+hi" "Кудрявцева Ольга Алексеевна"

# 126
create_user "kuzhelnaiaea" "-Nd9!Ufq" "Кужельная Елена Александровна"

# 127
create_user "kuznetsovms" "(_Wq3-Hk" "Кузнецов Максим Сергеевич"

# 128
create_user "kuznetsovavm" "-c2VjPj@" "Кузнецова Виктория Михайловна"

# 129
create_user "kuznetsovaea" "gnQ-9@t3" "Кузнецова Екатерина Александровна"

# 130
create_user "kuzminaiv" "Z4p-e)7(" "Кузьмина Ирина Викторовна"

# 131
create_user "kuzminaml" "-Nw8V@EG" "Кузьмина Марина Леонидовна"

# 132
create_user "kuzminaiv" "ENp6MT_#" "Кузьмина Юлия Вячеславовна"

# 133
create_user "kulikav" "Gm6@f-rn" "Кулик Алексей Валерьевич"

# 134
create_user "kucharinaee" "(_!N&v4L" "Кучарина Елена Евгеньевна"

# 135
create_user "lazarevaev" "j@-E6nqD" "Лазарева Елена Валерьевна"

# 136
create_user "lebedevaeg" "_U6~UaJj" "Лебедева Елена Григорьевна"

# 137
create_user "likhomanovanm" "a9wYnu~_" "Лихоманова Наталья Михайловна"

# 138
create_user "lozinskiiss" "twNM-#%6" "Лозинский Сергей Сергеевич"

# 139
create_user "lossa" "!EE4i_2&" "Лось Светлана Анатольевна"

# 140
create_user "lukinnk" "dD_#f6iL" "Лукин Николай Константинович"

# 141
create_user "lysenkovalv" "8-_U%Kkp" "Лысенкова Лариса Валерьевна"

# 142
create_user "liazginama" "JH(p-9)Y" "Лязгина Марина Александровна"

# 143
create_user "makarovvo" "Z_r4TM7*" "Макаров Вадим Олегович"

# 144
create_user "malenkinama" "M-*hp8JV" "Маленкина Марина Алексеевна"

# 145
create_user "malovov" "3^3Kknr_" "Малов Олег Валентинович"

# 146
create_user "malkovam" "~Zz_Dx&3" "Мальков Алексей Михайлович"

# 147
create_user "maliavkinais" "_&@8mDJd" "Малявкина Ирина Сергеевна"

# 148
create_user "mamatkazinaem" "LA-8@fcu" "Маматказина Эльвина Маратовна"

# 149
create_user "maslovma" "kjU7_(ga" "Маслов Михаил Александрович"

# 150
create_user "maslovagp" "J7Q)_n2N" "Маслова Галина Павловна"

# 151
create_user "maslovaus" "36T4t)_u" "Маслова Ульяна Сергеевна"

# 152
create_user "makhovanv" "2eetEW(-" "Махова Наталья Валерьевна"

# 153
create_user "melnikovata" "nX-b2!6F" "Мельникова Татьяна Александровна"

# 154
create_user "menshakovmv" "y*Pi-9u$" "Меньшаков Михаил Владимирович"

# 155
create_user "milovaei" "9~6ut_T7" "Милова Елена Юрьевна"

# 156
create_user "mishinaia" "_Zxnjf+8" "Мишина Ирина Александровна"

# 157
create_user "molenovaae" "&~%Z^y9-" "Молёнова Анита Евгеньевна"

# 158
create_user "morozovanf" "Xt_b3*$6" "Морозова Наталья Федоровна"

# 159
create_user "morozovaov" "-T$xxPR9" "Морозова Ольга Владимировна"

# 160
create_user "morozovauv" "x_i3qRC+" "Морозова Ульяна Витальевна"

# 161
create_user "murashovda" "wQ6PR!_7" "Мурашов Дмитрий Александрович"

# 162
create_user "miasnikovakn" "q^6kY_uF" "Мясникова Ксения Николаевна"

# 163
create_user "nesinatv" "_Gu6!PdP" "Несина Татьяна Валентиновна"

# 164
create_user "nikandrovaen" "uY@d(6U_" "Никандрова Екатерина Николаевна"

# 165
create_user "nishchetaei" "cc6E-A(d" "Нищета Елена Ивановна"

# 166
create_user "novikovane" "-t2#VxyJ" "Новикова Надежда Евгеньевна"

# 167
create_user "novikovaoa" "!@7d-nNr" "Новикова Ольга Анатольевна"

# 168
create_user "novozhilovaer" "Gg3~_)%F" "Новожилова Эльмира Радиковна"

# 169
create_user "obshivalovva" "T!W_iB9c" "Обшивалов Владимир Александрович"

# 170
create_user "ognevaea" "(%Egn-7e" "Огнёва Екатерина Анатольевна"

# 171
create_user "orlovdv" "wt-NP4~q" "Орлов Дмитрий Викторович"

# 172
create_user "orlovaad" "(krF4-Bz" "Орлова Анна Дмитриевна"

# 173
create_user "oshurkovaai" "yTg_@k2u" "Ошуркова Анна Яковлевна"

# 174
create_user "pavlovaks" "8rBA-D*c" "Павлова Кристина Сергеевна"

# 175
create_user "pavlovamv" "Yu_LTj9$" "Павлова Марина Валентиновна"

# 176
create_user "panikarovaaa" "Bd(q-6p4" "Паникарова Алёна Айратовна"

# 177
create_user "parchinatv" "mEDN_8e+" "Парчина Татьяна Владимировна"

# 178
create_user "petrovaea" "Tk!Y6D--" "Петрова Елена Аркадьевна"

# 179
create_user "petrovasb" "j^_kKu4#" "Петрова Светлана Борисовна"

# 180
create_user "pogorelovaib" "%fd#B-j2" "Погорелова Юлия Борисовна"

# 181
create_user "podstavinana" "e9)Tk-!e" "Подставина Наталья Андреевна"

# 182
create_user "pozdeevaea" "r6!MX-7g" "Поздеева Евгения Александровна"

# 183
create_user "poliakovaav" "UcuM2a+-" "Полякова Альбина Владимировна"

# 184
create_user "proskurinaea" "9-CR!a+H" "Проскурина Елена Александровна"

# 185
create_user "prudnikovais" "Y+_@2RGz" "Прудникова Ирина Станиславовна"

# 186
create_user "pukhovaiv" "-Vq*@k9&" "Пухова Ирина Валерьевна"

# 187
create_user "pyslarav" "_+pkrU%8" "Пысларь Анастасия Владимировна"

# 188
create_user "pyslariv" "TC-6WAy*" "Пысларь Ирина Васильевна"

# 189
create_user "ratkovais" "#7xJ^_E2" "Ратькова Юлия Сергеевна"

# 190
create_user "reshetnevalv" "Jy9^NH-n" "Решетнева Людмила Викторовна"

# 191
create_user "rogozinaev" "Kx8~-Rd3" "Рогозина Елена Валентиновна"

# 192
create_user "rufanovata" "k2_y+Zt%" "Руфанова Татьяна Алексеевна"

# 193
create_user "sakseevata" "!J7&GY_w" "Саксеева Тамара Алексеевна"

# 194
create_user "semenovanv" "_g7q(Qrx" "Семенова Наталья Владимировна"

# 195
create_user "serebrennikovatp" "^_vb7Kc3" "Серебренникова Татьяна Павловна"

# 196
create_user "serebriakovapa" "3^rUf-7t" "Серебрякова Полина Александровна"

# 197
create_user "sidorenkoav" "(~3QD_Da" "Сидоренко Анна Владимировна"

# 198
create_user "sinitsynaev" "tz-h4nV~" "Синицына Елена Владимировна"

# 199
create_user "skvortsovaig" "-#A4+_Yy" "Скворцова Ирина Геннадьевна"

# 200
create_user "skripalnv" "V#~B6q-x" "Скрипаль Наталья Владимировна"

# 201
create_user "smirnovds" "4g2(m-~L" "Смирнов Дмитрий Сергеевич"

# 202
create_user "smirnoviv" "-ij7j7#L" "Смирнов Игорь Викторович"

# 203
create_user "sokolovae" "u4Bc%!-L" "Соколов Александр Евгеньевич"

# 204
create_user "sokolovalv" "%PDc4qM_" "Соколова Любовь Викторовна"

# 205
create_user "soloveviv" "wU_Q3xZ*" "Соловьев Иван Владимирович"

# 206
create_user "solovevani" "n-*v8Jau" "Соловьева Нина Юрьевна"

# 207
create_user "solovevasb" "-C6)AUeM" "Соловьева Светлана Борисовна"

# 208
create_user "sotnikovadd" "U_%Zw9@y" "Сотникова Дарья Дмитриевна"

# 209
create_user "spekhovvd" "(4Zp_+AT" "Спехов Владислав Дмитриевич"

# 210
create_user "stepanovaei" "Xx3+f%b_" "Степанова Евгения Юрьевна"

# 211
create_user "stepanovaev" "@B-*V69q" "Степанова Екатерина Владимировна"

# 212
create_user "strakhovamn" "be4u-*Ff" "Страхова Мария Николаевна"

# 213
create_user "strizhichea" "+8LxZ-Au" "Стрижич Елена Александровна"

# 214
create_user "sutiaginmv" "A3e-Vbm@" "Сутягин Михаил Владимирович"

# 215
create_user "talaninana" "G8f_DF8@" "Таланина Наталья Алексеевна"

# 216
create_user "taldykindn" "CdY2+-L_" "Талдыкин Денис Николаевич"

# 217
create_user "tarakanovaoa" "b4@wVN8-" "Тараканова Ольга Анатольевна"

# 218
create_user "timoshinanv" "fj-(YM9d" "Тимошина Наталия Викторовна"

# 219
create_user "titovaes" "Vg^h8_zp" "Титова Евгения Сергеевна"

# 220
create_user "titovaev" "R_!R8(Hr" "Титова Елена Владимировна"

# 221
create_user "tikhovaan" "!DwA~-9V" "Тихова Анна Николаевна"

# 222
create_user "tikhonovasm" "&MXqz8-@" "Тихонова Светлана Мавлютовна"

# 223
create_user "tochilovazm" "b7p-J+Gk" "Точилова Жанна Михайловна"

# 224
create_user "trikoziukvp" "f_Q8*e^j" "Трикозюк Виктория Павловна"

# 225
create_user "trukhinaav" "u-VGt9n@" "Трухина Анна Викторовна"

# 226
create_user "tiurinasa" "!-FN9tdi" "Тюрина Светлана Александровна"

# 227
create_user "fedorenkoki" "R2m%_im*" "Федоренко Ксения Ивановна"

# 228
create_user "firsovaos" "@H3_(%uN" "Фирсова Ольга Сергеевна"

# 229
create_user "franzenmv" "-we3#yG-" "Франзен Марина Вячеславовна"

# 230
create_user "frolovaea" "~_Vx3)6h" "Фролова Елена Александровна"

# 231
create_user "khaninaia" "7-~a_XqB" "Ханина Ирина Александровна"

# 232
create_user "khaninana" "8aD8kg+_" "Ханина Наталия Александровна"

# 233
create_user "khomutovamv" "%7EHr2x_" "Хомутова Марина Викторовна"

# 234
create_user "khokhlovem" "z#-C4Gt&" "Хохлов Евгений Максимович"

# 235
create_user "khokhrindn" "66)HV_yv" "Хохрин Дмитрий Николаевич"

# 236
create_user "tsukanovanv" "-R3Hm)y^" "Цуканова Наталья Владимировна"

# 237
create_user "chelyshevaiv" "hPRY(4h-" "Челышева Ирина Вячеславовна"

# 238
create_user "cheranevamv" "wT32x%_v" "Черанева Марина Викторовна"

# 239
create_user "cherednichenkola" "y&B9nc_!" "Чередниченко Лидия Александровна"

# 240
create_user "cheremushkinann" "uC9m$d_&" "Черемушкина Наталья Николаевна"

# 241
create_user "shaidakovaob" "~6_Rp&W3" "Шайдакова Ольга Борисовна"

# 242
create_user "shamogonovaed" "%YY-YT6d" "Шамогонова Елена Дмитриевна"

# 243
create_user "shakhnazarianmv" "vc_W!9ZQ" "Шахназарьян Марина Владимировна"

# 244
create_user "shestunovaas" "x#f_gA6M" "Шестунова Анастасия Сергеевна"

# 245
create_user "shiganovasn" "d7_ez9^H" "Шиганова Светлана Николаевна"

# 246
create_user "shirokovaev" "A@ZH%w_3" "Широкова Екатерина Валерьевна"

# 247
create_user "shirokovana" "*xd~*9N-" "Широкова Наталья Александровна"

# 248
create_user "shishkinake" "e!e9j_3A" "Шишкина Карина Евгеньевна"

# 249
create_user "shokhinala" "9B__$dMx" "Шохина Людмила Александровна"

# 250
create_user "shoshkinaep" "_382%LGe" "Шошкина Елена Павловна"

# 251
create_user "shutovava" "+f@B_28K" "Шутова Валентина Александровна"

# 252
create_user "shchekinana" "39T_2(dJ" "Щекина Наталья Андреевна"

# 253
create_user "shcheliakovaen" "88a-#Pag" "Щелякова Екатерина Николаевна"

# 254
create_user "shcherbakng" "&u7F(!z_" "Щербак Наталья Гоммеевна"

# 255
create_user "shcherbakovaaa" "Bu-i$cA9" "Щербакова Алина Алексеевна"

# 256
create_user "iakovlevaos" "^G-4#Yv!" "Яковлева Ольга Сергеевна"

# 257
create_user "iankovskiiav" "%U3Qh6t_" "Янковский Артем Викторович"

# ... добавьте остальных

echo ""

# 3. Даем права группе через sudoers
echo "3. Даем права группе '1c-users'..."

# Создаем файл sudoers
cat > /etc/sudoers.d/1c-users << 'EOF'
# Права для пользователей 1С
%1c-users ALL=(ALL) NOPASSWD: /usr/bin/lp, /usr/bin/lpq, /usr/bin/lprm
%1c-users ALL=(ALL) NOPASSWD: /usr/sbin/lpadmin, /usr/bin/lpstat
%1c-users ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart cups
%1c-users ALL=(ALL) NOPASSWD: /usr/bin/systemctl status cups
EOF

# Безопасные права для файла sudoers
chmod 0440 /etc/sudoers.d/1c-users

echo "✅ Права через sudoers.d настроены"
echo ""

# 4. Добавляем группу в CUPS (опционально)
echo "4. Настройка CUPS (если установлен)..."
if systemctl is-active cups >/dev/null 2>&1; then
    # Проверяем, есть ли уже группа в конфиге
    if ! grep -q "SystemGroup.*1c-users" /etc/cups/cupsd.conf; then
        # Добавляем группу
        sed -i 's/SystemGroup sys root/SystemGroup sys root 1c-users/' /etc/cups/cupsd.conf
        systemctl restart cups
        echo "✅ Группа добавлена в CUPS"
    else
        echo "ℹ️  Группа уже в CUPS"
    fi
else
    echo "ℹ️  CUPS не установлен или не запущен"
fi

echo ""
echo "=== ГОТОВО! ==="
echo "✅ Создано пользователей: $(getent group 1c-users | cut -d: -f4 | tr ',' '\n' | wc -l)"
echo "✅ Права группы:"
cat /etc/sudoers.d/1c-users | grep "%1c-users"