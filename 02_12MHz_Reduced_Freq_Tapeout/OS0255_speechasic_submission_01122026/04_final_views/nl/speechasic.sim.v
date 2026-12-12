module speechasic (audio_l_pwm,
    audio_r_pwm,
    bclk,
    bypass,
    clk,
    rst_n,
    sd_in,
    sd_out,
    soft_hard,
    status_led,
    test_done,
    test_en,
    test_pass,
    test_so,
    ws,
    thr_sel);
 output audio_l_pwm;
 output audio_r_pwm;
 output bclk;
 input bypass;
 input clk;
 input rst_n;
 input sd_in;
 output sd_out;
 input soft_hard;
 output status_led;
 output test_done;
 input test_en;
 output test_pass;
 output test_so;
 output ws;
 input [2:0] thr_sel;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire _0773_;
 wire _0774_;
 wire _0775_;
 wire _0776_;
 wire _0777_;
 wire _0778_;
 wire _0779_;
 wire _0780_;
 wire _0781_;
 wire _0782_;
 wire _0783_;
 wire _0784_;
 wire _0785_;
 wire _0786_;
 wire _0787_;
 wire _0788_;
 wire _0789_;
 wire _0790_;
 wire _0791_;
 wire _0792_;
 wire _0793_;
 wire _0794_;
 wire _0795_;
 wire _0796_;
 wire _0797_;
 wire _0798_;
 wire _0799_;
 wire _0800_;
 wire _0801_;
 wire _0802_;
 wire _0803_;
 wire _0804_;
 wire _0805_;
 wire _0806_;
 wire _0807_;
 wire _0808_;
 wire _0809_;
 wire _0810_;
 wire _0811_;
 wire _0812_;
 wire _0813_;
 wire _0814_;
 wire _0815_;
 wire _0816_;
 wire _0817_;
 wire _0818_;
 wire _0819_;
 wire _0820_;
 wire _0821_;
 wire _0822_;
 wire _0823_;
 wire _0824_;
 wire _0825_;
 wire _0826_;
 wire _0827_;
 wire _0828_;
 wire _0829_;
 wire _0830_;
 wire _0831_;
 wire _0832_;
 wire _0833_;
 wire _0834_;
 wire _0835_;
 wire _0836_;
 wire _0837_;
 wire _0838_;
 wire _0839_;
 wire _0840_;
 wire _0841_;
 wire _0842_;
 wire _0843_;
 wire _0844_;
 wire _0845_;
 wire _0846_;
 wire _0847_;
 wire _0848_;
 wire _0849_;
 wire _0850_;
 wire _0851_;
 wire _0852_;
 wire _0853_;
 wire _0854_;
 wire _0855_;
 wire _0856_;
 wire _0857_;
 wire _0858_;
 wire _0859_;
 wire _0860_;
 wire _0861_;
 wire _0862_;
 wire _0863_;
 wire _0864_;
 wire _0865_;
 wire _0866_;
 wire _0867_;
 wire _0868_;
 wire _0869_;
 wire _0870_;
 wire _0871_;
 wire _0872_;
 wire _0873_;
 wire _0874_;
 wire _0875_;
 wire _0876_;
 wire _0877_;
 wire _0878_;
 wire _0879_;
 wire _0880_;
 wire _0881_;
 wire _0882_;
 wire _0883_;
 wire _0884_;
 wire _0885_;
 wire _0886_;
 wire _0887_;
 wire _0888_;
 wire _0889_;
 wire _0890_;
 wire _0891_;
 wire _0892_;
 wire _0893_;
 wire _0894_;
 wire _0895_;
 wire _0896_;
 wire _0897_;
 wire _0898_;
 wire _0899_;
 wire _0900_;
 wire _0901_;
 wire _0902_;
 wire _0903_;
 wire _0904_;
 wire _0905_;
 wire _0906_;
 wire _0907_;
 wire _0908_;
 wire _0909_;
 wire _0910_;
 wire _0911_;
 wire _0912_;
 wire _0913_;
 wire _0914_;
 wire _0915_;
 wire _0916_;
 wire _0917_;
 wire _0918_;
 wire _0919_;
 wire _0920_;
 wire _0921_;
 wire _0922_;
 wire _0923_;
 wire _0924_;
 wire _0925_;
 wire _0926_;
 wire _0927_;
 wire _0928_;
 wire _0929_;
 wire _0930_;
 wire _0931_;
 wire _0932_;
 wire _0933_;
 wire _0934_;
 wire _0935_;
 wire _0936_;
 wire _0937_;
 wire _0938_;
 wire _0939_;
 wire _0940_;
 wire _0941_;
 wire _0942_;
 wire _0943_;
 wire _0944_;
 wire _0945_;
 wire _0946_;
 wire _0947_;
 wire _0948_;
 wire _0949_;
 wire _0950_;
 wire _0951_;
 wire _0952_;
 wire _0953_;
 wire _0954_;
 wire _0955_;
 wire _0956_;
 wire _0957_;
 wire _0958_;
 wire _0959_;
 wire _0960_;
 wire _0961_;
 wire _0962_;
 wire _0963_;
 wire _0964_;
 wire _0965_;
 wire _0966_;
 wire _0967_;
 wire _0968_;
 wire _0969_;
 wire _0970_;
 wire _0971_;
 wire _0972_;
 wire _0973_;
 wire _0974_;
 wire _0975_;
 wire _0976_;
 wire _0977_;
 wire _0978_;
 wire _0979_;
 wire _0980_;
 wire _0981_;
 wire _0982_;
 wire _0983_;
 wire _0984_;
 wire _0985_;
 wire _0986_;
 wire _0987_;
 wire _0988_;
 wire _0989_;
 wire _0990_;
 wire _0991_;
 wire _0992_;
 wire _0993_;
 wire _0994_;
 wire _0995_;
 wire _0996_;
 wire _0997_;
 wire _0998_;
 wire _0999_;
 wire _1000_;
 wire _1001_;
 wire _1002_;
 wire _1003_;
 wire _1004_;
 wire _1005_;
 wire _1006_;
 wire _1007_;
 wire _1008_;
 wire _1009_;
 wire _1010_;
 wire _1011_;
 wire _1012_;
 wire _1013_;
 wire _1014_;
 wire _1015_;
 wire _1016_;
 wire _1017_;
 wire _1018_;
 wire _1019_;
 wire _1020_;
 wire _1021_;
 wire _1022_;
 wire _1023_;
 wire _1024_;
 wire _1025_;
 wire _1026_;
 wire _1027_;
 wire _1028_;
 wire _1029_;
 wire _1030_;
 wire _1031_;
 wire _1032_;
 wire _1033_;
 wire _1034_;
 wire _1035_;
 wire _1036_;
 wire _1037_;
 wire _1038_;
 wire _1039_;
 wire _1040_;
 wire _1041_;
 wire _1042_;
 wire _1043_;
 wire _1044_;
 wire _1045_;
 wire _1046_;
 wire _1047_;
 wire _1048_;
 wire _1049_;
 wire _1050_;
 wire _1051_;
 wire _1052_;
 wire _1053_;
 wire _1054_;
 wire _1055_;
 wire _1056_;
 wire _1057_;
 wire _1058_;
 wire _1059_;
 wire _1060_;
 wire _1061_;
 wire _1062_;
 wire _1063_;
 wire _1064_;
 wire _1065_;
 wire _1066_;
 wire _1067_;
 wire _1068_;
 wire _1069_;
 wire _1070_;
 wire _1071_;
 wire _1072_;
 wire _1073_;
 wire _1074_;
 wire _1075_;
 wire _1076_;
 wire _1077_;
 wire _1078_;
 wire _1079_;
 wire _1080_;
 wire _1081_;
 wire _1082_;
 wire _1083_;
 wire _1084_;
 wire _1085_;
 wire _1086_;
 wire _1087_;
 wire _1088_;
 wire _1089_;
 wire _1090_;
 wire _1091_;
 wire _1092_;
 wire _1093_;
 wire _1094_;
 wire _1095_;
 wire _1096_;
 wire _1097_;
 wire _1098_;
 wire _1099_;
 wire _1100_;
 wire _1101_;
 wire _1102_;
 wire _1103_;
 wire _1104_;
 wire _1105_;
 wire _1106_;
 wire _1107_;
 wire _1108_;
 wire _1109_;
 wire _1110_;
 wire _1111_;
 wire _1112_;
 wire _1113_;
 wire _1114_;
 wire _1115_;
 wire _1116_;
 wire _1117_;
 wire _1118_;
 wire _1119_;
 wire _1120_;
 wire _1121_;
 wire _1122_;
 wire _1123_;
 wire _1124_;
 wire _1125_;
 wire _1126_;
 wire _1127_;
 wire _1128_;
 wire _1129_;
 wire _1130_;
 wire _1131_;
 wire _1132_;
 wire _1133_;
 wire _1134_;
 wire _1135_;
 wire _1136_;
 wire _1137_;
 wire _1138_;
 wire _1139_;
 wire _1140_;
 wire _1141_;
 wire _1142_;
 wire _1143_;
 wire _1144_;
 wire _1145_;
 wire _1146_;
 wire _1147_;
 wire _1148_;
 wire _1149_;
 wire _1150_;
 wire _1151_;
 wire _1152_;
 wire _1153_;
 wire _1154_;
 wire _1155_;
 wire _1156_;
 wire _1157_;
 wire _1158_;
 wire _1159_;
 wire _1160_;
 wire _1161_;
 wire _1162_;
 wire _1163_;
 wire _1164_;
 wire _1165_;
 wire _1166_;
 wire _1167_;
 wire _1168_;
 wire _1169_;
 wire _1170_;
 wire _1171_;
 wire _1172_;
 wire _1173_;
 wire _1174_;
 wire _1175_;
 wire _1176_;
 wire _1177_;
 wire _1178_;
 wire _1179_;
 wire _1180_;
 wire _1181_;
 wire _1182_;
 wire _1183_;
 wire _1184_;
 wire _1185_;
 wire _1186_;
 wire _1187_;
 wire _1188_;
 wire _1189_;
 wire _1190_;
 wire _1191_;
 wire _1192_;
 wire _1193_;
 wire _1194_;
 wire _1195_;
 wire _1196_;
 wire _1197_;
 wire _1198_;
 wire _1199_;
 wire _1200_;
 wire _1201_;
 wire _1202_;
 wire _1203_;
 wire _1204_;
 wire _1205_;
 wire _1206_;
 wire _1207_;
 wire _1208_;
 wire _1209_;
 wire _1210_;
 wire _1211_;
 wire _1212_;
 wire _1213_;
 wire _1214_;
 wire _1215_;
 wire _1216_;
 wire _1217_;
 wire _1218_;
 wire _1219_;
 wire _1220_;
 wire _1221_;
 wire _1222_;
 wire _1223_;
 wire _1224_;
 wire _1225_;
 wire _1226_;
 wire _1227_;
 wire _1228_;
 wire _1229_;
 wire _1230_;
 wire _1231_;
 wire _1232_;
 wire _1233_;
 wire _1234_;
 wire _1235_;
 wire _1236_;
 wire _1237_;
 wire _1238_;
 wire _1239_;
 wire _1240_;
 wire _1241_;
 wire _1242_;
 wire _1243_;
 wire _1244_;
 wire _1245_;
 wire _1246_;
 wire _1247_;
 wire _1248_;
 wire _1249_;
 wire _1250_;
 wire _1251_;
 wire _1252_;
 wire _1253_;
 wire _1254_;
 wire _1255_;
 wire _1256_;
 wire _1257_;
 wire _1258_;
 wire _1259_;
 wire _1260_;
 wire _1261_;
 wire _1262_;
 wire _1263_;
 wire _1264_;
 wire _1265_;
 wire _1266_;
 wire _1267_;
 wire _1268_;
 wire _1269_;
 wire _1270_;
 wire _1271_;
 wire _1272_;
 wire _1273_;
 wire _1274_;
 wire _1275_;
 wire _1276_;
 wire _1277_;
 wire _1278_;
 wire _1279_;
 wire _1280_;
 wire _1281_;
 wire _1282_;
 wire _1283_;
 wire _1284_;
 wire _1285_;
 wire _1286_;
 wire _1287_;
 wire _1288_;
 wire _1289_;
 wire _1290_;
 wire _1291_;
 wire _1292_;
 wire _1293_;
 wire _1294_;
 wire _1295_;
 wire _1296_;
 wire _1297_;
 wire _1298_;
 wire _1299_;
 wire _1300_;
 wire _1301_;
 wire _1302_;
 wire _1303_;
 wire _1304_;
 wire _1305_;
 wire _1306_;
 wire _1307_;
 wire _1308_;
 wire _1309_;
 wire _1310_;
 wire _1311_;
 wire _1312_;
 wire _1313_;
 wire _1314_;
 wire _1315_;
 wire _1316_;
 wire _1317_;
 wire _1318_;
 wire _1319_;
 wire _1320_;
 wire _1321_;
 wire _1322_;
 wire _1323_;
 wire _1324_;
 wire _1325_;
 wire _1326_;
 wire _1327_;
 wire _1328_;
 wire _1329_;
 wire _1330_;
 wire _1331_;
 wire _1332_;
 wire _1333_;
 wire _1334_;
 wire _1335_;
 wire _1336_;
 wire _1337_;
 wire _1338_;
 wire _1339_;
 wire _1340_;
 wire _1341_;
 wire _1342_;
 wire _1343_;
 wire _1344_;
 wire _1345_;
 wire _1346_;
 wire _1347_;
 wire _1348_;
 wire _1349_;
 wire _1350_;
 wire _1351_;
 wire _1352_;
 wire _1353_;
 wire _1354_;
 wire _1355_;
 wire _1356_;
 wire _1357_;
 wire _1358_;
 wire _1359_;
 wire _1360_;
 wire _1361_;
 wire _1362_;
 wire _1363_;
 wire _1364_;
 wire _1365_;
 wire _1366_;
 wire _1367_;
 wire _1368_;
 wire _1369_;
 wire _1370_;
 wire _1371_;
 wire _1372_;
 wire _1373_;
 wire _1374_;
 wire _1375_;
 wire _1376_;
 wire _1377_;
 wire _1378_;
 wire _1379_;
 wire _1380_;
 wire _1381_;
 wire _1382_;
 wire _1383_;
 wire _1384_;
 wire _1385_;
 wire _1386_;
 wire _1387_;
 wire _1388_;
 wire _1389_;
 wire _1390_;
 wire _1391_;
 wire _1392_;
 wire _1393_;
 wire _1394_;
 wire _1395_;
 wire _1396_;
 wire _1397_;
 wire _1398_;
 wire _1399_;
 wire _1400_;
 wire _1401_;
 wire _1402_;
 wire _1403_;
 wire _1404_;
 wire _1405_;
 wire _1406_;
 wire _1407_;
 wire _1408_;
 wire _1409_;
 wire _1410_;
 wire _1411_;
 wire _1412_;
 wire _1413_;
 wire _1414_;
 wire _1415_;
 wire _1416_;
 wire _1417_;
 wire _1418_;
 wire _1419_;
 wire _1420_;
 wire _1421_;
 wire _1422_;
 wire _1423_;
 wire _1424_;
 wire _1425_;
 wire _1426_;
 wire _1427_;
 wire _1428_;
 wire _1429_;
 wire _1430_;
 wire _1431_;
 wire _1432_;
 wire _1433_;
 wire _1434_;
 wire _1435_;
 wire _1436_;
 wire _1437_;
 wire _1438_;
 wire _1439_;
 wire _1440_;
 wire _1441_;
 wire _1442_;
 wire _1443_;
 wire _1444_;
 wire _1445_;
 wire _1446_;
 wire _1447_;
 wire _1448_;
 wire _1449_;
 wire _1450_;
 wire _1451_;
 wire _1452_;
 wire _1453_;
 wire _1454_;
 wire _1455_;
 wire _1456_;
 wire _1457_;
 wire _1458_;
 wire _1459_;
 wire _1460_;
 wire _1461_;
 wire _1462_;
 wire _1463_;
 wire _1464_;
 wire _1465_;
 wire _1466_;
 wire _1467_;
 wire _1468_;
 wire _1469_;
 wire _1470_;
 wire _1471_;
 wire _1472_;
 wire _1473_;
 wire _1474_;
 wire _1475_;
 wire _1476_;
 wire _1477_;
 wire _1478_;
 wire _1479_;
 wire _1480_;
 wire _1481_;
 wire _1482_;
 wire _1483_;
 wire _1484_;
 wire _1485_;
 wire _1486_;
 wire _1487_;
 wire _1488_;
 wire _1489_;
 wire _1490_;
 wire _1491_;
 wire _1492_;
 wire _1493_;
 wire _1494_;
 wire _1495_;
 wire _1496_;
 wire _1497_;
 wire _1498_;
 wire _1499_;
 wire _1500_;
 wire _1501_;
 wire _1502_;
 wire _1503_;
 wire _1504_;
 wire _1505_;
 wire _1506_;
 wire _1507_;
 wire _1508_;
 wire _1509_;
 wire _1510_;
 wire _1511_;
 wire _1512_;
 wire _1513_;
 wire _1514_;
 wire _1515_;
 wire _1516_;
 wire _1517_;
 wire _1518_;
 wire _1519_;
 wire _1520_;
 wire _1521_;
 wire _1522_;
 wire _1523_;
 wire _1524_;
 wire _1525_;
 wire _1526_;
 wire _1527_;
 wire _1528_;
 wire _1529_;
 wire _1530_;
 wire _1531_;
 wire _1532_;
 wire _1533_;
 wire _1534_;
 wire _1535_;
 wire _1536_;
 wire _1537_;
 wire _1538_;
 wire _1539_;
 wire _1540_;
 wire _1541_;
 wire _1542_;
 wire _1543_;
 wire _1544_;
 wire _1545_;
 wire _1546_;
 wire _1547_;
 wire _1548_;
 wire _1549_;
 wire _1550_;
 wire _1551_;
 wire _1552_;
 wire _1553_;
 wire _1554_;
 wire _1555_;
 wire _1556_;
 wire _1557_;
 wire _1558_;
 wire _1559_;
 wire _1560_;
 wire _1561_;
 wire _1562_;
 wire _1563_;
 wire _1564_;
 wire _1565_;
 wire _1566_;
 wire _1567_;
 wire _1568_;
 wire _1569_;
 wire _1570_;
 wire _1571_;
 wire _1572_;
 wire _1573_;
 wire _1574_;
 wire _1575_;
 wire _1576_;
 wire _1577_;
 wire _1578_;
 wire _1579_;
 wire _1580_;
 wire _1581_;
 wire _1582_;
 wire _1583_;
 wire _1584_;
 wire _1585_;
 wire _1586_;
 wire _1587_;
 wire _1588_;
 wire _1589_;
 wire _1590_;
 wire _1591_;
 wire _1592_;
 wire _1593_;
 wire _1594_;
 wire _1595_;
 wire _1596_;
 wire _1597_;
 wire _1598_;
 wire _1599_;
 wire _1600_;
 wire _1601_;
 wire _1602_;
 wire _1603_;
 wire _1604_;
 wire _1605_;
 wire _1606_;
 wire _1607_;
 wire _1608_;
 wire _1609_;
 wire _1610_;
 wire _1611_;
 wire _1612_;
 wire _1613_;
 wire _1614_;
 wire _1615_;
 wire _1616_;
 wire _1617_;
 wire _1618_;
 wire _1619_;
 wire _1620_;
 wire _1621_;
 wire _1622_;
 wire _1623_;
 wire _1624_;
 wire _1625_;
 wire _1626_;
 wire _1627_;
 wire _1628_;
 wire _1629_;
 wire _1630_;
 wire _1631_;
 wire _1632_;
 wire _1633_;
 wire _1634_;
 wire _1635_;
 wire _1636_;
 wire _1637_;
 wire _1638_;
 wire _1639_;
 wire _1640_;
 wire _1641_;
 wire _1642_;
 wire _1643_;
 wire _1644_;
 wire _1645_;
 wire _1646_;
 wire _1647_;
 wire _1648_;
 wire _1649_;
 wire _1650_;
 wire _1651_;
 wire _1652_;
 wire _1653_;
 wire _1654_;
 wire _1655_;
 wire _1656_;
 wire _1657_;
 wire _1658_;
 wire _1659_;
 wire _1660_;
 wire _1661_;
 wire _1662_;
 wire _1663_;
 wire _1664_;
 wire _1665_;
 wire _1666_;
 wire _1667_;
 wire _1668_;
 wire _1669_;
 wire _1670_;
 wire _1671_;
 wire _1672_;
 wire _1673_;
 wire _1674_;
 wire _1675_;
 wire _1676_;
 wire _1677_;
 wire _1678_;
 wire _1679_;
 wire _1680_;
 wire _1681_;
 wire _1682_;
 wire _1683_;
 wire _1684_;
 wire _1685_;
 wire _1686_;
 wire _1687_;
 wire _1688_;
 wire _1689_;
 wire _1690_;
 wire _1691_;
 wire _1692_;
 wire _1693_;
 wire _1694_;
 wire _1695_;
 wire _1696_;
 wire _1697_;
 wire _1698_;
 wire _1699_;
 wire _1700_;
 wire _1701_;
 wire _1702_;
 wire _1703_;
 wire _1704_;
 wire _1705_;
 wire _1706_;
 wire _1707_;
 wire _1708_;
 wire _1709_;
 wire _1710_;
 wire _1711_;
 wire _1712_;
 wire _1713_;
 wire _1714_;
 wire _1715_;
 wire _1716_;
 wire _1717_;
 wire _1718_;
 wire _1719_;
 wire _1720_;
 wire _1721_;
 wire _1722_;
 wire _1723_;
 wire _1724_;
 wire _1725_;
 wire _1726_;
 wire _1727_;
 wire _1728_;
 wire _1729_;
 wire _1730_;
 wire _1731_;
 wire _1732_;
 wire _1733_;
 wire _1734_;
 wire _1735_;
 wire _1736_;
 wire _1737_;
 wire _1738_;
 wire _1739_;
 wire _1740_;
 wire _1741_;
 wire _1742_;
 wire _1743_;
 wire _1744_;
 wire _1745_;
 wire _1746_;
 wire _1747_;
 wire _1748_;
 wire _1749_;
 wire _1750_;
 wire _1751_;
 wire _1752_;
 wire _1753_;
 wire _1754_;
 wire _1755_;
 wire _1756_;
 wire _1757_;
 wire _1758_;
 wire _1759_;
 wire _1760_;
 wire _1761_;
 wire _1762_;
 wire _1763_;
 wire _1764_;
 wire _1765_;
 wire _1766_;
 wire _1767_;
 wire _1768_;
 wire _1769_;
 wire _1770_;
 wire _1771_;
 wire _1772_;
 wire _1773_;
 wire _1774_;
 wire _1775_;
 wire _1776_;
 wire _1777_;
 wire _1778_;
 wire _1779_;
 wire _1780_;
 wire _1781_;
 wire _1782_;
 wire _1783_;
 wire _1784_;
 wire _1785_;
 wire _1786_;
 wire _1787_;
 wire _1788_;
 wire _1789_;
 wire _1790_;
 wire _1791_;
 wire _1792_;
 wire _1793_;
 wire _1794_;
 wire _1795_;
 wire _1796_;
 wire _1797_;
 wire _1798_;
 wire _1799_;
 wire _1800_;
 wire _1801_;
 wire _1802_;
 wire _1803_;
 wire _1804_;
 wire _1805_;
 wire _1806_;
 wire _1807_;
 wire _1808_;
 wire _1809_;
 wire _1810_;
 wire _1811_;
 wire _1812_;
 wire _1813_;
 wire _1814_;
 wire _1815_;
 wire _1816_;
 wire _1817_;
 wire _1818_;
 wire _1819_;
 wire _1820_;
 wire _1821_;
 wire _1822_;
 wire _1823_;
 wire _1824_;
 wire _1825_;
 wire _1826_;
 wire _1827_;
 wire _1828_;
 wire _1829_;
 wire _1830_;
 wire _1831_;
 wire _1832_;
 wire _1833_;
 wire _1834_;
 wire _1835_;
 wire _1836_;
 wire _1837_;
 wire _1838_;
 wire _1839_;
 wire _1840_;
 wire _1841_;
 wire _1842_;
 wire _1843_;
 wire _1844_;
 wire _1845_;
 wire _1846_;
 wire _1847_;
 wire _1848_;
 wire _1849_;
 wire _1850_;
 wire _1851_;
 wire _1852_;
 wire _1853_;
 wire _1854_;
 wire _1855_;
 wire _1856_;
 wire _1857_;
 wire _1858_;
 wire _1859_;
 wire _1860_;
 wire _1861_;
 wire _1862_;
 wire _1863_;
 wire _1864_;
 wire _1865_;
 wire _1866_;
 wire _1867_;
 wire _1868_;
 wire _1869_;
 wire _1870_;
 wire _1871_;
 wire _1872_;
 wire _1873_;
 wire _1874_;
 wire _1875_;
 wire _1876_;
 wire _1877_;
 wire _1878_;
 wire _1879_;
 wire _1880_;
 wire _1881_;
 wire _1882_;
 wire _1883_;
 wire _1884_;
 wire _1885_;
 wire _1886_;
 wire _1887_;
 wire _1888_;
 wire _1889_;
 wire _1890_;
 wire _1891_;
 wire _1892_;
 wire _1893_;
 wire _1894_;
 wire _1895_;
 wire _1896_;
 wire _1897_;
 wire _1898_;
 wire _1899_;
 wire _1900_;
 wire _1901_;
 wire _1902_;
 wire _1903_;
 wire _1904_;
 wire _1905_;
 wire _1906_;
 wire _1907_;
 wire _1908_;
 wire _1909_;
 wire _1910_;
 wire _1911_;
 wire _1912_;
 wire _1913_;
 wire _1914_;
 wire _1915_;
 wire _1916_;
 wire _1917_;
 wire _1918_;
 wire _1919_;
 wire _1920_;
 wire _1921_;
 wire _1922_;
 wire _1923_;
 wire _1924_;
 wire _1925_;
 wire _1926_;
 wire _1927_;
 wire _1928_;
 wire _1929_;
 wire _1930_;
 wire _1931_;
 wire _1932_;
 wire _1933_;
 wire _1934_;
 wire _1935_;
 wire _1936_;
 wire _1937_;
 wire _1938_;
 wire _1939_;
 wire _1940_;
 wire _1941_;
 wire _1942_;
 wire _1943_;
 wire _1944_;
 wire _1945_;
 wire _1946_;
 wire _1947_;
 wire _1948_;
 wire _1949_;
 wire _1950_;
 wire _1951_;
 wire _1952_;
 wire _1953_;
 wire _1954_;
 wire _1955_;
 wire _1956_;
 wire _1957_;
 wire _1958_;
 wire _1959_;
 wire _1960_;
 wire _1961_;
 wire _1962_;
 wire _1963_;
 wire _1964_;
 wire _1965_;
 wire _1966_;
 wire _1967_;
 wire _1968_;
 wire _1969_;
 wire _1970_;
 wire _1971_;
 wire _1972_;
 wire _1973_;
 wire _1974_;
 wire _1975_;
 wire _1976_;
 wire _1977_;
 wire _1978_;
 wire _1979_;
 wire _1980_;
 wire _1981_;
 wire _1982_;
 wire _1983_;
 wire _1984_;
 wire _1985_;
 wire _1986_;
 wire _1987_;
 wire _1988_;
 wire _1989_;
 wire _1990_;
 wire _1991_;
 wire _1992_;
 wire _1993_;
 wire _1994_;
 wire _1995_;
 wire _1996_;
 wire _1997_;
 wire _1998_;
 wire _1999_;
 wire _2000_;
 wire _2001_;
 wire _2002_;
 wire _2003_;
 wire _2004_;
 wire _2005_;
 wire _2006_;
 wire _2007_;
 wire _2008_;
 wire _2009_;
 wire _2010_;
 wire _2011_;
 wire _2012_;
 wire _2013_;
 wire _2014_;
 wire _2015_;
 wire _2016_;
 wire _2017_;
 wire _2018_;
 wire _2019_;
 wire _2020_;
 wire _2021_;
 wire _2022_;
 wire _2023_;
 wire _2024_;
 wire _2025_;
 wire _2026_;
 wire _2027_;
 wire _2028_;
 wire _2029_;
 wire _2030_;
 wire _2031_;
 wire _2032_;
 wire _2033_;
 wire _2034_;
 wire _2035_;
 wire _2036_;
 wire _2037_;
 wire _2038_;
 wire _2039_;
 wire _2040_;
 wire _2041_;
 wire _2042_;
 wire _2043_;
 wire _2044_;
 wire _2045_;
 wire _2046_;
 wire _2047_;
 wire _2048_;
 wire _2049_;
 wire _2050_;
 wire _2051_;
 wire _2052_;
 wire _2053_;
 wire _2054_;
 wire _2055_;
 wire _2056_;
 wire _2057_;
 wire _2058_;
 wire _2059_;
 wire _2060_;
 wire _2061_;
 wire _2062_;
 wire _2063_;
 wire _2064_;
 wire _2065_;
 wire _2066_;
 wire _2067_;
 wire _2068_;
 wire _2069_;
 wire _2070_;
 wire _2071_;
 wire _2072_;
 wire _2073_;
 wire _2074_;
 wire _2075_;
 wire _2076_;
 wire _2077_;
 wire _2078_;
 wire _2079_;
 wire _2080_;
 wire _2081_;
 wire _2082_;
 wire _2083_;
 wire _2084_;
 wire _2085_;
 wire _2086_;
 wire _2087_;
 wire _2088_;
 wire _2089_;
 wire _2090_;
 wire _2091_;
 wire _2092_;
 wire _2093_;
 wire _2094_;
 wire _2095_;
 wire _2096_;
 wire _2097_;
 wire _2098_;
 wire _2099_;
 wire _2100_;
 wire _2101_;
 wire _2102_;
 wire _2103_;
 wire _2104_;
 wire _2105_;
 wire _2106_;
 wire _2107_;
 wire _2108_;
 wire _2109_;
 wire _2110_;
 wire _2111_;
 wire _2112_;
 wire _2113_;
 wire _2114_;
 wire _2115_;
 wire _2116_;
 wire _2117_;
 wire _2118_;
 wire _2119_;
 wire _2120_;
 wire _2121_;
 wire _2122_;
 wire _2123_;
 wire _2124_;
 wire _2125_;
 wire _2126_;
 wire _2127_;
 wire _2128_;
 wire _2129_;
 wire _2130_;
 wire _2131_;
 wire _2132_;
 wire _2133_;
 wire _2134_;
 wire _2135_;
 wire _2136_;
 wire _2137_;
 wire _2138_;
 wire _2139_;
 wire _2140_;
 wire _2141_;
 wire _2142_;
 wire _2143_;
 wire _2144_;
 wire _2145_;
 wire _2146_;
 wire _2147_;
 wire _2148_;
 wire _2149_;
 wire _2150_;
 wire _2151_;
 wire _2152_;
 wire _2153_;
 wire _2154_;
 wire _2155_;
 wire _2156_;
 wire _2157_;
 wire _2158_;
 wire _2159_;
 wire _2160_;
 wire _2161_;
 wire _2162_;
 wire _2163_;
 wire _2164_;
 wire _2165_;
 wire _2166_;
 wire _2167_;
 wire _2168_;
 wire _2169_;
 wire _2170_;
 wire _2171_;
 wire _2172_;
 wire _2173_;
 wire _2174_;
 wire _2175_;
 wire _2176_;
 wire _2177_;
 wire _2178_;
 wire _2179_;
 wire _2180_;
 wire _2181_;
 wire _2182_;
 wire _2183_;
 wire _2184_;
 wire _2185_;
 wire _2186_;
 wire _2187_;
 wire _2188_;
 wire _2189_;
 wire _2190_;
 wire _2191_;
 wire _2192_;
 wire _2193_;
 wire _2194_;
 wire _2195_;
 wire _2196_;
 wire _2197_;
 wire _2198_;
 wire _2199_;
 wire _2200_;
 wire _2201_;
 wire _2202_;
 wire _2203_;
 wire _2204_;
 wire _2205_;
 wire _2206_;
 wire _2207_;
 wire _2208_;
 wire _2209_;
 wire _2210_;
 wire _2211_;
 wire _2212_;
 wire _2213_;
 wire _2214_;
 wire _2215_;
 wire _2216_;
 wire _2217_;
 wire _2218_;
 wire _2219_;
 wire _2220_;
 wire _2221_;
 wire _2222_;
 wire _2223_;
 wire _2224_;
 wire _2225_;
 wire _2226_;
 wire _2227_;
 wire _2228_;
 wire _2229_;
 wire _2230_;
 wire _2231_;
 wire _2232_;
 wire _2233_;
 wire _2234_;
 wire _2235_;
 wire _2236_;
 wire _2237_;
 wire _2238_;
 wire _2239_;
 wire _2240_;
 wire _2241_;
 wire _2242_;
 wire _2243_;
 wire _2244_;
 wire _2245_;
 wire _2246_;
 wire _2247_;
 wire _2248_;
 wire _2249_;
 wire _2250_;
 wire _2251_;
 wire _2252_;
 wire _2253_;
 wire _2254_;
 wire _2255_;
 wire _2256_;
 wire _2257_;
 wire _2258_;
 wire _2259_;
 wire _2260_;
 wire _2261_;
 wire _2262_;
 wire _2263_;
 wire _2264_;
 wire _2265_;
 wire _2266_;
 wire _2267_;
 wire _2268_;
 wire _2269_;
 wire _2270_;
 wire _2271_;
 wire _2272_;
 wire _2273_;
 wire _2274_;
 wire _2275_;
 wire _2276_;
 wire _2277_;
 wire _2278_;
 wire _2279_;
 wire _2280_;
 wire _2281_;
 wire _2282_;
 wire _2283_;
 wire _2284_;
 wire _2285_;
 wire _2286_;
 wire _2287_;
 wire _2288_;
 wire _2289_;
 wire _2290_;
 wire _2291_;
 wire _2292_;
 wire _2293_;
 wire _2294_;
 wire _2295_;
 wire _2296_;
 wire _2297_;
 wire _2298_;
 wire _2299_;
 wire _2300_;
 wire _2301_;
 wire _2302_;
 wire _2303_;
 wire _2304_;
 wire _2305_;
 wire _2306_;
 wire _2307_;
 wire _2308_;
 wire _2309_;
 wire _2310_;
 wire _2311_;
 wire _2312_;
 wire _2313_;
 wire _2314_;
 wire _2315_;
 wire _2316_;
 wire _2317_;
 wire _2318_;
 wire _2319_;
 wire _2320_;
 wire _2321_;
 wire _2322_;
 wire _2323_;
 wire _2324_;
 wire _2325_;
 wire _2326_;
 wire _2327_;
 wire _2328_;
 wire _2329_;
 wire _2330_;
 wire _2331_;
 wire _2332_;
 wire _2333_;
 wire _2334_;
 wire _2335_;
 wire _2336_;
 wire _2337_;
 wire _2338_;
 wire _2339_;
 wire _2340_;
 wire _2341_;
 wire _2342_;
 wire _2343_;
 wire _2344_;
 wire _2345_;
 wire _2346_;
 wire _2347_;
 wire _2348_;
 wire _2349_;
 wire _2350_;
 wire _2351_;
 wire _2352_;
 wire _2353_;
 wire _2354_;
 wire _2355_;
 wire _2356_;
 wire _2357_;
 wire _2358_;
 wire _2359_;
 wire _2360_;
 wire _2361_;
 wire _2362_;
 wire _2363_;
 wire _2364_;
 wire _2365_;
 wire _2366_;
 wire _2367_;
 wire _2368_;
 wire _2369_;
 wire _2370_;
 wire _2371_;
 wire _2372_;
 wire _2373_;
 wire _2374_;
 wire _2375_;
 wire _2376_;
 wire _2377_;
 wire _2378_;
 wire _2379_;
 wire _2380_;
 wire _2381_;
 wire _2382_;
 wire _2383_;
 wire _2384_;
 wire _2385_;
 wire _2386_;
 wire _2387_;
 wire _2388_;
 wire _2389_;
 wire _2390_;
 wire _2391_;
 wire _2392_;
 wire _2393_;
 wire _2394_;
 wire _2395_;
 wire _2396_;
 wire _2397_;
 wire _2398_;
 wire _2399_;
 wire _2400_;
 wire _2401_;
 wire _2402_;
 wire _2403_;
 wire _2404_;
 wire _2405_;
 wire _2406_;
 wire _2407_;
 wire _2408_;
 wire _2409_;
 wire _2410_;
 wire _2411_;
 wire _2412_;
 wire _2413_;
 wire _2414_;
 wire _2415_;
 wire _2416_;
 wire _2417_;
 wire _2418_;
 wire _2419_;
 wire _2420_;
 wire _2421_;
 wire _2422_;
 wire _2423_;
 wire _2424_;
 wire _2425_;
 wire _2426_;
 wire _2427_;
 wire _2428_;
 wire _2429_;
 wire _2430_;
 wire _2431_;
 wire _2432_;
 wire _2433_;
 wire _2434_;
 wire _2435_;
 wire _2436_;
 wire _2437_;
 wire _2438_;
 wire _2439_;
 wire _2440_;
 wire _2441_;
 wire _2442_;
 wire _2443_;
 wire _2444_;
 wire _2445_;
 wire _2446_;
 wire _2447_;
 wire _2448_;
 wire _2449_;
 wire _2450_;
 wire _2451_;
 wire _2452_;
 wire _2453_;
 wire _2454_;
 wire _2455_;
 wire _2456_;
 wire _2457_;
 wire _2458_;
 wire _2459_;
 wire _2460_;
 wire _2461_;
 wire _2462_;
 wire _2463_;
 wire _2464_;
 wire _2465_;
 wire _2466_;
 wire _2467_;
 wire _2468_;
 wire _2469_;
 wire _2470_;
 wire _2471_;
 wire _2472_;
 wire _2473_;
 wire _2474_;
 wire _2475_;
 wire _2476_;
 wire _2477_;
 wire _2478_;
 wire _2479_;
 wire _2480_;
 wire _2481_;
 wire _2482_;
 wire _2483_;
 wire _2484_;
 wire _2485_;
 wire _2486_;
 wire _2487_;
 wire _2488_;
 wire _2489_;
 wire _2490_;
 wire _2491_;
 wire _2492_;
 wire _2493_;
 wire _2494_;
 wire _2495_;
 wire _2496_;
 wire _2497_;
 wire _2498_;
 wire _2499_;
 wire _2500_;
 wire _2501_;
 wire _2502_;
 wire _2503_;
 wire _2504_;
 wire _2505_;
 wire _2506_;
 wire _2507_;
 wire _2508_;
 wire _2509_;
 wire _2510_;
 wire _2511_;
 wire _2512_;
 wire _2513_;
 wire _2514_;
 wire _2515_;
 wire _2516_;
 wire _2517_;
 wire _2518_;
 wire _2519_;
 wire _2520_;
 wire _2521_;
 wire _2522_;
 wire _2523_;
 wire _2524_;
 wire _2525_;
 wire _2526_;
 wire _2527_;
 wire _2528_;
 wire _2529_;
 wire _2530_;
 wire _2531_;
 wire _2532_;
 wire _2533_;
 wire _2534_;
 wire _2535_;
 wire _2536_;
 wire _2537_;
 wire _2538_;
 wire _2539_;
 wire _2540_;
 wire _2541_;
 wire _2542_;
 wire _2543_;
 wire _2544_;
 wire _2545_;
 wire _2546_;
 wire _2547_;
 wire _2548_;
 wire _2549_;
 wire _2550_;
 wire _2551_;
 wire _2552_;
 wire _2553_;
 wire _2554_;
 wire _2555_;
 wire _2556_;
 wire _2557_;
 wire _2558_;
 wire _2559_;
 wire _2560_;
 wire _2561_;
 wire _2562_;
 wire _2563_;
 wire _2564_;
 wire _2565_;
 wire _2566_;
 wire _2567_;
 wire _2568_;
 wire _2569_;
 wire _2570_;
 wire _2571_;
 wire _2572_;
 wire _2573_;
 wire _2574_;
 wire _2575_;
 wire _2576_;
 wire _2577_;
 wire _2578_;
 wire _2579_;
 wire _2580_;
 wire _2581_;
 wire _2582_;
 wire _2583_;
 wire _2584_;
 wire _2585_;
 wire _2586_;
 wire _2587_;
 wire _2588_;
 wire _2589_;
 wire _2590_;
 wire _2591_;
 wire _2592_;
 wire _2593_;
 wire _2594_;
 wire _2595_;
 wire _2596_;
 wire _2597_;
 wire _2598_;
 wire _2599_;
 wire _2600_;
 wire _2601_;
 wire _2602_;
 wire _2603_;
 wire _2604_;
 wire _2605_;
 wire _2606_;
 wire _2607_;
 wire _2608_;
 wire _2609_;
 wire _2610_;
 wire _2611_;
 wire _2612_;
 wire _2613_;
 wire _2614_;
 wire _2615_;
 wire _2616_;
 wire _2617_;
 wire _2618_;
 wire _2619_;
 wire _2620_;
 wire _2621_;
 wire _2622_;
 wire _2623_;
 wire _2624_;
 wire _2625_;
 wire _2626_;
 wire _2627_;
 wire _2628_;
 wire _2629_;
 wire _2630_;
 wire _2631_;
 wire _2632_;
 wire _2633_;
 wire _2634_;
 wire _2635_;
 wire _2636_;
 wire _2637_;
 wire _2638_;
 wire _2639_;
 wire _2640_;
 wire _2641_;
 wire _2642_;
 wire _2643_;
 wire _2644_;
 wire _2645_;
 wire _2646_;
 wire _2647_;
 wire _2648_;
 wire _2649_;
 wire _2650_;
 wire _2651_;
 wire _2652_;
 wire _2653_;
 wire _2654_;
 wire _2655_;
 wire _2656_;
 wire _2657_;
 wire _2658_;
 wire _2659_;
 wire _2660_;
 wire _2661_;
 wire _2662_;
 wire _2663_;
 wire _2664_;
 wire _2665_;
 wire _2666_;
 wire _2667_;
 wire _2668_;
 wire _2669_;
 wire _2670_;
 wire _2671_;
 wire _2672_;
 wire _2673_;
 wire _2674_;
 wire _2675_;
 wire _2676_;
 wire _2677_;
 wire _2678_;
 wire _2679_;
 wire _2680_;
 wire _2681_;
 wire _2682_;
 wire _2683_;
 wire _2684_;
 wire _2685_;
 wire _2686_;
 wire _2687_;
 wire _2688_;
 wire _2689_;
 wire _2690_;
 wire _2691_;
 wire _2692_;
 wire _2693_;
 wire _2694_;
 wire _2695_;
 wire _2696_;
 wire _2697_;
 wire _2698_;
 wire _2699_;
 wire _2700_;
 wire _2701_;
 wire _2702_;
 wire _2703_;
 wire _2704_;
 wire _2705_;
 wire _2706_;
 wire _2707_;
 wire _2708_;
 wire _2709_;
 wire _2710_;
 wire _2711_;
 wire _2712_;
 wire _2713_;
 wire _2714_;
 wire _2715_;
 wire _2716_;
 wire _2717_;
 wire _2718_;
 wire _2719_;
 wire _2720_;
 wire _2721_;
 wire _2722_;
 wire _2723_;
 wire _2724_;
 wire _2725_;
 wire _2726_;
 wire _2727_;
 wire _2728_;
 wire _2729_;
 wire _2730_;
 wire _2731_;
 wire _2732_;
 wire _2733_;
 wire _2734_;
 wire _2735_;
 wire _2736_;
 wire _2737_;
 wire _2738_;
 wire _2739_;
 wire _2740_;
 wire _2741_;
 wire _2742_;
 wire _2743_;
 wire _2744_;
 wire _2745_;
 wire _2746_;
 wire _2747_;
 wire _2748_;
 wire _2749_;
 wire _2750_;
 wire _2751_;
 wire _2752_;
 wire _2753_;
 wire _2754_;
 wire _2755_;
 wire _2756_;
 wire _2757_;
 wire _2758_;
 wire _2759_;
 wire _2760_;
 wire _2761_;
 wire _2762_;
 wire _2763_;
 wire _2764_;
 wire _2765_;
 wire _2766_;
 wire _2767_;
 wire _2768_;
 wire _2769_;
 wire _2770_;
 wire _2771_;
 wire _2772_;
 wire _2773_;
 wire _2774_;
 wire _2775_;
 wire _2776_;
 wire _2777_;
 wire _2778_;
 wire _2779_;
 wire _2780_;
 wire _2781_;
 wire _2782_;
 wire _2783_;
 wire _2784_;
 wire _2785_;
 wire _2786_;
 wire _2787_;
 wire _2788_;
 wire _2789_;
 wire _2790_;
 wire _2791_;
 wire _2792_;
 wire _2793_;
 wire _2794_;
 wire _2795_;
 wire _2796_;
 wire _2797_;
 wire _2798_;
 wire _2799_;
 wire _2800_;
 wire _2801_;
 wire _2802_;
 wire _2803_;
 wire _2804_;
 wire _2805_;
 wire _2806_;
 wire _2807_;
 wire _2808_;
 wire _2809_;
 wire _2810_;
 wire _2811_;
 wire _2812_;
 wire _2813_;
 wire _2814_;
 wire _2815_;
 wire _2816_;
 wire _2817_;
 wire _2818_;
 wire _2819_;
 wire _2820_;
 wire _2821_;
 wire _2822_;
 wire _2823_;
 wire _2824_;
 wire _2825_;
 wire _2826_;
 wire _2827_;
 wire _2828_;
 wire _2829_;
 wire _2830_;
 wire _2831_;
 wire _2832_;
 wire _2833_;
 wire _2834_;
 wire _2835_;
 wire _2836_;
 wire _2837_;
 wire _2838_;
 wire _2839_;
 wire _2840_;
 wire _2841_;
 wire _2842_;
 wire _2843_;
 wire _2844_;
 wire _2845_;
 wire _2846_;
 wire _2847_;
 wire _2848_;
 wire _2849_;
 wire _2850_;
 wire _2851_;
 wire _2852_;
 wire _2853_;
 wire _2854_;
 wire _2855_;
 wire _2856_;
 wire _2857_;
 wire _2858_;
 wire _2859_;
 wire _2860_;
 wire _2861_;
 wire _2862_;
 wire _2863_;
 wire _2864_;
 wire _2865_;
 wire _2866_;
 wire _2867_;
 wire _2868_;
 wire _2869_;
 wire _2870_;
 wire _2871_;
 wire _2872_;
 wire _2873_;
 wire _2874_;
 wire _2875_;
 wire _2876_;
 wire _2877_;
 wire _2878_;
 wire _2879_;
 wire _2880_;
 wire _2881_;
 wire _2882_;
 wire _2883_;
 wire _2884_;
 wire _2885_;
 wire _2886_;
 wire _2887_;
 wire _2888_;
 wire _2889_;
 wire _2890_;
 wire _2891_;
 wire _2892_;
 wire _2893_;
 wire _2894_;
 wire _2895_;
 wire _2896_;
 wire _2897_;
 wire _2898_;
 wire _2899_;
 wire _2900_;
 wire _2901_;
 wire _2902_;
 wire _2903_;
 wire _2904_;
 wire _2905_;
 wire _2906_;
 wire _2907_;
 wire _2908_;
 wire _2909_;
 wire _2910_;
 wire _2911_;
 wire _2912_;
 wire _2913_;
 wire _2914_;
 wire _2915_;
 wire _2916_;
 wire _2917_;
 wire _2918_;
 wire _2919_;
 wire _2920_;
 wire _2921_;
 wire _2922_;
 wire _2923_;
 wire _2924_;
 wire _2925_;
 wire _2926_;
 wire _2927_;
 wire _2928_;
 wire _2929_;
 wire _2930_;
 wire _2931_;
 wire _2932_;
 wire _2933_;
 wire _2934_;
 wire _2935_;
 wire _2936_;
 wire _2937_;
 wire _2938_;
 wire _2939_;
 wire _2940_;
 wire _2941_;
 wire _2942_;
 wire _2943_;
 wire _2944_;
 wire _2945_;
 wire _2946_;
 wire _2947_;
 wire _2948_;
 wire _2949_;
 wire _2950_;
 wire _2951_;
 wire _2952_;
 wire _2953_;
 wire _2954_;
 wire _2955_;
 wire _2956_;
 wire _2957_;
 wire _2958_;
 wire _2959_;
 wire _2960_;
 wire _2961_;
 wire _2962_;
 wire _2963_;
 wire _2964_;
 wire _2965_;
 wire _2966_;
 wire _2967_;
 wire _2968_;
 wire _2969_;
 wire _2970_;
 wire _2971_;
 wire _2972_;
 wire _2973_;
 wire _2974_;
 wire _2975_;
 wire _2976_;
 wire _2977_;
 wire _2978_;
 wire _2979_;
 wire _2980_;
 wire _2981_;
 wire _2982_;
 wire _2983_;
 wire _2984_;
 wire _2985_;
 wire _2986_;
 wire _2987_;
 wire _2988_;
 wire _2989_;
 wire _2990_;
 wire _2991_;
 wire _2992_;
 wire _2993_;
 wire _2994_;
 wire _2995_;
 wire _2996_;
 wire _2997_;
 wire _2998_;
 wire _2999_;
 wire _3000_;
 wire _3001_;
 wire _3002_;
 wire _3003_;
 wire _3004_;
 wire _3005_;
 wire _3006_;
 wire _3007_;
 wire _3008_;
 wire _3009_;
 wire _3010_;
 wire _3011_;
 wire _3012_;
 wire _3013_;
 wire _3014_;
 wire _3015_;
 wire _3016_;
 wire _3017_;
 wire _3018_;
 wire _3019_;
 wire _3020_;
 wire _3021_;
 wire _3022_;
 wire _3023_;
 wire _3024_;
 wire _3025_;
 wire _3026_;
 wire _3027_;
 wire _3028_;
 wire _3029_;
 wire _3030_;
 wire _3031_;
 wire _3032_;
 wire _3033_;
 wire _3034_;
 wire _3035_;
 wire _3036_;
 wire _3037_;
 wire _3038_;
 wire _3039_;
 wire _3040_;
 wire _3041_;
 wire _3042_;
 wire _3043_;
 wire _3044_;
 wire _3045_;
 wire _3046_;
 wire _3047_;
 wire _3048_;
 wire _3049_;
 wire _3050_;
 wire _3051_;
 wire _3052_;
 wire _3053_;
 wire _3054_;
 wire _3055_;
 wire _3056_;
 wire _3057_;
 wire _3058_;
 wire _3059_;
 wire _3060_;
 wire _3061_;
 wire _3062_;
 wire _3063_;
 wire _3064_;
 wire _3065_;
 wire _3066_;
 wire _3067_;
 wire _3068_;
 wire _3069_;
 wire _3070_;
 wire _3071_;
 wire _3072_;
 wire _3073_;
 wire _3074_;
 wire _3075_;
 wire _3076_;
 wire _3077_;
 wire _3078_;
 wire _3079_;
 wire _3080_;
 wire _3081_;
 wire _3082_;
 wire _3083_;
 wire _3084_;
 wire _3085_;
 wire _3086_;
 wire _3087_;
 wire _3088_;
 wire _3089_;
 wire _3090_;
 wire _3091_;
 wire _3092_;
 wire _3093_;
 wire _3094_;
 wire _3095_;
 wire _3096_;
 wire _3097_;
 wire _3098_;
 wire _3099_;
 wire _3100_;
 wire _3101_;
 wire _3102_;
 wire _3103_;
 wire _3104_;
 wire _3105_;
 wire _3106_;
 wire _3107_;
 wire _3108_;
 wire _3109_;
 wire _3110_;
 wire _3111_;
 wire _3112_;
 wire _3113_;
 wire _3114_;
 wire _3115_;
 wire _3116_;
 wire _3117_;
 wire _3118_;
 wire _3119_;
 wire _3120_;
 wire _3121_;
 wire _3122_;
 wire _3123_;
 wire _3124_;
 wire _3125_;
 wire _3126_;
 wire _3127_;
 wire _3128_;
 wire _3129_;
 wire _3130_;
 wire _3131_;
 wire _3132_;
 wire _3133_;
 wire _3134_;
 wire _3135_;
 wire _3136_;
 wire _3137_;
 wire _3138_;
 wire _3139_;
 wire _3140_;
 wire _3141_;
 wire _3142_;
 wire _3143_;
 wire _3144_;
 wire _3145_;
 wire _3146_;
 wire _3147_;
 wire _3148_;
 wire _3149_;
 wire _3150_;
 wire _3151_;
 wire _3152_;
 wire _3153_;
 wire _3154_;
 wire _3155_;
 wire _3156_;
 wire _3157_;
 wire _3158_;
 wire _3159_;
 wire _3160_;
 wire _3161_;
 wire _3162_;
 wire _3163_;
 wire _3164_;
 wire _3165_;
 wire _3166_;
 wire _3167_;
 wire _3168_;
 wire _3169_;
 wire _3170_;
 wire _3171_;
 wire _3172_;
 wire _3173_;
 wire _3174_;
 wire _3175_;
 wire _3176_;
 wire _3177_;
 wire _3178_;
 wire _3179_;
 wire _3180_;
 wire _3181_;
 wire _3182_;
 wire _3183_;
 wire _3184_;
 wire _3185_;
 wire _3186_;
 wire _3187_;
 wire _3188_;
 wire _3189_;
 wire _3190_;
 wire _3191_;
 wire _3192_;
 wire _3193_;
 wire _3194_;
 wire _3195_;
 wire _3196_;
 wire _3197_;
 wire _3198_;
 wire _3199_;
 wire _3200_;
 wire _3201_;
 wire _3202_;
 wire _3203_;
 wire _3204_;
 wire _3205_;
 wire _3206_;
 wire _3207_;
 wire _3208_;
 wire _3209_;
 wire _3210_;
 wire _3211_;
 wire _3212_;
 wire _3213_;
 wire _3214_;
 wire _3215_;
 wire _3216_;
 wire _3217_;
 wire _3218_;
 wire _3219_;
 wire _3220_;
 wire _3221_;
 wire _3222_;
 wire _3223_;
 wire _3224_;
 wire _3225_;
 wire _3226_;
 wire _3227_;
 wire _3228_;
 wire _3229_;
 wire _3230_;
 wire _3231_;
 wire _3232_;
 wire _3233_;
 wire _3234_;
 wire _3235_;
 wire _3236_;
 wire _3237_;
 wire _3238_;
 wire _3239_;
 wire _3240_;
 wire _3241_;
 wire _3242_;
 wire _3243_;
 wire _3244_;
 wire _3245_;
 wire _3246_;
 wire _3247_;
 wire _3248_;
 wire _3249_;
 wire _3250_;
 wire _3251_;
 wire _3252_;
 wire _3253_;
 wire _3254_;
 wire _3255_;
 wire _3256_;
 wire _3257_;
 wire _3258_;
 wire _3259_;
 wire _3260_;
 wire _3261_;
 wire _3262_;
 wire _3263_;
 wire _3264_;
 wire _3265_;
 wire _3266_;
 wire _3267_;
 wire _3268_;
 wire _3269_;
 wire _3270_;
 wire _3271_;
 wire _3272_;
 wire _3273_;
 wire _3274_;
 wire _3275_;
 wire _3276_;
 wire _3277_;
 wire _3278_;
 wire _3279_;
 wire _3280_;
 wire _3281_;
 wire _3282_;
 wire _3283_;
 wire _3284_;
 wire _3285_;
 wire _3286_;
 wire _3287_;
 wire _3288_;
 wire _3289_;
 wire _3290_;
 wire _3291_;
 wire _3292_;
 wire _3293_;
 wire _3294_;
 wire _3295_;
 wire _3296_;
 wire _3297_;
 wire _3298_;
 wire _3299_;
 wire _3300_;
 wire _3301_;
 wire _3302_;
 wire _3303_;
 wire _3304_;
 wire _3305_;
 wire _3306_;
 wire _3307_;
 wire _3308_;
 wire _3309_;
 wire _3310_;
 wire _3311_;
 wire _3312_;
 wire _3313_;
 wire _3314_;
 wire _3315_;
 wire _3316_;
 wire _3317_;
 wire _3318_;
 wire _3319_;
 wire _3320_;
 wire _3321_;
 wire _3322_;
 wire _3323_;
 wire _3324_;
 wire _3325_;
 wire _3326_;
 wire _3327_;
 wire _3328_;
 wire _3329_;
 wire _3330_;
 wire _3331_;
 wire _3332_;
 wire _3333_;
 wire _3334_;
 wire _3335_;
 wire _3336_;
 wire _3337_;
 wire _3338_;
 wire _3339_;
 wire _3340_;
 wire _3341_;
 wire _3342_;
 wire _3343_;
 wire _3344_;
 wire _3345_;
 wire _3346_;
 wire _3347_;
 wire _3348_;
 wire _3349_;
 wire _3350_;
 wire _3351_;
 wire _3352_;
 wire _3353_;
 wire _3354_;
 wire _3355_;
 wire _3356_;
 wire _3357_;
 wire _3358_;
 wire _3359_;
 wire _3360_;
 wire _3361_;
 wire _3362_;
 wire _3363_;
 wire _3364_;
 wire _3365_;
 wire _3366_;
 wire _3367_;
 wire _3368_;
 wire _3369_;
 wire _3370_;
 wire _3371_;
 wire _3372_;
 wire _3373_;
 wire _3374_;
 wire _3375_;
 wire _3376_;
 wire _3377_;
 wire _3378_;
 wire _3379_;
 wire _3380_;
 wire _3381_;
 wire _3382_;
 wire _3383_;
 wire _3384_;
 wire _3385_;
 wire _3386_;
 wire _3387_;
 wire _3388_;
 wire _3389_;
 wire _3390_;
 wire _3391_;
 wire _3392_;
 wire _3393_;
 wire _3394_;
 wire _3395_;
 wire _3396_;
 wire _3397_;
 wire _3398_;
 wire _3399_;
 wire _3400_;
 wire _3401_;
 wire _3402_;
 wire _3403_;
 wire _3404_;
 wire _3405_;
 wire _3406_;
 wire _3407_;
 wire _3408_;
 wire _3409_;
 wire _3410_;
 wire _3411_;
 wire _3412_;
 wire _3413_;
 wire _3414_;
 wire _3415_;
 wire _3416_;
 wire _3417_;
 wire _3418_;
 wire _3419_;
 wire _3420_;
 wire _3421_;
 wire _3422_;
 wire _3423_;
 wire _3424_;
 wire _3425_;
 wire _3426_;
 wire _3427_;
 wire _3428_;
 wire _3429_;
 wire _3430_;
 wire _3431_;
 wire _3432_;
 wire _3433_;
 wire _3434_;
 wire _3435_;
 wire _3436_;
 wire _3437_;
 wire _3438_;
 wire _3439_;
 wire _3440_;
 wire _3441_;
 wire _3442_;
 wire _3443_;
 wire _3444_;
 wire _3445_;
 wire _3446_;
 wire _3447_;
 wire _3448_;
 wire _3449_;
 wire _3450_;
 wire _3451_;
 wire _3452_;
 wire _3453_;
 wire _3454_;
 wire _3455_;
 wire _3456_;
 wire _3457_;
 wire _3458_;
 wire _3459_;
 wire _3460_;
 wire _3461_;
 wire _3462_;
 wire _3463_;
 wire _3464_;
 wire _3465_;
 wire _3466_;
 wire _3467_;
 wire _3468_;
 wire _3469_;
 wire _3470_;
 wire _3471_;
 wire _3472_;
 wire _3473_;
 wire _3474_;
 wire _3475_;
 wire _3476_;
 wire _3477_;
 wire _3478_;
 wire _3479_;
 wire _3480_;
 wire _3481_;
 wire _3482_;
 wire _3483_;
 wire _3484_;
 wire _3485_;
 wire _3486_;
 wire _3487_;
 wire _3488_;
 wire _3489_;
 wire _3490_;
 wire _3491_;
 wire _3492_;
 wire _3493_;
 wire _3494_;
 wire _3495_;
 wire _3496_;
 wire _3497_;
 wire _3498_;
 wire _3499_;
 wire _3500_;
 wire _3501_;
 wire _3502_;
 wire _3503_;
 wire _3504_;
 wire _3505_;
 wire _3506_;
 wire _3507_;
 wire _3508_;
 wire _3509_;
 wire _3510_;
 wire _3511_;
 wire _3512_;
 wire _3513_;
 wire _3514_;
 wire _3515_;
 wire _3516_;
 wire _3517_;
 wire _3518_;
 wire _3519_;
 wire _3520_;
 wire _3521_;
 wire _3522_;
 wire _3523_;
 wire _3524_;
 wire _3525_;
 wire _3526_;
 wire _3527_;
 wire _3528_;
 wire _3529_;
 wire _3530_;
 wire _3531_;
 wire _3532_;
 wire _3533_;
 wire _3534_;
 wire _3535_;
 wire _3536_;
 wire _3537_;
 wire _3538_;
 wire _3539_;
 wire _3540_;
 wire _3541_;
 wire _3542_;
 wire _3543_;
 wire _3544_;
 wire _3545_;
 wire _3546_;
 wire _3547_;
 wire _3548_;
 wire _3549_;
 wire _3550_;
 wire _3551_;
 wire _3552_;
 wire _3553_;
 wire _3554_;
 wire _3555_;
 wire _3556_;
 wire _3557_;
 wire _3558_;
 wire _3559_;
 wire _3560_;
 wire _3561_;
 wire _3562_;
 wire _3563_;
 wire _3564_;
 wire _3565_;
 wire _3566_;
 wire _3567_;
 wire _3568_;
 wire _3569_;
 wire _3570_;
 wire _3571_;
 wire _3572_;
 wire _3573_;
 wire _3574_;
 wire _3575_;
 wire _3576_;
 wire _3577_;
 wire _3578_;
 wire _3579_;
 wire _3580_;
 wire _3581_;
 wire _3582_;
 wire _3583_;
 wire _3584_;
 wire _3585_;
 wire _3586_;
 wire _3587_;
 wire _3588_;
 wire _3589_;
 wire _3590_;
 wire _3591_;
 wire _3592_;
 wire _3593_;
 wire _3594_;
 wire _3595_;
 wire _3596_;
 wire _3597_;
 wire _3598_;
 wire _3599_;
 wire _3600_;
 wire _3601_;
 wire _3602_;
 wire _3603_;
 wire _3604_;
 wire _3605_;
 wire _3606_;
 wire _3607_;
 wire _3608_;
 wire _3609_;
 wire _3610_;
 wire _3611_;
 wire _3612_;
 wire _3613_;
 wire _3614_;
 wire _3615_;
 wire _3616_;
 wire _3617_;
 wire _3618_;
 wire _3619_;
 wire _3620_;
 wire _3621_;
 wire _3622_;
 wire _3623_;
 wire _3624_;
 wire _3625_;
 wire _3626_;
 wire _3627_;
 wire _3628_;
 wire _3629_;
 wire _3630_;
 wire _3631_;
 wire _3632_;
 wire _3633_;
 wire _3634_;
 wire _3635_;
 wire _3636_;
 wire _3637_;
 wire _3638_;
 wire _3639_;
 wire _3640_;
 wire _3641_;
 wire _3642_;
 wire _3643_;
 wire _3644_;
 wire _3645_;
 wire _3646_;
 wire _3647_;
 wire _3648_;
 wire _3649_;
 wire _3650_;
 wire _3651_;
 wire _3652_;
 wire _3653_;
 wire _3654_;
 wire _3655_;
 wire _3656_;
 wire _3657_;
 wire _3658_;
 wire _3659_;
 wire _3660_;
 wire _3661_;
 wire _3662_;
 wire _3663_;
 wire _3664_;
 wire _3665_;
 wire _3666_;
 wire _3667_;
 wire _3668_;
 wire _3669_;
 wire _3670_;
 wire _3671_;
 wire burst_overrun;
 wire core_bypass;
 wire core_rst_n_in;
 wire core_rst_n_out;
 wire core_sd_in;
 wire core_soft_hard;
 wire \core_thr_sel[0] ;
 wire \core_thr_sel[1] ;
 wire \core_thr_sel[2] ;
 wire \cycle_count[0] ;
 wire \cycle_count[10] ;
 wire \cycle_count[11] ;
 wire \cycle_count[1] ;
 wire \cycle_count[2] ;
 wire \cycle_count[3] ;
 wire \cycle_count[4] ;
 wire \cycle_count[5] ;
 wire \cycle_count[6] ;
 wire \cycle_count[7] ;
 wire \cycle_count[8] ;
 wire \cycle_count[9] ;
 wire frame_done;
 wire \tx_pcm_16[0] ;
 wire \tx_pcm_16[10] ;
 wire \tx_pcm_16[11] ;
 wire \tx_pcm_16[12] ;
 wire \tx_pcm_16[13] ;
 wire \tx_pcm_16[14] ;
 wire \tx_pcm_16[15] ;
 wire \tx_pcm_16[1] ;
 wire \tx_pcm_16[2] ;
 wire \tx_pcm_16[3] ;
 wire \tx_pcm_16[4] ;
 wire \tx_pcm_16[5] ;
 wire \tx_pcm_16[6] ;
 wire \tx_pcm_16[7] ;
 wire \tx_pcm_16[8] ;
 wire \tx_pcm_16[9] ;
 wire \u_core.bclk_fall ;
 wire \u_core.bclk_rise ;
 wire \u_core.buf_rd_data[0] ;
 wire \u_core.buf_rd_data[10] ;
 wire \u_core.buf_rd_data[11] ;
 wire \u_core.buf_rd_data[12] ;
 wire \u_core.buf_rd_data[13] ;
 wire \u_core.buf_rd_data[14] ;
 wire \u_core.buf_rd_data[15] ;
 wire \u_core.buf_rd_data[16] ;
 wire \u_core.buf_rd_data[1] ;
 wire \u_core.buf_rd_data[2] ;
 wire \u_core.buf_rd_data[3] ;
 wire \u_core.buf_rd_data[4] ;
 wire \u_core.buf_rd_data[5] ;
 wire \u_core.buf_rd_data[6] ;
 wire \u_core.buf_rd_data[7] ;
 wire \u_core.buf_rd_data[8] ;
 wire \u_core.buf_rd_data[9] ;
 wire \u_core.byp_sync_0 ;
 wire \u_core.byp_sync_1 ;
 wire \u_core.bypass_lat ;
 wire \u_core.cfg_sync_cnt[0] ;
 wire \u_core.cfg_sync_cnt[1] ;
 wire \u_core.comfort_floor_lat ;
 wire \u_core.first_frame_ready ;
 wire \u_core.frame_full_pulse ;
 wire \u_core.mux_buf_wr_data[0] ;
 wire \u_core.mux_buf_wr_data[10] ;
 wire \u_core.mux_buf_wr_data[11] ;
 wire \u_core.mux_buf_wr_data[12] ;
 wire \u_core.mux_buf_wr_data[13] ;
 wire \u_core.mux_buf_wr_data[14] ;
 wire \u_core.mux_buf_wr_data[15] ;
 wire \u_core.mux_buf_wr_data[16] ;
 wire \u_core.mux_buf_wr_data[1] ;
 wire \u_core.mux_buf_wr_data[2] ;
 wire \u_core.mux_buf_wr_data[3] ;
 wire \u_core.mux_buf_wr_data[4] ;
 wire \u_core.mux_buf_wr_data[5] ;
 wire \u_core.mux_buf_wr_data[6] ;
 wire \u_core.mux_buf_wr_data[7] ;
 wire \u_core.mux_buf_wr_data[8] ;
 wire \u_core.mux_buf_wr_data[9] ;
 wire \u_core.rst_sync_0 ;
 wire \u_core.rx_raw_sample_19[0] ;
 wire \u_core.rx_raw_sample_19[10] ;
 wire \u_core.rx_raw_sample_19[11] ;
 wire \u_core.rx_raw_sample_19[12] ;
 wire \u_core.rx_raw_sample_19[13] ;
 wire \u_core.rx_raw_sample_19[14] ;
 wire \u_core.rx_raw_sample_19[15] ;
 wire \u_core.rx_raw_sample_19[1] ;
 wire \u_core.rx_raw_sample_19[2] ;
 wire \u_core.rx_raw_sample_19[3] ;
 wire \u_core.rx_raw_sample_19[4] ;
 wire \u_core.rx_raw_sample_19[5] ;
 wire \u_core.rx_raw_sample_19[6] ;
 wire \u_core.rx_raw_sample_19[7] ;
 wire \u_core.rx_raw_sample_19[8] ;
 wire \u_core.rx_raw_sample_19[9] ;
 wire \u_core.rx_raw_valid ;
 wire \u_core.sample_idx[0] ;
 wire \u_core.sample_idx[1] ;
 wire \u_core.sample_idx[2] ;
 wire \u_core.sample_idx[3] ;
 wire \u_core.sample_wr_addr[0] ;
 wire \u_core.sample_wr_addr[1] ;
 wire \u_core.sample_wr_addr[2] ;
 wire \u_core.sample_wr_addr[3] ;
 wire \u_core.sample_wr_data[0] ;
 wire \u_core.sample_wr_data[10] ;
 wire \u_core.sample_wr_data[11] ;
 wire \u_core.sample_wr_data[12] ;
 wire \u_core.sample_wr_data[13] ;
 wire \u_core.sample_wr_data[14] ;
 wire \u_core.sample_wr_data[15] ;
 wire \u_core.sample_wr_data[1] ;
 wire \u_core.sample_wr_data[2] ;
 wire \u_core.sample_wr_data[3] ;
 wire \u_core.sample_wr_data[4] ;
 wire \u_core.sample_wr_data[5] ;
 wire \u_core.sample_wr_data[6] ;
 wire \u_core.sample_wr_data[7] ;
 wire \u_core.sample_wr_data[8] ;
 wire \u_core.sample_wr_data[9] ;
 wire \u_core.sample_wr_en ;
 wire \u_core.seq_buf_rd_addr[0] ;
 wire \u_core.seq_buf_rd_addr[1] ;
 wire \u_core.seq_buf_rd_addr[2] ;
 wire \u_core.seq_buf_rd_addr[3] ;
 wire \u_core.seq_buf_we ;
 wire \u_core.seq_buf_wr_addr[0] ;
 wire \u_core.seq_buf_wr_addr[1] ;
 wire \u_core.seq_buf_wr_addr[2] ;
 wire \u_core.seq_buf_wr_addr[3] ;
 wire \u_core.seq_buf_wr_data[0] ;
 wire \u_core.seq_buf_wr_data[10] ;
 wire \u_core.seq_buf_wr_data[11] ;
 wire \u_core.seq_buf_wr_data[12] ;
 wire \u_core.seq_buf_wr_data[13] ;
 wire \u_core.seq_buf_wr_data[14] ;
 wire \u_core.seq_buf_wr_data[15] ;
 wire \u_core.seq_buf_wr_data[16] ;
 wire \u_core.seq_buf_wr_data[1] ;
 wire \u_core.seq_buf_wr_data[2] ;
 wire \u_core.seq_buf_wr_data[3] ;
 wire \u_core.seq_buf_wr_data[4] ;
 wire \u_core.seq_buf_wr_data[5] ;
 wire \u_core.seq_buf_wr_data[6] ;
 wire \u_core.seq_buf_wr_data[7] ;
 wire \u_core.seq_buf_wr_data[8] ;
 wire \u_core.seq_buf_wr_data[9] ;
 wire \u_core.sh_sync_0 ;
 wire \u_core.sh_sync_1 ;
 wire \u_core.soft_hard_lat ;
 wire \u_core.status_div[0] ;
 wire \u_core.status_div[1] ;
 wire \u_core.status_div[2] ;
 wire \u_core.status_div[3] ;
 wire \u_core.status_div[4] ;
 wire \u_core.thr_sel_lat[0] ;
 wire \u_core.thr_sel_lat[1] ;
 wire \u_core.thr_sel_lat[2] ;
 wire \u_core.thr_stable[0] ;
 wire \u_core.thr_stable[1] ;
 wire \u_core.thr_stable[2] ;
 wire \u_core.thr_sync_0[0] ;
 wire \u_core.thr_sync_0[1] ;
 wire \u_core.thr_sync_0[2] ;
 wire \u_core.thr_sync_1[0] ;
 wire \u_core.thr_sync_1[1] ;
 wire \u_core.thr_sync_1[2] ;
 wire \u_core.thr_sync_2[0] ;
 wire \u_core.thr_sync_2[1] ;
 wire \u_core.thr_sync_2[2] ;
 wire \u_core.tick_cnt[0] ;
 wire \u_core.tick_cnt[1] ;
 wire \u_core.tick_cnt[2] ;
 wire \u_core.tick_cnt[3] ;
 wire \u_core.tick_cnt[4] ;
 wire \u_core.tick_cnt[5] ;
 wire \u_core.u_clk_gen.div_cnt[0] ;
 wire \u_core.u_clk_gen.div_cnt[1] ;
 wire \u_core.u_clk_gen.div_cnt[2] ;
 wire \u_core.u_clk_gen.div_cnt[3] ;
 wire \u_core.u_dsp_sequencer.cyc[0] ;
 wire \u_core.u_dsp_sequencer.cyc[1] ;
 wire \u_core.u_dsp_sequencer.cyc[2] ;
 wire \u_core.u_dsp_sequencer.cyc[3] ;
 wire \u_core.u_dsp_sequencer.cyc[4] ;
 wire \u_core.u_dsp_sequencer.cyc[5] ;
 wire \u_core.u_dsp_sequencer.cyc[6] ;
 wire \u_core.u_dsp_sequencer.cyc[7] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[0] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[10] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[11] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[12] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[13] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[14] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[15] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[16] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[1] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[2] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[3] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[4] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[5] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[6] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[7] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[8] ;
 wire \u_core.u_dsp_sequencer.d_pipe0[9] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[0] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[10] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[11] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[12] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[13] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[14] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[15] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[16] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[1] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[2] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[3] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[4] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[5] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[6] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[7] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[8] ;
 wire \u_core.u_dsp_sequencer.d_pipe1[9] ;
 wire \u_core.u_dsp_sequencer.d_prev[0] ;
 wire \u_core.u_dsp_sequencer.d_prev[10] ;
 wire \u_core.u_dsp_sequencer.d_prev[11] ;
 wire \u_core.u_dsp_sequencer.d_prev[12] ;
 wire \u_core.u_dsp_sequencer.d_prev[13] ;
 wire \u_core.u_dsp_sequencer.d_prev[14] ;
 wire \u_core.u_dsp_sequencer.d_prev[15] ;
 wire \u_core.u_dsp_sequencer.d_prev[16] ;
 wire \u_core.u_dsp_sequencer.d_prev[1] ;
 wire \u_core.u_dsp_sequencer.d_prev[2] ;
 wire \u_core.u_dsp_sequencer.d_prev[3] ;
 wire \u_core.u_dsp_sequencer.d_prev[4] ;
 wire \u_core.u_dsp_sequencer.d_prev[5] ;
 wire \u_core.u_dsp_sequencer.d_prev[6] ;
 wire \u_core.u_dsp_sequencer.d_prev[7] ;
 wire \u_core.u_dsp_sequencer.d_prev[8] ;
 wire \u_core.u_dsp_sequencer.d_prev[9] ;
 wire \u_core.u_dsp_sequencer.hold_reg[0] ;
 wire \u_core.u_dsp_sequencer.hold_reg[10] ;
 wire \u_core.u_dsp_sequencer.hold_reg[11] ;
 wire \u_core.u_dsp_sequencer.hold_reg[12] ;
 wire \u_core.u_dsp_sequencer.hold_reg[13] ;
 wire \u_core.u_dsp_sequencer.hold_reg[14] ;
 wire \u_core.u_dsp_sequencer.hold_reg[15] ;
 wire \u_core.u_dsp_sequencer.hold_reg[16] ;
 wire \u_core.u_dsp_sequencer.hold_reg[1] ;
 wire \u_core.u_dsp_sequencer.hold_reg[2] ;
 wire \u_core.u_dsp_sequencer.hold_reg[3] ;
 wire \u_core.u_dsp_sequencer.hold_reg[4] ;
 wire \u_core.u_dsp_sequencer.hold_reg[5] ;
 wire \u_core.u_dsp_sequencer.hold_reg[6] ;
 wire \u_core.u_dsp_sequencer.hold_reg[7] ;
 wire \u_core.u_dsp_sequencer.hold_reg[8] ;
 wire \u_core.u_dsp_sequencer.hold_reg[9] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[0] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[10] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[11] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[12] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[13] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[14] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[15] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[16] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[1] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[2] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[3] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[4] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[5] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[6] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[7] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[8] ;
 wire \u_core.u_dsp_sequencer.hold_reg_even[9] ;
 wire \u_core.u_dsp_sequencer.pred_en ;
 wire \u_core.u_dsp_sequencer.pred_out[0] ;
 wire \u_core.u_dsp_sequencer.pred_out[10] ;
 wire \u_core.u_dsp_sequencer.pred_out[11] ;
 wire \u_core.u_dsp_sequencer.pred_out[12] ;
 wire \u_core.u_dsp_sequencer.pred_out[13] ;
 wire \u_core.u_dsp_sequencer.pred_out[14] ;
 wire \u_core.u_dsp_sequencer.pred_out[15] ;
 wire \u_core.u_dsp_sequencer.pred_out[16] ;
 wire \u_core.u_dsp_sequencer.pred_out[1] ;
 wire \u_core.u_dsp_sequencer.pred_out[2] ;
 wire \u_core.u_dsp_sequencer.pred_out[3] ;
 wire \u_core.u_dsp_sequencer.pred_out[4] ;
 wire \u_core.u_dsp_sequencer.pred_out[5] ;
 wire \u_core.u_dsp_sequencer.pred_out[6] ;
 wire \u_core.u_dsp_sequencer.pred_out[7] ;
 wire \u_core.u_dsp_sequencer.pred_out[8] ;
 wire \u_core.u_dsp_sequencer.pred_out[9] ;
 wire \u_core.u_dsp_sequencer.s_reg[0] ;
 wire \u_core.u_dsp_sequencer.s_reg[10] ;
 wire \u_core.u_dsp_sequencer.s_reg[11] ;
 wire \u_core.u_dsp_sequencer.s_reg[12] ;
 wire \u_core.u_dsp_sequencer.s_reg[13] ;
 wire \u_core.u_dsp_sequencer.s_reg[14] ;
 wire \u_core.u_dsp_sequencer.s_reg[15] ;
 wire \u_core.u_dsp_sequencer.s_reg[16] ;
 wire \u_core.u_dsp_sequencer.s_reg[1] ;
 wire \u_core.u_dsp_sequencer.s_reg[2] ;
 wire \u_core.u_dsp_sequencer.s_reg[3] ;
 wire \u_core.u_dsp_sequencer.s_reg[4] ;
 wire \u_core.u_dsp_sequencer.s_reg[5] ;
 wire \u_core.u_dsp_sequencer.s_reg[6] ;
 wire \u_core.u_dsp_sequencer.s_reg[7] ;
 wire \u_core.u_dsp_sequencer.s_reg[8] ;
 wire \u_core.u_dsp_sequencer.s_reg[9] ;
 wire \u_core.u_dsp_sequencer.state[0] ;
 wire \u_core.u_dsp_sequencer.state[1] ;
 wire \u_core.u_dsp_sequencer.state[2] ;
 wire \u_core.u_dsp_sequencer.state[3] ;
 wire \u_core.u_dsp_sequencer.state[4] ;
 wire \u_core.u_dsp_sequencer.state[5] ;
 wire \u_core.u_dsp_sequencer.state[6] ;
 wire \u_core.u_dsp_sequencer.state[7] ;
 wire \u_core.u_dsp_sequencer.state[8] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[0] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[10] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[11] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[12] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[13] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[14] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[15] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[16] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[1] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[2] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[3] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[4] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[5] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[6] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[7] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[8] ;
 wire \u_core.u_dsp_sequencer.thr_coeff_out[9] ;
 wire \u_core.u_dsp_sequencer.thr_valid_in ;
 wire \u_core.u_dsp_sequencer.thr_valid_out ;
 wire \u_core.u_dsp_sequencer.thr_wr_addr_p1[0] ;
 wire \u_core.u_dsp_sequencer.thr_wr_addr_p1[1] ;
 wire \u_core.u_dsp_sequencer.thr_wr_addr_p1[2] ;
 wire \u_core.u_dsp_sequencer.thr_wr_addr_p1[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[10] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[11] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[12] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[13] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[14] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[15] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[16] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[2] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[4] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[5] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[6] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[8] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[9] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[0] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[10] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[11] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[12] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[13] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[14] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[15] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[16] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[2] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[4] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[5] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[6] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[7] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[8] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_target[9] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[10] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[11] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[12] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[13] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[14] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[15] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[16] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[2] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[4] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[5] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[6] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[8] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[9] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[0] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[10] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[11] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[12] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[14] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[16] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[1] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[2] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[4] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[5] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[6] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[7] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[8] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_target[9] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.u1_valid ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_en ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ;
 wire \u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[0] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[10] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[11] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[12] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[13] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[14] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[15] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[16] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[1] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[2] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[3] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[4] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[5] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[6] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[7] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[8] ;
 wire \u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[9] ;
 wire \u_core.u_dsp_sequencer.x_e0[0] ;
 wire \u_core.u_dsp_sequencer.x_e0[10] ;
 wire \u_core.u_dsp_sequencer.x_e0[11] ;
 wire \u_core.u_dsp_sequencer.x_e0[12] ;
 wire \u_core.u_dsp_sequencer.x_e0[13] ;
 wire \u_core.u_dsp_sequencer.x_e0[14] ;
 wire \u_core.u_dsp_sequencer.x_e0[15] ;
 wire \u_core.u_dsp_sequencer.x_e0[16] ;
 wire \u_core.u_dsp_sequencer.x_e0[1] ;
 wire \u_core.u_dsp_sequencer.x_e0[2] ;
 wire \u_core.u_dsp_sequencer.x_e0[3] ;
 wire \u_core.u_dsp_sequencer.x_e0[4] ;
 wire \u_core.u_dsp_sequencer.x_e0[5] ;
 wire \u_core.u_dsp_sequencer.x_e0[6] ;
 wire \u_core.u_dsp_sequencer.x_e0[7] ;
 wire \u_core.u_dsp_sequencer.x_e0[8] ;
 wire \u_core.u_dsp_sequencer.x_e0[9] ;
 wire \u_core.u_dsp_sequencer.x_e_save[0] ;
 wire \u_core.u_dsp_sequencer.x_e_save[10] ;
 wire \u_core.u_dsp_sequencer.x_e_save[11] ;
 wire \u_core.u_dsp_sequencer.x_e_save[12] ;
 wire \u_core.u_dsp_sequencer.x_e_save[13] ;
 wire \u_core.u_dsp_sequencer.x_e_save[14] ;
 wire \u_core.u_dsp_sequencer.x_e_save[15] ;
 wire \u_core.u_dsp_sequencer.x_e_save[16] ;
 wire \u_core.u_dsp_sequencer.x_e_save[1] ;
 wire \u_core.u_dsp_sequencer.x_e_save[2] ;
 wire \u_core.u_dsp_sequencer.x_e_save[3] ;
 wire \u_core.u_dsp_sequencer.x_e_save[4] ;
 wire \u_core.u_dsp_sequencer.x_e_save[5] ;
 wire \u_core.u_dsp_sequencer.x_e_save[6] ;
 wire \u_core.u_dsp_sequencer.x_e_save[7] ;
 wire \u_core.u_dsp_sequencer.x_e_save[8] ;
 wire \u_core.u_dsp_sequencer.x_e_save[9] ;
 wire \u_core.u_dsp_sequencer.x_odd[0] ;
 wire \u_core.u_dsp_sequencer.x_odd[10] ;
 wire \u_core.u_dsp_sequencer.x_odd[11] ;
 wire \u_core.u_dsp_sequencer.x_odd[12] ;
 wire \u_core.u_dsp_sequencer.x_odd[13] ;
 wire \u_core.u_dsp_sequencer.x_odd[14] ;
 wire \u_core.u_dsp_sequencer.x_odd[15] ;
 wire \u_core.u_dsp_sequencer.x_odd[16] ;
 wire \u_core.u_dsp_sequencer.x_odd[1] ;
 wire \u_core.u_dsp_sequencer.x_odd[2] ;
 wire \u_core.u_dsp_sequencer.x_odd[3] ;
 wire \u_core.u_dsp_sequencer.x_odd[4] ;
 wire \u_core.u_dsp_sequencer.x_odd[5] ;
 wire \u_core.u_dsp_sequencer.x_odd[6] ;
 wire \u_core.u_dsp_sequencer.x_odd[7] ;
 wire \u_core.u_dsp_sequencer.x_odd[8] ;
 wire \u_core.u_dsp_sequencer.x_odd[9] ;
 wire \u_core.u_frame_buffer.mem_q[0][0] ;
 wire \u_core.u_frame_buffer.mem_q[0][10] ;
 wire \u_core.u_frame_buffer.mem_q[0][11] ;
 wire \u_core.u_frame_buffer.mem_q[0][12] ;
 wire \u_core.u_frame_buffer.mem_q[0][13] ;
 wire \u_core.u_frame_buffer.mem_q[0][14] ;
 wire \u_core.u_frame_buffer.mem_q[0][15] ;
 wire \u_core.u_frame_buffer.mem_q[0][16] ;
 wire \u_core.u_frame_buffer.mem_q[0][1] ;
 wire \u_core.u_frame_buffer.mem_q[0][2] ;
 wire \u_core.u_frame_buffer.mem_q[0][3] ;
 wire \u_core.u_frame_buffer.mem_q[0][4] ;
 wire \u_core.u_frame_buffer.mem_q[0][5] ;
 wire \u_core.u_frame_buffer.mem_q[0][6] ;
 wire \u_core.u_frame_buffer.mem_q[0][7] ;
 wire \u_core.u_frame_buffer.mem_q[0][8] ;
 wire \u_core.u_frame_buffer.mem_q[0][9] ;
 wire \u_core.u_frame_buffer.mem_q[10][0] ;
 wire \u_core.u_frame_buffer.mem_q[10][10] ;
 wire \u_core.u_frame_buffer.mem_q[10][11] ;
 wire \u_core.u_frame_buffer.mem_q[10][12] ;
 wire \u_core.u_frame_buffer.mem_q[10][13] ;
 wire \u_core.u_frame_buffer.mem_q[10][14] ;
 wire \u_core.u_frame_buffer.mem_q[10][15] ;
 wire \u_core.u_frame_buffer.mem_q[10][16] ;
 wire \u_core.u_frame_buffer.mem_q[10][1] ;
 wire \u_core.u_frame_buffer.mem_q[10][2] ;
 wire \u_core.u_frame_buffer.mem_q[10][3] ;
 wire \u_core.u_frame_buffer.mem_q[10][4] ;
 wire \u_core.u_frame_buffer.mem_q[10][5] ;
 wire \u_core.u_frame_buffer.mem_q[10][6] ;
 wire \u_core.u_frame_buffer.mem_q[10][7] ;
 wire \u_core.u_frame_buffer.mem_q[10][8] ;
 wire \u_core.u_frame_buffer.mem_q[10][9] ;
 wire \u_core.u_frame_buffer.mem_q[11][0] ;
 wire \u_core.u_frame_buffer.mem_q[11][10] ;
 wire \u_core.u_frame_buffer.mem_q[11][11] ;
 wire \u_core.u_frame_buffer.mem_q[11][12] ;
 wire \u_core.u_frame_buffer.mem_q[11][13] ;
 wire \u_core.u_frame_buffer.mem_q[11][14] ;
 wire \u_core.u_frame_buffer.mem_q[11][15] ;
 wire \u_core.u_frame_buffer.mem_q[11][16] ;
 wire \u_core.u_frame_buffer.mem_q[11][1] ;
 wire \u_core.u_frame_buffer.mem_q[11][2] ;
 wire \u_core.u_frame_buffer.mem_q[11][3] ;
 wire \u_core.u_frame_buffer.mem_q[11][4] ;
 wire \u_core.u_frame_buffer.mem_q[11][5] ;
 wire \u_core.u_frame_buffer.mem_q[11][6] ;
 wire \u_core.u_frame_buffer.mem_q[11][7] ;
 wire \u_core.u_frame_buffer.mem_q[11][8] ;
 wire \u_core.u_frame_buffer.mem_q[11][9] ;
 wire \u_core.u_frame_buffer.mem_q[12][0] ;
 wire \u_core.u_frame_buffer.mem_q[12][10] ;
 wire \u_core.u_frame_buffer.mem_q[12][11] ;
 wire \u_core.u_frame_buffer.mem_q[12][12] ;
 wire \u_core.u_frame_buffer.mem_q[12][13] ;
 wire \u_core.u_frame_buffer.mem_q[12][14] ;
 wire \u_core.u_frame_buffer.mem_q[12][15] ;
 wire \u_core.u_frame_buffer.mem_q[12][16] ;
 wire \u_core.u_frame_buffer.mem_q[12][1] ;
 wire \u_core.u_frame_buffer.mem_q[12][2] ;
 wire \u_core.u_frame_buffer.mem_q[12][3] ;
 wire \u_core.u_frame_buffer.mem_q[12][4] ;
 wire \u_core.u_frame_buffer.mem_q[12][5] ;
 wire \u_core.u_frame_buffer.mem_q[12][6] ;
 wire \u_core.u_frame_buffer.mem_q[12][7] ;
 wire \u_core.u_frame_buffer.mem_q[12][8] ;
 wire \u_core.u_frame_buffer.mem_q[12][9] ;
 wire \u_core.u_frame_buffer.mem_q[13][0] ;
 wire \u_core.u_frame_buffer.mem_q[13][10] ;
 wire \u_core.u_frame_buffer.mem_q[13][11] ;
 wire \u_core.u_frame_buffer.mem_q[13][12] ;
 wire \u_core.u_frame_buffer.mem_q[13][13] ;
 wire \u_core.u_frame_buffer.mem_q[13][14] ;
 wire \u_core.u_frame_buffer.mem_q[13][15] ;
 wire \u_core.u_frame_buffer.mem_q[13][16] ;
 wire \u_core.u_frame_buffer.mem_q[13][1] ;
 wire \u_core.u_frame_buffer.mem_q[13][2] ;
 wire \u_core.u_frame_buffer.mem_q[13][3] ;
 wire \u_core.u_frame_buffer.mem_q[13][4] ;
 wire \u_core.u_frame_buffer.mem_q[13][5] ;
 wire \u_core.u_frame_buffer.mem_q[13][6] ;
 wire \u_core.u_frame_buffer.mem_q[13][7] ;
 wire \u_core.u_frame_buffer.mem_q[13][8] ;
 wire \u_core.u_frame_buffer.mem_q[13][9] ;
 wire \u_core.u_frame_buffer.mem_q[14][0] ;
 wire \u_core.u_frame_buffer.mem_q[14][10] ;
 wire \u_core.u_frame_buffer.mem_q[14][11] ;
 wire \u_core.u_frame_buffer.mem_q[14][12] ;
 wire \u_core.u_frame_buffer.mem_q[14][13] ;
 wire \u_core.u_frame_buffer.mem_q[14][14] ;
 wire \u_core.u_frame_buffer.mem_q[14][15] ;
 wire \u_core.u_frame_buffer.mem_q[14][16] ;
 wire \u_core.u_frame_buffer.mem_q[14][1] ;
 wire \u_core.u_frame_buffer.mem_q[14][2] ;
 wire \u_core.u_frame_buffer.mem_q[14][3] ;
 wire \u_core.u_frame_buffer.mem_q[14][4] ;
 wire \u_core.u_frame_buffer.mem_q[14][5] ;
 wire \u_core.u_frame_buffer.mem_q[14][6] ;
 wire \u_core.u_frame_buffer.mem_q[14][7] ;
 wire \u_core.u_frame_buffer.mem_q[14][8] ;
 wire \u_core.u_frame_buffer.mem_q[14][9] ;
 wire \u_core.u_frame_buffer.mem_q[15][0] ;
 wire \u_core.u_frame_buffer.mem_q[15][10] ;
 wire \u_core.u_frame_buffer.mem_q[15][11] ;
 wire \u_core.u_frame_buffer.mem_q[15][12] ;
 wire \u_core.u_frame_buffer.mem_q[15][13] ;
 wire \u_core.u_frame_buffer.mem_q[15][14] ;
 wire \u_core.u_frame_buffer.mem_q[15][15] ;
 wire \u_core.u_frame_buffer.mem_q[15][16] ;
 wire \u_core.u_frame_buffer.mem_q[15][1] ;
 wire \u_core.u_frame_buffer.mem_q[15][2] ;
 wire \u_core.u_frame_buffer.mem_q[15][3] ;
 wire \u_core.u_frame_buffer.mem_q[15][4] ;
 wire \u_core.u_frame_buffer.mem_q[15][5] ;
 wire \u_core.u_frame_buffer.mem_q[15][6] ;
 wire \u_core.u_frame_buffer.mem_q[15][7] ;
 wire \u_core.u_frame_buffer.mem_q[15][8] ;
 wire \u_core.u_frame_buffer.mem_q[15][9] ;
 wire \u_core.u_frame_buffer.mem_q[1][0] ;
 wire \u_core.u_frame_buffer.mem_q[1][10] ;
 wire \u_core.u_frame_buffer.mem_q[1][11] ;
 wire \u_core.u_frame_buffer.mem_q[1][12] ;
 wire \u_core.u_frame_buffer.mem_q[1][13] ;
 wire \u_core.u_frame_buffer.mem_q[1][14] ;
 wire \u_core.u_frame_buffer.mem_q[1][15] ;
 wire \u_core.u_frame_buffer.mem_q[1][16] ;
 wire \u_core.u_frame_buffer.mem_q[1][1] ;
 wire \u_core.u_frame_buffer.mem_q[1][2] ;
 wire \u_core.u_frame_buffer.mem_q[1][3] ;
 wire \u_core.u_frame_buffer.mem_q[1][4] ;
 wire \u_core.u_frame_buffer.mem_q[1][5] ;
 wire \u_core.u_frame_buffer.mem_q[1][6] ;
 wire \u_core.u_frame_buffer.mem_q[1][7] ;
 wire \u_core.u_frame_buffer.mem_q[1][8] ;
 wire \u_core.u_frame_buffer.mem_q[1][9] ;
 wire \u_core.u_frame_buffer.mem_q[2][0] ;
 wire \u_core.u_frame_buffer.mem_q[2][10] ;
 wire \u_core.u_frame_buffer.mem_q[2][11] ;
 wire \u_core.u_frame_buffer.mem_q[2][12] ;
 wire \u_core.u_frame_buffer.mem_q[2][13] ;
 wire \u_core.u_frame_buffer.mem_q[2][14] ;
 wire \u_core.u_frame_buffer.mem_q[2][15] ;
 wire \u_core.u_frame_buffer.mem_q[2][16] ;
 wire \u_core.u_frame_buffer.mem_q[2][1] ;
 wire \u_core.u_frame_buffer.mem_q[2][2] ;
 wire \u_core.u_frame_buffer.mem_q[2][3] ;
 wire \u_core.u_frame_buffer.mem_q[2][4] ;
 wire \u_core.u_frame_buffer.mem_q[2][5] ;
 wire \u_core.u_frame_buffer.mem_q[2][6] ;
 wire \u_core.u_frame_buffer.mem_q[2][7] ;
 wire \u_core.u_frame_buffer.mem_q[2][8] ;
 wire \u_core.u_frame_buffer.mem_q[2][9] ;
 wire \u_core.u_frame_buffer.mem_q[3][0] ;
 wire \u_core.u_frame_buffer.mem_q[3][10] ;
 wire \u_core.u_frame_buffer.mem_q[3][11] ;
 wire \u_core.u_frame_buffer.mem_q[3][12] ;
 wire \u_core.u_frame_buffer.mem_q[3][13] ;
 wire \u_core.u_frame_buffer.mem_q[3][14] ;
 wire \u_core.u_frame_buffer.mem_q[3][15] ;
 wire \u_core.u_frame_buffer.mem_q[3][16] ;
 wire \u_core.u_frame_buffer.mem_q[3][1] ;
 wire \u_core.u_frame_buffer.mem_q[3][2] ;
 wire \u_core.u_frame_buffer.mem_q[3][3] ;
 wire \u_core.u_frame_buffer.mem_q[3][4] ;
 wire \u_core.u_frame_buffer.mem_q[3][5] ;
 wire \u_core.u_frame_buffer.mem_q[3][6] ;
 wire \u_core.u_frame_buffer.mem_q[3][7] ;
 wire \u_core.u_frame_buffer.mem_q[3][8] ;
 wire \u_core.u_frame_buffer.mem_q[3][9] ;
 wire \u_core.u_frame_buffer.mem_q[4][0] ;
 wire \u_core.u_frame_buffer.mem_q[4][10] ;
 wire \u_core.u_frame_buffer.mem_q[4][11] ;
 wire \u_core.u_frame_buffer.mem_q[4][12] ;
 wire \u_core.u_frame_buffer.mem_q[4][13] ;
 wire \u_core.u_frame_buffer.mem_q[4][14] ;
 wire \u_core.u_frame_buffer.mem_q[4][15] ;
 wire \u_core.u_frame_buffer.mem_q[4][16] ;
 wire \u_core.u_frame_buffer.mem_q[4][1] ;
 wire \u_core.u_frame_buffer.mem_q[4][2] ;
 wire \u_core.u_frame_buffer.mem_q[4][3] ;
 wire \u_core.u_frame_buffer.mem_q[4][4] ;
 wire \u_core.u_frame_buffer.mem_q[4][5] ;
 wire \u_core.u_frame_buffer.mem_q[4][6] ;
 wire \u_core.u_frame_buffer.mem_q[4][7] ;
 wire \u_core.u_frame_buffer.mem_q[4][8] ;
 wire \u_core.u_frame_buffer.mem_q[4][9] ;
 wire \u_core.u_frame_buffer.mem_q[5][0] ;
 wire \u_core.u_frame_buffer.mem_q[5][10] ;
 wire \u_core.u_frame_buffer.mem_q[5][11] ;
 wire \u_core.u_frame_buffer.mem_q[5][12] ;
 wire \u_core.u_frame_buffer.mem_q[5][13] ;
 wire \u_core.u_frame_buffer.mem_q[5][14] ;
 wire \u_core.u_frame_buffer.mem_q[5][15] ;
 wire \u_core.u_frame_buffer.mem_q[5][16] ;
 wire \u_core.u_frame_buffer.mem_q[5][1] ;
 wire \u_core.u_frame_buffer.mem_q[5][2] ;
 wire \u_core.u_frame_buffer.mem_q[5][3] ;
 wire \u_core.u_frame_buffer.mem_q[5][4] ;
 wire \u_core.u_frame_buffer.mem_q[5][5] ;
 wire \u_core.u_frame_buffer.mem_q[5][6] ;
 wire \u_core.u_frame_buffer.mem_q[5][7] ;
 wire \u_core.u_frame_buffer.mem_q[5][8] ;
 wire \u_core.u_frame_buffer.mem_q[5][9] ;
 wire \u_core.u_frame_buffer.mem_q[6][0] ;
 wire \u_core.u_frame_buffer.mem_q[6][10] ;
 wire \u_core.u_frame_buffer.mem_q[6][11] ;
 wire \u_core.u_frame_buffer.mem_q[6][12] ;
 wire \u_core.u_frame_buffer.mem_q[6][13] ;
 wire \u_core.u_frame_buffer.mem_q[6][14] ;
 wire \u_core.u_frame_buffer.mem_q[6][15] ;
 wire \u_core.u_frame_buffer.mem_q[6][16] ;
 wire \u_core.u_frame_buffer.mem_q[6][1] ;
 wire \u_core.u_frame_buffer.mem_q[6][2] ;
 wire \u_core.u_frame_buffer.mem_q[6][3] ;
 wire \u_core.u_frame_buffer.mem_q[6][4] ;
 wire \u_core.u_frame_buffer.mem_q[6][5] ;
 wire \u_core.u_frame_buffer.mem_q[6][6] ;
 wire \u_core.u_frame_buffer.mem_q[6][7] ;
 wire \u_core.u_frame_buffer.mem_q[6][8] ;
 wire \u_core.u_frame_buffer.mem_q[6][9] ;
 wire \u_core.u_frame_buffer.mem_q[7][0] ;
 wire \u_core.u_frame_buffer.mem_q[7][10] ;
 wire \u_core.u_frame_buffer.mem_q[7][11] ;
 wire \u_core.u_frame_buffer.mem_q[7][12] ;
 wire \u_core.u_frame_buffer.mem_q[7][13] ;
 wire \u_core.u_frame_buffer.mem_q[7][14] ;
 wire \u_core.u_frame_buffer.mem_q[7][15] ;
 wire \u_core.u_frame_buffer.mem_q[7][16] ;
 wire \u_core.u_frame_buffer.mem_q[7][1] ;
 wire \u_core.u_frame_buffer.mem_q[7][2] ;
 wire \u_core.u_frame_buffer.mem_q[7][3] ;
 wire \u_core.u_frame_buffer.mem_q[7][4] ;
 wire \u_core.u_frame_buffer.mem_q[7][5] ;
 wire \u_core.u_frame_buffer.mem_q[7][6] ;
 wire \u_core.u_frame_buffer.mem_q[7][7] ;
 wire \u_core.u_frame_buffer.mem_q[7][8] ;
 wire \u_core.u_frame_buffer.mem_q[7][9] ;
 wire \u_core.u_frame_buffer.mem_q[8][0] ;
 wire \u_core.u_frame_buffer.mem_q[8][10] ;
 wire \u_core.u_frame_buffer.mem_q[8][11] ;
 wire \u_core.u_frame_buffer.mem_q[8][12] ;
 wire \u_core.u_frame_buffer.mem_q[8][13] ;
 wire \u_core.u_frame_buffer.mem_q[8][14] ;
 wire \u_core.u_frame_buffer.mem_q[8][15] ;
 wire \u_core.u_frame_buffer.mem_q[8][16] ;
 wire \u_core.u_frame_buffer.mem_q[8][1] ;
 wire \u_core.u_frame_buffer.mem_q[8][2] ;
 wire \u_core.u_frame_buffer.mem_q[8][3] ;
 wire \u_core.u_frame_buffer.mem_q[8][4] ;
 wire \u_core.u_frame_buffer.mem_q[8][5] ;
 wire \u_core.u_frame_buffer.mem_q[8][6] ;
 wire \u_core.u_frame_buffer.mem_q[8][7] ;
 wire \u_core.u_frame_buffer.mem_q[8][8] ;
 wire \u_core.u_frame_buffer.mem_q[8][9] ;
 wire \u_core.u_frame_buffer.mem_q[9][0] ;
 wire \u_core.u_frame_buffer.mem_q[9][10] ;
 wire \u_core.u_frame_buffer.mem_q[9][11] ;
 wire \u_core.u_frame_buffer.mem_q[9][12] ;
 wire \u_core.u_frame_buffer.mem_q[9][13] ;
 wire \u_core.u_frame_buffer.mem_q[9][14] ;
 wire \u_core.u_frame_buffer.mem_q[9][15] ;
 wire \u_core.u_frame_buffer.mem_q[9][16] ;
 wire \u_core.u_frame_buffer.mem_q[9][1] ;
 wire \u_core.u_frame_buffer.mem_q[9][2] ;
 wire \u_core.u_frame_buffer.mem_q[9][3] ;
 wire \u_core.u_frame_buffer.mem_q[9][4] ;
 wire \u_core.u_frame_buffer.mem_q[9][5] ;
 wire \u_core.u_frame_buffer.mem_q[9][6] ;
 wire \u_core.u_frame_buffer.mem_q[9][7] ;
 wire \u_core.u_frame_buffer.mem_q[9][8] ;
 wire \u_core.u_frame_buffer.mem_q[9][9] ;
 wire \u_core.u_frame_buffer.wclk[0] ;
 wire \u_core.u_frame_buffer.wclk[10] ;
 wire \u_core.u_frame_buffer.wclk[11] ;
 wire \u_core.u_frame_buffer.wclk[12] ;
 wire \u_core.u_frame_buffer.wclk[13] ;
 wire \u_core.u_frame_buffer.wclk[14] ;
 wire \u_core.u_frame_buffer.wclk[15] ;
 wire \u_core.u_frame_buffer.wclk[1] ;
 wire \u_core.u_frame_buffer.wclk[2] ;
 wire \u_core.u_frame_buffer.wclk[3] ;
 wire \u_core.u_frame_buffer.wclk[4] ;
 wire \u_core.u_frame_buffer.wclk[5] ;
 wire \u_core.u_frame_buffer.wclk[6] ;
 wire \u_core.u_frame_buffer.wclk[7] ;
 wire \u_core.u_frame_buffer.wclk[8] ;
 wire \u_core.u_frame_buffer.wclk[9] ;
 wire \u_core.u_i2s_rx.rx_data_ext[0] ;
 wire \u_core.u_i2s_rx.rx_data_ext[10] ;
 wire \u_core.u_i2s_rx.rx_data_ext[11] ;
 wire \u_core.u_i2s_rx.rx_data_ext[12] ;
 wire \u_core.u_i2s_rx.rx_data_ext[13] ;
 wire \u_core.u_i2s_rx.rx_data_ext[14] ;
 wire \u_core.u_i2s_rx.rx_data_ext[15] ;
 wire \u_core.u_i2s_rx.rx_data_ext[1] ;
 wire \u_core.u_i2s_rx.rx_data_ext[2] ;
 wire \u_core.u_i2s_rx.rx_data_ext[3] ;
 wire \u_core.u_i2s_rx.rx_data_ext[4] ;
 wire \u_core.u_i2s_rx.rx_data_ext[5] ;
 wire \u_core.u_i2s_rx.rx_data_ext[6] ;
 wire \u_core.u_i2s_rx.rx_data_ext[7] ;
 wire \u_core.u_i2s_rx.rx_data_ext[8] ;
 wire \u_core.u_i2s_rx.rx_data_ext[9] ;
 wire \u_core.u_i2s_rx.sd_sync_0 ;
 wire \u_core.u_i2s_rx.sd_sync_1 ;
 wire \u_core.u_i2s_tx.tx_shift_reg[0] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[10] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[11] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[12] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[13] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[14] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[15] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[1] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[2] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[3] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[4] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[5] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[6] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[7] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[8] ;
 wire \u_core.u_i2s_tx.tx_shift_reg[9] ;
 wire \u_factory_test.bclk_d ;
 wire \u_factory_test.frame[0] ;
 wire \u_factory_test.frame[1] ;
 wire \u_factory_test.frame[2] ;
 wire \u_factory_test.frame[3] ;
 wire \u_factory_test.frame[4] ;
 wire \u_factory_test.hold_n ;
 wire \u_factory_test.lfsr[0] ;
 wire \u_factory_test.lfsr[10] ;
 wire \u_factory_test.lfsr[11] ;
 wire \u_factory_test.lfsr[12] ;
 wire \u_factory_test.lfsr[13] ;
 wire \u_factory_test.lfsr[14] ;
 wire \u_factory_test.lfsr[15] ;
 wire \u_factory_test.lfsr[1] ;
 wire \u_factory_test.lfsr[2] ;
 wire \u_factory_test.lfsr[3] ;
 wire \u_factory_test.lfsr[4] ;
 wire \u_factory_test.lfsr[5] ;
 wire \u_factory_test.lfsr[6] ;
 wire \u_factory_test.lfsr[7] ;
 wire \u_factory_test.lfsr[8] ;
 wire \u_factory_test.lfsr[9] ;
 wire \u_factory_test.pat_bit ;
 wire \u_factory_test.rs0 ;
 wire \u_factory_test.rs1 ;
 wire \u_factory_test.sig[0] ;
 wire \u_factory_test.sig[10] ;
 wire \u_factory_test.sig[11] ;
 wire \u_factory_test.sig[12] ;
 wire \u_factory_test.sig[13] ;
 wire \u_factory_test.sig[14] ;
 wire \u_factory_test.sig[15] ;
 wire \u_factory_test.sig[1] ;
 wire \u_factory_test.sig[2] ;
 wire \u_factory_test.sig[3] ;
 wire \u_factory_test.sig[4] ;
 wire \u_factory_test.sig[5] ;
 wire \u_factory_test.sig[6] ;
 wire \u_factory_test.sig[7] ;
 wire \u_factory_test.sig[8] ;
 wire \u_factory_test.sig[9] ;
 wire \u_factory_test.slot[0] ;
 wire \u_factory_test.slot[1] ;
 wire \u_factory_test.slot[2] ;
 wire \u_factory_test.slot[3] ;
 wire \u_factory_test.slot[4] ;
 wire \u_factory_test.te[0] ;
 wire \u_factory_test.te[1] ;
 wire \u_factory_test.te[2] ;
 wire \u_factory_test.te[3] ;
 wire \u_pwm_dac.sigma_delta_acc[0] ;
 wire \u_pwm_dac.sigma_delta_acc[10] ;
 wire \u_pwm_dac.sigma_delta_acc[11] ;
 wire \u_pwm_dac.sigma_delta_acc[12] ;
 wire \u_pwm_dac.sigma_delta_acc[13] ;
 wire \u_pwm_dac.sigma_delta_acc[14] ;
 wire \u_pwm_dac.sigma_delta_acc[15] ;
 wire \u_pwm_dac.sigma_delta_acc[16] ;
 wire \u_pwm_dac.sigma_delta_acc[1] ;
 wire \u_pwm_dac.sigma_delta_acc[2] ;
 wire \u_pwm_dac.sigma_delta_acc[3] ;
 wire \u_pwm_dac.sigma_delta_acc[4] ;
 wire \u_pwm_dac.sigma_delta_acc[5] ;
 wire \u_pwm_dac.sigma_delta_acc[6] ;
 wire \u_pwm_dac.sigma_delta_acc[7] ;
 wire \u_pwm_dac.sigma_delta_acc[8] ;
 wire \u_pwm_dac.sigma_delta_acc[9] ;
 wire clk_regs;
 wire clknet_0_clk;
 wire clknet_1_0_0_clk;
 wire clknet_leaf_0_clk_regs;
 wire clknet_leaf_1_clk_regs;
 wire clknet_leaf_2_clk_regs;
 wire clknet_leaf_3_clk_regs;
 wire clknet_leaf_4_clk_regs;
 wire clknet_leaf_5_clk_regs;
 wire clknet_leaf_7_clk_regs;
 wire clknet_leaf_8_clk_regs;
 wire clknet_leaf_9_clk_regs;
 wire clknet_leaf_10_clk_regs;
 wire clknet_leaf_11_clk_regs;
 wire clknet_leaf_12_clk_regs;
 wire clknet_leaf_13_clk_regs;
 wire clknet_leaf_14_clk_regs;
 wire clknet_leaf_15_clk_regs;
 wire clknet_leaf_16_clk_regs;
 wire clknet_leaf_17_clk_regs;
 wire clknet_leaf_18_clk_regs;
 wire clknet_leaf_19_clk_regs;
 wire clknet_leaf_20_clk_regs;
 wire clknet_leaf_21_clk_regs;
 wire clknet_leaf_22_clk_regs;
 wire clknet_leaf_23_clk_regs;
 wire clknet_leaf_24_clk_regs;
 wire clknet_leaf_25_clk_regs;
 wire clknet_leaf_26_clk_regs;
 wire clknet_leaf_27_clk_regs;
 wire clknet_leaf_28_clk_regs;
 wire clknet_leaf_29_clk_regs;
 wire clknet_leaf_30_clk_regs;
 wire clknet_leaf_31_clk_regs;
 wire clknet_leaf_32_clk_regs;
 wire clknet_leaf_33_clk_regs;
 wire clknet_leaf_34_clk_regs;
 wire clknet_leaf_35_clk_regs;
 wire clknet_leaf_36_clk_regs;
 wire clknet_leaf_37_clk_regs;
 wire clknet_leaf_38_clk_regs;
 wire clknet_leaf_39_clk_regs;
 wire clknet_leaf_40_clk_regs;
 wire clknet_leaf_41_clk_regs;
 wire clknet_leaf_42_clk_regs;
 wire clknet_leaf_43_clk_regs;
 wire clknet_leaf_44_clk_regs;
 wire clknet_leaf_45_clk_regs;
 wire clknet_leaf_46_clk_regs;
 wire clknet_leaf_47_clk_regs;
 wire clknet_leaf_48_clk_regs;
 wire clknet_leaf_49_clk_regs;
 wire clknet_leaf_50_clk_regs;
 wire clknet_leaf_51_clk_regs;
 wire clknet_leaf_52_clk_regs;
 wire clknet_leaf_53_clk_regs;
 wire clknet_leaf_54_clk_regs;
 wire clknet_leaf_55_clk_regs;
 wire clknet_leaf_56_clk_regs;
 wire clknet_leaf_57_clk_regs;
 wire clknet_leaf_58_clk_regs;
 wire clknet_leaf_59_clk_regs;
 wire clknet_leaf_60_clk_regs;
 wire clknet_leaf_61_clk_regs;
 wire clknet_leaf_62_clk_regs;
 wire clknet_leaf_63_clk_regs;
 wire clknet_leaf_64_clk_regs;
 wire clknet_leaf_65_clk_regs;
 wire clknet_leaf_66_clk_regs;
 wire clknet_leaf_67_clk_regs;
 wire clknet_leaf_68_clk_regs;
 wire clknet_leaf_69_clk_regs;
 wire clknet_leaf_70_clk_regs;
 wire clknet_leaf_71_clk_regs;
 wire clknet_leaf_72_clk_regs;
 wire clknet_leaf_73_clk_regs;
 wire clknet_leaf_74_clk_regs;
 wire clknet_leaf_75_clk_regs;
 wire clknet_leaf_76_clk_regs;
 wire clknet_leaf_77_clk_regs;
 wire clknet_leaf_78_clk_regs;
 wire clknet_leaf_79_clk_regs;
 wire clknet_leaf_80_clk_regs;
 wire clknet_leaf_81_clk_regs;
 wire clknet_leaf_82_clk_regs;
 wire clknet_leaf_83_clk_regs;
 wire clknet_leaf_84_clk_regs;
 wire clknet_leaf_85_clk_regs;
 wire clknet_leaf_86_clk_regs;
 wire clknet_leaf_87_clk_regs;
 wire clknet_leaf_88_clk_regs;
 wire clknet_leaf_89_clk_regs;
 wire clknet_leaf_90_clk_regs;
 wire clknet_leaf_91_clk_regs;
 wire clknet_leaf_92_clk_regs;
 wire clknet_leaf_93_clk_regs;
 wire clknet_leaf_94_clk_regs;
 wire clknet_leaf_95_clk_regs;
 wire clknet_leaf_96_clk_regs;
 wire clknet_leaf_97_clk_regs;
 wire clknet_leaf_98_clk_regs;
 wire clknet_leaf_99_clk_regs;
 wire clknet_leaf_100_clk_regs;
 wire clknet_leaf_101_clk_regs;
 wire clknet_leaf_102_clk_regs;
 wire clknet_leaf_103_clk_regs;
 wire clknet_leaf_104_clk_regs;
 wire clknet_leaf_105_clk_regs;
 wire clknet_leaf_106_clk_regs;
 wire clknet_leaf_107_clk_regs;
 wire clknet_leaf_108_clk_regs;
 wire clknet_leaf_109_clk_regs;
 wire clknet_leaf_110_clk_regs;
 wire clknet_leaf_111_clk_regs;
 wire clknet_leaf_112_clk_regs;
 wire clknet_leaf_113_clk_regs;
 wire clknet_leaf_114_clk_regs;
 wire clknet_leaf_115_clk_regs;
 wire clknet_leaf_116_clk_regs;
 wire clknet_leaf_117_clk_regs;
 wire clknet_leaf_118_clk_regs;
 wire clknet_leaf_119_clk_regs;
 wire clknet_leaf_120_clk_regs;
 wire clknet_leaf_121_clk_regs;
 wire clknet_leaf_122_clk_regs;
 wire clknet_leaf_123_clk_regs;
 wire clknet_leaf_124_clk_regs;
 wire clknet_leaf_125_clk_regs;
 wire clknet_leaf_126_clk_regs;
 wire clknet_leaf_127_clk_regs;
 wire clknet_leaf_128_clk_regs;
 wire clknet_leaf_129_clk_regs;
 wire clknet_leaf_130_clk_regs;
 wire clknet_leaf_131_clk_regs;
 wire clknet_leaf_132_clk_regs;
 wire clknet_leaf_133_clk_regs;
 wire clknet_leaf_134_clk_regs;
 wire clknet_leaf_135_clk_regs;
 wire clknet_leaf_136_clk_regs;
 wire clknet_leaf_137_clk_regs;
 wire clknet_leaf_138_clk_regs;
 wire clknet_leaf_139_clk_regs;
 wire clknet_leaf_140_clk_regs;
 wire clknet_leaf_142_clk_regs;
 wire clknet_leaf_143_clk_regs;
 wire clknet_leaf_144_clk_regs;
 wire clknet_leaf_145_clk_regs;
 wire clknet_leaf_146_clk_regs;
 wire clknet_leaf_147_clk_regs;
 wire clknet_0_clk_regs;
 wire clknet_1_0_0_clk_regs;
 wire clknet_1_0_1_clk_regs;
 wire clknet_1_1_0_clk_regs;
 wire clknet_1_1_1_clk_regs;
 wire clknet_2_0_0_clk_regs;
 wire clknet_2_0_1_clk_regs;
 wire clknet_2_1_0_clk_regs;
 wire clknet_2_1_1_clk_regs;
 wire clknet_2_2_0_clk_regs;
 wire clknet_2_2_1_clk_regs;
 wire clknet_2_3_0_clk_regs;
 wire clknet_2_3_1_clk_regs;
 wire clknet_3_0_0_clk_regs;
 wire clknet_3_1_0_clk_regs;
 wire clknet_3_2_0_clk_regs;
 wire clknet_3_3_0_clk_regs;
 wire clknet_3_4_0_clk_regs;
 wire clknet_3_5_0_clk_regs;
 wire clknet_3_6_0_clk_regs;
 wire clknet_3_7_0_clk_regs;
 wire clknet_4_0_0_clk_regs;
 wire clknet_4_1_0_clk_regs;
 wire clknet_4_2_0_clk_regs;
 wire clknet_4_3_0_clk_regs;
 wire clknet_4_4_0_clk_regs;
 wire clknet_4_5_0_clk_regs;
 wire clknet_4_6_0_clk_regs;
 wire clknet_4_7_0_clk_regs;
 wire clknet_4_8_0_clk_regs;
 wire clknet_4_9_0_clk_regs;
 wire clknet_4_10_0_clk_regs;
 wire clknet_4_11_0_clk_regs;
 wire clknet_4_12_0_clk_regs;
 wire clknet_4_13_0_clk_regs;
 wire clknet_4_14_0_clk_regs;
 wire clknet_4_15_0_clk_regs;
 wire clknet_6_0_0_clk_regs;
 wire clknet_6_1_0_clk_regs;
 wire clknet_6_2_0_clk_regs;
 wire clknet_6_3_0_clk_regs;
 wire clknet_6_4_0_clk_regs;
 wire clknet_6_5_0_clk_regs;
 wire clknet_6_6_0_clk_regs;
 wire clknet_6_7_0_clk_regs;
 wire clknet_6_8_0_clk_regs;
 wire clknet_6_9_0_clk_regs;
 wire clknet_6_10_0_clk_regs;
 wire clknet_6_11_0_clk_regs;
 wire clknet_6_12_0_clk_regs;
 wire clknet_6_13_0_clk_regs;
 wire clknet_6_14_0_clk_regs;
 wire clknet_6_15_0_clk_regs;
 wire clknet_6_16_0_clk_regs;
 wire clknet_6_17_0_clk_regs;
 wire clknet_6_18_0_clk_regs;
 wire clknet_6_19_0_clk_regs;
 wire clknet_6_20_0_clk_regs;
 wire clknet_6_21_0_clk_regs;
 wire clknet_6_22_0_clk_regs;
 wire clknet_6_23_0_clk_regs;
 wire clknet_6_24_0_clk_regs;
 wire clknet_6_25_0_clk_regs;
 wire clknet_6_26_0_clk_regs;
 wire clknet_6_27_0_clk_regs;
 wire clknet_6_28_0_clk_regs;
 wire clknet_6_29_0_clk_regs;
 wire clknet_6_30_0_clk_regs;
 wire clknet_6_31_0_clk_regs;
 wire clknet_6_32_0_clk_regs;
 wire clknet_6_33_0_clk_regs;
 wire clknet_6_34_0_clk_regs;
 wire clknet_6_35_0_clk_regs;
 wire clknet_6_36_0_clk_regs;
 wire clknet_6_37_0_clk_regs;
 wire clknet_6_38_0_clk_regs;
 wire clknet_6_39_0_clk_regs;
 wire clknet_6_40_0_clk_regs;
 wire clknet_6_41_0_clk_regs;
 wire clknet_6_42_0_clk_regs;
 wire clknet_6_43_0_clk_regs;
 wire clknet_6_44_0_clk_regs;
 wire clknet_6_45_0_clk_regs;
 wire clknet_6_46_0_clk_regs;
 wire clknet_6_47_0_clk_regs;
 wire clknet_6_48_0_clk_regs;
 wire clknet_6_49_0_clk_regs;
 wire clknet_6_50_0_clk_regs;
 wire clknet_6_51_0_clk_regs;
 wire clknet_6_52_0_clk_regs;
 wire clknet_6_53_0_clk_regs;
 wire clknet_6_54_0_clk_regs;
 wire clknet_6_55_0_clk_regs;
 wire clknet_6_56_0_clk_regs;
 wire clknet_6_57_0_clk_regs;
 wire clknet_6_58_0_clk_regs;
 wire clknet_6_59_0_clk_regs;
 wire clknet_6_60_0_clk_regs;
 wire clknet_6_61_0_clk_regs;
 wire clknet_6_62_0_clk_regs;
 wire clknet_6_63_0_clk_regs;
 wire hfn_buf_0_L0_net_0;
 wire hfn_buf_0_L0_net_1;
 wire hfn_buf_0_L0_net_2;
 wire hfn_buf_1_L0_net_0;
 wire hfn_buf_1_L0_net_1;
 wire hfn_buf_1_L0_net_2;
 wire hfn_buf_2_L0_net_0;
 wire hfn_buf_2_L0_net_1;
 wire hfn_buf_3_L0_net_0;
 wire hfn_buf_3_L0_net_1;
 wire hfn_buf_4_L0_net_0;
 wire hfn_buf_4_L0_net_1;
 wire hfn_buf_4_L0_net_2;
 wire hfn_buf_5_L0_net_0;
 wire hfn_buf_5_L0_net_1;
 wire hfn_buf_5_L0_net_2;
 wire hfn_buf_6_L0_net_0;
 wire hfn_buf_6_L0_net_1;
 wire hfn_buf_6_L0_net_2;
 wire hfn_buf_6_L0_net_3;
 wire hfn_buf_6_L0_net_4;
 wire hfn_buf_6_L0_net_5;
 wire hfn_buf_6_L0_net_6;
 wire hfn_buf_6_L0_net_7;
 wire hfn_buf_7_L0_net_0;
 wire hfn_buf_7_L0_net_1;
 wire hfn_buf_7_L0_net_2;
 wire hfn_buf_7_L0_net_3;
 wire hfn_buf_7_L0_net_4;
 wire hfn_buf_7_L0_net_5;
 wire hfn_buf_8_L0_net_0;
 wire hfn_buf_8_L0_net_1;
 wire hfn_buf_8_L0_net_2;
 wire hfn_buf_9_L0_net_0;
 wire hfn_buf_9_L0_net_1;
 wire hfn_buf_9_L0_net_2;
 wire hfn_buf_9_L0_net_3;
 wire hfn_buf_10_L0_net_0;
 wire hfn_buf_10_L0_net_1;
 wire hfn_buf_10_L0_net_2;
 wire hfn_buf_11_L0_net_0;
 wire hfn_buf_11_L0_net_1;
 wire hfn_buf_11_L0_net_2;
 wire hfn_buf_12_L0_net_0;
 wire hfn_buf_12_L0_net_1;
 wire hfn_buf_12_L0_net_2;
 wire hfn_buf_12_L0_net_3;
 wire hfn_buf_12_L0_net_4;
 wire hfn_buf_12_L0_net_5;
 wire hfn_buf_13_L0_net_0;
 wire hfn_buf_13_L0_net_1;
 wire hfn_buf_13_L0_net_2;
 wire hfn_buf_13_L0_net_3;
 wire hfn_buf_14_L0_net_0;
 wire hfn_buf_14_L0_net_1;
 wire hfn_buf_14_L0_net_2;
 wire hfn_buf_15_L0_net_0;
 wire hfn_buf_15_L0_net_1;
 wire hfn_buf_15_L0_net_2;
 wire hfn_buf_15_L0_net_3;
 wire hfn_buf_15_L0_net_4;
 wire hfn_buf_16_L0_net_0;
 wire hfn_buf_16_L0_net_1;
 wire hfn_buf_17_L0_net_0;
 wire hfn_buf_17_L0_net_1;
 wire hfn_buf_17_L0_net_2;
 wire hfn_buf_18_L0_net_0;
 wire hfn_buf_18_L0_net_1;
 wire hfn_buf_18_L0_net_2;
 wire hfn_buf_19_L0_net_0;
 wire hfn_buf_19_L0_net_1;
 wire hfn_buf_20_L0_net_0;
 wire hfn_buf_20_L0_net_1;
 wire hfn_buf_20_L0_net_2;
 wire hfn_buf_20_L0_net_3;
 wire hfn_buf_21_L0_net_0;
 wire hfn_buf_21_L0_net_1;
 wire hfn_buf_21_L0_net_2;
 wire hfn_buf_22_L0_net_0;
 wire hfn_buf_22_L0_net_1;
 wire hfn_buf_23_L0_net_0;
 wire hfn_buf_23_L0_net_1;
 wire hfn_buf_24_L0_net_0;
 wire hfn_buf_24_L0_net_1;
 wire hfn_buf_25_L0_net_0;
 wire hfn_buf_25_L0_net_1;
 wire hfn_buf_26_L0_net_0;
 wire hfn_buf_26_L0_net_1;
 wire hfn_buf_27_L0_net_0;
 wire hfn_buf_27_L0_net_1;
 wire hfn_buf_27_L0_net_2;
 wire hfn_buf_27_L0_net_3;
 wire hfn_buf_27_L0_net_4;
 wire hfn_buf_28_L0_net_0;
 wire hfn_buf_28_L0_net_1;
 wire hfn_buf_28_L0_net_2;
 wire hfn_buf_29_L0_net_0;
 wire hfn_buf_29_L0_net_1;
 wire hfn_buf_29_L0_net_2;
 wire hfn_buf_30_L0_net_0;
 wire hfn_buf_30_L0_net_1;
 wire hfn_buf_30_L0_net_2;
 wire hfn_buf_31_L0_net_0;
 wire hfn_buf_31_L0_net_1;
 wire hfn_buf_31_L0_net_2;
 wire hfn_buf_32_L0_net_0;
 wire hfn_buf_32_L0_net_1;
 wire hfn_buf_32_L0_net_2;
 wire hfn_buf_33_L0_net_0;
 wire hfn_buf_33_L0_net_1;
 wire hfn_buf_33_L0_net_2;
 wire hfn_buf_34_L0_net_0;
 wire hfn_buf_34_L0_net_1;
 wire hfn_buf_34_L0_net_2;
 wire hfn_buf_35_L0_net_0;
 wire hfn_buf_35_L0_net_1;
 wire hfn_buf_35_L0_net_2;
 wire hfn_buf_36_L0_net_0;
 wire hfn_buf_36_L0_net_1;
 wire hfn_buf_36_L0_net_2;
 wire hfn_buf_37_L0_net_0;
 wire hfn_buf_37_L0_net_1;
 wire hfn_buf_37_L0_net_2;
 wire hfn_buf_38_L0_net_0;
 wire hfn_buf_38_L0_net_1;
 wire hfn_buf_38_L0_net_2;
 wire hfn_buf_39_L0_net_0;
 wire hfn_buf_39_L0_net_1;
 wire hfn_buf_39_L0_net_2;
 wire hfn_buf_40_L0_net_0;
 wire hfn_buf_40_L0_net_1;
 wire hfn_buf_40_L0_net_2;
 wire hfn_buf_41_L0_net_0;
 wire hfn_buf_41_L0_net_1;
 wire hfn_buf_41_L0_net_2;
 wire hfn_buf_42_L0_net_0;
 wire hfn_buf_42_L0_net_1;
 wire hfn_buf_42_L0_net_2;
 wire hfn_buf_43_L0_net_0;
 wire hfn_buf_43_L0_net_1;
 wire hfn_buf_43_L0_net_2;
 wire hfn_buf_44_L0_net_0;
 wire hfn_buf_44_L0_net_1;
 wire hfn_buf_44_L0_net_2;
 wire hfn_buf_45_L0_net_0;
 wire hfn_buf_45_L0_net_1;
 wire hfn_buf_45_L0_net_2;
 wire hfn_buf_46_L0_net_0;
 wire hfn_buf_46_L0_net_1;
 wire hfn_buf_46_L0_net_2;
 wire hfn_buf_47_L0_net_0;
 wire hfn_buf_47_L0_net_1;
 wire hfn_buf_47_L0_net_2;
 wire hfn_buf_48_L0_net_0;
 wire hfn_buf_48_L0_net_1;
 wire hfn_buf_48_L0_net_2;
 wire hfn_buf_49_L0_net_0;
 wire hfn_buf_49_L0_net_1;
 wire hfn_buf_49_L0_net_2;
 wire hfn_buf_49_L0_net_3;
 wire hfn_buf_50_L0_net_0;
 wire hfn_buf_50_L0_net_1;
 wire hfn_buf_50_L0_net_2;
 wire hfn_buf_50_L0_net_3;
 wire hfn_buf_50_L0_net_4;
 wire hfn_buf_51_L0_net_0;
 wire hfn_buf_51_L0_net_1;
 wire hfn_buf_51_L0_net_2;
 wire hfn_buf_52_L0_net_0;
 wire hfn_buf_52_L0_net_1;
 wire hfn_buf_52_L0_net_2;
 wire hfn_buf_53_L0_net_0;
 wire hfn_buf_53_L0_net_1;
 wire hfn_buf_53_L0_net_2;
 wire hfn_buf_54_L0_net_0;
 wire hfn_buf_54_L0_net_1;
 wire hfn_buf_54_L0_net_2;
 wire hfn_buf_55_L0_net_0;
 wire hfn_buf_55_L0_net_1;
 wire hfn_buf_56_L0_net_0;
 wire hfn_buf_56_L0_net_1;
 wire hfn_buf_57_L0_net_0;
 wire hfn_buf_57_L0_net_1;
 wire hfn_buf_57_L0_net_2;
 wire hfn_buf_58_L0_net_0;
 wire hfn_buf_58_L0_net_1;
 wire hfn_buf_59_L0_net_0;
 wire hfn_buf_59_L0_net_1;
 wire hfn_buf_59_L0_net_2;
 wire hfn_buf_60_L0_net_0;
 wire hfn_buf_60_L0_net_1;
 wire hfn_buf_61_L0_net_0;
 wire hfn_buf_61_L0_net_1;
 wire hfn_buf_61_L0_net_2;
 wire hfn_buf_61_L0_net_3;
 wire hfn_buf_61_L0_net_4;
 wire hfn_buf_62_L0_net_0;
 wire hfn_buf_62_L0_net_1;
 wire hfn_buf_63_L0_net_0;
 wire hfn_buf_63_L0_net_1;
 wire hfn_buf_64_L0_net_0;
 wire hfn_buf_64_L0_net_1;
 wire hfn_buf_65_L0_net_0;
 wire hfn_buf_65_L0_net_1;
 wire hfn_buf_65_L0_net_2;
 wire hfn_buf_65_L0_net_3;
 wire hfn_buf_65_L0_net_4;
 wire hfn_buf_65_L0_net_5;
 wire hfn_buf_65_L0_net_6;
 wire hfn_buf_65_L0_net_7;
 wire hfn_buf_65_L0_net_8;
 wire hfn_buf_65_L0_net_9;
 wire hfn_buf_65_L0_net_10;
 wire hfn_buf_65_L0_net_11;
 wire hfn_buf_65_L0_net_12;
 wire hfn_buf_65_L0_net_13;
 wire hfn_buf_65_L0_net_14;
 wire hfn_buf_65_L0_net_15;
 wire hfn_buf_65_L0_net_16;
 wire hfn_buf_65_L0_net_17;
 wire hfn_buf_65_L0_net_18;
 wire hfn_buf_65_L0_net_19;
 wire hfn_buf_65_L0_net_20;
 wire hfn_buf_65_L0_net_21;
 wire hfn_buf_65_L0_net_22;
 wire hfn_buf_65_L0_net_23;
 wire hfn_buf_65_L0_net_24;
 wire hfn_buf_65_L0_net_25;
 wire hfn_buf_65_L0_net_26;
 wire hfn_buf_65_L0_net_27;
 wire hfn_buf_65_L0_net_28;
 wire hfn_buf_65_L0_net_29;
 wire hfn_buf_65_L0_net_30;
 wire hfn_buf_65_L0_net_31;
 wire hfn_buf_65_L0_net_32;
 wire hfn_buf_65_L0_net_33;
 wire hfn_buf_65_L0_net_34;
 wire hfn_buf_65_L0_net_35;
 wire hfn_buf_65_L0_net_36;
 wire hfn_buf_65_L0_net_37;
 wire hfn_buf_65_L0_net_38;
 wire hfn_buf_65_L0_net_39;
 wire hfn_buf_65_L0_net_40;
 wire hfn_buf_65_L0_net_41;
 wire hfn_buf_65_L0_net_42;
 wire hfn_buf_65_L0_net_43;
 wire hfn_buf_65_L0_net_44;
 wire hfn_buf_65_L0_net_45;
 wire hfn_buf_65_L0_net_46;
 wire hfn_buf_65_L0_net_47;
 wire hfn_buf_65_L0_net_48;
 wire hfn_buf_65_L0_net_49;
 wire hfn_buf_65_L0_net_50;
 wire hfn_buf_65_L0_net_51;
 wire hfn_buf_65_L0_net_52;
 wire hfn_buf_65_L0_net_53;
 wire hfn_buf_65_L0_net_54;
 wire hfn_buf_65_L0_net_55;
 wire hfn_buf_65_L0_net_56;
 wire hfn_buf_65_L0_net_57;
 wire hfn_buf_65_L0_net_58;
 wire hfn_buf_65_L0_net_59;
 wire hfn_buf_65_L0_net_60;
 wire hfn_buf_65_L0_net_61;
 wire hfn_buf_65_L0_net_62;
 wire hfn_buf_65_L1_net_0;
 wire hfn_buf_65_L1_net_1;
 wire hfn_buf_65_L1_net_2;
 wire hfn_buf_65_L1_net_3;
 wire hfn_buf_65_L1_net_4;
 wire hfn_buf_65_L1_net_5;
 wire hfn_buf_65_L1_net_6;
 wire hfn_buf_65_L1_net_7;
 wire hfn_buf_66_L0_net_0;
 wire hfn_buf_66_L0_net_1;
 wire hfn_buf_67_L0_net_0;
 wire hfn_buf_67_L0_net_1;
 wire hfn_buf_67_L0_net_2;
 wire hfn_buf_67_L0_net_3;
 wire hfn_buf_67_L0_net_4;
 wire hfn_buf_67_L0_net_5;
 wire hfn_buf_68_L0_net_0;
 wire hfn_buf_68_L0_net_1;
 wire hfn_buf_69_L0_net_0;
 wire hfn_buf_69_L0_net_1;
 wire hfn_buf_70_L0_net_0;
 wire hfn_buf_70_L0_net_1;
 wire hfn_buf_71_L0_net_0;
 wire hfn_buf_71_L0_net_1;
 wire hfn_buf_72_L0_net_0;
 wire hfn_buf_72_L0_net_1;
 wire hfn_buf_73_L0_net_0;
 wire hfn_buf_73_L0_net_1;
 wire hfn_buf_74_L0_net_0;
 wire hfn_buf_74_L0_net_1;
 wire hfn_buf_75_L0_net_0;
 wire hfn_buf_75_L0_net_1;
 wire hfn_buf_76_L0_net_0;
 wire hfn_buf_76_L0_net_1;
 wire hfn_buf_77_L0_net_0;
 wire hfn_buf_77_L0_net_1;
 wire hfn_buf_78_L0_net_0;
 wire hfn_buf_78_L0_net_1;
 wire hfn_buf_79_L0_net_0;
 wire hfn_buf_79_L0_net_1;
 wire hfn_buf_80_L0_net_0;
 wire hfn_buf_80_L0_net_1;
 wire hfn_buf_81_L0_net_0;
 wire hfn_buf_81_L0_net_1;
 wire hfn_buf_82_L0_net_0;
 wire hfn_buf_82_L0_net_1;
 wire hfn_buf_83_L0_net_0;
 wire hfn_buf_83_L0_net_1;
 wire hfn_buf_84_L0_net_0;
 wire hfn_buf_84_L0_net_1;
 wire hfn_buf_85_L0_net_0;
 wire hfn_buf_85_L0_net_1;
 wire hfn_buf_86_L0_net_0;
 wire hfn_buf_86_L0_net_1;
 wire hfn_buf_86_L0_net_2;
 wire hfn_buf_86_L0_net_3;
 wire hfn_buf_87_L0_net_0;
 wire hfn_buf_87_L0_net_1;
 wire hfn_buf_88_L0_net_0;
 wire hfn_buf_88_L0_net_1;
 wire hfn_buf_89_L0_net_0;
 wire hfn_buf_89_L0_net_1;
 wire hfn_buf_90_L0_net_0;
 wire hfn_buf_90_L0_net_1;
 wire hfn_buf_90_L0_net_2;
 wire hfn_buf_91_L0_net_0;
 wire hfn_buf_91_L0_net_1;
 wire hfn_buf_91_L0_net_2;
 wire hfn_buf_91_L0_net_3;
 wire hfn_buf_92_L0_net_0;
 wire hfn_buf_92_L0_net_1;
 wire hfn_buf_92_L0_net_2;
 wire hfn_buf_93_L0_net_0;
 wire hfn_buf_93_L0_net_1;
 wire hfn_buf_93_L0_net_2;
 wire hfn_buf_93_L0_net_3;
 wire hfn_buf_94_L0_net_0;
 wire hfn_buf_94_L0_net_1;
 wire hfn_buf_94_L0_net_2;
 wire hfn_buf_94_L0_net_3;
 wire hfn_buf_94_L0_net_4;
 wire hfn_buf_94_L0_net_5;
 wire hfn_buf_94_L0_net_6;
 wire hfn_buf_95_L0_net_0;
 wire hfn_buf_95_L0_net_1;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;

 INVR00 _3672_ (.OUT1(_0610_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ));
 INVR00 _3673_ (.OUT1(_0611_),
    .IN1(hfn_buf_88_L0_net_1));
 INVR00 _3674_ (.OUT1(_0612_),
    .IN1(hfn_buf_89_L0_net_0));
 INVR00 _3675_ (.OUT1(_0613_),
    .IN1(_0049_));
 INVR00 _3676_ (.OUT1(_0614_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ));
 INVR00 _3677_ (.OUT1(_0615_),
    .IN1(\u_core.u_dsp_sequencer.cyc[5] ));
 INVR00 _3678_ (.OUT1(_0616_),
    .IN1(hfn_buf_87_L0_net_0));
 INVR00 _3679_ (.OUT1(_0617_),
    .IN1(\u_core.cfg_sync_cnt[0] ));
 INVR00 _3680_ (.OUT1(_0618_),
    .IN1(\tx_pcm_16[15] ));
 INVR00 _3681_ (.OUT1(_0619_),
    .IN1(\u_core.status_div[4] ));
 INVR00 _3682_ (.OUT1(_0620_),
    .IN1(bclk));
 INVR00 _3683_ (.OUT1(_0621_),
    .IN1(\u_factory_test.frame[4] ));
 INVR00 _3684_ (.OUT1(_0622_),
    .IN1(\u_factory_test.frame[1] ));
 INVR00 _3685_ (.OUT1(_0623_),
    .IN1(\u_factory_test.frame[3] ));
 INVR00 _3686_ (.OUT1(_0624_),
    .IN1(\u_factory_test.frame[2] ));
 INVR00 _3687_ (.OUT1(_0625_),
    .IN1(\u_factory_test.sig[1] ));
 INVR00 _3688_ (.OUT1(_0626_),
    .IN1(\u_factory_test.sig[0] ));
 INVR00 _3689_ (.OUT1(_0627_),
    .IN1(\u_factory_test.sig[3] ));
 INVR00 _3690_ (.OUT1(_0628_),
    .IN1(\u_factory_test.sig[5] ));
 INVR00 _3691_ (.OUT1(_0629_),
    .IN1(\u_factory_test.sig[4] ));
 INVR00 _3692_ (.OUT1(_0630_),
    .IN1(\u_factory_test.sig[6] ));
 INVR00 _3693_ (.OUT1(_0631_),
    .IN1(\u_factory_test.sig[7] ));
 INVR00 _3694_ (.OUT1(_0632_),
    .IN1(\u_factory_test.sig[9] ));
 INVR00 _3695_ (.OUT1(_0633_),
    .IN1(\u_factory_test.sig[8] ));
 INVR00 _3696_ (.OUT1(_0634_),
    .IN1(\u_factory_test.sig[11] ));
 INVR00 _3697_ (.OUT1(_0635_),
    .IN1(\u_factory_test.sig[10] ));
 INVR00 _3698_ (.OUT1(_0636_),
    .IN1(\u_factory_test.sig[12] ));
 INVR00 _3699_ (.OUT1(_0637_),
    .IN1(\u_factory_test.sig[13] ));
 INVR00 _3700_ (.OUT1(_0638_),
    .IN1(\u_factory_test.sig[14] ));
 INVR00 _3701_ (.OUT1(_0639_),
    .IN1(\u_factory_test.sig[15] ));
 INVR00 _3702_ (.OUT1(_0640_),
    .IN1(\u_factory_test.slot[4] ));
 INVR00 _3703_ (.OUT1(_0641_),
    .IN1(hfn_buf_95_L0_net_0));
 INVR00 _3704_ (.OUT1(_0642_),
    .IN1(ws));
 INVR00 _3705_ (.OUT1(_0643_),
    .IN1(_0051_));
 INVR00 _3706_ (.OUT1(_0644_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ));
 INVR00 _3707_ (.OUT1(_0645_),
    .IN1(\u_core.u_dsp_sequencer.state[1] ));
 INVR00 _3708_ (.OUT1(_0646_),
    .IN1(hfn_buf_91_L0_net_1));
 INVR00 _3709_ (.OUT1(_0647_),
    .IN1(\u_core.u_dsp_sequencer.state[5] ));
 INVR00 _3710_ (.OUT1(_0648_),
    .IN1(\u_core.u_dsp_sequencer.state[6] ));
 INVR00 _3711_ (.OUT1(_0649_),
    .IN1(\u_core.u_dsp_sequencer.state[7] ));
 INVR00 _3712_ (.OUT1(_0650_),
    .IN1(\u_core.sample_wr_addr[0] ));
 INVR00 _3713_ (.OUT1(_0651_),
    .IN1(_0072_));
 INVR00 _3714_ (.OUT1(_0652_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[1] ));
 INVR00 _3715_ (.OUT1(_0653_),
    .IN1(_0073_));
 INVR00 _3716_ (.OUT1(_0654_),
    .IN1(_0074_));
 INVR00 _3717_ (.OUT1(_0655_),
    .IN1(_0075_));
 INVR00 _3718_ (.OUT1(_0656_),
    .IN1(\u_core.buf_rd_data[5] ));
 INVR00 _3719_ (.OUT1(_0657_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[5] ));
 INVR00 _3720_ (.OUT1(_0658_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[5] ));
 INVR00 _3721_ (.OUT1(_0659_),
    .IN1(\u_core.buf_rd_data[6] ));
 INVR00 _3722_ (.OUT1(_0660_),
    .IN1(_0077_));
 INVR00 _3723_ (.OUT1(_0661_),
    .IN1(\u_core.buf_rd_data[7] ));
 INVR00 _3724_ (.OUT1(_0662_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[7] ));
 INVR00 _3725_ (.OUT1(_0663_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[7] ));
 INVR00 _3726_ (.OUT1(_0664_),
    .IN1(\u_core.buf_rd_data[8] ));
 INVR00 _3727_ (.OUT1(_0665_),
    .IN1(_0079_));
 INVR00 _3728_ (.OUT1(_0666_),
    .IN1(\u_core.buf_rd_data[9] ));
 INVR00 _3729_ (.OUT1(_0667_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[9] ));
 INVR00 _3730_ (.OUT1(_0668_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[9] ));
 INVR00 _3731_ (.OUT1(_0669_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[10] ));
 INVR00 _3732_ (.OUT1(_0670_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[10] ));
 INVR00 _3733_ (.OUT1(_0671_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[11] ));
 INVR00 _3734_ (.OUT1(_0672_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[11] ));
 INVR00 _3735_ (.OUT1(_0673_),
    .IN1(\u_core.buf_rd_data[13] ));
 INVR00 _3736_ (.OUT1(_0674_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[13] ));
 INVR00 _3737_ (.OUT1(_0675_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[13] ));
 INVR00 _3738_ (.OUT1(_0676_),
    .IN1(\u_core.buf_rd_data[15] ));
 INVR00 _3739_ (.OUT1(_0677_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[15] ));
 INVR00 _3740_ (.OUT1(_0678_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[15] ));
 INVR00 _3741_ (.OUT1(_0679_),
    .IN1(hfn_buf_67_L0_net_4));
 INVR00 _3742_ (.OUT1(_0680_),
    .IN1(_0088_));
 INVR00 _3743_ (.OUT1(_0681_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[1] ));
 INVR00 _3744_ (.OUT1(_0682_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ));
 INVR00 _3745_ (.OUT1(_0683_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[1] ));
 INVR00 _3746_ (.OUT1(_0684_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ));
 INVR00 _3747_ (.OUT1(_0685_),
    .IN1(\u_core.bypass_lat ));
 INVR00 _3748_ (.OUT1(_0686_),
    .IN1(sd_out));
 INVR00 _3749_ (.OUT1(_0687_),
    .IN1(bypass));
 INVR00 _3750_ (.OUT1(_0688_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[12] ));
 INVR00 _3751_ (.OUT1(_0689_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[10] ));
 INVR00 _3752_ (.OUT1(_0690_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ));
 INVR00 _3753_ (.OUT1(_0691_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ));
 INVR00 _3754_ (.OUT1(_0692_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[16] ));
 INVR00 _3755_ (.OUT1(_0693_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[14] ));
 INVR00 _3756_ (.OUT1(_0694_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[12] ));
 INVR00 _3757_ (.OUT1(_0695_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[11] ));
 INVR00 _3758_ (.OUT1(_0696_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[10] ));
 INVR00 _3759_ (.OUT1(_0697_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[9] ));
 INVR00 _3760_ (.OUT1(_0698_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[8] ));
 INVR00 _3761_ (.OUT1(_0699_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[7] ));
 INVR00 _3762_ (.OUT1(_0700_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[6] ));
 INVR00 _3763_ (.OUT1(_0701_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[5] ));
 INVR00 _3764_ (.OUT1(_0702_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[4] ));
 INVR00 _3765_ (.OUT1(_0703_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[3] ));
 INVR00 _3766_ (.OUT1(_0704_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[2] ));
 INVR00 _3767_ (.OUT1(_0705_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[1] ));
 INVR00 _3768_ (.OUT1(_0706_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[10] ));
 INVR00 _3769_ (.OUT1(_0707_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[6] ));
 INVR00 _3770_ (.OUT1(_0708_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[4] ));
 INVR00 _3771_ (.OUT1(_0709_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ));
 INVR00 _3772_ (.OUT1(_0710_),
    .IN1(_0109_));
 INVR00 _3773_ (.OUT1(_0711_),
    .IN1(_0125_));
 INVR00 _3774_ (.OUT1(_0712_),
    .IN1(\u_core.thr_sel_lat[1] ));
 INVR00 _3775_ (.OUT1(_0713_),
    .IN1(\u_core.thr_sel_lat[0] ));
 INVR00 _3776_ (.OUT1(_0714_),
    .IN1(\u_core.thr_sel_lat[2] ));
 INVR00 _3777_ (.OUT1(_0715_),
    .IN1(\u_core.soft_hard_lat ));
 INVR00 _3778_ (.OUT1(_0716_),
    .IN1(\u_core.thr_stable[1] ));
 INVR00 _3779_ (.OUT1(_0717_),
    .IN1(_0132_));
 INVR00 _3780_ (.OUT1(_0718_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 NOR200 _3781_ (.OUT1(_0719_),
    .IN1(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN2(\u_core.u_dsp_sequencer.cyc[7] ));
 NOR200 _3782_ (.OUT1(_0720_),
    .IN1(\u_core.u_dsp_sequencer.cyc[5] ),
    .IN2(\u_core.u_dsp_sequencer.cyc[6] ));
 NOR300 _3783_ (.OUT1(_0721_),
    .IN1(\u_core.u_dsp_sequencer.cyc[5] ),
    .IN2(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN3(\u_core.u_dsp_sequencer.cyc[7] ));
 NND200 _3784_ (.OUT1(_0722_),
    .IN1(_0615_),
    .IN2(_0719_));
 NOR400 _3785_ (.OUT1(_0723_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN2(\u_core.u_dsp_sequencer.cyc[5] ),
    .IN3(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN4(\u_core.u_dsp_sequencer.cyc[7] ));
 NOR200 _3786_ (.OUT1(_0724_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(hfn_buf_89_L0_net_0));
 NND200 _3787_ (.OUT1(_0725_),
    .IN1(_0610_),
    .IN2(_0723_));
 NOR600 _3788_ (.OUT1(_0726_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(hfn_buf_89_L0_net_0),
    .IN3(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN4(\u_core.u_dsp_sequencer.cyc[5] ),
    .IN5(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN6(\u_core.u_dsp_sequencer.cyc[7] ));
 NND200 _3789_ (.OUT1(_0727_),
    .IN1(_0723_),
    .IN2(_0724_));
 NOR200 _3790_ (.OUT1(_0728_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(hfn_buf_89_L0_net_0));
 AND200 _3791_ (.OUT1(_0729_),
    .IN1(_0611_),
    .IN2(_0726_));
 NND200 _3792_ (.OUT1(_0730_),
    .IN1(_0611_),
    .IN2(_0726_));
 XNR200 _3793_ (.OUT1(_0731_),
    .IN1(_0613_),
    .IN2(_0728_));
 XNR200 _3794_ (.OUT1(_0732_),
    .IN1(_0049_),
    .IN2(_0728_));
 NOR200 _3795_ (.OUT1(_0733_),
    .IN1(_0729_),
    .IN2(_0731_));
 INVR00 _3796_ (.OUT1(_0011_),
    .IN1(_0733_));
 NND200 _3797_ (.OUT1(_0734_),
    .IN1(\u_pwm_dac.sigma_delta_acc[0] ),
    .IN2(\tx_pcm_16[0] ));
 AND200 _3798_ (.OUT1(_0735_),
    .IN1(\u_pwm_dac.sigma_delta_acc[1] ),
    .IN2(\tx_pcm_16[1] ));
 NND200 _3799_ (.OUT1(_0736_),
    .IN1(\u_pwm_dac.sigma_delta_acc[1] ),
    .IN2(\tx_pcm_16[1] ));
 NOR200 _3800_ (.OUT1(_0737_),
    .IN1(\u_pwm_dac.sigma_delta_acc[1] ),
    .IN2(\tx_pcm_16[1] ));
 NOR200 _3801_ (.OUT1(_0738_),
    .IN1(_0735_),
    .IN2(_0737_));
 XNR200 _3802_ (.OUT1(_0148_),
    .IN1(_0734_),
    .IN2(_0738_));
 NND200 _3803_ (.OUT1(_0739_),
    .IN1(\u_pwm_dac.sigma_delta_acc[2] ),
    .IN2(\tx_pcm_16[2] ));
 NOR200 _3804_ (.OUT1(_0740_),
    .IN1(\u_pwm_dac.sigma_delta_acc[2] ),
    .IN2(\tx_pcm_16[2] ));
 ORND00 _3805_ (.OUT1(_0741_),
    .IN1(_0734_),
    .IN2(_0737_),
    .IN3(_0736_));
 INVR00 _3806_ (.OUT1(_0742_),
    .IN1(_0741_));
 XOR300 _3807_ (.OUT1(_0149_),
    .IN1(\u_pwm_dac.sigma_delta_acc[2] ),
    .IN2(\tx_pcm_16[2] ),
    .IN3(_0741_));
 NND200 _3808_ (.OUT1(_0743_),
    .IN1(\u_pwm_dac.sigma_delta_acc[3] ),
    .IN2(\tx_pcm_16[3] ));
 OR2100 _3809_ (.OUT1(_0744_),
    .IN1(\u_pwm_dac.sigma_delta_acc[3] ),
    .IN2(\tx_pcm_16[3] ));
 NND200 _3810_ (.OUT1(_0745_),
    .IN1(_0743_),
    .IN2(_0744_));
 ORND00 _3811_ (.OUT1(_0746_),
    .IN1(_0740_),
    .IN2(_0742_),
    .IN3(_0739_));
 INVR00 _3812_ (.OUT1(_0747_),
    .IN1(_0746_));
 XNR200 _3813_ (.OUT1(_0150_),
    .IN1(_0745_),
    .IN2(_0746_));
 NND200 _3814_ (.OUT1(_0748_),
    .IN1(\u_pwm_dac.sigma_delta_acc[4] ),
    .IN2(\tx_pcm_16[4] ));
 NOR200 _3815_ (.OUT1(_0749_),
    .IN1(\u_pwm_dac.sigma_delta_acc[4] ),
    .IN2(\tx_pcm_16[4] ));
 OR2100 _3816_ (.OUT1(_0750_),
    .IN1(\u_pwm_dac.sigma_delta_acc[4] ),
    .IN2(\tx_pcm_16[4] ));
 NND200 _3817_ (.OUT1(_0751_),
    .IN1(_0748_),
    .IN2(_0750_));
 ORND00 _3818_ (.OUT1(_0752_),
    .IN1(_0745_),
    .IN2(_0747_),
    .IN3(_0743_));
 INVR00 _3819_ (.OUT1(_0753_),
    .IN1(_0752_));
 XNR200 _3820_ (.OUT1(_0151_),
    .IN1(_0751_),
    .IN2(_0752_));
 ORND00 _3821_ (.OUT1(_0754_),
    .IN1(_0749_),
    .IN2(_0753_),
    .IN3(_0748_));
 OR2100 _3822_ (.OUT1(_0755_),
    .IN1(\u_pwm_dac.sigma_delta_acc[5] ),
    .IN2(\tx_pcm_16[5] ));
 NND200 _3823_ (.OUT1(_0756_),
    .IN1(\u_pwm_dac.sigma_delta_acc[5] ),
    .IN2(\tx_pcm_16[5] ));
 NND200 _3824_ (.OUT1(_0757_),
    .IN1(_0755_),
    .IN2(_0756_));
 XNR200 _3825_ (.OUT1(_0152_),
    .IN1(_0754_),
    .IN2(_0757_));
 NND200 _3826_ (.OUT1(_0758_),
    .IN1(\u_pwm_dac.sigma_delta_acc[6] ),
    .IN2(\tx_pcm_16[6] ));
 OR2100 _3827_ (.OUT1(_0759_),
    .IN1(\u_pwm_dac.sigma_delta_acc[6] ),
    .IN2(\tx_pcm_16[6] ));
 NND200 _3828_ (.OUT1(_0760_),
    .IN1(_0758_),
    .IN2(_0759_));
 NND200 _3829_ (.OUT1(_0761_),
    .IN1(_0754_),
    .IN2(_0755_));
 NND200 _3830_ (.OUT1(_0762_),
    .IN1(_0756_),
    .IN2(_0761_));
 INVR00 _3831_ (.OUT1(_0763_),
    .IN1(_0762_));
 XNR200 _3832_ (.OUT1(_0153_),
    .IN1(_0760_),
    .IN2(_0762_));
 NND200 _3833_ (.OUT1(_0764_),
    .IN1(\u_pwm_dac.sigma_delta_acc[7] ),
    .IN2(\tx_pcm_16[7] ));
 NOR200 _3834_ (.OUT1(_0765_),
    .IN1(\u_pwm_dac.sigma_delta_acc[7] ),
    .IN2(\tx_pcm_16[7] ));
 ORND00 _3835_ (.OUT1(_0766_),
    .IN1(_0760_),
    .IN2(_0763_),
    .IN3(_0758_));
 INVR00 _3836_ (.OUT1(_0767_),
    .IN1(_0766_));
 XOR300 _3837_ (.OUT1(_0154_),
    .IN1(\u_pwm_dac.sigma_delta_acc[7] ),
    .IN2(\tx_pcm_16[7] ),
    .IN3(_0766_));
 NND200 _3838_ (.OUT1(_0768_),
    .IN1(\u_pwm_dac.sigma_delta_acc[8] ),
    .IN2(\tx_pcm_16[8] ));
 OR2100 _3839_ (.OUT1(_0769_),
    .IN1(\u_pwm_dac.sigma_delta_acc[8] ),
    .IN2(\tx_pcm_16[8] ));
 NND200 _3840_ (.OUT1(_0770_),
    .IN1(_0768_),
    .IN2(_0769_));
 ORND00 _3841_ (.OUT1(_0771_),
    .IN1(_0765_),
    .IN2(_0767_),
    .IN3(_0764_));
 INVR00 _3842_ (.OUT1(_0772_),
    .IN1(_0771_));
 XNR200 _3843_ (.OUT1(_0155_),
    .IN1(_0770_),
    .IN2(_0771_));
 ORND00 _3844_ (.OUT1(_0773_),
    .IN1(_0770_),
    .IN2(_0772_),
    .IN3(_0768_));
 AND200 _3845_ (.OUT1(_0774_),
    .IN1(\u_pwm_dac.sigma_delta_acc[9] ),
    .IN2(\tx_pcm_16[9] ));
 NND200 _3846_ (.OUT1(_0775_),
    .IN1(\u_pwm_dac.sigma_delta_acc[9] ),
    .IN2(\tx_pcm_16[9] ));
 OR2100 _3847_ (.OUT1(_0776_),
    .IN1(\u_pwm_dac.sigma_delta_acc[9] ),
    .IN2(\tx_pcm_16[9] ));
 NND200 _3848_ (.OUT1(_0777_),
    .IN1(_0775_),
    .IN2(_0776_));
 XNR200 _3849_ (.OUT1(_0156_),
    .IN1(_0773_),
    .IN2(_0777_));
 NND200 _3850_ (.OUT1(_0778_),
    .IN1(\u_pwm_dac.sigma_delta_acc[10] ),
    .IN2(\tx_pcm_16[10] ));
 OR2100 _3851_ (.OUT1(_0779_),
    .IN1(\u_pwm_dac.sigma_delta_acc[10] ),
    .IN2(\tx_pcm_16[10] ));
 NND200 _3852_ (.OUT1(_0780_),
    .IN1(_0778_),
    .IN2(_0779_));
 ORND00 _3853_ (.OUT1(_0781_),
    .IN1(_0773_),
    .IN2(_0774_),
    .IN3(_0776_));
 XOR200 _3854_ (.OUT1(_0142_),
    .IN1(_0780_),
    .IN2(_0781_));
 ORND00 _3855_ (.OUT1(_0782_),
    .IN1(_0780_),
    .IN2(_0781_),
    .IN3(_0778_));
 OR2100 _3856_ (.OUT1(_0783_),
    .IN1(\u_pwm_dac.sigma_delta_acc[11] ),
    .IN2(\tx_pcm_16[11] ));
 NND200 _3857_ (.OUT1(_0784_),
    .IN1(\u_pwm_dac.sigma_delta_acc[11] ),
    .IN2(\tx_pcm_16[11] ));
 NND200 _3858_ (.OUT1(_0785_),
    .IN1(_0783_),
    .IN2(_0784_));
 XNR200 _3859_ (.OUT1(_0143_),
    .IN1(_0782_),
    .IN2(_0785_));
 NND200 _3860_ (.OUT1(_0786_),
    .IN1(\u_pwm_dac.sigma_delta_acc[12] ),
    .IN2(\tx_pcm_16[12] ));
 OR2100 _3861_ (.OUT1(_0787_),
    .IN1(\u_pwm_dac.sigma_delta_acc[12] ),
    .IN2(\tx_pcm_16[12] ));
 NND200 _3862_ (.OUT1(_0788_),
    .IN1(_0786_),
    .IN2(_0787_));
 NND200 _3863_ (.OUT1(_0789_),
    .IN1(_0782_),
    .IN2(_0783_));
 NND200 _3864_ (.OUT1(_0790_),
    .IN1(_0784_),
    .IN2(_0789_));
 NND300 _3865_ (.OUT1(_0791_),
    .IN1(_0786_),
    .IN2(_0787_),
    .IN3(_0790_));
 XNR200 _3866_ (.OUT1(_0144_),
    .IN1(_0788_),
    .IN2(_0790_));
 NND200 _3867_ (.OUT1(_0792_),
    .IN1(_0786_),
    .IN2(_0791_));
 OR2100 _3868_ (.OUT1(_0793_),
    .IN1(\u_pwm_dac.sigma_delta_acc[13] ),
    .IN2(\tx_pcm_16[13] ));
 NND200 _3869_ (.OUT1(_0794_),
    .IN1(\u_pwm_dac.sigma_delta_acc[13] ),
    .IN2(\tx_pcm_16[13] ));
 NND200 _3870_ (.OUT1(_0795_),
    .IN1(_0793_),
    .IN2(_0794_));
 XNR200 _3871_ (.OUT1(_0145_),
    .IN1(_0792_),
    .IN2(_0795_));
 AND200 _3872_ (.OUT1(_0796_),
    .IN1(\u_pwm_dac.sigma_delta_acc[14] ),
    .IN2(\tx_pcm_16[14] ));
 NND200 _3873_ (.OUT1(_0797_),
    .IN1(\u_pwm_dac.sigma_delta_acc[14] ),
    .IN2(\tx_pcm_16[14] ));
 OR2100 _3874_ (.OUT1(_0798_),
    .IN1(\u_pwm_dac.sigma_delta_acc[14] ),
    .IN2(\tx_pcm_16[14] ));
 NND200 _3875_ (.OUT1(_0799_),
    .IN1(_0797_),
    .IN2(_0798_));
 NND200 _3876_ (.OUT1(_0800_),
    .IN1(_0792_),
    .IN2(_0793_));
 NND200 _3877_ (.OUT1(_0801_),
    .IN1(_0794_),
    .IN2(_0800_));
 XNR200 _3878_ (.OUT1(_0146_),
    .IN1(_0799_),
    .IN2(_0801_));
 NOR200 _3879_ (.OUT1(_0802_),
    .IN1(_0618_),
    .IN2(\u_pwm_dac.sigma_delta_acc[15] ));
 NND200 _3880_ (.OUT1(_0803_),
    .IN1(_0618_),
    .IN2(\u_pwm_dac.sigma_delta_acc[15] ));
 ADNR00 _3881_ (.OUT1(_0804_),
    .IN1(_0798_),
    .IN2(_0801_),
    .IN3(_0796_));
 XOR300 _3882_ (.OUT1(_0147_),
    .IN1(\tx_pcm_16[15] ),
    .IN2(\u_pwm_dac.sigma_delta_acc[15] ),
    .IN3(_0804_));
 XOR200 _3883_ (.OUT1(_0137_),
    .IN1(\u_core.u_clk_gen.div_cnt[0] ),
    .IN2(\u_core.u_clk_gen.div_cnt[1] ));
 AND300 _3884_ (.OUT1(_0805_),
    .IN1(\u_core.u_clk_gen.div_cnt[0] ),
    .IN2(\u_core.u_clk_gen.div_cnt[1] ),
    .IN3(\u_core.u_clk_gen.div_cnt[2] ));
 INVR00 _3885_ (.OUT1(_0806_),
    .IN1(_0805_));
 ADNR00 _3886_ (.OUT1(_0807_),
    .IN1(\u_core.u_clk_gen.div_cnt[0] ),
    .IN2(\u_core.u_clk_gen.div_cnt[1] ),
    .IN3(\u_core.u_clk_gen.div_cnt[2] ));
 NOR200 _3887_ (.OUT1(_0138_),
    .IN1(_0805_),
    .IN2(_0807_));
 AND200 _3888_ (.OUT1(_0010_),
    .IN1(\u_core.u_clk_gen.div_cnt[3] ),
    .IN2(_0805_));
 NOR200 _3889_ (.OUT1(_0808_),
    .IN1(\u_core.u_clk_gen.div_cnt[3] ),
    .IN2(_0805_));
 NOR200 _3890_ (.OUT1(_0019_),
    .IN1(\u_core.u_clk_gen.div_cnt[3] ),
    .IN2(_0806_));
 NOR200 _3891_ (.OUT1(_0139_),
    .IN1(_0010_),
    .IN2(_0808_));
 ORND00 _3892_ (.OUT1(_0140_),
    .IN1(_0802_),
    .IN2(_0804_),
    .IN3(_0803_));
 XOR200 _3893_ (.OUT1(_0141_),
    .IN1(\u_pwm_dac.sigma_delta_acc[0] ),
    .IN2(\tx_pcm_16[0] ));
 AND200 _3894_ (.OUT1(_0809_),
    .IN1(\u_factory_test.te[3] ),
    .IN2(hfn_buf_65_L0_net_47));
 NND200 _3895_ (.OUT1(_0810_),
    .IN1(hfn_buf_65_L0_net_52),
    .IN2(\u_factory_test.te[3] ));
 NOR200 _3896_ (.OUT1(_0045_),
    .IN1(_0620_),
    .IN2(_0810_));
 NOR200 _3897_ (.OUT1(_0811_),
    .IN1(\u_factory_test.frame[3] ),
    .IN2(_0050_));
 NOR200 _3898_ (.OUT1(_0812_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(_0622_));
 NND400 _3899_ (.OUT1(_0813_),
    .IN1(_0624_),
    .IN2(_0809_),
    .IN3(_0811_),
    .IN4(_0812_));
 INVR00 _3900_ (.OUT1(_0047_),
    .IN1(hfn_buf_4_L0_net_2));
 NND200 _3901_ (.OUT1(_0814_),
    .IN1(\u_factory_test.sig[2] ),
    .IN2(_0047_));
 AND400 _3902_ (.OUT1(_0815_),
    .IN1(_0627_),
    .IN2(_0628_),
    .IN3(\u_factory_test.sig[4] ),
    .IN4(\u_factory_test.sig[6] ));
 NOR200 _3903_ (.OUT1(_0816_),
    .IN1(\u_factory_test.sig[11] ),
    .IN2(\u_factory_test.sig[15] ));
 NND400 _3904_ (.OUT1(_0817_),
    .IN1(\u_factory_test.sig[7] ),
    .IN2(_0632_),
    .IN3(_0633_),
    .IN4(\u_factory_test.sig[10] ));
 NOR400 _3905_ (.OUT1(_0818_),
    .IN1(_0636_),
    .IN2(_0637_),
    .IN3(\u_factory_test.sig[14] ),
    .IN4(_0817_));
 NND500 _3906_ (.OUT1(_0819_),
    .IN1(_0625_),
    .IN2(_0626_),
    .IN3(_0815_),
    .IN4(_0816_),
    .IN5(_0818_));
 NOR200 _3907_ (.OUT1(_0048_),
    .IN1(_0814_),
    .IN2(_0819_));
 NOR200 _3908_ (.OUT1(_0820_),
    .IN1(\u_factory_test.slot[1] ),
    .IN2(\u_factory_test.slot[2] ));
 OR2100 _3909_ (.OUT1(_0821_),
    .IN1(\u_factory_test.slot[1] ),
    .IN2(\u_factory_test.slot[2] ));
 XNR200 _3910_ (.OUT1(_0822_),
    .IN1(\u_factory_test.slot[3] ),
    .IN2(_0820_));
 NND200 _3911_ (.OUT1(_0823_),
    .IN1(\u_factory_test.slot[1] ),
    .IN2(\u_factory_test.slot[2] ));
 NOR200 _3912_ (.OUT1(_0824_),
    .IN1(_0641_),
    .IN2(_0067_));
 ORND00 _3913_ (.OUT1(_0825_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0066_),
    .IN3(\u_factory_test.slot[1] ));
 NOR200 _3914_ (.OUT1(_0826_),
    .IN1(_0641_),
    .IN2(_0065_));
 ORND00 _3915_ (.OUT1(_0827_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0064_),
    .IN3(\u_factory_test.slot[2] ));
 OAI400 _3916_ (.OUT1(_0828_),
    .IN1(_0824_),
    .IN2(_0825_),
    .IN3(_0826_),
    .IN4(_0827_));
 AND300 _3917_ (.OUT1(_0829_),
    .IN1(_0821_),
    .IN2(_0823_),
    .IN3(_0828_));
 MX2100 _3918_ (.S(hfn_buf_95_L0_net_0),
    .D0(_0063_),
    .OUT1(_0830_),
    .D1(_0062_));
 NOR200 _3919_ (.OUT1(_0831_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0061_));
 ORND00 _3920_ (.OUT1(_0832_),
    .IN1(_0641_),
    .IN2(_0060_),
    .IN3(_0820_));
 OAI400 _3921_ (.OUT1(_0833_),
    .IN1(_0823_),
    .IN2(_0830_),
    .IN3(_0831_),
    .IN4(_0832_));
 ORND00 _3922_ (.OUT1(_0834_),
    .IN1(_0829_),
    .IN2(_0833_),
    .IN3(_0822_));
 NOR200 _3923_ (.OUT1(_0835_),
    .IN1(_0641_),
    .IN2(_0059_));
 ORND00 _3924_ (.OUT1(_0836_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0058_),
    .IN3(\u_factory_test.slot[1] ));
 NOR200 _3925_ (.OUT1(_0837_),
    .IN1(_0641_),
    .IN2(_0056_));
 ORND00 _3926_ (.OUT1(_0838_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0057_),
    .IN3(\u_factory_test.slot[2] ));
 OAI400 _3927_ (.OUT1(_0839_),
    .IN1(_0835_),
    .IN2(_0836_),
    .IN3(_0837_),
    .IN4(_0838_));
 AND300 _3928_ (.OUT1(_0840_),
    .IN1(_0821_),
    .IN2(_0823_),
    .IN3(_0839_));
 NOR200 _3929_ (.OUT1(_0841_),
    .IN1(hfn_buf_95_L0_net_1),
    .IN2(_0055_));
 NOR200 _3930_ (.OUT1(_0842_),
    .IN1(_0641_),
    .IN2(_0054_));
 NOR300 _3931_ (.OUT1(_0843_),
    .IN1(_0823_),
    .IN2(_0841_),
    .IN3(_0842_));
 NOR200 _3932_ (.OUT1(_0844_),
    .IN1(_0641_),
    .IN2(_0052_));
 ORND00 _3933_ (.OUT1(_0845_),
    .IN1(hfn_buf_95_L0_net_0),
    .IN2(_0053_),
    .IN3(_0820_));
 NOR200 _3934_ (.OUT1(_0846_),
    .IN1(_0844_),
    .IN2(_0845_));
 NOR200 _3935_ (.OUT1(_0847_),
    .IN1(\u_factory_test.slot[4] ),
    .IN2(\u_factory_test.slot[3] ));
 NOR400 _3936_ (.OUT1(_0848_),
    .IN1(_0840_),
    .IN2(_0843_),
    .IN3(_0846_),
    .IN4(_0847_));
 OR2100 _3937_ (.OUT1(_0849_),
    .IN1(_0822_),
    .IN2(_0848_));
 ORND00 _3938_ (.OUT1(_0850_),
    .IN1(\u_factory_test.slot[3] ),
    .IN2(_0821_),
    .IN3(_0643_));
 AND500 _3939_ (.OUT1(test_so),
    .IN1(_0642_),
    .IN2(test_done),
    .IN3(_0834_),
    .IN4(_0849_),
    .IN5(_0850_));
 AND200 _3940_ (.OUT1(core_rst_n_in),
    .IN1(\u_factory_test.hold_n ),
    .IN2(rst_n));
 NND200 _3941_ (.OUT1(_0851_),
    .IN1(_0648_),
    .IN2(_0649_));
 NOR200 _3942_ (.OUT1(_0852_),
    .IN1(\u_core.u_dsp_sequencer.state[5] ),
    .IN2(_0851_));
 OR2100 _3943_ (.OUT1(_0853_),
    .IN1(_0851_),
    .IN2(\u_core.u_dsp_sequencer.state[5] ));
 NOR300 _3944_ (.OUT1(_0854_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[3] ),
    .IN3(\u_core.u_dsp_sequencer.state[1] ));
 OR3100 _3945_ (.OUT1(_0855_),
    .IN1(\u_core.u_dsp_sequencer.state[3] ),
    .IN2(\u_core.u_dsp_sequencer.state[2] ),
    .IN3(\u_core.u_dsp_sequencer.state[1] ));
 NND200 _3946_ (.OUT1(_0856_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0854_));
 NOR200 _3947_ (.OUT1(_0857_),
    .IN1(hfn_buf_7_L0_net_0),
    .IN2(hfn_buf_91_L0_net_0));
 NND200 _3948_ (.OUT1(_0858_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0857_));
 NND200 _3949_ (.OUT1(_0859_),
    .IN1(\u_core.u_dsp_sequencer.state[8] ),
    .IN2(\u_core.u_dsp_sequencer.state[0] ));
 AND300 _3950_ (.OUT1(_0860_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0859_),
    .IN3(_0857_));
 NND300 _3951_ (.OUT1(_0861_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0859_),
    .IN3(_0857_));
 MX2100 _3952_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_addr[2] ),
    .OUT1(_0862_),
    .D1(\u_core.seq_buf_wr_addr[2] ));
 INVR00 _3953_ (.OUT1(_0863_),
    .IN1(_0862_));
 MX2100 _3954_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_addr[3] ),
    .OUT1(_0864_),
    .D1(\u_core.seq_buf_wr_addr[3] ));
 INVR00 _3955_ (.OUT1(_0865_),
    .IN1(_0864_));
 NND200 _3956_ (.OUT1(_0866_),
    .IN1(_0862_),
    .IN2(_0864_));
 NOR200 _3957_ (.OUT1(_0867_),
    .IN1(\u_core.sample_wr_en ),
    .IN2(hfn_buf_9_L0_net_0));
 NOR200 _3958_ (.OUT1(_0868_),
    .IN1(\u_core.seq_buf_we ),
    .IN2(hfn_buf_8_L0_net_0));
 NOR300 _3959_ (.OUT1(_0869_),
    .IN1(clknet_1_0_0_clk),
    .IN2(_0867_),
    .IN3(_0868_));
 INVR00 _3960_ (.OUT1(_0870_),
    .IN1(_0869_));
 MX2100 _3961_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_addr[0] ),
    .OUT1(_0871_),
    .D1(\u_core.seq_buf_wr_addr[0] ));
 MX2100 _3962_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_addr[1] ),
    .OUT1(_0872_),
    .D1(\u_core.seq_buf_wr_addr[1] ));
 INVR00 _3963_ (.OUT1(_0873_),
    .IN1(_0872_));
 NND300 _3964_ (.OUT1(_0874_),
    .IN1(_0869_),
    .IN2(_0871_),
    .IN3(_0872_));
 NOR200 _3965_ (.OUT1(\u_core.u_frame_buffer.wclk[0] ),
    .IN1(_0866_),
    .IN2(_0874_));
 OR3100 _3966_ (.OUT1(_0875_),
    .IN1(_0870_),
    .IN2(_0871_),
    .IN3(_0873_));
 NOR200 _3967_ (.OUT1(\u_core.u_frame_buffer.wclk[1] ),
    .IN1(_0866_),
    .IN2(_0875_));
 NND300 _3968_ (.OUT1(_0876_),
    .IN1(_0869_),
    .IN2(_0871_),
    .IN3(_0873_));
 NOR200 _3969_ (.OUT1(\u_core.u_frame_buffer.wclk[2] ),
    .IN1(_0866_),
    .IN2(_0876_));
 OR3100 _3970_ (.OUT1(_0877_),
    .IN1(_0870_),
    .IN2(_0871_),
    .IN3(_0872_));
 NOR200 _3971_ (.OUT1(\u_core.u_frame_buffer.wclk[3] ),
    .IN1(_0866_),
    .IN2(_0877_));
 NND200 _3972_ (.OUT1(_0878_),
    .IN1(_0863_),
    .IN2(_0864_));
 NOR200 _3973_ (.OUT1(\u_core.u_frame_buffer.wclk[4] ),
    .IN1(_0874_),
    .IN2(_0878_));
 NOR200 _3974_ (.OUT1(\u_core.u_frame_buffer.wclk[5] ),
    .IN1(_0875_),
    .IN2(_0878_));
 NOR200 _3975_ (.OUT1(\u_core.u_frame_buffer.wclk[6] ),
    .IN1(_0876_),
    .IN2(_0878_));
 NOR200 _3976_ (.OUT1(\u_core.u_frame_buffer.wclk[7] ),
    .IN1(_0877_),
    .IN2(_0878_));
 NND200 _3977_ (.OUT1(_0879_),
    .IN1(_0862_),
    .IN2(_0865_));
 NOR200 _3978_ (.OUT1(\u_core.u_frame_buffer.wclk[8] ),
    .IN1(_0874_),
    .IN2(_0879_));
 NOR200 _3979_ (.OUT1(\u_core.u_frame_buffer.wclk[9] ),
    .IN1(_0875_),
    .IN2(_0879_));
 NOR200 _3980_ (.OUT1(\u_core.u_frame_buffer.wclk[10] ),
    .IN1(_0876_),
    .IN2(_0879_));
 NOR200 _3981_ (.OUT1(\u_core.u_frame_buffer.wclk[11] ),
    .IN1(_0877_),
    .IN2(_0879_));
 NND200 _3982_ (.OUT1(_0880_),
    .IN1(_0863_),
    .IN2(_0865_));
 NOR200 _3983_ (.OUT1(\u_core.u_frame_buffer.wclk[12] ),
    .IN1(_0874_),
    .IN2(_0880_));
 NOR200 _3984_ (.OUT1(\u_core.u_frame_buffer.wclk[13] ),
    .IN1(_0875_),
    .IN2(_0880_));
 NOR200 _3985_ (.OUT1(\u_core.u_frame_buffer.wclk[14] ),
    .IN1(_0876_),
    .IN2(_0880_));
 NOR200 _3986_ (.OUT1(\u_core.u_frame_buffer.wclk[15] ),
    .IN1(_0877_),
    .IN2(_0880_));
 NOR200 _3987_ (.OUT1(_0881_),
    .IN1(\u_core.tick_cnt[1] ),
    .IN2(\u_core.tick_cnt[5] ));
 NOR200 _3988_ (.OUT1(_0882_),
    .IN1(\u_core.tick_cnt[3] ),
    .IN2(\u_core.tick_cnt[2] ));
 AND500 _3989_ (.OUT1(_0009_),
    .IN1(\u_core.tick_cnt[0] ),
    .IN2(\u_core.tick_cnt[4] ),
    .IN3(\u_core.bclk_rise ),
    .IN4(_0881_),
    .IN5(_0882_));
 NND400 _3990_ (.OUT1(_0883_),
    .IN1(\u_core.sample_idx[0] ),
    .IN2(\u_core.sample_idx[1] ),
    .IN3(\u_core.sample_idx[2] ),
    .IN4(\u_core.sample_idx[3] ));
 NOR200 _3991_ (.OUT1(_0014_),
    .IN1(_0068_),
    .IN2(_0883_));
 AND400 _3992_ (.OUT1(_0884_),
    .IN1(\cycle_count[7] ),
    .IN2(\cycle_count[6] ),
    .IN3(\cycle_count[9] ),
    .IN4(\cycle_count[8] ));
 NOR300 _3993_ (.OUT1(_0885_),
    .IN1(\cycle_count[10] ),
    .IN2(\cycle_count[11] ),
    .IN3(_0884_));
 OR3100 _3994_ (.OUT1(_0886_),
    .IN1(\cycle_count[10] ),
    .IN2(\cycle_count[11] ),
    .IN3(_0884_));
 NND200 _3995_ (.OUT1(_0887_),
    .IN1(_0886_),
    .IN2(hfn_buf_9_L0_net_2));
 INVR00 _3996_ (.OUT1(_0008_),
    .IN1(_0887_));
 NOR200 _3997_ (.OUT1(_0888_),
    .IN1(\u_core.u_dsp_sequencer.state[3] ),
    .IN2(\u_core.u_dsp_sequencer.state[5] ));
 OR2100 _3998_ (.OUT1(_0889_),
    .IN1(\u_core.u_dsp_sequencer.state[3] ),
    .IN2(\u_core.u_dsp_sequencer.state[5] ));
 NND300 _3999_ (.OUT1(_0890_),
    .IN1(_0644_),
    .IN2(_0091_),
    .IN3(_0888_));
 NND200 _4000_ (.OUT1(_0891_),
    .IN1(_0049_),
    .IN2(_0890_));
 NND300 _4001_ (.OUT1(_0892_),
    .IN1(_0049_),
    .IN2(_0089_),
    .IN3(_0890_));
 NOR200 _4002_ (.OUT1(_0893_),
    .IN1(hfn_buf_88_L0_net_1),
    .IN2(hfn_buf_87_L0_net_1));
 OR2100 _4003_ (.OUT1(_0894_),
    .IN1(_0049_),
    .IN2(_0890_));
 OR2100 _4004_ (.OUT1(_0895_),
    .IN1(_0089_),
    .IN2(_0894_));
 NND200 _4005_ (.OUT1(_0896_),
    .IN1(_0685_),
    .IN2(\u_core.frame_full_pulse ));
 NND200 _4006_ (.OUT1(_0897_),
    .IN1(\u_core.u_dsp_sequencer.state[8] ),
    .IN2(_0896_));
 NND200 _4007_ (.OUT1(_0898_),
    .IN1(_0887_),
    .IN2(_0897_));
 MX2100 _4008_ (.S(\u_core.u_dsp_sequencer.cyc[5] ),
    .D0(_0895_),
    .OUT1(_0899_),
    .D1(_0892_));
 NND500 _4009_ (.OUT1(_0900_),
    .IN1(\u_core.u_dsp_sequencer.state[1] ),
    .IN2(_0071_),
    .IN3(_0719_),
    .IN4(_0893_),
    .IN5(_0899_));
 NOR200 _4010_ (.OUT1(_0901_),
    .IN1(hfn_buf_6_L0_net_2),
    .IN2(_0900_));
 OR3100 _4011_ (.OUT1(_0007_),
    .IN1(\u_core.u_dsp_sequencer.state[0] ),
    .IN2(_0901_),
    .IN3(_0898_));
 NND200 _4012_ (.OUT1(_0902_),
    .IN1(_0645_),
    .IN2(_0890_));
 NOR200 _4013_ (.OUT1(_0903_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[6] ));
 NND200 _4014_ (.OUT1(_0904_),
    .IN1(_0644_),
    .IN2(_0648_));
 NOR200 _4015_ (.OUT1(_0905_),
    .IN1(_0902_),
    .IN2(_0904_));
 XNR200 _4016_ (.OUT1(_0906_),
    .IN1(_0071_),
    .IN2(_0905_));
 NND300 _4017_ (.OUT1(_0907_),
    .IN1(_0891_),
    .IN2(_0894_),
    .IN3(_0906_));
 NND200 _4018_ (.OUT1(_0908_),
    .IN1(_0089_),
    .IN2(_0902_));
 OR2100 _4019_ (.OUT1(_0909_),
    .IN1(_0089_),
    .IN2(_0902_));
 NOR200 _4020_ (.OUT1(_0910_),
    .IN1(hfn_buf_87_L0_net_1),
    .IN2(_0854_));
 ORND00 _4021_ (.OUT1(_0911_),
    .IN1(hfn_buf_7_L0_net_0),
    .IN2(_0616_),
    .IN3(hfn_buf_88_L0_net_0));
 NOR201 _4022_ (.OUT1(_0912_),
    .IN1(_0911_),
    .IN2(_0910_));
 NND400 _4023_ (.OUT1(_0913_),
    .IN1(_0721_),
    .IN2(_0908_),
    .IN3(_0909_),
    .IN4(_0912_));
 NOR200 _4024_ (.OUT1(_0914_),
    .IN1(_0907_),
    .IN2(_0913_));
 OR2101 _4025_ (.OUT1(_0915_),
    .IN1(_0907_),
    .IN2(_0913_));
 NND200 _4026_ (.OUT1(_0916_),
    .IN1(_0915_),
    .IN2(net1));
 NND300 _4027_ (.OUT1(_0917_),
    .IN1(\u_core.u_dsp_sequencer.state[8] ),
    .IN2(\u_core.frame_full_pulse ),
    .IN3(net1));
 OAI400 _4028_ (.OUT1(_0006_),
    .IN1(_0916_),
    .IN2(_0649_),
    .IN3(_0917_),
    .IN4(\u_core.bypass_lat ));
 NND200 _4029_ (.OUT1(_0918_),
    .IN1(net1),
    .IN2(_0914_));
 OAI400 _4030_ (.OUT1(_0005_),
    .IN1(_0648_),
    .IN2(_0916_),
    .IN3(_0918_),
    .IN4(_0649_));
 OAI400 _4031_ (.OUT1(_0004_),
    .IN1(_0916_),
    .IN2(_0647_),
    .IN3(_0918_),
    .IN4(_0648_));
 NND400 _4032_ (.OUT1(_0919_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN2(_0721_),
    .IN3(_0724_),
    .IN4(_0893_));
 NND200 _4033_ (.OUT1(_0920_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(_0919_));
 NND200 _4034_ (.OUT1(_0921_),
    .IN1(\u_core.u_dsp_sequencer.state[5] ),
    .IN2(_0914_));
 ADNR00 _4035_ (.OUT1(_0003_),
    .IN1(_0920_),
    .IN2(_0921_),
    .IN3(_0008_));
 NOR500 _4036_ (.OUT1(_0922_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[3] ),
    .IN3(hfn_buf_91_L0_net_3),
    .IN4(\u_core.u_dsp_sequencer.state[8] ),
    .IN5(\u_core.u_dsp_sequencer.state[0] ));
 NND200 _4037_ (.OUT1(_0923_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0922_));
 NND200 _4038_ (.OUT1(_0924_),
    .IN1(_0914_),
    .IN2(_0923_));
 AND300 _4039_ (.OUT1(_0925_),
    .IN1(hfn_buf_5_L0_net_1),
    .IN2(net1),
    .IN3(_0900_));
 AND200 _4040_ (.OUT1(_0926_),
    .IN1(_0924_),
    .IN2(_0925_));
 NND200 _4041_ (.OUT1(_0927_),
    .IN1(\u_core.u_dsp_sequencer.state[3] ),
    .IN2(_0926_));
 NND200 _4042_ (.OUT1(_0928_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(_0885_));
 ORND00 _4043_ (.OUT1(_0002_),
    .IN1(_0919_),
    .IN2(_0928_),
    .IN3(_0927_));
 NOR300 _4044_ (.OUT1(_0929_),
    .IN1(hfn_buf_6_L0_net_1),
    .IN2(_0008_),
    .IN3(_0924_));
 AOI400 _4045_ (.OUT1(_0930_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(_0926_),
    .IN3(\u_core.u_dsp_sequencer.state[3] ),
    .IN4(_0929_));
 INVR02 _4046_ (.OUT1(_0001_),
    .IN1(_0930_));
 NND200 _4047_ (.OUT1(_0931_),
    .IN1(\u_core.u_dsp_sequencer.state[1] ),
    .IN2(_0925_));
 ORND00 _4048_ (.OUT1(_0932_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[1] ),
    .IN3(_0929_));
 NND201 _4049_ (.OUT1(_0000_),
    .IN1(_0932_),
    .IN2(_0931_));
 AND300 _4050_ (.OUT1(\u_core.u_dsp_sequencer.thr_valid_in ),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(_0723_),
    .IN3(_0730_));
 NOR200 _4051_ (.OUT1(_0933_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(\u_factory_test.frame[3] ));
 NND500 _4052_ (.OUT1(_0934_),
    .IN1(\u_factory_test.te[3] ),
    .IN2(\u_factory_test.frame[4] ),
    .IN3(_0622_),
    .IN4(_0624_),
    .IN5(_0933_));
 ORND00 _4053_ (.OUT1(core_bypass),
    .IN1(\u_factory_test.te[3] ),
    .IN2(_0687_),
    .IN3(_0934_));
 MX2100 _4054_ (.S(\u_factory_test.te[3] ),
    .D0(soft_hard),
    .OUT1(_0935_),
    .D1(\u_factory_test.frame[3] ));
 INVR00 _4055_ (.OUT1(core_soft_hard),
    .IN1(_0935_));
 MX2100 _4056_ (.S(\u_factory_test.te[3] ),
    .D0(thr_sel[0]),
    .OUT1(_0936_),
    .D1(\u_factory_test.frame[0] ));
 INVR00 _4057_ (.OUT1(\core_thr_sel[0] ),
    .IN1(_0936_));
 MX2100 _4058_ (.S(\u_factory_test.te[3] ),
    .D0(thr_sel[1]),
    .OUT1(_0937_),
    .D1(\u_factory_test.frame[1] ));
 INVR00 _4059_ (.OUT1(\core_thr_sel[1] ),
    .IN1(_0937_));
 MX2100 _4060_ (.S(\u_factory_test.te[3] ),
    .D0(thr_sel[2]),
    .OUT1(_0938_),
    .D1(\u_factory_test.frame[2] ));
 INVR00 _4061_ (.OUT1(\core_thr_sel[2] ),
    .IN1(_0938_));
 MX2100 _4062_ (.S(\u_factory_test.te[3] ),
    .D0(sd_in),
    .OUT1(_0939_),
    .D1(\u_factory_test.pat_bit ));
 INVR00 _4063_ (.OUT1(core_sd_in),
    .IN1(_0939_));
 NOR200 _4064_ (.OUT1(_0940_),
    .IN1(_0854_),
    .IN2(_0008_));
 NND200 _4065_ (.OUT1(_0941_),
    .IN1(_0887_),
    .IN2(hfn_buf_7_L0_net_4));
 AND200 _4066_ (.OUT1(_0942_),
    .IN1(_0940_),
    .IN2(_0900_));
 NOR200 _4067_ (.OUT1(_0943_),
    .IN1(hfn_buf_5_L0_net_1),
    .IN2(_0886_));
 ORND00 _4068_ (.OUT1(_0944_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_0914_),
    .IN3(_0920_));
 AND200 _4069_ (.OUT1(_0945_),
    .IN1(_0887_),
    .IN2(_0944_));
 NOR201 _4070_ (.OUT1(_0946_),
    .IN1(_0945_),
    .IN2(_0942_));
 NOR200 _4071_ (.OUT1(_0021_),
    .IN1(hfn_buf_87_L0_net_1),
    .IN2(_0946_));
 NOR200 _4072_ (.OUT1(_0947_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(_0915_));
 NOR200 _4073_ (.OUT1(_0948_),
    .IN1(_0611_),
    .IN2(hfn_buf_87_L0_net_1));
 NND200 _4074_ (.OUT1(_0949_),
    .IN1(hfn_buf_88_L0_net_1),
    .IN2(_0616_));
 NOR200 _4075_ (.OUT1(_0950_),
    .IN1(hfn_buf_88_L0_net_1),
    .IN2(_0616_));
 NOR200 _4076_ (.OUT1(_0951_),
    .IN1(_0948_),
    .IN2(_0950_));
 NND200 _4077_ (.OUT1(_0952_),
    .IN1(_0885_),
    .IN2(_0858_));
 NOR300 _4078_ (.OUT1(_0022_),
    .IN1(_0947_),
    .IN2(_0951_),
    .IN3(_0952_));
 ADNR00 _4079_ (.OUT1(_0953_),
    .IN1(hfn_buf_7_L0_net_0),
    .IN2(_0915_),
    .IN3(_0944_));
 NND200 _4080_ (.OUT1(_0954_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(hfn_buf_87_L0_net_0));
 NOR200 _4081_ (.OUT1(_0955_),
    .IN1(_0071_),
    .IN2(_0954_));
 XNR200 _4082_ (.OUT1(_0956_),
    .IN1(_0071_),
    .IN2(_0954_));
 NOR300 _4083_ (.OUT1(_0023_),
    .IN1(_0956_),
    .IN2(_0953_),
    .IN3(_0008_));
 ADNR00 _4084_ (.OUT1(_0957_),
    .IN1(_0924_),
    .IN2(_0942_),
    .IN3(_0945_));
 XNR200 _4085_ (.OUT1(_0958_),
    .IN1(_0613_),
    .IN2(_0955_));
 NOR200 _4086_ (.OUT1(_0024_),
    .IN1(_0957_),
    .IN2(_0958_));
 NOR200 _4087_ (.OUT1(_0959_),
    .IN1(_0610_),
    .IN2(_0612_));
 NND200 _4088_ (.OUT1(_0960_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(hfn_buf_89_L0_net_0));
 NND200 _4089_ (.OUT1(_0961_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(_0959_));
 OR2100 _4090_ (.OUT1(_0962_),
    .IN1(_0954_),
    .IN2(_0960_));
 NOR200 _4091_ (.OUT1(_0963_),
    .IN1(_0089_),
    .IN2(_0962_));
 AND200 _4092_ (.OUT1(_0964_),
    .IN1(_0089_),
    .IN2(_0962_));
 NOR300 _4093_ (.OUT1(_0025_),
    .IN1(_0957_),
    .IN2(_0963_),
    .IN3(_0964_));
 XOR200 _4094_ (.OUT1(_0965_),
    .IN1(_0070_),
    .IN2(_0963_));
 NOR200 _4095_ (.OUT1(_0026_),
    .IN1(_0957_),
    .IN2(_0965_));
 NOR300 _4096_ (.OUT1(_0966_),
    .IN1(_0614_),
    .IN2(_0615_),
    .IN3(_0962_));
 AND200 _4097_ (.OUT1(_0967_),
    .IN1(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN2(_0966_));
 NOR200 _4098_ (.OUT1(_0968_),
    .IN1(\u_core.u_dsp_sequencer.cyc[6] ),
    .IN2(_0966_));
 NOR300 _4099_ (.OUT1(_0027_),
    .IN1(_0952_),
    .IN2(_0967_),
    .IN3(_0968_));
 XOR200 _4100_ (.OUT1(_0969_),
    .IN1(_0092_),
    .IN2(_0967_));
 NOR200 _4101_ (.OUT1(_0028_),
    .IN1(_0957_),
    .IN2(_0969_));
 OAI400 _4102_ (.OUT1(_0041_),
    .IN1(_0008_),
    .IN2(_0900_),
    .IN3(_0917_),
    .IN4(_0685_));
 XNR200 _4103_ (.OUT1(_0970_),
    .IN1(_0612_),
    .IN2(_0888_));
 XNR200 _4104_ (.OUT1(_0971_),
    .IN1(hfn_buf_89_L0_net_1),
    .IN2(_0888_));
 NOR200 _4105_ (.OUT1(_0972_),
    .IN1(_0889_),
    .IN2(_0904_));
 OR4100 _4106_ (.OUT1(_0973_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[3] ),
    .IN3(\u_core.u_dsp_sequencer.state[5] ),
    .IN4(\u_core.u_dsp_sequencer.state[6] ));
 OR2100 _4107_ (.OUT1(_0974_),
    .IN1(_0973_),
    .IN2(\u_core.u_dsp_sequencer.cyc[4] ));
 INVR00 _4108_ (.OUT1(_0975_),
    .IN1(_0974_));
 ORND00 _4109_ (.OUT1(_0976_),
    .IN1(\u_core.u_dsp_sequencer.state[2] ),
    .IN2(\u_core.u_dsp_sequencer.state[6] ),
    .IN3(_0049_));
 INVR00 _4110_ (.OUT1(_0977_),
    .IN1(_0976_));
 OR3100 _4111_ (.OUT1(_0978_),
    .IN1(_0049_),
    .IN2(\u_core.u_dsp_sequencer.state[2] ),
    .IN3(\u_core.u_dsp_sequencer.state[6] ));
 AND200 _4112_ (.OUT1(_0979_),
    .IN1(_0976_),
    .IN2(_0978_));
 AND300 _4113_ (.OUT1(_0980_),
    .IN1(_0979_),
    .IN2(_0974_),
    .IN3(_0970_));
 NND500 _4114_ (.OUT1(_0981_),
    .IN1(hfn_buf_88_L0_net_1),
    .IN2(hfn_buf_87_L0_net_1),
    .IN3(_0970_),
    .IN4(_0974_),
    .IN5(_0979_));
 NOR200 _4115_ (.OUT1(_0982_),
    .IN1(_0071_),
    .IN2(_0889_));
 ORND00 _4116_ (.OUT1(_0983_),
    .IN1(_0071_),
    .IN2(_0889_),
    .IN3(_0978_));
 NND400 _4117_ (.OUT1(_0984_),
    .IN1(_0974_),
    .IN2(_0976_),
    .IN3(_0981_),
    .IN4(_0983_));
 AND200 _4118_ (.OUT1(_0985_),
    .IN1(_0070_),
    .IN2(_0719_));
 NND200 _4119_ (.OUT1(_0986_),
    .IN1(_0070_),
    .IN2(_0719_));
 NND200 _4120_ (.OUT1(_0987_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN2(_0973_));
 AND200 _4121_ (.OUT1(_0988_),
    .IN1(_0985_),
    .IN2(_0987_));
 AND400 _4122_ (.OUT1(_0989_),
    .IN1(_0610_),
    .IN2(hfn_buf_89_L0_net_1),
    .IN3(_0723_),
    .IN4(_0950_));
 NND400 _4123_ (.OUT1(_0990_),
    .IN1(_0610_),
    .IN2(hfn_buf_89_L0_net_1),
    .IN3(_0723_),
    .IN4(_0950_));
 NOR300 _4124_ (.OUT1(_0991_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(_0612_),
    .IN3(_0954_));
 NND200 _4125_ (.OUT1(_0992_),
    .IN1(_0049_),
    .IN2(_0723_));
 NOR200 _4126_ (.OUT1(_0993_),
    .IN1(_0991_),
    .IN2(_0992_));
 ORND00 _4127_ (.OUT1(_0994_),
    .IN1(_0616_),
    .IN2(_0993_),
    .IN3(_0990_));
 NND300 _4128_ (.OUT1(_0995_),
    .IN1(_0984_),
    .IN2(_0988_),
    .IN3(_0994_));
 OR3100 _4129_ (.OUT1(_0996_),
    .IN1(_0088_),
    .IN2(_0907_),
    .IN3(_0910_));
 NND300 _4130_ (.OUT1(_0997_),
    .IN1(hfn_buf_89_L0_net_1),
    .IN2(_0891_),
    .IN3(_0905_));
 NND300 _4131_ (.OUT1(_0998_),
    .IN1(_0894_),
    .IN2(_0996_),
    .IN3(_0997_));
 NND300 _4132_ (.OUT1(_0999_),
    .IN1(_0721_),
    .IN2(_0908_),
    .IN3(_0998_));
 NND300 _4133_ (.OUT1(_1000_),
    .IN1(_0909_),
    .IN2(_0985_),
    .IN3(_0999_));
 NND200 _4134_ (.OUT1(_1001_),
    .IN1(_1000_),
    .IN2(_0915_));
 NND300 _4135_ (.OUT1(_1002_),
    .IN1(_0090_),
    .IN2(_1001_),
    .IN3(_0725_));
 NND200 _4136_ (.OUT1(_1003_),
    .IN1(_0995_),
    .IN2(_1002_));
 AND300 _4137_ (.OUT1(_1004_),
    .IN1(hfn_buf_87_L0_net_0),
    .IN2(_1001_),
    .IN3(_0725_));
 NND200 _4138_ (.OUT1(_1005_),
    .IN1(_1004_),
    .IN2(_0940_));
 NND300 _4139_ (.OUT1(_1006_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_valid_out ),
    .IN3(_0885_));
 ADNR00 _4140_ (.OUT1(_1007_),
    .IN1(hfn_buf_88_L0_net_1),
    .IN2(_0970_),
    .IN3(_0982_));
 OAI400 _4141_ (.OUT1(_1008_),
    .IN1(_0071_),
    .IN2(_0889_),
    .IN3(_0971_),
    .IN4(_0611_));
 AND200 _4142_ (.OUT1(_1009_),
    .IN1(_0978_),
    .IN2(_0987_));
 NND200 _4143_ (.OUT1(_1010_),
    .IN1(_0978_),
    .IN2(_0987_));
 ADNR00 _4144_ (.OUT1(_1011_),
    .IN1(_0976_),
    .IN2(_1008_),
    .IN3(_1010_));
 ORND00 _4145_ (.OUT1(_1012_),
    .IN1(_0977_),
    .IN2(_1007_),
    .IN3(_1009_));
 NOR200 _4146_ (.OUT1(_1013_),
    .IN1(_0975_),
    .IN2(_1011_));
 NND400 _4147_ (.OUT1(_1014_),
    .IN1(_0721_),
    .IN2(_0948_),
    .IN3(_0980_),
    .IN4(_0987_));
 ORND00 _4148_ (.OUT1(_1015_),
    .IN1(_0722_),
    .IN2(_1013_),
    .IN3(_1014_));
 NND300 _4149_ (.OUT1(_1016_),
    .IN1(_0090_),
    .IN2(_0727_),
    .IN3(_1015_));
 NOR200 _4150_ (.OUT1(_1017_),
    .IN1(_0854_),
    .IN2(_1016_));
 INVR00 _4151_ (.OUT1(_1018_),
    .IN1(hfn_buf_11_L0_net_0));
 AOI400 _4152_ (.OUT1(_1019_),
    .IN1(_0943_),
    .IN2(_1003_),
    .IN3(hfn_buf_11_L0_net_0),
    .IN4(net1));
 NND300 _4153_ (.OUT1(_0020_),
    .IN1(_1019_),
    .IN2(_1006_),
    .IN3(_1005_));
 NND400 _4154_ (.OUT1(_1020_),
    .IN1(_0893_),
    .IN2(_0970_),
    .IN3(_0974_),
    .IN4(_0979_));
 NND300 _4155_ (.OUT1(_1021_),
    .IN1(_0612_),
    .IN2(_0889_),
    .IN3(_0978_));
 AND500 _4156_ (.OUT1(_1022_),
    .IN1(_0070_),
    .IN2(_0974_),
    .IN3(_0976_),
    .IN4(_0987_),
    .IN5(_1021_));
 NND400 _4157_ (.OUT1(_1023_),
    .IN1(_0616_),
    .IN2(_0730_),
    .IN3(_0985_),
    .IN4(_0987_));
 ADNR00 _4158_ (.OUT1(_1024_),
    .IN1(_1020_),
    .IN2(_1022_),
    .IN3(_1023_));
 NOR200 _4159_ (.OUT1(_1025_),
    .IN1(hfn_buf_6_L0_net_5),
    .IN2(_0854_));
 NND200 _4160_ (.OUT1(_1026_),
    .IN1(hfn_buf_5_L0_net_1),
    .IN2(hfn_buf_7_L0_net_4));
 AND200 _4161_ (.OUT1(_1027_),
    .IN1(_1024_),
    .IN2(hfn_buf_12_L0_net_0));
 NND200 _4162_ (.OUT1(_1028_),
    .IN1(_1024_),
    .IN2(hfn_buf_12_L0_net_0));
 AND400 _4163_ (.OUT1(_1029_),
    .IN1(hfn_buf_6_L0_net_0),
    .IN2(_0984_),
    .IN3(_0988_),
    .IN4(_0994_));
 NND400 _4164_ (.OUT1(_1030_),
    .IN1(hfn_buf_6_L0_net_0),
    .IN2(_0984_),
    .IN3(_0988_),
    .IN4(_0994_));
 NOR200 _4165_ (.OUT1(_1031_),
    .IN1(_1027_),
    .IN2(_1029_));
 INVR00 _4166_ (.OUT1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_en ),
    .IN1(hfn_buf_13_L0_net_0));
 NND200 _4167_ (.OUT1(_1032_),
    .IN1(hfn_buf_87_L0_net_0),
    .IN2(_0730_));
 INVR00 _4168_ (.OUT1(_1033_),
    .IN1(_1032_));
 ADNR00 _4169_ (.OUT1(_1034_),
    .IN1(_0974_),
    .IN2(_1012_),
    .IN3(_0986_));
 ORND00 _4170_ (.OUT1(_1035_),
    .IN1(_0975_),
    .IN2(_1011_),
    .IN3(_0985_));
 NND300 _4171_ (.OUT1(_1036_),
    .IN1(_0950_),
    .IN2(_0988_),
    .IN3(_0980_));
 INVR00 _4172_ (.OUT1(_1037_),
    .IN1(hfn_buf_14_L0_net_0));
 ADNR00 _4173_ (.OUT1(_1038_),
    .IN1(hfn_buf_14_L0_net_0),
    .IN2(_1035_),
    .IN3(_1032_));
 ORND00 _4174_ (.OUT1(_1039_),
    .IN1(_1037_),
    .IN2(_1034_),
    .IN3(_1033_));
 NOR200 _4175_ (.OUT1(_1040_),
    .IN1(_1039_),
    .IN2(hfn_buf_5_L0_net_1));
 NND200 _4176_ (.OUT1(_1041_),
    .IN1(hfn_buf_6_L0_net_5),
    .IN2(_1038_));
 OAI400 _4177_ (.OUT1(_1042_),
    .IN1(\u_core.u_dsp_sequencer.state[3] ),
    .IN2(\u_core.u_dsp_sequencer.state[5] ),
    .IN3(\u_core.u_dsp_sequencer.state[6] ),
    .IN4(\u_core.u_dsp_sequencer.state[2] ));
 NOR200 _4178_ (.OUT1(_1043_),
    .IN1(_0889_),
    .IN2(_0903_));
 NND200 _4179_ (.OUT1(_1044_),
    .IN1(_0888_),
    .IN2(_0904_));
 AND200 _4180_ (.OUT1(_1045_),
    .IN1(_0973_),
    .IN2(_1042_));
 NND200 _4181_ (.OUT1(_1046_),
    .IN1(_0973_),
    .IN2(_1042_));
 NND200 _4182_ (.OUT1(_1047_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN2(_1045_));
 XNR200 _4183_ (.OUT1(_1048_),
    .IN1(_0089_),
    .IN2(_1046_));
 XNR200 _4184_ (.OUT1(_1049_),
    .IN1(_0089_),
    .IN2(_1045_));
 NND200 _4185_ (.OUT1(_1050_),
    .IN1(_0613_),
    .IN2(_1045_));
 NND200 _4186_ (.OUT1(_1051_),
    .IN1(_0049_),
    .IN2(_1046_));
 XOR300 _4187_ (.OUT1(_1052_),
    .IN1(_0613_),
    .IN2(_0888_),
    .IN3(_0903_));
 XOR300 _4188_ (.OUT1(_1053_),
    .IN1(_0049_),
    .IN2(_0888_),
    .IN3(_0903_));
 AND200 _4189_ (.OUT1(_1054_),
    .IN1(_0071_),
    .IN2(_0888_));
 NND200 _4190_ (.OUT1(_1055_),
    .IN1(_0071_),
    .IN2(_0888_));
 AOI400 _4191_ (.OUT1(_1056_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(_1046_),
    .IN3(_1053_),
    .IN4(_1055_));
 OAI400 _4192_ (.OUT1(_1057_),
    .IN1(_0610_),
    .IN2(_1045_),
    .IN3(_1052_),
    .IN4(_1054_));
 AOI400 _4193_ (.OUT1(_1058_),
    .IN1(\u_core.u_dsp_sequencer.cyc[4] ),
    .IN2(_1045_),
    .IN3(_1049_),
    .IN4(_1057_));
 ORND00 _4194_ (.OUT1(_1059_),
    .IN1(_1048_),
    .IN2(_1056_),
    .IN3(_1047_));
 ADNR00 _4195_ (.OUT1(_1060_),
    .IN1(_0615_),
    .IN2(_1059_),
    .IN3(_0986_));
 ORND00 _4196_ (.OUT1(_1061_),
    .IN1(\u_core.u_dsp_sequencer.cyc[5] ),
    .IN2(_1058_),
    .IN3(_0985_));
 NND200 _4197_ (.OUT1(_1062_),
    .IN1(_1049_),
    .IN2(_1053_));
 NOR200 _4198_ (.OUT1(_1063_),
    .IN1(_0071_),
    .IN2(_0888_));
 OR2100 _4199_ (.OUT1(_1064_),
    .IN1(_1054_),
    .IN2(_1063_));
 NND300 _4200_ (.OUT1(_1065_),
    .IN1(_0616_),
    .IN2(_0088_),
    .IN3(_0721_));
 NOR300 _4201_ (.OUT1(_1066_),
    .IN1(_1062_),
    .IN2(_1064_),
    .IN3(_1065_));
 OR3100 _4202_ (.OUT1(_1067_),
    .IN1(_1062_),
    .IN2(_1064_),
    .IN3(_1065_));
 ADNR00 _4203_ (.OUT1(_1068_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(hfn_buf_89_L0_net_1),
    .IN3(_0725_));
 NOR200 _4204_ (.OUT1(_1069_),
    .IN1(hfn_buf_87_L0_net_1),
    .IN2(_1068_));
 OR2100 _4205_ (.OUT1(_1070_),
    .IN1(hfn_buf_87_L0_net_1),
    .IN2(_1068_));
 ADNR00 _4206_ (.OUT1(_1071_),
    .IN1(_1061_),
    .IN2(_1067_),
    .IN3(_1070_));
 ORND00 _4207_ (.OUT1(_1072_),
    .IN1(_1060_),
    .IN2(hfn_buf_17_L0_net_0),
    .IN3(_1069_));
 NOR200 _4208_ (.OUT1(_1073_),
    .IN1(_1072_),
    .IN2(_1026_));
 NND200 _4209_ (.OUT1(_1074_),
    .IN1(hfn_buf_12_L0_net_1),
    .IN2(_1071_));
 NOR200 _4210_ (.OUT1(_1075_),
    .IN1(hfn_buf_18_L0_net_0),
    .IN2(hfn_buf_15_L0_net_2));
 INVR00 _4211_ (.OUT1(\u_core.u_dsp_sequencer.pred_en ),
    .IN1(hfn_buf_20_L0_net_3));
 NOR200 _4212_ (.OUT1(_0029_),
    .IN1(\cycle_count[0] ),
    .IN2(hfn_buf_8_L0_net_2));
 NOR200 _4213_ (.OUT1(_1076_),
    .IN1(\cycle_count[0] ),
    .IN2(\cycle_count[1] ));
 AND200 _4214_ (.OUT1(_1077_),
    .IN1(\cycle_count[0] ),
    .IN2(\cycle_count[1] ));
 NOR300 _4215_ (.OUT1(_0032_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1076_),
    .IN3(_1077_));
 NOR200 _4216_ (.OUT1(_1078_),
    .IN1(\cycle_count[2] ),
    .IN2(_1077_));
 AND200 _4217_ (.OUT1(_1079_),
    .IN1(\cycle_count[2] ),
    .IN2(_1077_));
 NOR300 _4218_ (.OUT1(_0033_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1078_),
    .IN3(_1079_));
 NOR200 _4219_ (.OUT1(_1080_),
    .IN1(\cycle_count[3] ),
    .IN2(_1079_));
 AND200 _4220_ (.OUT1(_1081_),
    .IN1(\cycle_count[3] ),
    .IN2(_1079_));
 NOR300 _4221_ (.OUT1(_0034_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1080_),
    .IN3(_1081_));
 NOR200 _4222_ (.OUT1(_1082_),
    .IN1(\cycle_count[4] ),
    .IN2(_1081_));
 AND200 _4223_ (.OUT1(_1083_),
    .IN1(\cycle_count[4] ),
    .IN2(_1081_));
 NOR300 _4224_ (.OUT1(_0035_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1082_),
    .IN3(_1083_));
 NOR200 _4225_ (.OUT1(_1084_),
    .IN1(\cycle_count[5] ),
    .IN2(_1083_));
 AND200 _4226_ (.OUT1(_1085_),
    .IN1(\cycle_count[5] ),
    .IN2(_1083_));
 NOR300 _4227_ (.OUT1(_0036_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1084_),
    .IN3(_1085_));
 NOR200 _4228_ (.OUT1(_1086_),
    .IN1(\cycle_count[6] ),
    .IN2(_1085_));
 AND200 _4229_ (.OUT1(_1087_),
    .IN1(\cycle_count[6] ),
    .IN2(_1085_));
 NOR300 _4230_ (.OUT1(_0037_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1086_),
    .IN3(_1087_));
 NOR200 _4231_ (.OUT1(_1088_),
    .IN1(\cycle_count[7] ),
    .IN2(_1087_));
 AND200 _4232_ (.OUT1(_1089_),
    .IN1(\cycle_count[7] ),
    .IN2(_1087_));
 NOR300 _4233_ (.OUT1(_0038_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1088_),
    .IN3(_1089_));
 AND200 _4234_ (.OUT1(_1090_),
    .IN1(\cycle_count[8] ),
    .IN2(_1089_));
 ORND00 _4235_ (.OUT1(_1091_),
    .IN1(\cycle_count[8] ),
    .IN2(_1089_),
    .IN3(net2));
 NOR200 _4236_ (.OUT1(_0039_),
    .IN1(_1090_),
    .IN2(_1091_));
 NOR200 _4237_ (.OUT1(_1092_),
    .IN1(\cycle_count[9] ),
    .IN2(_1090_));
 AND200 _4238_ (.OUT1(_1093_),
    .IN1(_0884_),
    .IN2(_1085_));
 NOR300 _4239_ (.OUT1(_0040_),
    .IN1(hfn_buf_8_L0_net_0),
    .IN2(_1092_),
    .IN3(_1093_));
 NOR200 _4240_ (.OUT1(_1094_),
    .IN1(\cycle_count[10] ),
    .IN2(_1093_));
 AND200 _4241_ (.OUT1(_1095_),
    .IN1(\cycle_count[10] ),
    .IN2(_1093_));
 NOR300 _4242_ (.OUT1(_0030_),
    .IN1(hfn_buf_8_L0_net_1),
    .IN2(_1094_),
    .IN3(_1095_));
 XNR200 _4243_ (.OUT1(_1096_),
    .IN1(\cycle_count[11] ),
    .IN2(_1095_));
 NOR200 _4244_ (.OUT1(_0031_),
    .IN1(hfn_buf_8_L0_net_0),
    .IN2(_1096_));
 XNR200 _4245_ (.OUT1(_1097_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(hfn_buf_89_L0_net_0));
 NOR200 _4246_ (.OUT1(_1098_),
    .IN1(_0049_),
    .IN2(_1097_));
 OR2100 _4247_ (.OUT1(_1099_),
    .IN1(_0049_),
    .IN2(_1097_));
 ORND00 _4248_ (.OUT1(_0042_),
    .IN1(_0732_),
    .IN2(_1032_),
    .IN3(_1099_));
 OAI400 _4249_ (.OUT1(_1100_),
    .IN1(_0088_),
    .IN2(_0732_),
    .IN3(_1099_),
    .IN4(hfn_buf_87_L0_net_0));
 NOR200 _4250_ (.OUT1(_0043_),
    .IN1(_0729_),
    .IN2(_1100_));
 NND300 _4251_ (.OUT1(_1101_),
    .IN1(_0730_),
    .IN2(_0732_),
    .IN3(_1097_));
 ADNR00 _4252_ (.OUT1(_1102_),
    .IN1(_0613_),
    .IN2(_0088_),
    .IN3(_1097_));
 ORND00 _4253_ (.OUT1(_1103_),
    .IN1(hfn_buf_87_L0_net_0),
    .IN2(_1101_),
    .IN3(_0730_));
 NOR200 _4254_ (.OUT1(_0044_),
    .IN1(_1102_),
    .IN2(_1103_));
 OR2100 _4255_ (.OUT1(_1104_),
    .IN1(hfn_buf_68_L0_net_0),
    .IN2(hfn_buf_66_L0_net_0));
 OR3100 _4256_ (.OUT1(_1105_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(hfn_buf_68_L0_net_0),
    .IN3(hfn_buf_66_L0_net_0));
 OR4100 _4257_ (.OUT1(_1106_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(hfn_buf_68_L0_net_0),
    .IN3(hfn_buf_66_L0_net_0),
    .IN4(\u_core.buf_rd_data[3] ));
 NOR200 _4258_ (.OUT1(_1107_),
    .IN1(\u_core.buf_rd_data[4] ),
    .IN2(_1106_));
 NOR600 _4259_ (.OUT1(_1108_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(hfn_buf_68_L0_net_0),
    .IN3(hfn_buf_66_L0_net_0),
    .IN4(\u_core.buf_rd_data[3] ),
    .IN5(\u_core.buf_rd_data[4] ),
    .IN6(\u_core.buf_rd_data[5] ));
 NND200 _4260_ (.OUT1(_1109_),
    .IN1(_0659_),
    .IN2(_1108_));
 NND300 _4261_ (.OUT1(_1110_),
    .IN1(_0659_),
    .IN2(_0661_),
    .IN3(_1108_));
 NND500 _4262_ (.OUT1(_1111_),
    .IN1(_0659_),
    .IN2(_0661_),
    .IN3(_0664_),
    .IN4(_0666_),
    .IN5(_1108_));
 NOR200 _4263_ (.OUT1(_1112_),
    .IN1(\u_core.buf_rd_data[10] ),
    .IN2(_1111_));
 NOR200 _4264_ (.OUT1(_1113_),
    .IN1(\u_core.buf_rd_data[10] ),
    .IN2(\u_core.buf_rd_data[11] ));
 NND600 _4265_ (.OUT1(_1114_),
    .IN1(_0659_),
    .IN2(_0661_),
    .IN3(_0664_),
    .IN4(_0666_),
    .IN5(_1108_),
    .IN6(_1113_));
 NOR200 _4266_ (.OUT1(_1115_),
    .IN1(\u_core.buf_rd_data[12] ),
    .IN2(_1114_));
 OR3100 _4267_ (.OUT1(_1116_),
    .IN1(\u_core.buf_rd_data[12] ),
    .IN2(\u_core.buf_rd_data[13] ),
    .IN3(_1114_));
 NOR200 _4268_ (.OUT1(_1117_),
    .IN1(\u_core.buf_rd_data[14] ),
    .IN2(_1116_));
 NND200 _4269_ (.OUT1(_1118_),
    .IN1(_0676_),
    .IN2(hfn_buf_67_L0_net_0));
 NOR200 _4270_ (.OUT1(_1119_),
    .IN1(_1117_),
    .IN2(hfn_buf_21_L0_net_0));
 NOR200 _4271_ (.OUT1(_1120_),
    .IN1(hfn_buf_67_L0_net_4),
    .IN2(_0086_));
 AND300 _4272_ (.OUT1(_1121_),
    .IN1(\u_core.buf_rd_data[15] ),
    .IN2(hfn_buf_67_L0_net_1),
    .IN3(_1117_));
 OR3100 _4273_ (.OUT1(_1122_),
    .IN1(_1119_),
    .IN2(_1121_),
    .IN3(hfn_buf_22_L0_net_0));
 NOR300 _4274_ (.OUT1(_1123_),
    .IN1(_0712_),
    .IN2(_0713_),
    .IN3(_0129_));
 NND200 _4275_ (.OUT1(_1124_),
    .IN1(_0011_),
    .IN2(_1123_));
 INVR00 _4276_ (.OUT1(_1125_),
    .IN1(_1124_));
 ORND00 _4277_ (.OUT1(_1126_),
    .IN1(\u_core.buf_rd_data[8] ),
    .IN2(_1110_),
    .IN3(\u_core.buf_rd_data[9] ));
 NOR200 _4278_ (.OUT1(_1127_),
    .IN1(_0080_),
    .IN2(hfn_buf_67_L0_net_3));
 AND200 _4279_ (.OUT1(_1128_),
    .IN1(hfn_buf_67_L0_net_2),
    .IN2(_1111_));
 ADNR00 _4280_ (.OUT1(_1129_),
    .IN1(_1126_),
    .IN2(_1128_),
    .IN3(_1127_));
 INVR00 _4281_ (.OUT1(_1130_),
    .IN1(_1129_));
 NND200 _4282_ (.OUT1(_1131_),
    .IN1(_1124_),
    .IN2(_1130_));
 INVR00 _4283_ (.OUT1(_1132_),
    .IN1(_1131_));
 NND200 _4284_ (.OUT1(_1133_),
    .IN1(_1125_),
    .IN2(_1129_));
 NND200 _4285_ (.OUT1(_1134_),
    .IN1(_1131_),
    .IN2(_1133_));
 NND400 _4286_ (.OUT1(_1135_),
    .IN1(_0730_),
    .IN2(_0732_),
    .IN3(_1097_),
    .IN4(_1123_));
 NOR200 _4287_ (.OUT1(_1136_),
    .IN1(_0712_),
    .IN2(\u_core.thr_sel_lat[0] ));
 XNR200 _4288_ (.OUT1(_1137_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(\u_core.thr_sel_lat[0] ));
 NOR200 _4289_ (.OUT1(_1138_),
    .IN1(_0129_),
    .IN2(_1137_));
 ORND00 _4290_ (.OUT1(_1139_),
    .IN1(_0729_),
    .IN2(_0731_),
    .IN3(_1138_));
 NND300 _4291_ (.OUT1(_1140_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(\u_core.thr_sel_lat[2] ),
    .IN3(_1098_));
 NND300 _4292_ (.OUT1(_1141_),
    .IN1(_1135_),
    .IN2(_1139_),
    .IN3(_1140_));
 XNR200 _4293_ (.OUT1(_1142_),
    .IN1(_0664_),
    .IN2(_1110_));
 MX2100 _4294_ (.S(hfn_buf_1_L0_net_0),
    .D0(_1142_),
    .OUT1(_1143_),
    .D1(_0665_));
 INVR00 _4295_ (.OUT1(_1144_),
    .IN1(_1143_));
 NND200 _4296_ (.OUT1(_1145_),
    .IN1(_1141_),
    .IN2(_1143_));
 AND200 _4297_ (.OUT1(_1146_),
    .IN1(\u_core.thr_sel_lat[0] ),
    .IN2(\u_core.thr_sel_lat[2] ));
 ADNR00 _4298_ (.OUT1(_1147_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(\u_core.thr_sel_lat[0] ),
    .IN3(\u_core.thr_sel_lat[2] ));
 NOR200 _4299_ (.OUT1(_1148_),
    .IN1(_1146_),
    .IN2(_1147_));
 NOR300 _4300_ (.OUT1(_1149_),
    .IN1(_1101_),
    .IN2(_1146_),
    .IN3(_1147_));
 ORND00 _4301_ (.OUT1(_1150_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(\u_core.thr_sel_lat[0] ),
    .IN3(\u_core.thr_sel_lat[2] ));
 ORND00 _4302_ (.OUT1(_1151_),
    .IN1(_0712_),
    .IN2(\u_core.thr_sel_lat[0] ),
    .IN3(_0714_));
 NND200 _4303_ (.OUT1(_1152_),
    .IN1(_1150_),
    .IN2(_1151_));
 ORND00 _4304_ (.OUT1(_1153_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(_0713_),
    .IN3(\u_core.thr_sel_lat[2] ));
 NND200 _4305_ (.OUT1(_1154_),
    .IN1(_1098_),
    .IN2(_1153_));
 OAI400 _4306_ (.OUT1(_1155_),
    .IN1(_0733_),
    .IN2(_1152_),
    .IN3(_1154_),
    .IN4(_1147_));
 NOR200 _4307_ (.OUT1(_1156_),
    .IN1(_1149_),
    .IN2(_1155_));
 XNR200 _4308_ (.OUT1(_1157_),
    .IN1(_0659_),
    .IN2(_1108_));
 NND200 _4309_ (.OUT1(_1158_),
    .IN1(hfn_buf_67_L0_net_0),
    .IN2(_1157_));
 ORND00 _4310_ (.OUT1(_1159_),
    .IN1(_0660_),
    .IN2(hfn_buf_67_L0_net_1),
    .IN3(_1158_));
 MX2100 _4311_ (.S(hfn_buf_1_L0_net_0),
    .D0(_1157_),
    .OUT1(_1160_),
    .D1(_0077_));
 NOR300 _4312_ (.OUT1(_1161_),
    .IN1(_1149_),
    .IN2(_1155_),
    .IN3(_1159_));
 NND200 _4313_ (.OUT1(_1162_),
    .IN1(_1156_),
    .IN2(_1160_));
 NOR200 _4314_ (.OUT1(_1163_),
    .IN1(_1156_),
    .IN2(_1160_));
 OR2100 _4315_ (.OUT1(_1164_),
    .IN1(_1156_),
    .IN2(_1160_));
 NND500 _4316_ (.OUT1(_1165_),
    .IN1(_0730_),
    .IN2(_0732_),
    .IN3(_1097_),
    .IN4(_1150_),
    .IN5(_1151_));
 NOR300 _4317_ (.OUT1(_1166_),
    .IN1(\u_core.thr_sel_lat[1] ),
    .IN2(_0713_),
    .IN3(\u_core.thr_sel_lat[2] ));
 ORND00 _4318_ (.OUT1(_1167_),
    .IN1(_0729_),
    .IN2(_0731_),
    .IN3(_1166_));
 NND200 _4319_ (.OUT1(_1168_),
    .IN1(_0714_),
    .IN2(_0130_));
 ORND00 _4320_ (.OUT1(_1169_),
    .IN1(_0712_),
    .IN2(\u_core.thr_sel_lat[0] ),
    .IN3(\u_core.thr_sel_lat[2] ));
 NND300 _4321_ (.OUT1(_1170_),
    .IN1(_1098_),
    .IN2(_1168_),
    .IN3(_1169_));
 NND300 _4322_ (.OUT1(_1171_),
    .IN1(_1165_),
    .IN2(_1167_),
    .IN3(_1170_));
 NOR200 _4323_ (.OUT1(_1172_),
    .IN1(_0076_),
    .IN2(hfn_buf_67_L0_net_3));
 NOR200 _4324_ (.OUT1(_1173_),
    .IN1(_0656_),
    .IN2(_1107_));
 OR2100 _4325_ (.OUT1(_1174_),
    .IN1(_0656_),
    .IN2(_1107_));
 NOR200 _4326_ (.OUT1(_1175_),
    .IN1(hfn_buf_1_L0_net_1),
    .IN2(_1108_));
 OR2100 _4327_ (.OUT1(_1176_),
    .IN1(hfn_buf_1_L0_net_1),
    .IN2(_1108_));
 ADNR00 _4328_ (.OUT1(_1177_),
    .IN1(_1174_),
    .IN2(_1175_),
    .IN3(_1172_));
 OAI400 _4329_ (.OUT1(_1178_),
    .IN1(_0076_),
    .IN2(hfn_buf_67_L0_net_2),
    .IN3(_1173_),
    .IN4(_1176_));
 NOR200 _4330_ (.OUT1(_1179_),
    .IN1(_1171_),
    .IN2(_1177_));
 OR2100 _4331_ (.OUT1(_1180_),
    .IN1(_1171_),
    .IN2(_1177_));
 AND400 _4332_ (.OUT1(_1181_),
    .IN1(_0730_),
    .IN2(_0732_),
    .IN3(_1097_),
    .IN4(_1166_));
 NND200 _4333_ (.OUT1(_1182_),
    .IN1(_0714_),
    .IN2(_1137_));
 AND300 _4334_ (.OUT1(_1183_),
    .IN1(_1098_),
    .IN2(_1150_),
    .IN3(_1182_));
 NOR200 _4335_ (.OUT1(_1184_),
    .IN1(_1181_),
    .IN2(_1183_));
 OR2100 _4336_ (.OUT1(_1185_),
    .IN1(_1181_),
    .IN2(_1183_));
 NND200 _4337_ (.OUT1(_1186_),
    .IN1(_1098_),
    .IN2(_1166_));
 XNR200 _4338_ (.OUT1(_1187_),
    .IN1(\u_core.buf_rd_data[3] ),
    .IN2(_1105_));
 NND200 _4339_ (.OUT1(_1188_),
    .IN1(hfn_buf_67_L0_net_3),
    .IN2(_1187_));
 ORND00 _4340_ (.OUT1(_1189_),
    .IN1(_0654_),
    .IN2(hfn_buf_67_L0_net_2),
    .IN3(_1188_));
 MX2100 _4341_ (.S(hfn_buf_1_L0_net_1),
    .D0(_1187_),
    .OUT1(_1190_),
    .D1(_0074_));
 NOR200 _4342_ (.OUT1(_1191_),
    .IN1(_1186_),
    .IN2(_1190_));
 OR2100 _4343_ (.OUT1(_1192_),
    .IN1(_1186_),
    .IN2(_1190_));
 XNR200 _4344_ (.OUT1(_1193_),
    .IN1(\u_core.buf_rd_data[4] ),
    .IN2(_1106_));
 NND200 _4345_ (.OUT1(_1194_),
    .IN1(hfn_buf_67_L0_net_1),
    .IN2(_1193_));
 ORND00 _4346_ (.OUT1(_1195_),
    .IN1(_0655_),
    .IN2(hfn_buf_67_L0_net_1),
    .IN3(_1194_));
 MX2100 _4347_ (.S(hfn_buf_1_L0_net_0),
    .D0(_1193_),
    .OUT1(_1196_),
    .D1(_0075_));
 XNR200 _4348_ (.OUT1(_1197_),
    .IN1(_1184_),
    .IN2(_1195_));
 ADNR00 _4349_ (.OUT1(_1198_),
    .IN1(_1192_),
    .IN2(_1196_),
    .IN3(_1184_));
 ORND00 _4350_ (.OUT1(_1199_),
    .IN1(_1191_),
    .IN2(_1195_),
    .IN3(_1185_));
 AND200 _4351_ (.OUT1(_1200_),
    .IN1(_1171_),
    .IN2(_1177_));
 NND200 _4352_ (.OUT1(_1201_),
    .IN1(_1171_),
    .IN2(_1177_));
 NOR300 _4353_ (.OUT1(_1202_),
    .IN1(_1179_),
    .IN2(_1198_),
    .IN3(_1200_));
 ADNR00 _4354_ (.OUT1(_1203_),
    .IN1(_1199_),
    .IN2(_1201_),
    .IN3(_1179_));
 ORND00 _4355_ (.OUT1(_1204_),
    .IN1(_1198_),
    .IN2(_1200_),
    .IN3(_1180_));
 ADNR00 _4356_ (.OUT1(_1205_),
    .IN1(_1164_),
    .IN2(_1204_),
    .IN3(_1161_));
 ORND00 _4357_ (.OUT1(_1206_),
    .IN1(_1163_),
    .IN2(_1203_),
    .IN3(_1162_));
 NND400 _4358_ (.OUT1(_1207_),
    .IN1(_0730_),
    .IN2(_0732_),
    .IN3(_1097_),
    .IN4(_1138_));
 ORND00 _4359_ (.OUT1(_1208_),
    .IN1(_0729_),
    .IN2(_0731_),
    .IN3(_1148_));
 OR3100 _4360_ (.OUT1(_1209_),
    .IN1(_0129_),
    .IN2(_1099_),
    .IN3(_1136_));
 NND300 _4361_ (.OUT1(_1210_),
    .IN1(_1207_),
    .IN2(_1208_),
    .IN3(_1209_));
 NOR200 _4362_ (.OUT1(_1211_),
    .IN1(_0078_),
    .IN2(hfn_buf_67_L0_net_2));
 NND200 _4363_ (.OUT1(_1212_),
    .IN1(\u_core.buf_rd_data[7] ),
    .IN2(_1109_));
 AND200 _4364_ (.OUT1(_1213_),
    .IN1(hfn_buf_67_L0_net_2),
    .IN2(_1110_));
 NND200 _4365_ (.OUT1(_1214_),
    .IN1(_1212_),
    .IN2(_1213_));
 ADNR00 _4366_ (.OUT1(_1215_),
    .IN1(_1212_),
    .IN2(_1213_),
    .IN3(_1211_));
 ORND00 _4367_ (.OUT1(_1216_),
    .IN1(_0078_),
    .IN2(hfn_buf_67_L0_net_2),
    .IN3(_1214_));
 NOR200 _4368_ (.OUT1(_1217_),
    .IN1(_1210_),
    .IN2(_1215_));
 INVR00 _4369_ (.OUT1(_1218_),
    .IN1(_1217_));
 XNR200 _4370_ (.OUT1(_1219_),
    .IN1(_1210_),
    .IN2(_1215_));
 NOR200 _4371_ (.OUT1(_1220_),
    .IN1(_1141_),
    .IN2(_1143_));
 OR2100 _4372_ (.OUT1(_1221_),
    .IN1(_1141_),
    .IN2(_1143_));
 NND200 _4373_ (.OUT1(_1222_),
    .IN1(_1145_),
    .IN2(_1221_));
 NOR200 _4374_ (.OUT1(_1223_),
    .IN1(_1219_),
    .IN2(_1222_));
 ADNR00 _4375_ (.OUT1(_1224_),
    .IN1(_1145_),
    .IN2(_1217_),
    .IN3(_1220_));
 INVR00 _4376_ (.OUT1(_1225_),
    .IN1(_1224_));
 ADNR00 _4377_ (.OUT1(_1226_),
    .IN1(_1206_),
    .IN2(_1223_),
    .IN3(_1225_));
 NOR200 _4378_ (.OUT1(_1227_),
    .IN1(_1134_),
    .IN2(_1226_));
 AND200 _4379_ (.OUT1(_1228_),
    .IN1(\u_core.buf_rd_data[10] ),
    .IN2(_1111_));
 ORND00 _4380_ (.OUT1(_1229_),
    .IN1(_1112_),
    .IN2(_1228_),
    .IN3(hfn_buf_67_L0_net_1));
 NND200 _4381_ (.OUT1(_1230_),
    .IN1(_0081_),
    .IN2(hfn_buf_1_L0_net_0));
 NND200 _4382_ (.OUT1(_1231_),
    .IN1(_1229_),
    .IN2(_1230_));
 AND200 _4383_ (.OUT1(_1232_),
    .IN1(_1229_),
    .IN2(_1230_));
 AND200 _4384_ (.OUT1(_1233_),
    .IN1(_1131_),
    .IN2(_1231_));
 ORND00 _4385_ (.OUT1(_1234_),
    .IN1(_1134_),
    .IN2(_1226_),
    .IN3(_1233_));
 XNR200 _4386_ (.OUT1(_1235_),
    .IN1(\u_core.buf_rd_data[11] ),
    .IN2(_1112_));
 NOR200 _4387_ (.OUT1(_1236_),
    .IN1(hfn_buf_1_L0_net_1),
    .IN2(_1235_));
 NND200 _4388_ (.OUT1(_1237_),
    .IN1(_0082_),
    .IN2(hfn_buf_1_L0_net_0));
 ADNR00 _4389_ (.OUT1(_1238_),
    .IN1(_0082_),
    .IN2(hfn_buf_1_L0_net_1),
    .IN3(_1236_));
 ORND00 _4390_ (.OUT1(_1239_),
    .IN1(hfn_buf_1_L0_net_0),
    .IN2(_1235_),
    .IN3(_1237_));
 NOR200 _4391_ (.OUT1(_1240_),
    .IN1(_1234_),
    .IN2(_1238_));
 AND200 _4392_ (.OUT1(_1241_),
    .IN1(\u_core.buf_rd_data[14] ),
    .IN2(_1116_));
 OR2100 _4393_ (.OUT1(_1242_),
    .IN1(hfn_buf_1_L0_net_0),
    .IN2(_1117_));
 OAI400 _4394_ (.OUT1(_1243_),
    .IN1(_0085_),
    .IN2(hfn_buf_67_L0_net_0),
    .IN3(_1241_),
    .IN4(_1242_));
 NOR200 _4395_ (.OUT1(_1244_),
    .IN1(_0673_),
    .IN2(_1115_));
 NND200 _4396_ (.OUT1(_1245_),
    .IN1(hfn_buf_67_L0_net_0),
    .IN2(_1116_));
 OAI400 _4397_ (.OUT1(_1246_),
    .IN1(_0084_),
    .IN2(hfn_buf_67_L0_net_0),
    .IN3(_1244_),
    .IN4(_1245_));
 NOR200 _4398_ (.OUT1(_1247_),
    .IN1(_0083_),
    .IN2(hfn_buf_67_L0_net_0));
 AND200 _4399_ (.OUT1(_1248_),
    .IN1(\u_core.buf_rd_data[12] ),
    .IN2(_1114_));
 NOR200 _4400_ (.OUT1(_1249_),
    .IN1(_1115_),
    .IN2(_1248_));
 NOR300 _4401_ (.OUT1(_1250_),
    .IN1(hfn_buf_1_L0_net_0),
    .IN2(_1115_),
    .IN3(_1248_));
 NOR200 _4402_ (.OUT1(_1251_),
    .IN1(_1247_),
    .IN2(_1250_));
 OR2100 _4403_ (.OUT1(_1252_),
    .IN1(_1247_),
    .IN2(_1250_));
 NOR200 _4404_ (.OUT1(_1253_),
    .IN1(_1246_),
    .IN2(_1252_));
 NND200 _4405_ (.OUT1(_1254_),
    .IN1(_1240_),
    .IN2(_1251_));
 NND200 _4406_ (.OUT1(_1255_),
    .IN1(_1240_),
    .IN2(_1253_));
 OR2100 _4407_ (.OUT1(_1256_),
    .IN1(_1243_),
    .IN2(_1255_));
 NOR300 _4408_ (.OUT1(_1257_),
    .IN1(\u_core.buf_rd_data[14] ),
    .IN2(_1116_),
    .IN3(hfn_buf_21_L0_net_0));
 NND300 _4409_ (.OUT1(_1258_),
    .IN1(_0676_),
    .IN2(hfn_buf_67_L0_net_0),
    .IN3(_1117_));
 NOR200 _4410_ (.OUT1(_1259_),
    .IN1(_1238_),
    .IN2(_1257_));
 NOR200 _4411_ (.OUT1(_1260_),
    .IN1(_1243_),
    .IN2(_1122_));
 NND300 _4412_ (.OUT1(_1261_),
    .IN1(_1253_),
    .IN2(_1259_),
    .IN3(_1260_));
 NOR200 _4413_ (.OUT1(_1262_),
    .IN1(_1159_),
    .IN2(_1171_));
 AOI400 _4414_ (.OUT1(_1263_),
    .IN1(_1159_),
    .IN2(_1171_),
    .IN3(_1177_),
    .IN4(_1185_));
 ORND00 _4415_ (.OUT1(_1264_),
    .IN1(_1186_),
    .IN2(_1196_),
    .IN3(_1263_));
 ADNR00 _4416_ (.OUT1(_1265_),
    .IN1(_1156_),
    .IN2(_1216_),
    .IN3(_1262_));
 NND200 _4417_ (.OUT1(_1266_),
    .IN1(_1143_),
    .IN2(_1210_));
 ORND00 _4418_ (.OUT1(_1267_),
    .IN1(_1156_),
    .IN2(_1216_),
    .IN3(_1266_));
 ADNR00 _4419_ (.OUT1(_1268_),
    .IN1(_1264_),
    .IN2(_1265_),
    .IN3(_1267_));
 OAI400 _4420_ (.OUT1(_1269_),
    .IN1(_1129_),
    .IN2(_1141_),
    .IN3(_1143_),
    .IN4(_1210_));
 AOI400 _4421_ (.OUT1(_1270_),
    .IN1(_1129_),
    .IN2(_1141_),
    .IN3(_1231_),
    .IN4(_1125_));
 ORND00 _4422_ (.OUT1(_1271_),
    .IN1(_1268_),
    .IN2(_1269_),
    .IN3(_1270_));
 NND200 _4423_ (.OUT1(_1272_),
    .IN1(_1124_),
    .IN2(_1232_));
 AND400 _4424_ (.OUT1(_1273_),
    .IN1(_1253_),
    .IN2(_1259_),
    .IN3(_1272_),
    .IN4(_1260_));
 NOR300 _4425_ (.OUT1(_1274_),
    .IN1(\u_core.buf_rd_data[15] ),
    .IN2(hfn_buf_67_L0_net_0),
    .IN3(_0087_));
 AOI400 _4426_ (.OUT1(_1275_),
    .IN1(_1273_),
    .IN2(_1271_),
    .IN3(_1274_),
    .IN4(_1117_));
 INVR00 _4427_ (.OUT1(_1276_),
    .IN1(hfn_buf_23_L0_net_0));
 ADNR00 _4428_ (.OUT1(_1277_),
    .IN1(_1122_),
    .IN2(_1256_),
    .IN3(hfn_buf_23_L0_net_1));
 ORND00 _4429_ (.OUT1(_1278_),
    .IN1(_1122_),
    .IN2(_1256_),
    .IN3(_1277_));
 ORND00 _4430_ (.OUT1(_1279_),
    .IN1(_1234_),
    .IN2(_1261_),
    .IN3(\u_core.soft_hard_lat ));
 INVR00 _4431_ (.OUT1(_1280_),
    .IN1(hfn_buf_24_L0_net_0));
 NOR200 _4432_ (.OUT1(_1281_),
    .IN1(hfn_buf_23_L0_net_0),
    .IN2(hfn_buf_24_L0_net_0));
 NND200 _4433_ (.OUT1(_1282_),
    .IN1(_1276_),
    .IN2(_1280_));
 ORND00 _4434_ (.OUT1(_1283_),
    .IN1(_0715_),
    .IN2(_1258_),
    .IN3(_1282_));
 ORND00 _4435_ (.OUT1(_1284_),
    .IN1(_1234_),
    .IN2(_1261_),
    .IN3(_0715_));
 AOI400 _4436_ (.OUT1(_1285_),
    .IN1(_0715_),
    .IN2(_1257_),
    .IN3(_1278_),
    .IN4(_1283_));
 NND200 _4437_ (.OUT1(_1286_),
    .IN1(hfn_buf_66_L0_net_0),
    .IN2(hfn_buf_23_L0_net_1));
 OAI400 _4438_ (.OUT1(_1287_),
    .IN1(_0073_),
    .IN2(_1284_),
    .IN3(_1286_),
    .IN4(hfn_buf_24_L0_net_1));
 INVR00 _4439_ (.OUT1(_1288_),
    .IN1(_1287_));
 ORND00 _4440_ (.OUT1(_1289_),
    .IN1(_1132_),
    .IN2(_1227_),
    .IN3(_1232_));
 NND300 _4441_ (.OUT1(_1290_),
    .IN1(_1234_),
    .IN2(_1276_),
    .IN3(_1289_));
 ADNR00 _4442_ (.OUT1(_1291_),
    .IN1(_1239_),
    .IN2(hfn_buf_23_L0_net_0),
    .IN3(hfn_buf_24_L0_net_0));
 AOI400 _4443_ (.OUT1(_1292_),
    .IN1(_0715_),
    .IN2(_1238_),
    .IN3(_1290_),
    .IN4(_1291_));
 NOR200 _4444_ (.OUT1(_1293_),
    .IN1(_1243_),
    .IN2(_1292_));
 OR2100 _4445_ (.OUT1(_1294_),
    .IN1(_1243_),
    .IN2(_1292_));
 AND200 _4446_ (.OUT1(_1295_),
    .IN1(_1134_),
    .IN2(_1226_));
 OR2100 _4447_ (.OUT1(_1296_),
    .IN1(hfn_buf_23_L0_net_0),
    .IN2(_1227_));
 OAI400 _4448_ (.OUT1(_1297_),
    .IN1(_1231_),
    .IN2(_1276_),
    .IN3(_1295_),
    .IN4(_1296_));
 AOI400 _4449_ (.OUT1(_1298_),
    .IN1(_0715_),
    .IN2(_1232_),
    .IN3(_1297_),
    .IN4(_1280_));
 NND200 _4450_ (.OUT1(_1299_),
    .IN1(_1246_),
    .IN2(_1298_));
 XOR200 _4451_ (.OUT1(_1300_),
    .IN1(_1298_),
    .IN2(_1246_));
 NND200 _4452_ (.OUT1(_1301_),
    .IN1(_1243_),
    .IN2(_1292_));
 AND300 _4453_ (.OUT1(_1302_),
    .IN1(_1294_),
    .IN2(_1300_),
    .IN3(_1301_));
 NND200 _4454_ (.OUT1(_1303_),
    .IN1(_1276_),
    .IN2(_1284_));
 XNR200 _4455_ (.OUT1(_1304_),
    .IN1(_1234_),
    .IN2(_1238_));
 AOI400 _4456_ (.OUT1(_1305_),
    .IN1(_1252_),
    .IN2(_1303_),
    .IN3(_1304_),
    .IN4(_1281_));
 NND200 _4457_ (.OUT1(_1306_),
    .IN1(_1122_),
    .IN2(_1305_));
 NND200 _4458_ (.OUT1(_1307_),
    .IN1(_1258_),
    .IN2(_1306_));
 OR2100 _4459_ (.OUT1(_1308_),
    .IN1(_1240_),
    .IN2(_1251_));
 NND200 _4460_ (.OUT1(_1309_),
    .IN1(_1254_),
    .IN2(_1308_));
 AOI400 _4461_ (.OUT1(_1310_),
    .IN1(_1246_),
    .IN2(_1303_),
    .IN3(_1309_),
    .IN4(_1281_));
 OR2100 _4462_ (.OUT1(_1311_),
    .IN1(_1122_),
    .IN2(_1305_));
 AND400 _4463_ (.OUT1(_1312_),
    .IN1(_1258_),
    .IN2(_1306_),
    .IN3(_1310_),
    .IN4(_1311_));
 INVR00 _4464_ (.OUT1(_1313_),
    .IN1(_1312_));
 ORND00 _4465_ (.OUT1(_1314_),
    .IN1(_1205_),
    .IN2(_1219_),
    .IN3(_1218_));
 XNR200 _4466_ (.OUT1(_1315_),
    .IN1(_1222_),
    .IN2(_1314_));
 MX2100 _4467_ (.S(hfn_buf_23_L0_net_0),
    .D0(_1315_),
    .OUT1(_1316_),
    .D1(_1130_));
 OAI400 _4468_ (.OUT1(_1317_),
    .IN1(_1129_),
    .IN2(_1284_),
    .IN3(_1316_),
    .IN4(hfn_buf_24_L0_net_0));
 XNR200 _4469_ (.OUT1(_1318_),
    .IN1(_1206_),
    .IN2(_1219_));
 MX2100 _4470_ (.S(hfn_buf_23_L0_net_0),
    .D0(_1318_),
    .OUT1(_1319_),
    .D1(_1144_));
 OAI400 _4471_ (.OUT1(_1320_),
    .IN1(_1143_),
    .IN2(_1284_),
    .IN3(_1319_),
    .IN4(hfn_buf_24_L0_net_0));
 OAI400 _4472_ (.OUT1(_1321_),
    .IN1(_1251_),
    .IN2(_1317_),
    .IN3(_1320_),
    .IN4(_1239_));
 INVR00 _4473_ (.OUT1(_1322_),
    .IN1(_1321_));
 AND200 _4474_ (.OUT1(_1323_),
    .IN1(_1251_),
    .IN2(_1317_));
 ADNR00 _4475_ (.OUT1(_1324_),
    .IN1(_1239_),
    .IN2(_1320_),
    .IN3(_1323_));
 AND500 _4476_ (.OUT1(_1325_),
    .IN1(_1294_),
    .IN2(_1324_),
    .IN3(_1301_),
    .IN4(_1322_),
    .IN5(_1300_));
 NND200 _4477_ (.OUT1(_1326_),
    .IN1(_1325_),
    .IN2(_1312_));
 NND200 _4478_ (.OUT1(_1327_),
    .IN1(_1162_),
    .IN2(_1164_));
 XNR200 _4479_ (.OUT1(_1328_),
    .IN1(_1204_),
    .IN2(_1327_));
 MX2100 _4480_ (.S(hfn_buf_23_L0_net_0),
    .D0(_1328_),
    .OUT1(_1329_),
    .D1(_1216_));
 OAI400 _4481_ (.OUT1(_1330_),
    .IN1(_1215_),
    .IN2(_1284_),
    .IN3(_1329_),
    .IN4(hfn_buf_24_L0_net_0));
 INVR00 _4482_ (.OUT1(_1331_),
    .IN1(_1330_));
 NOR200 _4483_ (.OUT1(_1332_),
    .IN1(_1231_),
    .IN2(_1330_));
 AND200 _4484_ (.OUT1(_1333_),
    .IN1(_1231_),
    .IN2(_1330_));
 NOR200 _4485_ (.OUT1(_1334_),
    .IN1(_1332_),
    .IN2(_1333_));
 ADNR00 _4486_ (.OUT1(_1335_),
    .IN1(_1180_),
    .IN2(_1201_),
    .IN3(_1199_));
 NOR200 _4487_ (.OUT1(_1336_),
    .IN1(_1202_),
    .IN2(_1335_));
 MX2100 _4488_ (.S(hfn_buf_23_L0_net_0),
    .D0(_1336_),
    .OUT1(_1337_),
    .D1(_1160_));
 OAI400 _4489_ (.OUT1(_1338_),
    .IN1(_1159_),
    .IN2(_1284_),
    .IN3(_1337_),
    .IN4(hfn_buf_24_L0_net_0));
 OR2100 _4490_ (.OUT1(_1339_),
    .IN1(_1129_),
    .IN2(_1338_));
 XNR200 _4491_ (.OUT1(_1340_),
    .IN1(_1191_),
    .IN2(_1197_));
 MX2100 _4492_ (.S(hfn_buf_23_L0_net_1),
    .D0(_1340_),
    .OUT1(_1341_),
    .D1(_1178_));
 OAI400 _4493_ (.OUT1(_1342_),
    .IN1(_1177_),
    .IN2(_1284_),
    .IN3(_1341_),
    .IN4(hfn_buf_24_L0_net_0));
 AOI400 _4494_ (.OUT1(_1343_),
    .IN1(_1129_),
    .IN2(_1338_),
    .IN3(_1342_),
    .IN4(_1143_));
 NND200 _4495_ (.OUT1(_1344_),
    .IN1(_1186_),
    .IN2(_1190_));
 NND200 _4496_ (.OUT1(_1345_),
    .IN1(_1192_),
    .IN2(_1344_));
 MX2100 _4497_ (.S(hfn_buf_23_L0_net_1),
    .D0(_1345_),
    .OUT1(_1346_),
    .D1(_1196_));
 OAI400 _4498_ (.OUT1(_1347_),
    .IN1(_1195_),
    .IN2(_1284_),
    .IN3(_1346_),
    .IN4(hfn_buf_24_L0_net_1));
 OAI400 _4499_ (.OUT1(_1348_),
    .IN1(_1143_),
    .IN2(_1342_),
    .IN3(_1347_),
    .IN4(_1215_));
 ADNR00 _4500_ (.OUT1(_1349_),
    .IN1(_1215_),
    .IN2(_1347_),
    .IN3(_1348_));
 AND400 _4501_ (.OUT1(_1350_),
    .IN1(_1334_),
    .IN2(_1339_),
    .IN3(_1343_),
    .IN4(_1349_));
 NND200 _4502_ (.OUT1(_1351_),
    .IN1(hfn_buf_68_L0_net_0),
    .IN2(hfn_buf_66_L0_net_0));
 NND300 _4503_ (.OUT1(_1352_),
    .IN1(hfn_buf_67_L0_net_1),
    .IN2(_1104_),
    .IN3(_1351_));
 ORND00 _4504_ (.OUT1(_1353_),
    .IN1(_0072_),
    .IN2(hfn_buf_67_L0_net_1),
    .IN3(_1352_));
 INVR00 _4505_ (.OUT1(_1354_),
    .IN1(_1353_));
 NND200 _4506_ (.OUT1(_1355_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(_1104_));
 NND200 _4507_ (.OUT1(_1356_),
    .IN1(_1105_),
    .IN2(_1355_));
 MX2100 _4508_ (.S(hfn_buf_1_L0_net_1),
    .D0(_1356_),
    .OUT1(_1357_),
    .D1(_0069_));
 INVR00 _4509_ (.OUT1(_1358_),
    .IN1(_1357_));
 MX2100 _4510_ (.S(hfn_buf_23_L0_net_1),
    .D0(_1353_),
    .OUT1(_1359_),
    .D1(_1357_));
 OAI400 _4511_ (.OUT1(_1360_),
    .IN1(_1284_),
    .IN2(_1358_),
    .IN3(_1359_),
    .IN4(hfn_buf_24_L0_net_1));
 MX2100 _4512_ (.S(hfn_buf_23_L0_net_1),
    .D0(_1357_),
    .OUT1(_1361_),
    .D1(_1190_));
 OAI400 _4513_ (.OUT1(_1362_),
    .IN1(_1189_),
    .IN2(_1284_),
    .IN3(_1361_),
    .IN4(hfn_buf_24_L0_net_1));
 OAI400 _4514_ (.OUT1(_1363_),
    .IN1(_1177_),
    .IN2(_1360_),
    .IN3(_1362_),
    .IN4(_1159_));
 AND200 _4515_ (.OUT1(_1364_),
    .IN1(_1177_),
    .IN2(_1360_));
 AND200 _4516_ (.OUT1(_1365_),
    .IN1(_1159_),
    .IN2(_1362_));
 NND200 _4517_ (.OUT1(_1366_),
    .IN1(_1159_),
    .IN2(_1362_));
 OR3100 _4518_ (.OUT1(_1367_),
    .IN1(_1363_),
    .IN2(_1364_),
    .IN3(_1365_));
 MX2100 _4519_ (.S(hfn_buf_23_L0_net_1),
    .D0(_0653_),
    .OUT1(_1368_),
    .D1(_1353_));
 OAI400 _4520_ (.OUT1(_1369_),
    .IN1(_1284_),
    .IN2(_1354_),
    .IN3(_1368_),
    .IN4(hfn_buf_24_L0_net_1));
 AOI400 _4521_ (.OUT1(_1370_),
    .IN1(_1189_),
    .IN2(_1287_),
    .IN3(_1369_),
    .IN4(_1195_));
 INVR00 _4522_ (.OUT1(_1371_),
    .IN1(_1370_));
 NOR200 _4523_ (.OUT1(_1372_),
    .IN1(_1195_),
    .IN2(_1369_));
 NOR200 _4524_ (.OUT1(_1373_),
    .IN1(_1370_),
    .IN2(_1372_));
 NND200 _4525_ (.OUT1(_1374_),
    .IN1(_1363_),
    .IN2(_1366_));
 ORND00 _4526_ (.OUT1(_1375_),
    .IN1(_1367_),
    .IN2(_1373_),
    .IN3(_1374_));
 NND200 _4527_ (.OUT1(_1376_),
    .IN1(_1350_),
    .IN2(_1375_));
 AND400 _4528_ (.OUT1(_1377_),
    .IN1(_1334_),
    .IN2(_1339_),
    .IN3(_1343_),
    .IN4(_1348_));
 NOR200 _4529_ (.OUT1(_1378_),
    .IN1(_1333_),
    .IN2(_1339_));
 NOR300 _4530_ (.OUT1(_1379_),
    .IN1(_1332_),
    .IN2(_1377_),
    .IN3(_1378_));
 ADNR00 _4531_ (.OUT1(_1380_),
    .IN1(_1376_),
    .IN2(_1379_),
    .IN3(_1326_));
 NOR200 _4532_ (.OUT1(_1381_),
    .IN1(_1322_),
    .IN2(_1323_));
 ORND00 _4533_ (.OUT1(_1382_),
    .IN1(_1293_),
    .IN2(_1299_),
    .IN3(_1301_));
 ADNR00 _4534_ (.OUT1(_1383_),
    .IN1(_1302_),
    .IN2(_1381_),
    .IN3(_1382_));
 NND200 _4535_ (.OUT1(_1384_),
    .IN1(_1307_),
    .IN2(_1310_));
 ORND00 _4536_ (.OUT1(_1385_),
    .IN1(_1313_),
    .IN2(_1383_),
    .IN3(_1384_));
 NOR200 _4537_ (.OUT1(_1386_),
    .IN1(_1189_),
    .IN2(_1287_));
 NOR400 _4538_ (.OUT1(_1387_),
    .IN1(_1367_),
    .IN2(_1371_),
    .IN3(_1372_),
    .IN4(_1386_));
 NND400 _4539_ (.OUT1(_1388_),
    .IN1(_1312_),
    .IN2(_1325_),
    .IN3(_1350_),
    .IN4(_1387_));
 NND200 _4540_ (.OUT1(_1389_),
    .IN1(\u_core.soft_hard_lat ),
    .IN2(\u_core.comfort_floor_lat ));
 ADNR00 _4541_ (.OUT1(_1390_),
    .IN1(_1278_),
    .IN2(_1283_),
    .IN3(_1389_));
 NND200 _4542_ (.OUT1(_1391_),
    .IN1(_1243_),
    .IN2(_1303_));
 NND200 _4543_ (.OUT1(_1392_),
    .IN1(_1246_),
    .IN2(_1254_));
 AND200 _4544_ (.OUT1(_1393_),
    .IN1(_1255_),
    .IN2(_1392_));
 ORND00 _4545_ (.OUT1(_1394_),
    .IN1(_1282_),
    .IN2(_1393_),
    .IN3(_1391_));
 NND200 _4546_ (.OUT1(_1395_),
    .IN1(_1122_),
    .IN2(_1303_));
 NND200 _4547_ (.OUT1(_1396_),
    .IN1(_1243_),
    .IN2(_1255_));
 AND200 _4548_ (.OUT1(_1397_),
    .IN1(_1256_),
    .IN2(_1396_));
 ORND00 _4549_ (.OUT1(_1398_),
    .IN1(_1282_),
    .IN2(_1397_),
    .IN3(_1395_));
 NOR200 _4550_ (.OUT1(_1399_),
    .IN1(_1394_),
    .IN2(_1398_));
 AND300 _4551_ (.OUT1(_1400_),
    .IN1(_1388_),
    .IN2(_1390_),
    .IN3(_1399_));
 ORND00 _4552_ (.OUT1(_1401_),
    .IN1(_1385_),
    .IN2(_1380_),
    .IN3(_1400_));
 OR2100 _4553_ (.OUT1(_1402_),
    .IN1(_1189_),
    .IN2(_1401_));
 AND200 _4554_ (.OUT1(_1403_),
    .IN1(_1288_),
    .IN2(_1402_));
 MX2100 _4555_ (.S(_1401_),
    .D0(_1196_),
    .OUT1(_1404_),
    .D1(_1369_));
 NND200 _4556_ (.OUT1(_1405_),
    .IN1(_1403_),
    .IN2(_1404_));
 MX2100 _4557_ (.S(_1401_),
    .D0(_1178_),
    .OUT1(_1406_),
    .D1(_1360_));
 INVR00 _4558_ (.OUT1(_1407_),
    .IN1(_1406_));
 MX2100 _4559_ (.S(_1401_),
    .D0(_1160_),
    .OUT1(_1408_),
    .D1(_1362_));
 AND500 _4560_ (.OUT1(_1409_),
    .IN1(_1288_),
    .IN2(_1408_),
    .IN3(_1404_),
    .IN4(_1406_),
    .IN5(_1402_));
 MX2100 _4561_ (.S(_1401_),
    .D0(_1216_),
    .OUT1(_1410_),
    .D1(_1347_));
 NND200 _4562_ (.OUT1(_1411_),
    .IN1(_1409_),
    .IN2(_1410_));
 MX2100 _4563_ (.S(_1401_),
    .D0(_1144_),
    .OUT1(_1412_),
    .D1(_1342_));
 NND300 _4564_ (.OUT1(_1413_),
    .IN1(_1412_),
    .IN2(_1410_),
    .IN3(_1409_));
 NND200 _4565_ (.OUT1(_1414_),
    .IN1(_1338_),
    .IN2(_1401_));
 ORND00 _4566_ (.OUT1(_1415_),
    .IN1(_1129_),
    .IN2(_1401_),
    .IN3(_1414_));
 OR3100 _4567_ (.OUT1(_1416_),
    .IN1(_1330_),
    .IN2(_1415_),
    .IN3(_1413_));
 NOR200 _4568_ (.OUT1(_1417_),
    .IN1(_1317_),
    .IN2(_1320_));
 NND300 _4569_ (.OUT1(_1418_),
    .IN1(_1292_),
    .IN2(_1298_),
    .IN3(_1417_));
 OR2100 _4570_ (.OUT1(_1419_),
    .IN1(_1418_),
    .IN2(_1416_));
 NND200 _4571_ (.OUT1(_1420_),
    .IN1(_1305_),
    .IN2(_1310_));
 ORND00 _4572_ (.OUT1(_1421_),
    .IN1(_1419_),
    .IN2(_1420_),
    .IN3(hfn_buf_67_L0_net_1));
 OR3100 _4573_ (.OUT1(_1422_),
    .IN1(_1394_),
    .IN2(_1420_),
    .IN3(_1419_));
 NOR200 _4574_ (.OUT1(_1423_),
    .IN1(_1398_),
    .IN2(_1422_));
 NOR200 _4575_ (.OUT1(_1424_),
    .IN1(_1258_),
    .IN2(_1423_));
 OR2100 _4576_ (.OUT1(_1425_),
    .IN1(hfn_buf_67_L0_net_3),
    .IN2(_1285_));
 ORND00 _4577_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[0] ),
    .IN1(hfn_buf_25_L0_net_1),
    .IN2(_1403_),
    .IN3(hfn_buf_26_L0_net_1));
 NOR200 _4578_ (.OUT1(_1426_),
    .IN1(hfn_buf_1_L0_net_2),
    .IN2(_1403_));
 NND200 _4579_ (.OUT1(_1427_),
    .IN1(_1404_),
    .IN2(hfn_buf_26_L0_net_1));
 MX2100 _4580_ (.S(_1426_),
    .D0(_1427_),
    .OUT1(_1428_),
    .D1(_1404_));
 NOR200 _4581_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[1] ),
    .IN1(_1428_),
    .IN2(hfn_buf_25_L0_net_1));
 NND200 _4582_ (.OUT1(_1429_),
    .IN1(hfn_buf_67_L0_net_3),
    .IN2(_1405_));
 NND200 _4583_ (.OUT1(_1430_),
    .IN1(_1406_),
    .IN2(hfn_buf_26_L0_net_0));
 MX2100 _4584_ (.S(_1429_),
    .D0(_1406_),
    .OUT1(_1431_),
    .D1(_1430_));
 NOR200 _4585_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[2] ),
    .IN1(_1431_),
    .IN2(hfn_buf_25_L0_net_0));
 ORND00 _4586_ (.OUT1(_1432_),
    .IN1(_1405_),
    .IN2(_1407_),
    .IN3(hfn_buf_67_L0_net_4));
 NND200 _4587_ (.OUT1(_1433_),
    .IN1(_1408_),
    .IN2(hfn_buf_26_L0_net_0));
 MX2100 _4588_ (.S(_1432_),
    .D0(_1408_),
    .OUT1(_1434_),
    .D1(_1433_));
 NOR200 _4589_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[3] ),
    .IN1(_1434_),
    .IN2(hfn_buf_25_L0_net_1));
 NOR200 _4590_ (.OUT1(_1435_),
    .IN1(hfn_buf_1_L0_net_1),
    .IN2(_1409_));
 XOR200 _4591_ (.OUT1(_1436_),
    .IN1(_1410_),
    .IN2(_1435_));
 ADNR00 _4592_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[4] ),
    .IN1(hfn_buf_26_L0_net_1),
    .IN2(_1436_),
    .IN3(hfn_buf_25_L0_net_0));
 NND200 _4593_ (.OUT1(_1437_),
    .IN1(hfn_buf_67_L0_net_4),
    .IN2(_1411_));
 NND200 _4594_ (.OUT1(_1438_),
    .IN1(_1412_),
    .IN2(hfn_buf_26_L0_net_0));
 MX2100 _4595_ (.S(_1437_),
    .D0(_1412_),
    .OUT1(_1439_),
    .D1(_1438_));
 NOR200 _4596_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[5] ),
    .IN1(_1439_),
    .IN2(hfn_buf_25_L0_net_0));
 NND200 _4597_ (.OUT1(_1440_),
    .IN1(hfn_buf_67_L0_net_3),
    .IN2(_1413_));
 XOR200 _4598_ (.OUT1(_1441_),
    .IN1(_1415_),
    .IN2(_1440_));
 ADNR00 _4599_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[6] ),
    .IN1(hfn_buf_26_L0_net_0),
    .IN2(_1441_),
    .IN3(hfn_buf_25_L0_net_0));
 ORND00 _4600_ (.OUT1(_1442_),
    .IN1(_1413_),
    .IN2(_1415_),
    .IN3(hfn_buf_67_L0_net_3));
 NND200 _4601_ (.OUT1(_1443_),
    .IN1(_1331_),
    .IN2(hfn_buf_26_L0_net_0));
 MX2100 _4602_ (.S(_1442_),
    .D0(_1331_),
    .OUT1(_1444_),
    .D1(_1443_));
 NOR200 _4603_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[7] ),
    .IN1(_1444_),
    .IN2(hfn_buf_25_L0_net_0));
 NND200 _4604_ (.OUT1(_1445_),
    .IN1(hfn_buf_67_L0_net_4),
    .IN2(_1416_));
 XOR200 _4605_ (.OUT1(_1446_),
    .IN1(_1320_),
    .IN2(_1445_));
 ADNR00 _4606_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[8] ),
    .IN1(hfn_buf_26_L0_net_1),
    .IN2(_1446_),
    .IN3(hfn_buf_25_L0_net_1));
 ORND00 _4607_ (.OUT1(_1447_),
    .IN1(_1320_),
    .IN2(_1416_),
    .IN3(hfn_buf_67_L0_net_3));
 XOR200 _4608_ (.OUT1(_1448_),
    .IN1(_1317_),
    .IN2(_1447_));
 ADNR00 _4609_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[9] ),
    .IN1(hfn_buf_26_L0_net_0),
    .IN2(_1448_),
    .IN3(hfn_buf_25_L0_net_0));
 ORND00 _4610_ (.OUT1(_1449_),
    .IN1(hfn_buf_1_L0_net_2),
    .IN2(_1417_),
    .IN3(_1445_));
 NND200 _4611_ (.OUT1(_1450_),
    .IN1(_1298_),
    .IN2(hfn_buf_26_L0_net_1));
 MX2100 _4612_ (.S(_1449_),
    .D0(_1450_),
    .OUT1(_1451_),
    .D1(_1298_));
 NOR200 _4613_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[10] ),
    .IN1(_1451_),
    .IN2(hfn_buf_25_L0_net_1));
 NOR200 _4614_ (.OUT1(_1452_),
    .IN1(hfn_buf_1_L0_net_2),
    .IN2(_1298_));
 NOR200 _4615_ (.OUT1(_1453_),
    .IN1(_1449_),
    .IN2(_1452_));
 XNR200 _4616_ (.OUT1(_1454_),
    .IN1(_1292_),
    .IN2(_1453_));
 ORND00 _4617_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[11] ),
    .IN1(hfn_buf_25_L0_net_1),
    .IN2(_1454_),
    .IN3(hfn_buf_26_L0_net_1));
 NND200 _4618_ (.OUT1(_1455_),
    .IN1(hfn_buf_67_L0_net_4),
    .IN2(_1419_));
 XNR200 _4619_ (.OUT1(_1456_),
    .IN1(_1305_),
    .IN2(_1455_));
 ADNR00 _4620_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[12] ),
    .IN1(hfn_buf_26_L0_net_1),
    .IN2(_1456_),
    .IN3(hfn_buf_25_L0_net_1));
 ORND00 _4621_ (.OUT1(_1457_),
    .IN1(_1249_),
    .IN2(_1419_),
    .IN3(hfn_buf_67_L0_net_2));
 XNR200 _4622_ (.OUT1(_1458_),
    .IN1(_1310_),
    .IN2(_1457_));
 ADNR00 _4623_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[13] ),
    .IN1(hfn_buf_26_L0_net_0),
    .IN2(_1458_),
    .IN3(hfn_buf_25_L0_net_0));
 XOR200 _4624_ (.OUT1(_1459_),
    .IN1(_1394_),
    .IN2(_1421_));
 ADNR00 _4625_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[14] ),
    .IN1(hfn_buf_26_L0_net_0),
    .IN2(_1459_),
    .IN3(hfn_buf_25_L0_net_0));
 NND200 _4626_ (.OUT1(_1460_),
    .IN1(hfn_buf_67_L0_net_2),
    .IN2(_1422_));
 XOR200 _4627_ (.OUT1(_1461_),
    .IN1(_1398_),
    .IN2(_1460_));
 ORND00 _4628_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[15] ),
    .IN1(hfn_buf_25_L0_net_1),
    .IN2(_1461_),
    .IN3(hfn_buf_26_L0_net_1));
 ADNR00 _4629_ (.OUT1(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[16] ),
    .IN1(_1285_),
    .IN2(_1423_),
    .IN3(hfn_buf_1_L0_net_1));
 NND200 _4630_ (.OUT1(_1462_),
    .IN1(hfn_buf_86_L0_net_0),
    .IN2(\u_core.sample_idx[0] ));
 AND300 _4631_ (.OUT1(_1463_),
    .IN1(hfn_buf_86_L0_net_0),
    .IN2(\u_core.sample_idx[0] ),
    .IN3(\u_core.sample_idx[1] ));
 AND200 _4632_ (.OUT1(_1464_),
    .IN1(\u_core.sample_idx[2] ),
    .IN2(_1463_));
 INVR00 _4633_ (.OUT1(_1465_),
    .IN1(_1464_));
 AOI400 _4634_ (.OUT1(_1466_),
    .IN1(_0617_),
    .IN2(\u_core.cfg_sync_cnt[1] ),
    .IN3(\u_core.sample_idx[3] ),
    .IN4(_1464_));
 MX2100 _4635_ (.S(_1466_),
    .D0(\u_core.thr_stable[0] ),
    .OUT1(_1467_),
    .D1(\u_core.thr_sel_lat[0] ));
 INVR00 _4636_ (.OUT1(_0016_),
    .IN1(_1467_));
 MX2100 _4637_ (.S(_1466_),
    .D0(\u_core.thr_stable[1] ),
    .OUT1(_1468_),
    .D1(\u_core.thr_sel_lat[1] ));
 INVR00 _4638_ (.OUT1(_0017_),
    .IN1(_1468_));
 MX2100 _4639_ (.S(_1466_),
    .D0(\u_core.thr_stable[2] ),
    .OUT1(_1469_),
    .D1(\u_core.thr_sel_lat[2] ));
 INVR00 _4640_ (.OUT1(_0018_),
    .IN1(_1469_));
 MX2100 _4641_ (.S(_1466_),
    .D0(\u_core.sh_sync_1 ),
    .OUT1(_1470_),
    .D1(\u_core.soft_hard_lat ));
 INVR00 _4642_ (.OUT1(_0015_),
    .IN1(_1470_));
 MX2100 _4643_ (.S(_1466_),
    .D0(\u_core.byp_sync_1 ),
    .OUT1(_1471_),
    .D1(\u_core.bypass_lat ));
 INVR00 _4644_ (.OUT1(_0012_),
    .IN1(_1471_));
 AND200 _4645_ (.OUT1(_0013_),
    .IN1(\u_core.comfort_floor_lat ),
    .IN2(_1466_));
 MX2100 _4646_ (.S(hfn_buf_9_L0_net_1),
    .D0(net17),
    .OUT1(_1472_),
    .D1(\u_core.seq_buf_wr_data[0] ));
 INVR00 _4647_ (.OUT1(\u_core.mux_buf_wr_data[0] ),
    .IN1(_1472_));
 MX2100 _4648_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[1] ),
    .OUT1(_1473_),
    .D1(\u_core.seq_buf_wr_data[1] ));
 INVR00 _4649_ (.OUT1(\u_core.mux_buf_wr_data[1] ),
    .IN1(_1473_));
 MX2100 _4650_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_data[2] ),
    .OUT1(_1474_),
    .D1(\u_core.seq_buf_wr_data[2] ));
 INVR00 _4651_ (.OUT1(\u_core.mux_buf_wr_data[2] ),
    .IN1(_1474_));
 MX2100 _4652_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[3] ),
    .OUT1(_1475_),
    .D1(\u_core.seq_buf_wr_data[3] ));
 INVR00 _4653_ (.OUT1(\u_core.mux_buf_wr_data[3] ),
    .IN1(_1475_));
 MX2100 _4654_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[4] ),
    .OUT1(_1476_),
    .D1(\u_core.seq_buf_wr_data[4] ));
 INVR00 _4655_ (.OUT1(\u_core.mux_buf_wr_data[4] ),
    .IN1(_1476_));
 MX2100 _4656_ (.S(hfn_buf_9_L0_net_0),
    .D0(\u_core.sample_wr_data[5] ),
    .OUT1(_1477_),
    .D1(net4));
 INVR05 _4657_ (.OUT1(\u_core.mux_buf_wr_data[5] ),
    .IN1(net5));
 MX2100 _4658_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[6] ),
    .OUT1(_1478_),
    .D1(\u_core.seq_buf_wr_data[6] ));
 INVR00 _4659_ (.OUT1(\u_core.mux_buf_wr_data[6] ),
    .IN1(_1478_));
 MX2100 _4660_ (.S(net2),
    .D0(\u_core.sample_wr_data[7] ),
    .OUT1(_1479_),
    .D1(net7));
 INVR00 _4661_ (.OUT1(\u_core.mux_buf_wr_data[7] ),
    .IN1(net8));
 MX2100 _4662_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[8] ),
    .OUT1(_1480_),
    .D1(\u_core.seq_buf_wr_data[8] ));
 INVR00 _4663_ (.OUT1(\u_core.mux_buf_wr_data[8] ),
    .IN1(_1480_));
 MX2100 _4664_ (.S(hfn_buf_9_L0_net_2),
    .D0(\u_core.sample_wr_data[9] ),
    .OUT1(_1481_),
    .D1(\u_core.seq_buf_wr_data[9] ));
 INVR00 _4665_ (.OUT1(\u_core.mux_buf_wr_data[9] ),
    .IN1(_1481_));
 MX2100 _4666_ (.S(hfn_buf_9_L0_net_1),
    .D0(\u_core.sample_wr_data[10] ),
    .OUT1(_1482_),
    .D1(net10));
 INVR02 _4667_ (.OUT1(\u_core.mux_buf_wr_data[10] ),
    .IN1(net11));
 MX2100 _4668_ (.S(hfn_buf_9_L0_net_2),
    .D0(\u_core.sample_wr_data[11] ),
    .OUT1(_1483_),
    .D1(net14));
 INVR00 _4669_ (.OUT1(\u_core.mux_buf_wr_data[11] ),
    .IN1(net15));
 MX2100 _4670_ (.S(hfn_buf_9_L0_net_2),
    .D0(\u_core.sample_wr_data[12] ),
    .OUT1(_1484_),
    .D1(\u_core.seq_buf_wr_data[12] ));
 INVR00 _4671_ (.OUT1(\u_core.mux_buf_wr_data[12] ),
    .IN1(_1484_));
 MX2100 _4672_ (.S(net2),
    .D0(net16),
    .OUT1(_1485_),
    .D1(\u_core.seq_buf_wr_data[13] ));
 INVR00 _4673_ (.OUT1(\u_core.mux_buf_wr_data[13] ),
    .IN1(_1485_));
 MX2100 _4674_ (.S(hfn_buf_9_L0_net_2),
    .D0(\u_core.sample_wr_data[14] ),
    .OUT1(_1486_),
    .D1(\u_core.seq_buf_wr_data[14] ));
 INVR00 _4675_ (.OUT1(\u_core.mux_buf_wr_data[14] ),
    .IN1(_1486_));
 NND200 _4676_ (.OUT1(_1487_),
    .IN1(hfn_buf_8_L0_net_0),
    .IN2(\u_core.sample_wr_data[15] ));
 NND200 _4677_ (.OUT1(_1488_),
    .IN1(\u_core.seq_buf_wr_data[15] ),
    .IN2(hfn_buf_9_L0_net_1));
 NND201 _4678_ (.OUT1(\u_core.mux_buf_wr_data[15] ),
    .IN1(_1488_),
    .IN2(_1487_));
 NND200 _4679_ (.OUT1(_1489_),
    .IN1(net12),
    .IN2(hfn_buf_9_L0_net_0));
 NND201 _4680_ (.OUT1(\u_core.mux_buf_wr_data[16] ),
    .IN1(net13),
    .IN2(_1487_));
 MX2100 _4681_ (.S(hfn_buf_8_L0_net_0),
    .D0(\u_core.seq_buf_rd_addr[1] ),
    .OUT1(_1490_),
    .D1(\u_core.sample_idx[1] ));
 INVR00 _4682_ (.OUT1(_1491_),
    .IN1(_1490_));
 MX2100 _4683_ (.S(hfn_buf_8_L0_net_0),
    .D0(_0133_),
    .OUT1(_1492_),
    .D1(_0131_));
 INVR00 _4684_ (.OUT1(_1493_),
    .IN1(_1492_));
 NND200 _4685_ (.OUT1(_1494_),
    .IN1(_1490_),
    .IN2(_1493_));
 MX2100 _4686_ (.S(hfn_buf_8_L0_net_0),
    .D0(\u_core.seq_buf_rd_addr[3] ),
    .OUT1(_1495_),
    .D1(\u_core.sample_idx[3] ));
 INVR00 _4687_ (.OUT1(_1496_),
    .IN1(_1495_));
 MX2100 _4688_ (.S(hfn_buf_8_L0_net_0),
    .D0(_0134_),
    .OUT1(_1497_),
    .D1(_0132_));
 INVR00 _4689_ (.OUT1(_1498_),
    .IN1(_1497_));
 NND200 _4690_ (.OUT1(_1499_),
    .IN1(_1495_),
    .IN2(_1498_));
 OR2100 _4691_ (.OUT1(_1500_),
    .IN1(_1494_),
    .IN2(_1499_));
 NND200 _4692_ (.OUT1(_1501_),
    .IN1(_1491_),
    .IN2(_1492_));
 NND200 _4693_ (.OUT1(_1502_),
    .IN1(_1496_),
    .IN2(_1497_));
 NOR200 _4694_ (.OUT1(_1503_),
    .IN1(_1501_),
    .IN2(_1502_));
 NND200 _4695_ (.OUT1(_1504_),
    .IN1(_1495_),
    .IN2(_1497_));
 NND200 _4696_ (.OUT1(_1505_),
    .IN1(_1490_),
    .IN2(_1492_));
 NOR200 _4697_ (.OUT1(_1506_),
    .IN1(_1505_),
    .IN2(_1504_));
 AOI400 _4698_ (.OUT1(_1507_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][0] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_29_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[5][0] ));
 NOR200 _4699_ (.OUT1(_1508_),
    .IN1(_1494_),
    .IN2(_1504_));
 NND200 _4700_ (.OUT1(_1509_),
    .IN1(_1496_),
    .IN2(_1498_));
 NOR200 _4701_ (.OUT1(_1510_),
    .IN1(_1494_),
    .IN2(_1509_));
 NOR200 _4702_ (.OUT1(_1511_),
    .IN1(_1505_),
    .IN2(_1509_));
 NOR200 _4703_ (.OUT1(_1512_),
    .IN1(_1509_),
    .IN2(_1501_));
 NND200 _4704_ (.OUT1(_1513_),
    .IN1(hfn_buf_33_L0_net_1),
    .IN2(\u_core.u_frame_buffer.mem_q[11][0] ));
 NND201 _4705_ (.OUT1(_1514_),
    .IN1(_1491_),
    .IN2(_1493_));
 NOR200 _4706_ (.OUT1(_1515_),
    .IN1(_1514_),
    .IN2(_1502_));
 NOR200 _4707_ (.OUT1(_1516_),
    .IN1(_1499_),
    .IN2(_1501_));
 NOR200 _4708_ (.OUT1(_1517_),
    .IN1(_1514_),
    .IN2(_1509_));
 NOR200 _4709_ (.OUT1(_1518_),
    .IN1(_1499_),
    .IN2(_1505_));
 NOR200 _4710_ (.OUT1(_1519_),
    .IN1(_1499_),
    .IN2(_1514_));
 NOR200 _4711_ (.OUT1(_1520_),
    .IN1(_1514_),
    .IN2(_1504_));
 NOR200 _4712_ (.OUT1(_1521_),
    .IN1(_1501_),
    .IN2(_1504_));
 NOR200 _4713_ (.OUT1(_1522_),
    .IN1(_1494_),
    .IN2(_1502_));
 NOR200 _4714_ (.OUT1(_1523_),
    .IN1(_1502_),
    .IN2(_1505_));
 AOI400 _4715_ (.OUT1(_1524_),
    .IN1(\u_core.u_frame_buffer.mem_q[10][0] ),
    .IN2(hfn_buf_36_L0_net_1),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][0] ));
 AOI400 _4716_ (.OUT1(_1525_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][0] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_32_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[9][0] ));
 AOI400 _4717_ (.OUT1(_1526_),
    .IN1(\u_core.u_frame_buffer.mem_q[6][0] ),
    .IN2(hfn_buf_39_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][0] ));
 NND500 _4718_ (.OUT1(_1527_),
    .IN1(_1513_),
    .IN2(_1507_),
    .IN3(hfn_buf_27_L0_net_1),
    .IN4(_1525_),
    .IN5(_1526_));
 AOI400 _4719_ (.OUT1(_1528_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][0] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(hfn_buf_35_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[3][0] ));
 AOI400 _4720_ (.OUT1(_1529_),
    .IN1(\u_core.u_frame_buffer.mem_q[7][0] ),
    .IN2(hfn_buf_40_L0_net_1),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][0] ));
 AOI400 _4721_ (.OUT1(_1530_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][0] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_38_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[2][0] ));
 NND400 _4722_ (.OUT1(_1531_),
    .IN1(_1524_),
    .IN2(_1528_),
    .IN3(_1529_),
    .IN4(_1530_));
 OAI400 _4723_ (.OUT1(_1532_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][0] ),
    .IN2(hfn_buf_27_L0_net_2),
    .IN3(_1531_),
    .IN4(_1527_));
 INVR00 _4724_ (.OUT1(_0593_),
    .IN1(_1532_));
 AOI400 _4725_ (.OUT1(_1533_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][1] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][1] ));
 AOI400 _4726_ (.OUT1(_1534_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][1] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_38_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[2][1] ));
 NND200 _4727_ (.OUT1(_1535_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][1] ),
    .IN2(hfn_buf_31_L0_net_0));
 AOI400 _4728_ (.OUT1(_1536_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][1] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][1] ));
 NND500 _4729_ (.OUT1(_1537_),
    .IN1(hfn_buf_27_L0_net_0),
    .IN2(_1533_),
    .IN3(_1534_),
    .IN4(_1535_),
    .IN5(_1536_));
 AOI400 _4730_ (.OUT1(_1538_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][1] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][1] ));
 AOI400 _4731_ (.OUT1(_1539_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][1] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][1] ));
 AOI400 _4732_ (.OUT1(_1540_),
    .IN1(\u_core.u_frame_buffer.mem_q[11][1] ),
    .IN2(hfn_buf_33_L0_net_0),
    .IN3(hfn_buf_36_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[10][1] ));
 AOI400 _4733_ (.OUT1(_1541_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][1] ),
    .IN2(hfn_buf_35_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][1] ));
 NND400 _4734_ (.OUT1(_1542_),
    .IN1(_1538_),
    .IN2(_1539_),
    .IN3(_1540_),
    .IN4(_1541_));
 OAI400 _4735_ (.OUT1(_1543_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][1] ),
    .IN2(hfn_buf_27_L0_net_0),
    .IN3(_1537_),
    .IN4(_1542_));
 INVR00 _4736_ (.OUT1(_0601_),
    .IN1(_1543_));
 AOI400 _4737_ (.OUT1(_1544_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][2] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][2] ));
 AOI400 _4738_ (.OUT1(_1545_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][2] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][2] ));
 NND200 _4739_ (.OUT1(_1546_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][2] ),
    .IN2(hfn_buf_29_L0_net_1));
 AOI400 _4740_ (.OUT1(_1547_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][2] ),
    .IN2(hfn_buf_38_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][2] ));
 NND500 _4741_ (.OUT1(_1548_),
    .IN1(hfn_buf_27_L0_net_1),
    .IN2(_1544_),
    .IN3(_1545_),
    .IN4(_1546_),
    .IN5(_1547_));
 AOI400 _4742_ (.OUT1(_1549_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][2] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][2] ));
 AOI400 _4743_ (.OUT1(_1550_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][2] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][2] ));
 AOI400 _4744_ (.OUT1(_1551_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][2] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][2] ));
 AOI400 _4745_ (.OUT1(_1552_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][2] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(\u_core.u_frame_buffer.mem_q[11][2] ),
    .IN4(hfn_buf_33_L0_net_1));
 NND400 _4746_ (.OUT1(_1553_),
    .IN1(_1549_),
    .IN2(_1550_),
    .IN3(_1551_),
    .IN4(_1552_));
 OAI400 _4747_ (.OUT1(_1554_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][2] ),
    .IN2(hfn_buf_27_L0_net_2),
    .IN3(_1553_),
    .IN4(_1548_));
 INVR05 _4748_ (.OUT1(_0602_),
    .IN1(_1554_));
 AOI400 _4749_ (.OUT1(_1555_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][3] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][3] ));
 AOI400 _4750_ (.OUT1(_1556_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][3] ),
    .IN2(hfn_buf_35_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][3] ));
 NND200 _4751_ (.OUT1(_1557_),
    .IN1(\u_core.u_frame_buffer.mem_q[1][3] ),
    .IN2(hfn_buf_37_L0_net_0));
 AOI400 _4752_ (.OUT1(_1558_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][3] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(hfn_buf_33_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[11][3] ));
 NND500 _4753_ (.OUT1(_1559_),
    .IN1(hfn_buf_27_L0_net_0),
    .IN2(_1555_),
    .IN3(_1556_),
    .IN4(_1557_),
    .IN5(_1558_));
 AOI400 _4754_ (.OUT1(_1560_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][3] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_34_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[14][3] ));
 AOI400 _4755_ (.OUT1(_1561_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][3] ),
    .IN2(hfn_buf_38_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][3] ));
 AOI400 _4756_ (.OUT1(_1562_),
    .IN1(\u_core.u_frame_buffer.mem_q[10][3] ),
    .IN2(hfn_buf_36_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][3] ));
 AOI400 _4757_ (.OUT1(_1563_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][3] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_30_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[4][3] ));
 NND400 _4758_ (.OUT1(_1564_),
    .IN1(_1560_),
    .IN2(_1561_),
    .IN3(_1562_),
    .IN4(_1563_));
 OAI400 _4759_ (.OUT1(_1565_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][3] ),
    .IN2(hfn_buf_27_L0_net_0),
    .IN3(_1559_),
    .IN4(_1564_));
 INVR00 _4760_ (.OUT1(_0603_),
    .IN1(_1565_));
 AOI400 _4761_ (.OUT1(_1566_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][4] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][4] ));
 NND200 _4762_ (.OUT1(_1567_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][4] ),
    .IN2(hfn_buf_38_L0_net_0));
 AOI400 _4763_ (.OUT1(_1568_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][4] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][4] ));
 AOI400 _4764_ (.OUT1(_1569_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][4] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(hfn_buf_33_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[11][4] ));
 AOI400 _4765_ (.OUT1(_1570_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][4] ),
    .IN2(hfn_buf_35_L0_net_0),
    .IN3(hfn_buf_36_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[10][4] ));
 NND500 _4766_ (.OUT1(_1571_),
    .IN1(hfn_buf_27_L0_net_0),
    .IN2(_1566_),
    .IN3(_1567_),
    .IN4(_1569_),
    .IN5(_1570_));
 AOI400 _4767_ (.OUT1(_1572_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][4] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][4] ));
 AOI400 _4768_ (.OUT1(_1573_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][4] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][4] ));
 AOI400 _4769_ (.OUT1(_1574_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][4] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][4] ));
 NND400 _4770_ (.OUT1(_1575_),
    .IN1(_1568_),
    .IN2(_1572_),
    .IN3(_1573_),
    .IN4(_1574_));
 OAI400 _4771_ (.OUT1(_1576_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][4] ),
    .IN2(hfn_buf_27_L0_net_1),
    .IN3(_1571_),
    .IN4(_1575_));
 INVR00 _4772_ (.OUT1(_0604_),
    .IN1(_1576_));
 AOI400 _4773_ (.OUT1(_1577_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][5] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][5] ));
 NND200 _4774_ (.OUT1(_1578_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][5] ),
    .IN2(hfn_buf_28_L0_net_1));
 AOI400 _4775_ (.OUT1(_1579_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][5] ),
    .IN2(hfn_buf_30_L0_net_2),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][5] ));
 AOI400 _4776_ (.OUT1(_1580_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][5] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][5] ));
 AOI400 _4777_ (.OUT1(_1581_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][5] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_33_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[11][5] ));
 NND500 _4778_ (.OUT1(_1582_),
    .IN1(hfn_buf_27_L0_net_2),
    .IN2(_1577_),
    .IN3(_1578_),
    .IN4(_1580_),
    .IN5(_1581_));
 AOI400 _4779_ (.OUT1(_1583_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][5] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_36_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[10][5] ));
 AOI400 _4780_ (.OUT1(_1584_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][5] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][5] ));
 AOI400 _4781_ (.OUT1(_1585_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][5] ),
    .IN2(hfn_buf_38_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][5] ));
 NND400 _4782_ (.OUT1(_1586_),
    .IN1(_1579_),
    .IN2(_1583_),
    .IN3(_1584_),
    .IN4(_1585_));
 OAI400 _4783_ (.OUT1(_1587_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][5] ),
    .IN2(hfn_buf_27_L0_net_3),
    .IN3(_1582_),
    .IN4(_1586_));
 INVR00 _4784_ (.OUT1(_0605_),
    .IN1(_1587_));
 AOI400 _4785_ (.OUT1(_1588_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][6] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][6] ));
 NND200 _4786_ (.OUT1(_1589_),
    .IN1(\u_core.u_frame_buffer.mem_q[12][6] ),
    .IN2(hfn_buf_41_L0_net_0));
 AOI400 _4787_ (.OUT1(_1590_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][6] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_35_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[3][6] ));
 AOI400 _4788_ (.OUT1(_1591_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][6] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][6] ));
 AOI400 _4789_ (.OUT1(_1592_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][6] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][6] ));
 AOI400 _4790_ (.OUT1(_1593_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][6] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_33_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[11][6] ));
 NND500 _4791_ (.OUT1(_1594_),
    .IN1(hfn_buf_27_L0_net_1),
    .IN2(_1588_),
    .IN3(_1589_),
    .IN4(_1592_),
    .IN5(_1593_));
 AOI400 _4792_ (.OUT1(_1595_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][6] ),
    .IN2(hfn_buf_38_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][6] ));
 AOI400 _4793_ (.OUT1(_1596_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][6] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(hfn_buf_36_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[10][6] ));
 NND400 _4794_ (.OUT1(_1597_),
    .IN1(_1590_),
    .IN2(_1591_),
    .IN3(_1595_),
    .IN4(_1596_));
 OAI400 _4795_ (.OUT1(_1598_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][6] ),
    .IN2(hfn_buf_27_L0_net_1),
    .IN3(_1597_),
    .IN4(_1594_));
 INVR00 _4796_ (.OUT1(_0606_),
    .IN1(_1598_));
 AOI400 _4797_ (.OUT1(_1599_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][7] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][7] ));
 AOI400 _4798_ (.OUT1(_1600_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][7] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][7] ));
 NND200 _4799_ (.OUT1(_1601_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][7] ),
    .IN2(hfn_buf_38_L0_net_2));
 AOI400 _4800_ (.OUT1(_1602_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][7] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_33_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[11][7] ));
 NND500 _4801_ (.OUT1(_1603_),
    .IN1(hfn_buf_27_L0_net_3),
    .IN2(_1599_),
    .IN3(_1600_),
    .IN4(_1601_),
    .IN5(_1602_));
 AOI400 _4802_ (.OUT1(_1604_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][7] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_35_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[3][7] ));
 AOI400 _4803_ (.OUT1(_1605_),
    .IN1(\u_core.u_frame_buffer.mem_q[6][7] ),
    .IN2(hfn_buf_39_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][7] ));
 AOI400 _4804_ (.OUT1(_1606_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][7] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][7] ));
 AOI400 _4805_ (.OUT1(_1607_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][7] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_42_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[13][7] ));
 NND400 _4806_ (.OUT1(_1608_),
    .IN1(_1604_),
    .IN2(_1605_),
    .IN3(_1606_),
    .IN4(_1607_));
 OAI400 _4807_ (.OUT1(_1609_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][7] ),
    .IN2(hfn_buf_27_L0_net_4),
    .IN3(_1603_),
    .IN4(_1608_));
 INVR00 _4808_ (.OUT1(_0607_),
    .IN1(_1609_));
 AOI400 _4809_ (.OUT1(_1610_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][8] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][8] ));
 AOI400 _4810_ (.OUT1(_1611_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][8] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][8] ));
 NND200 _4811_ (.OUT1(_1612_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][8] ),
    .IN2(hfn_buf_35_L0_net_0));
 AOI400 _4812_ (.OUT1(_1613_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][8] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][8] ));
 NND500 _4813_ (.OUT1(_1614_),
    .IN1(hfn_buf_27_L0_net_0),
    .IN2(_1610_),
    .IN3(_1611_),
    .IN4(_1612_),
    .IN5(_1613_));
 AOI400 _4814_ (.OUT1(_1615_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][8] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][8] ));
 AOI400 _4815_ (.OUT1(_1616_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][8] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_36_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[10][8] ));
 AOI400 _4816_ (.OUT1(_1617_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][8] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][8] ));
 AOI400 _4817_ (.OUT1(_1618_),
    .IN1(hfn_buf_33_L0_net_0),
    .IN2(\u_core.u_frame_buffer.mem_q[11][8] ),
    .IN3(hfn_buf_38_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[2][8] ));
 NND400 _4818_ (.OUT1(_1619_),
    .IN1(_1615_),
    .IN2(_1616_),
    .IN3(_1617_),
    .IN4(_1618_));
 OAI400 _4819_ (.OUT1(_1620_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][8] ),
    .IN2(hfn_buf_27_L0_net_1),
    .IN3(_1619_),
    .IN4(_1614_));
 INVR05 _4820_ (.OUT1(_0608_),
    .IN1(_1620_));
 AOI400 _4821_ (.OUT1(_1621_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][9] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_31_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[8][9] ));
 NND200 _4822_ (.OUT1(_1622_),
    .IN1(hfn_buf_33_L0_net_1),
    .IN2(\u_core.u_frame_buffer.mem_q[11][9] ));
 AOI400 _4823_ (.OUT1(_1623_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][9] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][9] ));
 AOI400 _4824_ (.OUT1(_1624_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][9] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][9] ));
 AOI400 _4825_ (.OUT1(_1625_),
    .IN1(hfn_buf_36_L0_net_1),
    .IN2(\u_core.u_frame_buffer.mem_q[10][9] ),
    .IN3(hfn_buf_38_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[2][9] ));
 AOI400 _4826_ (.OUT1(_1626_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][9] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][9] ));
 NND500 _4827_ (.OUT1(_1627_),
    .IN1(_1622_),
    .IN2(_1621_),
    .IN3(hfn_buf_27_L0_net_2),
    .IN4(_1625_),
    .IN5(_1626_));
 AOI400 _4828_ (.OUT1(_1628_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][9] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][9] ));
 AOI400 _4829_ (.OUT1(_1629_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][9] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][9] ));
 NND400 _4830_ (.OUT1(_1630_),
    .IN1(_1623_),
    .IN2(_1624_),
    .IN3(_1628_),
    .IN4(_1629_));
 OAI400 _4831_ (.OUT1(_1631_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][9] ),
    .IN2(hfn_buf_27_L0_net_3),
    .IN3(_1630_),
    .IN4(_1627_));
 INVR05 _4832_ (.OUT1(_0609_),
    .IN1(_1631_));
 AOI400 _4833_ (.OUT1(_1632_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][10] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][10] ));
 NND200 _4834_ (.OUT1(_1633_),
    .IN1(\u_core.u_frame_buffer.mem_q[12][10] ),
    .IN2(hfn_buf_41_L0_net_1));
 AOI400 _4835_ (.OUT1(_1634_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][10] ),
    .IN2(hfn_buf_38_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][10] ));
 AOI400 _4836_ (.OUT1(_1635_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][10] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][10] ));
 AOI400 _4837_ (.OUT1(_1636_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][10] ),
    .IN2(hfn_buf_31_L0_net_2),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][10] ));
 AOI400 _4838_ (.OUT1(_1637_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][10] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(\u_core.u_frame_buffer.mem_q[11][10] ),
    .IN4(hfn_buf_33_L0_net_1));
 NND500 _4839_ (.OUT1(_1638_),
    .IN1(hfn_buf_27_L0_net_3),
    .IN2(_1632_),
    .IN3(_1633_),
    .IN4(_1636_),
    .IN5(_1637_));
 AOI400 _4840_ (.OUT1(_1639_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][10] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_35_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[3][10] ));
 AOI400 _4841_ (.OUT1(_1640_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][10] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][10] ));
 NND400 _4842_ (.OUT1(_1641_),
    .IN1(_1634_),
    .IN2(_1635_),
    .IN3(_1639_),
    .IN4(_1640_));
 OAI400 _4843_ (.OUT1(_1642_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][10] ),
    .IN2(hfn_buf_27_L0_net_3),
    .IN3(_1638_),
    .IN4(_1641_));
 INVR02 _4844_ (.OUT1(_0594_),
    .IN1(_1642_));
 AOI400 _4845_ (.OUT1(_1643_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][11] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_38_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[2][11] ));
 AOI400 _4846_ (.OUT1(_1644_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][11] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][11] ));
 NND200 _4847_ (.OUT1(_1645_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][11] ),
    .IN2(hfn_buf_34_L0_net_1));
 AOI400 _4848_ (.OUT1(_1646_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][11] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][11] ));
 NND500 _4849_ (.OUT1(_1647_),
    .IN1(hfn_buf_27_L0_net_2),
    .IN2(_1643_),
    .IN3(_1644_),
    .IN4(_1645_),
    .IN5(_1646_));
 AOI400 _4850_ (.OUT1(_1648_),
    .IN1(\u_core.u_frame_buffer.mem_q[6][11] ),
    .IN2(hfn_buf_39_L0_net_1),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][11] ));
 AOI400 _4851_ (.OUT1(_1649_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][11] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][11] ));
 AOI400 _4852_ (.OUT1(_1650_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][11] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_30_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[4][11] ));
 AOI400 _4853_ (.OUT1(_1651_),
    .IN1(hfn_buf_33_L0_net_1),
    .IN2(\u_core.u_frame_buffer.mem_q[11][11] ),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][11] ));
 NND400 _4854_ (.OUT1(_1652_),
    .IN1(_1648_),
    .IN2(_1649_),
    .IN3(_1650_),
    .IN4(_1651_));
 OAI400 _4855_ (.OUT1(_1653_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][11] ),
    .IN2(hfn_buf_27_L0_net_2),
    .IN3(_1652_),
    .IN4(_1647_));
 INVR05 _4856_ (.OUT1(_0595_),
    .IN1(_1653_));
 AOI400 _4857_ (.OUT1(_1654_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][12] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_35_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[3][12] ));
 NND200 _4858_ (.OUT1(_1655_),
    .IN1(\u_core.u_frame_buffer.mem_q[10][12] ),
    .IN2(hfn_buf_36_L0_net_0));
 AOI400 _4859_ (.OUT1(_1656_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][12] ),
    .IN2(hfn_buf_28_L0_net_0),
    .IN3(hfn_buf_42_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[13][12] ));
 AOI400 _4860_ (.OUT1(_1657_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][12] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(\u_core.u_frame_buffer.mem_q[11][12] ),
    .IN4(hfn_buf_33_L0_net_0));
 AOI400 _4861_ (.OUT1(_1658_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][12] ),
    .IN2(hfn_buf_38_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][12] ));
 NND500 _4862_ (.OUT1(_1659_),
    .IN1(hfn_buf_27_L0_net_0),
    .IN2(_1654_),
    .IN3(_1655_),
    .IN4(_1657_),
    .IN5(_1658_));
 AOI400 _4863_ (.OUT1(_1660_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][12] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(hfn_buf_37_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[1][12] ));
 AOI400 _4864_ (.OUT1(_1661_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][12] ),
    .IN2(hfn_buf_32_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][12] ));
 AOI400 _4865_ (.OUT1(_1662_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][12] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_41_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[12][12] ));
 NND400 _4866_ (.OUT1(_1663_),
    .IN1(_1656_),
    .IN2(_1660_),
    .IN3(_1661_),
    .IN4(_1662_));
 OAI400 _4867_ (.OUT1(_1664_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][12] ),
    .IN2(hfn_buf_27_L0_net_0),
    .IN3(_1659_),
    .IN4(_1663_));
 INVR05 _4868_ (.OUT1(_0596_),
    .IN1(_1664_));
 AOI400 _4869_ (.OUT1(_1665_),
    .IN1(\u_core.u_frame_buffer.mem_q[11][13] ),
    .IN2(hfn_buf_33_L0_net_2),
    .IN3(hfn_buf_40_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[7][13] ));
 AOI400 _4870_ (.OUT1(_1666_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][13] ),
    .IN2(hfn_buf_34_L0_net_2),
    .IN3(hfn_buf_35_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[3][13] ));
 NND200 _4871_ (.OUT1(_1667_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][13] ),
    .IN2(hfn_buf_31_L0_net_1));
 AOI400 _4872_ (.OUT1(_1668_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][13] ),
    .IN2(hfn_buf_29_L0_net_2),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][13] ));
 NND500 _4873_ (.OUT1(_1669_),
    .IN1(hfn_buf_27_L0_net_3),
    .IN2(_1665_),
    .IN3(_1666_),
    .IN4(_1667_),
    .IN5(_1668_));
 AOI400 _4874_ (.OUT1(_1670_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][13] ),
    .IN2(hfn_buf_32_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][13] ));
 AOI400 _4875_ (.OUT1(_1671_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][13] ),
    .IN2(hfn_buf_38_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][13] ));
 AOI400 _4876_ (.OUT1(_1672_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][13] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_37_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[1][13] ));
 AOI400 _4877_ (.OUT1(_1673_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][13] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][13] ));
 NND400 _4878_ (.OUT1(_1674_),
    .IN1(_1670_),
    .IN2(_1671_),
    .IN3(_1672_),
    .IN4(_1673_));
 OAI400 _4879_ (.OUT1(_1675_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][13] ),
    .IN2(hfn_buf_27_L0_net_3),
    .IN3(_1669_),
    .IN4(_1674_));
 INVR05 _4880_ (.OUT1(_0597_),
    .IN1(_1675_));
 AOI400 _4881_ (.OUT1(_1676_),
    .IN1(hfn_buf_33_L0_net_0),
    .IN2(\u_core.u_frame_buffer.mem_q[11][14] ),
    .IN3(hfn_buf_34_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[14][14] ));
 NND200 _4882_ (.OUT1(_1677_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][14] ),
    .IN2(hfn_buf_38_L0_net_1));
 AOI400 _4883_ (.OUT1(_1678_),
    .IN1(\u_core.u_frame_buffer.mem_q[10][14] ),
    .IN2(hfn_buf_36_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][14] ));
 AOI400 _4884_ (.OUT1(_1679_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][14] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_32_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[9][14] ));
 AOI400 _4885_ (.OUT1(_1680_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][14] ),
    .IN2(hfn_buf_30_L0_net_0),
    .IN3(hfn_buf_39_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[6][14] ));
 NND500 _4886_ (.OUT1(_1681_),
    .IN1(hfn_buf_27_L0_net_1),
    .IN2(_1676_),
    .IN3(_1677_),
    .IN4(_1678_),
    .IN5(_1680_));
 AOI400 _4887_ (.OUT1(_1682_),
    .IN1(\u_core.u_frame_buffer.mem_q[1][14] ),
    .IN2(hfn_buf_37_L0_net_0),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][14] ));
 AOI400 _4888_ (.OUT1(_1683_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][14] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][14] ));
 AOI400 _4889_ (.OUT1(_1684_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][14] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_31_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[8][14] ));
 NND400 _4890_ (.OUT1(_1685_),
    .IN1(_1679_),
    .IN2(_1682_),
    .IN3(_1683_),
    .IN4(_1684_));
 OAI400 _4891_ (.OUT1(_1686_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][14] ),
    .IN2(hfn_buf_27_L0_net_2),
    .IN3(_1685_),
    .IN4(_1681_));
 INVR05 _4892_ (.OUT1(_0598_),
    .IN1(_1686_));
 NND200 _4893_ (.OUT1(_1687_),
    .IN1(\u_core.u_frame_buffer.mem_q[12][15] ),
    .IN2(hfn_buf_41_L0_net_2));
 AOI400 _4894_ (.OUT1(_1688_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][15] ),
    .IN2(hfn_buf_29_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][15] ));
 AOI400 _4895_ (.OUT1(_1689_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][15] ),
    .IN2(hfn_buf_30_L0_net_1),
    .IN3(hfn_buf_36_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[10][15] ));
 AOI400 _4896_ (.OUT1(_1690_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][15] ),
    .IN2(hfn_buf_34_L0_net_1),
    .IN3(hfn_buf_37_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[1][15] ));
 AOI400 _4897_ (.OUT1(_1691_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][15] ),
    .IN2(hfn_buf_35_L0_net_1),
    .IN3(hfn_buf_38_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[2][15] ));
 AND400 _4898_ (.OUT1(_1692_),
    .IN1(hfn_buf_27_L0_net_3),
    .IN2(_1687_),
    .IN3(_1690_),
    .IN4(_1691_));
 NND200 _4899_ (.OUT1(_1693_),
    .IN1(_1689_),
    .IN2(_1692_));
 AOI400 _4900_ (.OUT1(_1694_),
    .IN1(\u_core.u_frame_buffer.mem_q[9][15] ),
    .IN2(hfn_buf_32_L0_net_2),
    .IN3(hfn_buf_39_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[6][15] ));
 AOI400 _4901_ (.OUT1(_1695_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][15] ),
    .IN2(hfn_buf_28_L0_net_2),
    .IN3(hfn_buf_40_L0_net_2),
    .IN4(\u_core.u_frame_buffer.mem_q[7][15] ));
 AOI400 _4902_ (.OUT1(_1696_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][15] ),
    .IN2(hfn_buf_31_L0_net_1),
    .IN3(hfn_buf_33_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[11][15] ));
 NND400 _4903_ (.OUT1(_1697_),
    .IN1(_1688_),
    .IN2(_1694_),
    .IN3(_1695_),
    .IN4(_1696_));
 OAI400 _4904_ (.OUT1(_1698_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][15] ),
    .IN2(hfn_buf_27_L0_net_4),
    .IN3(_1693_),
    .IN4(_1697_));
 INVR00 _4905_ (.OUT1(_0599_),
    .IN1(_1698_));
 NND200 _4906_ (.OUT1(_1699_),
    .IN1(\u_core.u_frame_buffer.mem_q[4][16] ),
    .IN2(hfn_buf_30_L0_net_0));
 AOI400 _4907_ (.OUT1(_1700_),
    .IN1(\u_core.u_frame_buffer.mem_q[5][16] ),
    .IN2(hfn_buf_29_L0_net_0),
    .IN3(hfn_buf_36_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[10][16] ));
 AOI400 _4908_ (.OUT1(_1701_),
    .IN1(\u_core.u_frame_buffer.mem_q[2][16] ),
    .IN2(hfn_buf_38_L0_net_0),
    .IN3(hfn_buf_39_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[6][16] ));
 AOI400 _4909_ (.OUT1(_1702_),
    .IN1(\u_core.u_frame_buffer.mem_q[3][16] ),
    .IN2(hfn_buf_35_L0_net_0),
    .IN3(hfn_buf_40_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[7][16] ));
 AOI400 _4910_ (.OUT1(_1703_),
    .IN1(\u_core.u_frame_buffer.mem_q[8][16] ),
    .IN2(hfn_buf_31_L0_net_0),
    .IN3(\u_core.u_frame_buffer.mem_q[11][16] ),
    .IN4(hfn_buf_33_L0_net_0));
 NND500 _4911_ (.OUT1(_1704_),
    .IN1(hfn_buf_27_L0_net_1),
    .IN2(_1699_),
    .IN3(_1700_),
    .IN4(_1702_),
    .IN5(_1703_));
 AOI400 _4912_ (.OUT1(_1705_),
    .IN1(\u_core.u_frame_buffer.mem_q[1][16] ),
    .IN2(hfn_buf_37_L0_net_1),
    .IN3(hfn_buf_42_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[13][16] ));
 AOI400 _4913_ (.OUT1(_1706_),
    .IN1(\u_core.u_frame_buffer.mem_q[14][16] ),
    .IN2(hfn_buf_34_L0_net_0),
    .IN3(hfn_buf_41_L0_net_1),
    .IN4(\u_core.u_frame_buffer.mem_q[12][16] ));
 AOI400 _4914_ (.OUT1(_1707_),
    .IN1(\u_core.u_frame_buffer.mem_q[15][16] ),
    .IN2(hfn_buf_28_L0_net_1),
    .IN3(hfn_buf_32_L0_net_0),
    .IN4(\u_core.u_frame_buffer.mem_q[9][16] ));
 NND400 _4915_ (.OUT1(_1708_),
    .IN1(_1701_),
    .IN2(_1705_),
    .IN3(_1706_),
    .IN4(_1707_));
 OAI400 _4916_ (.OUT1(_1709_),
    .IN1(\u_core.u_frame_buffer.mem_q[0][16] ),
    .IN2(hfn_buf_27_L0_net_2),
    .IN3(_1704_),
    .IN4(_1708_));
 INVR02 _4917_ (.OUT1(_0600_),
    .IN1(_1709_));
 NND200 _4918_ (.OUT1(_1710_),
    .IN1(\u_factory_test.te[1] ),
    .IN2(\u_factory_test.te[2] ));
 OR2100 _4919_ (.OUT1(_1711_),
    .IN1(\u_factory_test.te[1] ),
    .IN2(\u_factory_test.te[2] ));
 MX2100 _4920_ (.S(\u_factory_test.te[3] ),
    .D0(_1711_),
    .OUT1(_0046_),
    .D1(_1710_));
 MX2100 _4921_ (.S(frame_done),
    .D0(\u_core.status_div[0] ),
    .OUT1(_1712_),
    .D1(_0158_));
 INVR00 _4922_ (.OUT1(_0159_),
    .IN1(_1712_));
 NND200 _4923_ (.OUT1(_1713_),
    .IN1(\u_core.status_div[0] ),
    .IN2(frame_done));
 NND300 _4924_ (.OUT1(_1714_),
    .IN1(\u_core.status_div[0] ),
    .IN2(\u_core.status_div[1] ),
    .IN3(frame_done));
 XNR200 _4925_ (.OUT1(_0160_),
    .IN1(\u_core.status_div[1] ),
    .IN2(_1713_));
 NND400 _4926_ (.OUT1(_1715_),
    .IN1(\u_core.status_div[0] ),
    .IN2(\u_core.status_div[1] ),
    .IN3(\u_core.status_div[2] ),
    .IN4(frame_done));
 XNR200 _4927_ (.OUT1(_0161_),
    .IN1(\u_core.status_div[2] ),
    .IN2(_1714_));
 NND500 _4928_ (.OUT1(_1716_),
    .IN1(\u_core.status_div[0] ),
    .IN2(\u_core.status_div[1] ),
    .IN3(\u_core.status_div[2] ),
    .IN4(\u_core.status_div[3] ),
    .IN5(frame_done));
 XNR200 _4929_ (.OUT1(_0162_),
    .IN1(\u_core.status_div[3] ),
    .IN2(_1715_));
 NOR200 _4930_ (.OUT1(_1717_),
    .IN1(_0619_),
    .IN2(_1716_));
 XNR200 _4931_ (.OUT1(_0163_),
    .IN1(\u_core.status_div[4] ),
    .IN2(_1716_));
 XOR200 _4932_ (.OUT1(_0164_),
    .IN1(status_led),
    .IN2(_1717_));
 ADNR00 _4933_ (.OUT1(_1718_),
    .IN1(\u_core.cfg_sync_cnt[0] ),
    .IN2(\u_core.cfg_sync_cnt[1] ),
    .IN3(_0157_));
 INVR00 _4934_ (.OUT1(_0165_),
    .IN1(_1718_));
 OR2100 _4935_ (.OUT1(_0166_),
    .IN1(\u_core.cfg_sync_cnt[0] ),
    .IN2(\u_core.cfg_sync_cnt[1] ));
 MX2100 _4936_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_idx[0] ),
    .OUT1(_1719_),
    .D1(_0131_));
 ADNR00 _4937_ (.OUT1(_0167_),
    .IN1(\u_core.sample_idx[3] ),
    .IN2(_1464_),
    .IN3(_1719_));
 ADNR00 _4938_ (.OUT1(_1720_),
    .IN1(hfn_buf_86_L0_net_0),
    .IN2(\u_core.sample_idx[0] ),
    .IN3(\u_core.sample_idx[1] ));
 NOR200 _4939_ (.OUT1(_0168_),
    .IN1(_1463_),
    .IN2(_1720_));
 NOR200 _4940_ (.OUT1(_1721_),
    .IN1(\u_core.sample_idx[2] ),
    .IN2(_1463_));
 NOR200 _4941_ (.OUT1(_0169_),
    .IN1(_1464_),
    .IN2(_1721_));
 NND200 _4942_ (.OUT1(_1722_),
    .IN1(_0717_),
    .IN2(_1463_));
 NND200 _4943_ (.OUT1(_1723_),
    .IN1(\u_core.sample_idx[3] ),
    .IN2(_1465_));
 MX2100 _4944_ (.S(_1722_),
    .D0(\u_core.sample_idx[3] ),
    .OUT1(_0170_),
    .D1(_1723_));
 ORND00 _4945_ (.OUT1(_0171_),
    .IN1(_0650_),
    .IN2(hfn_buf_86_L0_net_0),
    .IN3(_1462_));
 MX2100 _4946_ (.S(hfn_buf_86_L0_net_0),
    .D0(\u_core.sample_wr_addr[1] ),
    .OUT1(_1724_),
    .D1(\u_core.sample_idx[1] ));
 INVR00 _4947_ (.OUT1(_0172_),
    .IN1(_1724_));
 MX2100 _4948_ (.S(hfn_buf_86_L0_net_0),
    .D0(\u_core.sample_wr_addr[2] ),
    .OUT1(_1725_),
    .D1(\u_core.sample_idx[2] ));
 INVR00 _4949_ (.OUT1(_0173_),
    .IN1(_1725_));
 MX2100 _4950_ (.S(hfn_buf_86_L0_net_0),
    .D0(\u_core.sample_wr_addr[3] ),
    .OUT1(_1726_),
    .D1(\u_core.sample_idx[3] ));
 INVR00 _4951_ (.OUT1(_0174_),
    .IN1(_1726_));
 MX2100 _4952_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[0] ),
    .OUT1(_1727_),
    .D1(\u_core.rx_raw_sample_19[0] ));
 INVR00 _4953_ (.OUT1(_0175_),
    .IN1(_1727_));
 MX2100 _4954_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[1] ),
    .OUT1(_1728_),
    .D1(\u_core.rx_raw_sample_19[1] ));
 INVR00 _4955_ (.OUT1(_0176_),
    .IN1(_1728_));
 MX2100 _4956_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[2] ),
    .OUT1(_1729_),
    .D1(\u_core.rx_raw_sample_19[2] ));
 INVR00 _4957_ (.OUT1(_0177_),
    .IN1(_1729_));
 MX2100 _4958_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[3] ),
    .OUT1(_1730_),
    .D1(\u_core.rx_raw_sample_19[3] ));
 INVR00 _4959_ (.OUT1(_0178_),
    .IN1(_1730_));
 MX2100 _4960_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[4] ),
    .OUT1(_1731_),
    .D1(\u_core.rx_raw_sample_19[4] ));
 INVR00 _4961_ (.OUT1(_0179_),
    .IN1(_1731_));
 MX2100 _4962_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[5] ),
    .OUT1(_1732_),
    .D1(\u_core.rx_raw_sample_19[5] ));
 INVR00 _4963_ (.OUT1(_0180_),
    .IN1(_1732_));
 MX2100 _4964_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[6] ),
    .OUT1(_1733_),
    .D1(\u_core.rx_raw_sample_19[6] ));
 INVR00 _4965_ (.OUT1(_0181_),
    .IN1(_1733_));
 MX2100 _4966_ (.S(hfn_buf_86_L0_net_1),
    .D0(\u_core.sample_wr_data[7] ),
    .OUT1(_1734_),
    .D1(\u_core.rx_raw_sample_19[7] ));
 INVR00 _4967_ (.OUT1(_0182_),
    .IN1(_1734_));
 MX2100 _4968_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[8] ),
    .OUT1(_1735_),
    .D1(\u_core.rx_raw_sample_19[8] ));
 INVR00 _4969_ (.OUT1(_0183_),
    .IN1(_1735_));
 MX2100 _4970_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[9] ),
    .OUT1(_1736_),
    .D1(\u_core.rx_raw_sample_19[9] ));
 INVR00 _4971_ (.OUT1(_0184_),
    .IN1(_1736_));
 MX2100 _4972_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[10] ),
    .OUT1(_1737_),
    .D1(\u_core.rx_raw_sample_19[10] ));
 INVR00 _4973_ (.OUT1(_0185_),
    .IN1(_1737_));
 MX2100 _4974_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[11] ),
    .OUT1(_1738_),
    .D1(\u_core.rx_raw_sample_19[11] ));
 INVR00 _4975_ (.OUT1(_0186_),
    .IN1(_1738_));
 MX2100 _4976_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[12] ),
    .OUT1(_1739_),
    .D1(\u_core.rx_raw_sample_19[12] ));
 INVR00 _4977_ (.OUT1(_0187_),
    .IN1(_1739_));
 MX2100 _4978_ (.S(hfn_buf_86_L0_net_3),
    .D0(\u_core.sample_wr_data[13] ),
    .OUT1(_1740_),
    .D1(\u_core.rx_raw_sample_19[13] ));
 INVR00 _4979_ (.OUT1(_0188_),
    .IN1(_1740_));
 MX2100 _4980_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[14] ),
    .OUT1(_1741_),
    .D1(\u_core.rx_raw_sample_19[14] ));
 INVR00 _4981_ (.OUT1(_0189_),
    .IN1(_1741_));
 MX2100 _4982_ (.S(hfn_buf_86_L0_net_2),
    .D0(\u_core.sample_wr_data[15] ),
    .OUT1(_1742_),
    .D1(\u_core.rx_raw_sample_19[15] ));
 INVR00 _4983_ (.OUT1(_0190_),
    .IN1(_1742_));
 OR2100 _4984_ (.OUT1(_0191_),
    .IN1(frame_done),
    .IN2(\u_core.first_frame_ready ));
 XOR200 _4985_ (.OUT1(_1743_),
    .IN1(\u_core.thr_sync_2[2] ),
    .IN2(\u_core.thr_sync_1[2] ));
 XOR200 _4986_ (.OUT1(_1744_),
    .IN1(\u_core.thr_sync_2[0] ),
    .IN2(\u_core.thr_sync_1[0] ));
 NOR200 _4987_ (.OUT1(_1745_),
    .IN1(_1743_),
    .IN2(_1744_));
 NND300 _4988_ (.OUT1(_1746_),
    .IN1(\u_core.thr_sync_2[1] ),
    .IN2(\u_core.thr_sync_1[1] ),
    .IN3(_1745_));
 NOR200 _4989_ (.OUT1(_1747_),
    .IN1(\u_core.thr_sync_2[1] ),
    .IN2(\u_core.thr_sync_1[1] ));
 NND200 _4990_ (.OUT1(_1748_),
    .IN1(_1745_),
    .IN2(_1747_));
 NND200 _4991_ (.OUT1(_1749_),
    .IN1(_1746_),
    .IN2(_1748_));
 MX2100 _4992_ (.S(_1749_),
    .D0(\u_core.thr_stable[0] ),
    .OUT1(_1750_),
    .D1(\u_core.thr_sync_1[0] ));
 INVR00 _4993_ (.OUT1(_0192_),
    .IN1(_1750_));
 ORND00 _4994_ (.OUT1(_0193_),
    .IN1(_0716_),
    .IN2(_1749_),
    .IN3(_1746_));
 MX2100 _4995_ (.S(_1749_),
    .D0(\u_core.thr_stable[2] ),
    .OUT1(_1751_),
    .D1(\u_core.thr_sync_1[2] ));
 INVR00 _4996_ (.OUT1(_0194_),
    .IN1(_1751_));
 XOR200 _4997_ (.OUT1(_0195_),
    .IN1(\u_core.tick_cnt[0] ),
    .IN2(_0010_));
 AND300 _4998_ (.OUT1(_1752_),
    .IN1(\u_core.tick_cnt[1] ),
    .IN2(\u_core.tick_cnt[0] ),
    .IN3(_0010_));
 ADNR00 _4999_ (.OUT1(_1753_),
    .IN1(\u_core.tick_cnt[0] ),
    .IN2(_0010_),
    .IN3(\u_core.tick_cnt[1] ));
 NOR200 _5000_ (.OUT1(_0196_),
    .IN1(_1752_),
    .IN2(_1753_));
 XOR200 _5001_ (.OUT1(_0197_),
    .IN1(\u_core.tick_cnt[2] ),
    .IN2(_1752_));
 ADNR00 _5002_ (.OUT1(_1754_),
    .IN1(\u_core.tick_cnt[2] ),
    .IN2(_1752_),
    .IN3(\u_core.tick_cnt[3] ));
 AND300 _5003_ (.OUT1(_1755_),
    .IN1(\u_core.tick_cnt[3] ),
    .IN2(\u_core.tick_cnt[2] ),
    .IN3(_1752_));
 NOR200 _5004_ (.OUT1(_0198_),
    .IN1(_1754_),
    .IN2(_1755_));
 NND200 _5005_ (.OUT1(_1756_),
    .IN1(\u_core.tick_cnt[4] ),
    .IN2(_1755_));
 XOR200 _5006_ (.OUT1(_0199_),
    .IN1(\u_core.tick_cnt[4] ),
    .IN2(_1755_));
 XNR200 _5007_ (.OUT1(_0200_),
    .IN1(\u_core.tick_cnt[5] ),
    .IN2(_1756_));
 ADNR00 _5008_ (.OUT1(_0201_),
    .IN1(_0620_),
    .IN2(_0806_),
    .IN3(_0010_));
 MX2100 _5009_ (.S(_1756_),
    .D0(\u_core.tick_cnt[5] ),
    .OUT1(_0202_),
    .D1(_0642_));
 NND200 _5010_ (.OUT1(_1757_),
    .IN1(hfn_buf_6_L0_net_0),
    .IN2(_0995_));
 NND200 _5011_ (.OUT1(_1758_),
    .IN1(hfn_buf_7_L0_net_0),
    .IN2(_1016_));
 NOR201 _5012_ (.OUT1(_1759_),
    .IN1(_1758_),
    .IN2(_1004_));
 NOR200 _5013_ (.OUT1(_1760_),
    .IN1(_0646_),
    .IN2(\u_core.u_dsp_sequencer.thr_valid_out ));
 NOR300 _5014_ (.OUT1(_1761_),
    .IN1(_0952_),
    .IN2(_1760_),
    .IN3(_1759_));
 ORND00 _5015_ (.OUT1(_1762_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_1003_),
    .IN3(_1761_));
 NOR300 _5016_ (.OUT1(_1763_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(hfn_buf_7_L0_net_0),
    .IN3(_0995_));
 INVR00 _5017_ (.OUT1(_1764_),
    .IN1(hfn_buf_44_L0_net_0));
 NND200 _5018_ (.OUT1(_1765_),
    .IN1(_1758_),
    .IN2(_1764_));
 AOI400 _5019_ (.OUT1(_1766_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.thr_wr_addr_p1[0] ),
    .IN3(_0972_),
    .IN4(_1765_));
 NND200 _5020_ (.OUT1(_1767_),
    .IN1(\u_core.seq_buf_wr_addr[0] ),
    .IN2(hfn_buf_43_L0_net_0));
 ORND00 _5021_ (.OUT1(_0203_),
    .IN1(hfn_buf_43_L0_net_0),
    .IN2(_1766_),
    .IN3(_1767_));
 NND200 _5022_ (.OUT1(_1768_),
    .IN1(_0857_),
    .IN2(_0995_));
 NND200 _5023_ (.OUT1(_1769_),
    .IN1(_1018_),
    .IN2(_1768_));
 NND300 _5024_ (.OUT1(_1770_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(_0972_),
    .IN3(_1769_));
 ORND00 _5025_ (.OUT1(_1771_),
    .IN1(_0088_),
    .IN2(_0889_),
    .IN3(_1044_));
 AOI400 _5026_ (.OUT1(_1772_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.thr_wr_addr_p1[1] ),
    .IN3(_1765_),
    .IN4(_1771_));
 NND200 _5027_ (.OUT1(_1773_),
    .IN1(_1770_),
    .IN2(_1772_));
 MX2100 _5028_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1773_),
    .OUT1(_1774_),
    .D1(\u_core.seq_buf_wr_addr[1] ));
 INVR02 _5029_ (.OUT1(_0204_),
    .IN1(_1774_));
 OAI400 _5030_ (.OUT1(_1775_),
    .IN1(hfn_buf_89_L0_net_0),
    .IN2(_0973_),
    .IN3(_1044_),
    .IN4(_0088_));
 ADNR00 _5031_ (.OUT1(_1776_),
    .IN1(_1016_),
    .IN2(_1044_),
    .IN3(_1775_));
 NND300 _5032_ (.OUT1(_1777_),
    .IN1(_0612_),
    .IN2(_0972_),
    .IN3(_1016_));
 NND200 _5033_ (.OUT1(_1778_),
    .IN1(hfn_buf_7_L0_net_0),
    .IN2(_1777_));
 NOR200 _5034_ (.OUT1(_1779_),
    .IN1(_0889_),
    .IN2(_1775_));
 NND200 _5035_ (.OUT1(_1780_),
    .IN1(_0995_),
    .IN2(_1044_));
 XOR200 _5036_ (.OUT1(_1781_),
    .IN1(_1779_),
    .IN2(_1780_));
 AOI400 _5037_ (.OUT1(_1782_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.thr_wr_addr_p1[2] ),
    .IN3(_0857_),
    .IN4(_1781_));
 ORND00 _5038_ (.OUT1(_1783_),
    .IN1(_1776_),
    .IN2(_1778_),
    .IN3(_1782_));
 MX2100 _5039_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1783_),
    .OUT1(_1784_),
    .D1(\u_core.seq_buf_wr_addr[2] ));
 INVR02 _5040_ (.OUT1(_0205_),
    .IN1(_1784_));
 NND200 _5041_ (.OUT1(_1785_),
    .IN1(_1758_),
    .IN2(_1768_));
 NND200 _5042_ (.OUT1(_1786_),
    .IN1(_0613_),
    .IN2(_0972_));
 NND200 _5043_ (.OUT1(_1787_),
    .IN1(_0088_),
    .IN2(_0889_));
 NND200 _5044_ (.OUT1(_1788_),
    .IN1(_0071_),
    .IN2(_1043_));
 NND400 _5045_ (.OUT1(_1789_),
    .IN1(hfn_buf_45_L0_net_0),
    .IN2(_1786_),
    .IN3(_1787_),
    .IN4(_1788_));
 NND200 _5046_ (.OUT1(_1790_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.thr_wr_addr_p1[3] ));
 NND200 _5047_ (.OUT1(_1791_),
    .IN1(_1018_),
    .IN2(_1764_));
 NND200 _5048_ (.OUT1(_1792_),
    .IN1(hfn_buf_89_L0_net_0),
    .IN2(_1043_));
 NND200 _5049_ (.OUT1(_1793_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(_0612_));
 OR3100 _5050_ (.OUT1(_1794_),
    .IN1(_0724_),
    .IN2(_0959_),
    .IN3(_0973_));
 NND400 _5051_ (.OUT1(_1795_),
    .IN1(_1787_),
    .IN2(_1791_),
    .IN3(_1792_),
    .IN4(_1794_));
 NND300 _5052_ (.OUT1(_1796_),
    .IN1(_1789_),
    .IN2(_1790_),
    .IN3(_1795_));
 MX2100 _5053_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1796_),
    .OUT1(_1797_),
    .D1(\u_core.seq_buf_wr_addr[3] ));
 INVR02 _5054_ (.OUT1(_0206_),
    .IN1(_1797_));
 NND200 _5055_ (.OUT1(_1798_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[0] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5056_ (.OUT1(_1799_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[0] ),
    .IN2(hfn_buf_44_L0_net_1));
 AOI400 _5057_ (.OUT1(_1800_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[0] ),
    .IN3(hfn_buf_11_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ));
 NND300 _5058_ (.OUT1(_1801_),
    .IN1(_1798_),
    .IN2(_1799_),
    .IN3(_1800_));
 MX2100 _5059_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1801_),
    .OUT1(_1802_),
    .D1(\u_core.seq_buf_wr_data[0] ));
 INVR00 _5060_ (.OUT1(_0207_),
    .IN1(_1802_));
 NND200 _5061_ (.OUT1(_1803_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[1] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5062_ (.OUT1(_1804_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ),
    .IN2(hfn_buf_11_L0_net_0));
 AOI400 _5063_ (.OUT1(_1805_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[1] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[1] ));
 NND300 _5064_ (.OUT1(_1806_),
    .IN1(_1803_),
    .IN2(_1804_),
    .IN3(_1805_));
 MX2100 _5065_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1806_),
    .OUT1(_1807_),
    .D1(\u_core.seq_buf_wr_data[1] ));
 INVR00 _5066_ (.OUT1(_0208_),
    .IN1(_1807_));
 NND200 _5067_ (.OUT1(_1808_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[2] ),
    .IN2(hfn_buf_45_L0_net_0));
 NND200 _5068_ (.OUT1(_1809_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .IN2(hfn_buf_11_L0_net_0));
 AOI400 _5069_ (.OUT1(_1810_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[2] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[2] ));
 NND300 _5070_ (.OUT1(_1811_),
    .IN1(_1808_),
    .IN2(_1809_),
    .IN3(_1810_));
 MX2100 _5071_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1811_),
    .OUT1(_1812_),
    .D1(\u_core.seq_buf_wr_data[2] ));
 INVR02 _5072_ (.OUT1(_0209_),
    .IN1(_1812_));
 NND200 _5073_ (.OUT1(_1813_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[3] ),
    .IN2(hfn_buf_45_L0_net_0));
 NND200 _5074_ (.OUT1(_1814_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .IN2(hfn_buf_11_L0_net_0));
 AOI400 _5075_ (.OUT1(_1815_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[3] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[3] ));
 NND300 _5076_ (.OUT1(_1816_),
    .IN1(_1813_),
    .IN2(_1814_),
    .IN3(_1815_));
 MX2100 _5077_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1816_),
    .OUT1(_1817_),
    .D1(\u_core.seq_buf_wr_data[3] ));
 INVR00 _5078_ (.OUT1(_0210_),
    .IN1(_1817_));
 NND200 _5079_ (.OUT1(_1818_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[4] ),
    .IN2(hfn_buf_45_L0_net_0));
 NND200 _5080_ (.OUT1(_1819_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .IN2(hfn_buf_11_L0_net_0));
 AOI400 _5081_ (.OUT1(_1820_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[4] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[4] ));
 NND300 _5082_ (.OUT1(_1821_),
    .IN1(_1818_),
    .IN2(_1819_),
    .IN3(_1820_));
 MX2100 _5083_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1821_),
    .OUT1(_1822_),
    .D1(\u_core.seq_buf_wr_data[4] ));
 INVR00 _5084_ (.OUT1(_0211_),
    .IN1(_1822_));
 NND200 _5085_ (.OUT1(_1823_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[5] ),
    .IN2(hfn_buf_45_L0_net_0));
 NND200 _5086_ (.OUT1(_1824_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .IN2(hfn_buf_11_L0_net_0));
 AOI400 _5087_ (.OUT1(_1825_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[5] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[5] ));
 NND300 _5088_ (.OUT1(_1826_),
    .IN1(_1823_),
    .IN2(_1824_),
    .IN3(_1825_));
 MX2100 _5089_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1826_),
    .OUT1(_1827_),
    .D1(\u_core.seq_buf_wr_data[5] ));
 INVR02 _5090_ (.OUT1(_0212_),
    .IN1(_1827_));
 NND200 _5091_ (.OUT1(_1828_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[6] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5092_ (.OUT1(_1829_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5093_ (.OUT1(_1830_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[6] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[6] ));
 NND300 _5094_ (.OUT1(_1831_),
    .IN1(_1828_),
    .IN2(_1829_),
    .IN3(_1830_));
 MX2100 _5095_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1831_),
    .OUT1(_1832_),
    .D1(\u_core.seq_buf_wr_data[6] ));
 INVR00 _5096_ (.OUT1(_0213_),
    .IN1(_1832_));
 NND200 _5097_ (.OUT1(_1833_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[7] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5098_ (.OUT1(_1834_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5099_ (.OUT1(_1835_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[7] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[7] ));
 NND300 _5100_ (.OUT1(_1836_),
    .IN1(_1833_),
    .IN2(_1834_),
    .IN3(_1835_));
 MX2100 _5101_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1836_),
    .OUT1(_1837_),
    .D1(\u_core.seq_buf_wr_data[7] ));
 INVR00 _5102_ (.OUT1(_0214_),
    .IN1(_1837_));
 NND200 _5103_ (.OUT1(_1838_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[8] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5104_ (.OUT1(_1839_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5105_ (.OUT1(_1840_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[8] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[8] ));
 NND300 _5106_ (.OUT1(_1841_),
    .IN1(_1838_),
    .IN2(_1839_),
    .IN3(_1840_));
 MX2100 _5107_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1841_),
    .OUT1(_1842_),
    .D1(\u_core.seq_buf_wr_data[8] ));
 INVR00 _5108_ (.OUT1(_0215_),
    .IN1(_1842_));
 NND200 _5109_ (.OUT1(_1843_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[9] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5110_ (.OUT1(_1844_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5111_ (.OUT1(_1845_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[9] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[9] ));
 NND300 _5112_ (.OUT1(_1846_),
    .IN1(_1843_),
    .IN2(_1844_),
    .IN3(_1845_));
 MX2100 _5113_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1846_),
    .OUT1(_1847_),
    .D1(\u_core.seq_buf_wr_data[9] ));
 INVR00 _5114_ (.OUT1(_0216_),
    .IN1(_1847_));
 NND200 _5115_ (.OUT1(_1848_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[10] ),
    .IN2(hfn_buf_45_L0_net_0));
 NND200 _5116_ (.OUT1(_1849_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5117_ (.OUT1(_1850_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[10] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[10] ));
 NND300 _5118_ (.OUT1(_1851_),
    .IN1(_1848_),
    .IN2(_1849_),
    .IN3(_1850_));
 MX2100 _5119_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1851_),
    .OUT1(_1852_),
    .D1(\u_core.seq_buf_wr_data[10] ));
 INVR00 _5120_ (.OUT1(_0217_),
    .IN1(_1852_));
 NND200 _5121_ (.OUT1(_1853_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[11] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5122_ (.OUT1(_1854_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .IN2(hfn_buf_11_L0_net_2));
 AOI400 _5123_ (.OUT1(_1855_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[11] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[11] ));
 NND300 _5124_ (.OUT1(_1856_),
    .IN1(_1853_),
    .IN2(_1854_),
    .IN3(_1855_));
 MX2100 _5125_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1856_),
    .OUT1(_1857_),
    .D1(\u_core.seq_buf_wr_data[11] ));
 INVR00 _5126_ (.OUT1(_0218_),
    .IN1(_1857_));
 NND200 _5127_ (.OUT1(_1858_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[12] ),
    .IN2(hfn_buf_45_L0_net_2));
 NND200 _5128_ (.OUT1(_1859_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .IN2(hfn_buf_11_L0_net_2));
 AOI400 _5129_ (.OUT1(_1860_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[12] ),
    .IN3(hfn_buf_44_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.pred_out[12] ));
 NND300 _5130_ (.OUT1(_1861_),
    .IN1(_1858_),
    .IN2(_1859_),
    .IN3(_1860_));
 MX2100 _5131_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1861_),
    .OUT1(_1862_),
    .D1(\u_core.seq_buf_wr_data[12] ));
 INVR00 _5132_ (.OUT1(_0219_),
    .IN1(_1862_));
 NND200 _5133_ (.OUT1(_1863_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[13] ),
    .IN2(hfn_buf_45_L0_net_1));
 NND200 _5134_ (.OUT1(_1864_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .IN2(hfn_buf_11_L0_net_1));
 AOI400 _5135_ (.OUT1(_1865_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[13] ),
    .IN3(hfn_buf_44_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.pred_out[13] ));
 NND300 _5136_ (.OUT1(_1866_),
    .IN1(_1863_),
    .IN2(_1864_),
    .IN3(_1865_));
 MX2100 _5137_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1866_),
    .OUT1(_1867_),
    .D1(\u_core.seq_buf_wr_data[13] ));
 INVR00 _5138_ (.OUT1(_0220_),
    .IN1(_1867_));
 NND200 _5139_ (.OUT1(_1868_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[14] ),
    .IN2(hfn_buf_45_L0_net_2));
 NND200 _5140_ (.OUT1(_1869_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .IN2(hfn_buf_11_L0_net_2));
 AOI400 _5141_ (.OUT1(_1870_),
    .IN1(hfn_buf_91_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[14] ),
    .IN3(hfn_buf_44_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.pred_out[14] ));
 NND300 _5142_ (.OUT1(_1871_),
    .IN1(_1868_),
    .IN2(_1869_),
    .IN3(_1870_));
 MX2100 _5143_ (.S(hfn_buf_43_L0_net_2),
    .D0(_1871_),
    .OUT1(_1872_),
    .D1(\u_core.seq_buf_wr_data[14] ));
 INVR00 _5144_ (.OUT1(_0221_),
    .IN1(_1872_));
 AOI400 _5145_ (.OUT1(_1873_),
    .IN1(hfn_buf_91_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[15] ),
    .IN3(hfn_buf_44_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.pred_out[15] ));
 AOI400 _5146_ (.OUT1(_1874_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .IN2(hfn_buf_11_L0_net_1),
    .IN3(hfn_buf_45_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg[15] ));
 NND200 _5147_ (.OUT1(_1875_),
    .IN1(_1873_),
    .IN2(_1874_));
 MX2100 _5148_ (.S(hfn_buf_43_L0_net_1),
    .D0(_1875_),
    .OUT1(_1876_),
    .D1(\u_core.seq_buf_wr_data[15] ));
 INVR00 _5149_ (.OUT1(_0222_),
    .IN1(_1876_));
 AOI400 _5150_ (.OUT1(_1877_),
    .IN1(hfn_buf_91_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.thr_coeff_out[16] ),
    .IN3(hfn_buf_11_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ));
 AOI400 _5151_ (.OUT1(_1878_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[16] ),
    .IN2(hfn_buf_44_L0_net_0),
    .IN3(hfn_buf_45_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg[16] ));
 NND200 _5152_ (.OUT1(_1879_),
    .IN1(_1877_),
    .IN2(_1878_));
 MX2100 _5153_ (.S(hfn_buf_43_L0_net_0),
    .D0(_1879_),
    .OUT1(_1880_),
    .D1(\u_core.seq_buf_wr_data[16] ));
 INVR02 _5154_ (.OUT1(_0223_),
    .IN1(_1880_));
 AND200 _5155_ (.OUT1(_1881_),
    .IN1(_0856_),
    .IN2(_0924_));
 ORND00 _5156_ (.OUT1(_1882_),
    .IN1(hfn_buf_88_L0_net_0),
    .IN2(_1063_),
    .IN3(_1055_));
 NND200 _5157_ (.OUT1(_1883_),
    .IN1(_1050_),
    .IN2(_1882_));
 NND300 _5158_ (.OUT1(_1884_),
    .IN1(_0089_),
    .IN2(_1051_),
    .IN3(_1883_));
 NND400 _5159_ (.OUT1(_1885_),
    .IN1(_0614_),
    .IN2(_0092_),
    .IN3(_0720_),
    .IN4(_1884_));
 NOR300 _5160_ (.OUT1(_1886_),
    .IN1(_0722_),
    .IN2(_0949_),
    .IN3(_1064_));
 INVR00 _5161_ (.OUT1(_1887_),
    .IN1(_1886_));
 NND300 _5162_ (.OUT1(_1888_),
    .IN1(_0089_),
    .IN2(_1052_),
    .IN3(_1886_));
 NND200 _5163_ (.OUT1(_1889_),
    .IN1(_1885_),
    .IN2(_1888_));
 NND200 _5164_ (.OUT1(_1890_),
    .IN1(_0616_),
    .IN2(_0972_));
 MX2100 _5165_ (.S(_1889_),
    .D0(_0133_),
    .OUT1(_1891_),
    .D1(_1890_));
 AND200 _5166_ (.OUT1(_1892_),
    .IN1(_0723_),
    .IN2(_0961_));
 OAI400 _5167_ (.OUT1(_1893_),
    .IN1(\u_core.u_dsp_sequencer.state[8] ),
    .IN2(_0858_),
    .IN3(_0920_),
    .IN4(_1892_));
 NOR200 _5168_ (.OUT1(_1894_),
    .IN1(_0898_),
    .IN2(_1893_));
 OAI400 _5169_ (.OUT1(_1895_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(_0920_),
    .IN3(_0921_),
    .IN4(_0851_));
 ADNR00 _5170_ (.OUT1(_1896_),
    .IN1(_1881_),
    .IN2(_1891_),
    .IN3(_1895_));
 NOR200 _5171_ (.OUT1(_1897_),
    .IN1(\u_core.seq_buf_rd_addr[0] ),
    .IN2(_1894_));
 ADNR00 _5172_ (.OUT1(_0224_),
    .IN1(_1894_),
    .IN2(_1896_),
    .IN3(_1897_));
 NOR200 _5173_ (.OUT1(_1898_),
    .IN1(_0951_),
    .IN2(_0973_));
 ADNR00 _5174_ (.OUT1(_1899_),
    .IN1(_0090_),
    .IN2(_1043_),
    .IN3(_1898_));
 MX2100 _5175_ (.S(_1889_),
    .D0(_0135_),
    .OUT1(_1900_),
    .D1(_1899_));
 NND200 _5176_ (.OUT1(_1901_),
    .IN1(_0610_),
    .IN2(_0090_));
 NND300 _5177_ (.OUT1(_1902_),
    .IN1(hfn_buf_91_L0_net_0),
    .IN2(_0960_),
    .IN3(_1901_));
 NND200 _5178_ (.OUT1(_1903_),
    .IN1(_1894_),
    .IN2(_1902_));
 ADNR00 _5179_ (.OUT1(_1904_),
    .IN1(_1881_),
    .IN2(_1900_),
    .IN3(_1903_));
 NOR200 _5180_ (.OUT1(_1905_),
    .IN1(\u_core.seq_buf_rd_addr[1] ),
    .IN2(_1894_));
 NOR200 _5181_ (.OUT1(_0225_),
    .IN1(_1904_),
    .IN2(_1905_));
 NND200 _5182_ (.OUT1(_1906_),
    .IN1(_0951_),
    .IN2(_1043_));
 AOI400 _5183_ (.OUT1(_1907_),
    .IN1(hfn_buf_87_L0_net_0),
    .IN2(_0889_),
    .IN3(_0956_),
    .IN4(_0972_));
 NND200 _5184_ (.OUT1(_1908_),
    .IN1(_1906_),
    .IN2(_1907_));
 MX2100 _5185_ (.S(_1889_),
    .D0(_0134_),
    .OUT1(_1909_),
    .D1(_1908_));
 OAI400 _5186_ (.OUT1(_1910_),
    .IN1(\u_core.u_dsp_sequencer.cyc[3] ),
    .IN2(_0680_),
    .IN3(_1793_),
    .IN4(hfn_buf_87_L0_net_0));
 ORND00 _5187_ (.OUT1(_1911_),
    .IN1(_0920_),
    .IN2(_1910_),
    .IN3(_1894_));
 ADNR00 _5188_ (.OUT1(_1912_),
    .IN1(_1881_),
    .IN2(_1909_),
    .IN3(_1911_));
 NOR200 _5189_ (.OUT1(_1913_),
    .IN1(\u_core.seq_buf_rd_addr[2] ),
    .IN2(_1894_));
 NOR201 _5190_ (.OUT1(_0226_),
    .IN1(_1913_),
    .IN2(_1912_));
 NND200 _5191_ (.OUT1(_1914_),
    .IN1(_0958_),
    .IN2(_0972_));
 AOI400 _5192_ (.OUT1(_1915_),
    .IN1(_0889_),
    .IN2(_0951_),
    .IN3(_0956_),
    .IN4(_1043_));
 NND200 _5193_ (.OUT1(_1916_),
    .IN1(_1914_),
    .IN2(_1915_));
 MX2100 _5194_ (.S(_1889_),
    .D0(_0136_),
    .OUT1(_1917_),
    .D1(_1916_));
 AOI400 _5195_ (.OUT1(_1918_),
    .IN1(_0610_),
    .IN2(_0071_),
    .IN3(_0090_),
    .IN4(_0959_));
 ORND00 _5196_ (.OUT1(_1919_),
    .IN1(_0680_),
    .IN2(_1793_),
    .IN3(_1918_));
 ORND00 _5197_ (.OUT1(_1920_),
    .IN1(_0920_),
    .IN2(_1919_),
    .IN3(_1894_));
 ADNR00 _5198_ (.OUT1(_1921_),
    .IN1(_1881_),
    .IN2(_1917_),
    .IN3(_1920_));
 NOR200 _5199_ (.OUT1(_1922_),
    .IN1(\u_core.seq_buf_rd_addr[3] ),
    .IN2(_1894_));
 NOR201 _5200_ (.OUT1(_0227_),
    .IN1(_1922_),
    .IN2(_1921_));
 NND200 _5201_ (.OUT1(_1923_),
    .IN1(_0979_),
    .IN2(_1063_));
 NND300 _5202_ (.OUT1(_1924_),
    .IN1(_0723_),
    .IN2(_1050_),
    .IN3(_1923_));
 OAI400 _5203_ (.OUT1(_1925_),
    .IN1(_0616_),
    .IN2(_0730_),
    .IN3(_1924_),
    .IN4(_1039_));
 NND200 _5204_ (.OUT1(_1926_),
    .IN1(_1925_),
    .IN2(_0943_));
 MX2100 _5205_ (.S(hfn_buf_46_L0_net_0),
    .D0(hfn_buf_66_L0_net_1),
    .OUT1(_1927_),
    .D1(\u_core.u_dsp_sequencer.x_e0[0] ));
 INVR02 _5206_ (.OUT1(_0228_),
    .IN1(_1927_));
 MX2100 _5207_ (.S(hfn_buf_46_L0_net_0),
    .D0(hfn_buf_68_L0_net_1),
    .OUT1(_1928_),
    .D1(\u_core.u_dsp_sequencer.x_e0[1] ));
 INVR02 _5208_ (.OUT1(_0229_),
    .IN1(_1928_));
 MX2100 _5209_ (.S(hfn_buf_46_L0_net_0),
    .D0(\u_core.buf_rd_data[2] ),
    .OUT1(_1929_),
    .D1(\u_core.u_dsp_sequencer.x_e0[2] ));
 INVR02 _5210_ (.OUT1(_0230_),
    .IN1(_1929_));
 MX2100 _5211_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[3] ),
    .OUT1(_1930_),
    .D1(\u_core.u_dsp_sequencer.x_e0[3] ));
 INVR02 _5212_ (.OUT1(_0231_),
    .IN1(_1930_));
 MX2100 _5213_ (.S(hfn_buf_46_L0_net_0),
    .D0(\u_core.buf_rd_data[4] ),
    .OUT1(_1931_),
    .D1(\u_core.u_dsp_sequencer.x_e0[4] ));
 INVR02 _5214_ (.OUT1(_0232_),
    .IN1(_1931_));
 MX2100 _5215_ (.S(hfn_buf_46_L0_net_0),
    .D0(\u_core.buf_rd_data[5] ),
    .OUT1(_1932_),
    .D1(\u_core.u_dsp_sequencer.x_e0[5] ));
 INVR00 _5216_ (.OUT1(_0233_),
    .IN1(_1932_));
 MX2100 _5217_ (.S(hfn_buf_46_L0_net_0),
    .D0(\u_core.buf_rd_data[6] ),
    .OUT1(_1933_),
    .D1(\u_core.u_dsp_sequencer.x_e0[6] ));
 INVR02 _5218_ (.OUT1(_0234_),
    .IN1(_1933_));
 MX2100 _5219_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[7] ),
    .OUT1(_1934_),
    .D1(\u_core.u_dsp_sequencer.x_e0[7] ));
 INVR02 _5220_ (.OUT1(_0235_),
    .IN1(_1934_));
 MX2100 _5221_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[8] ),
    .OUT1(_1935_),
    .D1(\u_core.u_dsp_sequencer.x_e0[8] ));
 INVR02 _5222_ (.OUT1(_0236_),
    .IN1(_1935_));
 MX2100 _5223_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[9] ),
    .OUT1(_1936_),
    .D1(\u_core.u_dsp_sequencer.x_e0[9] ));
 INVR02 _5224_ (.OUT1(_0237_),
    .IN1(_1936_));
 MX2100 _5225_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[10] ),
    .OUT1(_1937_),
    .D1(\u_core.u_dsp_sequencer.x_e0[10] ));
 INVR02 _5226_ (.OUT1(_0238_),
    .IN1(_1937_));
 MX2100 _5227_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[11] ),
    .OUT1(_1938_),
    .D1(\u_core.u_dsp_sequencer.x_e0[11] ));
 INVR02 _5228_ (.OUT1(_0239_),
    .IN1(_1938_));
 MX2100 _5229_ (.S(hfn_buf_46_L0_net_2),
    .D0(\u_core.buf_rd_data[12] ),
    .OUT1(_1939_),
    .D1(\u_core.u_dsp_sequencer.x_e0[12] ));
 INVR02 _5230_ (.OUT1(_0240_),
    .IN1(_1939_));
 MX2100 _5231_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[13] ),
    .OUT1(_1940_),
    .D1(\u_core.u_dsp_sequencer.x_e0[13] ));
 INVR02 _5232_ (.OUT1(_0241_),
    .IN1(_1940_));
 MX2100 _5233_ (.S(hfn_buf_46_L0_net_1),
    .D0(\u_core.buf_rd_data[14] ),
    .OUT1(_1941_),
    .D1(\u_core.u_dsp_sequencer.x_e0[14] ));
 INVR02 _5234_ (.OUT1(_0242_),
    .IN1(_1941_));
 MX2100 _5235_ (.S(hfn_buf_46_L0_net_0),
    .D0(\u_core.buf_rd_data[15] ),
    .OUT1(_1942_),
    .D1(\u_core.u_dsp_sequencer.x_e0[15] ));
 INVR02 _5236_ (.OUT1(_0243_),
    .IN1(_1942_));
 MX2100 _5237_ (.S(hfn_buf_46_L0_net_0),
    .D0(hfn_buf_67_L0_net_5),
    .OUT1(_1943_),
    .D1(\u_core.u_dsp_sequencer.x_e0[16] ));
 INVR02 _5238_ (.OUT1(_0244_),
    .IN1(_1943_));
 NND200 _5239_ (.OUT1(_1944_),
    .IN1(_1038_),
    .IN2(_0943_));
 MX2100 _5240_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[0] ),
    .OUT1(_1945_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[0] ));
 INVR02 _5241_ (.OUT1(_0245_),
    .IN1(_1945_));
 NOR300 _5242_ (.OUT1(_1946_),
    .IN1(_0683_),
    .IN2(hfn_buf_5_L0_net_1),
    .IN3(_1039_));
 NND300 _5243_ (.OUT1(_1947_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[1] ),
    .IN2(hfn_buf_6_L0_net_4),
    .IN3(_1038_));
 MX2100 _5244_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[1] ),
    .OUT1(_1948_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[1] ));
 INVR02 _5245_ (.OUT1(_0246_),
    .IN1(_1948_));
 MX2100 _5246_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[2] ),
    .OUT1(_1949_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[2] ));
 INVR02 _5247_ (.OUT1(_0247_),
    .IN1(_1949_));
 NND200 _5248_ (.OUT1(_1950_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[3] ),
    .IN2(hfn_buf_15_L0_net_1));
 MX2100 _5249_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[3] ),
    .OUT1(_1951_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[3] ));
 INVR02 _5250_ (.OUT1(_0248_),
    .IN1(_1951_));
 MX2100 _5251_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[4] ),
    .OUT1(_1952_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[4] ));
 INVR02 _5252_ (.OUT1(_0249_),
    .IN1(_1952_));
 NND200 _5253_ (.OUT1(_1953_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[5] ),
    .IN2(hfn_buf_15_L0_net_1));
 MX2100 _5254_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[5] ),
    .OUT1(_1954_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[5] ));
 INVR02 _5255_ (.OUT1(_0250_),
    .IN1(_1954_));
 MX2100 _5256_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[6] ),
    .OUT1(_1955_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[6] ));
 INVR02 _5257_ (.OUT1(_0251_),
    .IN1(_1955_));
 NND200 _5258_ (.OUT1(_1956_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[7] ),
    .IN2(hfn_buf_15_L0_net_3));
 MX2100 _5259_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[7] ),
    .OUT1(_1957_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[7] ));
 INVR02 _5260_ (.OUT1(_0252_),
    .IN1(_1957_));
 MX2100 _5261_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[8] ),
    .OUT1(_1958_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[8] ));
 INVR02 _5262_ (.OUT1(_0253_),
    .IN1(_1958_));
 MX2100 _5263_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[9] ),
    .OUT1(_1959_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[9] ));
 INVR02 _5264_ (.OUT1(_0254_),
    .IN1(_1959_));
 NND200 _5265_ (.OUT1(_1960_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[10] ),
    .IN2(hfn_buf_15_L0_net_3));
 MX2100 _5266_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[10] ),
    .OUT1(_1961_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[10] ));
 INVR02 _5267_ (.OUT1(_0255_),
    .IN1(_1961_));
 NND200 _5268_ (.OUT1(_1962_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[11] ),
    .IN2(hfn_buf_15_L0_net_3));
 MX2100 _5269_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[11] ),
    .OUT1(_1963_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[11] ));
 INVR02 _5270_ (.OUT1(_0256_),
    .IN1(_1963_));
 NND200 _5271_ (.OUT1(_1964_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[12] ),
    .IN2(hfn_buf_15_L0_net_4));
 MX2100 _5272_ (.S(hfn_buf_47_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.x_e0[12] ),
    .OUT1(_1965_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[12] ));
 INVR02 _5273_ (.OUT1(_0257_),
    .IN1(_1965_));
 MX2100 _5274_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[13] ),
    .OUT1(_1966_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[13] ));
 INVR02 _5275_ (.OUT1(_0258_),
    .IN1(_1966_));
 NND200 _5276_ (.OUT1(_1967_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[14] ),
    .IN2(hfn_buf_15_L0_net_3));
 MX2100 _5277_ (.S(hfn_buf_47_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[14] ),
    .OUT1(_1968_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[14] ));
 INVR02 _5278_ (.OUT1(_0259_),
    .IN1(_1968_));
 MX2100 _5279_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[15] ),
    .OUT1(_1969_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[15] ));
 INVR02 _5280_ (.OUT1(_0260_),
    .IN1(_1969_));
 MX2100 _5281_ (.S(hfn_buf_47_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[16] ),
    .OUT1(_1970_),
    .D1(\u_core.u_dsp_sequencer.x_e_save[16] ));
 INVR02 _5282_ (.OUT1(_0261_),
    .IN1(_1970_));
 NND200 _5283_ (.OUT1(_1971_),
    .IN1(_0943_),
    .IN2(_1024_));
 MX2100 _5284_ (.S(hfn_buf_48_L0_net_0),
    .D0(hfn_buf_66_L0_net_1),
    .OUT1(_1972_),
    .D1(\u_core.u_dsp_sequencer.x_odd[0] ));
 INVR00 _5285_ (.OUT1(_0262_),
    .IN1(_1972_));
 MX2100 _5286_ (.S(hfn_buf_48_L0_net_0),
    .D0(hfn_buf_68_L0_net_1),
    .OUT1(_1973_),
    .D1(\u_core.u_dsp_sequencer.x_odd[1] ));
 INVR00 _5287_ (.OUT1(_0263_),
    .IN1(_1973_));
 MX2100 _5288_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[2] ),
    .OUT1(_1974_),
    .D1(\u_core.u_dsp_sequencer.x_odd[2] ));
 INVR00 _5289_ (.OUT1(_0264_),
    .IN1(_1974_));
 MX2100 _5290_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[3] ),
    .OUT1(_1975_),
    .D1(\u_core.u_dsp_sequencer.x_odd[3] ));
 INVR00 _5291_ (.OUT1(_0265_),
    .IN1(_1975_));
 MX2100 _5292_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[4] ),
    .OUT1(_1976_),
    .D1(\u_core.u_dsp_sequencer.x_odd[4] ));
 INVR00 _5293_ (.OUT1(_0266_),
    .IN1(_1976_));
 MX2100 _5294_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[5] ),
    .OUT1(_1977_),
    .D1(\u_core.u_dsp_sequencer.x_odd[5] ));
 INVR00 _5295_ (.OUT1(_0267_),
    .IN1(_1977_));
 MX2100 _5296_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[6] ),
    .OUT1(_1978_),
    .D1(\u_core.u_dsp_sequencer.x_odd[6] ));
 INVR00 _5297_ (.OUT1(_0268_),
    .IN1(_1978_));
 MX2100 _5298_ (.S(hfn_buf_48_L0_net_0),
    .D0(\u_core.buf_rd_data[7] ),
    .OUT1(_1979_),
    .D1(\u_core.u_dsp_sequencer.x_odd[7] ));
 INVR00 _5299_ (.OUT1(_0269_),
    .IN1(_1979_));
 MX2100 _5300_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[8] ),
    .OUT1(_1980_),
    .D1(\u_core.u_dsp_sequencer.x_odd[8] ));
 INVR00 _5301_ (.OUT1(_0270_),
    .IN1(_1980_));
 MX2100 _5302_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[9] ),
    .OUT1(_1981_),
    .D1(\u_core.u_dsp_sequencer.x_odd[9] ));
 INVR00 _5303_ (.OUT1(_0271_),
    .IN1(_1981_));
 MX2100 _5304_ (.S(hfn_buf_48_L0_net_2),
    .D0(\u_core.buf_rd_data[10] ),
    .OUT1(_1982_),
    .D1(\u_core.u_dsp_sequencer.x_odd[10] ));
 INVR00 _5305_ (.OUT1(_0272_),
    .IN1(_1982_));
 MX2100 _5306_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[11] ),
    .OUT1(_1983_),
    .D1(\u_core.u_dsp_sequencer.x_odd[11] ));
 INVR00 _5307_ (.OUT1(_0273_),
    .IN1(_1983_));
 MX2100 _5308_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[12] ),
    .OUT1(_1984_),
    .D1(\u_core.u_dsp_sequencer.x_odd[12] ));
 INVR00 _5309_ (.OUT1(_0274_),
    .IN1(_1984_));
 MX2100 _5310_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[13] ),
    .OUT1(_1985_),
    .D1(\u_core.u_dsp_sequencer.x_odd[13] ));
 INVR00 _5311_ (.OUT1(_0275_),
    .IN1(_1985_));
 MX2100 _5312_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[14] ),
    .OUT1(_1986_),
    .D1(\u_core.u_dsp_sequencer.x_odd[14] ));
 INVR00 _5313_ (.OUT1(_0276_),
    .IN1(_1986_));
 MX2100 _5314_ (.S(hfn_buf_48_L0_net_1),
    .D0(\u_core.buf_rd_data[15] ),
    .OUT1(_1987_),
    .D1(\u_core.u_dsp_sequencer.x_odd[15] ));
 INVR00 _5315_ (.OUT1(_0277_),
    .IN1(_1987_));
 MX2100 _5316_ (.S(hfn_buf_48_L0_net_1),
    .D0(hfn_buf_67_L0_net_5),
    .OUT1(_1988_),
    .D1(\u_core.u_dsp_sequencer.x_odd[16] ));
 INVR00 _5317_ (.OUT1(_0278_),
    .IN1(_1988_));
 OR2100 _5318_ (.OUT1(_1989_),
    .IN1(_0854_),
    .IN2(_1024_));
 AND400 _5319_ (.OUT1(_1990_),
    .IN1(_0856_),
    .IN2(_0887_),
    .IN3(_1757_),
    .IN4(_1989_));
 NOR200 _5320_ (.OUT1(_1991_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.d_prev[0] ));
 MX2100 _5321_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.pred_out[0] ),
    .OUT1(_1992_),
    .D1(hfn_buf_66_L0_net_0));
 ADNR00 _5322_ (.OUT1(_0279_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(_1992_),
    .IN3(_1991_));
 NOR200 _5323_ (.OUT1(_1993_),
    .IN1(hfn_buf_49_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.d_prev[1] ));
 MX2100 _5324_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[1] ),
    .OUT1(_1994_),
    .D1(hfn_buf_68_L0_net_0));
 ADNR00 _5325_ (.OUT1(_0280_),
    .IN1(hfn_buf_49_L0_net_2),
    .IN2(_1994_),
    .IN3(_1993_));
 NOR200 _5326_ (.OUT1(_1995_),
    .IN1(hfn_buf_49_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.d_prev[2] ));
 MX2100 _5327_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[2] ),
    .OUT1(_1996_),
    .D1(\u_core.buf_rd_data[2] ));
 ADNR00 _5328_ (.OUT1(_0281_),
    .IN1(hfn_buf_49_L0_net_2),
    .IN2(_1996_),
    .IN3(_1995_));
 NOR200 _5329_ (.OUT1(_1997_),
    .IN1(hfn_buf_49_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.d_prev[3] ));
 MX2100 _5330_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.pred_out[3] ),
    .OUT1(_1998_),
    .D1(\u_core.buf_rd_data[3] ));
 ADNR00 _5331_ (.OUT1(_0282_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(_1998_),
    .IN3(_1997_));
 NOR200 _5332_ (.OUT1(_1999_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.d_prev[4] ));
 MX2100 _5333_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.pred_out[4] ),
    .OUT1(_2000_),
    .D1(\u_core.buf_rd_data[4] ));
 ADNR00 _5334_ (.OUT1(_0283_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(_2000_),
    .IN3(_1999_));
 MX2100 _5335_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.pred_out[5] ),
    .OUT1(_2001_),
    .D1(\u_core.buf_rd_data[5] ));
 MX2100 _5336_ (.S(hfn_buf_49_L0_net_1),
    .D0(_0658_),
    .OUT1(_0284_),
    .D1(_2001_));
 NOR200 _5337_ (.OUT1(_2002_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.d_prev[6] ));
 MX2100 _5338_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.pred_out[6] ),
    .OUT1(_2003_),
    .D1(\u_core.buf_rd_data[6] ));
 ADNR00 _5339_ (.OUT1(_0285_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(_2003_),
    .IN3(_2002_));
 MX2100 _5340_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[7] ),
    .OUT1(_2004_),
    .D1(\u_core.buf_rd_data[7] ));
 MX2100 _5341_ (.S(hfn_buf_49_L0_net_1),
    .D0(_0663_),
    .OUT1(_0286_),
    .D1(_2004_));
 NOR200 _5342_ (.OUT1(_2005_),
    .IN1(hfn_buf_49_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.d_prev[8] ));
 MX2100 _5343_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.pred_out[8] ),
    .OUT1(_2006_),
    .D1(\u_core.buf_rd_data[8] ));
 ADNR00 _5344_ (.OUT1(_0287_),
    .IN1(hfn_buf_49_L0_net_0),
    .IN2(_2006_),
    .IN3(_2005_));
 MX2100 _5345_ (.S(hfn_buf_7_L0_net_5),
    .D0(\u_core.u_dsp_sequencer.pred_out[9] ),
    .OUT1(_2007_),
    .D1(\u_core.buf_rd_data[9] ));
 MX2100 _5346_ (.S(hfn_buf_49_L0_net_2),
    .D0(_0668_),
    .OUT1(_0288_),
    .D1(_2007_));
 MX2100 _5347_ (.S(hfn_buf_7_L0_net_5),
    .D0(\u_core.u_dsp_sequencer.pred_out[10] ),
    .OUT1(_2008_),
    .D1(\u_core.buf_rd_data[10] ));
 MX2100 _5348_ (.S(hfn_buf_49_L0_net_3),
    .D0(_0670_),
    .OUT1(_0289_),
    .D1(_2008_));
 MX2100 _5349_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[11] ),
    .OUT1(_2009_),
    .D1(\u_core.buf_rd_data[11] ));
 MX2100 _5350_ (.S(hfn_buf_49_L0_net_1),
    .D0(_0672_),
    .OUT1(_0290_),
    .D1(_2009_));
 NOR200 _5351_ (.OUT1(_2010_),
    .IN1(hfn_buf_49_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.d_prev[12] ));
 MX2100 _5352_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.pred_out[12] ),
    .OUT1(_2011_),
    .D1(\u_core.buf_rd_data[12] ));
 ADNR00 _5353_ (.OUT1(_0291_),
    .IN1(hfn_buf_49_L0_net_1),
    .IN2(_2011_),
    .IN3(_2010_));
 MX2100 _5354_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[13] ),
    .OUT1(_2012_),
    .D1(\u_core.buf_rd_data[13] ));
 MX2100 _5355_ (.S(hfn_buf_49_L0_net_2),
    .D0(_0675_),
    .OUT1(_0292_),
    .D1(_2012_));
 NOR200 _5356_ (.OUT1(_2013_),
    .IN1(hfn_buf_49_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.d_prev[14] ));
 MX2100 _5357_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.pred_out[14] ),
    .OUT1(_2014_),
    .D1(\u_core.buf_rd_data[14] ));
 ADNR00 _5358_ (.OUT1(_0293_),
    .IN1(hfn_buf_49_L0_net_1),
    .IN2(_2014_),
    .IN3(_2013_));
 MX2100 _5359_ (.S(hfn_buf_7_L0_net_4),
    .D0(\u_core.u_dsp_sequencer.pred_out[15] ),
    .OUT1(_2015_),
    .D1(\u_core.buf_rd_data[15] ));
 MX2100 _5360_ (.S(hfn_buf_49_L0_net_2),
    .D0(_0678_),
    .OUT1(_0294_),
    .D1(_2015_));
 NOR200 _5361_ (.OUT1(_2016_),
    .IN1(hfn_buf_49_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.d_prev[16] ));
 MX2100 _5362_ (.S(hfn_buf_7_L0_net_5),
    .D0(\u_core.u_dsp_sequencer.pred_out[16] ),
    .OUT1(_2017_),
    .D1(hfn_buf_67_L0_net_5));
 ADNR00 _5363_ (.OUT1(_0295_),
    .IN1(hfn_buf_49_L0_net_3),
    .IN2(_2017_),
    .IN3(_2016_));
 MX2100 _5364_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ),
    .OUT1(_2018_),
    .D1(\u_core.u_dsp_sequencer.pred_out[0] ));
 NOR200 _5365_ (.OUT1(_2019_),
    .IN1(_1062_),
    .IN2(_1882_));
 OR3100 _5366_ (.OUT1(_2020_),
    .IN1(_0610_),
    .IN2(_0089_),
    .IN3(_1045_));
 NND400 _5367_ (.OUT1(_2021_),
    .IN1(_0092_),
    .IN2(_0720_),
    .IN3(_1047_),
    .IN4(_2020_));
 OAI400 _5368_ (.OUT1(_2022_),
    .IN1(_1062_),
    .IN2(_1887_),
    .IN3(_2019_),
    .IN4(_2021_));
 NND300 _5369_ (.OUT1(_2023_),
    .IN1(_0090_),
    .IN2(_0725_),
    .IN3(_2022_));
 NND200 _5370_ (.OUT1(_2024_),
    .IN1(hfn_buf_7_L0_net_1),
    .IN2(_2023_));
 AND500 _5371_ (.OUT1(_2025_),
    .IN1(_0721_),
    .IN2(_0950_),
    .IN3(_0971_),
    .IN4(_1049_),
    .IN5(_1053_));
 NOR200 _5372_ (.OUT1(_2026_),
    .IN1(hfn_buf_5_L0_net_0),
    .IN2(_2025_));
 ORND00 _5373_ (.OUT1(_2027_),
    .IN1(_0993_),
    .IN2(_0995_),
    .IN3(_2026_));
 NND400 _5374_ (.OUT1(_2028_),
    .IN1(_0856_),
    .IN2(_2024_),
    .IN3(_0887_),
    .IN4(_2027_));
 NND200 _5375_ (.OUT1(_2029_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[0] ));
 ORND00 _5376_ (.OUT1(_0296_),
    .IN1(_2018_),
    .IN2(hfn_buf_50_L0_net_3),
    .IN3(_2029_));
 MX2100 _5377_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ),
    .OUT1(_2030_),
    .D1(\u_core.u_dsp_sequencer.pred_out[1] ));
 NND200 _5378_ (.OUT1(_2031_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[1] ));
 ORND00 _5379_ (.OUT1(_0297_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(_2030_),
    .IN3(_2031_));
 MX2100 _5380_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .OUT1(_2032_),
    .D1(\u_core.u_dsp_sequencer.pred_out[2] ));
 NND200 _5381_ (.OUT1(_2033_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[2] ));
 ORND00 _5382_ (.OUT1(_0298_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(_2032_),
    .IN3(_2033_));
 MX2100 _5383_ (.S(hfn_buf_7_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .OUT1(_2034_),
    .D1(\u_core.u_dsp_sequencer.pred_out[3] ));
 NND200 _5384_ (.OUT1(_2035_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[3] ));
 ORND00 _5385_ (.OUT1(_0299_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(_2034_),
    .IN3(_2035_));
 MX2100 _5386_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .OUT1(_2036_),
    .D1(\u_core.u_dsp_sequencer.pred_out[4] ));
 NND200 _5387_ (.OUT1(_2037_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[4] ));
 ORND00 _5388_ (.OUT1(_0300_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(_2036_),
    .IN3(_2037_));
 MX2100 _5389_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .OUT1(_2038_),
    .D1(\u_core.u_dsp_sequencer.pred_out[5] ));
 NND200 _5390_ (.OUT1(_2039_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[5] ));
 ORND00 _5391_ (.OUT1(_0301_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(_2038_),
    .IN3(_2039_));
 MX2100 _5392_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .OUT1(_2040_),
    .D1(\u_core.u_dsp_sequencer.pred_out[6] ));
 NND200 _5393_ (.OUT1(_2041_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[6] ));
 ORND00 _5394_ (.OUT1(_0302_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(_2040_),
    .IN3(_2041_));
 MX2100 _5395_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .OUT1(_2042_),
    .D1(\u_core.u_dsp_sequencer.pred_out[7] ));
 NND200 _5396_ (.OUT1(_2043_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[7] ));
 ORND00 _5397_ (.OUT1(_0303_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(_2042_),
    .IN3(_2043_));
 MX2100 _5398_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .OUT1(_2044_),
    .D1(\u_core.u_dsp_sequencer.pred_out[8] ));
 NND200 _5399_ (.OUT1(_2045_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[8] ));
 ORND00 _5400_ (.OUT1(_0304_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(_2044_),
    .IN3(_2045_));
 MX2100 _5401_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .OUT1(_2046_),
    .D1(\u_core.u_dsp_sequencer.pred_out[9] ));
 NND200 _5402_ (.OUT1(_2047_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg[9] ),
    .IN2(hfn_buf_50_L0_net_1));
 ORND00 _5403_ (.OUT1(_0305_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(_2046_),
    .IN3(_2047_));
 MX2100 _5404_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .OUT1(_2048_),
    .D1(\u_core.u_dsp_sequencer.pred_out[10] ));
 NND200 _5405_ (.OUT1(_2049_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[10] ));
 ORND00 _5406_ (.OUT1(_0306_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(_2048_),
    .IN3(_2049_));
 MX2100 _5407_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .OUT1(_2050_),
    .D1(\u_core.u_dsp_sequencer.pred_out[11] ));
 NND200 _5408_ (.OUT1(_2051_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[11] ));
 ORND00 _5409_ (.OUT1(_0307_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(_2050_),
    .IN3(_2051_));
 MX2100 _5410_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .OUT1(_2052_),
    .D1(\u_core.u_dsp_sequencer.pred_out[12] ));
 NND200 _5411_ (.OUT1(_2053_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[12] ));
 ORND00 _5412_ (.OUT1(_0308_),
    .IN1(hfn_buf_50_L0_net_4),
    .IN2(_2052_),
    .IN3(_2053_));
 MX2100 _5413_ (.S(hfn_buf_7_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .OUT1(_2054_),
    .D1(\u_core.u_dsp_sequencer.pred_out[13] ));
 NND200 _5414_ (.OUT1(_2055_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[13] ));
 ORND00 _5415_ (.OUT1(_0309_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(_2054_),
    .IN3(_2055_));
 MX2100 _5416_ (.S(hfn_buf_7_L0_net_3),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .OUT1(_2056_),
    .D1(\u_core.u_dsp_sequencer.pred_out[14] ));
 NND200 _5417_ (.OUT1(_2057_),
    .IN1(hfn_buf_50_L0_net_3),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[14] ));
 ORND00 _5418_ (.OUT1(_0310_),
    .IN1(hfn_buf_50_L0_net_4),
    .IN2(_2056_),
    .IN3(_2057_));
 MX2100 _5419_ (.S(hfn_buf_7_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .OUT1(_2058_),
    .D1(\u_core.u_dsp_sequencer.pred_out[15] ));
 NND200 _5420_ (.OUT1(_2059_),
    .IN1(hfn_buf_50_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[15] ));
 ORND00 _5421_ (.OUT1(_0311_),
    .IN1(hfn_buf_50_L0_net_2),
    .IN2(_2058_),
    .IN3(_2059_));
 MX2100 _5422_ (.S(hfn_buf_7_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ),
    .OUT1(_2060_),
    .D1(\u_core.u_dsp_sequencer.pred_out[16] ));
 NND200 _5423_ (.OUT1(_2061_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.hold_reg[16] ));
 ORND00 _5424_ (.OUT1(_0312_),
    .IN1(hfn_buf_50_L0_net_0),
    .IN2(_2060_),
    .IN3(_2061_));
 OR2100 _5425_ (.OUT1(_2062_),
    .IN1(_0941_),
    .IN2(_1016_));
 MX2100 _5426_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ),
    .OUT1(_2063_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[0] ));
 INVR02 _5427_ (.OUT1(_0313_),
    .IN1(_2063_));
 MX2100 _5428_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ),
    .OUT1(_2064_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[1] ));
 INVR02 _5429_ (.OUT1(_0314_),
    .IN1(_2064_));
 MX2100 _5430_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .OUT1(_2065_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[2] ));
 INVR02 _5431_ (.OUT1(_0315_),
    .IN1(_2065_));
 MX2100 _5432_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .OUT1(_2066_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[3] ));
 INVR02 _5433_ (.OUT1(_0316_),
    .IN1(_2066_));
 MX2100 _5434_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .OUT1(_2067_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[4] ));
 INVR02 _5435_ (.OUT1(_0317_),
    .IN1(_2067_));
 MX2100 _5436_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .OUT1(_2068_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[5] ));
 INVR02 _5437_ (.OUT1(_0318_),
    .IN1(_2068_));
 MX2100 _5438_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .OUT1(_2069_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[6] ));
 INVR02 _5439_ (.OUT1(_0319_),
    .IN1(_2069_));
 MX2100 _5440_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .OUT1(_2070_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[7] ));
 INVR02 _5441_ (.OUT1(_0320_),
    .IN1(_2070_));
 MX2100 _5442_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .OUT1(_2071_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[8] ));
 INVR02 _5443_ (.OUT1(_0321_),
    .IN1(_2071_));
 MX2100 _5444_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .OUT1(_2072_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[9] ));
 INVR02 _5445_ (.OUT1(_0322_),
    .IN1(_2072_));
 MX2100 _5446_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .OUT1(_2073_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[10] ));
 INVR02 _5447_ (.OUT1(_0323_),
    .IN1(_2073_));
 MX2100 _5448_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .OUT1(_2074_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[11] ));
 INVR02 _5449_ (.OUT1(_0324_),
    .IN1(_2074_));
 MX2100 _5450_ (.S(hfn_buf_51_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .OUT1(_2075_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[12] ));
 INVR02 _5451_ (.OUT1(_0325_),
    .IN1(_2075_));
 MX2100 _5452_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .OUT1(_2076_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[13] ));
 INVR02 _5453_ (.OUT1(_0326_),
    .IN1(_2076_));
 MX2100 _5454_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .OUT1(_2077_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[14] ));
 INVR02 _5455_ (.OUT1(_0327_),
    .IN1(_2077_));
 MX2100 _5456_ (.S(hfn_buf_51_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .OUT1(_2078_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[15] ));
 INVR02 _5457_ (.OUT1(_0328_),
    .IN1(_2078_));
 MX2100 _5458_ (.S(hfn_buf_51_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ),
    .OUT1(_2079_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[16] ));
 INVR02 _5459_ (.OUT1(_0329_),
    .IN1(_2079_));
 NOR200 _5460_ (.OUT1(_2080_),
    .IN1(hfn_buf_87_L0_net_1),
    .IN2(_0730_));
 NOR400 _5461_ (.OUT1(_2081_),
    .IN1(_0090_),
    .IN2(_2080_),
    .IN3(_1924_),
    .IN4(_0941_));
 MX2100 _5462_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[0] ),
    .OUT1(_2082_),
    .D1(hfn_buf_66_L0_net_1));
 INVR02 _5463_ (.OUT1(_0330_),
    .IN1(_2082_));
 MX2100 _5464_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[1] ),
    .OUT1(_2083_),
    .D1(hfn_buf_68_L0_net_1));
 INVR02 _5465_ (.OUT1(_0331_),
    .IN1(_2083_));
 MX2100 _5466_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[2] ),
    .OUT1(_2084_),
    .D1(\u_core.buf_rd_data[2] ));
 INVR02 _5467_ (.OUT1(_0332_),
    .IN1(_2084_));
 MX2100 _5468_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[3] ),
    .OUT1(_2085_),
    .D1(\u_core.buf_rd_data[3] ));
 INVR02 _5469_ (.OUT1(_0333_),
    .IN1(_2085_));
 MX2100 _5470_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[4] ),
    .OUT1(_2086_),
    .D1(\u_core.buf_rd_data[4] ));
 INVR02 _5471_ (.OUT1(_0334_),
    .IN1(_2086_));
 MX2100 _5472_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[5] ),
    .OUT1(_2087_),
    .D1(\u_core.buf_rd_data[5] ));
 INVR02 _5473_ (.OUT1(_0335_),
    .IN1(_2087_));
 MX2100 _5474_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[6] ),
    .OUT1(_2088_),
    .D1(\u_core.buf_rd_data[6] ));
 INVR02 _5475_ (.OUT1(_0336_),
    .IN1(_2088_));
 MX2100 _5476_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[7] ),
    .OUT1(_2089_),
    .D1(\u_core.buf_rd_data[7] ));
 INVR02 _5477_ (.OUT1(_0337_),
    .IN1(_2089_));
 MX2100 _5478_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[8] ),
    .OUT1(_2090_),
    .D1(\u_core.buf_rd_data[8] ));
 INVR02 _5479_ (.OUT1(_0338_),
    .IN1(_2090_));
 MX2100 _5480_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[9] ),
    .OUT1(_2091_),
    .D1(\u_core.buf_rd_data[9] ));
 INVR02 _5481_ (.OUT1(_0339_),
    .IN1(_2091_));
 MX2100 _5482_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[10] ),
    .OUT1(_2092_),
    .D1(\u_core.buf_rd_data[10] ));
 INVR02 _5483_ (.OUT1(_0340_),
    .IN1(_2092_));
 MX2100 _5484_ (.S(hfn_buf_52_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.s_reg[11] ),
    .OUT1(_2093_),
    .D1(\u_core.buf_rd_data[11] ));
 INVR02 _5485_ (.OUT1(_0341_),
    .IN1(_2093_));
 MX2100 _5486_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[12] ),
    .OUT1(_2094_),
    .D1(\u_core.buf_rd_data[12] ));
 INVR02 _5487_ (.OUT1(_0342_),
    .IN1(_2094_));
 MX2100 _5488_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[13] ),
    .OUT1(_2095_),
    .D1(\u_core.buf_rd_data[13] ));
 INVR02 _5489_ (.OUT1(_0343_),
    .IN1(_2095_));
 MX2100 _5490_ (.S(hfn_buf_52_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.s_reg[14] ),
    .OUT1(_2096_),
    .D1(\u_core.buf_rd_data[14] ));
 INVR02 _5491_ (.OUT1(_0344_),
    .IN1(_2096_));
 MX2100 _5492_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[15] ),
    .OUT1(_2097_),
    .D1(\u_core.buf_rd_data[15] ));
 INVR02 _5493_ (.OUT1(_0345_),
    .IN1(_2097_));
 MX2100 _5494_ (.S(hfn_buf_52_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.s_reg[16] ),
    .OUT1(_2098_),
    .D1(hfn_buf_67_L0_net_5));
 INVR02 _5495_ (.OUT1(_0346_),
    .IN1(_2098_));
 NND200 _5496_ (.OUT1(_2099_),
    .IN1(_1024_),
    .IN2(_0940_));
 MX2100 _5497_ (.S(hfn_buf_53_L0_net_0),
    .D0(hfn_buf_66_L0_net_1),
    .OUT1(_2100_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[0] ));
 INVR02 _5498_ (.OUT1(_0347_),
    .IN1(_2100_));
 MX2100 _5499_ (.S(hfn_buf_53_L0_net_0),
    .D0(hfn_buf_68_L0_net_0),
    .OUT1(_2101_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[1] ));
 INVR02 _5500_ (.OUT1(_0348_),
    .IN1(_2101_));
 MX2100 _5501_ (.S(hfn_buf_53_L0_net_0),
    .D0(\u_core.buf_rd_data[2] ),
    .OUT1(_2102_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[2] ));
 INVR02 _5502_ (.OUT1(_0349_),
    .IN1(_2102_));
 MX2100 _5503_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[3] ),
    .OUT1(_2103_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[3] ));
 INVR02 _5504_ (.OUT1(_0350_),
    .IN1(_2103_));
 MX2100 _5505_ (.S(hfn_buf_53_L0_net_0),
    .D0(\u_core.buf_rd_data[4] ),
    .OUT1(_2104_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[4] ));
 INVR02 _5506_ (.OUT1(_0351_),
    .IN1(_2104_));
 MX2100 _5507_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[5] ),
    .OUT1(_2105_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[5] ));
 INVR02 _5508_ (.OUT1(_0352_),
    .IN1(_2105_));
 MX2100 _5509_ (.S(hfn_buf_53_L0_net_0),
    .D0(\u_core.buf_rd_data[6] ),
    .OUT1(_2106_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[6] ));
 INVR02 _5510_ (.OUT1(_0353_),
    .IN1(_2106_));
 MX2100 _5511_ (.S(hfn_buf_53_L0_net_0),
    .D0(\u_core.buf_rd_data[7] ),
    .OUT1(_2107_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[7] ));
 INVR02 _5512_ (.OUT1(_0354_),
    .IN1(_2107_));
 MX2100 _5513_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[8] ),
    .OUT1(_2108_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[8] ));
 INVR02 _5514_ (.OUT1(_0355_),
    .IN1(_2108_));
 MX2100 _5515_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[9] ),
    .OUT1(_2109_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[9] ));
 INVR02 _5516_ (.OUT1(_0356_),
    .IN1(_2109_));
 MX2100 _5517_ (.S(hfn_buf_53_L0_net_2),
    .D0(\u_core.buf_rd_data[10] ),
    .OUT1(_2110_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[10] ));
 INVR02 _5518_ (.OUT1(_0357_),
    .IN1(_2110_));
 MX2100 _5519_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[11] ),
    .OUT1(_2111_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[11] ));
 INVR02 _5520_ (.OUT1(_0358_),
    .IN1(_2111_));
 MX2100 _5521_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[12] ),
    .OUT1(_2112_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[12] ));
 INVR02 _5522_ (.OUT1(_0359_),
    .IN1(_2112_));
 MX2100 _5523_ (.S(hfn_buf_53_L0_net_2),
    .D0(\u_core.buf_rd_data[13] ),
    .OUT1(_2113_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[13] ));
 INVR02 _5524_ (.OUT1(_0360_),
    .IN1(_2113_));
 MX2100 _5525_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[14] ),
    .OUT1(_2114_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[14] ));
 INVR02 _5526_ (.OUT1(_0361_),
    .IN1(_2114_));
 MX2100 _5527_ (.S(hfn_buf_53_L0_net_1),
    .D0(\u_core.buf_rd_data[15] ),
    .OUT1(_2115_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[15] ));
 INVR02 _5528_ (.OUT1(_0362_),
    .IN1(_2115_));
 MX2100 _5529_ (.S(hfn_buf_53_L0_net_0),
    .D0(hfn_buf_67_L0_net_5),
    .OUT1(_2116_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[16] ));
 INVR02 _5530_ (.OUT1(_0363_),
    .IN1(_2116_));
 ORND00 _5531_ (.OUT1(_2117_),
    .IN1(_0941_),
    .IN2(_1014_),
    .IN3(hfn_buf_53_L0_net_0));
 MX2100 _5532_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[0] ),
    .OUT1(_2118_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[0] ));
 INVR02 _5533_ (.OUT1(_0364_),
    .IN1(_2118_));
 MX2100 _5534_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[1] ),
    .OUT1(_2119_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[1] ));
 INVR02 _5535_ (.OUT1(_0365_),
    .IN1(_2119_));
 MX2100 _5536_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[2] ),
    .OUT1(_2120_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[2] ));
 INVR02 _5537_ (.OUT1(_0366_),
    .IN1(_2120_));
 MX2100 _5538_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[3] ),
    .OUT1(_2121_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[3] ));
 INVR02 _5539_ (.OUT1(_0367_),
    .IN1(_2121_));
 MX2100 _5540_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[4] ),
    .OUT1(_2122_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[4] ));
 INVR02 _5541_ (.OUT1(_0368_),
    .IN1(_2122_));
 MX2100 _5542_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[5] ),
    .OUT1(_2123_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[5] ));
 INVR02 _5543_ (.OUT1(_0369_),
    .IN1(_2123_));
 MX2100 _5544_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[6] ),
    .OUT1(_2124_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[6] ));
 INVR02 _5545_ (.OUT1(_0370_),
    .IN1(_2124_));
 MX2100 _5546_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[7] ),
    .OUT1(_2125_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[7] ));
 INVR02 _5547_ (.OUT1(_0371_),
    .IN1(_2125_));
 MX2100 _5548_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[8] ),
    .OUT1(_2126_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[8] ));
 INVR02 _5549_ (.OUT1(_0372_),
    .IN1(_2126_));
 MX2100 _5550_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[9] ),
    .OUT1(_2127_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[9] ));
 INVR02 _5551_ (.OUT1(_0373_),
    .IN1(_2127_));
 MX2100 _5552_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[10] ),
    .OUT1(_2128_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[10] ));
 INVR02 _5553_ (.OUT1(_0374_),
    .IN1(_2128_));
 MX2100 _5554_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[11] ),
    .OUT1(_2129_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[11] ));
 INVR02 _5555_ (.OUT1(_0375_),
    .IN1(_2129_));
 MX2100 _5556_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[12] ),
    .OUT1(_2130_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[12] ));
 INVR02 _5557_ (.OUT1(_0376_),
    .IN1(_2130_));
 MX2100 _5558_ (.S(hfn_buf_54_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[13] ),
    .OUT1(_2131_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[13] ));
 INVR02 _5559_ (.OUT1(_0377_),
    .IN1(_2131_));
 MX2100 _5560_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[14] ),
    .OUT1(_2132_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[14] ));
 INVR02 _5561_ (.OUT1(_0378_),
    .IN1(_2132_));
 MX2100 _5562_ (.S(hfn_buf_54_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[15] ),
    .OUT1(_2133_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[15] ));
 INVR02 _5563_ (.OUT1(_0379_),
    .IN1(_2133_));
 MX2100 _5564_ (.S(hfn_buf_54_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_pipe1[16] ),
    .OUT1(_2134_),
    .D1(\u_core.u_dsp_sequencer.d_pipe0[16] ));
 INVR02 _5565_ (.OUT1(_0380_),
    .IN1(_2134_));
 OR3100 _5566_ (.OUT1(_2135_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[2] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ));
 OR2100 _5567_ (.OUT1(_2136_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[3] ),
    .IN2(_2135_));
 OR2100 _5568_ (.OUT1(_2137_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[4] ),
    .IN2(_2136_));
 OR2100 _5569_ (.OUT1(_2138_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[5] ),
    .IN2(_2137_));
 OR2100 _5570_ (.OUT1(_2139_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[6] ),
    .IN2(_2138_));
 NOR200 _5571_ (.OUT1(_2140_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ),
    .IN2(_2139_));
 NOR400 _5572_ (.OUT1(_2141_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[9] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[8] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ),
    .IN4(_2139_));
 NND200 _5573_ (.OUT1(_2142_),
    .IN1(_0689_),
    .IN2(_2141_));
 NOR200 _5574_ (.OUT1(_2143_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[11] ),
    .IN2(_2142_));
 NND200 _5575_ (.OUT1(_2144_),
    .IN1(_0688_),
    .IN2(_2143_));
 OR2100 _5576_ (.OUT1(_2145_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[13] ),
    .IN2(_2144_));
 OR2100 _5577_ (.OUT1(_2146_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[14] ),
    .IN2(_2145_));
 AND200 _5578_ (.OUT1(_2147_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[15] ),
    .IN2(_2146_));
 NOR200 _5579_ (.OUT1(_2148_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[15] ),
    .IN2(_2146_));
 OR2100 _5580_ (.OUT1(_2149_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .IN2(_2148_));
 OAI400 _5581_ (.OUT1(_2150_),
    .IN1(hfn_buf_2_L0_net_0),
    .IN2(_0094_),
    .IN3(_2147_),
    .IN4(_2149_));
 INVR00 _5582_ (.OUT1(_2151_),
    .IN1(_2150_));
 NND200 _5583_ (.OUT1(_2152_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ),
    .IN2(_2151_));
 AND200 _5584_ (.OUT1(_2153_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[14] ),
    .IN2(_2145_));
 NND200 _5585_ (.OUT1(_2154_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_2146_));
 OAI400 _5586_ (.OUT1(_2155_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_0095_),
    .IN3(_2153_),
    .IN4(_2154_));
 NOR200 _5587_ (.OUT1(_2156_),
    .IN1(_0693_),
    .IN2(_2155_));
 XNR200 _5588_ (.OUT1(_2157_),
    .IN1(_0693_),
    .IN2(_2155_));
 INVR00 _5589_ (.OUT1(_2158_),
    .IN1(_2157_));
 NOR200 _5590_ (.OUT1(_2159_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_0096_));
 NND200 _5591_ (.OUT1(_2160_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[13] ),
    .IN2(_2144_));
 AND200 _5592_ (.OUT1(_2161_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_2145_));
 ADNR00 _5593_ (.OUT1(_2162_),
    .IN1(_2160_),
    .IN2(_2161_),
    .IN3(_2159_));
 NOR200 _5594_ (.OUT1(_2163_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ),
    .IN2(_2162_));
 NND200 _5595_ (.OUT1(_2164_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ),
    .IN2(_2162_));
 NOR200 _5596_ (.OUT1(_2165_),
    .IN1(_0688_),
    .IN2(_2143_));
 NND200 _5597_ (.OUT1(_2166_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_2144_));
 OAI400 _5598_ (.OUT1(_2167_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_0097_),
    .IN3(_2165_),
    .IN4(_2166_));
 NOR200 _5599_ (.OUT1(_2168_),
    .IN1(_0694_),
    .IN2(_2167_));
 AND200 _5600_ (.OUT1(_2169_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[11] ),
    .IN2(_2142_));
 OR2100 _5601_ (.OUT1(_2170_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .IN2(_2143_));
 OAI400 _5602_ (.OUT1(_2171_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_0098_),
    .IN3(_2169_),
    .IN4(_2170_));
 XNR200 _5603_ (.OUT1(_2172_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[11] ),
    .IN2(_2171_));
 NOR200 _5604_ (.OUT1(_2173_),
    .IN1(_0689_),
    .IN2(_2141_));
 NND200 _5605_ (.OUT1(_2174_),
    .IN1(hfn_buf_2_L0_net_1),
    .IN2(_2142_));
 OAI400 _5606_ (.OUT1(_2175_),
    .IN1(hfn_buf_2_L0_net_0),
    .IN2(_0099_),
    .IN3(_2173_),
    .IN4(_2174_));
 NOR200 _5607_ (.OUT1(_2176_),
    .IN1(_0696_),
    .IN2(_2175_));
 XNR200 _5608_ (.OUT1(_2177_),
    .IN1(_0696_),
    .IN2(_2175_));
 NND200 _5609_ (.OUT1(_2178_),
    .IN1(_0101_),
    .IN2(_2140_));
 XNR200 _5610_ (.OUT1(_2179_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[9] ),
    .IN2(_2178_));
 MX2100 _5611_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .D0(_2179_),
    .OUT1(_2180_),
    .D1(_0100_));
 OR2100 _5612_ (.OUT1(_2181_),
    .IN1(_0697_),
    .IN2(_2180_));
 NND200 _5613_ (.OUT1(_2182_),
    .IN1(_0697_),
    .IN2(_2180_));
 AND200 _5614_ (.OUT1(_2183_),
    .IN1(_2181_),
    .IN2(_2182_));
 NOR200 _5615_ (.OUT1(_2184_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .IN2(_2140_));
 XNR200 _5616_ (.OUT1(_2185_),
    .IN1(_0101_),
    .IN2(_2184_));
 NOR200 _5617_ (.OUT1(_2186_),
    .IN1(_0698_),
    .IN2(_2185_));
 NND200 _5618_ (.OUT1(_2187_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ),
    .IN2(_2139_));
 NOR200 _5619_ (.OUT1(_2188_),
    .IN1(hfn_buf_2_L0_net_0),
    .IN2(_0102_));
 ADNR00 _5620_ (.OUT1(_2189_),
    .IN1(_2184_),
    .IN2(_2187_),
    .IN3(_2188_));
 AND200 _5621_ (.OUT1(_2190_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[7] ),
    .IN2(_2189_));
 INVR00 _5622_ (.OUT1(_2191_),
    .IN1(_2190_));
 NND200 _5623_ (.OUT1(_2192_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[6] ),
    .IN2(_2138_));
 AND200 _5624_ (.OUT1(_2193_),
    .IN1(_2139_),
    .IN2(_2192_));
 NND200 _5625_ (.OUT1(_2194_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .IN2(_0103_));
 ORND00 _5626_ (.OUT1(_2195_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .IN2(_2193_),
    .IN3(_2194_));
 NND200 _5627_ (.OUT1(_2196_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[6] ),
    .IN2(_2195_));
 INVR00 _5628_ (.OUT1(_2197_),
    .IN1(_2196_));
 XNR200 _5629_ (.OUT1(_2198_),
    .IN1(_0700_),
    .IN2(_2195_));
 INVR00 _5630_ (.OUT1(_2199_),
    .IN1(_2198_));
 NOR200 _5631_ (.OUT1(_2200_),
    .IN1(hfn_buf_2_L0_net_0),
    .IN2(_0104_));
 NND200 _5632_ (.OUT1(_2201_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[5] ),
    .IN2(_2137_));
 AND300 _5633_ (.OUT1(_2202_),
    .IN1(_2201_),
    .IN2(_2138_),
    .IN3(hfn_buf_2_L0_net_0));
 NOR201 _5634_ (.OUT1(_2203_),
    .IN1(_2200_),
    .IN2(_2202_));
 NND200 _5635_ (.OUT1(_2204_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[5] ),
    .IN2(_2203_));
 XNR200 _5636_ (.OUT1(_2205_),
    .IN1(_2203_),
    .IN2(_0701_));
 NND200 _5637_ (.OUT1(_2206_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[4] ),
    .IN2(_2136_));
 NND200 _5638_ (.OUT1(_2207_),
    .IN1(_2137_),
    .IN2(_2206_));
 MX2100 _5639_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .D0(_2207_),
    .OUT1(_2208_),
    .D1(_0105_));
 NOR200 _5640_ (.OUT1(_2209_),
    .IN1(_0702_),
    .IN2(_2208_));
 XNR200 _5641_ (.OUT1(_2210_),
    .IN1(_0702_),
    .IN2(_2208_));
 NND200 _5642_ (.OUT1(_2211_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[3] ),
    .IN2(_2135_));
 NND200 _5643_ (.OUT1(_2212_),
    .IN1(_2136_),
    .IN2(_2211_));
 MX2100 _5644_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .D0(_2212_),
    .OUT1(_2213_),
    .D1(_0106_));
 OR2100 _5645_ (.OUT1(_2214_),
    .IN1(_0703_),
    .IN2(_2213_));
 ORND00 _5646_ (.OUT1(_2215_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[2] ));
 NND200 _5647_ (.OUT1(_2216_),
    .IN1(_2135_),
    .IN2(_2215_));
 MX2100 _5648_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .D0(_2216_),
    .OUT1(_2217_),
    .D1(_0107_));
 NOR200 _5649_ (.OUT1(_2218_),
    .IN1(_0704_),
    .IN2(_2217_));
 XNR200 _5650_ (.OUT1(_2219_),
    .IN1(_0704_),
    .IN2(_2217_));
 XNR200 _5651_ (.OUT1(_2220_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ));
 MX2100 _5652_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .D0(_2220_),
    .OUT1(_2221_),
    .D1(_0108_));
 NOR200 _5653_ (.OUT1(_2222_),
    .IN1(_0705_),
    .IN2(_2221_));
 NOR200 _5654_ (.OUT1(_2223_),
    .IN1(_0690_),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[0] ));
 INVR00 _5655_ (.OUT1(_2224_),
    .IN1(_2223_));
 NND200 _5656_ (.OUT1(_2225_),
    .IN1(_0705_),
    .IN2(_2221_));
 ADNR00 _5657_ (.OUT1(_2226_),
    .IN1(_2224_),
    .IN2(_2225_),
    .IN3(_2222_));
 NOR200 _5658_ (.OUT1(_2227_),
    .IN1(_2219_),
    .IN2(_2226_));
 NND200 _5659_ (.OUT1(_2228_),
    .IN1(_0703_),
    .IN2(_2213_));
 AND200 _5660_ (.OUT1(_2229_),
    .IN1(_2214_),
    .IN2(_2228_));
 ORND00 _5661_ (.OUT1(_2230_),
    .IN1(_2218_),
    .IN2(_2227_),
    .IN3(_2229_));
 ADNR00 _5662_ (.OUT1(_2231_),
    .IN1(_2214_),
    .IN2(_2230_),
    .IN3(_2210_));
 ORND00 _5663_ (.OUT1(_2232_),
    .IN1(_2209_),
    .IN2(_2231_),
    .IN3(_2205_));
 ADNR00 _5664_ (.OUT1(_2233_),
    .IN1(_2232_),
    .IN2(_2204_),
    .IN3(_2199_));
 NOR200 _5665_ (.OUT1(_2234_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[7] ),
    .IN2(_2189_));
 NOR200 _5666_ (.OUT1(_2235_),
    .IN1(_2190_),
    .IN2(_2234_));
 ORND00 _5667_ (.OUT1(_2236_),
    .IN1(_2233_),
    .IN2(_2197_),
    .IN3(_2235_));
 AND200 _5668_ (.OUT1(_2237_),
    .IN1(_0698_),
    .IN2(_2185_));
 NOR200 _5669_ (.OUT1(_2238_),
    .IN1(_2186_),
    .IN2(_2237_));
 INVR00 _5670_ (.OUT1(_2239_),
    .IN1(_2238_));
 ADNR00 _5671_ (.OUT1(_2240_),
    .IN1(_2191_),
    .IN2(_2236_),
    .IN3(_2239_));
 ORND00 _5672_ (.OUT1(_2241_),
    .IN1(_2240_),
    .IN2(_2186_),
    .IN3(_2183_));
 ADNR00 _5673_ (.OUT1(_2242_),
    .IN1(_2181_),
    .IN2(_2241_),
    .IN3(_2177_));
 ORND00 _5674_ (.OUT1(_2243_),
    .IN1(_2242_),
    .IN2(_2176_),
    .IN3(_2172_));
 ORND00 _5675_ (.OUT1(_2244_),
    .IN1(_0695_),
    .IN2(_2171_),
    .IN3(_2243_));
 NND200 _5676_ (.OUT1(_2245_),
    .IN1(_0694_),
    .IN2(_2167_));
 ADNR00 _5677_ (.OUT1(_2246_),
    .IN1(_2244_),
    .IN2(_2245_),
    .IN3(_2168_));
 ORND00 _5678_ (.OUT1(_2247_),
    .IN1(_2163_),
    .IN2(_2246_),
    .IN3(_2164_));
 ADNR00 _5679_ (.OUT1(_2248_),
    .IN1(_2247_),
    .IN2(_2158_),
    .IN3(_2156_));
 NOR200 _5680_ (.OUT1(_2249_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ),
    .IN2(_2151_));
 ORND00 _5681_ (.OUT1(_2250_),
    .IN1(_2249_),
    .IN2(_2248_),
    .IN3(_2152_));
 OAI400 _5682_ (.OUT1(_2251_),
    .IN1(_0093_),
    .IN2(hfn_buf_2_L0_net_0),
    .IN3(_2149_),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[16] ));
 AND300 _5683_ (.OUT1(_2252_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[16] ),
    .IN2(hfn_buf_2_L0_net_0),
    .IN3(_2148_));
 OR2100 _5684_ (.OUT1(_2253_),
    .IN1(_2251_),
    .IN2(_2252_));
 XNR200 _5685_ (.OUT1(_2254_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[16] ),
    .IN2(_2253_));
 NND201 _5686_ (.OUT1(_2255_),
    .IN1(_2250_),
    .IN2(_2254_));
 XOR200 _5687_ (.OUT1(_2256_),
    .IN1(_2250_),
    .IN2(_2254_));
 XNR200 _5688_ (.OUT1(_2257_),
    .IN1(_0692_),
    .IN2(_2251_));
 NND200 _5689_ (.OUT1(_2258_),
    .IN1(_2253_),
    .IN2(_2257_));
 MX2100 _5690_ (.S(_2255_),
    .D0(_2257_),
    .OUT1(_2259_),
    .D1(_2258_));
 NND200 _5691_ (.OUT1(_2260_),
    .IN1(_2259_),
    .IN2(_2256_));
 NND200 _5692_ (.OUT1(_2261_),
    .IN1(_0690_),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[0] ));
 NND300 _5693_ (.OUT1(_2262_),
    .IN1(_2224_),
    .IN2(_2260_),
    .IN3(_2261_));
 NOR200 _5694_ (.OUT1(_2263_),
    .IN1(_2256_),
    .IN2(_2259_));
 NND200 _5695_ (.OUT1(_2264_),
    .IN1(hfn_buf_92_L0_net_0),
    .IN2(_2262_));
 OAI400 _5696_ (.OUT1(_0381_),
    .IN1(_0684_),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(hfn_buf_55_L0_net_0),
    .IN4(_2264_));
 NND200 _5697_ (.OUT1(_2265_),
    .IN1(_2260_),
    .IN2(hfn_buf_92_L0_net_1));
 XOR300 _5698_ (.OUT1(_2266_),
    .IN1(_0705_),
    .IN2(_2221_),
    .IN3(_2223_));
 NOR200 _5699_ (.OUT1(_2267_),
    .IN1(hfn_buf_55_L0_net_0),
    .IN2(_2266_));
 OAI400 _5700_ (.OUT1(_2268_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(hfn_buf_56_L0_net_0),
    .IN4(_2267_));
 INVR00 _5701_ (.OUT1(_0382_),
    .IN1(_2268_));
 AND200 _5702_ (.OUT1(_2269_),
    .IN1(_2219_),
    .IN2(_2226_));
 NOR300 _5703_ (.OUT1(_2270_),
    .IN1(_2227_),
    .IN2(hfn_buf_55_L0_net_0),
    .IN3(_2269_));
 OAI400 _5704_ (.OUT1(_2271_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(hfn_buf_56_L0_net_0),
    .IN4(_2270_));
 INVR00 _5705_ (.OUT1(_0383_),
    .IN1(_2271_));
 OR3100 _5706_ (.OUT1(_2272_),
    .IN1(_2218_),
    .IN2(_2227_),
    .IN3(_2229_));
 NND200 _5707_ (.OUT1(_2273_),
    .IN1(_2230_),
    .IN2(_2272_));
 NOR200 _5708_ (.OUT1(_2274_),
    .IN1(hfn_buf_55_L0_net_0),
    .IN2(_2273_));
 OAI400 _5709_ (.OUT1(_2275_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(_2274_),
    .IN4(hfn_buf_56_L0_net_0));
 INVR02 _5710_ (.OUT1(_0384_),
    .IN1(_2275_));
 AND300 _5711_ (.OUT1(_2276_),
    .IN1(_2210_),
    .IN2(_2214_),
    .IN3(_2230_));
 NOR300 _5712_ (.OUT1(_2277_),
    .IN1(_2231_),
    .IN2(hfn_buf_55_L0_net_0),
    .IN3(_2276_));
 OAI400 _5713_ (.OUT1(_2278_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(_2277_),
    .IN4(hfn_buf_56_L0_net_0));
 INVR02 _5714_ (.OUT1(_0385_),
    .IN1(_2278_));
 OR3100 _5715_ (.OUT1(_2279_),
    .IN1(_2205_),
    .IN2(_2209_),
    .IN3(_2231_));
 NND200 _5716_ (.OUT1(_2280_),
    .IN1(_2232_),
    .IN2(_2279_));
 NOR200 _5717_ (.OUT1(_2281_),
    .IN1(hfn_buf_55_L0_net_0),
    .IN2(_2280_));
 OAI400 _5718_ (.OUT1(_2282_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(hfn_buf_56_L0_net_0),
    .IN4(_2281_));
 INVR00 _5719_ (.OUT1(_0386_),
    .IN1(_2282_));
 AND300 _5720_ (.OUT1(_2283_),
    .IN1(_2199_),
    .IN2(_2204_),
    .IN3(_2232_));
 NOR300 _5721_ (.OUT1(_2284_),
    .IN1(_2233_),
    .IN2(hfn_buf_55_L0_net_0),
    .IN3(_2283_));
 OAI400 _5722_ (.OUT1(_2285_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .IN2(hfn_buf_92_L0_net_0),
    .IN3(_2284_),
    .IN4(hfn_buf_56_L0_net_0));
 INVR02 _5723_ (.OUT1(_0387_),
    .IN1(_2285_));
 OR3100 _5724_ (.OUT1(_2286_),
    .IN1(_2197_),
    .IN2(_2233_),
    .IN3(_2235_));
 NND200 _5725_ (.OUT1(_2287_),
    .IN1(_2236_),
    .IN2(_2286_));
 NOR200 _5726_ (.OUT1(_2288_),
    .IN1(hfn_buf_55_L0_net_0),
    .IN2(_2287_));
 OAI400 _5727_ (.OUT1(_2289_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .IN2(hfn_buf_92_L0_net_1),
    .IN3(hfn_buf_56_L0_net_0),
    .IN4(_2288_));
 INVR00 _5728_ (.OUT1(_0388_),
    .IN1(_2289_));
 AND300 _5729_ (.OUT1(_2290_),
    .IN1(_2191_),
    .IN2(_2236_),
    .IN3(_2239_));
 NOR300 _5730_ (.OUT1(_2291_),
    .IN1(_2240_),
    .IN2(hfn_buf_55_L0_net_1),
    .IN3(_2290_));
 OAI400 _5731_ (.OUT1(_2292_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .IN2(hfn_buf_92_L0_net_1),
    .IN3(_2291_),
    .IN4(hfn_buf_56_L0_net_0));
 INVR01 _5732_ (.OUT1(_0389_),
    .IN1(_2292_));
 OR3100 _5733_ (.OUT1(_2293_),
    .IN1(_2183_),
    .IN2(_2186_),
    .IN3(_2240_));
 NND200 _5734_ (.OUT1(_2294_),
    .IN1(_2241_),
    .IN2(_2293_));
 NOR200 _5735_ (.OUT1(_2295_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2294_));
 OAI400 _5736_ (.OUT1(_2296_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .IN2(hfn_buf_92_L0_net_1),
    .IN3(_2295_),
    .IN4(hfn_buf_56_L0_net_1));
 INVR02 _5737_ (.OUT1(_0390_),
    .IN1(_2296_));
 AND300 _5738_ (.OUT1(_2297_),
    .IN1(_2177_),
    .IN2(_2181_),
    .IN3(_2241_));
 NOR300 _5739_ (.OUT1(_2298_),
    .IN1(_2242_),
    .IN2(hfn_buf_55_L0_net_1),
    .IN3(_2297_));
 OAI400 _5740_ (.OUT1(_2299_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .IN2(hfn_buf_92_L0_net_2),
    .IN3(hfn_buf_56_L0_net_1),
    .IN4(_2298_));
 INVR00 _5741_ (.OUT1(_0391_),
    .IN1(_2299_));
 OR3100 _5742_ (.OUT1(_2300_),
    .IN1(_2172_),
    .IN2(_2176_),
    .IN3(_2242_));
 NND200 _5743_ (.OUT1(_2301_),
    .IN1(_2243_),
    .IN2(_2300_));
 NOR200 _5744_ (.OUT1(_2302_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2301_));
 OAI400 _5745_ (.OUT1(_2303_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .IN2(hfn_buf_92_L0_net_2),
    .IN3(hfn_buf_56_L0_net_1),
    .IN4(_2302_));
 INVR00 _5746_ (.OUT1(_0392_),
    .IN1(_2303_));
 XOR300 _5747_ (.OUT1(_2304_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[12] ),
    .IN2(_2167_),
    .IN3(_2244_));
 NOR200 _5748_ (.OUT1(_2305_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2304_));
 OAI400 _5749_ (.OUT1(_2306_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .IN2(hfn_buf_92_L0_net_2),
    .IN3(_2305_),
    .IN4(hfn_buf_56_L0_net_1));
 INVR02 _5750_ (.OUT1(_0393_),
    .IN1(_2306_));
 XOR300 _5751_ (.OUT1(_2307_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ),
    .IN2(_2162_),
    .IN3(_2246_));
 NOR200 _5752_ (.OUT1(_2308_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2307_));
 OAI400 _5753_ (.OUT1(_2309_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .IN2(hfn_buf_92_L0_net_2),
    .IN3(hfn_buf_56_L0_net_1),
    .IN4(_2308_));
 INVR00 _5754_ (.OUT1(_0394_),
    .IN1(_2309_));
 XNR200 _5755_ (.OUT1(_2310_),
    .IN1(_2158_),
    .IN2(_2247_));
 NOR200 _5756_ (.OUT1(_2311_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2310_));
 OAI400 _5757_ (.OUT1(_2312_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .IN2(hfn_buf_92_L0_net_1),
    .IN3(_2311_),
    .IN4(hfn_buf_56_L0_net_1));
 INVR02 _5758_ (.OUT1(_0395_),
    .IN1(_2312_));
 XOR300 _5759_ (.OUT1(_2313_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ),
    .IN2(_2151_),
    .IN3(_2248_));
 NOR200 _5760_ (.OUT1(_2314_),
    .IN1(hfn_buf_55_L0_net_1),
    .IN2(_2313_));
 OAI400 _5761_ (.OUT1(_2315_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .IN2(hfn_buf_92_L0_net_1),
    .IN3(hfn_buf_56_L0_net_1),
    .IN4(_2314_));
 INVR00 _5762_ (.OUT1(_0396_),
    .IN1(_2315_));
 NOR200 _5763_ (.OUT1(_2316_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ),
    .IN2(hfn_buf_92_L0_net_1));
 ADNR00 _5764_ (.OUT1(_0397_),
    .IN1(hfn_buf_92_L0_net_1),
    .IN2(_2259_),
    .IN3(_2316_));
 NOR200 _5765_ (.OUT1(_2317_),
    .IN1(_0069_),
    .IN2(_1028_));
 ADNR00 _5766_ (.OUT1(_2318_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[2] ),
    .IN2(_1029_),
    .IN3(_2317_));
 NOR200 _5767_ (.OUT1(_2319_),
    .IN1(_0727_),
    .IN2(_0949_));
 NND200 _5768_ (.OUT1(_2320_),
    .IN1(_0726_),
    .IN2(_0948_));
 NND200 _5769_ (.OUT1(_2321_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(hfn_buf_57_L0_net_1));
 ADNR00 _5770_ (.OUT1(_2322_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[2] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_2));
 MX2100 _5771_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[2] ),
    .OUT1(_2323_),
    .D1(\u_core.u_dsp_sequencer.pred_out[2] ));
 AOI400 _5772_ (.OUT1(_2324_),
    .IN1(_2321_),
    .IN2(_2322_),
    .IN3(_2323_),
    .IN4(hfn_buf_6_L0_net_3));
 NND200 _5773_ (.OUT1(_2325_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2324_));
 NOR200 _5774_ (.OUT1(_2326_),
    .IN1(_2318_),
    .IN2(_2325_));
 OR2100 _5775_ (.OUT1(_2327_),
    .IN1(_2318_),
    .IN2(_2325_));
 AND200 _5776_ (.OUT1(_2328_),
    .IN1(_2318_),
    .IN2(_2325_));
 NOR200 _5777_ (.OUT1(_2329_),
    .IN1(_2326_),
    .IN2(_2328_));
 AOI400 _5778_ (.OUT1(_2330_),
    .IN1(_0651_),
    .IN2(_1027_),
    .IN3(_1029_),
    .IN4(\u_core.u_dsp_sequencer.pred_out[1] ));
 NOR200 _5779_ (.OUT1(_2331_),
    .IN1(hfn_buf_68_L0_net_1),
    .IN2(_2320_));
 ORND00 _5780_ (.OUT1(_2332_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[1] ),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(hfn_buf_5_L0_net_1));
 NOR200 _5781_ (.OUT1(_2333_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[1] ),
    .IN2(_0990_));
 ORND00 _5782_ (.OUT1(_2334_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[1] ),
    .IN2(hfn_buf_10_L0_net_1),
    .IN3(hfn_buf_6_L0_net_3));
 OAI400 _5783_ (.OUT1(_2335_),
    .IN1(_2331_),
    .IN2(_2332_),
    .IN3(_2333_),
    .IN4(_2334_));
 INVR00 _5784_ (.OUT1(_2336_),
    .IN1(_2335_));
 NND200 _5785_ (.OUT1(_2337_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2335_));
 NOR300 _5786_ (.OUT1(_2338_),
    .IN1(hfn_buf_13_L0_net_0),
    .IN2(_2330_),
    .IN3(_2336_));
 ORND00 _5787_ (.OUT1(_2339_),
    .IN1(hfn_buf_13_L0_net_0),
    .IN2(_2336_),
    .IN3(_2330_));
 NND200 _5788_ (.OUT1(_2340_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[0] ),
    .IN2(hfn_buf_6_L0_net_1));
 MX2100 _5789_ (.S(hfn_buf_57_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[0] ),
    .OUT1(_2341_),
    .D1(hfn_buf_66_L0_net_0));
 OR3100 _5790_ (.OUT1(_2342_),
    .IN1(_0073_),
    .IN2(_1028_),
    .IN3(_2341_));
 MX2100 _5791_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[0] ),
    .OUT1(_2343_),
    .D1(\u_core.u_dsp_sequencer.pred_out[0] ));
 OR2100 _5792_ (.OUT1(_2344_),
    .IN1(_0995_),
    .IN2(_2343_));
 AOI400 _5793_ (.OUT1(_2345_),
    .IN1(_2340_),
    .IN2(_2342_),
    .IN3(_2344_),
    .IN4(hfn_buf_6_L0_net_0));
 ADNR00 _5794_ (.OUT1(_2346_),
    .IN1(_2339_),
    .IN2(_2345_),
    .IN3(_2338_));
 XNR200 _5795_ (.OUT1(_2347_),
    .IN1(_2329_),
    .IN2(_2346_));
 XOR300 _5796_ (.OUT1(_2348_),
    .IN1(_2330_),
    .IN2(_2337_),
    .IN3(_2345_));
 NOR200 _5797_ (.OUT1(_2349_),
    .IN1(_2347_),
    .IN2(_2348_));
 AND200 _5798_ (.OUT1(_2350_),
    .IN1(_2348_),
    .IN2(_2347_));
 NND200 _5799_ (.OUT1(_2351_),
    .IN1(_2347_),
    .IN2(_2348_));
 OAI400 _5800_ (.OUT1(_0398_),
    .IN1(_0690_),
    .IN2(hfn_buf_93_L0_net_2),
    .IN3(_2349_),
    .IN4(_2350_));
 NND200 _5801_ (.OUT1(_2352_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ),
    .IN2(hfn_buf_13_L0_net_0));
 AOI400 _5802_ (.OUT1(_2353_),
    .IN1(_0654_),
    .IN2(_1027_),
    .IN3(_1029_),
    .IN4(\u_core.u_dsp_sequencer.pred_out[3] ));
 NND200 _5803_ (.OUT1(_2354_),
    .IN1(\u_core.buf_rd_data[3] ),
    .IN2(hfn_buf_57_L0_net_0));
 ADNR00 _5804_ (.OUT1(_2355_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[3] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_0));
 MX2100 _5805_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[3] ),
    .OUT1(_2356_),
    .D1(\u_core.u_dsp_sequencer.pred_out[3] ));
 AOI400 _5806_ (.OUT1(_2357_),
    .IN1(_2354_),
    .IN2(_2355_),
    .IN3(_2356_),
    .IN4(hfn_buf_6_L0_net_1));
 NND200 _5807_ (.OUT1(_2358_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2357_));
 NOR200 _5808_ (.OUT1(_2359_),
    .IN1(_2353_),
    .IN2(_2358_));
 AND200 _5809_ (.OUT1(_2360_),
    .IN1(_2353_),
    .IN2(_2358_));
 NOR200 _5810_ (.OUT1(_2361_),
    .IN1(_2359_),
    .IN2(_2360_));
 ORND00 _5811_ (.OUT1(_2362_),
    .IN1(_2328_),
    .IN2(_2346_),
    .IN3(_2327_));
 XNR200 _5812_ (.OUT1(_2363_),
    .IN1(_2361_),
    .IN2(_2362_));
 NND200 _5813_ (.OUT1(_2364_),
    .IN1(_2351_),
    .IN2(_2363_));
 OR2101 _5814_ (.OUT1(_2365_),
    .IN1(_2351_),
    .IN2(_2363_));
 NND201 _5815_ (.OUT1(_2366_),
    .IN1(_2364_),
    .IN2(_2365_));
 NND201 _5816_ (.OUT1(_0399_),
    .IN1(_2352_),
    .IN2(_2366_));
 NND200 _5817_ (.OUT1(_2367_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[2] ),
    .IN2(hfn_buf_13_L0_net_0));
 AOI400 _5818_ (.OUT1(_2368_),
    .IN1(_0655_),
    .IN2(_1027_),
    .IN3(_1029_),
    .IN4(\u_core.u_dsp_sequencer.pred_out[4] ));
 NND200 _5819_ (.OUT1(_2369_),
    .IN1(\u_core.buf_rd_data[4] ),
    .IN2(hfn_buf_57_L0_net_0));
 ADNR00 _5820_ (.OUT1(_2370_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[4] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_0));
 MX2100 _5821_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[4] ),
    .OUT1(_2371_),
    .D1(\u_core.u_dsp_sequencer.pred_out[4] ));
 AOI400 _5822_ (.OUT1(_2372_),
    .IN1(_2369_),
    .IN2(_2370_),
    .IN3(_2371_),
    .IN4(hfn_buf_6_L0_net_1));
 NND200 _5823_ (.OUT1(_2373_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2372_));
 OR2100 _5824_ (.OUT1(_2374_),
    .IN1(_2368_),
    .IN2(_2373_));
 NND200 _5825_ (.OUT1(_2375_),
    .IN1(_2368_),
    .IN2(_2373_));
 AND200 _5826_ (.OUT1(_2376_),
    .IN1(_2374_),
    .IN2(_2375_));
 INVR00 _5827_ (.OUT1(_2377_),
    .IN1(_2376_));
 ADNR00 _5828_ (.OUT1(_2378_),
    .IN1(_2361_),
    .IN2(_2362_),
    .IN3(_2359_));
 XNR200 _5829_ (.OUT1(_2379_),
    .IN1(_2377_),
    .IN2(_2378_));
 AND200 _5830_ (.OUT1(_2380_),
    .IN1(_2365_),
    .IN2(_2379_));
 NOR200 _5831_ (.OUT1(_2381_),
    .IN1(_2365_),
    .IN2(_2379_));
 ORND00 _5832_ (.OUT1(_0400_),
    .IN1(_2380_),
    .IN2(_2381_),
    .IN3(_2367_));
 NND200 _5833_ (.OUT1(_2382_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[3] ),
    .IN2(hfn_buf_13_L0_net_0));
 OAI400 _5834_ (.OUT1(_2383_),
    .IN1(_0076_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0657_));
 ADNR00 _5835_ (.OUT1(_2384_),
    .IN1(\u_core.buf_rd_data[5] ),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(hfn_buf_6_L0_net_2));
 ORND00 _5836_ (.OUT1(_2385_),
    .IN1(_0658_),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(_2384_));
 MX2100 _5837_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[5] ),
    .OUT1(_2386_),
    .D1(\u_core.u_dsp_sequencer.pred_out[5] ));
 NND200 _5838_ (.OUT1(_2387_),
    .IN1(hfn_buf_6_L0_net_3),
    .IN2(_2386_));
 AND300 _5839_ (.OUT1(_2388_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2385_),
    .IN3(_2387_));
 AND200 _5840_ (.OUT1(_2389_),
    .IN1(_2383_),
    .IN2(_2388_));
 OR2100 _5841_ (.OUT1(_2390_),
    .IN1(_2383_),
    .IN2(_2388_));
 ORND00 _5842_ (.OUT1(_2391_),
    .IN1(_2377_),
    .IN2(_2378_),
    .IN3(_2374_));
 XOR300 _5843_ (.OUT1(_2392_),
    .IN1(_2383_),
    .IN2(_2388_),
    .IN3(_2391_));
 OR2101 _5844_ (.OUT1(_2393_),
    .IN1(_2392_),
    .IN2(_2381_));
 NND201 _5845_ (.OUT1(_2394_),
    .IN1(_2392_),
    .IN2(_2381_));
 NND201 _5846_ (.OUT1(_2395_),
    .IN1(_2393_),
    .IN2(_2394_));
 NND201 _5847_ (.OUT1(_0401_),
    .IN1(_2382_),
    .IN2(_2395_));
 NND200 _5848_ (.OUT1(_2396_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[4] ),
    .IN2(hfn_buf_13_L0_net_0));
 AOI400 _5849_ (.OUT1(_2397_),
    .IN1(_0660_),
    .IN2(_1027_),
    .IN3(_1029_),
    .IN4(\u_core.u_dsp_sequencer.pred_out[6] ));
 NND200 _5850_ (.OUT1(_2398_),
    .IN1(\u_core.buf_rd_data[6] ),
    .IN2(hfn_buf_57_L0_net_0));
 ADNR00 _5851_ (.OUT1(_2399_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[6] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_0));
 MX2100 _5852_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[6] ),
    .OUT1(_2400_),
    .D1(\u_core.u_dsp_sequencer.pred_out[6] ));
 AOI400 _5853_ (.OUT1(_2401_),
    .IN1(_2398_),
    .IN2(_2399_),
    .IN3(_2400_),
    .IN4(hfn_buf_6_L0_net_0));
 NND200 _5854_ (.OUT1(_2402_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2401_));
 OR2100 _5855_ (.OUT1(_2403_),
    .IN1(_2397_),
    .IN2(_2402_));
 NND200 _5856_ (.OUT1(_2404_),
    .IN1(_2397_),
    .IN2(_2402_));
 AND200 _5857_ (.OUT1(_2405_),
    .IN1(_2403_),
    .IN2(_2404_));
 INVR00 _5858_ (.OUT1(_2406_),
    .IN1(_2405_));
 ADNR00 _5859_ (.OUT1(_2407_),
    .IN1(_2390_),
    .IN2(_2391_),
    .IN3(_2389_));
 XNR200 _5860_ (.OUT1(_2408_),
    .IN1(_2406_),
    .IN2(_2407_));
 AND200 _5861_ (.OUT1(_2409_),
    .IN1(_2394_),
    .IN2(_2408_));
 NOR200 _5862_ (.OUT1(_2410_),
    .IN1(_2394_),
    .IN2(_2408_));
 ORND00 _5863_ (.OUT1(_0402_),
    .IN1(_2409_),
    .IN2(_2410_),
    .IN3(_2396_));
 NND200 _5864_ (.OUT1(_2411_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[5] ),
    .IN2(hfn_buf_13_L0_net_1));
 OAI400 _5865_ (.OUT1(_2412_),
    .IN1(_0078_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0662_));
 ADNR00 _5866_ (.OUT1(_2413_),
    .IN1(\u_core.buf_rd_data[7] ),
    .IN2(hfn_buf_57_L0_net_0),
    .IN3(hfn_buf_6_L0_net_2));
 ORND00 _5867_ (.OUT1(_2414_),
    .IN1(_0663_),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(_2413_));
 MX2100 _5868_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[7] ),
    .OUT1(_2415_),
    .D1(\u_core.u_dsp_sequencer.pred_out[7] ));
 NND200 _5869_ (.OUT1(_2416_),
    .IN1(hfn_buf_6_L0_net_3),
    .IN2(_2415_));
 AND300 _5870_ (.OUT1(_2417_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2414_),
    .IN3(_2416_));
 AND200 _5871_ (.OUT1(_2418_),
    .IN1(_2412_),
    .IN2(_2417_));
 OR2100 _5872_ (.OUT1(_2419_),
    .IN1(_2412_),
    .IN2(_2417_));
 ORND00 _5873_ (.OUT1(_2420_),
    .IN1(_2406_),
    .IN2(_2407_),
    .IN3(_2403_));
 XOR300 _5874_ (.OUT1(_2421_),
    .IN1(_2412_),
    .IN2(_2417_),
    .IN3(_2420_));
 OR2100 _5875_ (.OUT1(_2422_),
    .IN1(_2410_),
    .IN2(_2421_));
 NND200 _5876_ (.OUT1(_2423_),
    .IN1(_2410_),
    .IN2(_2421_));
 NND200 _5877_ (.OUT1(_2424_),
    .IN1(_2422_),
    .IN2(_2423_));
 NND201 _5878_ (.OUT1(_0403_),
    .IN1(_2411_),
    .IN2(_2424_));
 NND200 _5879_ (.OUT1(_2425_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[6] ),
    .IN2(hfn_buf_13_L0_net_1));
 AOI400 _5880_ (.OUT1(_2426_),
    .IN1(_0665_),
    .IN2(_1027_),
    .IN3(_1029_),
    .IN4(\u_core.u_dsp_sequencer.pred_out[8] ));
 NND200 _5881_ (.OUT1(_2427_),
    .IN1(\u_core.buf_rd_data[8] ),
    .IN2(hfn_buf_57_L0_net_0));
 ADNR00 _5882_ (.OUT1(_2428_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[8] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_1));
 MX2100 _5883_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[8] ),
    .OUT1(_2429_),
    .D1(\u_core.u_dsp_sequencer.pred_out[8] ));
 AOI400 _5884_ (.OUT1(_2430_),
    .IN1(_2427_),
    .IN2(_2428_),
    .IN3(_2429_),
    .IN4(hfn_buf_6_L0_net_1));
 NND200 _5885_ (.OUT1(_2431_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2430_));
 OR2100 _5886_ (.OUT1(_2432_),
    .IN1(_2426_),
    .IN2(_2431_));
 NND200 _5887_ (.OUT1(_2433_),
    .IN1(_2426_),
    .IN2(_2431_));
 AND200 _5888_ (.OUT1(_2434_),
    .IN1(_2432_),
    .IN2(_2433_));
 INVR00 _5889_ (.OUT1(_2435_),
    .IN1(_2434_));
 ADNR00 _5890_ (.OUT1(_2436_),
    .IN1(_2419_),
    .IN2(_2420_),
    .IN3(_2418_));
 XNR200 _5891_ (.OUT1(_2437_),
    .IN1(_2435_),
    .IN2(_2436_));
 AND200 _5892_ (.OUT1(_2438_),
    .IN1(_2423_),
    .IN2(_2437_));
 NOR200 _5893_ (.OUT1(_2439_),
    .IN1(_2423_),
    .IN2(_2437_));
 ORND00 _5894_ (.OUT1(_0404_),
    .IN1(_2439_),
    .IN2(_2438_),
    .IN3(_2425_));
 NND200 _5895_ (.OUT1(_2440_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ),
    .IN2(hfn_buf_13_L0_net_2));
 OAI400 _5896_ (.OUT1(_2441_),
    .IN1(_0080_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0667_));
 ADNR00 _5897_ (.OUT1(_2442_),
    .IN1(\u_core.buf_rd_data[9] ),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(hfn_buf_6_L0_net_4));
 ORND00 _5898_ (.OUT1(_2443_),
    .IN1(_0668_),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(_2442_));
 MX2100 _5899_ (.S(hfn_buf_10_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.d_prev[9] ),
    .OUT1(_2444_),
    .D1(\u_core.u_dsp_sequencer.pred_out[9] ));
 NND200 _5900_ (.OUT1(_2445_),
    .IN1(hfn_buf_6_L0_net_4),
    .IN2(_2444_));
 AND300 _5901_ (.OUT1(_2446_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2443_),
    .IN3(_2445_));
 AND200 _5902_ (.OUT1(_2447_),
    .IN1(_2441_),
    .IN2(_2446_));
 NOR200 _5903_ (.OUT1(_2448_),
    .IN1(_2441_),
    .IN2(_2446_));
 INVR00 _5904_ (.OUT1(_2449_),
    .IN1(_2448_));
 NOR200 _5905_ (.OUT1(_2450_),
    .IN1(_2447_),
    .IN2(_2448_));
 ORND00 _5906_ (.OUT1(_2451_),
    .IN1(_2435_),
    .IN2(_2436_),
    .IN3(_2432_));
 XOR200 _5907_ (.OUT1(_2452_),
    .IN1(_2450_),
    .IN2(_2451_));
 OR2100 _5908_ (.OUT1(_2453_),
    .IN1(_2439_),
    .IN2(_2452_));
 NND200 _5909_ (.OUT1(_2454_),
    .IN1(_2452_),
    .IN2(_2439_));
 NND201 _5910_ (.OUT1(_2455_),
    .IN1(_2453_),
    .IN2(_2454_));
 NND201 _5911_ (.OUT1(_0405_),
    .IN1(_2440_),
    .IN2(_2455_));
 NND200 _5912_ (.OUT1(_2456_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[8] ),
    .IN2(hfn_buf_13_L0_net_2));
 OAI400 _5913_ (.OUT1(_2457_),
    .IN1(_0081_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0669_));
 ADNR00 _5914_ (.OUT1(_2458_),
    .IN1(\u_core.buf_rd_data[10] ),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(hfn_buf_6_L0_net_4));
 ORND00 _5915_ (.OUT1(_2459_),
    .IN1(_0670_),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(_2458_));
 MX2100 _5916_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[10] ),
    .OUT1(_2460_),
    .D1(\u_core.u_dsp_sequencer.pred_out[10] ));
 NND200 _5917_ (.OUT1(_2461_),
    .IN1(hfn_buf_6_L0_net_5),
    .IN2(_2460_));
 AND300 _5918_ (.OUT1(_2462_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2459_),
    .IN3(_2461_));
 NND200 _5919_ (.OUT1(_2463_),
    .IN1(_2457_),
    .IN2(_2462_));
 NOR200 _5920_ (.OUT1(_2464_),
    .IN1(_2457_),
    .IN2(_2462_));
 ADNR00 _5921_ (.OUT1(_2465_),
    .IN1(_2449_),
    .IN2(_2451_),
    .IN3(_2447_));
 XOR300 _5922_ (.OUT1(_2466_),
    .IN1(_2465_),
    .IN2(_2462_),
    .IN3(_2457_));
 AND200 _5923_ (.OUT1(_2467_),
    .IN1(_2466_),
    .IN2(_2454_));
 NOR200 _5924_ (.OUT1(_2468_),
    .IN1(_2466_),
    .IN2(_2454_));
 ORND00 _5925_ (.OUT1(_0406_),
    .IN1(_2468_),
    .IN2(_2467_),
    .IN3(_2456_));
 NND200 _5926_ (.OUT1(_2469_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[9] ),
    .IN2(hfn_buf_13_L0_net_2));
 OAI400 _5927_ (.OUT1(_2470_),
    .IN1(_0082_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0671_));
 ADNR00 _5928_ (.OUT1(_2471_),
    .IN1(\u_core.buf_rd_data[11] ),
    .IN2(hfn_buf_57_L0_net_0),
    .IN3(hfn_buf_6_L0_net_2));
 ORND00 _5929_ (.OUT1(_2472_),
    .IN1(_0672_),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(_2471_));
 MX2100 _5930_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[11] ),
    .OUT1(_2473_),
    .D1(\u_core.u_dsp_sequencer.pred_out[11] ));
 NND200 _5931_ (.OUT1(_2474_),
    .IN1(hfn_buf_6_L0_net_2),
    .IN2(_2473_));
 AND300 _5932_ (.OUT1(_2475_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2472_),
    .IN3(_2474_));
 NOR200 _5933_ (.OUT1(_2476_),
    .IN1(_2470_),
    .IN2(_2475_));
 INVR00 _5934_ (.OUT1(_2477_),
    .IN1(_2476_));
 AND200 _5935_ (.OUT1(_2478_),
    .IN1(_2470_),
    .IN2(_2475_));
 NOR200 _5936_ (.OUT1(_2479_),
    .IN1(_2476_),
    .IN2(_2478_));
 ORND00 _5937_ (.OUT1(_2480_),
    .IN1(_2464_),
    .IN2(_2465_),
    .IN3(_2463_));
 XOR200 _5938_ (.OUT1(_2481_),
    .IN1(_2480_),
    .IN2(_2479_));
 OR2100 _5939_ (.OUT1(_2482_),
    .IN1(_2468_),
    .IN2(_2481_));
 NND200 _5940_ (.OUT1(_2483_),
    .IN1(_2481_),
    .IN2(_2468_));
 NND200 _5941_ (.OUT1(_2484_),
    .IN1(_2483_),
    .IN2(_2482_));
 NND201 _5942_ (.OUT1(_0407_),
    .IN1(_2469_),
    .IN2(_2484_));
 NOR200 _5943_ (.OUT1(_2485_),
    .IN1(_0083_),
    .IN2(_1028_));
 ADNR00 _5944_ (.OUT1(_2486_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[12] ),
    .IN2(_1029_),
    .IN3(_2485_));
 NND200 _5945_ (.OUT1(_2487_),
    .IN1(\u_core.buf_rd_data[12] ),
    .IN2(hfn_buf_57_L0_net_0));
 ADNR00 _5946_ (.OUT1(_2488_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[12] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_1));
 MX2100 _5947_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[12] ),
    .OUT1(_2489_),
    .D1(\u_core.u_dsp_sequencer.pred_out[12] ));
 AOI400 _5948_ (.OUT1(_2490_),
    .IN1(_2487_),
    .IN2(_2488_),
    .IN3(_2489_),
    .IN4(hfn_buf_6_L0_net_1));
 NND200 _5949_ (.OUT1(_2491_),
    .IN1(hfn_buf_93_L0_net_0),
    .IN2(_2490_));
 OR2100 _5950_ (.OUT1(_2492_),
    .IN1(_2486_),
    .IN2(_2491_));
 NND200 _5951_ (.OUT1(_2493_),
    .IN1(_2486_),
    .IN2(_2491_));
 AND200 _5952_ (.OUT1(_2494_),
    .IN1(_2492_),
    .IN2(_2493_));
 INVR00 _5953_ (.OUT1(_2495_),
    .IN1(_2494_));
 ADNR00 _5954_ (.OUT1(_2496_),
    .IN1(_2477_),
    .IN2(_2480_),
    .IN3(_2478_));
 XNR200 _5955_ (.OUT1(_2497_),
    .IN1(_2496_),
    .IN2(_2495_));
 AND200 _5956_ (.OUT1(_2498_),
    .IN1(_2483_),
    .IN2(_2497_));
 NOR200 _5957_ (.OUT1(_2499_),
    .IN1(_2497_),
    .IN2(_2483_));
 OAI400 _5958_ (.OUT1(_0408_),
    .IN1(_0689_),
    .IN2(hfn_buf_93_L0_net_2),
    .IN3(_2499_),
    .IN4(_2498_));
 NND200 _5959_ (.OUT1(_2500_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[11] ),
    .IN2(hfn_buf_13_L0_net_3));
 OAI400 _5960_ (.OUT1(_2501_),
    .IN1(_0084_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0674_));
 ADNR00 _5961_ (.OUT1(_2502_),
    .IN1(\u_core.buf_rd_data[13] ),
    .IN2(hfn_buf_57_L0_net_1),
    .IN3(hfn_buf_6_L0_net_3));
 ORND00 _5962_ (.OUT1(_2503_),
    .IN1(_0675_),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(_2502_));
 MX2100 _5963_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[13] ),
    .OUT1(_2504_),
    .D1(\u_core.u_dsp_sequencer.pred_out[13] ));
 NND200 _5964_ (.OUT1(_2505_),
    .IN1(hfn_buf_6_L0_net_3),
    .IN2(_2504_));
 AND300 _5965_ (.OUT1(_2506_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2503_),
    .IN3(_2505_));
 AND200 _5966_ (.OUT1(_2507_),
    .IN1(_2501_),
    .IN2(_2506_));
 NOR200 _5967_ (.OUT1(_2508_),
    .IN1(_2501_),
    .IN2(_2506_));
 INVR00 _5968_ (.OUT1(_2509_),
    .IN1(_2508_));
 NOR200 _5969_ (.OUT1(_2510_),
    .IN1(_2507_),
    .IN2(_2508_));
 ORND00 _5970_ (.OUT1(_2511_),
    .IN1(_2495_),
    .IN2(_2496_),
    .IN3(_2492_));
 XOR200 _5971_ (.OUT1(_2512_),
    .IN1(_2511_),
    .IN2(_2510_));
 XNR200 _5972_ (.OUT1(_2513_),
    .IN1(_2499_),
    .IN2(_2512_));
 NND201 _5973_ (.OUT1(_0409_),
    .IN1(_2500_),
    .IN2(_2513_));
 NOR200 _5974_ (.OUT1(_2514_),
    .IN1(_0085_),
    .IN2(_1028_));
 ADNR00 _5975_ (.OUT1(_2515_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[14] ),
    .IN2(_1029_),
    .IN3(_2514_));
 NND200 _5976_ (.OUT1(_2516_),
    .IN1(\u_core.buf_rd_data[14] ),
    .IN2(hfn_buf_57_L0_net_1));
 ADNR00 _5977_ (.OUT1(_2517_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[14] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_2));
 MX2100 _5978_ (.S(hfn_buf_10_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.d_prev[14] ),
    .OUT1(_2518_),
    .D1(\u_core.u_dsp_sequencer.pred_out[14] ));
 AOI400 _5979_ (.OUT1(_2519_),
    .IN1(_2516_),
    .IN2(_2517_),
    .IN3(_2518_),
    .IN4(hfn_buf_6_L0_net_2));
 NND200 _5980_ (.OUT1(_2520_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2519_));
 NOR200 _5981_ (.OUT1(_2521_),
    .IN1(_2515_),
    .IN2(_2520_));
 XNR200 _5982_ (.OUT1(_2522_),
    .IN1(_2515_),
    .IN2(_2520_));
 ORND00 _5983_ (.OUT1(_2523_),
    .IN1(_2507_),
    .IN2(_2511_),
    .IN3(_2509_));
 NOR200 _5984_ (.OUT1(_2524_),
    .IN1(_2523_),
    .IN2(_2522_));
 OR2101 _5985_ (.OUT1(_2525_),
    .IN1(_2522_),
    .IN2(_2523_));
 XOR200 _5986_ (.OUT1(_2526_),
    .IN1(_2523_),
    .IN2(_2522_));
 ADNR00 _5987_ (.OUT1(_2527_),
    .IN1(_2499_),
    .IN2(_2512_),
    .IN3(_2526_));
 NND300 _5988_ (.OUT1(_2528_),
    .IN1(_2499_),
    .IN2(_2526_),
    .IN3(_2512_));
 INVR02 _5989_ (.OUT1(_2529_),
    .IN1(_2528_));
 OAI400 _5990_ (.OUT1(_0410_),
    .IN1(_0688_),
    .IN2(hfn_buf_93_L0_net_3),
    .IN3(_2527_),
    .IN4(_2529_));
 NND200 _5991_ (.OUT1(_2530_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[13] ),
    .IN2(hfn_buf_13_L0_net_3));
 OAI400 _5992_ (.OUT1(_2531_),
    .IN1(_0086_),
    .IN2(_1028_),
    .IN3(_1030_),
    .IN4(_0677_));
 ADNR00 _5993_ (.OUT1(_2532_),
    .IN1(\u_core.buf_rd_data[15] ),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(hfn_buf_6_L0_net_4));
 ORND00 _5994_ (.OUT1(_2533_),
    .IN1(_0678_),
    .IN2(hfn_buf_57_L0_net_2),
    .IN3(_2532_));
 MX2100 _5995_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[15] ),
    .OUT1(_2534_),
    .D1(\u_core.u_dsp_sequencer.pred_out[15] ));
 NND200 _5996_ (.OUT1(_2535_),
    .IN1(hfn_buf_6_L0_net_4),
    .IN2(_2534_));
 AND300 _5997_ (.OUT1(_2536_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2533_),
    .IN3(_2535_));
 NOR200 _5998_ (.OUT1(_2537_),
    .IN1(_2531_),
    .IN2(_2536_));
 XNR200 _5999_ (.OUT1(_2538_),
    .IN1(_2531_),
    .IN2(_2536_));
 NOR201 _6000_ (.OUT1(_2539_),
    .IN1(_2521_),
    .IN2(_2524_));
 XOR200 _6001_ (.OUT1(_2540_),
    .IN1(_2539_),
    .IN2(_2538_));
 OR2100 _6002_ (.OUT1(_2541_),
    .IN1(_2529_),
    .IN2(_2540_));
 NND200 _6003_ (.OUT1(_2542_),
    .IN1(_2540_),
    .IN2(_2529_));
 NND201 _6004_ (.OUT1(_2543_),
    .IN1(_2541_),
    .IN2(_2542_));
 NND201 _6005_ (.OUT1(_0411_),
    .IN1(_2530_),
    .IN2(_2543_));
 NND200 _6006_ (.OUT1(_2544_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[14] ),
    .IN2(hfn_buf_13_L0_net_3));
 NOR200 _6007_ (.OUT1(_2545_),
    .IN1(_0087_),
    .IN2(_1028_));
 ADNR00 _6008_ (.OUT1(_2546_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[16] ),
    .IN2(_1029_),
    .IN3(_2545_));
 NND200 _6009_ (.OUT1(_2547_),
    .IN1(hfn_buf_67_L0_net_4),
    .IN2(hfn_buf_57_L0_net_2));
 ADNR00 _6010_ (.OUT1(_2548_),
    .IN1(\u_core.u_dsp_sequencer.d_prev[16] ),
    .IN2(_2320_),
    .IN3(hfn_buf_6_L0_net_3));
 MX2100 _6011_ (.S(hfn_buf_10_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.d_prev[16] ),
    .OUT1(_2549_),
    .D1(\u_core.u_dsp_sequencer.pred_out[16] ));
 AOI400 _6012_ (.OUT1(_2550_),
    .IN1(_2547_),
    .IN2(_2548_),
    .IN3(_2549_),
    .IN4(hfn_buf_6_L0_net_4));
 NND200 _6013_ (.OUT1(_2551_),
    .IN1(hfn_buf_93_L0_net_1),
    .IN2(_2550_));
 OR2100 _6014_ (.OUT1(_2552_),
    .IN1(_2546_),
    .IN2(_2551_));
 AND200 _6015_ (.OUT1(_2553_),
    .IN1(_2546_),
    .IN2(_2551_));
 ADNR00 _6016_ (.OUT1(_2554_),
    .IN1(_2531_),
    .IN2(_2536_),
    .IN3(_2521_));
 ADNR00 _6017_ (.OUT1(_2555_),
    .IN1(_2525_),
    .IN2(_2554_),
    .IN3(_2537_));
 XOR300 _6018_ (.OUT1(_2556_),
    .IN1(_2546_),
    .IN2(_2551_),
    .IN3(_2555_));
 NND300 _6019_ (.OUT1(_2557_),
    .IN1(_2529_),
    .IN2(_2540_),
    .IN3(_2556_));
 XOR200 _6020_ (.OUT1(_2558_),
    .IN1(_2556_),
    .IN2(_2542_));
 NND201 _6021_ (.OUT1(_0412_),
    .IN1(_2544_),
    .IN2(_2558_));
 ORND00 _6022_ (.OUT1(_2559_),
    .IN1(_2553_),
    .IN2(_2555_),
    .IN3(_2552_));
 OR2100 _6023_ (.OUT1(_2560_),
    .IN1(_2557_),
    .IN2(_2559_));
 ADNR00 _6024_ (.OUT1(_2561_),
    .IN1(_2559_),
    .IN2(_2557_),
    .IN3(hfn_buf_13_L0_net_2));
 NOR200 _6025_ (.OUT1(_2562_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[15] ),
    .IN2(hfn_buf_93_L0_net_2));
 ADNR00 _6026_ (.OUT1(_0413_),
    .IN1(_2561_),
    .IN2(_2560_),
    .IN3(_2562_));
 NOR200 _6027_ (.OUT1(_2563_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[16] ),
    .IN2(hfn_buf_93_L0_net_3));
 NOR201 _6028_ (.OUT1(_0414_),
    .IN1(_2561_),
    .IN2(_2563_));
 AOI400 _6029_ (.OUT1(_2564_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[0] ),
    .IN2(hfn_buf_6_L0_net_5),
    .IN3(hfn_buf_12_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.s_reg[0] ));
 NOR200 _6030_ (.OUT1(_2565_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[0] ),
    .IN2(hfn_buf_93_L0_net_2));
 ADNR00 _6031_ (.OUT1(_0415_),
    .IN1(hfn_buf_93_L0_net_2),
    .IN2(_2564_),
    .IN3(_2565_));
 AOI400 _6032_ (.OUT1(_2566_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[1] ),
    .IN2(hfn_buf_6_L0_net_5),
    .IN3(hfn_buf_12_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.s_reg[1] ));
 MX2100 _6033_ (.S(hfn_buf_13_L0_net_0),
    .D0(_2566_),
    .OUT1(_0416_),
    .D1(_0705_));
 AOI400 _6034_ (.OUT1(_2567_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[2] ),
    .IN2(hfn_buf_6_L0_net_5),
    .IN3(hfn_buf_12_L0_net_3),
    .IN4(\u_core.u_dsp_sequencer.s_reg[2] ));
 MX2100 _6035_ (.S(hfn_buf_13_L0_net_1),
    .D0(_2567_),
    .OUT1(_0417_),
    .D1(_0704_));
 AOI400 _6036_ (.OUT1(_2568_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[3] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[3] ));
 MX2100 _6037_ (.S(hfn_buf_13_L0_net_2),
    .D0(_2568_),
    .OUT1(_0418_),
    .D1(_0703_));
 AOI400 _6038_ (.OUT1(_2569_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[4] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_3),
    .IN4(\u_core.u_dsp_sequencer.s_reg[4] ));
 MX2100 _6039_ (.S(hfn_buf_13_L0_net_1),
    .D0(_2569_),
    .OUT1(_0419_),
    .D1(_0702_));
 AOI400 _6040_ (.OUT1(_2570_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[5] ),
    .IN2(hfn_buf_6_L0_net_5),
    .IN3(hfn_buf_12_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.s_reg[5] ));
 MX2100 _6041_ (.S(hfn_buf_13_L0_net_1),
    .D0(_2570_),
    .OUT1(_0420_),
    .D1(_0701_));
 AOI400 _6042_ (.OUT1(_2571_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[6] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_3),
    .IN4(\u_core.u_dsp_sequencer.s_reg[6] ));
 MX2100 _6043_ (.S(hfn_buf_13_L0_net_1),
    .D0(_2571_),
    .OUT1(_0421_),
    .D1(_0700_));
 AOI400 _6044_ (.OUT1(_2572_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[7] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[7] ));
 MX2100 _6045_ (.S(hfn_buf_13_L0_net_2),
    .D0(_2572_),
    .OUT1(_0422_),
    .D1(_0699_));
 AOI400 _6046_ (.OUT1(_2573_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[8] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[8] ));
 MX2100 _6047_ (.S(hfn_buf_13_L0_net_2),
    .D0(_2573_),
    .OUT1(_0423_),
    .D1(_0698_));
 AOI400 _6048_ (.OUT1(_2574_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[9] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[9] ));
 MX2100 _6049_ (.S(hfn_buf_13_L0_net_3),
    .D0(_2574_),
    .OUT1(_0424_),
    .D1(_0697_));
 AOI400 _6050_ (.OUT1(_2575_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[10] ),
    .IN2(hfn_buf_6_L0_net_7),
    .IN3(hfn_buf_12_L0_net_5),
    .IN4(\u_core.u_dsp_sequencer.s_reg[10] ));
 MX2100 _6051_ (.S(hfn_buf_13_L0_net_3),
    .D0(_2575_),
    .OUT1(_0425_),
    .D1(_0696_));
 AOI400 _6052_ (.OUT1(_2576_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[11] ),
    .IN2(hfn_buf_6_L0_net_7),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[11] ));
 MX2100 _6053_ (.S(hfn_buf_13_L0_net_3),
    .D0(_2576_),
    .OUT1(_0426_),
    .D1(_0695_));
 AOI400 _6054_ (.OUT1(_2577_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[12] ),
    .IN2(hfn_buf_6_L0_net_7),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[12] ));
 MX2100 _6055_ (.S(hfn_buf_13_L0_net_3),
    .D0(_2577_),
    .OUT1(_0427_),
    .D1(_0694_));
 AOI400 _6056_ (.OUT1(_2578_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[13] ),
    .IN2(hfn_buf_6_L0_net_7),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[13] ));
 NOR200 _6057_ (.OUT1(_2579_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ),
    .IN2(hfn_buf_93_L0_net_3));
 ADNR00 _6058_ (.OUT1(_0428_),
    .IN1(hfn_buf_93_L0_net_3),
    .IN2(_2578_),
    .IN3(_2579_));
 AOI400 _6059_ (.OUT1(_2580_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[14] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_4),
    .IN4(\u_core.u_dsp_sequencer.s_reg[14] ));
 MX2100 _6060_ (.S(hfn_buf_13_L0_net_2),
    .D0(_2580_),
    .OUT1(_0429_),
    .D1(_0693_));
 AOI400 _6061_ (.OUT1(_2581_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[15] ),
    .IN2(hfn_buf_6_L0_net_6),
    .IN3(hfn_buf_12_L0_net_3),
    .IN4(\u_core.u_dsp_sequencer.s_reg[15] ));
 NOR200 _6062_ (.OUT1(_2582_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ),
    .IN2(hfn_buf_93_L0_net_2));
 ADNR00 _6063_ (.OUT1(_0430_),
    .IN1(hfn_buf_93_L0_net_2),
    .IN2(_2581_),
    .IN3(_2582_));
 AOI400 _6064_ (.OUT1(_2583_),
    .IN1(\u_core.u_dsp_sequencer.x_e_save[16] ),
    .IN2(hfn_buf_6_L0_net_5),
    .IN3(hfn_buf_12_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.s_reg[16] ));
 MX2100 _6065_ (.S(hfn_buf_13_L0_net_1),
    .D0(_2583_),
    .OUT1(_0431_),
    .D1(_0692_));
 MX2100 _6066_ (.S(hfn_buf_13_L0_net_1),
    .D0(_0854_),
    .OUT1(_0432_),
    .D1(hfn_buf_2_L0_net_0));
 NOR200 _6067_ (.OUT1(_2584_),
    .IN1(hfn_buf_3_L0_net_0),
    .IN2(_0112_));
 OR3100 _6068_ (.OUT1(_2585_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[2] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ));
 OR2100 _6069_ (.OUT1(_2586_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[3] ),
    .IN2(_2585_));
 OR2100 _6070_ (.OUT1(_2587_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[4] ),
    .IN2(_2586_));
 OR2100 _6071_ (.OUT1(_2588_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[5] ),
    .IN2(_2587_));
 OR2100 _6072_ (.OUT1(_2589_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[6] ),
    .IN2(_2588_));
 NOR200 _6073_ (.OUT1(_2590_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ),
    .IN2(_2589_));
 NOR400 _6074_ (.OUT1(_2591_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[9] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[8] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ),
    .IN4(_2589_));
 NND200 _6075_ (.OUT1(_2592_),
    .IN1(_0706_),
    .IN2(_2591_));
 OR2100 _6076_ (.OUT1(_2593_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[11] ),
    .IN2(_2592_));
 OR2100 _6077_ (.OUT1(_2594_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[12] ),
    .IN2(_2593_));
 OR2100 _6078_ (.OUT1(_2595_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[13] ),
    .IN2(_2594_));
 OR2100 _6079_ (.OUT1(_2596_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[14] ),
    .IN2(_2595_));
 NND200 _6080_ (.OUT1(_2597_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[15] ),
    .IN2(_2596_));
 NOR200 _6081_ (.OUT1(_2598_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[15] ),
    .IN2(_2596_));
 NOR200 _6082_ (.OUT1(_2599_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .IN2(_2598_));
 ADNR00 _6083_ (.OUT1(_2600_),
    .IN1(_2597_),
    .IN2(_2599_),
    .IN3(_2584_));
 OR2100 _6084_ (.OUT1(_2601_),
    .IN1(_0111_),
    .IN2(_2600_));
 NND200 _6085_ (.OUT1(_2602_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[14] ),
    .IN2(_2595_));
 NND200 _6086_ (.OUT1(_2603_),
    .IN1(_2596_),
    .IN2(_2602_));
 MX2100 _6087_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2603_),
    .OUT1(_2604_),
    .D1(_0113_));
 AND200 _6088_ (.OUT1(_2605_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[14] ),
    .IN2(_2604_));
 NOR200 _6089_ (.OUT1(_2606_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[14] ),
    .IN2(_2604_));
 OR2100 _6090_ (.OUT1(_2607_),
    .IN1(_2605_),
    .IN2(_2606_));
 NND200 _6091_ (.OUT1(_2608_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[13] ),
    .IN2(_2594_));
 NND200 _6092_ (.OUT1(_2609_),
    .IN1(_2595_),
    .IN2(_2608_));
 MX2100 _6093_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2609_),
    .OUT1(_2610_),
    .D1(_0114_));
 NND200 _6094_ (.OUT1(_2611_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[13] ),
    .IN2(_2610_));
 XOR200 _6095_ (.OUT1(_2612_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[13] ),
    .IN2(_2610_));
 AND200 _6096_ (.OUT1(_2613_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[12] ),
    .IN2(_2593_));
 NND200 _6097_ (.OUT1(_2614_),
    .IN1(hfn_buf_3_L0_net_1),
    .IN2(_2594_));
 OAI400 _6098_ (.OUT1(_2615_),
    .IN1(hfn_buf_3_L0_net_1),
    .IN2(_0115_),
    .IN3(_2613_),
    .IN4(_2614_));
 AND200 _6099_ (.OUT1(_2616_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[12] ),
    .IN2(_2615_));
 AND200 _6100_ (.OUT1(_2617_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[11] ),
    .IN2(_2592_));
 NND200 _6101_ (.OUT1(_2618_),
    .IN1(hfn_buf_3_L0_net_1),
    .IN2(_2593_));
 OAI400 _6102_ (.OUT1(_2619_),
    .IN1(hfn_buf_3_L0_net_1),
    .IN2(_0116_),
    .IN3(_2617_),
    .IN4(_2618_));
 NND200 _6103_ (.OUT1(_2620_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[11] ),
    .IN2(_2619_));
 XOR200 _6104_ (.OUT1(_2621_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[11] ),
    .IN2(_2619_));
 NOR200 _6105_ (.OUT1(_2622_),
    .IN1(_0706_),
    .IN2(_2591_));
 NND200 _6106_ (.OUT1(_2623_),
    .IN1(hfn_buf_3_L0_net_0),
    .IN2(_2592_));
 OAI400 _6107_ (.OUT1(_2624_),
    .IN1(hfn_buf_3_L0_net_0),
    .IN2(_0117_),
    .IN3(_2622_),
    .IN4(_2623_));
 NND200 _6108_ (.OUT1(_2625_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[10] ),
    .IN2(_2624_));
 INVR00 _6109_ (.OUT1(_2626_),
    .IN1(_2625_));
 NOR200 _6110_ (.OUT1(_2627_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[10] ),
    .IN2(_2624_));
 NOR200 _6111_ (.OUT1(_2628_),
    .IN1(_2626_),
    .IN2(_2627_));
 INVR00 _6112_ (.OUT1(_2629_),
    .IN1(_2628_));
 NND200 _6113_ (.OUT1(_2630_),
    .IN1(_0119_),
    .IN2(_2590_));
 XNR200 _6114_ (.OUT1(_2631_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[9] ),
    .IN2(_2630_));
 MX2100 _6115_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2631_),
    .OUT1(_2632_),
    .D1(_0118_));
 NND200 _6116_ (.OUT1(_2633_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[9] ),
    .IN2(_2632_));
 XOR200 _6117_ (.OUT1(_2634_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[9] ),
    .IN2(_2632_));
 NOR200 _6118_ (.OUT1(_2635_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .IN2(_2590_));
 XNR200 _6119_ (.OUT1(_2636_),
    .IN1(_0119_),
    .IN2(_2635_));
 NND200 _6120_ (.OUT1(_2637_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[8] ),
    .IN2(_2636_));
 INVR00 _6121_ (.OUT1(_2638_),
    .IN1(_2637_));
 NND200 _6122_ (.OUT1(_2639_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ),
    .IN2(_2589_));
 NOR200 _6123_ (.OUT1(_2640_),
    .IN1(hfn_buf_3_L0_net_1),
    .IN2(_0121_));
 ADNR00 _6124_ (.OUT1(_2641_),
    .IN1(_2635_),
    .IN2(_2639_),
    .IN3(_2640_));
 NOR200 _6125_ (.OUT1(_2642_),
    .IN1(_0120_),
    .IN2(_2641_));
 NND200 _6126_ (.OUT1(_2643_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[6] ),
    .IN2(_2588_));
 NND200 _6127_ (.OUT1(_2644_),
    .IN1(_2589_),
    .IN2(_2643_));
 MX2100 _6128_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2644_),
    .OUT1(_2645_),
    .D1(_0122_));
 NND200 _6129_ (.OUT1(_2646_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[6] ),
    .IN2(_2645_));
 XOR200 _6130_ (.OUT1(_2647_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[6] ),
    .IN2(_2645_));
 NND200 _6131_ (.OUT1(_2648_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[5] ),
    .IN2(_2587_));
 NND200 _6132_ (.OUT1(_2649_),
    .IN1(_2588_),
    .IN2(_2648_));
 MX2100 _6133_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2649_),
    .OUT1(_2650_),
    .D1(_0123_));
 AND200 _6134_ (.OUT1(_2651_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[5] ),
    .IN2(_2650_));
 NOR200 _6135_ (.OUT1(_2652_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[5] ),
    .IN2(_2650_));
 OR2100 _6136_ (.OUT1(_2653_),
    .IN1(_2651_),
    .IN2(_2652_));
 NND200 _6137_ (.OUT1(_2654_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[4] ),
    .IN2(_2586_));
 NND200 _6138_ (.OUT1(_2655_),
    .IN1(_2587_),
    .IN2(_2654_));
 MX2100 _6139_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2655_),
    .OUT1(_2656_),
    .D1(_0124_));
 NND200 _6140_ (.OUT1(_2657_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[4] ),
    .IN2(_2656_));
 XOR200 _6141_ (.OUT1(_2658_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[4] ),
    .IN2(_2656_));
 NND200 _6142_ (.OUT1(_2659_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[3] ),
    .IN2(_2585_));
 NND300 _6143_ (.OUT1(_2660_),
    .IN1(hfn_buf_3_L0_net_0),
    .IN2(_2586_),
    .IN3(_2659_));
 ORND00 _6144_ (.OUT1(_2661_),
    .IN1(hfn_buf_3_L0_net_0),
    .IN2(_0126_),
    .IN3(_2660_));
 AND200 _6145_ (.OUT1(_2662_),
    .IN1(_2661_),
    .IN2(_0711_));
 ORND00 _6146_ (.OUT1(_2663_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ),
    .IN3(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[2] ));
 NND200 _6147_ (.OUT1(_2664_),
    .IN1(_2585_),
    .IN2(_2663_));
 MX2100 _6148_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2664_),
    .OUT1(_2665_),
    .D1(_0127_));
 NND200 _6149_ (.OUT1(_2666_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[2] ),
    .IN2(_2665_));
 XOR200 _6150_ (.OUT1(_2667_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[2] ),
    .IN2(_2665_));
 XNR200 _6151_ (.OUT1(_2668_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ));
 MX2100 _6152_ (.S(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .D0(_2668_),
    .OUT1(_2669_),
    .D1(_0128_));
 AND200 _6153_ (.OUT1(_2670_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ),
    .IN2(_2669_));
 NND200 _6154_ (.OUT1(_2671_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ),
    .IN2(_2669_));
 NOR200 _6155_ (.OUT1(_2672_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ),
    .IN2(_2669_));
 NOR200 _6156_ (.OUT1(_2673_),
    .IN1(_2670_),
    .IN2(_2672_));
 NND200 _6157_ (.OUT1(_2674_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[0] ));
 ORND00 _6158_ (.OUT1(_2675_),
    .IN1(_2672_),
    .IN2(_2674_),
    .IN3(_2671_));
 NND200 _6159_ (.OUT1(_2676_),
    .IN1(_2667_),
    .IN2(_2675_));
 NOR200 _6160_ (.OUT1(_2677_),
    .IN1(_0711_),
    .IN2(_2661_));
 OR2100 _6161_ (.OUT1(_2678_),
    .IN1(_2662_),
    .IN2(_2677_));
 ADNR00 _6162_ (.OUT1(_2679_),
    .IN1(_2666_),
    .IN2(_2676_),
    .IN3(_2678_));
 ORND00 _6163_ (.OUT1(_2680_),
    .IN1(_2662_),
    .IN2(_2679_),
    .IN3(_2658_));
 ADNR00 _6164_ (.OUT1(_2681_),
    .IN1(_2657_),
    .IN2(_2680_),
    .IN3(_2653_));
 ORND00 _6165_ (.OUT1(_2682_),
    .IN1(_2651_),
    .IN2(_2681_),
    .IN3(_2647_));
 XNR200 _6166_ (.OUT1(_2683_),
    .IN1(_0120_),
    .IN2(_2641_));
 ADNR00 _6167_ (.OUT1(_2684_),
    .IN1(_2646_),
    .IN2(_2682_),
    .IN3(_2683_));
 NOR201 _6168_ (.OUT1(_2685_),
    .IN1(_2642_),
    .IN2(_2684_));
 OR2100 _6169_ (.OUT1(_2686_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[8] ),
    .IN2(_2636_));
 NND200 _6170_ (.OUT1(_2687_),
    .IN1(_2637_),
    .IN2(_2686_));
 NOR201 _6171_ (.OUT1(_2688_),
    .IN1(_2685_),
    .IN2(_2687_));
 ORND00 _6172_ (.OUT1(_2689_),
    .IN1(_2638_),
    .IN2(_2688_),
    .IN3(_2634_));
 ADNR00 _6173_ (.OUT1(_2690_),
    .IN1(_2633_),
    .IN2(_2689_),
    .IN3(_2629_));
 ORND00 _6174_ (.OUT1(_2691_),
    .IN1(_2626_),
    .IN2(_2690_),
    .IN3(_2621_));
 NND200 _6175_ (.OUT1(_2692_),
    .IN1(_2620_),
    .IN2(_2691_));
 NOR200 _6176_ (.OUT1(_2693_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[12] ),
    .IN2(_2615_));
 OR2100 _6177_ (.OUT1(_2694_),
    .IN1(_2616_),
    .IN2(_2693_));
 ADNR00 _6178_ (.OUT1(_2695_),
    .IN1(_2620_),
    .IN2(_2691_),
    .IN3(_2694_));
 ORND00 _6179_ (.OUT1(_2696_),
    .IN1(_2695_),
    .IN2(_2616_),
    .IN3(_2612_));
 ADNR00 _6180_ (.OUT1(_2697_),
    .IN1(_2611_),
    .IN2(_2696_),
    .IN3(_2607_));
 NND200 _6181_ (.OUT1(_2698_),
    .IN1(_0111_),
    .IN2(_2600_));
 AND200 _6182_ (.OUT1(_2699_),
    .IN1(_2601_),
    .IN2(_2698_));
 ORND00 _6183_ (.OUT1(_2700_),
    .IN1(_2605_),
    .IN2(_2697_),
    .IN3(_2699_));
 NOR200 _6184_ (.OUT1(_2701_),
    .IN1(_0110_),
    .IN2(hfn_buf_3_L0_net_0));
 NOR300 _6185_ (.OUT1(_2702_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[16] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .IN3(_2598_));
 NOR200 _6186_ (.OUT1(_2703_),
    .IN1(_2701_),
    .IN2(_2702_));
 NND300 _6187_ (.OUT1(_2704_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[16] ),
    .IN2(hfn_buf_3_L0_net_0),
    .IN3(_2598_));
 NND200 _6188_ (.OUT1(_2705_),
    .IN1(_2703_),
    .IN2(_2704_));
 XNR200 _6189_ (.OUT1(_2706_),
    .IN1(_0710_),
    .IN2(_2705_));
 ADNR00 _6190_ (.OUT1(_2707_),
    .IN1(_2601_),
    .IN2(_2700_),
    .IN3(_2706_));
 AND300 _6191_ (.OUT1(_2708_),
    .IN1(_2601_),
    .IN2(_2700_),
    .IN3(_2706_));
 NOR200 _6192_ (.OUT1(_2709_),
    .IN1(_2707_),
    .IN2(_2708_));
 ADNR00 _6193_ (.OUT1(_2710_),
    .IN1(_0710_),
    .IN2(_2705_),
    .IN3(_2707_));
 XNR200 _6194_ (.OUT1(_2711_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[16] ),
    .IN2(_2703_));
 XOR200 _6195_ (.OUT1(_2712_),
    .IN1(_2710_),
    .IN2(_2711_));
 ADNR00 _6196_ (.OUT1(_2713_),
    .IN1(_2709_),
    .IN2(_2712_),
    .IN3(_0718_));
 NOR200 _6197_ (.OUT1(_2714_),
    .IN1(_2709_),
    .IN2(_2712_));
 OR2100 _6198_ (.OUT1(_2715_),
    .IN1(_2712_),
    .IN2(_2709_));
 OR2100 _6199_ (.OUT1(_2716_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[0] ));
 NND300 _6200_ (.OUT1(_2717_),
    .IN1(_2674_),
    .IN2(_2715_),
    .IN3(_2716_));
 NOR200 _6201_ (.OUT1(_2718_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[0] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6202_ (.OUT1(_0433_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2717_),
    .IN3(_2718_));
 XNR200 _6203_ (.OUT1(_2719_),
    .IN1(_2673_),
    .IN2(_2674_));
 NND200 _6204_ (.OUT1(_2720_),
    .IN1(net3),
    .IN2(_2719_));
 AOI400 _6205_ (.OUT1(_0434_),
    .IN1(_0652_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_0),
    .IN4(_2720_));
 XOR200 _6206_ (.OUT1(_2721_),
    .IN1(_2667_),
    .IN2(_2675_));
 NND200 _6207_ (.OUT1(_2722_),
    .IN1(net3),
    .IN2(_2721_));
 NOR200 _6208_ (.OUT1(_2723_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[2] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6209_ (.OUT1(_0435_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2722_),
    .IN3(_2723_));
 AND300 _6210_ (.OUT1(_2724_),
    .IN1(_2666_),
    .IN2(_2676_),
    .IN3(_2678_));
 OR3100 _6211_ (.OUT1(_2725_),
    .IN1(_2679_),
    .IN2(_2714_),
    .IN3(_2724_));
 NOR200 _6212_ (.OUT1(_2726_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[3] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6213_ (.OUT1(_0436_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2725_),
    .IN3(_2726_));
 OR3100 _6214_ (.OUT1(_2727_),
    .IN1(_2658_),
    .IN2(_2662_),
    .IN3(_2679_));
 NND300 _6215_ (.OUT1(_2728_),
    .IN1(_2680_),
    .IN2(_2715_),
    .IN3(_2727_));
 NOR200 _6216_ (.OUT1(_2729_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[4] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6217_ (.OUT1(_0437_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2728_),
    .IN3(_2729_));
 AND300 _6218_ (.OUT1(_2730_),
    .IN1(_2653_),
    .IN2(_2657_),
    .IN3(_2680_));
 OR3100 _6219_ (.OUT1(_2731_),
    .IN1(_2681_),
    .IN2(_2714_),
    .IN3(_2730_));
 AOI400 _6220_ (.OUT1(_0438_),
    .IN1(_0657_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_1),
    .IN4(_2731_));
 OR3100 _6221_ (.OUT1(_2732_),
    .IN1(_2647_),
    .IN2(_2651_),
    .IN3(_2681_));
 NND300 _6222_ (.OUT1(_2733_),
    .IN1(_2682_),
    .IN2(net3),
    .IN3(_2732_));
 NOR200 _6223_ (.OUT1(_2734_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[6] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6224_ (.OUT1(_0439_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2733_),
    .IN3(_2734_));
 AND300 _6225_ (.OUT1(_2735_),
    .IN1(_2646_),
    .IN2(_2682_),
    .IN3(_2683_));
 OR3100 _6226_ (.OUT1(_2736_),
    .IN1(_2684_),
    .IN2(_2714_),
    .IN3(_2735_));
 AOI400 _6227_ (.OUT1(_0440_),
    .IN1(_0662_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_1),
    .IN4(_2736_));
 AND200 _6228_ (.OUT1(_2737_),
    .IN1(_2685_),
    .IN2(_2687_));
 OR3100 _6229_ (.OUT1(_2738_),
    .IN1(_2688_),
    .IN2(_2714_),
    .IN3(_2737_));
 NOR200 _6230_ (.OUT1(_2739_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[8] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6231_ (.OUT1(_0441_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2738_),
    .IN3(_2739_));
 OR3100 _6232_ (.OUT1(_2740_),
    .IN1(_2634_),
    .IN2(_2638_),
    .IN3(_2688_));
 NND300 _6233_ (.OUT1(_2741_),
    .IN1(_2689_),
    .IN2(_2740_),
    .IN3(_2715_));
 AOI400 _6234_ (.OUT1(_0442_),
    .IN1(_0667_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_1),
    .IN4(_2741_));
 AND300 _6235_ (.OUT1(_2742_),
    .IN1(_2629_),
    .IN2(_2633_),
    .IN3(_2689_));
 OR3100 _6236_ (.OUT1(_2743_),
    .IN1(_2690_),
    .IN2(_2742_),
    .IN3(_2714_));
 AOI400 _6237_ (.OUT1(_0443_),
    .IN1(_0669_),
    .IN2(_0718_),
    .IN3(_2743_),
    .IN4(hfn_buf_58_L0_net_1));
 OR3100 _6238_ (.OUT1(_2744_),
    .IN1(_2621_),
    .IN2(_2626_),
    .IN3(_2690_));
 NND300 _6239_ (.OUT1(_2745_),
    .IN1(_2691_),
    .IN2(_2744_),
    .IN3(_2715_));
 AOI400 _6240_ (.OUT1(_0444_),
    .IN1(_0671_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_1),
    .IN4(_2745_));
 XNR200 _6241_ (.OUT1(_2746_),
    .IN1(_2692_),
    .IN2(_2694_));
 NND200 _6242_ (.OUT1(_2747_),
    .IN1(net3),
    .IN2(_2746_));
 NOR200 _6243_ (.OUT1(_2748_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[12] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6244_ (.OUT1(_0445_),
    .IN1(hfn_buf_58_L0_net_1),
    .IN2(_2747_),
    .IN3(_2748_));
 OR3100 _6245_ (.OUT1(_2749_),
    .IN1(_2612_),
    .IN2(_2616_),
    .IN3(_2695_));
 AOI400 _6246_ (.OUT1(_2750_),
    .IN1(_2709_),
    .IN2(_2712_),
    .IN3(_2749_),
    .IN4(_2696_));
 NND200 _6247_ (.OUT1(_2751_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ),
    .IN2(net3));
 OAI400 _6248_ (.OUT1(_0446_),
    .IN1(_0674_),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ),
    .IN3(_2750_),
    .IN4(_2751_));
 AND300 _6249_ (.OUT1(_2752_),
    .IN1(_2607_),
    .IN2(_2611_),
    .IN3(_2696_));
 OR3100 _6250_ (.OUT1(_2753_),
    .IN1(_2697_),
    .IN2(_2714_),
    .IN3(_2752_));
 NOR200 _6251_ (.OUT1(_2754_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[14] ),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ));
 ADNR00 _6252_ (.OUT1(_0447_),
    .IN1(hfn_buf_58_L0_net_0),
    .IN2(_2753_),
    .IN3(_2754_));
 OR3100 _6253_ (.OUT1(_2755_),
    .IN1(_2605_),
    .IN2(_2697_),
    .IN3(_2699_));
 NND300 _6254_ (.OUT1(_2756_),
    .IN1(_2700_),
    .IN2(_2755_),
    .IN3(_2715_));
 AOI400 _6255_ (.OUT1(_0448_),
    .IN1(_0677_),
    .IN2(_0718_),
    .IN3(hfn_buf_58_L0_net_1),
    .IN4(_2756_));
 NND200 _6256_ (.OUT1(_2757_),
    .IN1(\u_core.u_dsp_sequencer.pred_out[16] ),
    .IN2(_0718_));
 ORND00 _6257_ (.OUT1(_0449_),
    .IN1(_0718_),
    .IN2(_2712_),
    .IN3(_2757_));
 NND200 _6258_ (.OUT1(_2758_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[0] ),
    .IN2(_1071_));
 OR2100 _6259_ (.OUT1(_2759_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[0] ),
    .IN2(hfn_buf_5_L0_net_2));
 ORND00 _6260_ (.OUT1(_2760_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ),
    .IN2(hfn_buf_17_L0_net_0),
    .IN3(hfn_buf_12_L0_net_1));
 MX2100 _6261_ (.S(hfn_buf_14_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[0] ),
    .OUT1(_2761_),
    .D1(hfn_buf_66_L0_net_1));
 OR3100 _6262_ (.OUT1(_2762_),
    .IN1(hfn_buf_5_L0_net_1),
    .IN2(_1039_),
    .IN3(_2761_));
 AOI400 _6263_ (.OUT1(_2763_),
    .IN1(hfn_buf_5_L0_net_1),
    .IN2(_2758_),
    .IN3(_2760_),
    .IN4(_2762_));
 NND200 _6264_ (.OUT1(_2764_),
    .IN1(_2759_),
    .IN2(_2763_));
 NND200 _6265_ (.OUT1(_2765_),
    .IN1(hfn_buf_68_L0_net_0),
    .IN2(hfn_buf_14_L0_net_0));
 ORND00 _6266_ (.OUT1(_2766_),
    .IN1(_0683_),
    .IN2(hfn_buf_14_L0_net_0),
    .IN3(_2765_));
 AND300 _6267_ (.OUT1(_2767_),
    .IN1(hfn_buf_6_L0_net_3),
    .IN2(_1038_),
    .IN3(_2766_));
 NND300 _6268_ (.OUT1(_2768_),
    .IN1(hfn_buf_6_L0_net_4),
    .IN2(_1038_),
    .IN3(_2766_));
 MX2100 _6269_ (.S(hfn_buf_17_L0_net_0),
    .D0(_0682_),
    .OUT1(_2769_),
    .D1(_0681_));
 AND300 _6270_ (.OUT1(_2770_),
    .IN1(hfn_buf_12_L0_net_0),
    .IN2(_1071_),
    .IN3(_2769_));
 NND300 _6271_ (.OUT1(_2771_),
    .IN1(hfn_buf_12_L0_net_1),
    .IN2(_1071_),
    .IN3(_2769_));
 NND200 _6272_ (.OUT1(_2772_),
    .IN1(_2768_),
    .IN2(_2771_));
 NOR300 _6273_ (.OUT1(_2773_),
    .IN1(_0681_),
    .IN2(_1026_),
    .IN3(_1072_));
 NND300 _6274_ (.OUT1(_2774_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[1] ),
    .IN2(hfn_buf_12_L0_net_0),
    .IN3(_1071_));
 NND200 _6275_ (.OUT1(_2775_),
    .IN1(_1947_),
    .IN2(_2774_));
 OAI400 _6276_ (.OUT1(_2776_),
    .IN1(_2767_),
    .IN2(_2770_),
    .IN3(_2773_),
    .IN4(_1946_));
 NND400 _6277_ (.OUT1(_2777_),
    .IN1(_1947_),
    .IN2(_2768_),
    .IN3(_2771_),
    .IN4(_2774_));
 NND400 _6278_ (.OUT1(_2778_),
    .IN1(_2759_),
    .IN2(_2763_),
    .IN3(_2776_),
    .IN4(_2777_));
 XOR300 _6279_ (.OUT1(_2779_),
    .IN1(_2764_),
    .IN2(_2772_),
    .IN3(_2775_));
 NND200 _6280_ (.OUT1(_2780_),
    .IN1(hfn_buf_20_L0_net_0),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ));
 NND200 _6281_ (.OUT1(_0450_),
    .IN1(_2779_),
    .IN2(_2780_));
 AOI400 _6282_ (.OUT1(_2781_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[2] ),
    .IN2(hfn_buf_15_L0_net_1),
    .IN3(hfn_buf_18_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[2] ));
 MX2100 _6283_ (.S(hfn_buf_14_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[2] ),
    .OUT1(_2782_),
    .D1(\u_core.buf_rd_data[2] ));
 INVR00 _6284_ (.OUT1(_2783_),
    .IN1(_2782_));
 MX2100 _6285_ (.S(hfn_buf_17_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .OUT1(_2784_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[2] ));
 INVR00 _6286_ (.OUT1(_2785_),
    .IN1(_2784_));
 AOI400 _6287_ (.OUT1(_2786_),
    .IN1(hfn_buf_15_L0_net_1),
    .IN2(_2783_),
    .IN3(_2785_),
    .IN4(hfn_buf_18_L0_net_0));
 OR2100 _6288_ (.OUT1(_2787_),
    .IN1(_2781_),
    .IN2(_2786_));
 INVR00 _6289_ (.OUT1(_2788_),
    .IN1(_2787_));
 XNR200 _6290_ (.OUT1(_2789_),
    .IN1(_2781_),
    .IN2(_2786_));
 AND300 _6291_ (.OUT1(_2790_),
    .IN1(_2776_),
    .IN2(_2778_),
    .IN3(_2789_));
 ADNR00 _6292_ (.OUT1(_2791_),
    .IN1(_2776_),
    .IN2(_2778_),
    .IN3(_2789_));
 NND200 _6293_ (.OUT1(_2792_),
    .IN1(hfn_buf_20_L0_net_1),
    .IN2(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ));
 ORND00 _6294_ (.OUT1(_0451_),
    .IN1(_2790_),
    .IN2(_2791_),
    .IN3(_2792_));
 MX2100 _6295_ (.S(hfn_buf_14_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[3] ),
    .OUT1(_2793_),
    .D1(\u_core.buf_rd_data[3] ));
 NOR200 _6296_ (.OUT1(_2794_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2793_));
 MX2100 _6297_ (.S(hfn_buf_17_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .OUT1(_2795_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[3] ));
 NOR200 _6298_ (.OUT1(_2796_),
    .IN1(_2795_),
    .IN2(hfn_buf_19_L0_net_0));
 NOR200 _6299_ (.OUT1(_2797_),
    .IN1(_2794_),
    .IN2(_2796_));
 NND200 _6300_ (.OUT1(_2798_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[3] ),
    .IN2(hfn_buf_18_L0_net_0));
 NND200 _6301_ (.OUT1(_2799_),
    .IN1(_1950_),
    .IN2(_2798_));
 ORND00 _6302_ (.OUT1(_2800_),
    .IN1(_2794_),
    .IN2(_2796_),
    .IN3(_2799_));
 XNR200 _6303_ (.OUT1(_2801_),
    .IN1(_2797_),
    .IN2(_2799_));
 OR3100 _6304_ (.OUT1(_2802_),
    .IN1(_2788_),
    .IN2(_2791_),
    .IN3(_2801_));
 ORND00 _6305_ (.OUT1(_2803_),
    .IN1(_2788_),
    .IN2(_2791_),
    .IN3(_2801_));
 AND201 _6306_ (.OUT1(_2804_),
    .IN1(_2803_),
    .IN2(_2802_));
 AND200 _6307_ (.OUT1(_2805_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[2] ),
    .IN2(hfn_buf_20_L0_net_1));
 OR2101 _6308_ (.OUT1(_0452_),
    .IN1(_2804_),
    .IN2(_2805_));
 AOI400 _6309_ (.OUT1(_2806_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[4] ),
    .IN2(hfn_buf_15_L0_net_1),
    .IN3(hfn_buf_18_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[4] ));
 MX2100 _6310_ (.S(hfn_buf_14_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.x_e0[4] ),
    .OUT1(_2807_),
    .D1(\u_core.buf_rd_data[4] ));
 NOR200 _6311_ (.OUT1(_2808_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2807_));
 MX2100 _6312_ (.S(hfn_buf_17_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .OUT1(_2809_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[4] ));
 NOR200 _6313_ (.OUT1(_2810_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2809_));
 NOR200 _6314_ (.OUT1(_2811_),
    .IN1(_2808_),
    .IN2(_2810_));
 OR2100 _6315_ (.OUT1(_2812_),
    .IN1(_2806_),
    .IN2(_2811_));
 INVR00 _6316_ (.OUT1(_2813_),
    .IN1(_2812_));
 XOR200 _6317_ (.OUT1(_2814_),
    .IN1(_2806_),
    .IN2(_2811_));
 INVR00 _6318_ (.OUT1(_2815_),
    .IN1(_2814_));
 AND300 _6319_ (.OUT1(_2816_),
    .IN1(_2800_),
    .IN2(_2803_),
    .IN3(_2815_));
 ADNR00 _6320_ (.OUT1(_2817_),
    .IN1(_2803_),
    .IN2(_2800_),
    .IN3(_2815_));
 NND200 _6321_ (.OUT1(_2818_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[3] ),
    .IN2(hfn_buf_20_L0_net_1));
 ORND00 _6322_ (.OUT1(_0453_),
    .IN1(_2817_),
    .IN2(_2816_),
    .IN3(_2818_));
 MX2100 _6323_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[5] ),
    .OUT1(_2819_),
    .D1(\u_core.buf_rd_data[5] ));
 NOR200 _6324_ (.OUT1(_2820_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2819_));
 MX2100 _6325_ (.S(hfn_buf_17_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .OUT1(_2821_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[5] ));
 NOR200 _6326_ (.OUT1(_2822_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2821_));
 NOR200 _6327_ (.OUT1(_2823_),
    .IN1(_2820_),
    .IN2(_2822_));
 NND200 _6328_ (.OUT1(_2824_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[5] ),
    .IN2(hfn_buf_18_L0_net_0));
 NND200 _6329_ (.OUT1(_2825_),
    .IN1(_1953_),
    .IN2(_2824_));
 ADNR00 _6330_ (.OUT1(_2826_),
    .IN1(_1953_),
    .IN2(_2824_),
    .IN3(_2823_));
 INVR00 _6331_ (.OUT1(_2827_),
    .IN1(_2826_));
 XNR200 _6332_ (.OUT1(_2828_),
    .IN1(_2823_),
    .IN2(_2825_));
 OR3100 _6333_ (.OUT1(_2829_),
    .IN1(_2813_),
    .IN2(_2817_),
    .IN3(_2828_));
 ORND00 _6334_ (.OUT1(_2830_),
    .IN1(_2817_),
    .IN2(_2813_),
    .IN3(_2828_));
 NND200 _6335_ (.OUT1(_2831_),
    .IN1(_2829_),
    .IN2(_2830_));
 ORND00 _6336_ (.OUT1(_0454_),
    .IN1(_0708_),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(_2831_));
 AOI400 _6337_ (.OUT1(_2832_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[6] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_18_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[6] ));
 MX2100 _6338_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[6] ),
    .OUT1(_2833_),
    .D1(\u_core.buf_rd_data[6] ));
 NOR200 _6339_ (.OUT1(_2834_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2833_));
 MX2100 _6340_ (.S(hfn_buf_17_L0_net_0),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .OUT1(_2835_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[6] ));
 NOR200 _6341_ (.OUT1(_2836_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2835_));
 NOR200 _6342_ (.OUT1(_2837_),
    .IN1(_2834_),
    .IN2(_2836_));
 OR2100 _6343_ (.OUT1(_2838_),
    .IN1(_2832_),
    .IN2(_2837_));
 INVR00 _6344_ (.OUT1(_2839_),
    .IN1(_2838_));
 NND200 _6345_ (.OUT1(_2840_),
    .IN1(_2832_),
    .IN2(_2837_));
 AND200 _6346_ (.OUT1(_2841_),
    .IN1(_2838_),
    .IN2(_2840_));
 INVR00 _6347_ (.OUT1(_2842_),
    .IN1(_2841_));
 AND300 _6348_ (.OUT1(_2843_),
    .IN1(_2827_),
    .IN2(_2830_),
    .IN3(_2842_));
 ADNR00 _6349_ (.OUT1(_2844_),
    .IN1(_2827_),
    .IN2(_2830_),
    .IN3(_2842_));
 NND200 _6350_ (.OUT1(_2845_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[5] ),
    .IN2(hfn_buf_20_L0_net_2));
 ORND00 _6351_ (.OUT1(_0455_),
    .IN1(_2843_),
    .IN2(_2844_),
    .IN3(_2845_));
 MX2100 _6352_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[7] ),
    .OUT1(_2846_),
    .D1(\u_core.buf_rd_data[7] ));
 NOR200 _6353_ (.OUT1(_2847_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2846_));
 MX2100 _6354_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .OUT1(_2848_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[7] ));
 NOR200 _6355_ (.OUT1(_2849_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2848_));
 NOR200 _6356_ (.OUT1(_2850_),
    .IN1(_2847_),
    .IN2(_2849_));
 NND200 _6357_ (.OUT1(_2851_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[7] ),
    .IN2(hfn_buf_18_L0_net_1));
 NND200 _6358_ (.OUT1(_2852_),
    .IN1(_1956_),
    .IN2(_2851_));
 ADNR00 _6359_ (.OUT1(_2853_),
    .IN1(_1956_),
    .IN2(_2851_),
    .IN3(_2850_));
 INVR00 _6360_ (.OUT1(_2854_),
    .IN1(_2853_));
 XNR200 _6361_ (.OUT1(_2855_),
    .IN1(_2850_),
    .IN2(_2852_));
 OR3100 _6362_ (.OUT1(_2856_),
    .IN1(_2839_),
    .IN2(_2844_),
    .IN3(_2855_));
 ORND00 _6363_ (.OUT1(_2857_),
    .IN1(_2844_),
    .IN2(_2839_),
    .IN3(_2855_));
 NND200 _6364_ (.OUT1(_2858_),
    .IN1(_2856_),
    .IN2(_2857_));
 ORND00 _6365_ (.OUT1(_0456_),
    .IN1(_0707_),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(_2858_));
 NND200 _6366_ (.OUT1(_2859_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ),
    .IN2(hfn_buf_20_L0_net_3));
 AOI400 _6367_ (.OUT1(_2860_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[8] ),
    .IN2(hfn_buf_15_L0_net_3),
    .IN3(hfn_buf_18_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[8] ));
 MX2100 _6368_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[8] ),
    .OUT1(_2861_),
    .D1(\u_core.buf_rd_data[8] ));
 NOR200 _6369_ (.OUT1(_2862_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2861_));
 MX2100 _6370_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .OUT1(_2863_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[8] ));
 NOR200 _6371_ (.OUT1(_2864_),
    .IN1(hfn_buf_19_L0_net_1),
    .IN2(_2863_));
 NOR200 _6372_ (.OUT1(_2865_),
    .IN1(_2862_),
    .IN2(_2864_));
 OR2100 _6373_ (.OUT1(_2866_),
    .IN1(_2860_),
    .IN2(_2865_));
 NND200 _6374_ (.OUT1(_2867_),
    .IN1(_2860_),
    .IN2(_2865_));
 NND200 _6375_ (.OUT1(_2868_),
    .IN1(_2866_),
    .IN2(_2867_));
 AND200 _6376_ (.OUT1(_2869_),
    .IN1(_2857_),
    .IN2(_2854_));
 AND201 _6377_ (.OUT1(_2870_),
    .IN1(_2868_),
    .IN2(_2869_));
 ADNR00 _6378_ (.OUT1(_2871_),
    .IN1(_2854_),
    .IN2(_2857_),
    .IN3(_2868_));
 ORND00 _6379_ (.OUT1(_0457_),
    .IN1(_2870_),
    .IN2(_2871_),
    .IN3(_2859_));
 MX2100 _6380_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[9] ),
    .OUT1(_2872_),
    .D1(\u_core.buf_rd_data[9] ));
 NOR200 _6381_ (.OUT1(_2873_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2872_));
 MX2100 _6382_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .OUT1(_2874_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[9] ));
 NOR200 _6383_ (.OUT1(_2875_),
    .IN1(hfn_buf_19_L0_net_1),
    .IN2(_2874_));
 NOR200 _6384_ (.OUT1(_2876_),
    .IN1(_2873_),
    .IN2(_2875_));
 AOI400 _6385_ (.OUT1(_2877_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[9] ),
    .IN2(hfn_buf_15_L0_net_3),
    .IN3(hfn_buf_18_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[9] ));
 NND200 _6386_ (.OUT1(_2878_),
    .IN1(_2876_),
    .IN2(_2877_));
 OR2100 _6387_ (.OUT1(_2879_),
    .IN1(_2876_),
    .IN2(_2877_));
 NND200 _6388_ (.OUT1(_2880_),
    .IN1(_2878_),
    .IN2(_2879_));
 ORND00 _6389_ (.OUT1(_2881_),
    .IN1(_2868_),
    .IN2(_2869_),
    .IN3(_2866_));
 XOR200 _6390_ (.OUT1(_2882_),
    .IN1(_2881_),
    .IN2(_2880_));
 NND200 _6391_ (.OUT1(_2883_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[8] ),
    .IN2(hfn_buf_20_L0_net_3));
 NND201 _6392_ (.OUT1(_0458_),
    .IN1(_2882_),
    .IN2(_2883_));
 NND200 _6393_ (.OUT1(_2884_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[10] ),
    .IN2(hfn_buf_18_L0_net_1));
 NND200 _6394_ (.OUT1(_2885_),
    .IN1(_1960_),
    .IN2(_2884_));
 MX2100 _6395_ (.S(hfn_buf_14_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.x_e0[10] ),
    .OUT1(_2886_),
    .D1(\u_core.buf_rd_data[10] ));
 MX2100 _6396_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .OUT1(_2887_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[10] ));
 OAI400 _6397_ (.OUT1(_2888_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2886_),
    .IN3(_2887_),
    .IN4(hfn_buf_19_L0_net_1));
 NND200 _6398_ (.OUT1(_2889_),
    .IN1(_2885_),
    .IN2(_2888_));
 OR2100 _6399_ (.OUT1(_2890_),
    .IN1(_2885_),
    .IN2(_2888_));
 NND200 _6400_ (.OUT1(_2891_),
    .IN1(_2889_),
    .IN2(_2890_));
 NND200 _6401_ (.OUT1(_2892_),
    .IN1(_2866_),
    .IN2(_2879_));
 ORND00 _6402_ (.OUT1(_2893_),
    .IN1(_2892_),
    .IN2(_2871_),
    .IN3(_2878_));
 AND200 _6403_ (.OUT1(_2894_),
    .IN1(_2891_),
    .IN2(_2893_));
 NOR200 _6404_ (.OUT1(_2895_),
    .IN1(_2891_),
    .IN2(_2893_));
 NND200 _6405_ (.OUT1(_2896_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[9] ),
    .IN2(hfn_buf_20_L0_net_3));
 ORND00 _6406_ (.OUT1(_0459_),
    .IN1(_2894_),
    .IN2(_2895_),
    .IN3(_2896_));
 MX2100 _6407_ (.S(hfn_buf_14_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.x_e0[11] ),
    .OUT1(_2897_),
    .D1(\u_core.buf_rd_data[11] ));
 NOR200 _6408_ (.OUT1(_2898_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2897_));
 MX2100 _6409_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .OUT1(_2899_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[11] ));
 NOR200 _6410_ (.OUT1(_2900_),
    .IN1(hfn_buf_19_L0_net_1),
    .IN2(_2899_));
 NOR200 _6411_ (.OUT1(_2901_),
    .IN1(_2898_),
    .IN2(_2900_));
 NND200 _6412_ (.OUT1(_2902_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[11] ),
    .IN2(hfn_buf_18_L0_net_1));
 NND200 _6413_ (.OUT1(_2903_),
    .IN1(_1962_),
    .IN2(_2902_));
 ADNR00 _6414_ (.OUT1(_2904_),
    .IN1(_1962_),
    .IN2(_2902_),
    .IN3(_2901_));
 NND300 _6415_ (.OUT1(_2905_),
    .IN1(_1962_),
    .IN2(_2901_),
    .IN3(_2902_));
 ORND00 _6416_ (.OUT1(_2906_),
    .IN1(_2891_),
    .IN2(_2893_),
    .IN3(_2889_));
 XOR300 _6417_ (.OUT1(_2907_),
    .IN1(_2901_),
    .IN2(_2903_),
    .IN3(_2906_));
 ORND00 _6418_ (.OUT1(_0460_),
    .IN1(_0706_),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(_2907_));
 NND200 _6419_ (.OUT1(_2908_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[11] ),
    .IN2(hfn_buf_20_L0_net_3));
 NND200 _6420_ (.OUT1(_2909_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[12] ),
    .IN2(hfn_buf_18_L0_net_2));
 NND200 _6421_ (.OUT1(_2910_),
    .IN1(_1964_),
    .IN2(_2909_));
 MX2100 _6422_ (.S(hfn_buf_14_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.x_e0[12] ),
    .OUT1(_2911_),
    .D1(\u_core.buf_rd_data[12] ));
 NOR200 _6423_ (.OUT1(_2912_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2911_));
 MX2100 _6424_ (.S(hfn_buf_17_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .OUT1(_2913_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[12] ));
 NOR200 _6425_ (.OUT1(_2914_),
    .IN1(hfn_buf_19_L0_net_1),
    .IN2(_2913_));
 NOR200 _6426_ (.OUT1(_2915_),
    .IN1(_2912_),
    .IN2(_2914_));
 INVR00 _6427_ (.OUT1(_2916_),
    .IN1(_2915_));
 XOR200 _6428_ (.OUT1(_2917_),
    .IN1(_2910_),
    .IN2(_2915_));
 ADNR00 _6429_ (.OUT1(_2918_),
    .IN1(_2905_),
    .IN2(_2906_),
    .IN3(_2904_));
 AND200 _6430_ (.OUT1(_2919_),
    .IN1(_2917_),
    .IN2(_2918_));
 NOR201 _6431_ (.OUT1(_2920_),
    .IN1(_2917_),
    .IN2(_2918_));
 ORND00 _6432_ (.OUT1(_0461_),
    .IN1(_2919_),
    .IN2(_2920_),
    .IN3(_2908_));
 MX2100 _6433_ (.S(hfn_buf_14_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.x_e0[13] ),
    .OUT1(_2921_),
    .D1(\u_core.buf_rd_data[13] ));
 NOR200 _6434_ (.OUT1(_2922_),
    .IN1(hfn_buf_16_L0_net_1),
    .IN2(_2921_));
 MX2100 _6435_ (.S(hfn_buf_17_L0_net_2),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .OUT1(_2923_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[13] ));
 NOR200 _6436_ (.OUT1(_2924_),
    .IN1(hfn_buf_19_L0_net_1),
    .IN2(_2923_));
 NOR200 _6437_ (.OUT1(_2925_),
    .IN1(_2922_),
    .IN2(_2924_));
 AOI400 _6438_ (.OUT1(_2926_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[13] ),
    .IN2(hfn_buf_15_L0_net_4),
    .IN3(hfn_buf_18_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[13] ));
 NND200 _6439_ (.OUT1(_2927_),
    .IN1(_2925_),
    .IN2(_2926_));
 INVR00 _6440_ (.OUT1(_2928_),
    .IN1(_2927_));
 OR2100 _6441_ (.OUT1(_2929_),
    .IN1(_2925_),
    .IN2(_2926_));
 NND200 _6442_ (.OUT1(_2930_),
    .IN1(_2927_),
    .IN2(_2929_));
 ADNR00 _6443_ (.OUT1(_2931_),
    .IN1(_2910_),
    .IN2(_2916_),
    .IN3(_2920_));
 NND200 _6444_ (.OUT1(_2932_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[12] ),
    .IN2(hfn_buf_20_L0_net_3));
 XNR200 _6445_ (.OUT1(_2933_),
    .IN1(_2931_),
    .IN2(_2930_));
 NND200 _6446_ (.OUT1(_0462_),
    .IN1(_2933_),
    .IN2(_2932_));
 NND200 _6447_ (.OUT1(_2934_),
    .IN1(\u_core.u_dsp_sequencer.hold_reg_even[14] ),
    .IN2(hfn_buf_18_L0_net_1));
 NND200 _6448_ (.OUT1(_2935_),
    .IN1(_1967_),
    .IN2(_2934_));
 MX2100 _6449_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[14] ),
    .OUT1(_2936_),
    .D1(\u_core.buf_rd_data[14] ));
 NOR200 _6450_ (.OUT1(_2937_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2936_));
 MX2100 _6451_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .OUT1(_2938_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[14] ));
 NOR200 _6452_ (.OUT1(_2939_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2938_));
 NOR200 _6453_ (.OUT1(_2940_),
    .IN1(_2937_),
    .IN2(_2939_));
 ORND00 _6454_ (.OUT1(_2941_),
    .IN1(_2937_),
    .IN2(_2939_),
    .IN3(_2935_));
 XNR200 _6455_ (.OUT1(_2942_),
    .IN1(_2935_),
    .IN2(_2940_));
 ORND00 _6456_ (.OUT1(_2943_),
    .IN1(_2931_),
    .IN2(_2928_),
    .IN3(_2929_));
 AND200 _6457_ (.OUT1(_2944_),
    .IN1(_2943_),
    .IN2(_2942_));
 NND200 _6458_ (.OUT1(_2945_),
    .IN1(_2943_),
    .IN2(_2942_));
 NOR200 _6459_ (.OUT1(_2946_),
    .IN1(_2942_),
    .IN2(_2943_));
 NND200 _6460_ (.OUT1(_2947_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[13] ),
    .IN2(hfn_buf_20_L0_net_3));
 ORND00 _6461_ (.OUT1(_0463_),
    .IN1(_2946_),
    .IN2(_2944_),
    .IN3(_2947_));
 AOI400 _6462_ (.OUT1(_2948_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[15] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_18_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[15] ));
 MX2100 _6463_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[15] ),
    .OUT1(_2949_),
    .D1(\u_core.buf_rd_data[15] ));
 NOR200 _6464_ (.OUT1(_2950_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2949_));
 MX2100 _6465_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .OUT1(_2951_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[15] ));
 NOR200 _6466_ (.OUT1(_2952_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2951_));
 NOR200 _6467_ (.OUT1(_2953_),
    .IN1(_2950_),
    .IN2(_2952_));
 NND200 _6468_ (.OUT1(_2954_),
    .IN1(_2948_),
    .IN2(_2953_));
 OR2100 _6469_ (.OUT1(_2955_),
    .IN1(_2948_),
    .IN2(_2953_));
 NND200 _6470_ (.OUT1(_2956_),
    .IN1(_2954_),
    .IN2(_2955_));
 NND201 _6471_ (.OUT1(_2957_),
    .IN1(_2941_),
    .IN2(_2945_));
 NND200 _6472_ (.OUT1(_2958_),
    .IN1(_2941_),
    .IN2(_2955_));
 XOR200 _6473_ (.OUT1(_2959_),
    .IN1(_2957_),
    .IN2(_2956_));
 NND200 _6474_ (.OUT1(_2960_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[14] ),
    .IN2(hfn_buf_20_L0_net_3));
 NND201 _6475_ (.OUT1(_0464_),
    .IN1(_2960_),
    .IN2(_2959_));
 ORND00 _6476_ (.OUT1(_2961_),
    .IN1(_2958_),
    .IN2(_2944_),
    .IN3(_2954_));
 AOI400 _6477_ (.OUT1(_2962_),
    .IN1(\u_core.u_dsp_sequencer.x_e0[16] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_18_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.hold_reg_even[16] ));
 MX2100 _6478_ (.S(hfn_buf_14_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.x_e0[16] ),
    .OUT1(_2963_),
    .D1(hfn_buf_67_L0_net_5));
 NOR200 _6479_ (.OUT1(_2964_),
    .IN1(hfn_buf_16_L0_net_0),
    .IN2(_2963_));
 MX2100 _6480_ (.S(hfn_buf_17_L0_net_1),
    .D0(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ),
    .OUT1(_2965_),
    .D1(\u_core.u_dsp_sequencer.hold_reg_even[16] ));
 NOR200 _6481_ (.OUT1(_2966_),
    .IN1(hfn_buf_19_L0_net_0),
    .IN2(_2965_));
 NOR200 _6482_ (.OUT1(_2967_),
    .IN1(_2964_),
    .IN2(_2966_));
 NND200 _6483_ (.OUT1(_2968_),
    .IN1(_2962_),
    .IN2(_2967_));
 XOR300 _6484_ (.OUT1(_2969_),
    .IN1(_2967_),
    .IN2(_2962_),
    .IN3(_2961_));
 NND200 _6485_ (.OUT1(_2970_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[15] ),
    .IN2(hfn_buf_20_L0_net_2));
 NND201 _6486_ (.OUT1(_0465_),
    .IN1(_2969_),
    .IN2(_2970_));
 NOR200 _6487_ (.OUT1(_2971_),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[16] ),
    .IN2(hfn_buf_90_L0_net_1));
 ORND00 _6488_ (.OUT1(_2972_),
    .IN1(_2962_),
    .IN2(_2967_),
    .IN3(hfn_buf_90_L0_net_1));
 ADNR00 _6489_ (.OUT1(_2973_),
    .IN1(_2968_),
    .IN2(_2961_),
    .IN3(_2972_));
 NOR201 _6490_ (.OUT1(_0466_),
    .IN1(_2971_),
    .IN2(_2973_));
 NND300 _6491_ (.OUT1(_2974_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[0] ),
    .IN2(hfn_buf_12_L0_net_0),
    .IN3(hfn_buf_90_L0_net_0));
 AOI400 _6492_ (.OUT1(_2975_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[0] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[0] ));
 NND201 _6493_ (.OUT1(_0467_),
    .IN1(_2974_),
    .IN2(_2975_));
 NND300 _6494_ (.OUT1(_2976_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[1] ),
    .IN2(hfn_buf_90_L0_net_0),
    .IN3(hfn_buf_12_L0_net_0));
 AOI400 _6495_ (.OUT1(_2977_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[1] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ));
 NND201 _6496_ (.OUT1(_0468_),
    .IN1(_2977_),
    .IN2(_2976_));
 NND300 _6497_ (.OUT1(_2978_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[2] ),
    .IN2(hfn_buf_90_L0_net_0),
    .IN3(hfn_buf_12_L0_net_0));
 AOI400 _6498_ (.OUT1(_2979_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[2] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[2] ));
 NND201 _6499_ (.OUT1(_0469_),
    .IN1(_2979_),
    .IN2(_2978_));
 NND300 _6500_ (.OUT1(_2980_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[3] ),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(hfn_buf_12_L0_net_1));
 AOI400 _6501_ (.OUT1(_2981_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[3] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[3] ));
 NND201 _6502_ (.OUT1(_0470_),
    .IN1(_2981_),
    .IN2(_2980_));
 NND300 _6503_ (.OUT1(_2982_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[4] ),
    .IN2(hfn_buf_90_L0_net_0),
    .IN3(hfn_buf_12_L0_net_1));
 AOI400 _6504_ (.OUT1(_2983_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[4] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[4] ));
 NND201 _6505_ (.OUT1(_0471_),
    .IN1(_2983_),
    .IN2(_2982_));
 NND300 _6506_ (.OUT1(_2984_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[5] ),
    .IN2(hfn_buf_90_L0_net_0),
    .IN3(hfn_buf_12_L0_net_1));
 AOI400 _6507_ (.OUT1(_2985_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[5] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[5] ));
 NND201 _6508_ (.OUT1(_0472_),
    .IN1(_2985_),
    .IN2(_2984_));
 NND300 _6509_ (.OUT1(_2986_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[6] ),
    .IN2(hfn_buf_12_L0_net_0),
    .IN3(hfn_buf_90_L0_net_0));
 AOI400 _6510_ (.OUT1(_2987_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[6] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[6] ));
 NND201 _6511_ (.OUT1(_0473_),
    .IN1(_2986_),
    .IN2(_2987_));
 NND300 _6512_ (.OUT1(_2988_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[7] ),
    .IN2(hfn_buf_90_L0_net_0),
    .IN3(hfn_buf_12_L0_net_1));
 AOI400 _6513_ (.OUT1(_2989_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[7] ),
    .IN2(hfn_buf_15_L0_net_0),
    .IN3(hfn_buf_20_L0_net_0),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[7] ));
 NND201 _6514_ (.OUT1(_0474_),
    .IN1(_2989_),
    .IN2(_2988_));
 NND300 _6515_ (.OUT1(_2990_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[8] ),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(hfn_buf_12_L0_net_2));
 AOI400 _6516_ (.OUT1(_2991_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[8] ),
    .IN2(hfn_buf_15_L0_net_1),
    .IN3(hfn_buf_20_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[8] ));
 NND201 _6517_ (.OUT1(_0475_),
    .IN1(_2991_),
    .IN2(_2990_));
 NND300 _6518_ (.OUT1(_2992_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[9] ),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(hfn_buf_12_L0_net_2));
 AOI400 _6519_ (.OUT1(_2993_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[9] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_20_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[9] ));
 NND201 _6520_ (.OUT1(_0476_),
    .IN1(_2993_),
    .IN2(_2992_));
 NND300 _6521_ (.OUT1(_2994_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[10] ),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(hfn_buf_12_L0_net_3));
 AOI400 _6522_ (.OUT1(_2995_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[10] ),
    .IN2(hfn_buf_15_L0_net_3),
    .IN3(hfn_buf_20_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[10] ));
 NND201 _6523_ (.OUT1(_0477_),
    .IN1(_2995_),
    .IN2(_2994_));
 NND300 _6524_ (.OUT1(_2996_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[11] ),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(hfn_buf_12_L0_net_3));
 AOI400 _6525_ (.OUT1(_2997_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[11] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_20_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[11] ));
 NND201 _6526_ (.OUT1(_0478_),
    .IN1(_2997_),
    .IN2(_2996_));
 NND300 _6527_ (.OUT1(_2998_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[12] ),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(hfn_buf_12_L0_net_3));
 AOI400 _6528_ (.OUT1(_2999_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[12] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_20_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[12] ));
 NND201 _6529_ (.OUT1(_0479_),
    .IN1(_2999_),
    .IN2(_2998_));
 NND300 _6530_ (.OUT1(_3000_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[13] ),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(hfn_buf_12_L0_net_3));
 AOI400 _6531_ (.OUT1(_3001_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[13] ),
    .IN2(hfn_buf_15_L0_net_3),
    .IN3(hfn_buf_20_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[13] ));
 NND201 _6532_ (.OUT1(_0480_),
    .IN1(_3001_),
    .IN2(_3000_));
 NND300 _6533_ (.OUT1(_3002_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[14] ),
    .IN2(hfn_buf_90_L0_net_2),
    .IN3(hfn_buf_12_L0_net_2));
 AOI400 _6534_ (.OUT1(_3003_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[14] ),
    .IN2(hfn_buf_15_L0_net_2),
    .IN3(hfn_buf_20_L0_net_2),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[14] ));
 NND201 _6535_ (.OUT1(_0481_),
    .IN1(_3003_),
    .IN2(_3002_));
 NND300 _6536_ (.OUT1(_3004_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[15] ),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(hfn_buf_12_L0_net_2));
 AOI400 _6537_ (.OUT1(_3005_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[15] ),
    .IN2(hfn_buf_15_L0_net_1),
    .IN3(hfn_buf_20_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[15] ));
 NND201 _6538_ (.OUT1(_0482_),
    .IN1(_3005_),
    .IN2(_3004_));
 NND300 _6539_ (.OUT1(_3006_),
    .IN1(\u_core.u_dsp_sequencer.d_pipe1[16] ),
    .IN2(hfn_buf_90_L0_net_1),
    .IN3(hfn_buf_12_L0_net_1));
 AOI400 _6540_ (.OUT1(_3007_),
    .IN1(\u_core.u_dsp_sequencer.x_odd[16] ),
    .IN2(hfn_buf_15_L0_net_1),
    .IN3(hfn_buf_20_L0_net_1),
    .IN4(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[16] ));
 NND201 _6541_ (.OUT1(_0483_),
    .IN1(_3007_),
    .IN2(_3006_));
 MX2100 _6542_ (.S(hfn_buf_20_L0_net_2),
    .D0(_0854_),
    .OUT1(_0484_),
    .D1(hfn_buf_3_L0_net_0));
 MX2100 _6543_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[0] ),
    .OUT1(_3008_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[0] ));
 INVR00 _6544_ (.OUT1(_0485_),
    .IN1(_3008_));
 MX2100 _6545_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[1] ),
    .OUT1(_3009_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[1] ));
 INVR00 _6546_ (.OUT1(_0486_),
    .IN1(_3009_));
 MX2100 _6547_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[2] ),
    .OUT1(_3010_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[2] ));
 INVR00 _6548_ (.OUT1(_0487_),
    .IN1(_3010_));
 MX2100 _6549_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[3] ),
    .OUT1(_3011_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[3] ));
 INVR00 _6550_ (.OUT1(_0488_),
    .IN1(_3011_));
 MX2100 _6551_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[4] ),
    .OUT1(_3012_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[4] ));
 INVR00 _6552_ (.OUT1(_0489_),
    .IN1(_3012_));
 MX2100 _6553_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[5] ),
    .OUT1(_3013_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[5] ));
 INVR00 _6554_ (.OUT1(_0490_),
    .IN1(_3013_));
 MX2100 _6555_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[6] ),
    .OUT1(_3014_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[6] ));
 INVR00 _6556_ (.OUT1(_0491_),
    .IN1(_3014_));
 MX2100 _6557_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[7] ),
    .OUT1(_3015_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[7] ));
 INVR00 _6558_ (.OUT1(_0492_),
    .IN1(_3015_));
 MX2100 _6559_ (.S(hfn_buf_0_L0_net_0),
    .D0(\u_core.rx_raw_sample_19[8] ),
    .OUT1(_3016_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[8] ));
 INVR00 _6560_ (.OUT1(_0493_),
    .IN1(_3016_));
 MX2100 _6561_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[9] ),
    .OUT1(_3017_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[9] ));
 INVR00 _6562_ (.OUT1(_0494_),
    .IN1(_3017_));
 MX2100 _6563_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[10] ),
    .OUT1(_3018_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[10] ));
 INVR00 _6564_ (.OUT1(_0495_),
    .IN1(_3018_));
 MX2100 _6565_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[11] ),
    .OUT1(_3019_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[11] ));
 INVR00 _6566_ (.OUT1(_0496_),
    .IN1(_3019_));
 MX2100 _6567_ (.S(hfn_buf_0_L0_net_2),
    .D0(\u_core.rx_raw_sample_19[12] ),
    .OUT1(_3020_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[12] ));
 INVR00 _6568_ (.OUT1(_0497_),
    .IN1(_3020_));
 MX2100 _6569_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[13] ),
    .OUT1(_3021_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[13] ));
 INVR00 _6570_ (.OUT1(_0498_),
    .IN1(_3021_));
 MX2100 _6571_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[14] ),
    .OUT1(_3022_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[14] ));
 INVR00 _6572_ (.OUT1(_0499_),
    .IN1(_3022_));
 MX2100 _6573_ (.S(hfn_buf_0_L0_net_1),
    .D0(\u_core.rx_raw_sample_19[15] ),
    .OUT1(_3023_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[15] ));
 INVR00 _6574_ (.OUT1(_0500_),
    .IN1(_3023_));
 OR4100 _6575_ (.OUT1(_3024_),
    .IN1(\u_core.tick_cnt[1] ),
    .IN2(\u_core.tick_cnt[0] ),
    .IN3(\u_core.tick_cnt[3] ),
    .IN4(\u_core.tick_cnt[2] ));
 OR3100 _6576_ (.OUT1(_3025_),
    .IN1(\u_core.tick_cnt[4] ),
    .IN2(\u_core.tick_cnt[5] ),
    .IN3(_3024_));
 INVR00 _6577_ (.OUT1(_3026_),
    .IN1(hfn_buf_59_L0_net_0));
 ADNR00 _6578_ (.OUT1(_3027_),
    .IN1(\u_core.tick_cnt[4] ),
    .IN2(_3024_),
    .IN3(\u_core.tick_cnt[5] ));
 AND300 _6579_ (.OUT1(_3028_),
    .IN1(\u_core.bclk_rise ),
    .IN2(hfn_buf_59_L0_net_0),
    .IN3(_3027_));
 MX2100 _6580_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[0] ),
    .OUT1(_3029_),
    .D1(\u_core.u_i2s_rx.sd_sync_1 ));
 INVR00 _6581_ (.OUT1(_0501_),
    .IN1(_3029_));
 MX2100 _6582_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[1] ),
    .OUT1(_3030_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[0] ));
 INVR00 _6583_ (.OUT1(_0502_),
    .IN1(_3030_));
 MX2100 _6584_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[2] ),
    .OUT1(_3031_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[1] ));
 INVR00 _6585_ (.OUT1(_0503_),
    .IN1(_3031_));
 MX2100 _6586_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[3] ),
    .OUT1(_3032_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[2] ));
 INVR00 _6587_ (.OUT1(_0504_),
    .IN1(_3032_));
 MX2100 _6588_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[4] ),
    .OUT1(_3033_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[3] ));
 INVR00 _6589_ (.OUT1(_0505_),
    .IN1(_3033_));
 MX2100 _6590_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[5] ),
    .OUT1(_3034_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[4] ));
 INVR00 _6591_ (.OUT1(_0506_),
    .IN1(_3034_));
 MX2100 _6592_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[6] ),
    .OUT1(_3035_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[5] ));
 INVR00 _6593_ (.OUT1(_0507_),
    .IN1(_3035_));
 MX2100 _6594_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[7] ),
    .OUT1(_3036_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[6] ));
 INVR00 _6595_ (.OUT1(_0508_),
    .IN1(_3036_));
 MX2100 _6596_ (.S(hfn_buf_60_L0_net_0),
    .D0(\u_core.u_i2s_rx.rx_data_ext[8] ),
    .OUT1(_3037_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[7] ));
 INVR00 _6597_ (.OUT1(_0509_),
    .IN1(_3037_));
 MX2100 _6598_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[9] ),
    .OUT1(_3038_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[8] ));
 INVR00 _6599_ (.OUT1(_0510_),
    .IN1(_3038_));
 MX2100 _6600_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[10] ),
    .OUT1(_3039_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[9] ));
 INVR00 _6601_ (.OUT1(_0511_),
    .IN1(_3039_));
 MX2100 _6602_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[11] ),
    .OUT1(_3040_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[10] ));
 INVR00 _6603_ (.OUT1(_0512_),
    .IN1(_3040_));
 MX2100 _6604_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[12] ),
    .OUT1(_3041_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[11] ));
 INVR00 _6605_ (.OUT1(_0513_),
    .IN1(_3041_));
 MX2100 _6606_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[13] ),
    .OUT1(_3042_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[12] ));
 INVR00 _6607_ (.OUT1(_0514_),
    .IN1(_3042_));
 MX2100 _6608_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[14] ),
    .OUT1(_3043_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[13] ));
 INVR00 _6609_ (.OUT1(_0515_),
    .IN1(_3043_));
 MX2100 _6610_ (.S(hfn_buf_60_L0_net_1),
    .D0(\u_core.u_i2s_rx.rx_data_ext[15] ),
    .OUT1(_3044_),
    .D1(\u_core.u_i2s_rx.rx_data_ext[14] ));
 INVR00 _6611_ (.OUT1(_0516_),
    .IN1(_3044_));
 NND200 _6612_ (.OUT1(_3045_),
    .IN1(\u_core.bclk_fall ),
    .IN2(_3027_));
 NND200 _6613_ (.OUT1(_3046_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[15] ),
    .IN2(hfn_buf_59_L0_net_1));
 OAI400 _6614_ (.OUT1(_0517_),
    .IN1(\u_core.bclk_fall ),
    .IN2(_0686_),
    .IN3(hfn_buf_61_L0_net_1),
    .IN4(_3046_));
 NND400 _6615_ (.OUT1(_3047_),
    .IN1(\u_core.tick_cnt[0] ),
    .IN2(\u_core.tick_cnt[3] ),
    .IN3(\u_core.tick_cnt[2] ),
    .IN4(_0881_));
 NOR200 _6616_ (.OUT1(_3048_),
    .IN1(\u_core.tick_cnt[4] ),
    .IN2(_3047_));
 NND200 _6617_ (.OUT1(_3049_),
    .IN1(\u_core.bclk_fall ),
    .IN2(_3048_));
 INVR00 _6618_ (.OUT1(_3050_),
    .IN1(hfn_buf_62_L0_net_1));
 NND200 _6619_ (.OUT1(_3051_),
    .IN1(\tx_pcm_16[0] ),
    .IN2(hfn_buf_62_L0_net_0));
 NND200 _6620_ (.OUT1(_3052_),
    .IN1(\u_core.first_frame_ready ),
    .IN2(_3050_));
 ADNR00 _6621_ (.OUT1(_3053_),
    .IN1(hfn_buf_66_L0_net_1),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6622_ (.OUT1(_0518_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3053_),
    .IN3(_3051_));
 NND200 _6623_ (.OUT1(_3054_),
    .IN1(\tx_pcm_16[1] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6624_ (.OUT1(_3055_),
    .IN1(hfn_buf_68_L0_net_1),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6625_ (.OUT1(_0519_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3055_),
    .IN3(_3054_));
 NND200 _6626_ (.OUT1(_3056_),
    .IN1(\tx_pcm_16[2] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6627_ (.OUT1(_3057_),
    .IN1(\u_core.buf_rd_data[2] ),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6628_ (.OUT1(_0520_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3057_),
    .IN3(_3056_));
 NND200 _6629_ (.OUT1(_3058_),
    .IN1(\tx_pcm_16[3] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6630_ (.OUT1(_3059_),
    .IN1(\u_core.buf_rd_data[3] ),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6631_ (.OUT1(_0521_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3059_),
    .IN3(_3058_));
 NND200 _6632_ (.OUT1(_3060_),
    .IN1(\tx_pcm_16[4] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6633_ (.OUT1(_3061_),
    .IN1(\u_core.buf_rd_data[4] ),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6634_ (.OUT1(_0522_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3061_),
    .IN3(_3060_));
 NND200 _6635_ (.OUT1(_3062_),
    .IN1(\tx_pcm_16[5] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6636_ (.OUT1(_3063_),
    .IN1(\u_core.buf_rd_data[5] ),
    .IN2(hfn_buf_21_L0_net_0),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6637_ (.OUT1(_0523_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3063_),
    .IN3(_3062_));
 NND200 _6638_ (.OUT1(_3064_),
    .IN1(\tx_pcm_16[6] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6639_ (.OUT1(_3065_),
    .IN1(\u_core.buf_rd_data[6] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_0));
 ORND00 _6640_ (.OUT1(_0524_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3065_),
    .IN3(_3064_));
 NND200 _6641_ (.OUT1(_3066_),
    .IN1(\tx_pcm_16[7] ),
    .IN2(hfn_buf_62_L0_net_0));
 ADNR00 _6642_ (.OUT1(_3067_),
    .IN1(\u_core.buf_rd_data[7] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6643_ (.OUT1(_0525_),
    .IN1(hfn_buf_63_L0_net_0),
    .IN2(_3067_),
    .IN3(_3066_));
 NND200 _6644_ (.OUT1(_3068_),
    .IN1(\tx_pcm_16[8] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6645_ (.OUT1(_3069_),
    .IN1(\u_core.buf_rd_data[8] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6646_ (.OUT1(_0526_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3069_),
    .IN3(_3068_));
 NND200 _6647_ (.OUT1(_3070_),
    .IN1(\tx_pcm_16[9] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6648_ (.OUT1(_3071_),
    .IN1(\u_core.buf_rd_data[9] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6649_ (.OUT1(_0527_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3071_),
    .IN3(_3070_));
 NND200 _6650_ (.OUT1(_3072_),
    .IN1(\tx_pcm_16[10] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6651_ (.OUT1(_3073_),
    .IN1(\u_core.buf_rd_data[10] ),
    .IN2(hfn_buf_21_L0_net_2),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6652_ (.OUT1(_0528_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3073_),
    .IN3(_3072_));
 NND200 _6653_ (.OUT1(_3074_),
    .IN1(\tx_pcm_16[11] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6654_ (.OUT1(_3075_),
    .IN1(\u_core.buf_rd_data[11] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6655_ (.OUT1(_0529_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3075_),
    .IN3(_3074_));
 NND200 _6656_ (.OUT1(_3076_),
    .IN1(\tx_pcm_16[12] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6657_ (.OUT1(_3077_),
    .IN1(\u_core.buf_rd_data[12] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6658_ (.OUT1(_0530_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3077_),
    .IN3(_3076_));
 NND200 _6659_ (.OUT1(_3078_),
    .IN1(\tx_pcm_16[13] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6660_ (.OUT1(_3079_),
    .IN1(\u_core.buf_rd_data[13] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6661_ (.OUT1(_0531_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3079_),
    .IN3(_3078_));
 NND200 _6662_ (.OUT1(_3080_),
    .IN1(\tx_pcm_16[14] ),
    .IN2(hfn_buf_62_L0_net_1));
 ADNR00 _6663_ (.OUT1(_3081_),
    .IN1(\u_core.buf_rd_data[14] ),
    .IN2(hfn_buf_21_L0_net_1),
    .IN3(hfn_buf_22_L0_net_1));
 ORND00 _6664_ (.OUT1(_0532_),
    .IN1(hfn_buf_63_L0_net_1),
    .IN2(_3081_),
    .IN3(_3080_));
 ADNR00 _6665_ (.OUT1(_3082_),
    .IN1(\u_core.buf_rd_data[15] ),
    .IN2(_0086_),
    .IN3(hfn_buf_67_L0_net_4));
 OAI400 _6666_ (.OUT1(_0533_),
    .IN1(_0618_),
    .IN2(_3050_),
    .IN3(hfn_buf_63_L0_net_1),
    .IN4(_3082_));
 NND200 _6667_ (.OUT1(_3083_),
    .IN1(\tx_pcm_16[0] ),
    .IN2(_3026_));
 NND200 _6668_ (.OUT1(_3084_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[0] ),
    .IN2(hfn_buf_61_L0_net_1));
 ORND00 _6669_ (.OUT1(_0534_),
    .IN1(hfn_buf_61_L0_net_1),
    .IN2(_3083_),
    .IN3(_3084_));
 MX2100 _6670_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[1] ),
    .OUT1(_3085_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[0] ));
 NND200 _6671_ (.OUT1(_3086_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[1] ),
    .IN2(hfn_buf_61_L0_net_1));
 ORND00 _6672_ (.OUT1(_0535_),
    .IN1(hfn_buf_61_L0_net_1),
    .IN2(_3085_),
    .IN3(_3086_));
 MX2100 _6673_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[2] ),
    .OUT1(_3087_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[1] ));
 NND200 _6674_ (.OUT1(_3088_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[2] ),
    .IN2(hfn_buf_61_L0_net_1));
 ORND00 _6675_ (.OUT1(_0536_),
    .IN1(hfn_buf_61_L0_net_1),
    .IN2(_3087_),
    .IN3(_3088_));
 MX2100 _6676_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[3] ),
    .OUT1(_3089_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[2] ));
 NND200 _6677_ (.OUT1(_3090_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[3] ),
    .IN2(hfn_buf_61_L0_net_0));
 ORND00 _6678_ (.OUT1(_0537_),
    .IN1(hfn_buf_61_L0_net_0),
    .IN2(_3089_),
    .IN3(_3090_));
 MX2100 _6679_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[4] ),
    .OUT1(_3091_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[3] ));
 NND200 _6680_ (.OUT1(_3092_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[4] ),
    .IN2(hfn_buf_61_L0_net_0));
 ORND00 _6681_ (.OUT1(_0538_),
    .IN1(hfn_buf_61_L0_net_0),
    .IN2(_3091_),
    .IN3(_3092_));
 MX2100 _6682_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[5] ),
    .OUT1(_3093_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[4] ));
 NND200 _6683_ (.OUT1(_3094_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[5] ),
    .IN2(hfn_buf_61_L0_net_0));
 ORND00 _6684_ (.OUT1(_0539_),
    .IN1(hfn_buf_61_L0_net_0),
    .IN2(_3093_),
    .IN3(_3094_));
 MX2100 _6685_ (.S(hfn_buf_59_L0_net_0),
    .D0(\tx_pcm_16[6] ),
    .OUT1(_3095_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[5] ));
 NND200 _6686_ (.OUT1(_3096_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[6] ),
    .IN2(hfn_buf_61_L0_net_0));
 ORND00 _6687_ (.OUT1(_0540_),
    .IN1(hfn_buf_61_L0_net_0),
    .IN2(_3095_),
    .IN3(_3096_));
 MX2100 _6688_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[7] ),
    .OUT1(_3097_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[6] ));
 NND200 _6689_ (.OUT1(_3098_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[7] ),
    .IN2(hfn_buf_61_L0_net_2));
 ORND00 _6690_ (.OUT1(_0541_),
    .IN1(hfn_buf_61_L0_net_1),
    .IN2(_3097_),
    .IN3(_3098_));
 MX2100 _6691_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[8] ),
    .OUT1(_3099_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[7] ));
 NND200 _6692_ (.OUT1(_3100_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[8] ),
    .IN2(hfn_buf_61_L0_net_3));
 ORND00 _6693_ (.OUT1(_0542_),
    .IN1(hfn_buf_61_L0_net_2),
    .IN2(_3099_),
    .IN3(_3100_));
 MX2100 _6694_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[9] ),
    .OUT1(_3101_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[8] ));
 NND200 _6695_ (.OUT1(_3102_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[9] ),
    .IN2(hfn_buf_61_L0_net_4));
 ORND00 _6696_ (.OUT1(_0543_),
    .IN1(hfn_buf_61_L0_net_3),
    .IN2(_3101_),
    .IN3(_3102_));
 MX2100 _6697_ (.S(hfn_buf_59_L0_net_2),
    .D0(\tx_pcm_16[10] ),
    .OUT1(_3103_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[9] ));
 NND200 _6698_ (.OUT1(_3104_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[10] ),
    .IN2(hfn_buf_61_L0_net_3));
 ORND00 _6699_ (.OUT1(_0544_),
    .IN1(hfn_buf_61_L0_net_3),
    .IN2(_3103_),
    .IN3(_3104_));
 MX2100 _6700_ (.S(hfn_buf_59_L0_net_2),
    .D0(\tx_pcm_16[11] ),
    .OUT1(_3105_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[10] ));
 NND200 _6701_ (.OUT1(_3106_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[11] ),
    .IN2(hfn_buf_61_L0_net_3));
 ORND00 _6702_ (.OUT1(_0545_),
    .IN1(hfn_buf_61_L0_net_3),
    .IN2(_3105_),
    .IN3(_3106_));
 MX2100 _6703_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[12] ),
    .OUT1(_3107_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[11] ));
 NND200 _6704_ (.OUT1(_3108_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[12] ),
    .IN2(hfn_buf_61_L0_net_2));
 ORND00 _6705_ (.OUT1(_0546_),
    .IN1(hfn_buf_61_L0_net_3),
    .IN2(_3107_),
    .IN3(_3108_));
 MX2100 _6706_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[13] ),
    .OUT1(_3109_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[12] ));
 NND200 _6707_ (.OUT1(_3110_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[13] ),
    .IN2(hfn_buf_61_L0_net_2));
 ORND00 _6708_ (.OUT1(_0547_),
    .IN1(hfn_buf_61_L0_net_3),
    .IN2(_3109_),
    .IN3(_3110_));
 MX2100 _6709_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[14] ),
    .OUT1(_3111_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[13] ));
 NND200 _6710_ (.OUT1(_3112_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[14] ),
    .IN2(hfn_buf_61_L0_net_2));
 ORND00 _6711_ (.OUT1(_0548_),
    .IN1(hfn_buf_61_L0_net_2),
    .IN2(_3111_),
    .IN3(_3112_));
 MX2100 _6712_ (.S(hfn_buf_59_L0_net_1),
    .D0(\tx_pcm_16[15] ),
    .OUT1(_3113_),
    .D1(\u_core.u_i2s_tx.tx_shift_reg[14] ));
 NND200 _6713_ (.OUT1(_3114_),
    .IN1(\u_core.u_i2s_tx.tx_shift_reg[15] ),
    .IN2(hfn_buf_61_L0_net_2));
 ORND00 _6714_ (.OUT1(_0549_),
    .IN1(hfn_buf_61_L0_net_2),
    .IN2(_3113_),
    .IN3(_3114_));
 AND200 _6715_ (.OUT1(_3115_),
    .IN1(_0620_),
    .IN2(\u_factory_test.bclk_d ));
 NND200 _6716_ (.OUT1(_3116_),
    .IN1(_0620_),
    .IN2(\u_factory_test.bclk_d ));
 NOR200 _6717_ (.OUT1(_3117_),
    .IN1(_0810_),
    .IN2(_3115_));
 NND200 _6718_ (.OUT1(_3118_),
    .IN1(_0809_),
    .IN2(_3116_));
 OR2100 _6719_ (.OUT1(_3119_),
    .IN1(_0641_),
    .IN2(_0823_));
 NND400 _6720_ (.OUT1(_3120_),
    .IN1(\u_factory_test.slot[3] ),
    .IN2(\u_factory_test.slot[1] ),
    .IN3(\u_factory_test.slot[2] ),
    .IN4(hfn_buf_95_L0_net_1));
 NOR200 _6721_ (.OUT1(_3121_),
    .IN1(ws),
    .IN2(_0810_));
 NND200 _6722_ (.OUT1(_3122_),
    .IN1(\u_factory_test.slot[4] ),
    .IN2(_3121_));
 NOR200 _6723_ (.OUT1(_3123_),
    .IN1(_3120_),
    .IN2(_3122_));
 NOR200 _6724_ (.OUT1(_3124_),
    .IN1(_3117_),
    .IN2(_3123_));
 NND200 _6725_ (.OUT1(_3125_),
    .IN1(_3121_),
    .IN2(_3124_));
 MX2100 _6726_ (.S(hfn_buf_95_L0_net_1),
    .D0(_3125_),
    .OUT1(_0550_),
    .D1(_3124_));
 AND300 _6727_ (.OUT1(_3126_),
    .IN1(\u_factory_test.slot[1] ),
    .IN2(hfn_buf_95_L0_net_1),
    .IN3(_3124_));
 NOR200 _6728_ (.OUT1(_3127_),
    .IN1(_3117_),
    .IN2(_3121_));
 ADNR00 _6729_ (.OUT1(_3128_),
    .IN1(hfn_buf_95_L0_net_1),
    .IN2(_3124_),
    .IN3(\u_factory_test.slot[1] ));
 NOR300 _6730_ (.OUT1(_0551_),
    .IN1(_3126_),
    .IN2(_3127_),
    .IN3(_3128_));
 NOR200 _6731_ (.OUT1(_3129_),
    .IN1(\u_factory_test.slot[2] ),
    .IN2(_3126_));
 NND200 _6732_ (.OUT1(_3130_),
    .IN1(_3119_),
    .IN2(_3121_));
 NND200 _6733_ (.OUT1(_3131_),
    .IN1(_3124_),
    .IN2(_3130_));
 ADNR00 _6734_ (.OUT1(_0552_),
    .IN1(_3124_),
    .IN2(_3130_),
    .IN3(_3129_));
 OR3100 _6735_ (.OUT1(_3132_),
    .IN1(\u_factory_test.slot[3] ),
    .IN2(_3119_),
    .IN3(_3125_));
 NND200 _6736_ (.OUT1(_3133_),
    .IN1(\u_factory_test.slot[3] ),
    .IN2(_3131_));
 NND200 _6737_ (.OUT1(_0553_),
    .IN1(_3132_),
    .IN2(_3133_));
 XNR200 _6738_ (.OUT1(_3134_),
    .IN1(_0051_),
    .IN2(_3120_));
 OAI400 _6739_ (.OUT1(_0554_),
    .IN1(_0640_),
    .IN2(_3124_),
    .IN3(_3125_),
    .IN4(_3134_));
 NOR200 _6740_ (.OUT1(_3135_),
    .IN1(frame_done),
    .IN2(_0810_));
 NOR200 _6741_ (.OUT1(_3136_),
    .IN1(_0047_),
    .IN2(_3135_));
 XNR200 _6742_ (.OUT1(_3137_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(_3136_));
 NOR200 _6743_ (.OUT1(_0555_),
    .IN1(_0810_),
    .IN2(_3137_));
 NND200 _6744_ (.OUT1(_3138_),
    .IN1(_0809_),
    .IN2(hfn_buf_4_L0_net_1));
 NND200 _6745_ (.OUT1(_3139_),
    .IN1(_0809_),
    .IN2(_3136_));
 XNR200 _6746_ (.OUT1(_3140_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(\u_factory_test.frame[1] ));
 OAI400 _6747_ (.OUT1(_0556_),
    .IN1(_0622_),
    .IN2(_3136_),
    .IN3(_3139_),
    .IN4(_3140_));
 NND300 _6748_ (.OUT1(_3141_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(\u_factory_test.frame[1] ),
    .IN3(_3136_));
 NND300 _6749_ (.OUT1(_3142_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(\u_factory_test.frame[1] ),
    .IN3(\u_factory_test.frame[2] ));
 NND200 _6750_ (.OUT1(_3143_),
    .IN1(_0809_),
    .IN2(_3142_));
 AND200 _6751_ (.OUT1(_3144_),
    .IN1(_3136_),
    .IN2(_3143_));
 ADNR00 _6752_ (.OUT1(_0557_),
    .IN1(_0624_),
    .IN2(_3141_),
    .IN3(_3144_));
 OR2100 _6753_ (.OUT1(_3145_),
    .IN1(\u_factory_test.frame[3] ),
    .IN2(_3142_));
 OAI400 _6754_ (.OUT1(_0558_),
    .IN1(_0623_),
    .IN2(_3144_),
    .IN3(_3145_),
    .IN4(_3139_));
 OR2100 _6755_ (.OUT1(_3146_),
    .IN1(_0623_),
    .IN2(_3142_));
 XNR200 _6756_ (.OUT1(_3147_),
    .IN1(_0050_),
    .IN2(_3146_));
 OAI400 _6757_ (.OUT1(_0559_),
    .IN1(_0621_),
    .IN2(_3136_),
    .IN3(_3139_),
    .IN4(_3147_));
 NOR200 _6758_ (.OUT1(_3148_),
    .IN1(\u_factory_test.lfsr[0] ),
    .IN2(_3118_));
 XNR200 _6759_ (.OUT1(_3149_),
    .IN1(\u_factory_test.lfsr[12] ),
    .IN2(\u_factory_test.lfsr[10] ));
 XOR200 _6760_ (.OUT1(_3150_),
    .IN1(\u_factory_test.lfsr[15] ),
    .IN2(\u_factory_test.lfsr[13] ));
 NOR200 _6761_ (.OUT1(_3151_),
    .IN1(_0810_),
    .IN2(_3116_));
 NND200 _6762_ (.OUT1(_3152_),
    .IN1(_0809_),
    .IN2(_3115_));
 ORND00 _6763_ (.OUT1(_3153_),
    .IN1(_3149_),
    .IN2(_3150_),
    .IN3(_3151_));
 ADNR00 _6764_ (.OUT1(_3154_),
    .IN1(_3149_),
    .IN2(_3150_),
    .IN3(_3153_));
 NOR200 _6765_ (.OUT1(_0560_),
    .IN1(_3148_),
    .IN2(_3154_));
 AOI400 _6766_ (.OUT1(_3155_),
    .IN1(\u_factory_test.lfsr[1] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[0] ));
 INVR00 _6767_ (.OUT1(_0561_),
    .IN1(_3155_));
 AOI400 _6768_ (.OUT1(_3156_),
    .IN1(\u_factory_test.lfsr[2] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[1] ));
 INVR00 _6769_ (.OUT1(_0562_),
    .IN1(_3156_));
 AOI400 _6770_ (.OUT1(_3157_),
    .IN1(\u_factory_test.lfsr[3] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[2] ));
 INVR00 _6771_ (.OUT1(_0563_),
    .IN1(_3157_));
 AOI400 _6772_ (.OUT1(_3158_),
    .IN1(\u_factory_test.lfsr[4] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[3] ));
 INVR00 _6773_ (.OUT1(_0564_),
    .IN1(_3158_));
 OAI400 _6774_ (.OUT1(_3159_),
    .IN1(\u_factory_test.lfsr[5] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[4] ));
 INVR00 _6775_ (.OUT1(_0565_),
    .IN1(_3159_));
 OAI400 _6776_ (.OUT1(_3160_),
    .IN1(\u_factory_test.lfsr[6] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[5] ));
 INVR00 _6777_ (.OUT1(_0566_),
    .IN1(_3160_));
 OAI400 _6778_ (.OUT1(_3161_),
    .IN1(\u_factory_test.lfsr[7] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[6] ));
 INVR00 _6779_ (.OUT1(_0567_),
    .IN1(_3161_));
 AOI400 _6780_ (.OUT1(_3162_),
    .IN1(\u_factory_test.lfsr[8] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[7] ));
 INVR00 _6781_ (.OUT1(_0568_),
    .IN1(_3162_));
 AOI400 _6782_ (.OUT1(_3163_),
    .IN1(\u_factory_test.lfsr[9] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[8] ));
 INVR00 _6783_ (.OUT1(_0569_),
    .IN1(_3163_));
 OAI400 _6784_ (.OUT1(_3164_),
    .IN1(\u_factory_test.lfsr[10] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[9] ));
 INVR00 _6785_ (.OUT1(_0570_),
    .IN1(_3164_));
 OAI400 _6786_ (.OUT1(_3165_),
    .IN1(\u_factory_test.lfsr[11] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[10] ));
 INVR00 _6787_ (.OUT1(_0571_),
    .IN1(_3165_));
 AOI400 _6788_ (.OUT1(_3166_),
    .IN1(\u_factory_test.lfsr[12] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[11] ));
 INVR00 _6789_ (.OUT1(_0572_),
    .IN1(_3166_));
 OAI400 _6790_ (.OUT1(_3167_),
    .IN1(\u_factory_test.lfsr[13] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[12] ));
 INVR00 _6791_ (.OUT1(_0573_),
    .IN1(_3167_));
 AOI400 _6792_ (.OUT1(_3168_),
    .IN1(\u_factory_test.lfsr[14] ),
    .IN2(_3117_),
    .IN3(_3151_),
    .IN4(\u_factory_test.lfsr[13] ));
 INVR00 _6793_ (.OUT1(_0574_),
    .IN1(_3168_));
 OAI400 _6794_ (.OUT1(_3169_),
    .IN1(\u_factory_test.lfsr[15] ),
    .IN2(_3118_),
    .IN3(_3152_),
    .IN4(\u_factory_test.lfsr[14] ));
 INVR00 _6795_ (.OUT1(_0575_),
    .IN1(_3169_));
 NND200 _6796_ (.OUT1(_3170_),
    .IN1(\u_factory_test.frame[0] ),
    .IN2(\u_factory_test.frame[3] ));
 NND400 _6797_ (.OUT1(_3171_),
    .IN1(_0809_),
    .IN2(_0821_),
    .IN3(_0847_),
    .IN4(_3170_));
 NOR200 _6798_ (.OUT1(_3172_),
    .IN1(_0933_),
    .IN2(_3171_));
 ORND00 _6799_ (.OUT1(_3173_),
    .IN1(_3117_),
    .IN2(_3172_),
    .IN3(\u_factory_test.pat_bit ));
 NND200 _6800_ (.OUT1(_3174_),
    .IN1(\u_factory_test.lfsr[15] ),
    .IN2(_3151_));
 ORND00 _6801_ (.OUT1(_0576_),
    .IN1(_3172_),
    .IN2(_3174_),
    .IN3(_3173_));
 XNR200 _6802_ (.OUT1(_3175_),
    .IN1(\u_factory_test.sig[15] ),
    .IN2(sd_out));
 OAI400 _6803_ (.OUT1(_0577_),
    .IN1(_0626_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3175_));
 XOR300 _6804_ (.OUT1(_3176_),
    .IN1(_0620_),
    .IN2(\u_factory_test.sig[0] ),
    .IN3(burst_overrun));
 OAI400 _6805_ (.OUT1(_0578_),
    .IN1(_0625_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3176_));
 XOR300 _6806_ (.OUT1(_3177_),
    .IN1(status_led),
    .IN2(_0625_),
    .IN3(ws));
 ORND00 _6807_ (.OUT1(_0579_),
    .IN1(hfn_buf_64_L0_net_1),
    .IN2(_3177_),
    .IN3(_0814_));
 XOR200 _6808_ (.OUT1(_3178_),
    .IN1(\u_factory_test.sig[2] ),
    .IN2(frame_done));
 XNR200 _6809_ (.OUT1(_3179_),
    .IN1(hfn_buf_9_L0_net_3),
    .IN2(_3178_));
 OAI400 _6810_ (.OUT1(_0580_),
    .IN1(_0627_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3179_));
 XNR200 _6811_ (.OUT1(_3180_),
    .IN1(\u_factory_test.sig[3] ),
    .IN2(\cycle_count[0] ));
 OAI400 _6812_ (.OUT1(_0581_),
    .IN1(_0629_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3180_));
 XOR300 _6813_ (.OUT1(_3181_),
    .IN1(_0629_),
    .IN2(\u_factory_test.sig[15] ),
    .IN3(\cycle_count[1] ));
 OAI400 _6814_ (.OUT1(_0582_),
    .IN1(_0628_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3181_));
 XNR200 _6815_ (.OUT1(_3182_),
    .IN1(\u_factory_test.sig[5] ),
    .IN2(\cycle_count[2] ));
 OAI400 _6816_ (.OUT1(_0583_),
    .IN1(_0630_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3182_));
 XNR200 _6817_ (.OUT1(_3183_),
    .IN1(\u_factory_test.sig[6] ),
    .IN2(\cycle_count[3] ));
 OAI400 _6818_ (.OUT1(_0584_),
    .IN1(_0631_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3183_));
 XNR200 _6819_ (.OUT1(_3184_),
    .IN1(\u_factory_test.sig[7] ),
    .IN2(\cycle_count[4] ));
 OAI400 _6820_ (.OUT1(_0585_),
    .IN1(_0633_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3184_));
 XNR200 _6821_ (.OUT1(_3185_),
    .IN1(\u_factory_test.sig[8] ),
    .IN2(\cycle_count[5] ));
 OAI400 _6822_ (.OUT1(_0586_),
    .IN1(_0632_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3185_));
 XNR200 _6823_ (.OUT1(_3186_),
    .IN1(\u_factory_test.sig[9] ),
    .IN2(\cycle_count[6] ));
 OAI400 _6824_ (.OUT1(_0587_),
    .IN1(_0635_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3186_));
 XNR200 _6825_ (.OUT1(_3187_),
    .IN1(\u_factory_test.sig[10] ),
    .IN2(\cycle_count[7] ));
 OAI400 _6826_ (.OUT1(_0588_),
    .IN1(_0634_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(_3187_),
    .IN4(hfn_buf_64_L0_net_0));
 XOR300 _6827_ (.OUT1(_3188_),
    .IN1(_0634_),
    .IN2(\u_factory_test.sig[15] ),
    .IN3(\cycle_count[8] ));
 OAI400 _6828_ (.OUT1(_0589_),
    .IN1(_0636_),
    .IN2(hfn_buf_4_L0_net_1),
    .IN3(hfn_buf_64_L0_net_1),
    .IN4(_3188_));
 XNR200 _6829_ (.OUT1(_3189_),
    .IN1(\u_factory_test.sig[12] ),
    .IN2(\cycle_count[9] ));
 OAI400 _6830_ (.OUT1(_0590_),
    .IN1(_0637_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3189_));
 XNR200 _6831_ (.OUT1(_3190_),
    .IN1(\u_factory_test.sig[13] ),
    .IN2(\cycle_count[10] ));
 OAI400 _6832_ (.OUT1(_0591_),
    .IN1(_0638_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3190_));
 XNR200 _6833_ (.OUT1(_3191_),
    .IN1(\u_factory_test.sig[14] ),
    .IN2(\cycle_count[11] ));
 OAI400 _6834_ (.OUT1(_0592_),
    .IN1(_0639_),
    .IN2(hfn_buf_4_L0_net_0),
    .IN3(hfn_buf_64_L0_net_0),
    .IN4(_3191_));
 DFCL11 _6835_ (.Q(\u_core.status_div[0] ),
    .C(clknet_leaf_106_clk_regs),
    .D(_0159_),
    .QB(_0158_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _6836_ (.Q(\u_core.status_div[1] ),
    .C(clknet_leaf_105_clk_regs),
    .D(_0160_),
    .QB(_3565_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _6837_ (.Q(\u_core.status_div[2] ),
    .C(clknet_leaf_106_clk_regs),
    .D(_0161_),
    .QB(_3564_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _6838_ (.Q(\u_core.status_div[3] ),
    .C(clknet_leaf_107_clk_regs),
    .D(_0162_),
    .QB(_3563_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _6839_ (.Q(\u_core.status_div[4] ),
    .C(clknet_leaf_105_clk_regs),
    .D(_0163_),
    .QB(_3562_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _6840_ (.Q(status_led),
    .C(clknet_leaf_104_clk_regs),
    .D(_0164_),
    .QB(_3561_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _6841_ (.Q(\u_core.cfg_sync_cnt[0] ),
    .C(clknet_leaf_0_clk_regs),
    .D(_0165_),
    .QB(_0157_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6842_ (.Q(\u_core.cfg_sync_cnt[1] ),
    .C(clknet_leaf_147_clk_regs),
    .D(_0166_),
    .QB(_3560_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6843_ (.Q(\u_core.sample_idx[0] ),
    .C(clknet_leaf_1_clk_regs),
    .D(_0167_),
    .QB(_0131_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6844_ (.Q(\u_core.sample_idx[1] ),
    .C(clknet_leaf_0_clk_regs),
    .D(_0168_),
    .QB(_3559_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6845_ (.Q(\u_core.sample_idx[2] ),
    .C(clknet_leaf_0_clk_regs),
    .D(_0169_),
    .QB(_0132_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6846_ (.Q(\u_core.sample_idx[3] ),
    .C(clknet_leaf_0_clk_regs),
    .D(_0170_),
    .QB(_3558_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6847_ (.Q(\u_core.sample_wr_addr[0] ),
    .C(clknet_leaf_2_clk_regs),
    .D(_0171_),
    .QB(_3557_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6848_ (.Q(\u_core.sample_wr_addr[1] ),
    .C(clknet_leaf_2_clk_regs),
    .D(_0172_),
    .QB(_3556_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6849_ (.Q(\u_core.sample_wr_addr[2] ),
    .C(clknet_leaf_2_clk_regs),
    .D(_0173_),
    .QB(_3555_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6850_ (.Q(\u_core.sample_wr_addr[3] ),
    .C(clknet_leaf_2_clk_regs),
    .D(_0174_),
    .QB(_3554_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _6851_ (.Q(\u_core.sample_wr_data[0] ),
    .C(clknet_leaf_31_clk_regs),
    .D(_0175_),
    .QB(_3553_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6852_ (.Q(\u_core.sample_wr_data[1] ),
    .C(clknet_leaf_34_clk_regs),
    .D(_0176_),
    .QB(_3552_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _6853_ (.Q(\u_core.sample_wr_data[2] ),
    .C(clknet_leaf_34_clk_regs),
    .D(_0177_),
    .QB(_3551_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _6854_ (.Q(\u_core.sample_wr_data[3] ),
    .C(clknet_leaf_19_clk_regs),
    .D(_0178_),
    .QB(_3550_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _6855_ (.Q(\u_core.sample_wr_data[4] ),
    .C(clknet_leaf_20_clk_regs),
    .D(_0179_),
    .QB(_3549_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _6856_ (.Q(\u_core.sample_wr_data[5] ),
    .C(clknet_leaf_20_clk_regs),
    .D(_0180_),
    .QB(_3548_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _6857_ (.Q(\u_core.sample_wr_data[6] ),
    .C(clknet_leaf_22_clk_regs),
    .D(_0181_),
    .QB(_3547_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _6858_ (.Q(\u_core.sample_wr_data[7] ),
    .C(clknet_leaf_32_clk_regs),
    .D(_0182_),
    .QB(_3546_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6859_ (.Q(\u_core.sample_wr_data[8] ),
    .C(clknet_leaf_22_clk_regs),
    .D(_0183_),
    .QB(_3545_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _6860_ (.Q(\u_core.sample_wr_data[9] ),
    .C(clknet_leaf_23_clk_regs),
    .D(_0184_),
    .QB(_3544_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _6861_ (.Q(\u_core.sample_wr_data[10] ),
    .C(clknet_leaf_25_clk_regs),
    .D(_0185_),
    .QB(_3543_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _6862_ (.Q(\u_core.sample_wr_data[11] ),
    .C(clknet_leaf_29_clk_regs),
    .D(_0186_),
    .QB(_3542_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _6863_ (.Q(\u_core.sample_wr_data[12] ),
    .C(clknet_leaf_25_clk_regs),
    .D(_0187_),
    .QB(_3541_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _6864_ (.Q(\u_core.sample_wr_data[13] ),
    .C(clknet_leaf_26_clk_regs),
    .D(_0188_),
    .QB(_3540_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _6865_ (.Q(\u_core.sample_wr_data[14] ),
    .C(clknet_leaf_27_clk_regs),
    .D(_0189_),
    .QB(_3539_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6866_ (.Q(\u_core.sample_wr_data[15] ),
    .C(clknet_leaf_28_clk_regs),
    .D(_0190_),
    .QB(_3538_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _6867_ (.Q(\u_core.first_frame_ready ),
    .C(clknet_leaf_75_clk_regs),
    .D(_0191_),
    .QB(_3537_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _6868_ (.Q(\u_core.thr_stable[0] ),
    .C(clknet_leaf_147_clk_regs),
    .D(_0192_),
    .QB(_3536_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6869_ (.Q(\u_core.thr_stable[1] ),
    .C(clknet_leaf_146_clk_regs),
    .D(_0193_),
    .QB(_3535_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _6870_ (.Q(\u_core.thr_stable[2] ),
    .C(clknet_leaf_146_clk_regs),
    .D(_0194_),
    .QB(_3534_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _6871_ (.Q(\u_core.tick_cnt[0] ),
    .C(clknet_leaf_55_clk_regs),
    .D(_0195_),
    .QB(_3533_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _6872_ (.Q(\u_core.tick_cnt[1] ),
    .C(clknet_leaf_53_clk_regs),
    .D(_0196_),
    .QB(_3532_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6873_ (.Q(\u_core.tick_cnt[2] ),
    .C(clknet_leaf_52_clk_regs),
    .D(_0197_),
    .QB(_3531_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _6874_ (.Q(\u_core.tick_cnt[3] ),
    .C(clknet_leaf_53_clk_regs),
    .D(_0198_),
    .QB(_3530_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _6875_ (.Q(\u_core.tick_cnt[4] ),
    .C(clknet_leaf_53_clk_regs),
    .D(_0199_),
    .QB(_3529_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6876_ (.Q(\u_core.tick_cnt[5] ),
    .C(clknet_leaf_53_clk_regs),
    .D(_0200_),
    .QB(_3528_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _6877_ (.Q(bclk),
    .C(clknet_leaf_55_clk_regs),
    .D(_0201_),
    .QB(_3527_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _6878_ (.Q(ws),
    .C(clknet_leaf_54_clk_regs),
    .D(_0202_),
    .QB(_3526_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _6879_ (.Q(\u_core.seq_buf_wr_addr[0] ),
    .C(clknet_leaf_4_clk_regs),
    .D(_0203_),
    .QB(_3525_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _6880_ (.Q(\u_core.seq_buf_wr_addr[1] ),
    .C(clknet_leaf_5_clk_regs),
    .D(_0204_),
    .QB(_3524_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _6881_ (.Q(\u_core.seq_buf_wr_addr[2] ),
    .C(clknet_leaf_3_clk_regs),
    .D(_0205_),
    .QB(_3523_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _6882_ (.Q(\u_core.seq_buf_wr_addr[3] ),
    .C(clknet_leaf_3_clk_regs),
    .D(_0206_),
    .QB(_3522_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _6883_ (.Q(\u_core.seq_buf_wr_data[0] ),
    .C(clknet_leaf_35_clk_regs),
    .D(_0207_),
    .QB(_3521_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6884_ (.Q(\u_core.seq_buf_wr_data[1] ),
    .C(clknet_leaf_35_clk_regs),
    .D(_0208_),
    .QB(_3520_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6885_ (.Q(\u_core.seq_buf_wr_data[2] ),
    .C(clknet_leaf_16_clk_regs),
    .D(_0209_),
    .QB(_3519_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _6886_ (.Q(\u_core.seq_buf_wr_data[3] ),
    .C(clknet_leaf_19_clk_regs),
    .D(_0210_),
    .QB(_3518_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _6887_ (.Q(\u_core.seq_buf_wr_data[4] ),
    .C(clknet_leaf_34_clk_regs),
    .D(_0211_),
    .QB(_3517_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _6888_ (.Q(\u_core.seq_buf_wr_data[5] ),
    .C(clknet_leaf_34_clk_regs),
    .D(_0212_),
    .QB(_3516_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _6889_ (.Q(\u_core.seq_buf_wr_data[6] ),
    .C(clknet_leaf_33_clk_regs),
    .D(_0213_),
    .QB(_3515_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _6890_ (.Q(\u_core.seq_buf_wr_data[7] ),
    .C(clknet_leaf_32_clk_regs),
    .D(_0214_),
    .QB(_3514_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6891_ (.Q(\u_core.seq_buf_wr_data[8] ),
    .C(clknet_leaf_19_clk_regs),
    .D(_0215_),
    .QB(_3513_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _6892_ (.Q(\u_core.seq_buf_wr_data[9] ),
    .C(clknet_leaf_27_clk_regs),
    .D(_0216_),
    .QB(_3512_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _6893_ (.Q(\u_core.seq_buf_wr_data[10] ),
    .C(clknet_leaf_35_clk_regs),
    .D(_0217_),
    .QB(_3511_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _6894_ (.Q(\u_core.seq_buf_wr_data[11] ),
    .C(clknet_leaf_31_clk_regs),
    .D(_0218_),
    .QB(_3510_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6895_ (.Q(\u_core.seq_buf_wr_data[12] ),
    .C(clknet_leaf_28_clk_regs),
    .D(_0219_),
    .QB(_3509_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _6896_ (.Q(\u_core.seq_buf_wr_data[13] ),
    .C(clknet_leaf_36_clk_regs),
    .D(_0220_),
    .QB(_3508_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6897_ (.Q(\u_core.seq_buf_wr_data[14] ),
    .C(clknet_leaf_27_clk_regs),
    .D(_0221_),
    .QB(_3507_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _6898_ (.Q(\u_core.seq_buf_wr_data[15] ),
    .C(clknet_leaf_13_clk_regs),
    .D(_0222_),
    .QB(_3506_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _6899_ (.Q(\u_core.seq_buf_wr_data[16] ),
    .C(clknet_leaf_16_clk_regs),
    .D(_0223_),
    .QB(_3505_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _6900_ (.Q(\u_core.seq_buf_rd_addr[0] ),
    .C(clknet_leaf_145_clk_regs),
    .D(_0224_),
    .QB(_0133_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _6901_ (.Q(\u_core.seq_buf_rd_addr[1] ),
    .C(clknet_leaf_145_clk_regs),
    .D(_0225_),
    .QB(_0135_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _6902_ (.Q(\u_core.seq_buf_rd_addr[2] ),
    .C(clknet_leaf_145_clk_regs),
    .D(_0226_),
    .QB(_0134_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _6903_ (.Q(\u_core.seq_buf_rd_addr[3] ),
    .C(clknet_leaf_1_clk_regs),
    .D(_0227_),
    .QB(_0136_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _6904_ (.Q(\u_core.u_dsp_sequencer.x_e0[0] ),
    .C(clknet_leaf_126_clk_regs),
    .D(_0228_),
    .QB(_3504_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6905_ (.Q(\u_core.u_dsp_sequencer.x_e0[1] ),
    .C(clknet_leaf_125_clk_regs),
    .D(_0229_),
    .QB(_3503_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6906_ (.Q(\u_core.u_dsp_sequencer.x_e0[2] ),
    .C(clknet_leaf_117_clk_regs),
    .D(_0230_),
    .QB(_3502_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _6907_ (.Q(\u_core.u_dsp_sequencer.x_e0[3] ),
    .C(clknet_leaf_92_clk_regs),
    .D(_0231_),
    .QB(_3501_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _6908_ (.Q(\u_core.u_dsp_sequencer.x_e0[4] ),
    .C(clknet_leaf_92_clk_regs),
    .D(_0232_),
    .QB(_3500_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _6909_ (.Q(\u_core.u_dsp_sequencer.x_e0[5] ),
    .C(clknet_leaf_89_clk_regs),
    .D(_0233_),
    .QB(_3499_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _6910_ (.Q(\u_core.u_dsp_sequencer.x_e0[6] ),
    .C(clknet_leaf_90_clk_regs),
    .D(_0234_),
    .QB(_3498_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _6911_ (.Q(\u_core.u_dsp_sequencer.x_e0[7] ),
    .C(clknet_leaf_95_clk_regs),
    .D(_0235_),
    .QB(_3497_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _6912_ (.Q(\u_core.u_dsp_sequencer.x_e0[8] ),
    .C(clknet_leaf_81_clk_regs),
    .D(_0236_),
    .QB(_3496_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _6913_ (.Q(\u_core.u_dsp_sequencer.x_e0[9] ),
    .C(clknet_leaf_80_clk_regs),
    .D(_0237_),
    .QB(_3495_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _6914_ (.Q(\u_core.u_dsp_sequencer.x_e0[10] ),
    .C(clknet_leaf_78_clk_regs),
    .D(_0238_),
    .QB(_3494_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _6915_ (.Q(\u_core.u_dsp_sequencer.x_e0[11] ),
    .C(clknet_leaf_76_clk_regs),
    .D(_0239_),
    .QB(_3493_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _6916_ (.Q(\u_core.u_dsp_sequencer.x_e0[12] ),
    .C(clknet_leaf_77_clk_regs),
    .D(_0240_),
    .QB(_3492_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _6917_ (.Q(\u_core.u_dsp_sequencer.x_e0[13] ),
    .C(clknet_leaf_78_clk_regs),
    .D(_0241_),
    .QB(_3491_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _6918_ (.Q(\u_core.u_dsp_sequencer.x_e0[14] ),
    .C(clknet_leaf_82_clk_regs),
    .D(_0242_),
    .QB(_3490_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _6919_ (.Q(\u_core.u_dsp_sequencer.x_e0[15] ),
    .C(clknet_leaf_86_clk_regs),
    .D(_0243_),
    .QB(_3489_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _6920_ (.Q(\u_core.u_dsp_sequencer.x_e0[16] ),
    .C(clknet_leaf_87_clk_regs),
    .D(_0244_),
    .QB(_3488_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _6921_ (.Q(\u_core.u_dsp_sequencer.x_e_save[0] ),
    .C(clknet_leaf_127_clk_regs),
    .D(_0245_),
    .QB(_3487_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _6922_ (.Q(\u_core.u_dsp_sequencer.x_e_save[1] ),
    .C(clknet_leaf_127_clk_regs),
    .D(_0246_),
    .QB(_3486_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _6923_ (.Q(\u_core.u_dsp_sequencer.x_e_save[2] ),
    .C(clknet_leaf_117_clk_regs),
    .D(_0247_),
    .QB(_3485_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _6924_ (.Q(\u_core.u_dsp_sequencer.x_e_save[3] ),
    .C(clknet_leaf_102_clk_regs),
    .D(_0248_),
    .QB(_3484_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _6925_ (.Q(\u_core.u_dsp_sequencer.x_e_save[4] ),
    .C(clknet_leaf_93_clk_regs),
    .D(_0249_),
    .QB(_3483_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _6926_ (.Q(\u_core.u_dsp_sequencer.x_e_save[5] ),
    .C(clknet_leaf_91_clk_regs),
    .D(_0250_),
    .QB(_3482_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _6927_ (.Q(\u_core.u_dsp_sequencer.x_e_save[6] ),
    .C(clknet_leaf_90_clk_regs),
    .D(_0251_),
    .QB(_3481_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _6928_ (.Q(\u_core.u_dsp_sequencer.x_e_save[7] ),
    .C(clknet_leaf_95_clk_regs),
    .D(_0252_),
    .QB(_3480_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _6929_ (.Q(\u_core.u_dsp_sequencer.x_e_save[8] ),
    .C(clknet_leaf_82_clk_regs),
    .D(_0253_),
    .QB(_3479_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _6930_ (.Q(\u_core.u_dsp_sequencer.x_e_save[9] ),
    .C(clknet_leaf_79_clk_regs),
    .D(_0254_),
    .QB(_3478_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _6931_ (.Q(\u_core.u_dsp_sequencer.x_e_save[10] ),
    .C(clknet_leaf_78_clk_regs),
    .D(_0255_),
    .QB(_3477_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _6932_ (.Q(\u_core.u_dsp_sequencer.x_e_save[11] ),
    .C(clknet_leaf_77_clk_regs),
    .D(_0256_),
    .QB(_3476_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _6933_ (.Q(\u_core.u_dsp_sequencer.x_e_save[12] ),
    .C(clknet_leaf_77_clk_regs),
    .D(_0257_),
    .QB(_3475_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _6934_ (.Q(\u_core.u_dsp_sequencer.x_e_save[13] ),
    .C(clknet_leaf_79_clk_regs),
    .D(_0258_),
    .QB(_3474_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _6935_ (.Q(\u_core.u_dsp_sequencer.x_e_save[14] ),
    .C(clknet_leaf_82_clk_regs),
    .D(_0259_),
    .QB(_3473_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _6936_ (.Q(\u_core.u_dsp_sequencer.x_e_save[15] ),
    .C(clknet_leaf_83_clk_regs),
    .D(_0260_),
    .QB(_3472_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _6937_ (.Q(\u_core.u_dsp_sequencer.x_e_save[16] ),
    .C(clknet_leaf_87_clk_regs),
    .D(_0261_),
    .QB(_3471_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _6938_ (.Q(\u_core.u_dsp_sequencer.x_odd[0] ),
    .C(clknet_leaf_37_clk_regs),
    .D(_0262_),
    .QB(_3470_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _6939_ (.Q(\u_core.u_dsp_sequencer.x_odd[1] ),
    .C(clknet_leaf_48_clk_regs),
    .D(_0263_),
    .QB(_3469_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _6940_ (.Q(\u_core.u_dsp_sequencer.x_odd[2] ),
    .C(clknet_leaf_48_clk_regs),
    .D(_0264_),
    .QB(_3468_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _6941_ (.Q(\u_core.u_dsp_sequencer.x_odd[3] ),
    .C(clknet_leaf_46_clk_regs),
    .D(_0265_),
    .QB(_3467_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _6942_ (.Q(\u_core.u_dsp_sequencer.x_odd[4] ),
    .C(clknet_leaf_51_clk_regs),
    .D(_0266_),
    .QB(_3466_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _6943_ (.Q(\u_core.u_dsp_sequencer.x_odd[5] ),
    .C(clknet_leaf_49_clk_regs),
    .D(_0267_),
    .QB(_3465_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _6944_ (.Q(\u_core.u_dsp_sequencer.x_odd[6] ),
    .C(clknet_leaf_48_clk_regs),
    .D(_0268_),
    .QB(_3464_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _6945_ (.Q(\u_core.u_dsp_sequencer.x_odd[7] ),
    .C(clknet_leaf_49_clk_regs),
    .D(_0269_),
    .QB(_3463_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _6946_ (.Q(\u_core.u_dsp_sequencer.x_odd[8] ),
    .C(clknet_leaf_45_clk_regs),
    .D(_0270_),
    .QB(_3462_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _6947_ (.Q(\u_core.u_dsp_sequencer.x_odd[9] ),
    .C(clknet_leaf_58_clk_regs),
    .D(_0271_),
    .QB(_3461_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _6948_ (.Q(\u_core.u_dsp_sequencer.x_odd[10] ),
    .C(clknet_leaf_59_clk_regs),
    .D(_0272_),
    .QB(_3460_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _6949_ (.Q(\u_core.u_dsp_sequencer.x_odd[11] ),
    .C(clknet_leaf_57_clk_regs),
    .D(_0273_),
    .QB(_3459_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _6950_ (.Q(\u_core.u_dsp_sequencer.x_odd[12] ),
    .C(clknet_leaf_60_clk_regs),
    .D(_0274_),
    .QB(_3458_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _6951_ (.Q(\u_core.u_dsp_sequencer.x_odd[13] ),
    .C(clknet_leaf_43_clk_regs),
    .D(_0275_),
    .QB(_3457_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _6952_ (.Q(\u_core.u_dsp_sequencer.x_odd[14] ),
    .C(clknet_leaf_44_clk_regs),
    .D(_0276_),
    .QB(_3456_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _6953_ (.Q(\u_core.u_dsp_sequencer.x_odd[15] ),
    .C(clknet_leaf_46_clk_regs),
    .D(_0277_),
    .QB(_3455_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _6954_ (.Q(\u_core.u_dsp_sequencer.x_odd[16] ),
    .C(clknet_leaf_46_clk_regs),
    .D(_0278_),
    .QB(_3454_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _6955_ (.Q(\u_core.u_dsp_sequencer.d_prev[0] ),
    .C(clknet_leaf_134_clk_regs),
    .D(_0279_),
    .QB(_3453_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6956_ (.Q(\u_core.u_dsp_sequencer.d_prev[1] ),
    .C(clknet_leaf_137_clk_regs),
    .D(_0280_),
    .QB(_3452_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _6957_ (.Q(\u_core.u_dsp_sequencer.d_prev[2] ),
    .C(clknet_leaf_134_clk_regs),
    .D(_0281_),
    .QB(_3451_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _6958_ (.Q(\u_core.u_dsp_sequencer.d_prev[3] ),
    .C(clknet_leaf_134_clk_regs),
    .D(_0282_),
    .QB(_3450_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6959_ (.Q(\u_core.u_dsp_sequencer.d_prev[4] ),
    .C(clknet_leaf_135_clk_regs),
    .D(_0283_),
    .QB(_3449_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _6960_ (.Q(\u_core.u_dsp_sequencer.d_prev[5] ),
    .C(clknet_leaf_133_clk_regs),
    .D(_0284_),
    .QB(_3448_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6961_ (.Q(\u_core.u_dsp_sequencer.d_prev[6] ),
    .C(clknet_leaf_133_clk_regs),
    .D(_0285_),
    .QB(_3447_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6962_ (.Q(\u_core.u_dsp_sequencer.d_prev[7] ),
    .C(clknet_leaf_132_clk_regs),
    .D(_0286_),
    .QB(_3446_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _6963_ (.Q(\u_core.u_dsp_sequencer.d_prev[8] ),
    .C(clknet_leaf_11_clk_regs),
    .D(_0287_),
    .QB(_3445_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6964_ (.Q(\u_core.u_dsp_sequencer.d_prev[9] ),
    .C(clknet_leaf_131_clk_regs),
    .D(_0288_),
    .QB(_3444_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _6965_ (.Q(\u_core.u_dsp_sequencer.d_prev[10] ),
    .C(clknet_leaf_88_clk_regs),
    .D(_0289_),
    .QB(_3443_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6966_ (.Q(\u_core.u_dsp_sequencer.d_prev[11] ),
    .C(clknet_leaf_39_clk_regs),
    .D(_0290_),
    .QB(_3442_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _6967_ (.Q(\u_core.u_dsp_sequencer.d_prev[12] ),
    .C(clknet_leaf_12_clk_regs),
    .D(_0291_),
    .QB(_3441_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _6968_ (.Q(\u_core.u_dsp_sequencer.d_prev[13] ),
    .C(clknet_leaf_40_clk_regs),
    .D(_0292_),
    .QB(_3440_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _6969_ (.Q(\u_core.u_dsp_sequencer.d_prev[14] ),
    .C(clknet_leaf_12_clk_regs),
    .D(_0293_),
    .QB(_3439_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6970_ (.Q(\u_core.u_dsp_sequencer.d_prev[15] ),
    .C(clknet_leaf_131_clk_regs),
    .D(_0294_),
    .QB(_3438_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _6971_ (.Q(\u_core.u_dsp_sequencer.d_prev[16] ),
    .C(clknet_leaf_130_clk_regs),
    .D(_0295_),
    .QB(_3437_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _6972_ (.Q(\u_core.u_dsp_sequencer.hold_reg[0] ),
    .C(clknet_leaf_134_clk_regs),
    .D(_0296_),
    .QB(_3436_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _6973_ (.Q(\u_core.u_dsp_sequencer.hold_reg[1] ),
    .C(clknet_leaf_135_clk_regs),
    .D(_0297_),
    .QB(_3435_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _6974_ (.Q(\u_core.u_dsp_sequencer.hold_reg[2] ),
    .C(clknet_leaf_136_clk_regs),
    .D(_0298_),
    .QB(_3434_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _6975_ (.Q(\u_core.u_dsp_sequencer.hold_reg[3] ),
    .C(clknet_leaf_135_clk_regs),
    .D(_0299_),
    .QB(_3433_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _6976_ (.Q(\u_core.u_dsp_sequencer.hold_reg[4] ),
    .C(clknet_leaf_135_clk_regs),
    .D(_0300_),
    .QB(_3432_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6977_ (.Q(\u_core.u_dsp_sequencer.hold_reg[5] ),
    .C(clknet_leaf_9_clk_regs),
    .D(_0301_),
    .QB(_3431_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _6978_ (.Q(\u_core.u_dsp_sequencer.hold_reg[6] ),
    .C(clknet_leaf_12_clk_regs),
    .D(_0302_),
    .QB(_3430_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _6979_ (.Q(\u_core.u_dsp_sequencer.hold_reg[7] ),
    .C(clknet_leaf_12_clk_regs),
    .D(_0303_),
    .QB(_3429_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6980_ (.Q(\u_core.u_dsp_sequencer.hold_reg[8] ),
    .C(clknet_leaf_13_clk_regs),
    .D(_0304_),
    .QB(_3428_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _6981_ (.Q(\u_core.u_dsp_sequencer.hold_reg[9] ),
    .C(clknet_leaf_11_clk_regs),
    .D(_0305_),
    .QB(_3427_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _6982_ (.Q(\u_core.u_dsp_sequencer.hold_reg[10] ),
    .C(clknet_leaf_16_clk_regs),
    .D(_0306_),
    .QB(_3426_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _6983_ (.Q(\u_core.u_dsp_sequencer.hold_reg[11] ),
    .C(clknet_leaf_13_clk_regs),
    .D(_0307_),
    .QB(_3425_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _6984_ (.Q(\u_core.u_dsp_sequencer.hold_reg[12] ),
    .C(clknet_leaf_36_clk_regs),
    .D(_0308_),
    .QB(_3424_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _6985_ (.Q(\u_core.u_dsp_sequencer.hold_reg[13] ),
    .C(clknet_leaf_35_clk_regs),
    .D(_0309_),
    .QB(_3423_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _6986_ (.Q(\u_core.u_dsp_sequencer.hold_reg[14] ),
    .C(clknet_leaf_38_clk_regs),
    .D(_0310_),
    .QB(_3422_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _6987_ (.Q(\u_core.u_dsp_sequencer.hold_reg[15] ),
    .C(clknet_leaf_13_clk_regs),
    .D(_0311_),
    .QB(_3421_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _6988_ (.Q(\u_core.u_dsp_sequencer.hold_reg[16] ),
    .C(clknet_leaf_10_clk_regs),
    .D(_0312_),
    .QB(_3420_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _6989_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[0] ),
    .C(clknet_leaf_126_clk_regs),
    .D(_0313_),
    .QB(_3419_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _6990_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[1] ),
    .C(clknet_leaf_137_clk_regs),
    .D(_0314_),
    .QB(_3418_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _6991_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[2] ),
    .C(clknet_leaf_126_clk_regs),
    .D(_0315_),
    .QB(_3417_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _6992_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[3] ),
    .C(clknet_leaf_130_clk_regs),
    .D(_0316_),
    .QB(_3416_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _6993_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[4] ),
    .C(clknet_leaf_130_clk_regs),
    .D(_0317_),
    .QB(_3415_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _6994_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[5] ),
    .C(clknet_leaf_89_clk_regs),
    .D(_0318_),
    .QB(_3414_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _6995_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[6] ),
    .C(clknet_leaf_89_clk_regs),
    .D(_0319_),
    .QB(_3413_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _6996_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[7] ),
    .C(clknet_leaf_82_clk_regs),
    .D(_0320_),
    .QB(_3412_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _6997_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[8] ),
    .C(clknet_leaf_84_clk_regs),
    .D(_0321_),
    .QB(_3411_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _6998_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[9] ),
    .C(clknet_leaf_81_clk_regs),
    .D(_0322_),
    .QB(_3410_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _6999_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[10] ),
    .C(clknet_leaf_78_clk_regs),
    .D(_0323_),
    .QB(_3409_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7000_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[11] ),
    .C(clknet_leaf_75_clk_regs),
    .D(_0324_),
    .QB(_3408_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7001_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[12] ),
    .C(clknet_leaf_77_clk_regs),
    .D(_0325_),
    .QB(_3407_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _7002_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[13] ),
    .C(clknet_leaf_81_clk_regs),
    .D(_0326_),
    .QB(_3406_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7003_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[14] ),
    .C(clknet_leaf_83_clk_regs),
    .D(_0327_),
    .QB(_3405_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7004_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[15] ),
    .C(clknet_leaf_86_clk_regs),
    .D(_0328_),
    .QB(_3404_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _7005_ (.Q(\u_core.u_dsp_sequencer.hold_reg_even[16] ),
    .C(clknet_leaf_86_clk_regs),
    .D(_0329_),
    .QB(_3403_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _7006_ (.Q(\u_core.u_dsp_sequencer.s_reg[0] ),
    .C(clknet_leaf_127_clk_regs),
    .D(_0330_),
    .QB(_3402_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _7007_ (.Q(\u_core.u_dsp_sequencer.s_reg[1] ),
    .C(clknet_leaf_117_clk_regs),
    .D(_0331_),
    .QB(_3401_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7008_ (.Q(\u_core.u_dsp_sequencer.s_reg[2] ),
    .C(clknet_leaf_115_clk_regs),
    .D(_0332_),
    .QB(_3400_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7009_ (.Q(\u_core.u_dsp_sequencer.s_reg[3] ),
    .C(clknet_leaf_103_clk_regs),
    .D(_0333_),
    .QB(_3399_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7010_ (.Q(\u_core.u_dsp_sequencer.s_reg[4] ),
    .C(clknet_leaf_92_clk_regs),
    .D(_0334_),
    .QB(_3398_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7011_ (.Q(\u_core.u_dsp_sequencer.s_reg[5] ),
    .C(clknet_leaf_91_clk_regs),
    .D(_0335_),
    .QB(_3397_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _7012_ (.Q(\u_core.u_dsp_sequencer.s_reg[6] ),
    .C(clknet_leaf_95_clk_regs),
    .D(_0336_),
    .QB(_3396_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7013_ (.Q(\u_core.u_dsp_sequencer.s_reg[7] ),
    .C(clknet_leaf_94_clk_regs),
    .D(_0337_),
    .QB(_3395_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7014_ (.Q(\u_core.u_dsp_sequencer.s_reg[8] ),
    .C(clknet_leaf_80_clk_regs),
    .D(_0338_),
    .QB(_3394_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7015_ (.Q(\u_core.u_dsp_sequencer.s_reg[9] ),
    .C(clknet_leaf_80_clk_regs),
    .D(_0339_),
    .QB(_3393_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7016_ (.Q(\u_core.u_dsp_sequencer.s_reg[10] ),
    .C(clknet_leaf_79_clk_regs),
    .D(_0340_),
    .QB(_3392_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _7017_ (.Q(\u_core.u_dsp_sequencer.s_reg[11] ),
    .C(clknet_leaf_98_clk_regs),
    .D(_0341_),
    .QB(_3391_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7018_ (.Q(\u_core.u_dsp_sequencer.s_reg[12] ),
    .C(clknet_leaf_80_clk_regs),
    .D(_0342_),
    .QB(_3390_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7019_ (.Q(\u_core.u_dsp_sequencer.s_reg[13] ),
    .C(clknet_leaf_81_clk_regs),
    .D(_0343_),
    .QB(_3389_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7020_ (.Q(\u_core.u_dsp_sequencer.s_reg[14] ),
    .C(clknet_leaf_96_clk_regs),
    .D(_0344_),
    .QB(_3388_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7021_ (.Q(\u_core.u_dsp_sequencer.s_reg[15] ),
    .C(clknet_leaf_89_clk_regs),
    .D(_0345_),
    .QB(_3387_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _7022_ (.Q(\u_core.u_dsp_sequencer.s_reg[16] ),
    .C(clknet_leaf_87_clk_regs),
    .D(_0346_),
    .QB(_3386_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7023_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[0] ),
    .C(clknet_leaf_30_clk_regs),
    .D(_0347_),
    .QB(_3385_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _7024_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[1] ),
    .C(clknet_leaf_30_clk_regs),
    .D(_0348_),
    .QB(_3384_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _7025_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[2] ),
    .C(clknet_leaf_29_clk_regs),
    .D(_0349_),
    .QB(_3383_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _7026_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[3] ),
    .C(clknet_leaf_49_clk_regs),
    .D(_0350_),
    .QB(_3382_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7027_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[4] ),
    .C(clknet_leaf_51_clk_regs),
    .D(_0351_),
    .QB(_3381_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _7028_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[5] ),
    .C(clknet_leaf_50_clk_regs),
    .D(_0352_),
    .QB(_3380_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7029_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[6] ),
    .C(clknet_leaf_28_clk_regs),
    .D(_0353_),
    .QB(_3379_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7030_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[7] ),
    .C(clknet_leaf_51_clk_regs),
    .D(_0354_),
    .QB(_3378_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7031_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[8] ),
    .C(clknet_leaf_54_clk_regs),
    .D(_0355_),
    .QB(_3377_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7032_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[9] ),
    .C(clknet_leaf_54_clk_regs),
    .D(_0356_),
    .QB(_3376_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7033_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[10] ),
    .C(clknet_leaf_57_clk_regs),
    .D(_0357_),
    .QB(_3375_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _7034_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[11] ),
    .C(clknet_leaf_58_clk_regs),
    .D(_0358_),
    .QB(_3374_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7035_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[12] ),
    .C(clknet_leaf_59_clk_regs),
    .D(_0359_),
    .QB(_3373_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _7036_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[13] ),
    .C(clknet_leaf_60_clk_regs),
    .D(_0360_),
    .QB(_3372_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _7037_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[14] ),
    .C(clknet_leaf_43_clk_regs),
    .D(_0361_),
    .QB(_3371_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _7038_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[15] ),
    .C(clknet_leaf_44_clk_regs),
    .D(_0362_),
    .QB(_3370_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7039_ (.Q(\u_core.u_dsp_sequencer.d_pipe0[16] ),
    .C(clknet_leaf_47_clk_regs),
    .D(_0363_),
    .QB(_3369_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7040_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[0] ),
    .C(clknet_leaf_47_clk_regs),
    .D(_0364_),
    .QB(_3368_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _7041_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[1] ),
    .C(clknet_leaf_29_clk_regs),
    .D(_0365_),
    .QB(_3367_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7042_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[2] ),
    .C(clknet_leaf_29_clk_regs),
    .D(_0366_),
    .QB(_3366_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7043_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[3] ),
    .C(clknet_leaf_45_clk_regs),
    .D(_0367_),
    .QB(_3365_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7044_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[4] ),
    .C(clknet_leaf_50_clk_regs),
    .D(_0368_),
    .QB(_3364_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7045_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[5] ),
    .C(clknet_leaf_54_clk_regs),
    .D(_0369_),
    .QB(_3363_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7046_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[6] ),
    .C(clknet_leaf_28_clk_regs),
    .D(_0370_),
    .QB(_3362_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7047_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[7] ),
    .C(clknet_leaf_50_clk_regs),
    .D(_0371_),
    .QB(_3361_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7048_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[8] ),
    .C(clknet_leaf_58_clk_regs),
    .D(_0372_),
    .QB(_3360_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _7049_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[9] ),
    .C(clknet_leaf_58_clk_regs),
    .D(_0373_),
    .QB(_3359_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _7050_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[10] ),
    .C(clknet_leaf_63_clk_regs),
    .D(_0374_),
    .QB(_3358_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _7051_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[11] ),
    .C(clknet_leaf_57_clk_regs),
    .D(_0375_),
    .QB(_3357_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _7052_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[12] ),
    .C(clknet_leaf_60_clk_regs),
    .D(_0376_),
    .QB(_3356_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7053_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[13] ),
    .C(clknet_leaf_61_clk_regs),
    .D(_0377_),
    .QB(_3355_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7054_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[14] ),
    .C(clknet_leaf_60_clk_regs),
    .D(_0378_),
    .QB(_3354_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7055_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[15] ),
    .C(clknet_leaf_44_clk_regs),
    .D(_0379_),
    .QB(_3353_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7056_ (.Q(\u_core.u_dsp_sequencer.d_pipe1[16] ),
    .C(clknet_leaf_47_clk_regs),
    .D(_0380_),
    .QB(_3352_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7057_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[0] ),
    .C(clknet_leaf_128_clk_regs),
    .D(_0381_),
    .QB(_3351_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7058_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[1] ),
    .C(clknet_leaf_117_clk_regs),
    .D(_0382_),
    .QB(_3350_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _7059_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[2] ),
    .C(clknet_leaf_116_clk_regs),
    .D(_0383_),
    .QB(_3349_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _7060_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[3] ),
    .C(clknet_leaf_128_clk_regs),
    .D(_0384_),
    .QB(_3348_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _7061_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[4] ),
    .C(clknet_leaf_92_clk_regs),
    .D(_0385_),
    .QB(_3347_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _7062_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[5] ),
    .C(clknet_leaf_91_clk_regs),
    .D(_0386_),
    .QB(_3346_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7063_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[6] ),
    .C(clknet_leaf_90_clk_regs),
    .D(_0387_),
    .QB(_3345_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _7064_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[7] ),
    .C(clknet_leaf_95_clk_regs),
    .D(_0388_),
    .QB(_3344_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7065_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[8] ),
    .C(clknet_leaf_96_clk_regs),
    .D(_0389_),
    .QB(_3343_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7066_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[9] ),
    .C(clknet_leaf_96_clk_regs),
    .D(_0390_),
    .QB(_3342_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7067_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[10] ),
    .C(clknet_leaf_97_clk_regs),
    .D(_0391_),
    .QB(_3341_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7068_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[11] ),
    .C(clknet_leaf_97_clk_regs),
    .D(_0392_),
    .QB(_3340_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7069_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[12] ),
    .C(clknet_leaf_98_clk_regs),
    .D(_0393_),
    .QB(_3339_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _7070_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[13] ),
    .C(clknet_leaf_99_clk_regs),
    .D(_0394_),
    .QB(_3338_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7071_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[14] ),
    .C(clknet_leaf_96_clk_regs),
    .D(_0395_),
    .QB(_3337_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7072_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[15] ),
    .C(clknet_leaf_101_clk_regs),
    .D(_0396_),
    .QB(_3336_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _7073_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.upd_out[16] ),
    .C(clknet_leaf_103_clk_regs),
    .D(_0397_),
    .QB(_3335_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7074_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[0] ),
    .C(clknet_leaf_130_clk_regs),
    .D(_0398_),
    .QB(_3334_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _7075_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[1] ),
    .C(clknet_leaf_129_clk_regs),
    .D(_0399_),
    .QB(_0108_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7076_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[2] ),
    .C(clknet_leaf_129_clk_regs),
    .D(_0400_),
    .QB(_0107_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _7077_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[3] ),
    .C(clknet_leaf_129_clk_regs),
    .D(_0401_),
    .QB(_0106_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _7078_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[4] ),
    .C(clknet_leaf_129_clk_regs),
    .D(_0402_),
    .QB(_0105_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _7079_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[5] ),
    .C(clknet_leaf_91_clk_regs),
    .D(_0403_),
    .QB(_0104_),
    .CLR(hfn_buf_65_L0_net_37));
 DFCL11 _7080_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[6] ),
    .C(clknet_leaf_93_clk_regs),
    .D(_0404_),
    .QB(_0103_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7081_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[7] ),
    .C(clknet_leaf_93_clk_regs),
    .D(_0405_),
    .QB(_0102_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7082_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[8] ),
    .C(clknet_leaf_94_clk_regs),
    .D(_0406_),
    .QB(_0101_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7083_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[9] ),
    .C(clknet_leaf_101_clk_regs),
    .D(_0407_),
    .QB(_0100_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7084_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[10] ),
    .C(clknet_leaf_101_clk_regs),
    .D(_0408_),
    .QB(_0099_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7085_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[11] ),
    .C(clknet_leaf_99_clk_regs),
    .D(_0409_),
    .QB(_0098_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7086_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[12] ),
    .C(clknet_leaf_100_clk_regs),
    .D(_0410_),
    .QB(_0097_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7087_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[13] ),
    .C(clknet_leaf_100_clk_regs),
    .D(_0411_),
    .QB(_0096_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7088_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[14] ),
    .C(clknet_leaf_100_clk_regs),
    .D(_0412_),
    .QB(_0095_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7089_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[15] ),
    .C(clknet_leaf_100_clk_regs),
    .D(_0413_),
    .QB(_0094_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7090_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_avg_d[16] ),
    .C(clknet_leaf_105_clk_regs),
    .D(_0414_),
    .QB(_0093_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7091_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[0] ),
    .C(clknet_leaf_128_clk_regs),
    .D(_0415_),
    .QB(_3333_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _7092_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[1] ),
    .C(clknet_leaf_128_clk_regs),
    .D(_0416_),
    .QB(_3332_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7093_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[2] ),
    .C(clknet_leaf_116_clk_regs),
    .D(_0417_),
    .QB(_3331_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7094_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[3] ),
    .C(clknet_leaf_102_clk_regs),
    .D(_0418_),
    .QB(_3330_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _7095_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[4] ),
    .C(clknet_leaf_93_clk_regs),
    .D(_0419_),
    .QB(_3329_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7096_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[5] ),
    .C(clknet_leaf_90_clk_regs),
    .D(_0420_),
    .QB(_3328_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7097_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[6] ),
    .C(clknet_leaf_94_clk_regs),
    .D(_0421_),
    .QB(_3327_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7098_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[7] ),
    .C(clknet_leaf_94_clk_regs),
    .D(_0422_),
    .QB(_3326_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7099_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[8] ),
    .C(clknet_leaf_97_clk_regs),
    .D(_0423_),
    .QB(_3325_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7100_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[9] ),
    .C(clknet_leaf_97_clk_regs),
    .D(_0424_),
    .QB(_3324_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7101_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[10] ),
    .C(clknet_leaf_79_clk_regs),
    .D(_0425_),
    .QB(_3323_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _7102_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[11] ),
    .C(clknet_leaf_98_clk_regs),
    .D(_0426_),
    .QB(_3322_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _7103_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[12] ),
    .C(clknet_leaf_98_clk_regs),
    .D(_0427_),
    .QB(_3321_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _7104_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[13] ),
    .C(clknet_leaf_99_clk_regs),
    .D(_0428_),
    .QB(_3320_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7105_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[14] ),
    .C(clknet_leaf_99_clk_regs),
    .D(_0429_),
    .QB(_3319_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7106_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[15] ),
    .C(clknet_leaf_102_clk_regs),
    .D(_0430_),
    .QB(_3318_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7107_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_target[16] ),
    .C(clknet_leaf_102_clk_regs),
    .D(_0431_),
    .QB(_3317_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _7108_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_is_inv ),
    .C(clknet_leaf_116_clk_regs),
    .D(_0432_),
    .QB(_3316_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7109_ (.Q(\u_core.u_dsp_sequencer.pred_out[0] ),
    .C(clknet_leaf_39_clk_regs),
    .D(_0433_),
    .QB(_3315_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7110_ (.Q(\u_core.u_dsp_sequencer.pred_out[1] ),
    .C(clknet_leaf_39_clk_regs),
    .D(_0434_),
    .QB(_3314_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7111_ (.Q(\u_core.u_dsp_sequencer.pred_out[2] ),
    .C(clknet_leaf_38_clk_regs),
    .D(_0435_),
    .QB(_3313_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7112_ (.Q(\u_core.u_dsp_sequencer.pred_out[3] ),
    .C(clknet_leaf_38_clk_regs),
    .D(_0436_),
    .QB(_3312_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _7113_ (.Q(\u_core.u_dsp_sequencer.pred_out[4] ),
    .C(clknet_leaf_37_clk_regs),
    .D(_0437_),
    .QB(_3311_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7114_ (.Q(\u_core.u_dsp_sequencer.pred_out[5] ),
    .C(clknet_leaf_131_clk_regs),
    .D(_0438_),
    .QB(_3310_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7115_ (.Q(\u_core.u_dsp_sequencer.pred_out[6] ),
    .C(clknet_leaf_37_clk_regs),
    .D(_0439_),
    .QB(_3309_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _7116_ (.Q(\u_core.u_dsp_sequencer.pred_out[7] ),
    .C(clknet_leaf_132_clk_regs),
    .D(_0440_),
    .QB(_3308_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _7117_ (.Q(\u_core.u_dsp_sequencer.pred_out[8] ),
    .C(clknet_leaf_36_clk_regs),
    .D(_0441_),
    .QB(_3307_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _7118_ (.Q(\u_core.u_dsp_sequencer.pred_out[9] ),
    .C(clknet_leaf_131_clk_regs),
    .D(_0442_),
    .QB(_3306_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7119_ (.Q(\u_core.u_dsp_sequencer.pred_out[10] ),
    .C(clknet_leaf_40_clk_regs),
    .D(_0443_),
    .QB(_3305_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7120_ (.Q(\u_core.u_dsp_sequencer.pred_out[11] ),
    .C(clknet_leaf_39_clk_regs),
    .D(_0444_),
    .QB(_3304_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7121_ (.Q(\u_core.u_dsp_sequencer.pred_out[12] ),
    .C(clknet_leaf_41_clk_regs),
    .D(_0445_),
    .QB(_3303_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _7122_ (.Q(\u_core.u_dsp_sequencer.pred_out[13] ),
    .C(clknet_leaf_38_clk_regs),
    .D(_0446_),
    .QB(_3302_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _7123_ (.Q(\u_core.u_dsp_sequencer.pred_out[14] ),
    .C(clknet_leaf_37_clk_regs),
    .D(_0447_),
    .QB(_3301_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7124_ (.Q(\u_core.u_dsp_sequencer.pred_out[15] ),
    .C(clknet_leaf_40_clk_regs),
    .D(_0448_),
    .QB(_3300_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7125_ (.Q(\u_core.u_dsp_sequencer.pred_out[16] ),
    .C(clknet_leaf_41_clk_regs),
    .D(_0449_),
    .QB(_3299_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _7126_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[0] ),
    .C(clknet_leaf_40_clk_regs),
    .D(_0450_),
    .QB(_3298_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7127_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[1] ),
    .C(clknet_leaf_88_clk_regs),
    .D(_0451_),
    .QB(_0128_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _7128_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[2] ),
    .C(clknet_leaf_88_clk_regs),
    .D(_0452_),
    .QB(_0127_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7129_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[3] ),
    .C(clknet_leaf_87_clk_regs),
    .D(_0453_),
    .QB(_0126_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7130_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[4] ),
    .C(clknet_leaf_42_clk_regs),
    .D(_0454_),
    .QB(_0124_),
    .CLR(hfn_buf_65_L0_net_33));
 DFCL11 _7131_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[5] ),
    .C(clknet_leaf_88_clk_regs),
    .D(_0455_),
    .QB(_0123_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7132_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[6] ),
    .C(clknet_leaf_85_clk_regs),
    .D(_0456_),
    .QB(_0122_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _7133_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[7] ),
    .C(clknet_leaf_84_clk_regs),
    .D(_0457_),
    .QB(_0121_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7134_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[8] ),
    .C(clknet_leaf_75_clk_regs),
    .D(_0458_),
    .QB(_0119_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7135_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[9] ),
    .C(clknet_leaf_74_clk_regs),
    .D(_0459_),
    .QB(_0118_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7136_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[10] ),
    .C(clknet_leaf_74_clk_regs),
    .D(_0460_),
    .QB(_0117_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7137_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[11] ),
    .C(clknet_leaf_74_clk_regs),
    .D(_0461_),
    .QB(_0116_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7138_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[12] ),
    .C(clknet_leaf_74_clk_regs),
    .D(_0462_),
    .QB(_0115_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7139_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[13] ),
    .C(clknet_leaf_84_clk_regs),
    .D(_0463_),
    .QB(_0114_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7140_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[14] ),
    .C(clknet_leaf_85_clk_regs),
    .D(_0464_),
    .QB(_0113_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _7141_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[15] ),
    .C(clknet_leaf_85_clk_regs),
    .D(_0465_),
    .QB(_0112_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7142_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_avg_even[16] ),
    .C(clknet_leaf_85_clk_regs),
    .D(_0466_),
    .QB(_0110_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _7143_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[0] ),
    .C(clknet_leaf_41_clk_regs),
    .D(_0467_),
    .QB(_3297_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7144_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[1] ),
    .C(clknet_leaf_47_clk_regs),
    .D(_0468_),
    .QB(_3296_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _7145_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[2] ),
    .C(clknet_leaf_48_clk_regs),
    .D(_0469_),
    .QB(_3295_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7146_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[3] ),
    .C(clknet_leaf_46_clk_regs),
    .D(_0470_),
    .QB(_0125_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7147_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[4] ),
    .C(clknet_leaf_50_clk_regs),
    .D(_0471_),
    .QB(_3294_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7148_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[5] ),
    .C(clknet_leaf_45_clk_regs),
    .D(_0472_),
    .QB(_3293_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _7149_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[6] ),
    .C(clknet_leaf_49_clk_regs),
    .D(_0473_),
    .QB(_3292_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7150_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[7] ),
    .C(clknet_leaf_45_clk_regs),
    .D(_0474_),
    .QB(_0120_),
    .CLR(hfn_buf_65_L0_net_31));
 DFCL11 _7151_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[8] ),
    .C(clknet_leaf_44_clk_regs),
    .D(_0475_),
    .QB(_3291_),
    .CLR(hfn_buf_65_L0_net_35));
 DFCL11 _7152_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[9] ),
    .C(clknet_leaf_59_clk_regs),
    .D(_0476_),
    .QB(_3290_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7153_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[10] ),
    .C(clknet_leaf_61_clk_regs),
    .D(_0477_),
    .QB(_3289_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7154_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[11] ),
    .C(clknet_leaf_59_clk_regs),
    .D(_0478_),
    .QB(_3288_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _7155_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[12] ),
    .C(clknet_leaf_61_clk_regs),
    .D(_0479_),
    .QB(_3287_),
    .CLR(hfn_buf_65_L0_net_43));
 DFCL11 _7156_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[13] ),
    .C(clknet_leaf_73_clk_regs),
    .D(_0480_),
    .QB(_3286_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7157_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[14] ),
    .C(clknet_leaf_43_clk_regs),
    .D(_0481_),
    .QB(_3285_),
    .CLR(hfn_buf_65_L0_net_40));
 DFCL11 _7158_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[15] ),
    .C(clknet_leaf_43_clk_regs),
    .D(_0482_),
    .QB(_0111_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7159_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_target[16] ),
    .C(clknet_leaf_42_clk_regs),
    .D(_0483_),
    .QB(_0109_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _7160_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_is_inv ),
    .C(clknet_leaf_86_clk_regs),
    .D(_0484_),
    .QB(_3284_),
    .CLR(hfn_buf_65_L0_net_41));
 DFCL11 _7161_ (.Q(\u_core.rx_raw_sample_19[0] ),
    .C(clknet_leaf_32_clk_regs),
    .D(_0485_),
    .QB(_3283_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _7162_ (.Q(\u_core.rx_raw_sample_19[1] ),
    .C(clknet_leaf_33_clk_regs),
    .D(_0486_),
    .QB(_3282_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _7163_ (.Q(\u_core.rx_raw_sample_19[2] ),
    .C(clknet_leaf_33_clk_regs),
    .D(_0487_),
    .QB(_3281_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _7164_ (.Q(\u_core.rx_raw_sample_19[3] ),
    .C(clknet_leaf_22_clk_regs),
    .D(_0488_),
    .QB(_3280_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _7165_ (.Q(\u_core.rx_raw_sample_19[4] ),
    .C(clknet_leaf_20_clk_regs),
    .D(_0489_),
    .QB(_3279_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _7166_ (.Q(\u_core.rx_raw_sample_19[5] ),
    .C(clknet_leaf_20_clk_regs),
    .D(_0490_),
    .QB(_3278_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _7167_ (.Q(\u_core.rx_raw_sample_19[6] ),
    .C(clknet_leaf_22_clk_regs),
    .D(_0491_),
    .QB(_3277_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _7168_ (.Q(\u_core.rx_raw_sample_19[7] ),
    .C(clknet_leaf_23_clk_regs),
    .D(_0492_),
    .QB(_3276_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _7169_ (.Q(\u_core.rx_raw_sample_19[8] ),
    .C(clknet_leaf_21_clk_regs),
    .D(_0493_),
    .QB(_3275_),
    .CLR(hfn_buf_65_L0_net_12));
 DFCL11 _7170_ (.Q(\u_core.rx_raw_sample_19[9] ),
    .C(clknet_leaf_23_clk_regs),
    .D(_0494_),
    .QB(_3274_),
    .CLR(hfn_buf_65_L0_net_15));
 DFCL11 _7171_ (.Q(\u_core.rx_raw_sample_19[10] ),
    .C(clknet_leaf_24_clk_regs),
    .D(_0495_),
    .QB(_3273_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7172_ (.Q(\u_core.rx_raw_sample_19[11] ),
    .C(clknet_leaf_27_clk_regs),
    .D(_0496_),
    .QB(_3272_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7173_ (.Q(\u_core.rx_raw_sample_19[12] ),
    .C(clknet_leaf_52_clk_regs),
    .D(_0497_),
    .QB(_3271_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7174_ (.Q(\u_core.rx_raw_sample_19[13] ),
    .C(clknet_leaf_26_clk_regs),
    .D(_0498_),
    .QB(_3270_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7175_ (.Q(\u_core.rx_raw_sample_19[14] ),
    .C(clknet_leaf_25_clk_regs),
    .D(_0499_),
    .QB(_3269_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7176_ (.Q(\u_core.rx_raw_sample_19[15] ),
    .C(clknet_leaf_26_clk_regs),
    .D(_0500_),
    .QB(_3268_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7177_ (.Q(\u_core.u_i2s_rx.rx_data_ext[0] ),
    .C(clknet_leaf_31_clk_regs),
    .D(_0501_),
    .QB(_3267_),
    .CLR(hfn_buf_65_L0_net_17));
 DFCL11 _7178_ (.Q(\u_core.u_i2s_rx.rx_data_ext[1] ),
    .C(clknet_leaf_32_clk_regs),
    .D(_0502_),
    .QB(_3266_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _7179_ (.Q(\u_core.u_i2s_rx.rx_data_ext[2] ),
    .C(clknet_leaf_33_clk_regs),
    .D(_0503_),
    .QB(_3265_),
    .CLR(hfn_buf_65_L0_net_13));
 DFCL11 _7180_ (.Q(\u_core.u_i2s_rx.rx_data_ext[3] ),
    .C(clknet_leaf_19_clk_regs),
    .D(_0504_),
    .QB(_3264_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _7181_ (.Q(\u_core.u_i2s_rx.rx_data_ext[4] ),
    .C(clknet_leaf_21_clk_regs),
    .D(_0505_),
    .QB(_3263_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _7182_ (.Q(\u_core.u_i2s_rx.rx_data_ext[5] ),
    .C(clknet_leaf_21_clk_regs),
    .D(_0506_),
    .QB(_3262_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _7183_ (.Q(\u_core.u_i2s_rx.rx_data_ext[6] ),
    .C(clknet_leaf_21_clk_regs),
    .D(_0507_),
    .QB(_3261_),
    .CLR(hfn_buf_65_L0_net_11));
 DFCL11 _7184_ (.Q(\u_core.u_i2s_rx.rx_data_ext[7] ),
    .C(clknet_leaf_23_clk_regs),
    .D(_0508_),
    .QB(_3260_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _7185_ (.Q(\u_core.u_i2s_rx.rx_data_ext[8] ),
    .C(clknet_leaf_24_clk_regs),
    .D(_0509_),
    .QB(_3259_),
    .CLR(hfn_buf_65_L0_net_14));
 DFCL11 _7186_ (.Q(\u_core.u_i2s_rx.rx_data_ext[9] ),
    .C(clknet_leaf_24_clk_regs),
    .D(_0510_),
    .QB(_3258_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _7187_ (.Q(\u_core.u_i2s_rx.rx_data_ext[10] ),
    .C(clknet_leaf_24_clk_regs),
    .D(_0511_),
    .QB(_3257_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _7188_ (.Q(\u_core.u_i2s_rx.rx_data_ext[11] ),
    .C(clknet_leaf_25_clk_regs),
    .D(_0512_),
    .QB(_3256_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7189_ (.Q(\u_core.u_i2s_rx.rx_data_ext[12] ),
    .C(clknet_leaf_52_clk_regs),
    .D(_0513_),
    .QB(_3255_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7190_ (.Q(\u_core.u_i2s_rx.rx_data_ext[13] ),
    .C(clknet_leaf_52_clk_regs),
    .D(_0514_),
    .QB(_3254_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7191_ (.Q(\u_core.u_i2s_rx.rx_data_ext[14] ),
    .C(clknet_leaf_51_clk_regs),
    .D(_0515_),
    .QB(_3253_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7192_ (.Q(\u_core.u_i2s_rx.rx_data_ext[15] ),
    .C(clknet_leaf_26_clk_regs),
    .D(_0516_),
    .QB(_3252_),
    .CLR(hfn_buf_65_L0_net_21));
 DFCL11 _7193_ (.Q(sd_out),
    .C(clknet_leaf_65_clk_regs),
    .D(_0517_),
    .QB(_3251_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7194_ (.Q(\tx_pcm_16[0] ),
    .C(clknet_leaf_73_clk_regs),
    .D(_0518_),
    .QB(_3250_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7195_ (.Q(\tx_pcm_16[1] ),
    .C(clknet_leaf_61_clk_regs),
    .D(_0519_),
    .QB(_3249_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7196_ (.Q(\tx_pcm_16[2] ),
    .C(clknet_leaf_62_clk_regs),
    .D(_0520_),
    .QB(_3248_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7197_ (.Q(\tx_pcm_16[3] ),
    .C(clknet_leaf_62_clk_regs),
    .D(_0521_),
    .QB(_3247_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7198_ (.Q(\tx_pcm_16[4] ),
    .C(clknet_leaf_63_clk_regs),
    .D(_0522_),
    .QB(_3246_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7199_ (.Q(\tx_pcm_16[5] ),
    .C(clknet_leaf_64_clk_regs),
    .D(_0523_),
    .QB(_3245_),
    .CLR(hfn_buf_65_L0_net_45));
 DFCL11 _7200_ (.Q(\tx_pcm_16[6] ),
    .C(clknet_leaf_62_clk_regs),
    .D(_0524_),
    .QB(_3244_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _7201_ (.Q(\tx_pcm_16[7] ),
    .C(clknet_leaf_65_clk_regs),
    .D(_0525_),
    .QB(_3243_),
    .CLR(hfn_buf_65_L0_net_51));
 DFCL11 _7202_ (.Q(\tx_pcm_16[8] ),
    .C(clknet_leaf_66_clk_regs),
    .D(_0526_),
    .QB(_3242_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7203_ (.Q(\tx_pcm_16[9] ),
    .C(clknet_leaf_68_clk_regs),
    .D(_0527_),
    .QB(_3241_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7204_ (.Q(\tx_pcm_16[10] ),
    .C(clknet_leaf_68_clk_regs),
    .D(_0528_),
    .QB(_3240_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7205_ (.Q(\tx_pcm_16[11] ),
    .C(clknet_leaf_69_clk_regs),
    .D(_0529_),
    .QB(_3239_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7206_ (.Q(\tx_pcm_16[12] ),
    .C(clknet_leaf_72_clk_regs),
    .D(_0530_),
    .QB(_3238_),
    .CLR(hfn_buf_65_L0_net_55));
 DFCL11 _7207_ (.Q(\tx_pcm_16[13] ),
    .C(clknet_leaf_71_clk_regs),
    .D(_0531_),
    .QB(_3237_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7208_ (.Q(\tx_pcm_16[14] ),
    .C(clknet_leaf_71_clk_regs),
    .D(_0532_),
    .QB(_3236_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7209_ (.Q(\tx_pcm_16[15] ),
    .C(clknet_leaf_71_clk_regs),
    .D(_0533_),
    .QB(_3235_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7210_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[0] ),
    .C(clknet_leaf_71_clk_regs),
    .D(_0534_),
    .QB(_3234_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7211_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[1] ),
    .C(clknet_leaf_72_clk_regs),
    .D(_0535_),
    .QB(_3233_),
    .CLR(hfn_buf_65_L0_net_54));
 DFCL11 _7212_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[2] ),
    .C(clknet_leaf_72_clk_regs),
    .D(_0536_),
    .QB(_3232_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7213_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[3] ),
    .C(clknet_leaf_63_clk_regs),
    .D(_0537_),
    .QB(_3231_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7214_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[4] ),
    .C(clknet_leaf_63_clk_regs),
    .D(_0538_),
    .QB(_3230_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7215_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[5] ),
    .C(clknet_leaf_64_clk_regs),
    .D(_0539_),
    .QB(_3229_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7216_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[6] ),
    .C(clknet_leaf_65_clk_regs),
    .D(_0540_),
    .QB(_3228_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7217_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[7] ),
    .C(clknet_leaf_66_clk_regs),
    .D(_0541_),
    .QB(_3227_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7218_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[8] ),
    .C(clknet_leaf_66_clk_regs),
    .D(_0542_),
    .QB(_3226_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7219_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[9] ),
    .C(clknet_leaf_67_clk_regs),
    .D(_0543_),
    .QB(_3225_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _7220_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[10] ),
    .C(clknet_leaf_68_clk_regs),
    .D(_0544_),
    .QB(_3224_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _7221_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[11] ),
    .C(clknet_leaf_69_clk_regs),
    .D(_0545_),
    .QB(_3223_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7222_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[12] ),
    .C(clknet_leaf_69_clk_regs),
    .D(_0546_),
    .QB(_3222_),
    .CLR(hfn_buf_65_L0_net_58));
 DFCL11 _7223_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[13] ),
    .C(clknet_leaf_70_clk_regs),
    .D(_0547_),
    .QB(_3221_),
    .CLR(hfn_buf_65_L0_net_59));
 DFCL11 _7224_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[14] ),
    .C(clknet_leaf_72_clk_regs),
    .D(_0548_),
    .QB(_3220_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7225_ (.Q(\u_core.u_i2s_tx.tx_shift_reg[15] ),
    .C(clknet_leaf_69_clk_regs),
    .D(_0549_),
    .QB(_3219_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7226_ (.Q(\u_factory_test.slot[0] ),
    .C(clknet_leaf_103_clk_regs),
    .D(_0550_),
    .QB(_3218_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7227_ (.Q(\u_factory_test.slot[1] ),
    .C(clknet_leaf_104_clk_regs),
    .D(_0551_),
    .QB(_3217_),
    .CLR(hfn_buf_94_L0_net_3));
 DFCL11 _7228_ (.Q(\u_factory_test.slot[2] ),
    .C(clknet_leaf_115_clk_regs),
    .D(_0552_),
    .QB(_3216_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7229_ (.Q(\u_factory_test.slot[3] ),
    .C(clknet_leaf_115_clk_regs),
    .D(_0553_),
    .QB(_3215_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7230_ (.Q(\u_factory_test.slot[4] ),
    .C(clknet_leaf_116_clk_regs),
    .D(_0554_),
    .QB(_0051_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7231_ (.Q(\u_factory_test.frame[0] ),
    .C(clknet_leaf_113_clk_regs),
    .D(_0555_),
    .QB(_3214_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7232_ (.Q(\u_factory_test.frame[1] ),
    .C(clknet_leaf_113_clk_regs),
    .D(_0556_),
    .QB(_3213_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7233_ (.Q(\u_factory_test.frame[2] ),
    .C(clknet_leaf_113_clk_regs),
    .D(_0557_),
    .QB(_3212_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7234_ (.Q(\u_factory_test.frame[3] ),
    .C(clknet_leaf_111_clk_regs),
    .D(_0558_),
    .QB(_3211_),
    .CLR(hfn_buf_94_L0_net_4));
 DFCL11 _7235_ (.Q(\u_factory_test.frame[4] ),
    .C(clknet_leaf_111_clk_regs),
    .D(_0559_),
    .QB(_0050_),
    .CLR(hfn_buf_94_L0_net_3));
 DFPR11 _7236_ (.Q(\u_factory_test.lfsr[0] ),
    .C(clknet_leaf_112_clk_regs),
    .D(_0560_),
    .QB(_3210_),
    .PRB(hfn_buf_94_L0_net_4));
 DFCL11 _7237_ (.Q(\u_factory_test.lfsr[1] ),
    .C(clknet_leaf_111_clk_regs),
    .D(_0561_),
    .QB(_3209_),
    .CLR(hfn_buf_94_L0_net_4));
 DFCL11 _7238_ (.Q(\u_factory_test.lfsr[2] ),
    .C(clknet_leaf_110_clk_regs),
    .D(_0562_),
    .QB(_3208_),
    .CLR(hfn_buf_94_L0_net_4));
 DFCL11 _7239_ (.Q(\u_factory_test.lfsr[3] ),
    .C(clknet_leaf_109_clk_regs),
    .D(_0563_),
    .QB(_3207_),
    .CLR(hfn_buf_94_L0_net_5));
 DFCL11 _7240_ (.Q(\u_factory_test.lfsr[4] ),
    .C(clknet_leaf_108_clk_regs),
    .D(_0564_),
    .QB(_3206_),
    .CLR(hfn_buf_94_L0_net_6));
 DFPR11 _7241_ (.Q(\u_factory_test.lfsr[5] ),
    .C(clknet_leaf_108_clk_regs),
    .D(_0565_),
    .QB(_3205_),
    .PRB(hfn_buf_94_L0_net_5));
 DFPR11 _7242_ (.Q(\u_factory_test.lfsr[6] ),
    .C(clknet_leaf_107_clk_regs),
    .D(_0566_),
    .QB(_3204_),
    .PRB(hfn_buf_94_L0_net_4));
 DFPR11 _7243_ (.Q(\u_factory_test.lfsr[7] ),
    .C(clknet_leaf_108_clk_regs),
    .D(_0567_),
    .QB(_3203_),
    .PRB(hfn_buf_94_L0_net_4));
 DFCL11 _7244_ (.Q(\u_factory_test.lfsr[8] ),
    .C(clknet_leaf_106_clk_regs),
    .D(_0568_),
    .QB(_3202_),
    .CLR(hfn_buf_94_L0_net_5));
 DFCL11 _7245_ (.Q(\u_factory_test.lfsr[9] ),
    .C(clknet_leaf_106_clk_regs),
    .D(_0569_),
    .QB(_3201_),
    .CLR(hfn_buf_94_L0_net_6));
 DFPR11 _7246_ (.Q(\u_factory_test.lfsr[10] ),
    .C(clknet_leaf_107_clk_regs),
    .D(_0570_),
    .QB(_3200_),
    .PRB(hfn_buf_94_L0_net_5));
 DFPR11 _7247_ (.Q(\u_factory_test.lfsr[11] ),
    .C(clknet_leaf_107_clk_regs),
    .D(_0571_),
    .QB(_3199_),
    .PRB(hfn_buf_94_L0_net_4));
 DFCL11 _7248_ (.Q(\u_factory_test.lfsr[12] ),
    .C(clknet_leaf_104_clk_regs),
    .D(_0572_),
    .QB(_3198_),
    .CLR(hfn_buf_94_L0_net_3));
 DFPR11 _7249_ (.Q(\u_factory_test.lfsr[13] ),
    .C(clknet_leaf_104_clk_regs),
    .D(_0573_),
    .QB(_3197_),
    .PRB(hfn_buf_94_L0_net_3));
 DFCL11 _7250_ (.Q(\u_factory_test.lfsr[14] ),
    .C(clknet_leaf_112_clk_regs),
    .D(_0574_),
    .QB(_3196_),
    .CLR(hfn_buf_94_L0_net_3));
 DFPR11 _7251_ (.Q(\u_factory_test.lfsr[15] ),
    .C(clknet_leaf_112_clk_regs),
    .D(_0575_),
    .QB(_3195_),
    .PRB(hfn_buf_94_L0_net_3));
 DFCL11 _7252_ (.Q(\u_factory_test.pat_bit ),
    .C(clknet_leaf_112_clk_regs),
    .D(_0576_),
    .QB(_3194_),
    .CLR(hfn_buf_94_L0_net_3));
 DFCL11 _7253_ (.Q(\u_factory_test.sig[0] ),
    .C(clknet_leaf_118_clk_regs),
    .D(_0577_),
    .QB(_0052_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7254_ (.Q(\u_factory_test.sig[1] ),
    .C(clknet_leaf_118_clk_regs),
    .D(_0578_),
    .QB(_0053_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7255_ (.Q(\u_factory_test.sig[2] ),
    .C(clknet_leaf_114_clk_regs),
    .D(_0579_),
    .QB(_0054_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7256_ (.Q(\u_factory_test.sig[3] ),
    .C(clknet_leaf_114_clk_regs),
    .D(_0580_),
    .QB(_0055_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7257_ (.Q(\u_factory_test.sig[4] ),
    .C(clknet_leaf_119_clk_regs),
    .D(_0581_),
    .QB(_0056_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7258_ (.Q(\u_factory_test.sig[5] ),
    .C(clknet_leaf_119_clk_regs),
    .D(_0582_),
    .QB(_0057_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7259_ (.Q(\u_factory_test.sig[6] ),
    .C(clknet_leaf_119_clk_regs),
    .D(_0583_),
    .QB(_0059_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7260_ (.Q(\u_factory_test.sig[7] ),
    .C(clknet_leaf_120_clk_regs),
    .D(_0584_),
    .QB(_0058_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7261_ (.Q(\u_factory_test.sig[8] ),
    .C(clknet_leaf_120_clk_regs),
    .D(_0585_),
    .QB(_0060_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7262_ (.Q(\u_factory_test.sig[9] ),
    .C(clknet_leaf_121_clk_regs),
    .D(_0586_),
    .QB(_0061_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7263_ (.Q(\u_factory_test.sig[10] ),
    .C(clknet_leaf_121_clk_regs),
    .D(_0587_),
    .QB(_0062_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7264_ (.Q(\u_factory_test.sig[11] ),
    .C(clknet_leaf_120_clk_regs),
    .D(_0588_),
    .QB(_0063_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7265_ (.Q(\u_factory_test.sig[12] ),
    .C(clknet_leaf_118_clk_regs),
    .D(_0589_),
    .QB(_0065_),
    .CLR(hfn_buf_94_L0_net_1));
 DFCL11 _7266_ (.Q(\u_factory_test.sig[13] ),
    .C(clknet_leaf_125_clk_regs),
    .D(_0590_),
    .QB(_0064_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7267_ (.Q(\u_factory_test.sig[14] ),
    .C(clknet_leaf_127_clk_regs),
    .D(_0591_),
    .QB(_0067_),
    .CLR(hfn_buf_94_L0_net_0));
 DFCL11 _7268_ (.Q(\u_factory_test.sig[15] ),
    .C(clknet_leaf_118_clk_regs),
    .D(_0592_),
    .QB(_0066_),
    .CLR(hfn_buf_94_L0_net_0));
 DFPR11 _7269_ (.Q(\u_core.u_dsp_sequencer.state[0] ),
    .C(clknet_leaf_138_clk_regs),
    .D(_3671_),
    .QB(_3566_),
    .PRB(hfn_buf_65_L0_net_23));
 DFCL11 _7270_ (.Q(\u_core.u_dsp_sequencer.state[1] ),
    .C(clknet_leaf_138_clk_regs),
    .D(_0000_),
    .QB(_3567_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _7271_ (.Q(\u_core.u_dsp_sequencer.state[2] ),
    .C(clknet_leaf_139_clk_regs),
    .D(_0001_),
    .QB(_3568_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7272_ (.Q(\u_core.u_dsp_sequencer.state[3] ),
    .C(clknet_leaf_137_clk_regs),
    .D(_0002_),
    .QB(_3569_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _7273_ (.Q(\u_core.u_dsp_sequencer.state[4] ),
    .C(clknet_leaf_143_clk_regs),
    .D(_0003_),
    .QB(_3570_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7274_ (.Q(\u_core.u_dsp_sequencer.state[5] ),
    .C(clknet_leaf_139_clk_regs),
    .D(_0004_),
    .QB(_3571_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _7275_ (.Q(\u_core.u_dsp_sequencer.state[6] ),
    .C(clknet_leaf_139_clk_regs),
    .D(_0005_),
    .QB(_0091_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _7276_ (.Q(\u_core.u_dsp_sequencer.state[7] ),
    .C(clknet_leaf_138_clk_regs),
    .D(_0006_),
    .QB(_3572_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7277_ (.Q(\u_core.u_dsp_sequencer.state[8] ),
    .C(clknet_leaf_138_clk_regs),
    .D(_0007_),
    .QB(_3573_),
    .CLR(hfn_buf_65_L0_net_22));
 DFCL11 _7278_ (.Q(\u_factory_test.rs1 ),
    .C(clknet_leaf_121_clk_regs),
    .D(\u_factory_test.rs0 ),
    .QB(_3574_),
    .CLR(rst_n));
 DFPR11 _7279_ (.Q(\u_factory_test.hold_n ),
    .C(clknet_leaf_110_clk_regs),
    .D(_0046_),
    .QB(_3575_),
    .PRB(hfn_buf_94_L0_net_5));
 DFCL11 _7280_ (.Q(\u_factory_test.bclk_d ),
    .C(clknet_leaf_113_clk_regs),
    .D(_0045_),
    .QB(_3576_),
    .CLR(hfn_buf_94_L0_net_3));
 DFCL11 _7281_ (.Q(\u_factory_test.te[0] ),
    .C(clknet_leaf_109_clk_regs),
    .D(test_en),
    .QB(_3577_),
    .CLR(hfn_buf_94_L0_net_5));
 DFCL11 _7282_ (.Q(\u_factory_test.te[1] ),
    .C(clknet_leaf_109_clk_regs),
    .D(\u_factory_test.te[0] ),
    .QB(_3578_),
    .CLR(hfn_buf_94_L0_net_6));
 DFCL11 _7283_ (.Q(\u_factory_test.te[2] ),
    .C(clknet_leaf_110_clk_regs),
    .D(\u_factory_test.te[1] ),
    .QB(_3579_),
    .CLR(hfn_buf_94_L0_net_5));
 DFCL11 _7284_ (.Q(\u_factory_test.te[3] ),
    .C(clknet_leaf_111_clk_regs),
    .D(\u_factory_test.te[2] ),
    .QB(_3580_),
    .CLR(hfn_buf_94_L0_net_4));
 DFCL11 _7285_ (.Q(test_pass),
    .C(clknet_leaf_108_clk_regs),
    .D(_0048_),
    .QB(_3581_),
    .CLR(hfn_buf_94_L0_net_5));
 DFCL11 _7286_ (.Q(\u_factory_test.rs0 ),
    .C(clknet_leaf_122_clk_regs),
    .D(_3669_),
    .QB(_3582_),
    .CLR(rst_n));
 DFCL11 _7287_ (.Q(test_done),
    .C(clknet_leaf_115_clk_regs),
    .D(_0047_),
    .QB(_3583_),
    .CLR(hfn_buf_94_L0_net_2));
 DFCL11 _7288_ (.Q(burst_overrun),
    .C(clknet_leaf_124_clk_regs),
    .D(_0008_),
    .QB(_3584_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _7289_ (.Q(frame_done),
    .C(clknet_leaf_124_clk_regs),
    .D(_0041_),
    .QB(_3585_),
    .CLR(hfn_buf_65_L0_net_25));
 DFCL11 _7290_ (.Q(\u_core.seq_buf_we ),
    .C(clknet_leaf_4_clk_regs),
    .D(_0020_),
    .QB(_3586_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7291_ (.Q(\u_core.u_dsp_sequencer.cyc[0] ),
    .C(clknet_leaf_139_clk_regs),
    .D(_0021_),
    .QB(_0090_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _7292_ (.Q(\u_core.u_dsp_sequencer.cyc[1] ),
    .C(clknet_leaf_142_clk_regs),
    .D(_0022_),
    .QB(_0088_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7293_ (.Q(\u_core.u_dsp_sequencer.cyc[2] ),
    .C(clknet_leaf_143_clk_regs),
    .D(_0023_),
    .QB(_0071_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _7294_ (.Q(\u_core.u_dsp_sequencer.cyc[3] ),
    .C(clknet_leaf_143_clk_regs),
    .D(_0024_),
    .QB(_0049_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _7295_ (.Q(\u_core.u_dsp_sequencer.cyc[4] ),
    .C(clknet_leaf_140_clk_regs),
    .D(_0025_),
    .QB(_0089_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7296_ (.Q(\u_core.u_dsp_sequencer.cyc[5] ),
    .C(clknet_leaf_140_clk_regs),
    .D(_0026_),
    .QB(_0070_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7297_ (.Q(\u_core.u_dsp_sequencer.cyc[6] ),
    .C(clknet_leaf_142_clk_regs),
    .D(_0027_),
    .QB(_3587_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7298_ (.Q(\u_core.u_dsp_sequencer.cyc[7] ),
    .C(clknet_leaf_142_clk_regs),
    .D(_0028_),
    .QB(_0092_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7299_ (.Q(\u_core.u_dsp_sequencer.thr_wr_addr_p1[0] ),
    .C(clknet_leaf_5_clk_regs),
    .D(_0011_),
    .QB(_3588_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7300_ (.Q(\u_core.u_dsp_sequencer.thr_wr_addr_p1[1] ),
    .C(clknet_leaf_4_clk_regs),
    .D(_0042_),
    .QB(_3589_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _7301_ (.Q(\u_core.u_dsp_sequencer.thr_wr_addr_p1[2] ),
    .C(clknet_6_4_0_clk_regs),
    .D(_0043_),
    .QB(_3590_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7302_ (.Q(\u_core.u_dsp_sequencer.thr_wr_addr_p1[3] ),
    .C(clknet_leaf_3_clk_regs),
    .D(_0044_),
    .QB(_3591_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _7303_ (.Q(\cycle_count[0] ),
    .C(clknet_leaf_114_clk_regs),
    .D(_0029_),
    .QB(_3592_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7304_ (.Q(\cycle_count[1] ),
    .C(clknet_leaf_114_clk_regs),
    .D(_0032_),
    .QB(_3593_),
    .CLR(hfn_buf_65_L0_net_46));
 DFCL11 _7305_ (.Q(\cycle_count[2] ),
    .C(clknet_leaf_119_clk_regs),
    .D(_0033_),
    .QB(_3594_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7306_ (.Q(\cycle_count[3] ),
    .C(clknet_leaf_120_clk_regs),
    .D(_0034_),
    .QB(_3595_),
    .CLR(hfn_buf_65_L0_net_34));
 DFCL11 _7307_ (.Q(\cycle_count[4] ),
    .C(clknet_leaf_122_clk_regs),
    .D(_0035_),
    .QB(_3596_),
    .CLR(hfn_buf_65_L0_net_32));
 DFCL11 _7308_ (.Q(\cycle_count[5] ),
    .C(clknet_leaf_122_clk_regs),
    .D(_0036_),
    .QB(_3597_),
    .CLR(hfn_buf_65_L0_net_30));
 DFCL11 _7309_ (.Q(\cycle_count[6] ),
    .C(clknet_leaf_123_clk_regs),
    .D(_0037_),
    .QB(_3598_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7310_ (.Q(\cycle_count[7] ),
    .C(clknet_leaf_121_clk_regs),
    .D(_0038_),
    .QB(_3599_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7311_ (.Q(\cycle_count[8] ),
    .C(clknet_leaf_125_clk_regs),
    .D(_0039_),
    .QB(_3600_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7312_ (.Q(\cycle_count[9] ),
    .C(clknet_leaf_124_clk_regs),
    .D(_0040_),
    .QB(_3601_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _7313_ (.Q(\cycle_count[10] ),
    .C(clknet_leaf_126_clk_regs),
    .D(_0030_),
    .QB(_3602_),
    .CLR(hfn_buf_65_L0_net_28));
 DFCL11 _7314_ (.Q(\cycle_count[11] ),
    .C(clknet_leaf_125_clk_regs),
    .D(_0031_),
    .QB(_3603_),
    .CLR(hfn_buf_65_L0_net_23));
 DFCL11 _7315_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.p1_valid ),
    .C(clknet_leaf_41_clk_regs),
    .D(hfn_buf_90_L0_net_0),
    .QB(_3604_),
    .CLR(hfn_buf_65_L0_net_24));
 DFCL11 _7316_ (.Q(\u_core.u_dsp_sequencer.u_lifting_alu.u1_valid ),
    .C(clknet_leaf_105_clk_regs),
    .D(hfn_buf_93_L0_net_2),
    .QB(_3605_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7317_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[0] ),
    .C(clknet_leaf_8_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[0] ),
    .QB(_3606_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _7318_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[1] ),
    .C(clknet_leaf_136_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[1] ),
    .QB(_3607_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _7319_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[2] ),
    .C(clknet_leaf_136_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[2] ),
    .QB(_3608_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7320_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[3] ),
    .C(clknet_leaf_9_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[3] ),
    .QB(_3609_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _7321_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[4] ),
    .C(clknet_leaf_9_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[4] ),
    .QB(_3610_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _7322_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[5] ),
    .C(clknet_leaf_10_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[5] ),
    .QB(_3611_),
    .CLR(hfn_buf_65_L0_net_7));
 DFCL11 _7323_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[6] ),
    .C(clknet_leaf_9_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[6] ),
    .QB(_3612_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7324_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[7] ),
    .C(clknet_leaf_11_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[7] ),
    .QB(_3613_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _7325_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[8] ),
    .C(clknet_leaf_10_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[8] ),
    .QB(_3614_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _7326_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[9] ),
    .C(clknet_leaf_11_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[9] ),
    .QB(_3615_),
    .CLR(hfn_buf_65_L0_net_10));
 DFCL11 _7327_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[10] ),
    .C(clknet_leaf_14_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[10] ),
    .QB(_3616_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _7328_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[11] ),
    .C(clknet_leaf_14_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[11] ),
    .QB(_3617_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _7329_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[12] ),
    .C(clknet_leaf_14_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[12] ),
    .QB(_3618_),
    .CLR(hfn_buf_65_L0_net_9));
 DFCL11 _7330_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[13] ),
    .C(clknet_leaf_15_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[13] ),
    .QB(_3619_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7331_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[14] ),
    .C(clknet_leaf_15_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[14] ),
    .QB(_3620_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7332_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[15] ),
    .C(clknet_leaf_14_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[15] ),
    .QB(_3621_),
    .CLR(hfn_buf_65_L0_net_8));
 DFCL11 _7333_ (.Q(\u_core.u_dsp_sequencer.thr_coeff_out[16] ),
    .C(clknet_leaf_10_clk_regs),
    .D(\u_core.u_dsp_sequencer.u_threshold_unit.gen_2stage.s2_clamped[16] ),
    .QB(_3622_),
    .CLR(hfn_buf_65_L0_net_6));
 DFCL11 _7334_ (.Q(\u_core.u_dsp_sequencer.thr_valid_out ),
    .C(clknet_leaf_136_clk_regs),
    .D(\u_core.u_dsp_sequencer.thr_valid_in ),
    .QB(_3623_),
    .CLR(hfn_buf_65_L0_net_6));
 DFFL11 _7335_ (.Q(\u_core.buf_rd_data[0] ),
    .C(clknet_leaf_7_clk_regs),
    .D(_0593_),
    .QB(_0073_));
 DFFL11 _7336_ (.Q(\u_core.buf_rd_data[1] ),
    .C(clknet_leaf_4_clk_regs),
    .D(_0601_),
    .QB(_0072_));
 DFFL11 _7337_ (.Q(\u_core.buf_rd_data[2] ),
    .C(clknet_leaf_8_clk_regs),
    .D(_0602_),
    .QB(_0069_));
 DFFL11 _7338_ (.Q(\u_core.buf_rd_data[3] ),
    .C(clknet_leaf_8_clk_regs),
    .D(_0603_),
    .QB(_0074_));
 DFFL11 _7339_ (.Q(\u_core.buf_rd_data[4] ),
    .C(clknet_leaf_7_clk_regs),
    .D(_0604_),
    .QB(_0075_));
 DFFL11 _7340_ (.Q(\u_core.buf_rd_data[5] ),
    .C(clknet_leaf_17_clk_regs),
    .D(_0605_),
    .QB(_0076_));
 DFFL11 _7341_ (.Q(\u_core.buf_rd_data[6] ),
    .C(clknet_leaf_7_clk_regs),
    .D(_0606_),
    .QB(_0077_));
 DFFL11 _7342_ (.Q(\u_core.buf_rd_data[7] ),
    .C(clknet_leaf_15_clk_regs),
    .D(_0607_),
    .QB(_0078_));
 DFFL11 _7343_ (.Q(\u_core.buf_rd_data[8] ),
    .C(clknet_leaf_17_clk_regs),
    .D(_0608_),
    .QB(_0079_));
 DFFL11 _7344_ (.Q(\u_core.buf_rd_data[9] ),
    .C(clknet_leaf_17_clk_regs),
    .D(_0609_),
    .QB(_0080_));
 DFFL11 _7345_ (.Q(\u_core.buf_rd_data[10] ),
    .C(clknet_leaf_15_clk_regs),
    .D(_0594_),
    .QB(_0081_));
 DFFL11 _7346_ (.Q(\u_core.buf_rd_data[11] ),
    .C(clknet_leaf_17_clk_regs),
    .D(_0595_),
    .QB(_0082_));
 DFFL11 _7347_ (.Q(\u_core.buf_rd_data[12] ),
    .C(clknet_leaf_18_clk_regs),
    .D(_0596_),
    .QB(_0083_));
 DFFL11 _7348_ (.Q(\u_core.buf_rd_data[13] ),
    .C(clknet_leaf_16_clk_regs),
    .D(_0597_),
    .QB(_0084_));
 DFFL11 _7349_ (.Q(\u_core.buf_rd_data[14] ),
    .C(clknet_leaf_18_clk_regs),
    .D(_0598_),
    .QB(_0085_));
 DFFL11 _7350_ (.Q(\u_core.buf_rd_data[15] ),
    .C(clknet_leaf_31_clk_regs),
    .D(_0599_),
    .QB(_0086_));
 DFFL11 _7351_ (.Q(\u_core.buf_rd_data[16] ),
    .C(clknet_leaf_18_clk_regs),
    .D(_0600_),
    .QB(_0087_));
 DFCL11 _7352_ (.Q(\u_core.u_i2s_rx.sd_sync_1 ),
    .C(clknet_leaf_30_clk_regs),
    .D(\u_core.u_i2s_rx.sd_sync_0 ),
    .QB(_3624_),
    .CLR(hfn_buf_65_L0_net_19));
 DFCL11 _7353_ (.Q(\u_core.rx_raw_valid ),
    .C(clknet_leaf_30_clk_regs),
    .D(hfn_buf_0_L0_net_1),
    .QB(_0068_),
    .CLR(hfn_buf_65_L0_net_18));
 DFCL11 _7354_ (.Q(\u_core.u_i2s_rx.sd_sync_0 ),
    .C(clknet_leaf_36_clk_regs),
    .D(core_sd_in),
    .QB(_3625_),
    .CLR(hfn_buf_65_L0_net_16));
 DFCL11 _7355_ (.Q(\u_core.bclk_rise ),
    .C(clknet_leaf_55_clk_regs),
    .D(_0019_),
    .QB(_3626_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7356_ (.Q(\u_core.bclk_fall ),
    .C(clknet_leaf_56_clk_regs),
    .D(_0010_),
    .QB(_3627_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7357_ (.Q(\u_core.u_clk_gen.div_cnt[0] ),
    .C(clknet_leaf_55_clk_regs),
    .D(_3192_),
    .QB(_3192_),
    .CLR(hfn_buf_65_L0_net_38));
 DFCL11 _7358_ (.Q(\u_core.u_clk_gen.div_cnt[1] ),
    .C(clknet_leaf_56_clk_regs),
    .D(_0137_),
    .QB(_3628_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _7359_ (.Q(\u_core.u_clk_gen.div_cnt[2] ),
    .C(clknet_leaf_56_clk_regs),
    .D(_0138_),
    .QB(_3629_),
    .CLR(hfn_buf_65_L0_net_39));
 DFCL11 _7360_ (.Q(\u_core.u_clk_gen.div_cnt[3] ),
    .C(clknet_leaf_56_clk_regs),
    .D(_0139_),
    .QB(_3630_),
    .CLR(hfn_buf_65_L0_net_36));
 DFCL11 _7361_ (.Q(\u_core.sh_sync_1 ),
    .C(clknet_leaf_122_clk_regs),
    .D(\u_core.sh_sync_0 ),
    .QB(_3631_),
    .CLR(hfn_buf_65_L0_net_29));
 DFCL11 _7362_ (.Q(\u_core.rst_sync_0 ),
    .C(clknet_leaf_110_clk_regs),
    .D(_3670_),
    .QB(_3632_),
    .CLR(core_rst_n_in));
 DFCL11 _7363_ (.Q(\u_core.sh_sync_0 ),
    .C(clknet_leaf_123_clk_regs),
    .D(core_soft_hard),
    .QB(_3633_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7364_ (.Q(\u_core.thr_sync_2[0] ),
    .C(clknet_leaf_146_clk_regs),
    .D(\u_core.thr_sync_1[0] ),
    .QB(_3634_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _7365_ (.Q(\u_core.thr_sync_2[1] ),
    .C(clknet_leaf_147_clk_regs),
    .D(\u_core.thr_sync_1[1] ),
    .QB(_3635_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _7366_ (.Q(\u_core.thr_sync_2[2] ),
    .C(clknet_leaf_146_clk_regs),
    .D(\u_core.thr_sync_1[2] ),
    .QB(_3636_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _7367_ (.Q(core_rst_n_out),
    .C(clknet_leaf_109_clk_regs),
    .D(\u_core.rst_sync_0 ),
    .QB(_3637_),
    .CLR(core_rst_n_in));
 DFCL11 _7368_ (.Q(\u_core.thr_sync_1[0] ),
    .C(clknet_leaf_143_clk_regs),
    .D(\u_core.thr_sync_0[0] ),
    .QB(_3638_),
    .CLR(hfn_buf_65_L0_net_4));
 DFCL11 _7369_ (.Q(\u_core.thr_sync_1[1] ),
    .C(clknet_leaf_147_clk_regs),
    .D(\u_core.thr_sync_0[1] ),
    .QB(_3639_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _7370_ (.Q(\u_core.thr_sync_1[2] ),
    .C(clknet_leaf_144_clk_regs),
    .D(\u_core.thr_sync_0[2] ),
    .QB(_3640_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7371_ (.Q(\u_core.thr_sync_0[0] ),
    .C(clknet_leaf_144_clk_regs),
    .D(\core_thr_sel[0] ),
    .QB(_3641_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7372_ (.Q(\u_core.thr_sync_0[1] ),
    .C(clknet_leaf_142_clk_regs),
    .D(\core_thr_sel[1] ),
    .QB(_3642_),
    .CLR(hfn_buf_65_L0_net_5));
 DFCL11 _7373_ (.Q(\u_core.thr_sync_0[2] ),
    .C(clknet_leaf_144_clk_regs),
    .D(\core_thr_sel[2] ),
    .QB(_3643_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7374_ (.Q(\u_core.frame_full_pulse ),
    .C(clknet_leaf_137_clk_regs),
    .D(_0014_),
    .QB(_3644_),
    .CLR(hfn_buf_65_L0_net_20));
 DFCL11 _7375_ (.Q(\u_core.sample_wr_en ),
    .C(clknet_6_5_0_clk_regs),
    .D(hfn_buf_86_L0_net_0),
    .QB(_3645_),
    .CLR(hfn_buf_65_L0_net_0));
 DFCL11 _7376_ (.Q(\u_core.byp_sync_1 ),
    .C(clknet_leaf_123_clk_regs),
    .D(\u_core.byp_sync_0 ),
    .QB(_3646_),
    .CLR(hfn_buf_65_L0_net_27));
 DFCL11 _7377_ (.Q(\u_core.comfort_floor_lat ),
    .C(clknet_leaf_3_clk_regs),
    .D(_0013_),
    .QB(_3647_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7378_ (.Q(\u_core.bypass_lat ),
    .C(clknet_leaf_124_clk_regs),
    .D(_0012_),
    .QB(_3648_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _7379_ (.Q(\u_core.soft_hard_lat ),
    .C(clknet_leaf_144_clk_regs),
    .D(_0015_),
    .QB(_3649_),
    .CLR(hfn_buf_65_L0_net_3));
 DFCL11 _7380_ (.Q(\u_core.byp_sync_0 ),
    .C(clknet_leaf_123_clk_regs),
    .D(core_bypass),
    .QB(_3650_),
    .CLR(hfn_buf_65_L0_net_26));
 DFCL11 _7381_ (.Q(\u_core.thr_sel_lat[0] ),
    .C(clknet_leaf_145_clk_regs),
    .D(_0016_),
    .QB(_3651_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _7382_ (.Q(\u_core.thr_sel_lat[1] ),
    .C(clknet_leaf_1_clk_regs),
    .D(_0017_),
    .QB(_0130_),
    .CLR(hfn_buf_65_L0_net_1));
 DFCL11 _7383_ (.Q(\u_core.thr_sel_lat[2] ),
    .C(clknet_leaf_1_clk_regs),
    .D(_0018_),
    .QB(_0129_),
    .CLR(hfn_buf_65_L0_net_2));
 DFCL11 _7384_ (.Q(audio_l_pwm),
    .C(clknet_leaf_76_clk_regs),
    .D(\u_pwm_dac.sigma_delta_acc[16] ),
    .QB(_3652_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _7385_ (.Q(\u_pwm_dac.sigma_delta_acc[0] ),
    .C(clknet_leaf_73_clk_regs),
    .D(_0141_),
    .QB(_3653_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7386_ (.Q(\u_pwm_dac.sigma_delta_acc[1] ),
    .C(clknet_leaf_73_clk_regs),
    .D(_0148_),
    .QB(_3654_),
    .CLR(hfn_buf_65_L0_net_48));
 DFCL11 _7387_ (.Q(\u_pwm_dac.sigma_delta_acc[2] ),
    .C(clknet_leaf_62_clk_regs),
    .D(_0149_),
    .QB(_3655_),
    .CLR(hfn_buf_65_L0_net_49));
 DFCL11 _7388_ (.Q(\u_pwm_dac.sigma_delta_acc[3] ),
    .C(clknet_leaf_66_clk_regs),
    .D(_0150_),
    .QB(_3656_),
    .CLR(hfn_buf_65_L0_net_52));
 DFCL11 _7389_ (.Q(\u_pwm_dac.sigma_delta_acc[4] ),
    .C(clknet_leaf_57_clk_regs),
    .D(_0151_),
    .QB(_3657_),
    .CLR(hfn_buf_65_L0_net_42));
 DFCL11 _7390_ (.Q(\u_pwm_dac.sigma_delta_acc[5] ),
    .C(clknet_leaf_64_clk_regs),
    .D(_0152_),
    .QB(_3658_),
    .CLR(hfn_buf_65_L0_net_44));
 DFCL11 _7391_ (.Q(\u_pwm_dac.sigma_delta_acc[6] ),
    .C(clknet_leaf_64_clk_regs),
    .D(_0153_),
    .QB(_3659_),
    .CLR(hfn_buf_65_L0_net_47));
 DFCL11 _7392_ (.Q(\u_pwm_dac.sigma_delta_acc[7] ),
    .C(clknet_leaf_65_clk_regs),
    .D(_0154_),
    .QB(_3660_),
    .CLR(hfn_buf_65_L0_net_50));
 DFCL11 _7393_ (.Q(\u_pwm_dac.sigma_delta_acc[8] ),
    .C(clknet_leaf_67_clk_regs),
    .D(_0155_),
    .QB(_3661_),
    .CLR(hfn_buf_65_L0_net_53));
 DFCL11 _7394_ (.Q(\u_pwm_dac.sigma_delta_acc[9] ),
    .C(clknet_leaf_67_clk_regs),
    .D(_0156_),
    .QB(_3662_),
    .CLR(hfn_buf_65_L0_net_56));
 DFCL11 _7395_ (.Q(\u_pwm_dac.sigma_delta_acc[10] ),
    .C(clknet_leaf_67_clk_regs),
    .D(_0142_),
    .QB(_3663_),
    .CLR(hfn_buf_65_L0_net_62));
 DFCL11 _7396_ (.Q(\u_pwm_dac.sigma_delta_acc[11] ),
    .C(clknet_leaf_68_clk_regs),
    .D(_0143_),
    .QB(_3664_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _7397_ (.Q(\u_pwm_dac.sigma_delta_acc[12] ),
    .C(clknet_leaf_70_clk_regs),
    .D(_0144_),
    .QB(_3665_),
    .CLR(hfn_buf_65_L0_net_61));
 DFCL11 _7398_ (.Q(\u_pwm_dac.sigma_delta_acc[13] ),
    .C(clknet_leaf_70_clk_regs),
    .D(_0145_),
    .QB(_3666_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _7399_ (.Q(\u_pwm_dac.sigma_delta_acc[14] ),
    .C(clknet_leaf_70_clk_regs),
    .D(_0146_),
    .QB(_3667_),
    .CLR(hfn_buf_65_L0_net_60));
 DFCL11 _7400_ (.Q(\u_pwm_dac.sigma_delta_acc[15] ),
    .C(clknet_leaf_76_clk_regs),
    .D(_0147_),
    .QB(_3668_),
    .CLR(hfn_buf_65_L0_net_57));
 DFCL11 _7401_ (.Q(\u_pwm_dac.sigma_delta_acc[16] ),
    .C(clknet_leaf_76_clk_regs),
    .D(_0140_),
    .QB(_3193_),
    .CLR(hfn_buf_65_L0_net_59));
 VDDCON _7402_ (.TIEHI(_3669_));
 VDDCON _7403_ (.TIEHI(_3670_));
 VSSCON _7404_ (.TIELO(_3671_));
 BUFF00 _7405_ (.OUT1(audio_r_pwm),
    .IN1(audio_l_pwm));
 BUFF00 clkbuf_0_clk (.OUT1(clknet_0_clk),
    .IN1(clk));
 BUFF00 clkbuf_0_clk_regs (.OUT1(clknet_0_clk_regs),
    .IN1(clk_regs));
 BUFF00 clkbuf_1_0_0_clk (.OUT1(clknet_1_0_0_clk),
    .IN1(clknet_0_clk));
 BUFF00 clkbuf_1_0_0_clk_regs (.OUT1(clknet_1_0_0_clk_regs),
    .IN1(clknet_0_clk_regs));
 BUFF00 clkbuf_1_0_1_clk_regs (.OUT1(clknet_1_0_1_clk_regs),
    .IN1(clknet_1_0_0_clk_regs));
 BUFF00 clkbuf_1_1_0_clk_regs (.OUT1(clknet_1_1_0_clk_regs),
    .IN1(clknet_0_clk_regs));
 BUFF00 clkbuf_1_1_1_clk_regs (.OUT1(clknet_1_1_1_clk_regs),
    .IN1(clknet_1_1_0_clk_regs));
 BUFF00 clkbuf_2_0_0_clk_regs (.OUT1(clknet_2_0_0_clk_regs),
    .IN1(clknet_1_0_1_clk_regs));
 BUFF00 clkbuf_2_0_1_clk_regs (.OUT1(clknet_2_0_1_clk_regs),
    .IN1(clknet_2_0_0_clk_regs));
 BUFF00 clkbuf_2_1_0_clk_regs (.OUT1(clknet_2_1_0_clk_regs),
    .IN1(clknet_1_0_1_clk_regs));
 BUFF00 clkbuf_2_1_1_clk_regs (.OUT1(clknet_2_1_1_clk_regs),
    .IN1(clknet_2_1_0_clk_regs));
 BUFF00 clkbuf_2_2_0_clk_regs (.OUT1(clknet_2_2_0_clk_regs),
    .IN1(clknet_1_1_1_clk_regs));
 BUFF00 clkbuf_2_2_1_clk_regs (.OUT1(clknet_2_2_1_clk_regs),
    .IN1(clknet_2_2_0_clk_regs));
 BUFF00 clkbuf_2_3_0_clk_regs (.OUT1(clknet_2_3_0_clk_regs),
    .IN1(clknet_1_1_1_clk_regs));
 BUFF00 clkbuf_2_3_1_clk_regs (.OUT1(clknet_2_3_1_clk_regs),
    .IN1(clknet_2_3_0_clk_regs));
 BUFF00 clkbuf_3_0_0_clk_regs (.OUT1(clknet_3_0_0_clk_regs),
    .IN1(clknet_2_0_1_clk_regs));
 BUFF00 clkbuf_3_1_0_clk_regs (.OUT1(clknet_3_1_0_clk_regs),
    .IN1(clknet_2_0_1_clk_regs));
 BUFF00 clkbuf_3_2_0_clk_regs (.OUT1(clknet_3_2_0_clk_regs),
    .IN1(clknet_2_1_1_clk_regs));
 BUFF00 clkbuf_3_3_0_clk_regs (.OUT1(clknet_3_3_0_clk_regs),
    .IN1(clknet_2_1_1_clk_regs));
 BUFF00 clkbuf_3_4_0_clk_regs (.OUT1(clknet_3_4_0_clk_regs),
    .IN1(clknet_2_2_1_clk_regs));
 BUFF00 clkbuf_3_5_0_clk_regs (.OUT1(clknet_3_5_0_clk_regs),
    .IN1(clknet_2_2_1_clk_regs));
 BUFF00 clkbuf_3_6_0_clk_regs (.OUT1(clknet_3_6_0_clk_regs),
    .IN1(clknet_2_3_1_clk_regs));
 BUFF00 clkbuf_3_7_0_clk_regs (.OUT1(clknet_3_7_0_clk_regs),
    .IN1(clknet_2_3_1_clk_regs));
 BUFF00 clkbuf_4_0_0_clk_regs (.OUT1(clknet_4_0_0_clk_regs),
    .IN1(clknet_3_0_0_clk_regs));
 BUFF00 clkbuf_4_10_0_clk_regs (.OUT1(clknet_4_10_0_clk_regs),
    .IN1(clknet_3_5_0_clk_regs));
 BUFF00 clkbuf_4_11_0_clk_regs (.OUT1(clknet_4_11_0_clk_regs),
    .IN1(clknet_3_5_0_clk_regs));
 BUFF00 clkbuf_4_12_0_clk_regs (.OUT1(clknet_4_12_0_clk_regs),
    .IN1(clknet_3_6_0_clk_regs));
 BUFF00 clkbuf_4_13_0_clk_regs (.OUT1(clknet_4_13_0_clk_regs),
    .IN1(clknet_3_6_0_clk_regs));
 BUFF00 clkbuf_4_14_0_clk_regs (.OUT1(clknet_4_14_0_clk_regs),
    .IN1(clknet_3_7_0_clk_regs));
 BUFF00 clkbuf_4_15_0_clk_regs (.OUT1(clknet_4_15_0_clk_regs),
    .IN1(clknet_3_7_0_clk_regs));
 BUFF00 clkbuf_4_1_0_clk_regs (.OUT1(clknet_4_1_0_clk_regs),
    .IN1(clknet_3_0_0_clk_regs));
 BUFF00 clkbuf_4_2_0_clk_regs (.OUT1(clknet_4_2_0_clk_regs),
    .IN1(clknet_3_1_0_clk_regs));
 BUFF00 clkbuf_4_3_0_clk_regs (.OUT1(clknet_4_3_0_clk_regs),
    .IN1(clknet_3_1_0_clk_regs));
 BUFF00 clkbuf_4_4_0_clk_regs (.OUT1(clknet_4_4_0_clk_regs),
    .IN1(clknet_3_2_0_clk_regs));
 BUFF00 clkbuf_4_5_0_clk_regs (.OUT1(clknet_4_5_0_clk_regs),
    .IN1(clknet_3_2_0_clk_regs));
 BUFF00 clkbuf_4_6_0_clk_regs (.OUT1(clknet_4_6_0_clk_regs),
    .IN1(clknet_3_3_0_clk_regs));
 BUFF00 clkbuf_4_7_0_clk_regs (.OUT1(clknet_4_7_0_clk_regs),
    .IN1(clknet_3_3_0_clk_regs));
 BUFF00 clkbuf_4_8_0_clk_regs (.OUT1(clknet_4_8_0_clk_regs),
    .IN1(clknet_3_4_0_clk_regs));
 BUFF00 clkbuf_4_9_0_clk_regs (.OUT1(clknet_4_9_0_clk_regs),
    .IN1(clknet_3_4_0_clk_regs));
 BUFF00 clkbuf_6_0_0_clk_regs (.OUT1(clknet_6_0_0_clk_regs),
    .IN1(clknet_4_0_0_clk_regs));
 BUFF00 clkbuf_6_10_0_clk_regs (.OUT1(clknet_6_10_0_clk_regs),
    .IN1(clknet_4_2_0_clk_regs));
 BUFF00 clkbuf_6_11_0_clk_regs (.OUT1(clknet_6_11_0_clk_regs),
    .IN1(clknet_4_2_0_clk_regs));
 BUFF00 clkbuf_6_12_0_clk_regs (.OUT1(clknet_6_12_0_clk_regs),
    .IN1(clknet_4_3_0_clk_regs));
 BUFF00 clkbuf_6_13_0_clk_regs (.OUT1(clknet_6_13_0_clk_regs),
    .IN1(clknet_4_3_0_clk_regs));
 BUFF00 clkbuf_6_14_0_clk_regs (.OUT1(clknet_6_14_0_clk_regs),
    .IN1(clknet_4_3_0_clk_regs));
 BUFF00 clkbuf_6_15_0_clk_regs (.OUT1(clknet_6_15_0_clk_regs),
    .IN1(clknet_4_3_0_clk_regs));
 BUFF00 clkbuf_6_16_0_clk_regs (.OUT1(clknet_6_16_0_clk_regs),
    .IN1(clknet_4_4_0_clk_regs));
 BUFF00 clkbuf_6_17_0_clk_regs (.OUT1(clknet_6_17_0_clk_regs),
    .IN1(clknet_4_4_0_clk_regs));
 BUFF00 clkbuf_6_18_0_clk_regs (.OUT1(clknet_6_18_0_clk_regs),
    .IN1(clknet_4_4_0_clk_regs));
 BUFF00 clkbuf_6_19_0_clk_regs (.OUT1(clknet_6_19_0_clk_regs),
    .IN1(clknet_4_4_0_clk_regs));
 BUFF00 clkbuf_6_1_0_clk_regs (.OUT1(clknet_6_1_0_clk_regs),
    .IN1(clknet_4_0_0_clk_regs));
 BUFF00 clkbuf_6_20_0_clk_regs (.OUT1(clknet_6_20_0_clk_regs),
    .IN1(clknet_4_5_0_clk_regs));
 BUFF00 clkbuf_6_21_0_clk_regs (.OUT1(clknet_6_21_0_clk_regs),
    .IN1(clknet_4_5_0_clk_regs));
 BUFF00 clkbuf_6_22_0_clk_regs (.OUT1(clknet_6_22_0_clk_regs),
    .IN1(clknet_4_5_0_clk_regs));
 BUFF00 clkbuf_6_23_0_clk_regs (.OUT1(clknet_6_23_0_clk_regs),
    .IN1(clknet_4_5_0_clk_regs));
 BUFF00 clkbuf_6_24_0_clk_regs (.OUT1(clknet_6_24_0_clk_regs),
    .IN1(clknet_4_6_0_clk_regs));
 BUFF00 clkbuf_6_25_0_clk_regs (.OUT1(clknet_6_25_0_clk_regs),
    .IN1(clknet_4_6_0_clk_regs));
 BUFF00 clkbuf_6_26_0_clk_regs (.OUT1(clknet_6_26_0_clk_regs),
    .IN1(clknet_4_6_0_clk_regs));
 BUFF00 clkbuf_6_27_0_clk_regs (.OUT1(clknet_6_27_0_clk_regs),
    .IN1(clknet_4_6_0_clk_regs));
 BUFF00 clkbuf_6_28_0_clk_regs (.OUT1(clknet_6_28_0_clk_regs),
    .IN1(clknet_4_7_0_clk_regs));
 BUFF00 clkbuf_6_29_0_clk_regs (.OUT1(clknet_6_29_0_clk_regs),
    .IN1(clknet_4_7_0_clk_regs));
 BUFF00 clkbuf_6_2_0_clk_regs (.OUT1(clknet_6_2_0_clk_regs),
    .IN1(clknet_4_0_0_clk_regs));
 BUFF00 clkbuf_6_30_0_clk_regs (.OUT1(clknet_6_30_0_clk_regs),
    .IN1(clknet_4_7_0_clk_regs));
 BUFF00 clkbuf_6_31_0_clk_regs (.OUT1(clknet_6_31_0_clk_regs),
    .IN1(clknet_4_7_0_clk_regs));
 BUFF00 clkbuf_6_32_0_clk_regs (.OUT1(clknet_6_32_0_clk_regs),
    .IN1(clknet_4_8_0_clk_regs));
 BUFF00 clkbuf_6_33_0_clk_regs (.OUT1(clknet_6_33_0_clk_regs),
    .IN1(clknet_4_8_0_clk_regs));
 BUFF00 clkbuf_6_34_0_clk_regs (.OUT1(clknet_6_34_0_clk_regs),
    .IN1(clknet_4_8_0_clk_regs));
 BUFF00 clkbuf_6_35_0_clk_regs (.OUT1(clknet_6_35_0_clk_regs),
    .IN1(clknet_4_8_0_clk_regs));
 BUFF00 clkbuf_6_36_0_clk_regs (.OUT1(clknet_6_36_0_clk_regs),
    .IN1(clknet_4_9_0_clk_regs));
 BUFF00 clkbuf_6_37_0_clk_regs (.OUT1(clknet_6_37_0_clk_regs),
    .IN1(clknet_4_9_0_clk_regs));
 BUFF00 clkbuf_6_38_0_clk_regs (.OUT1(clknet_6_38_0_clk_regs),
    .IN1(clknet_4_9_0_clk_regs));
 BUFF00 clkbuf_6_39_0_clk_regs (.OUT1(clknet_6_39_0_clk_regs),
    .IN1(clknet_4_9_0_clk_regs));
 BUFF00 clkbuf_6_3_0_clk_regs (.OUT1(clknet_6_3_0_clk_regs),
    .IN1(clknet_4_0_0_clk_regs));
 BUFF00 clkbuf_6_40_0_clk_regs (.OUT1(clknet_6_40_0_clk_regs),
    .IN1(clknet_4_10_0_clk_regs));
 BUFF00 clkbuf_6_41_0_clk_regs (.OUT1(clknet_6_41_0_clk_regs),
    .IN1(clknet_4_10_0_clk_regs));
 BUFF00 clkbuf_6_42_0_clk_regs (.OUT1(clknet_6_42_0_clk_regs),
    .IN1(clknet_4_10_0_clk_regs));
 BUFF00 clkbuf_6_43_0_clk_regs (.OUT1(clknet_6_43_0_clk_regs),
    .IN1(clknet_4_10_0_clk_regs));
 BUFF00 clkbuf_6_44_0_clk_regs (.OUT1(clknet_6_44_0_clk_regs),
    .IN1(clknet_4_11_0_clk_regs));
 BUFF00 clkbuf_6_45_0_clk_regs (.OUT1(clknet_6_45_0_clk_regs),
    .IN1(clknet_4_11_0_clk_regs));
 BUFF00 clkbuf_6_46_0_clk_regs (.OUT1(clknet_6_46_0_clk_regs),
    .IN1(clknet_4_11_0_clk_regs));
 BUFF00 clkbuf_6_47_0_clk_regs (.OUT1(clknet_6_47_0_clk_regs),
    .IN1(clknet_4_11_0_clk_regs));
 BUFF00 clkbuf_6_48_0_clk_regs (.OUT1(clknet_6_48_0_clk_regs),
    .IN1(clknet_4_12_0_clk_regs));
 BUFF00 clkbuf_6_49_0_clk_regs (.OUT1(clknet_6_49_0_clk_regs),
    .IN1(clknet_4_12_0_clk_regs));
 BUFF00 clkbuf_6_4_0_clk_regs (.OUT1(clknet_6_4_0_clk_regs),
    .IN1(clknet_4_1_0_clk_regs));
 BUFF00 clkbuf_6_50_0_clk_regs (.OUT1(clknet_6_50_0_clk_regs),
    .IN1(clknet_4_12_0_clk_regs));
 BUFF00 clkbuf_6_51_0_clk_regs (.OUT1(clknet_6_51_0_clk_regs),
    .IN1(clknet_4_12_0_clk_regs));
 BUFF00 clkbuf_6_52_0_clk_regs (.OUT1(clknet_6_52_0_clk_regs),
    .IN1(clknet_4_13_0_clk_regs));
 BUFF00 clkbuf_6_53_0_clk_regs (.OUT1(clknet_6_53_0_clk_regs),
    .IN1(clknet_4_13_0_clk_regs));
 BUFF00 clkbuf_6_54_0_clk_regs (.OUT1(clknet_6_54_0_clk_regs),
    .IN1(clknet_4_13_0_clk_regs));
 BUFF00 clkbuf_6_55_0_clk_regs (.OUT1(clknet_6_55_0_clk_regs),
    .IN1(clknet_4_13_0_clk_regs));
 BUFF00 clkbuf_6_56_0_clk_regs (.OUT1(clknet_6_56_0_clk_regs),
    .IN1(clknet_4_14_0_clk_regs));
 BUFF00 clkbuf_6_57_0_clk_regs (.OUT1(clknet_6_57_0_clk_regs),
    .IN1(clknet_4_14_0_clk_regs));
 BUFF00 clkbuf_6_58_0_clk_regs (.OUT1(clknet_6_58_0_clk_regs),
    .IN1(clknet_4_14_0_clk_regs));
 BUFF00 clkbuf_6_59_0_clk_regs (.OUT1(clknet_6_59_0_clk_regs),
    .IN1(clknet_4_14_0_clk_regs));
 BUFF00 clkbuf_6_5_0_clk_regs (.OUT1(clknet_6_5_0_clk_regs),
    .IN1(clknet_4_1_0_clk_regs));
 BUFF00 clkbuf_6_60_0_clk_regs (.OUT1(clknet_6_60_0_clk_regs),
    .IN1(clknet_4_15_0_clk_regs));
 BUFF00 clkbuf_6_61_0_clk_regs (.OUT1(clknet_6_61_0_clk_regs),
    .IN1(clknet_4_15_0_clk_regs));
 BUFF00 clkbuf_6_62_0_clk_regs (.OUT1(clknet_6_62_0_clk_regs),
    .IN1(clknet_4_15_0_clk_regs));
 BUFF00 clkbuf_6_63_0_clk_regs (.OUT1(clknet_6_63_0_clk_regs),
    .IN1(clknet_4_15_0_clk_regs));
 BUFF00 clkbuf_6_6_0_clk_regs (.OUT1(clknet_6_6_0_clk_regs),
    .IN1(clknet_4_1_0_clk_regs));
 BUFF00 clkbuf_6_7_0_clk_regs (.OUT1(clknet_6_7_0_clk_regs),
    .IN1(clknet_4_1_0_clk_regs));
 BUFF00 clkbuf_6_8_0_clk_regs (.OUT1(clknet_6_8_0_clk_regs),
    .IN1(clknet_4_2_0_clk_regs));
 BUFF00 clkbuf_6_9_0_clk_regs (.OUT1(clknet_6_9_0_clk_regs),
    .IN1(clknet_4_2_0_clk_regs));
 BUFF00 clkbuf_leaf_0_clk_regs (.OUT1(clknet_leaf_0_clk_regs),
    .IN1(clknet_6_0_0_clk_regs));
 BUFF00 clkbuf_leaf_100_clk_regs (.OUT1(clknet_leaf_100_clk_regs),
    .IN1(clknet_6_39_0_clk_regs));
 BUFF00 clkbuf_leaf_101_clk_regs (.OUT1(clknet_leaf_101_clk_regs),
    .IN1(clknet_6_39_0_clk_regs));
 BUFF00 clkbuf_leaf_102_clk_regs (.OUT1(clknet_leaf_102_clk_regs),
    .IN1(clknet_6_38_0_clk_regs));
 BUFF00 clkbuf_leaf_103_clk_regs (.OUT1(clknet_leaf_103_clk_regs),
    .IN1(clknet_6_35_0_clk_regs));
 BUFF00 clkbuf_leaf_104_clk_regs (.OUT1(clknet_leaf_104_clk_regs),
    .IN1(clknet_6_41_0_clk_regs));
 BUFF00 clkbuf_leaf_105_clk_regs (.OUT1(clknet_leaf_105_clk_regs),
    .IN1(clknet_6_41_0_clk_regs));
 BUFF00 clkbuf_leaf_106_clk_regs (.OUT1(clknet_leaf_106_clk_regs),
    .IN1(clknet_6_43_0_clk_regs));
 BUFF00 clkbuf_leaf_107_clk_regs (.OUT1(clknet_leaf_107_clk_regs),
    .IN1(clknet_6_40_0_clk_regs));
 BUFF00 clkbuf_leaf_108_clk_regs (.OUT1(clknet_leaf_108_clk_regs),
    .IN1(clknet_6_42_0_clk_regs));
 BUFF00 clkbuf_leaf_109_clk_regs (.OUT1(clknet_leaf_109_clk_regs),
    .IN1(clknet_6_43_0_clk_regs));
 BUFF00 clkbuf_leaf_10_clk_regs (.OUT1(clknet_leaf_10_clk_regs),
    .IN1(clknet_6_12_0_clk_regs));
 BUFF00 clkbuf_leaf_110_clk_regs (.OUT1(clknet_leaf_110_clk_regs),
    .IN1(clknet_6_42_0_clk_regs));
 BUFF00 clkbuf_leaf_111_clk_regs (.OUT1(clknet_leaf_111_clk_regs),
    .IN1(clknet_6_40_0_clk_regs));
 BUFF00 clkbuf_leaf_112_clk_regs (.OUT1(clknet_leaf_112_clk_regs),
    .IN1(clknet_6_40_0_clk_regs));
 BUFF00 clkbuf_leaf_113_clk_regs (.OUT1(clknet_leaf_113_clk_regs),
    .IN1(clknet_6_34_0_clk_regs));
 BUFF00 clkbuf_leaf_114_clk_regs (.OUT1(clknet_leaf_114_clk_regs),
    .IN1(clknet_6_34_0_clk_regs));
 BUFF00 clkbuf_leaf_115_clk_regs (.OUT1(clknet_leaf_115_clk_regs),
    .IN1(clknet_6_34_0_clk_regs));
 BUFF00 clkbuf_leaf_116_clk_regs (.OUT1(clknet_leaf_116_clk_regs),
    .IN1(clknet_6_35_0_clk_regs));
 BUFF00 clkbuf_leaf_117_clk_regs (.OUT1(clknet_leaf_117_clk_regs),
    .IN1(clknet_6_33_0_clk_regs));
 BUFF00 clkbuf_leaf_118_clk_regs (.OUT1(clknet_leaf_118_clk_regs),
    .IN1(clknet_6_32_0_clk_regs));
 BUFF00 clkbuf_leaf_119_clk_regs (.OUT1(clknet_leaf_119_clk_regs),
    .IN1(clknet_6_32_0_clk_regs));
 BUFF00 clkbuf_leaf_11_clk_regs (.OUT1(clknet_leaf_11_clk_regs),
    .IN1(clknet_6_13_0_clk_regs));
 BUFF00 clkbuf_leaf_120_clk_regs (.OUT1(clknet_leaf_120_clk_regs),
    .IN1(clknet_6_32_0_clk_regs));
 BUFF00 clkbuf_leaf_121_clk_regs (.OUT1(clknet_leaf_121_clk_regs),
    .IN1(clknet_6_10_0_clk_regs));
 BUFF00 clkbuf_leaf_122_clk_regs (.OUT1(clknet_leaf_122_clk_regs),
    .IN1(clknet_6_9_0_clk_regs));
 BUFF00 clkbuf_leaf_123_clk_regs (.OUT1(clknet_leaf_123_clk_regs),
    .IN1(clknet_6_8_0_clk_regs));
 BUFF00 clkbuf_leaf_124_clk_regs (.OUT1(clknet_leaf_124_clk_regs),
    .IN1(clknet_6_9_0_clk_regs));
 BUFF00 clkbuf_leaf_125_clk_regs (.OUT1(clknet_leaf_125_clk_regs),
    .IN1(clknet_6_10_0_clk_regs));
 BUFF00 clkbuf_leaf_126_clk_regs (.OUT1(clknet_leaf_126_clk_regs),
    .IN1(clknet_6_11_0_clk_regs));
 BUFF00 clkbuf_leaf_127_clk_regs (.OUT1(clknet_leaf_127_clk_regs),
    .IN1(clknet_6_11_0_clk_regs));
 BUFF00 clkbuf_leaf_128_clk_regs (.OUT1(clknet_leaf_128_clk_regs),
    .IN1(clknet_6_33_0_clk_regs));
 BUFF00 clkbuf_leaf_129_clk_regs (.OUT1(clknet_leaf_129_clk_regs),
    .IN1(clknet_6_14_0_clk_regs));
 BUFF00 clkbuf_leaf_12_clk_regs (.OUT1(clknet_leaf_12_clk_regs),
    .IN1(clknet_6_30_0_clk_regs));
 BUFF00 clkbuf_leaf_130_clk_regs (.OUT1(clknet_leaf_130_clk_regs),
    .IN1(clknet_6_15_0_clk_regs));
 BUFF00 clkbuf_leaf_131_clk_regs (.OUT1(clknet_leaf_131_clk_regs),
    .IN1(clknet_6_24_0_clk_regs));
 BUFF00 clkbuf_leaf_132_clk_regs (.OUT1(clknet_leaf_132_clk_regs),
    .IN1(clknet_6_24_0_clk_regs));
 BUFF00 clkbuf_leaf_133_clk_regs (.OUT1(clknet_leaf_133_clk_regs),
    .IN1(clknet_6_15_0_clk_regs));
 BUFF00 clkbuf_leaf_134_clk_regs (.OUT1(clknet_leaf_134_clk_regs),
    .IN1(clknet_6_14_0_clk_regs));
 BUFF00 clkbuf_leaf_135_clk_regs (.OUT1(clknet_leaf_135_clk_regs),
    .IN1(clknet_6_13_0_clk_regs));
 BUFF00 clkbuf_leaf_136_clk_regs (.OUT1(clknet_leaf_136_clk_regs),
    .IN1(clknet_6_7_0_clk_regs));
 BUFF00 clkbuf_leaf_137_clk_regs (.OUT1(clknet_leaf_137_clk_regs),
    .IN1(clknet_6_6_0_clk_regs));
 BUFF00 clkbuf_leaf_138_clk_regs (.OUT1(clknet_leaf_138_clk_regs),
    .IN1(clknet_6_8_0_clk_regs));
 BUFF00 clkbuf_leaf_139_clk_regs (.OUT1(clknet_leaf_139_clk_regs),
    .IN1(clknet_6_8_0_clk_regs));
 BUFF00 clkbuf_leaf_13_clk_regs (.OUT1(clknet_leaf_13_clk_regs),
    .IN1(clknet_6_29_0_clk_regs));
 BUFF00 clkbuf_leaf_140_clk_regs (.OUT1(clknet_leaf_140_clk_regs),
    .IN1(clknet_6_2_0_clk_regs));
 BUFF00 clkbuf_leaf_142_clk_regs (.OUT1(clknet_leaf_142_clk_regs),
    .IN1(clknet_6_2_0_clk_regs));
 BUFF00 clkbuf_leaf_143_clk_regs (.OUT1(clknet_leaf_143_clk_regs),
    .IN1(clknet_6_2_0_clk_regs));
 BUFF00 clkbuf_leaf_144_clk_regs (.OUT1(clknet_leaf_144_clk_regs),
    .IN1(clknet_6_3_0_clk_regs));
 BUFF00 clkbuf_leaf_145_clk_regs (.OUT1(clknet_leaf_145_clk_regs),
    .IN1(clknet_6_3_0_clk_regs));
 BUFF00 clkbuf_leaf_146_clk_regs (.OUT1(clknet_leaf_146_clk_regs),
    .IN1(clknet_6_0_0_clk_regs));
 BUFF00 clkbuf_leaf_147_clk_regs (.OUT1(clknet_leaf_147_clk_regs),
    .IN1(clknet_6_0_0_clk_regs));
 BUFF00 clkbuf_leaf_14_clk_regs (.OUT1(clknet_leaf_14_clk_regs),
    .IN1(clknet_6_12_0_clk_regs));
 BUFF00 clkbuf_leaf_15_clk_regs (.OUT1(clknet_leaf_15_clk_regs),
    .IN1(clknet_6_28_0_clk_regs));
 BUFF00 clkbuf_leaf_16_clk_regs (.OUT1(clknet_leaf_16_clk_regs),
    .IN1(clknet_6_18_0_clk_regs));
 BUFF00 clkbuf_leaf_17_clk_regs (.OUT1(clknet_leaf_17_clk_regs),
    .IN1(clknet_6_28_0_clk_regs));
 BUFF00 clkbuf_leaf_18_clk_regs (.OUT1(clknet_leaf_18_clk_regs),
    .IN1(clknet_6_28_0_clk_regs));
 BUFF00 clkbuf_leaf_19_clk_regs (.OUT1(clknet_leaf_19_clk_regs),
    .IN1(clknet_6_16_0_clk_regs));
 BUFF00 clkbuf_leaf_1_clk_regs (.OUT1(clknet_leaf_1_clk_regs),
    .IN1(clknet_6_1_0_clk_regs));
 BUFF00 clkbuf_leaf_20_clk_regs (.OUT1(clknet_leaf_20_clk_regs),
    .IN1(clknet_6_17_0_clk_regs));
 BUFF00 clkbuf_leaf_21_clk_regs (.OUT1(clknet_leaf_21_clk_regs),
    .IN1(clknet_6_17_0_clk_regs));
 BUFF00 clkbuf_leaf_22_clk_regs (.OUT1(clknet_leaf_22_clk_regs),
    .IN1(clknet_6_16_0_clk_regs));
 BUFF00 clkbuf_leaf_23_clk_regs (.OUT1(clknet_leaf_23_clk_regs),
    .IN1(clknet_6_21_0_clk_regs));
 BUFF00 clkbuf_leaf_24_clk_regs (.OUT1(clknet_leaf_24_clk_regs),
    .IN1(clknet_6_21_0_clk_regs));
 BUFF00 clkbuf_leaf_25_clk_regs (.OUT1(clknet_leaf_25_clk_regs),
    .IN1(clknet_6_23_0_clk_regs));
 BUFF00 clkbuf_leaf_26_clk_regs (.OUT1(clknet_leaf_26_clk_regs),
    .IN1(clknet_6_23_0_clk_regs));
 BUFF00 clkbuf_leaf_27_clk_regs (.OUT1(clknet_leaf_27_clk_regs),
    .IN1(clknet_6_20_0_clk_regs));
 BUFF00 clkbuf_leaf_28_clk_regs (.OUT1(clknet_leaf_28_clk_regs),
    .IN1(clknet_6_20_0_clk_regs));
 BUFF00 clkbuf_leaf_29_clk_regs (.OUT1(clknet_leaf_29_clk_regs),
    .IN1(clknet_6_22_0_clk_regs));
 BUFF00 clkbuf_leaf_2_clk_regs (.OUT1(clknet_leaf_2_clk_regs),
    .IN1(clknet_6_1_0_clk_regs));
 BUFF00 clkbuf_leaf_30_clk_regs (.OUT1(clknet_leaf_30_clk_regs),
    .IN1(clknet_6_22_0_clk_regs));
 BUFF00 clkbuf_leaf_31_clk_regs (.OUT1(clknet_leaf_31_clk_regs),
    .IN1(clknet_6_19_0_clk_regs));
 BUFF00 clkbuf_leaf_32_clk_regs (.OUT1(clknet_leaf_32_clk_regs),
    .IN1(clknet_6_19_0_clk_regs));
 BUFF00 clkbuf_leaf_33_clk_regs (.OUT1(clknet_leaf_33_clk_regs),
    .IN1(clknet_6_16_0_clk_regs));
 BUFF00 clkbuf_leaf_34_clk_regs (.OUT1(clknet_leaf_34_clk_regs),
    .IN1(clknet_6_18_0_clk_regs));
 BUFF00 clkbuf_leaf_35_clk_regs (.OUT1(clknet_leaf_35_clk_regs),
    .IN1(clknet_6_18_0_clk_regs));
 BUFF00 clkbuf_leaf_36_clk_regs (.OUT1(clknet_leaf_36_clk_regs),
    .IN1(clknet_6_20_0_clk_regs));
 BUFF00 clkbuf_leaf_37_clk_regs (.OUT1(clknet_leaf_37_clk_regs),
    .IN1(clknet_6_31_0_clk_regs));
 BUFF00 clkbuf_leaf_38_clk_regs (.OUT1(clknet_leaf_38_clk_regs),
    .IN1(clknet_6_30_0_clk_regs));
 BUFF00 clkbuf_leaf_39_clk_regs (.OUT1(clknet_leaf_39_clk_regs),
    .IN1(clknet_6_29_0_clk_regs));
 BUFF00 clkbuf_leaf_3_clk_regs (.OUT1(clknet_leaf_3_clk_regs),
    .IN1(clknet_6_4_0_clk_regs));
 BUFF00 clkbuf_leaf_40_clk_regs (.OUT1(clknet_leaf_40_clk_regs),
    .IN1(clknet_6_24_0_clk_regs));
 BUFF00 clkbuf_leaf_41_clk_regs (.OUT1(clknet_leaf_41_clk_regs),
    .IN1(clknet_6_31_0_clk_regs));
 BUFF00 clkbuf_leaf_42_clk_regs (.OUT1(clknet_leaf_42_clk_regs),
    .IN1(clknet_6_50_0_clk_regs));
 BUFF00 clkbuf_leaf_43_clk_regs (.OUT1(clknet_leaf_43_clk_regs),
    .IN1(clknet_6_50_0_clk_regs));
 BUFF00 clkbuf_leaf_44_clk_regs (.OUT1(clknet_leaf_44_clk_regs),
    .IN1(clknet_6_51_0_clk_regs));
 BUFF00 clkbuf_leaf_45_clk_regs (.OUT1(clknet_leaf_45_clk_regs),
    .IN1(clknet_6_49_0_clk_regs));
 BUFF00 clkbuf_leaf_46_clk_regs (.OUT1(clknet_leaf_46_clk_regs),
    .IN1(clknet_6_48_0_clk_regs));
 BUFF00 clkbuf_leaf_47_clk_regs (.OUT1(clknet_leaf_47_clk_regs),
    .IN1(clknet_6_48_0_clk_regs));
 BUFF00 clkbuf_leaf_48_clk_regs (.OUT1(clknet_leaf_48_clk_regs),
    .IN1(clknet_6_48_0_clk_regs));
 BUFF00 clkbuf_leaf_49_clk_regs (.OUT1(clknet_leaf_49_clk_regs),
    .IN1(clknet_6_49_0_clk_regs));
 BUFF00 clkbuf_leaf_4_clk_regs (.OUT1(clknet_leaf_4_clk_regs),
    .IN1(clknet_6_6_0_clk_regs));
 BUFF00 clkbuf_leaf_50_clk_regs (.OUT1(clknet_leaf_50_clk_regs),
    .IN1(clknet_6_52_0_clk_regs));
 BUFF00 clkbuf_leaf_51_clk_regs (.OUT1(clknet_leaf_51_clk_regs),
    .IN1(clknet_6_52_0_clk_regs));
 BUFF00 clkbuf_leaf_52_clk_regs (.OUT1(clknet_leaf_52_clk_regs),
    .IN1(clknet_6_53_0_clk_regs));
 BUFF00 clkbuf_leaf_53_clk_regs (.OUT1(clknet_leaf_53_clk_regs),
    .IN1(clknet_6_53_0_clk_regs));
 BUFF00 clkbuf_leaf_54_clk_regs (.OUT1(clknet_leaf_54_clk_regs),
    .IN1(clknet_6_52_0_clk_regs));
 BUFF00 clkbuf_leaf_55_clk_regs (.OUT1(clknet_leaf_55_clk_regs),
    .IN1(clknet_6_55_0_clk_regs));
 BUFF00 clkbuf_leaf_56_clk_regs (.OUT1(clknet_leaf_56_clk_regs),
    .IN1(clknet_6_55_0_clk_regs));
 BUFF00 clkbuf_leaf_57_clk_regs (.OUT1(clknet_leaf_57_clk_regs),
    .IN1(clknet_6_54_0_clk_regs));
 BUFF00 clkbuf_leaf_58_clk_regs (.OUT1(clknet_leaf_58_clk_regs),
    .IN1(clknet_6_54_0_clk_regs));
 BUFF00 clkbuf_leaf_59_clk_regs (.OUT1(clknet_leaf_59_clk_regs),
    .IN1(clknet_6_51_0_clk_regs));
 BUFF00 clkbuf_leaf_5_clk_regs (.OUT1(clknet_leaf_5_clk_regs),
    .IN1(clknet_6_4_0_clk_regs));
 BUFF00 clkbuf_leaf_60_clk_regs (.OUT1(clknet_leaf_60_clk_regs),
    .IN1(clknet_6_57_0_clk_regs));
 BUFF00 clkbuf_leaf_61_clk_regs (.OUT1(clknet_leaf_61_clk_regs),
    .IN1(clknet_6_57_0_clk_regs));
 BUFF00 clkbuf_leaf_62_clk_regs (.OUT1(clknet_leaf_62_clk_regs),
    .IN1(clknet_6_60_0_clk_regs));
 BUFF00 clkbuf_leaf_63_clk_regs (.OUT1(clknet_leaf_63_clk_regs),
    .IN1(clknet_6_60_0_clk_regs));
 BUFF00 clkbuf_leaf_64_clk_regs (.OUT1(clknet_leaf_64_clk_regs),
    .IN1(clknet_6_61_0_clk_regs));
 BUFF00 clkbuf_leaf_65_clk_regs (.OUT1(clknet_leaf_65_clk_regs),
    .IN1(clknet_6_60_0_clk_regs));
 BUFF00 clkbuf_leaf_66_clk_regs (.OUT1(clknet_leaf_66_clk_regs),
    .IN1(clknet_6_61_0_clk_regs));
 BUFF00 clkbuf_leaf_67_clk_regs (.OUT1(clknet_leaf_67_clk_regs),
    .IN1(clknet_6_63_0_clk_regs));
 BUFF00 clkbuf_leaf_68_clk_regs (.OUT1(clknet_leaf_68_clk_regs),
    .IN1(clknet_6_63_0_clk_regs));
 BUFF00 clkbuf_leaf_69_clk_regs (.OUT1(clknet_leaf_69_clk_regs),
    .IN1(clknet_6_62_0_clk_regs));
 BUFF00 clkbuf_leaf_70_clk_regs (.OUT1(clknet_leaf_70_clk_regs),
    .IN1(clknet_6_59_0_clk_regs));
 BUFF00 clkbuf_leaf_71_clk_regs (.OUT1(clknet_leaf_71_clk_regs),
    .IN1(clknet_6_59_0_clk_regs));
 BUFF00 clkbuf_leaf_72_clk_regs (.OUT1(clknet_leaf_72_clk_regs),
    .IN1(clknet_6_62_0_clk_regs));
 BUFF00 clkbuf_leaf_73_clk_regs (.OUT1(clknet_leaf_73_clk_regs),
    .IN1(clknet_6_56_0_clk_regs));
 BUFF00 clkbuf_leaf_74_clk_regs (.OUT1(clknet_leaf_74_clk_regs),
    .IN1(clknet_6_56_0_clk_regs));
 BUFF00 clkbuf_leaf_75_clk_regs (.OUT1(clknet_leaf_75_clk_regs),
    .IN1(clknet_6_56_0_clk_regs));
 BUFF00 clkbuf_leaf_76_clk_regs (.OUT1(clknet_leaf_76_clk_regs),
    .IN1(clknet_6_58_0_clk_regs));
 BUFF00 clkbuf_leaf_77_clk_regs (.OUT1(clknet_leaf_77_clk_regs),
    .IN1(clknet_6_58_0_clk_regs));
 BUFF00 clkbuf_leaf_78_clk_regs (.OUT1(clknet_leaf_78_clk_regs),
    .IN1(clknet_6_47_0_clk_regs));
 BUFF00 clkbuf_leaf_79_clk_regs (.OUT1(clknet_leaf_79_clk_regs),
    .IN1(clknet_6_47_0_clk_regs));
 BUFF00 clkbuf_leaf_7_clk_regs (.OUT1(clknet_leaf_7_clk_regs),
    .IN1(clknet_6_5_0_clk_regs));
 BUFF00 clkbuf_leaf_80_clk_regs (.OUT1(clknet_leaf_80_clk_regs),
    .IN1(clknet_6_44_0_clk_regs));
 BUFF00 clkbuf_leaf_81_clk_regs (.OUT1(clknet_leaf_81_clk_regs),
    .IN1(clknet_6_45_0_clk_regs));
 BUFF00 clkbuf_leaf_82_clk_regs (.OUT1(clknet_leaf_82_clk_regs),
    .IN1(clknet_6_45_0_clk_regs));
 BUFF00 clkbuf_leaf_83_clk_regs (.OUT1(clknet_leaf_83_clk_regs),
    .IN1(clknet_6_37_0_clk_regs));
 BUFF00 clkbuf_leaf_84_clk_regs (.OUT1(clknet_leaf_84_clk_regs),
    .IN1(clknet_6_37_0_clk_regs));
 BUFF00 clkbuf_leaf_85_clk_regs (.OUT1(clknet_leaf_85_clk_regs),
    .IN1(clknet_6_50_0_clk_regs));
 BUFF00 clkbuf_leaf_86_clk_regs (.OUT1(clknet_leaf_86_clk_regs),
    .IN1(clknet_6_36_0_clk_regs));
 BUFF00 clkbuf_leaf_87_clk_regs (.OUT1(clknet_leaf_87_clk_regs),
    .IN1(clknet_6_25_0_clk_regs));
 BUFF00 clkbuf_leaf_88_clk_regs (.OUT1(clknet_leaf_88_clk_regs),
    .IN1(clknet_6_25_0_clk_regs));
 BUFF00 clkbuf_leaf_89_clk_regs (.OUT1(clknet_leaf_89_clk_regs),
    .IN1(clknet_6_26_0_clk_regs));
 BUFF00 clkbuf_leaf_8_clk_regs (.OUT1(clknet_leaf_8_clk_regs),
    .IN1(clknet_6_7_0_clk_regs));
 BUFF00 clkbuf_leaf_90_clk_regs (.OUT1(clknet_leaf_90_clk_regs),
    .IN1(clknet_6_26_0_clk_regs));
 BUFF00 clkbuf_leaf_91_clk_regs (.OUT1(clknet_leaf_91_clk_regs),
    .IN1(clknet_6_27_0_clk_regs));
 BUFF00 clkbuf_leaf_92_clk_regs (.OUT1(clknet_leaf_92_clk_regs),
    .IN1(clknet_6_38_0_clk_regs));
 BUFF00 clkbuf_leaf_93_clk_regs (.OUT1(clknet_leaf_93_clk_regs),
    .IN1(clknet_6_36_0_clk_regs));
 BUFF00 clkbuf_leaf_94_clk_regs (.OUT1(clknet_leaf_94_clk_regs),
    .IN1(clknet_6_27_0_clk_regs));
 BUFF00 clkbuf_leaf_95_clk_regs (.OUT1(clknet_leaf_95_clk_regs),
    .IN1(clknet_6_36_0_clk_regs));
 BUFF00 clkbuf_leaf_96_clk_regs (.OUT1(clknet_leaf_96_clk_regs),
    .IN1(clknet_6_44_0_clk_regs));
 BUFF00 clkbuf_leaf_97_clk_regs (.OUT1(clknet_leaf_97_clk_regs),
    .IN1(clknet_6_44_0_clk_regs));
 BUFF00 clkbuf_leaf_98_clk_regs (.OUT1(clknet_leaf_98_clk_regs),
    .IN1(clknet_6_46_0_clk_regs));
 BUFF00 clkbuf_leaf_99_clk_regs (.OUT1(clknet_leaf_99_clk_regs),
    .IN1(clknet_6_46_0_clk_regs));
 BUFF00 clkbuf_leaf_9_clk_regs (.OUT1(clknet_leaf_9_clk_regs),
    .IN1(clknet_6_12_0_clk_regs));
 BUFF00 clkbuf_regs_0_ (.OUT1(clk_regs),
    .IN1(clk));
 BUFF00 clkload0 (.IN1(clknet_6_1_0_clk_regs));
 BUFF00 clkload1 (.IN1(clknet_6_3_0_clk_regs));
 BUFF00 clkload10 (.IN1(clknet_6_15_0_clk_regs));
 BUFF00 clkload11 (.IN1(clknet_6_17_0_clk_regs));
 BUFF00 clkload12 (.IN1(clknet_6_19_0_clk_regs));
 BUFF00 clkload13 (.IN1(clknet_6_21_0_clk_regs));
 BUFF00 clkload14 (.IN1(clknet_6_22_0_clk_regs));
 BUFF00 clkload15 (.IN1(clknet_6_23_0_clk_regs));
 BUFF00 clkload16 (.IN1(clknet_6_25_0_clk_regs));
 BUFF00 clkload17 (.IN1(clknet_6_26_0_clk_regs));
 BUFF00 clkload18 (.IN1(clknet_6_27_0_clk_regs));
 BUFF00 clkload19 (.IN1(clknet_6_29_0_clk_regs));
 BUFF00 clkload2 (.IN1(clknet_6_5_0_clk_regs));
 BUFF00 clkload20 (.IN1(clknet_6_30_0_clk_regs));
 BUFF00 clkload21 (.IN1(clknet_6_31_0_clk_regs));
 BUFF00 clkload22 (.IN1(clknet_6_33_0_clk_regs));
 BUFF00 clkload23 (.IN1(clknet_6_35_0_clk_regs));
 BUFF00 clkload24 (.IN1(clknet_6_37_0_clk_regs));
 BUFF00 clkload25 (.IN1(clknet_6_38_0_clk_regs));
 BUFF00 clkload26 (.IN1(clknet_6_39_0_clk_regs));
 BUFF00 clkload27 (.IN1(clknet_6_41_0_clk_regs));
 BUFF00 clkload28 (.IN1(clknet_6_42_0_clk_regs));
 BUFF00 clkload29 (.IN1(clknet_6_43_0_clk_regs));
 INVR00 clkload3 (.IN1(clknet_6_6_0_clk_regs));
 BUFF00 clkload30 (.IN1(clknet_6_45_0_clk_regs));
 BUFF00 clkload31 (.IN1(clknet_6_46_0_clk_regs));
 BUFF00 clkload32 (.IN1(clknet_6_47_0_clk_regs));
 BUFF00 clkload33 (.IN1(clknet_6_49_0_clk_regs));
 BUFF00 clkload34 (.IN1(clknet_6_51_0_clk_regs));
 BUFF00 clkload35 (.IN1(clknet_6_53_0_clk_regs));
 BUFF00 clkload36 (.IN1(clknet_6_54_0_clk_regs));
 BUFF00 clkload37 (.IN1(clknet_6_55_0_clk_regs));
 BUFF00 clkload38 (.IN1(clknet_6_57_0_clk_regs));
 BUFF00 clkload39 (.IN1(clknet_6_58_0_clk_regs));
 INVR00 clkload4 (.IN1(clknet_6_7_0_clk_regs));
 BUFF00 clkload40 (.IN1(clknet_6_59_0_clk_regs));
 BUFF00 clkload41 (.IN1(clknet_6_61_0_clk_regs));
 BUFF00 clkload42 (.IN1(clknet_6_62_0_clk_regs));
 BUFF00 clkload43 (.IN1(clknet_6_63_0_clk_regs));
 INVR03 clkload44 (.IN1(clknet_leaf_140_clk_regs));
 INVR03 clkload45 (.IN1(clknet_leaf_5_clk_regs));
 INVR00 clkload46 (.IN1(clknet_leaf_8_clk_regs));
 INVR03 clkload47 (.IN1(clknet_leaf_133_clk_regs));
 INVR03 clkload48 (.IN1(clknet_leaf_132_clk_regs));
 INVR00 clkload49 (.IN1(clknet_leaf_18_clk_regs));
 BUFF00 clkload5 (.IN1(clknet_6_9_0_clk_regs));
 INVR00 clkload50 (.IN1(clknet_leaf_103_clk_regs));
 INVR00 clkload51 (.IN1(clknet_leaf_83_clk_regs));
 INVR00 clkload52 (.IN1(clknet_leaf_101_clk_regs));
 INVR03 clkload53 (.IN1(clknet_leaf_42_clk_regs));
 INVR00 clkload54 (.IN1(clknet_leaf_75_clk_regs));
 BUFF00 clkload6 (.IN1(clknet_6_10_0_clk_regs));
 BUFF00 clkload7 (.IN1(clknet_6_11_0_clk_regs));
 BUFF00 clkload8 (.IN1(clknet_6_13_0_clk_regs));
 BUFF00 clkload9 (.IN1(clknet_6_14_0_clk_regs));
 NND200 clone1 (.OUT1(net1),
    .IN1(net2),
    .IN2(_0886_));
 BUFF00 clone2 (.OUT1(net2),
    .IN1(_0861_));
 OR2100 clone3 (.OUT1(net3),
    .IN1(_2712_),
    .IN2(_2709_));
 BUFF00 hfn_buf_0_L0_0 (.OUT1(hfn_buf_0_L0_net_0),
    .IN1(_0009_));
 BUFF00 hfn_buf_0_L0_1 (.OUT1(hfn_buf_0_L0_net_1),
    .IN1(_0009_));
 BUFF00 hfn_buf_0_L0_2 (.OUT1(hfn_buf_0_L0_net_2),
    .IN1(_0009_));
 BUFF00 hfn_buf_10_L0_0 (.OUT1(hfn_buf_10_L0_net_0),
    .IN1(_0989_));
 BUFF00 hfn_buf_10_L0_1 (.OUT1(hfn_buf_10_L0_net_1),
    .IN1(_0989_));
 BUFF00 hfn_buf_10_L0_2 (.OUT1(hfn_buf_10_L0_net_2),
    .IN1(_0989_));
 BUFF00 hfn_buf_11_L0_0 (.OUT1(hfn_buf_11_L0_net_0),
    .IN1(_1017_));
 BUFF00 hfn_buf_11_L0_1 (.OUT1(hfn_buf_11_L0_net_1),
    .IN1(_1017_));
 BUFF00 hfn_buf_11_L0_2 (.OUT1(hfn_buf_11_L0_net_2),
    .IN1(_1017_));
 BUFF00 hfn_buf_12_L0_0 (.OUT1(hfn_buf_12_L0_net_0),
    .IN1(_1025_));
 BUFF00 hfn_buf_12_L0_1 (.OUT1(hfn_buf_12_L0_net_1),
    .IN1(_1025_));
 BUFF00 hfn_buf_12_L0_2 (.OUT1(hfn_buf_12_L0_net_2),
    .IN1(_1025_));
 BUFF00 hfn_buf_12_L0_3 (.OUT1(hfn_buf_12_L0_net_3),
    .IN1(_1025_));
 BUFF00 hfn_buf_12_L0_4 (.OUT1(hfn_buf_12_L0_net_4),
    .IN1(_1025_));
 BUFF00 hfn_buf_12_L0_5 (.OUT1(hfn_buf_12_L0_net_5),
    .IN1(_1025_));
 BUFF00 hfn_buf_13_L0_0 (.OUT1(hfn_buf_13_L0_net_0),
    .IN1(_1031_));
 BUFF00 hfn_buf_13_L0_1 (.OUT1(hfn_buf_13_L0_net_1),
    .IN1(_1031_));
 BUFF00 hfn_buf_13_L0_2 (.OUT1(hfn_buf_13_L0_net_2),
    .IN1(_1031_));
 BUFF00 hfn_buf_13_L0_3 (.OUT1(hfn_buf_13_L0_net_3),
    .IN1(_1031_));
 BUFF00 hfn_buf_14_L0_0 (.OUT1(hfn_buf_14_L0_net_0),
    .IN1(_1036_));
 BUFF00 hfn_buf_14_L0_1 (.OUT1(hfn_buf_14_L0_net_1),
    .IN1(_1036_));
 BUFF00 hfn_buf_14_L0_2 (.OUT1(hfn_buf_14_L0_net_2),
    .IN1(_1036_));
 BUFF00 hfn_buf_15_L0_0 (.OUT1(hfn_buf_15_L0_net_0),
    .IN1(_1040_));
 BUFF00 hfn_buf_15_L0_1 (.OUT1(hfn_buf_15_L0_net_1),
    .IN1(_1040_));
 BUFF00 hfn_buf_15_L0_2 (.OUT1(hfn_buf_15_L0_net_2),
    .IN1(_1040_));
 BUFF00 hfn_buf_15_L0_3 (.OUT1(hfn_buf_15_L0_net_3),
    .IN1(_1040_));
 BUFF00 hfn_buf_15_L0_4 (.OUT1(hfn_buf_15_L0_net_4),
    .IN1(_1040_));
 BUFF00 hfn_buf_16_L0_0 (.OUT1(hfn_buf_16_L0_net_0),
    .IN1(_1041_));
 BUFF00 hfn_buf_16_L0_1 (.OUT1(hfn_buf_16_L0_net_1),
    .IN1(_1041_));
 BUFF00 hfn_buf_17_L0_0 (.OUT1(hfn_buf_17_L0_net_0),
    .IN1(_1066_));
 BUFF00 hfn_buf_17_L0_1 (.OUT1(hfn_buf_17_L0_net_1),
    .IN1(_1066_));
 BUFF00 hfn_buf_17_L0_2 (.OUT1(hfn_buf_17_L0_net_2),
    .IN1(_1066_));
 BUFF00 hfn_buf_18_L0_0 (.OUT1(hfn_buf_18_L0_net_0),
    .IN1(_1073_));
 BUFF00 hfn_buf_18_L0_1 (.OUT1(hfn_buf_18_L0_net_1),
    .IN1(_1073_));
 BUFF00 hfn_buf_18_L0_2 (.OUT1(hfn_buf_18_L0_net_2),
    .IN1(_1073_));
 BUFF00 hfn_buf_19_L0_0 (.OUT1(hfn_buf_19_L0_net_0),
    .IN1(_1074_));
 BUFF00 hfn_buf_19_L0_1 (.OUT1(hfn_buf_19_L0_net_1),
    .IN1(_1074_));
 BUFF00 hfn_buf_1_L0_0 (.OUT1(hfn_buf_1_L0_net_0),
    .IN1(_0679_));
 BUFF00 hfn_buf_1_L0_1 (.OUT1(hfn_buf_1_L0_net_1),
    .IN1(_0679_));
 BUFF00 hfn_buf_1_L0_2 (.OUT1(hfn_buf_1_L0_net_2),
    .IN1(_0679_));
 BUFF00 hfn_buf_20_L0_0 (.OUT1(hfn_buf_20_L0_net_0),
    .IN1(_1075_));
 BUFF00 hfn_buf_20_L0_1 (.OUT1(hfn_buf_20_L0_net_1),
    .IN1(_1075_));
 BUFF00 hfn_buf_20_L0_2 (.OUT1(hfn_buf_20_L0_net_2),
    .IN1(_1075_));
 BUFF00 hfn_buf_20_L0_3 (.OUT1(hfn_buf_20_L0_net_3),
    .IN1(_1075_));
 BUFF00 hfn_buf_21_L0_0 (.OUT1(hfn_buf_21_L0_net_0),
    .IN1(_1118_));
 BUFF00 hfn_buf_21_L0_1 (.OUT1(hfn_buf_21_L0_net_1),
    .IN1(_1118_));
 BUFF00 hfn_buf_21_L0_2 (.OUT1(hfn_buf_21_L0_net_2),
    .IN1(_1118_));
 BUFF00 hfn_buf_22_L0_0 (.OUT1(hfn_buf_22_L0_net_0),
    .IN1(_1120_));
 BUFF00 hfn_buf_22_L0_1 (.OUT1(hfn_buf_22_L0_net_1),
    .IN1(_1120_));
 BUFF00 hfn_buf_23_L0_0 (.OUT1(hfn_buf_23_L0_net_0),
    .IN1(_1275_));
 BUFF00 hfn_buf_23_L0_1 (.OUT1(hfn_buf_23_L0_net_1),
    .IN1(_1275_));
 BUFF00 hfn_buf_24_L0_0 (.OUT1(hfn_buf_24_L0_net_0),
    .IN1(_1279_));
 BUFF00 hfn_buf_24_L0_1 (.OUT1(hfn_buf_24_L0_net_1),
    .IN1(_1279_));
 BUFF00 hfn_buf_25_L0_0 (.OUT1(hfn_buf_25_L0_net_0),
    .IN1(_1424_));
 BUFF00 hfn_buf_25_L0_1 (.OUT1(hfn_buf_25_L0_net_1),
    .IN1(_1424_));
 BUFF00 hfn_buf_26_L0_0 (.OUT1(hfn_buf_26_L0_net_0),
    .IN1(_1425_));
 BUFF00 hfn_buf_26_L0_1 (.OUT1(hfn_buf_26_L0_net_1),
    .IN1(_1425_));
 BUFF00 hfn_buf_27_L0_0 (.OUT1(hfn_buf_27_L0_net_0),
    .IN1(_1500_));
 BUFF00 hfn_buf_27_L0_1 (.OUT1(hfn_buf_27_L0_net_1),
    .IN1(_1500_));
 BUFF00 hfn_buf_27_L0_2 (.OUT1(hfn_buf_27_L0_net_2),
    .IN1(_1500_));
 BUFF00 hfn_buf_27_L0_3 (.OUT1(hfn_buf_27_L0_net_3),
    .IN1(_1500_));
 BUFF00 hfn_buf_27_L0_4 (.OUT1(hfn_buf_27_L0_net_4),
    .IN1(_1500_));
 BUFF00 hfn_buf_28_L0_0 (.OUT1(hfn_buf_28_L0_net_0),
    .IN1(_1503_));
 BUFF00 hfn_buf_28_L0_1 (.OUT1(hfn_buf_28_L0_net_1),
    .IN1(_1503_));
 BUFF00 hfn_buf_28_L0_2 (.OUT1(hfn_buf_28_L0_net_2),
    .IN1(_1503_));
 BUFF00 hfn_buf_29_L0_0 (.OUT1(hfn_buf_29_L0_net_0),
    .IN1(_1506_));
 BUFF00 hfn_buf_29_L0_1 (.OUT1(hfn_buf_29_L0_net_1),
    .IN1(_1506_));
 BUFF00 hfn_buf_29_L0_2 (.OUT1(hfn_buf_29_L0_net_2),
    .IN1(_1506_));
 BUFF00 hfn_buf_2_L0_0 (.OUT1(hfn_buf_2_L0_net_0),
    .IN1(_0691_));
 BUFF00 hfn_buf_2_L0_1 (.OUT1(hfn_buf_2_L0_net_1),
    .IN1(_0691_));
 BUFF00 hfn_buf_30_L0_0 (.OUT1(hfn_buf_30_L0_net_0),
    .IN1(_1508_));
 BUFF00 hfn_buf_30_L0_1 (.OUT1(hfn_buf_30_L0_net_1),
    .IN1(_1508_));
 BUFF00 hfn_buf_30_L0_2 (.OUT1(hfn_buf_30_L0_net_2),
    .IN1(_1508_));
 BUFF00 hfn_buf_31_L0_0 (.OUT1(hfn_buf_31_L0_net_0),
    .IN1(_1510_));
 BUFF00 hfn_buf_31_L0_1 (.OUT1(hfn_buf_31_L0_net_1),
    .IN1(_1510_));
 BUFF00 hfn_buf_31_L0_2 (.OUT1(hfn_buf_31_L0_net_2),
    .IN1(_1510_));
 BUFF00 hfn_buf_32_L0_0 (.OUT1(hfn_buf_32_L0_net_0),
    .IN1(_1511_));
 BUFF00 hfn_buf_32_L0_1 (.OUT1(hfn_buf_32_L0_net_1),
    .IN1(_1511_));
 BUFF00 hfn_buf_32_L0_2 (.OUT1(hfn_buf_32_L0_net_2),
    .IN1(_1511_));
 BUFF00 hfn_buf_33_L0_0 (.OUT1(hfn_buf_33_L0_net_0),
    .IN1(_1512_));
 BUFF00 hfn_buf_33_L0_1 (.OUT1(hfn_buf_33_L0_net_1),
    .IN1(_1512_));
 BUFF00 hfn_buf_33_L0_2 (.OUT1(hfn_buf_33_L0_net_2),
    .IN1(_1512_));
 BUFF00 hfn_buf_34_L0_0 (.OUT1(hfn_buf_34_L0_net_0),
    .IN1(_1515_));
 BUFF00 hfn_buf_34_L0_1 (.OUT1(hfn_buf_34_L0_net_1),
    .IN1(_1515_));
 BUFF00 hfn_buf_34_L0_2 (.OUT1(hfn_buf_34_L0_net_2),
    .IN1(_1515_));
 BUFF00 hfn_buf_35_L0_0 (.OUT1(hfn_buf_35_L0_net_0),
    .IN1(_1516_));
 BUFF00 hfn_buf_35_L0_1 (.OUT1(hfn_buf_35_L0_net_1),
    .IN1(_1516_));
 BUFF00 hfn_buf_35_L0_2 (.OUT1(hfn_buf_35_L0_net_2),
    .IN1(_1516_));
 BUFF00 hfn_buf_36_L0_0 (.OUT1(hfn_buf_36_L0_net_0),
    .IN1(_1517_));
 BUFF00 hfn_buf_36_L0_1 (.OUT1(hfn_buf_36_L0_net_1),
    .IN1(_1517_));
 BUFF00 hfn_buf_36_L0_2 (.OUT1(hfn_buf_36_L0_net_2),
    .IN1(_1517_));
 BUFF00 hfn_buf_37_L0_0 (.OUT1(hfn_buf_37_L0_net_0),
    .IN1(_1518_));
 BUFF00 hfn_buf_37_L0_1 (.OUT1(hfn_buf_37_L0_net_1),
    .IN1(_1518_));
 BUFF00 hfn_buf_37_L0_2 (.OUT1(hfn_buf_37_L0_net_2),
    .IN1(_1518_));
 BUFF00 hfn_buf_38_L0_0 (.OUT1(hfn_buf_38_L0_net_0),
    .IN1(_1519_));
 BUFF00 hfn_buf_38_L0_1 (.OUT1(hfn_buf_38_L0_net_1),
    .IN1(_1519_));
 BUFF00 hfn_buf_38_L0_2 (.OUT1(hfn_buf_38_L0_net_2),
    .IN1(_1519_));
 BUFF00 hfn_buf_39_L0_0 (.OUT1(hfn_buf_39_L0_net_0),
    .IN1(_1520_));
 BUFF00 hfn_buf_39_L0_1 (.OUT1(hfn_buf_39_L0_net_1),
    .IN1(_1520_));
 BUFF00 hfn_buf_39_L0_2 (.OUT1(hfn_buf_39_L0_net_2),
    .IN1(_1520_));
 BUFF00 hfn_buf_3_L0_0 (.OUT1(hfn_buf_3_L0_net_0),
    .IN1(_0709_));
 BUFF00 hfn_buf_3_L0_1 (.OUT1(hfn_buf_3_L0_net_1),
    .IN1(_0709_));
 BUFF00 hfn_buf_40_L0_0 (.OUT1(hfn_buf_40_L0_net_0),
    .IN1(_1521_));
 BUFF00 hfn_buf_40_L0_1 (.OUT1(hfn_buf_40_L0_net_1),
    .IN1(_1521_));
 BUFF00 hfn_buf_40_L0_2 (.OUT1(hfn_buf_40_L0_net_2),
    .IN1(_1521_));
 BUFF00 hfn_buf_41_L0_0 (.OUT1(hfn_buf_41_L0_net_0),
    .IN1(_1522_));
 BUFF00 hfn_buf_41_L0_1 (.OUT1(hfn_buf_41_L0_net_1),
    .IN1(_1522_));
 BUFF00 hfn_buf_41_L0_2 (.OUT1(hfn_buf_41_L0_net_2),
    .IN1(_1522_));
 BUFF00 hfn_buf_42_L0_0 (.OUT1(hfn_buf_42_L0_net_0),
    .IN1(_1523_));
 BUFF00 hfn_buf_42_L0_1 (.OUT1(hfn_buf_42_L0_net_1),
    .IN1(_1523_));
 BUFF00 hfn_buf_42_L0_2 (.OUT1(hfn_buf_42_L0_net_2),
    .IN1(_1523_));
 BUFF00 hfn_buf_43_L0_0 (.OUT1(hfn_buf_43_L0_net_0),
    .IN1(_1762_));
 BUFF00 hfn_buf_43_L0_1 (.OUT1(hfn_buf_43_L0_net_1),
    .IN1(_1762_));
 BUFF00 hfn_buf_43_L0_2 (.OUT1(hfn_buf_43_L0_net_2),
    .IN1(_1762_));
 BUFF00 hfn_buf_44_L0_0 (.OUT1(hfn_buf_44_L0_net_0),
    .IN1(_1763_));
 BUFF00 hfn_buf_44_L0_1 (.OUT1(hfn_buf_44_L0_net_1),
    .IN1(_1763_));
 BUFF00 hfn_buf_44_L0_2 (.OUT1(hfn_buf_44_L0_net_2),
    .IN1(_1763_));
 BUFF00 hfn_buf_45_L0_0 (.OUT1(hfn_buf_45_L0_net_0),
    .IN1(_1785_));
 BUFF00 hfn_buf_45_L0_1 (.OUT1(hfn_buf_45_L0_net_1),
    .IN1(_1785_));
 BUFF00 hfn_buf_45_L0_2 (.OUT1(hfn_buf_45_L0_net_2),
    .IN1(_1785_));
 BUFF00 hfn_buf_46_L0_0 (.OUT1(hfn_buf_46_L0_net_0),
    .IN1(_1926_));
 BUFF00 hfn_buf_46_L0_1 (.OUT1(hfn_buf_46_L0_net_1),
    .IN1(_1926_));
 BUFF00 hfn_buf_46_L0_2 (.OUT1(hfn_buf_46_L0_net_2),
    .IN1(_1926_));
 BUFF00 hfn_buf_47_L0_0 (.OUT1(hfn_buf_47_L0_net_0),
    .IN1(_1944_));
 BUFF00 hfn_buf_47_L0_1 (.OUT1(hfn_buf_47_L0_net_1),
    .IN1(_1944_));
 BUFF00 hfn_buf_47_L0_2 (.OUT1(hfn_buf_47_L0_net_2),
    .IN1(_1944_));
 BUFF00 hfn_buf_48_L0_0 (.OUT1(hfn_buf_48_L0_net_0),
    .IN1(_1971_));
 BUFF00 hfn_buf_48_L0_1 (.OUT1(hfn_buf_48_L0_net_1),
    .IN1(_1971_));
 BUFF00 hfn_buf_48_L0_2 (.OUT1(hfn_buf_48_L0_net_2),
    .IN1(_1971_));
 BUFF00 hfn_buf_49_L0_0 (.OUT1(hfn_buf_49_L0_net_0),
    .IN1(_1990_));
 BUFF00 hfn_buf_49_L0_1 (.OUT1(hfn_buf_49_L0_net_1),
    .IN1(_1990_));
 BUFF00 hfn_buf_49_L0_2 (.OUT1(hfn_buf_49_L0_net_2),
    .IN1(_1990_));
 BUFF00 hfn_buf_49_L0_3 (.OUT1(hfn_buf_49_L0_net_3),
    .IN1(_1990_));
 BUFF00 hfn_buf_4_L0_0 (.OUT1(hfn_buf_4_L0_net_0),
    .IN1(_0813_));
 BUFF00 hfn_buf_4_L0_1 (.OUT1(hfn_buf_4_L0_net_1),
    .IN1(_0813_));
 BUFF00 hfn_buf_4_L0_2 (.OUT1(hfn_buf_4_L0_net_2),
    .IN1(_0813_));
 BUFF00 hfn_buf_50_L0_0 (.OUT1(hfn_buf_50_L0_net_0),
    .IN1(_2028_));
 BUFF00 hfn_buf_50_L0_1 (.OUT1(hfn_buf_50_L0_net_1),
    .IN1(_2028_));
 BUFF00 hfn_buf_50_L0_2 (.OUT1(hfn_buf_50_L0_net_2),
    .IN1(_2028_));
 BUFF00 hfn_buf_50_L0_3 (.OUT1(hfn_buf_50_L0_net_3),
    .IN1(_2028_));
 BUFF00 hfn_buf_50_L0_4 (.OUT1(hfn_buf_50_L0_net_4),
    .IN1(_2028_));
 BUFF00 hfn_buf_51_L0_0 (.OUT1(hfn_buf_51_L0_net_0),
    .IN1(_2062_));
 BUFF00 hfn_buf_51_L0_1 (.OUT1(hfn_buf_51_L0_net_1),
    .IN1(_2062_));
 BUFF00 hfn_buf_51_L0_2 (.OUT1(hfn_buf_51_L0_net_2),
    .IN1(_2062_));
 BUFF00 hfn_buf_52_L0_0 (.OUT1(hfn_buf_52_L0_net_0),
    .IN1(_2081_));
 BUFF00 hfn_buf_52_L0_1 (.OUT1(hfn_buf_52_L0_net_1),
    .IN1(_2081_));
 BUFF00 hfn_buf_52_L0_2 (.OUT1(hfn_buf_52_L0_net_2),
    .IN1(_2081_));
 BUFF00 hfn_buf_53_L0_0 (.OUT1(hfn_buf_53_L0_net_0),
    .IN1(_2099_));
 BUFF00 hfn_buf_53_L0_1 (.OUT1(hfn_buf_53_L0_net_1),
    .IN1(_2099_));
 BUFF00 hfn_buf_53_L0_2 (.OUT1(hfn_buf_53_L0_net_2),
    .IN1(_2099_));
 BUFF00 hfn_buf_54_L0_0 (.OUT1(hfn_buf_54_L0_net_0),
    .IN1(_2117_));
 BUFF00 hfn_buf_54_L0_1 (.OUT1(hfn_buf_54_L0_net_1),
    .IN1(_2117_));
 BUFF00 hfn_buf_54_L0_2 (.OUT1(hfn_buf_54_L0_net_2),
    .IN1(_2117_));
 BUFF00 hfn_buf_55_L0_0 (.OUT1(hfn_buf_55_L0_net_0),
    .IN1(_2263_));
 BUFF00 hfn_buf_55_L0_1 (.OUT1(hfn_buf_55_L0_net_1),
    .IN1(_2263_));
 BUFF00 hfn_buf_56_L0_0 (.OUT1(hfn_buf_56_L0_net_0),
    .IN1(_2265_));
 BUFF00 hfn_buf_56_L0_1 (.OUT1(hfn_buf_56_L0_net_1),
    .IN1(_2265_));
 BUFF00 hfn_buf_57_L0_0 (.OUT1(hfn_buf_57_L0_net_0),
    .IN1(_2319_));
 BUFF00 hfn_buf_57_L0_1 (.OUT1(hfn_buf_57_L0_net_1),
    .IN1(_2319_));
 BUFF00 hfn_buf_57_L0_2 (.OUT1(hfn_buf_57_L0_net_2),
    .IN1(_2319_));
 BUFF00 hfn_buf_58_L0_0 (.OUT1(hfn_buf_58_L0_net_0),
    .IN1(_2713_));
 BUFF00 hfn_buf_58_L0_1 (.OUT1(hfn_buf_58_L0_net_1),
    .IN1(_2713_));
 BUFF00 hfn_buf_59_L0_0 (.OUT1(hfn_buf_59_L0_net_0),
    .IN1(_3025_));
 BUFF00 hfn_buf_59_L0_1 (.OUT1(hfn_buf_59_L0_net_1),
    .IN1(_3025_));
 BUFF00 hfn_buf_59_L0_2 (.OUT1(hfn_buf_59_L0_net_2),
    .IN1(_3025_));
 BUFF00 hfn_buf_5_L0_0 (.OUT1(hfn_buf_5_L0_net_0),
    .IN1(_0852_));
 BUFF00 hfn_buf_5_L0_1 (.OUT1(hfn_buf_5_L0_net_1),
    .IN1(_0852_));
 BUFF00 hfn_buf_5_L0_2 (.OUT1(hfn_buf_5_L0_net_2),
    .IN1(_0852_));
 BUFF00 hfn_buf_60_L0_0 (.OUT1(hfn_buf_60_L0_net_0),
    .IN1(_3028_));
 BUFF00 hfn_buf_60_L0_1 (.OUT1(hfn_buf_60_L0_net_1),
    .IN1(_3028_));
 BUFF00 hfn_buf_61_L0_0 (.OUT1(hfn_buf_61_L0_net_0),
    .IN1(_3045_));
 BUFF00 hfn_buf_61_L0_1 (.OUT1(hfn_buf_61_L0_net_1),
    .IN1(_3045_));
 BUFF00 hfn_buf_61_L0_2 (.OUT1(hfn_buf_61_L0_net_2),
    .IN1(_3045_));
 BUFF00 hfn_buf_61_L0_3 (.OUT1(hfn_buf_61_L0_net_3),
    .IN1(_3045_));
 BUFF00 hfn_buf_61_L0_4 (.OUT1(hfn_buf_61_L0_net_4),
    .IN1(_3045_));
 BUFF00 hfn_buf_62_L0_0 (.OUT1(hfn_buf_62_L0_net_0),
    .IN1(_3049_));
 BUFF00 hfn_buf_62_L0_1 (.OUT1(hfn_buf_62_L0_net_1),
    .IN1(_3049_));
 BUFF00 hfn_buf_63_L0_0 (.OUT1(hfn_buf_63_L0_net_0),
    .IN1(_3052_));
 BUFF00 hfn_buf_63_L0_1 (.OUT1(hfn_buf_63_L0_net_1),
    .IN1(_3052_));
 BUFF00 hfn_buf_64_L0_0 (.OUT1(hfn_buf_64_L0_net_0),
    .IN1(_3138_));
 BUFF00 hfn_buf_64_L0_1 (.OUT1(hfn_buf_64_L0_net_1),
    .IN1(_3138_));
 BUFF00 hfn_buf_65_L0_0 (.OUT1(hfn_buf_65_L0_net_0),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_1 (.OUT1(hfn_buf_65_L0_net_1),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_10 (.OUT1(hfn_buf_65_L0_net_10),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_11 (.OUT1(hfn_buf_65_L0_net_11),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_12 (.OUT1(hfn_buf_65_L0_net_12),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_13 (.OUT1(hfn_buf_65_L0_net_13),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_14 (.OUT1(hfn_buf_65_L0_net_14),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_15 (.OUT1(hfn_buf_65_L0_net_15),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_16 (.OUT1(hfn_buf_65_L0_net_16),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_17 (.OUT1(hfn_buf_65_L0_net_17),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_18 (.OUT1(hfn_buf_65_L0_net_18),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_19 (.OUT1(hfn_buf_65_L0_net_19),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_2 (.OUT1(hfn_buf_65_L0_net_2),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_20 (.OUT1(hfn_buf_65_L0_net_20),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_21 (.OUT1(hfn_buf_65_L0_net_21),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_22 (.OUT1(hfn_buf_65_L0_net_22),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_23 (.OUT1(hfn_buf_65_L0_net_23),
    .IN1(hfn_buf_65_L1_net_2));
 BUFF00 hfn_buf_65_L0_24 (.OUT1(hfn_buf_65_L0_net_24),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_25 (.OUT1(hfn_buf_65_L0_net_25),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_26 (.OUT1(hfn_buf_65_L0_net_26),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_27 (.OUT1(hfn_buf_65_L0_net_27),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_28 (.OUT1(hfn_buf_65_L0_net_28),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_29 (.OUT1(hfn_buf_65_L0_net_29),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_3 (.OUT1(hfn_buf_65_L0_net_3),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_30 (.OUT1(hfn_buf_65_L0_net_30),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_31 (.OUT1(hfn_buf_65_L0_net_31),
    .IN1(hfn_buf_65_L1_net_3));
 BUFF00 hfn_buf_65_L0_32 (.OUT1(hfn_buf_65_L0_net_32),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_33 (.OUT1(hfn_buf_65_L0_net_33),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_34 (.OUT1(hfn_buf_65_L0_net_34),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_35 (.OUT1(hfn_buf_65_L0_net_35),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_36 (.OUT1(hfn_buf_65_L0_net_36),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_37 (.OUT1(hfn_buf_65_L0_net_37),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_38 (.OUT1(hfn_buf_65_L0_net_38),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_39 (.OUT1(hfn_buf_65_L0_net_39),
    .IN1(hfn_buf_65_L1_net_4));
 BUFF00 hfn_buf_65_L0_4 (.OUT1(hfn_buf_65_L0_net_4),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_40 (.OUT1(hfn_buf_65_L0_net_40),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_41 (.OUT1(hfn_buf_65_L0_net_41),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_42 (.OUT1(hfn_buf_65_L0_net_42),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_43 (.OUT1(hfn_buf_65_L0_net_43),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_44 (.OUT1(hfn_buf_65_L0_net_44),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_45 (.OUT1(hfn_buf_65_L0_net_45),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_46 (.OUT1(hfn_buf_65_L0_net_46),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_47 (.OUT1(hfn_buf_65_L0_net_47),
    .IN1(hfn_buf_65_L1_net_5));
 BUFF00 hfn_buf_65_L0_48 (.OUT1(hfn_buf_65_L0_net_48),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_49 (.OUT1(hfn_buf_65_L0_net_49),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_5 (.OUT1(hfn_buf_65_L0_net_5),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_50 (.OUT1(hfn_buf_65_L0_net_50),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_51 (.OUT1(hfn_buf_65_L0_net_51),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_52 (.OUT1(hfn_buf_65_L0_net_52),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_53 (.OUT1(hfn_buf_65_L0_net_53),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_54 (.OUT1(hfn_buf_65_L0_net_54),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_55 (.OUT1(hfn_buf_65_L0_net_55),
    .IN1(hfn_buf_65_L1_net_6));
 BUFF00 hfn_buf_65_L0_56 (.OUT1(hfn_buf_65_L0_net_56),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_57 (.OUT1(hfn_buf_65_L0_net_57),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_58 (.OUT1(hfn_buf_65_L0_net_58),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_59 (.OUT1(hfn_buf_65_L0_net_59),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_6 (.OUT1(hfn_buf_65_L0_net_6),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_60 (.OUT1(hfn_buf_65_L0_net_60),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_61 (.OUT1(hfn_buf_65_L0_net_61),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_62 (.OUT1(hfn_buf_65_L0_net_62),
    .IN1(hfn_buf_65_L1_net_7));
 BUFF00 hfn_buf_65_L0_7 (.OUT1(hfn_buf_65_L0_net_7),
    .IN1(hfn_buf_65_L1_net_0));
 BUFF00 hfn_buf_65_L0_8 (.OUT1(hfn_buf_65_L0_net_8),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L0_9 (.OUT1(hfn_buf_65_L0_net_9),
    .IN1(hfn_buf_65_L1_net_1));
 BUFF00 hfn_buf_65_L1_0 (.OUT1(hfn_buf_65_L1_net_0),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_1 (.OUT1(hfn_buf_65_L1_net_1),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_2 (.OUT1(hfn_buf_65_L1_net_2),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_3 (.OUT1(hfn_buf_65_L1_net_3),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_4 (.OUT1(hfn_buf_65_L1_net_4),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_5 (.OUT1(hfn_buf_65_L1_net_5),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_6 (.OUT1(hfn_buf_65_L1_net_6),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_65_L1_7 (.OUT1(hfn_buf_65_L1_net_7),
    .IN1(core_rst_n_out));
 BUFF00 hfn_buf_66_L0_0 (.OUT1(hfn_buf_66_L0_net_0),
    .IN1(\u_core.buf_rd_data[0] ));
 BUFF00 hfn_buf_66_L0_1 (.OUT1(hfn_buf_66_L0_net_1),
    .IN1(\u_core.buf_rd_data[0] ));
 BUFF00 hfn_buf_67_L0_0 (.OUT1(hfn_buf_67_L0_net_0),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_67_L0_1 (.OUT1(hfn_buf_67_L0_net_1),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_67_L0_2 (.OUT1(hfn_buf_67_L0_net_2),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_67_L0_3 (.OUT1(hfn_buf_67_L0_net_3),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_67_L0_4 (.OUT1(hfn_buf_67_L0_net_4),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_67_L0_5 (.OUT1(hfn_buf_67_L0_net_5),
    .IN1(\u_core.buf_rd_data[16] ));
 BUFF00 hfn_buf_68_L0_0 (.OUT1(hfn_buf_68_L0_net_0),
    .IN1(\u_core.buf_rd_data[1] ));
 BUFF00 hfn_buf_68_L0_1 (.OUT1(hfn_buf_68_L0_net_1),
    .IN1(\u_core.buf_rd_data[1] ));
 BUFF00 hfn_buf_69_L0_0 (.OUT1(hfn_buf_69_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[0] ));
 BUFF00 hfn_buf_69_L0_1 (.OUT1(hfn_buf_69_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[0] ));
 BUFF00 hfn_buf_6_L0_0 (.OUT1(hfn_buf_6_L0_net_0),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_1 (.OUT1(hfn_buf_6_L0_net_1),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_2 (.OUT1(hfn_buf_6_L0_net_2),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_3 (.OUT1(hfn_buf_6_L0_net_3),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_4 (.OUT1(hfn_buf_6_L0_net_4),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_5 (.OUT1(hfn_buf_6_L0_net_5),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_6 (.OUT1(hfn_buf_6_L0_net_6),
    .IN1(_0853_));
 BUFF00 hfn_buf_6_L0_7 (.OUT1(hfn_buf_6_L0_net_7),
    .IN1(_0853_));
 BUFF00 hfn_buf_70_L0_0 (.OUT1(hfn_buf_70_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[10] ));
 BUFF00 hfn_buf_70_L0_1 (.OUT1(hfn_buf_70_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[10] ));
 BUFF00 hfn_buf_71_L0_0 (.OUT1(hfn_buf_71_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[11] ));
 BUFF00 hfn_buf_71_L0_1 (.OUT1(hfn_buf_71_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[11] ));
 BUFF00 hfn_buf_72_L0_0 (.OUT1(hfn_buf_72_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[12] ));
 BUFF00 hfn_buf_72_L0_1 (.OUT1(hfn_buf_72_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[12] ));
 BUFF00 hfn_buf_73_L0_0 (.OUT1(hfn_buf_73_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[13] ));
 BUFF00 hfn_buf_73_L0_1 (.OUT1(hfn_buf_73_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[13] ));
 BUFF00 hfn_buf_74_L0_0 (.OUT1(hfn_buf_74_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[14] ));
 BUFF00 hfn_buf_74_L0_1 (.OUT1(hfn_buf_74_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[14] ));
 BUFF00 hfn_buf_75_L0_0 (.OUT1(hfn_buf_75_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[15] ));
 BUFF00 hfn_buf_75_L0_1 (.OUT1(hfn_buf_75_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[15] ));
 BUFF00 hfn_buf_76_L0_0 (.OUT1(hfn_buf_76_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[16] ));
 BUFF00 hfn_buf_76_L0_1 (.OUT1(hfn_buf_76_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[16] ));
 BUFF00 hfn_buf_77_L0_0 (.OUT1(hfn_buf_77_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[1] ));
 BUFF00 hfn_buf_77_L0_1 (.OUT1(hfn_buf_77_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[1] ));
 BUFF00 hfn_buf_78_L0_0 (.OUT1(hfn_buf_78_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[2] ));
 BUFF00 hfn_buf_78_L0_1 (.OUT1(hfn_buf_78_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[2] ));
 BUFF00 hfn_buf_79_L0_0 (.OUT1(hfn_buf_79_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[3] ));
 BUFF00 hfn_buf_79_L0_1 (.OUT1(hfn_buf_79_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[3] ));
 BUFF00 hfn_buf_7_L0_0 (.OUT1(hfn_buf_7_L0_net_0),
    .IN1(_0855_));
 BUFF00 hfn_buf_7_L0_1 (.OUT1(hfn_buf_7_L0_net_1),
    .IN1(_0855_));
 BUFF00 hfn_buf_7_L0_2 (.OUT1(hfn_buf_7_L0_net_2),
    .IN1(_0855_));
 BUFF00 hfn_buf_7_L0_3 (.OUT1(hfn_buf_7_L0_net_3),
    .IN1(_0855_));
 BUFF00 hfn_buf_7_L0_4 (.OUT1(hfn_buf_7_L0_net_4),
    .IN1(_0855_));
 BUFF00 hfn_buf_7_L0_5 (.OUT1(hfn_buf_7_L0_net_5),
    .IN1(_0855_));
 BUFF00 hfn_buf_80_L0_0 (.OUT1(hfn_buf_80_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[4] ));
 BUFF00 hfn_buf_80_L0_1 (.OUT1(hfn_buf_80_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[4] ));
 BUFF00 hfn_buf_81_L0_0 (.OUT1(hfn_buf_81_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[5] ));
 BUFF00 hfn_buf_81_L0_1 (.OUT1(hfn_buf_81_L0_net_1),
    .IN1(net6));
 BUFF00 hfn_buf_82_L0_0 (.OUT1(hfn_buf_82_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[6] ));
 BUFF00 hfn_buf_82_L0_1 (.OUT1(hfn_buf_82_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[6] ));
 BUFF00 hfn_buf_83_L0_0 (.OUT1(hfn_buf_83_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[7] ));
 BUFF00 hfn_buf_83_L0_1 (.OUT1(hfn_buf_83_L0_net_1),
    .IN1(net9));
 BUFF00 hfn_buf_84_L0_0 (.OUT1(hfn_buf_84_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[8] ));
 BUFF00 hfn_buf_84_L0_1 (.OUT1(hfn_buf_84_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[8] ));
 BUFF00 hfn_buf_85_L0_0 (.OUT1(hfn_buf_85_L0_net_0),
    .IN1(\u_core.mux_buf_wr_data[9] ));
 BUFF00 hfn_buf_85_L0_1 (.OUT1(hfn_buf_85_L0_net_1),
    .IN1(\u_core.mux_buf_wr_data[9] ));
 BUFF00 hfn_buf_86_L0_0 (.OUT1(hfn_buf_86_L0_net_0),
    .IN1(\u_core.rx_raw_valid ));
 BUFF00 hfn_buf_86_L0_1 (.OUT1(hfn_buf_86_L0_net_1),
    .IN1(\u_core.rx_raw_valid ));
 BUFF00 hfn_buf_86_L0_2 (.OUT1(hfn_buf_86_L0_net_2),
    .IN1(\u_core.rx_raw_valid ));
 BUFF00 hfn_buf_86_L0_3 (.OUT1(hfn_buf_86_L0_net_3),
    .IN1(\u_core.rx_raw_valid ));
 BUFF00 hfn_buf_87_L0_0 (.OUT1(hfn_buf_87_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.cyc[0] ));
 BUFF00 hfn_buf_87_L0_1 (.OUT1(hfn_buf_87_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.cyc[0] ));
 BUFF00 hfn_buf_88_L0_0 (.OUT1(hfn_buf_88_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.cyc[1] ));
 BUFF00 hfn_buf_88_L0_1 (.OUT1(hfn_buf_88_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.cyc[1] ));
 BUFF00 hfn_buf_89_L0_0 (.OUT1(hfn_buf_89_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.cyc[2] ));
 BUFF00 hfn_buf_89_L0_1 (.OUT1(hfn_buf_89_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.cyc[2] ));
 BUFF00 hfn_buf_8_L0_0 (.OUT1(hfn_buf_8_L0_net_0),
    .IN1(_0860_));
 BUFF00 hfn_buf_8_L0_1 (.OUT1(hfn_buf_8_L0_net_1),
    .IN1(_0860_));
 BUFF00 hfn_buf_8_L0_2 (.OUT1(hfn_buf_8_L0_net_2),
    .IN1(_0860_));
 BUFF00 hfn_buf_90_L0_0 (.OUT1(hfn_buf_90_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.pred_en ));
 BUFF00 hfn_buf_90_L0_1 (.OUT1(hfn_buf_90_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.pred_en ));
 BUFF00 hfn_buf_90_L0_2 (.OUT1(hfn_buf_90_L0_net_2),
    .IN1(\u_core.u_dsp_sequencer.pred_en ));
 BUFF00 hfn_buf_91_L0_0 (.OUT1(hfn_buf_91_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.state[4] ));
 BUFF00 hfn_buf_91_L0_1 (.OUT1(hfn_buf_91_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.state[4] ));
 BUFF00 hfn_buf_91_L0_2 (.OUT1(hfn_buf_91_L0_net_2),
    .IN1(\u_core.u_dsp_sequencer.state[4] ));
 BUFF00 hfn_buf_91_L0_3 (.OUT1(hfn_buf_91_L0_net_3),
    .IN1(\u_core.u_dsp_sequencer.state[4] ));
 BUFF00 hfn_buf_92_L0_0 (.OUT1(hfn_buf_92_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_valid ));
 BUFF00 hfn_buf_92_L0_1 (.OUT1(hfn_buf_92_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_valid ));
 BUFF00 hfn_buf_92_L0_2 (.OUT1(hfn_buf_92_L0_net_2),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.u1_valid ));
 BUFF00 hfn_buf_93_L0_0 (.OUT1(hfn_buf_93_L0_net_0),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_en ));
 BUFF00 hfn_buf_93_L0_1 (.OUT1(hfn_buf_93_L0_net_1),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_en ));
 BUFF00 hfn_buf_93_L0_2 (.OUT1(hfn_buf_93_L0_net_2),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_en ));
 BUFF00 hfn_buf_93_L0_3 (.OUT1(hfn_buf_93_L0_net_3),
    .IN1(\u_core.u_dsp_sequencer.u_lifting_alu.upd_en ));
 BUFF00 hfn_buf_94_L0_0 (.OUT1(hfn_buf_94_L0_net_0),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_1 (.OUT1(hfn_buf_94_L0_net_1),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_2 (.OUT1(hfn_buf_94_L0_net_2),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_3 (.OUT1(hfn_buf_94_L0_net_3),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_4 (.OUT1(hfn_buf_94_L0_net_4),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_5 (.OUT1(hfn_buf_94_L0_net_5),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_94_L0_6 (.OUT1(hfn_buf_94_L0_net_6),
    .IN1(\u_factory_test.rs1 ));
 BUFF00 hfn_buf_95_L0_0 (.OUT1(hfn_buf_95_L0_net_0),
    .IN1(\u_factory_test.slot[0] ));
 BUFF00 hfn_buf_95_L0_1 (.OUT1(hfn_buf_95_L0_net_1),
    .IN1(\u_factory_test.slot[0] ));
 BUFF00 hfn_buf_9_L0_0 (.OUT1(hfn_buf_9_L0_net_0),
    .IN1(_0861_));
 BUFF00 hfn_buf_9_L0_1 (.OUT1(hfn_buf_9_L0_net_1),
    .IN1(_0861_));
 BUFF00 hfn_buf_9_L0_2 (.OUT1(hfn_buf_9_L0_net_2),
    .IN1(_0861_));
 BUFF00 hfn_buf_9_L0_3 (.OUT1(hfn_buf_9_L0_net_3),
    .IN1(_0861_));
 BUFF00 hold10 (.OUT1(net10),
    .IN1(\u_core.seq_buf_wr_data[10] ));
 BUFF00 hold11 (.OUT1(net11),
    .IN1(_1482_));
 BUFF00 hold12 (.OUT1(net12),
    .IN1(\u_core.seq_buf_wr_data[16] ));
 BUFF00 hold13 (.OUT1(net13),
    .IN1(_1489_));
 BUFF00 hold14 (.OUT1(net14),
    .IN1(\u_core.seq_buf_wr_data[11] ));
 BUFF00 hold15 (.OUT1(net15),
    .IN1(_1483_));
 BUFF00 hold16 (.OUT1(net16),
    .IN1(\u_core.sample_wr_data[13] ));
 BUFF00 hold17 (.OUT1(net17),
    .IN1(\u_core.sample_wr_data[0] ));
 BUFF00 hold4 (.OUT1(net4),
    .IN1(\u_core.seq_buf_wr_data[5] ));
 BUFF00 hold5 (.OUT1(net5),
    .IN1(_1477_));
 BUFF00 hold6 (.OUT1(net6),
    .IN1(\u_core.mux_buf_wr_data[5] ));
 BUFF00 hold7 (.OUT1(net7),
    .IN1(\u_core.seq_buf_wr_data[7] ));
 BUFF00 hold8 (.OUT1(net8),
    .IN1(_1479_));
 BUFF00 hold9 (.OUT1(net9),
    .IN1(\u_core.mux_buf_wr_data[7] ));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][0] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][10] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][11] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][12] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][13] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][14] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][15] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][16] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][1] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][2] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][3] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][4] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][5] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][6] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][7] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][8] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[0].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[0][9] ),
    .C(\u_core.u_frame_buffer.wclk[0] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][0] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][10] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][11] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][12] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][13] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][14] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][15] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][16] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][1] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][2] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][3] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][4] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][5] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][6] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][7] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][8] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[10].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[10][9] ),
    .C(\u_core.u_frame_buffer.wclk[10] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][0] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][10] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][11] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][12] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][13] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][14] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][15] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][16] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][1] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][2] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][3] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][4] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][5] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][6] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][7] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][8] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[11].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[11][9] ),
    .C(\u_core.u_frame_buffer.wclk[11] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][0] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][10] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][11] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][12] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][13] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][14] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][15] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][16] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][1] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][2] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][3] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][4] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][5] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][6] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][7] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][8] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[12].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[12][9] ),
    .C(\u_core.u_frame_buffer.wclk[12] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][0] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][10] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][11] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][12] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][13] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][14] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][15] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][16] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][1] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][2] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][3] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][4] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][5] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][6] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][7] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][8] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[13].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[13][9] ),
    .C(\u_core.u_frame_buffer.wclk[13] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][0] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][10] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][11] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][12] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][13] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][14] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][15] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][16] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][1] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][2] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][3] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][4] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][5] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][6] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][7] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][8] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[14].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[14][9] ),
    .C(\u_core.u_frame_buffer.wclk[14] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][0] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][10] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][11] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][12] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][13] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][14] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][15] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][16] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][1] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][2] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][3] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][4] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][5] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][6] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][7] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][8] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[15].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[15][9] ),
    .C(\u_core.u_frame_buffer.wclk[15] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][0] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][10] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][11] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][12] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][13] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][14] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][15] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][16] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][1] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][2] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][3] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][4] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][5] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][6] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][7] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][8] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[1].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[1][9] ),
    .C(\u_core.u_frame_buffer.wclk[1] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][0] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][10] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][11] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][12] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][13] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][14] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][15] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][16] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][1] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][2] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][3] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][4] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][5] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][6] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][7] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][8] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[2].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[2][9] ),
    .C(\u_core.u_frame_buffer.wclk[2] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][0] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][10] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][11] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][12] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][13] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][14] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][15] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][16] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][1] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_77_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][2] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][3] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][4] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][5] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][6] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][7] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][8] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[3].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[3][9] ),
    .C(\u_core.u_frame_buffer.wclk[3] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][0] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][10] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][11] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][12] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][13] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][14] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][15] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][16] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][1] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][2] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][3] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][4] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][5] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][6] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][7] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][8] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[4].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[4][9] ),
    .C(\u_core.u_frame_buffer.wclk[4] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][0] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][10] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_70_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][11] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_71_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][12] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][13] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][14] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][15] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][16] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][1] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][2] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][3] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][4] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][5] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_81_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][6] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][7] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][8] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[5].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[5][9] ),
    .C(\u_core.u_frame_buffer.wclk[5] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][0] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][10] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][11] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][12] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][13] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][14] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][15] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][16] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][1] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][2] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][3] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][4] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][5] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][6] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][7] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][8] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[6].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[6][9] ),
    .C(\u_core.u_frame_buffer.wclk[6] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][0] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][10] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][11] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][12] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][13] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][14] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][15] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][16] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][1] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][2] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_78_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][3] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][4] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][5] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][6] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_82_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][7] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][8] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[7].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[7][9] ),
    .C(\u_core.u_frame_buffer.wclk[7] ),
    .D(hfn_buf_85_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][0] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_69_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][10] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][11] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][12] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_72_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][13] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_73_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][14] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_74_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][15] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_75_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][16] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_76_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][1] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][2] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][3] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_79_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][4] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_80_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][5] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][6] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][7] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_83_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][8] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_84_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[8].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[8][9] ),
    .C(\u_core.u_frame_buffer.wclk[8] ),
    .D(hfn_buf_85_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[0].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][0] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_69_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[10].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][10] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_70_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[11].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][11] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_71_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[12].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][12] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_72_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[13].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][13] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_73_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[14].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][14] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_74_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[15].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][15] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_75_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[16].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][16] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_76_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[1].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][1] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_77_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[2].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][2] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_78_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[3].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][3] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_79_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[4].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][4] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_80_L0_net_0));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[5].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][5] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_81_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[6].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][6] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_82_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[7].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][7] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_83_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[8].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][8] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_84_L0_net_1));
 LTCH11 \u_core.u_frame_buffer.gen_word[9].gen_bit[9].u_latch  (.Q(\u_core.u_frame_buffer.mem_q[9][9] ),
    .C(\u_core.u_frame_buffer.wclk[9] ),
    .D(hfn_buf_85_L0_net_0));
endmodule
