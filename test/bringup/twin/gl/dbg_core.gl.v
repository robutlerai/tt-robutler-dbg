// gate-level netlist of dbg_core: bus ports, supply pins under USE_POWER_PINS
module dbg_core (
`ifdef USE_POWER_PINS
    VPWR, VGND,
`endif
    uio_oe, uio_out, uo_hb, uo_echo, uo_rep, uo_so, uo_ro, uo_sdo, ui_in, rst_n, clk, ena, rep_uo, rep_ui, rep_rst_n, rep_clk, rep_ena, probe_en, dut_en, ant_gate_en, keeper_en, chain_drv_en, chain_d, chain_sense, comb_sense, load_en, isl_clk, isl_d, isl_ro_en, isl_q, isl_ro16);
`ifdef USE_POWER_PINS
  inout VPWR;
  inout VGND;
`endif
  output [7:0] uio_oe;
  output [7:0] uio_out;
  output uo_hb;
  output uo_echo;
  output [2:0] uo_rep;
  output uo_so;
  output uo_ro;
  output uo_sdo;
  input [7:0] ui_in;
  input rst_n;
  input clk;
  input ena;
  input [2:0] rep_uo;
  output [2:0] rep_ui;
  output rep_rst_n;
  output rep_clk;
  output rep_ena;
  output [14:0] probe_en;
  output [7:0] dut_en;
  output ant_gate_en;
  output keeper_en;
  output chain_drv_en;
  output chain_d;
  input [3:0] chain_sense;
  input [1:0] comb_sense;
  output [3:0] load_en;
  output isl_clk;
  output isl_d;
  output isl_ro_en;
  input isl_q;
  input isl_ro16;
 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire e_div_k_3_ ;
 wire e_div_k_2_ ;
 wire e_div_k_1_ ;
 wire e_div_k_0_ ;
 wire ft_hi;
 wire ft_lo;
 wire e_hb_1__c ;
 wire e_hb_2__c ;
 wire e_hb_3__c ;
 wire e_hb_4__c ;
 wire e_hb_5__c ;
 wire e_hb_6__c ;
 wire e_hb_7__c ;
 wire e_hq_7_ ;
 wire e_hq_6_ ;
 wire e_hq_5_ ;
 wire e_hq_4_ ;
 wire e_hq_3_ ;
 wire e_hq_2_ ;
 wire e_hq_1_ ;
 wire e_hq_0_ ;
 wire e_hqb_7_ ;
 wire e_hqb_6_ ;
 wire e_hqb_5_ ;
 wire e_hqb_4_ ;
 wire e_hqb_3_ ;
 wire e_hqb_2_ ;
 wire e_hqb_1_ ;
 wire e_hqb_0_ ;
 wire e_oe_0__lo ;
 wire e_oe_1__lo ;
 wire e_oe_2__lo ;
 wire e_oe_3__lo ;
 wire e_oe_4__lo ;
 wire e_oe_5__lo ;
 wire e_oe_6__lo ;
 wire e_oe_7__lo ;
 wire e_ro_en_16_ ;
 wire e_ro_en_15_ ;
 wire e_ro_en_14_ ;
 wire e_ro_en_13_ ;
 wire e_ro_en_12_ ;
 wire e_ro_en_11_ ;
 wire e_ro_en_10_ ;
 wire e_ro_en_9_ ;
 wire e_ro_en_8_ ;
 wire e_ro_en_7_ ;
 wire e_ro_en_6_ ;
 wire e_ro_en_5_ ;
 wire e_ro_en_4_ ;
 wire e_ro_en_3_ ;
 wire e_ro_en_2_ ;
 wire e_ro_en_1_ ;
 wire se;
 wire stress_div;
 wire stress_en;
 wire e_u_logic__0000__0_ ;
 wire e_u_logic__0001_ ;
 wire e_u_logic__0002_ ;
 wire e_u_logic__0003_ ;
 wire e_u_logic__0004_ ;
 wire e_u_logic__0005_ ;
 wire e_u_logic__0006_ ;
 wire e_u_logic__0007_ ;
 wire e_u_logic__0008_ ;
 wire e_u_logic__0009_ ;
 wire e_u_logic__0010_ ;
 wire e_u_logic__0011_ ;
 wire e_u_logic__0012_ ;
 wire e_u_logic__0013_ ;
 wire e_u_logic__0014_ ;
 wire e_u_logic__0015_ ;
 wire e_u_logic__0016_ ;
 wire e_u_logic__0017_ ;
 wire e_u_logic__0018_ ;
 wire e_u_logic__0019_ ;
 wire e_u_logic__0020_ ;
 wire e_u_logic__0021_ ;
 wire e_u_logic__0022_ ;
 wire e_u_logic__0023_ ;
 wire e_u_logic__0024_ ;
 wire e_u_logic__0025_ ;
 wire e_u_logic__0026_ ;
 wire e_u_logic__0027_ ;
 wire e_u_logic__0028_ ;
 wire e_u_logic__0029_ ;
 wire e_u_logic__0030_ ;
 wire e_u_logic__0031_ ;
 wire e_u_logic__0032_ ;
 wire e_u_logic__0033_ ;
 wire e_u_logic__0034_ ;
 wire e_u_logic__0035_ ;
 wire e_u_logic__0036_ ;
 wire e_u_logic__0037_ ;
 wire e_u_logic__0038_ ;
 wire e_u_logic__0039_ ;
 wire e_u_logic__0040_ ;
 wire e_u_logic__0041_ ;
 wire e_u_logic__0042_ ;
 wire e_u_logic__0043_ ;
 wire e_u_logic__0044_ ;
 wire e_u_logic__0045_ ;
 wire e_u_logic__0046_ ;
 wire e_u_logic__0047_ ;
 wire e_u_logic__0048_ ;
 wire e_u_logic__0049_ ;
 wire e_u_logic__0050_ ;
 wire e_u_logic__0051_ ;
 wire e_u_logic__0052_ ;
 wire e_u_logic__0053_ ;
 wire e_u_logic__0054_ ;
 wire e_u_logic__0055_ ;
 wire e_u_logic__0056_ ;
 wire e_u_logic__0057_ ;
 wire e_u_logic__0058_ ;
 wire e_u_logic__0059_ ;
 wire e_u_logic__0060_ ;
 wire e_u_logic__0061_ ;
 wire e_u_logic__0062_ ;
 wire e_u_logic__0063_ ;
 wire e_u_logic__0064_ ;
 wire e_u_logic__0065_ ;
 wire e_u_logic__0066_ ;
 wire e_u_logic__0067_ ;
 wire e_u_logic__0068_ ;
 wire e_u_logic__0069_ ;
 wire e_u_logic__0070_ ;
 wire e_u_logic__0071_ ;
 wire e_u_logic__0072_ ;
 wire e_u_logic__0073_ ;
 wire e_u_logic__0074_ ;
 wire e_u_logic__0075_ ;
 wire e_u_logic__0076_ ;
 wire e_u_logic__0077_ ;
 wire e_u_logic__0078_ ;
 wire e_u_logic__0079_ ;
 wire e_u_logic__0080_ ;
 wire e_u_logic__0081_ ;
 wire e_u_logic__0082_ ;
 wire e_u_logic__0083_ ;
 wire e_u_logic__0084_ ;
 wire e_u_logic__0085_ ;
 wire e_u_logic__0086_ ;
 wire e_u_logic__0087_ ;
 wire e_u_logic__0088_ ;
 wire e_u_logic__0089_ ;
 wire e_u_logic__0090_ ;
 wire e_u_logic__0091_ ;
 wire e_u_logic__0092_ ;
 wire e_u_logic__0093_ ;
 wire e_u_logic__0094_ ;
 wire e_u_logic__0095_ ;
 wire e_u_logic__0096_ ;
 wire e_u_logic__0097_ ;
 wire e_u_logic__0098_ ;
 wire e_u_logic__0099_ ;
 wire e_u_logic__0100_ ;
 wire e_u_logic__0101_ ;
 wire e_u_logic__0102_ ;
 wire e_u_logic__0103_ ;
 wire e_u_logic__0104_ ;
 wire e_u_logic__0105_ ;
 wire e_u_logic__0106_ ;
 wire e_u_logic__0107_ ;
 wire e_u_logic__0108_ ;
 wire e_u_logic__0109_ ;
 wire e_u_logic__0110_ ;
 wire e_u_logic__0111_ ;
 wire e_u_logic__0112_ ;
 wire e_u_logic__0113_ ;
 wire e_u_logic__0114_ ;
 wire e_u_logic__0115_ ;
 wire e_u_logic__0116_ ;
 wire e_u_logic__0117_ ;
 wire e_u_logic__0118_ ;
 wire e_u_logic__0119_ ;
 wire e_u_logic__0120_ ;
 wire e_u_logic__0121_ ;
 wire e_u_logic__0122_ ;
 wire e_u_logic__0123_ ;
 wire e_u_logic__0124_ ;
 wire e_u_logic__0125_ ;
 wire e_u_logic__0126_ ;
 wire e_u_logic__0127_ ;
 wire e_u_logic__0128_ ;
 wire e_u_logic__0129_ ;
 wire e_u_logic__0130_ ;
 wire e_u_logic__0131_ ;
 wire e_u_logic__0132_ ;
 wire e_u_logic__0133_ ;
 wire e_u_logic__0134_ ;
 wire e_u_logic__0135_ ;
 wire e_u_logic__0136_ ;
 wire e_u_logic__0137_ ;
 wire e_u_logic__0138_ ;
 wire e_u_logic__0139_ ;
 wire e_u_logic__0140_ ;
 wire e_u_logic__0141_ ;
 wire e_u_logic__0142_ ;
 wire e_u_logic__0143_ ;
 wire e_u_logic__0144_ ;
 wire e_u_logic__0145_ ;
 wire e_u_logic__0146_ ;
 wire e_u_logic__0147_ ;
 wire e_u_logic__0148_ ;
 wire e_u_logic__0149_ ;
 wire e_u_logic__0150_ ;
 wire e_u_logic__0151_ ;
 wire e_u_logic__0152_ ;
 wire e_u_logic__0153_ ;
 wire e_u_logic__0154_ ;
 wire e_u_logic__0155_ ;
 wire e_u_logic__0156_ ;
 wire e_u_logic__0157_ ;
 wire e_u_logic__0158_ ;
 wire e_u_logic__0159_ ;
 wire e_u_logic__0160_ ;
 wire e_u_logic__0161_ ;
 wire e_u_logic__0162_ ;
 wire e_u_logic__0163_ ;
 wire e_u_logic__0164_ ;
 wire e_u_logic__0165_ ;
 wire e_u_logic__0166_ ;
 wire e_u_logic__0167_ ;
 wire e_u_logic__0168_ ;
 wire e_u_logic__0169_ ;
 wire e_u_logic__0170_ ;
 wire e_u_logic__0171_ ;
 wire e_u_logic__0172_ ;
 wire e_u_logic__0173_ ;
 wire e_u_logic__0174_ ;
 wire e_u_logic__0175_ ;
 wire e_u_logic__0176_ ;
 wire e_u_logic__0177_ ;
 wire e_u_logic__0178_ ;
 wire e_u_logic__0179_ ;
 wire e_u_logic__0180_ ;
 wire e_u_logic__0181_ ;
 wire e_u_logic__0182_ ;
 wire e_u_logic__0183_ ;
 wire e_u_logic__0184_ ;
 wire e_u_logic__0185_ ;
 wire e_u_logic__0186_ ;
 wire e_u_logic__0187_ ;
 wire e_u_logic__0188_ ;
 wire e_u_logic__0189_ ;
 wire e_u_logic__0190_ ;
 wire e_u_logic__0191_ ;
 wire e_u_logic__0192_ ;
 wire e_u_logic__0193_ ;
 wire e_u_logic__0194_ ;
 wire e_u_logic__0195_ ;
 wire e_u_logic__0196_ ;
 wire e_u_logic__0197_ ;
 wire e_u_logic__0198_ ;
 wire e_u_logic__0199_ ;
 wire e_u_logic__0200_ ;
 wire e_u_logic__0201_ ;
 wire e_u_logic__0202_ ;
 wire e_u_logic__0203_ ;
 wire e_u_logic__0204_ ;
 wire e_u_logic__0205_ ;
 wire e_u_logic__0206_ ;
 wire e_u_logic__0207_ ;
 wire e_u_logic__0208_ ;
 wire e_u_logic__0209_ ;
 wire e_u_logic__0210_ ;
 wire e_u_logic__0211_ ;
 wire e_u_logic__0212_ ;
 wire e_u_logic__0213_ ;
 wire e_u_logic__0214_ ;
 wire e_u_logic__0215_ ;
 wire e_u_logic__0216_ ;
 wire e_u_logic__0217_ ;
 wire e_u_logic__0218_ ;
 wire e_u_logic__0219_ ;
 wire e_u_logic__0220_ ;
 wire e_u_logic__0221_ ;
 wire e_u_logic__0222_ ;
 wire e_u_logic__0223_ ;
 wire e_u_logic__0224_ ;
 wire e_u_logic__0225_ ;
 wire e_u_logic__0226_ ;
 wire e_u_logic__0227_ ;
 wire e_u_logic__0228_ ;
 wire e_u_logic__0229_ ;
 wire e_u_logic__0230_ ;
 wire e_u_logic__0231_ ;
 wire e_u_logic__0232_ ;
 wire e_u_logic__0233_ ;
 wire e_u_logic__0234_ ;
 wire e_u_logic__0235_ ;
 wire e_u_logic__0236_ ;
 wire e_u_logic__0237_ ;
 wire e_u_logic__0238_ ;
 wire e_u_logic__0239_ ;
 wire e_u_logic__0240_ ;
 wire e_u_logic__0241_ ;
 wire e_u_logic__0242_ ;
 wire e_u_logic__0243_ ;
 wire e_u_logic__0244_ ;
 wire e_u_logic__0245_ ;
 wire e_u_logic__0246_ ;
 wire e_u_logic__0247_ ;
 wire e_u_logic__0248_ ;
 wire e_u_logic__0249_ ;
 wire e_u_logic__0250_ ;
 wire e_u_logic__0251_ ;
 wire e_u_logic__0252_ ;
 wire e_u_logic__0253_ ;
 wire e_u_logic__0254_ ;
 wire e_u_logic__0255_ ;
 wire e_u_logic__0256_ ;
 wire e_u_logic__0257_ ;
 wire e_u_logic__0258_ ;
 wire e_u_logic__0259_ ;
 wire e_u_logic__0260_ ;
 wire e_u_logic__0261_ ;
 wire e_u_logic__0262_ ;
 wire e_u_logic__0263_ ;
 wire e_u_logic__0264_ ;
 wire e_u_logic__0265_ ;
 wire e_u_logic__0266_ ;
 wire e_u_logic__0267_ ;
 wire e_u_logic__0268_ ;
 wire e_u_logic__0269_ ;
 wire e_u_logic__0270_ ;
 wire e_u_logic__0271_ ;
 wire e_u_logic__0272_ ;
 wire e_u_logic__0273_ ;
 wire e_u_logic__0274_ ;
 wire e_u_logic__0275_ ;
 wire e_u_logic__0276_ ;
 wire e_u_logic__0277_ ;
 wire e_u_logic__0278_ ;
 wire e_u_logic__0279_ ;
 wire e_u_logic__0280_ ;
 wire e_u_logic__0281_ ;
 wire e_u_logic__0282_ ;
 wire e_u_logic__0283_ ;
 wire e_u_logic__0284_ ;
 wire e_u_logic__0285_ ;
 wire e_u_logic__0286_ ;
 wire e_u_logic__0287_ ;
 wire e_u_logic__0288_ ;
 wire e_u_logic__0289_ ;
 wire e_u_logic__0290_ ;
 wire e_u_logic__0291_ ;
 wire e_u_logic__0292_ ;
 wire e_u_logic__0293_ ;
 wire e_u_logic__0294_ ;
 wire e_u_logic__0295_ ;
 wire e_u_logic__0296_ ;
 wire e_u_logic__0297_ ;
 wire e_u_logic__0298_ ;
 wire e_u_logic__0299_ ;
 wire e_u_logic__0300_ ;
 wire e_u_logic__0301_ ;
 wire e_u_logic__0302_ ;
 wire e_u_logic__0303_ ;
 wire e_u_logic__0304_ ;
 wire e_u_logic__0305_ ;
 wire e_u_logic__0306_ ;
 wire e_u_logic__0307_ ;
 wire e_u_logic__0308_ ;
 wire e_u_logic__0309_ ;
 wire e_u_logic__0310_ ;
 wire e_u_logic__0311_ ;
 wire e_u_logic__0312_ ;
 wire e_u_logic__0313_ ;
 wire e_u_logic__0314_ ;
 wire e_u_logic__0315_ ;
 wire e_u_logic__0316_ ;
 wire e_u_logic__0317_ ;
 wire e_u_logic__0318_ ;
 wire e_u_logic__0319_ ;
 wire e_u_logic__0320_ ;
 wire e_u_logic__0321_ ;
 wire e_u_logic__0322_ ;
 wire e_u_logic__0323_ ;
 wire e_u_logic__0324_ ;
 wire e_u_logic__0325_ ;
 wire e_u_logic__0326_ ;
 wire e_u_logic__0327_ ;
 wire e_u_logic__0328_ ;
 wire e_u_logic__0329_ ;
 wire e_u_logic__0330_ ;
 wire e_u_logic__0331_ ;
 wire e_u_logic__0332_ ;
 wire e_u_logic__0333_ ;
 wire e_u_logic__0334_ ;
 wire e_u_logic__0335_ ;
 wire e_u_logic__0336_ ;
 wire e_u_logic__0337_ ;
 wire e_u_logic__0338_ ;
 wire e_u_logic__0339_ ;
 wire e_u_logic__0340_ ;
 wire e_u_logic__0341_ ;
 wire e_u_logic__0342_ ;
 wire e_u_logic__0343_ ;
 wire e_u_logic__0344_ ;
 wire e_u_logic__0345_ ;
 wire e_u_logic__0346_ ;
 wire e_u_logic__0347_ ;
 wire e_u_logic__0348_ ;
 wire e_u_logic__0349_ ;
 wire e_u_logic__0350_ ;
 wire e_u_logic__0351_ ;
 wire e_u_logic__0352_ ;
 wire e_u_logic__0353_ ;
 wire e_u_logic__0354_ ;
 wire e_u_logic__0355_ ;
 wire e_u_logic__0356_ ;
 wire e_u_logic__0357_ ;
 wire e_u_logic__0358_ ;
 wire e_u_logic__0359_ ;
 wire e_u_logic__0360_ ;
 wire e_u_logic__0361_ ;
 wire e_u_logic__0362_ ;
 wire e_u_logic__0363_ ;
 wire e_u_logic__0364_ ;
 wire e_u_logic__0365_ ;
 wire e_u_logic__0366_ ;
 wire e_u_logic__0367_ ;
 wire e_u_logic__0368_ ;
 wire e_u_logic__0369_ ;
 wire e_u_logic__0370_ ;
 wire e_u_logic__0371_ ;
 wire e_u_logic__0372_ ;
 wire e_u_logic__0373_ ;
 wire e_u_logic__0374_ ;
 wire e_u_logic__0375_ ;
 wire e_u_logic__0376_ ;
 wire e_u_logic__0377_ ;
 wire e_u_logic__0378_ ;
 wire e_u_logic__0379_ ;
 wire e_u_logic__0380_ ;
 wire e_u_logic__0381_ ;
 wire e_u_logic__0382_ ;
 wire e_u_logic__0383_ ;
 wire e_u_logic__0384_ ;
 wire e_u_logic__0385_ ;
 wire e_u_logic__0386_ ;
 wire e_u_logic__0387_ ;
 wire e_u_logic__0388_ ;
 wire e_u_logic__0389_ ;
 wire e_u_logic__0390_ ;
 wire e_u_logic__0391_ ;
 wire e_u_logic__0392_ ;
 wire e_u_logic__0393_ ;
 wire e_u_logic__0394_ ;
 wire e_u_logic__0395_ ;
 wire e_u_logic__0396_ ;
 wire e_u_logic__0397_ ;
 wire e_u_logic__0398_ ;
 wire e_u_logic__0399_ ;
 wire e_u_logic__0400_ ;
 wire e_u_logic__0401_ ;
 wire e_u_logic__0402_ ;
 wire e_u_logic__0403_ ;
 wire e_u_logic__0404_ ;
 wire e_u_logic__0405_ ;
 wire e_u_logic__0406_ ;
 wire e_u_logic__0407_ ;
 wire e_u_logic__0408_ ;
 wire e_u_logic__0409_ ;
 wire e_u_logic__0410_ ;
 wire e_u_logic__0411_ ;
 wire e_u_logic__0412_ ;
 wire e_u_logic__0413_ ;
 wire e_u_logic__0414_ ;
 wire e_u_logic__0415_ ;
 wire e_u_logic__0416_ ;
 wire e_u_logic__0417_ ;
 wire e_u_logic__0418_ ;
 wire e_u_logic__0419_ ;
 wire e_u_logic__0420_ ;
 wire e_u_logic__0421_ ;
 wire e_u_logic__0422_ ;
 wire e_u_logic__0423_ ;
 wire e_u_logic__0424_ ;
 wire e_u_logic__0425_ ;
 wire e_u_logic__0426_ ;
 wire e_u_logic__0427_ ;
 wire e_u_logic__0428_ ;
 wire e_u_logic__0429_ ;
 wire e_u_logic__0430_ ;
 wire e_u_logic__0431_ ;
 wire e_u_logic__0432_ ;
 wire e_u_logic__0433_ ;
 wire e_u_logic__0434_ ;
 wire e_u_logic__0435_ ;
 wire e_u_logic__0436_ ;
 wire e_u_logic__0437_ ;
 wire e_u_logic__0438_ ;
 wire e_u_logic__0439_ ;
 wire e_u_logic__0440_ ;
 wire e_u_logic__0441_ ;
 wire e_u_logic__0442_ ;
 wire e_u_logic__0443_ ;
 wire e_u_logic__0444_ ;
 wire e_u_logic__0445_ ;
 wire e_u_logic__0446_ ;
 wire e_u_logic__0447_ ;
 wire e_u_logic__0448_ ;
 wire e_u_logic__0449_ ;
 wire e_u_logic__0450_ ;
 wire e_u_logic__0451_ ;
 wire e_u_logic__0452_ ;
 wire e_u_logic__0453_ ;
 wire e_u_logic__0454_ ;
 wire e_u_logic__0455_ ;
 wire e_u_logic__0456_ ;
 wire e_u_logic__0457_ ;
 wire e_u_logic__0458_ ;
 wire e_u_logic__0459_ ;
 wire e_u_logic__0460_ ;
 wire e_u_logic__0461_ ;
 wire e_u_logic__0462_ ;
 wire e_u_logic__0463_ ;
 wire e_u_logic__0464_ ;
 wire e_u_logic__0465_ ;
 wire e_u_logic__0466_ ;
 wire e_u_logic__0467_ ;
 wire e_u_logic__0468_ ;
 wire e_u_logic__0469_ ;
 wire e_u_logic__0470_ ;
 wire e_u_logic__0471_ ;
 wire e_u_logic__0472_ ;
 wire e_u_logic__0473_ ;
 wire e_u_logic__0474_ ;
 wire e_u_logic__0475_ ;
 wire e_u_logic__0476_ ;
 wire e_u_logic__0477_ ;
 wire e_u_logic__0478_ ;
 wire e_u_logic__0479_ ;
 wire e_u_logic__0480_ ;
 wire e_u_logic__0481_ ;
 wire e_u_logic__0482_ ;
 wire e_u_logic__0483_ ;
 wire e_u_logic__0484_ ;
 wire e_u_logic__0485_ ;
 wire e_u_logic__0486_ ;
 wire e_u_logic__0487_ ;
 wire e_u_logic__0488_ ;
 wire e_u_logic__0489_ ;
 wire e_u_logic__0490_ ;
 wire e_u_logic__0491_ ;
 wire e_u_logic__0492_ ;
 wire e_u_logic__0493_ ;
 wire e_u_logic__0494_ ;
 wire e_u_logic__0495_ ;
 wire e_u_logic__0496_ ;
 wire e_u_logic__0497_ ;
 wire e_u_logic__0498_ ;
 wire e_u_logic__0499_ ;
 wire e_u_logic__0500_ ;
 wire e_u_logic__0501_ ;
 wire e_u_logic__0502_ ;
 wire e_u_logic__0503_ ;
 wire e_u_logic__0504_ ;
 wire e_u_logic__0505_ ;
 wire e_u_logic__0506_ ;
 wire e_u_logic__0507_ ;
 wire e_u_logic__0508_ ;
 wire e_u_logic__0509_ ;
 wire e_u_logic__0510_ ;
 wire e_u_logic__0511_ ;
 wire e_u_logic__0512_ ;
 wire e_u_logic__0513_ ;
 wire e_u_logic__0514_ ;
 wire e_u_logic__0515_ ;
 wire e_u_logic__0516_ ;
 wire e_u_logic__0517_ ;
 wire e_u_logic__0518_ ;
 wire e_u_logic__0519_ ;
 wire e_u_logic__0520_ ;
 wire e_u_logic__0521_ ;
 wire e_u_logic__0522_ ;
 wire e_u_logic__0523_ ;
 wire e_u_logic__0524_ ;
 wire e_u_logic__0525_ ;
 wire e_u_logic__0526_ ;
 wire e_u_logic__0527_ ;
 wire e_u_logic__0528_ ;
 wire e_u_logic__0529_ ;
 wire e_u_logic__0530_ ;
 wire e_u_logic__0531_ ;
 wire e_u_logic__0532_ ;
 wire e_u_logic__0533_ ;
 wire e_u_logic__0534_ ;
 wire e_u_logic__0535_ ;
 wire e_u_logic__0536_ ;
 wire e_u_logic__0537_ ;
 wire e_u_logic__0538_ ;
 wire e_u_logic__0539_ ;
 wire e_u_logic__0540_ ;
 wire e_u_logic__0541_ ;
 wire e_u_logic__0542_ ;
 wire e_u_logic__0543_ ;
 wire e_u_logic__0544_ ;
 wire e_u_logic__0545_ ;
 wire e_u_logic__0546_ ;
 wire e_u_logic__0547_ ;
 wire e_u_logic__0548_ ;
 wire e_u_logic__0549_ ;
 wire e_u_logic__0550_ ;
 wire e_u_logic__0551_ ;
 wire e_u_logic__0552_ ;
 wire e_u_logic__0553_ ;
 wire e_u_logic__0554_ ;
 wire e_u_logic__0555_ ;
 wire e_u_logic__0556_ ;
 wire e_u_logic__0557_ ;
 wire e_u_logic__0558_ ;
 wire e_u_logic__0559_ ;
 wire e_u_logic__0560_ ;
 wire e_u_logic__0561_ ;
 wire e_u_logic__0562_ ;
 wire e_u_logic__0563_ ;
 wire e_u_logic__0564_ ;
 wire e_u_logic__0565_ ;
 wire e_u_logic__0566_ ;
 wire e_u_logic__0567_ ;
 wire e_u_logic__0568_ ;
 wire e_u_logic__0569_ ;
 wire e_u_logic__0570_ ;
 wire e_u_logic__0571_ ;
 wire e_u_logic__0572_ ;
 wire e_u_logic__0573_ ;
 wire e_u_logic__0574_ ;
 wire e_u_logic__0575_ ;
 wire e_u_logic__0576_ ;
 wire e_u_logic__0577_ ;
 wire e_u_logic__0578_ ;
 wire e_u_logic__0579_ ;
 wire e_u_logic__0580_ ;
 wire e_u_logic__0581_ ;
 wire e_u_logic__0582_ ;
 wire e_u_logic__0583_ ;
 wire e_u_logic__0584_ ;
 wire e_u_logic__0585_ ;
 wire e_u_logic__0586_ ;
 wire e_u_logic__0587_ ;
 wire e_u_logic__0588_ ;
 wire e_u_logic__0589_ ;
 wire e_u_logic__0590_ ;
 wire e_u_logic__0591_ ;
 wire e_u_logic__0592_ ;
 wire e_u_logic__0593_ ;
 wire e_u_logic__0594_ ;
 wire e_u_logic__0595_ ;
 wire e_u_logic__0596_ ;
 wire e_u_logic__0597_ ;
 wire e_u_logic__0598_ ;
 wire e_u_logic__0599_ ;
 wire e_u_logic__0600_ ;
 wire e_u_logic__0601_ ;
 wire e_u_logic__0602_ ;
 wire e_u_logic__0603_ ;
 wire e_u_logic__0604_ ;
 wire e_u_logic__0605_ ;
 wire e_u_logic__0606_ ;
 wire e_u_logic__0607_ ;
 wire e_u_logic__0608_ ;
 wire e_u_logic__0609_ ;
 wire e_u_logic__0610_ ;
 wire e_u_logic__0611_ ;
 wire e_u_logic__0612_ ;
 wire e_u_logic__0613_ ;
 wire e_u_logic__0614_ ;
 wire e_u_logic__0615_ ;
 wire e_u_logic__0616_ ;
 wire e_u_logic__0617_ ;
 wire e_u_logic__0618_ ;
 wire e_u_logic__0619_ ;
 wire e_u_logic__0620_ ;
 wire e_u_logic__0621_ ;
 wire e_u_logic__0622_ ;
 wire e_u_logic__0623_ ;
 wire e_u_logic__0624_ ;
 wire e_u_logic__0625_ ;
 wire e_u_logic__0626_ ;
 wire e_u_logic__0627_ ;
 wire e_u_logic__0628_ ;
 wire e_u_logic__0629_ ;
 wire e_u_logic__0630_ ;
 wire e_u_logic__0631_ ;
 wire e_u_logic__0632_ ;
 wire e_u_logic__0633_ ;
 wire e_u_logic__0634_ ;
 wire e_u_logic__0635_ ;
 wire e_u_logic__0636_ ;
 wire e_u_logic__0637_ ;
 wire e_u_logic__0638_ ;
 wire e_u_logic__0639_ ;
 wire e_u_logic__0640_ ;
 wire e_u_logic__0641_ ;
 wire e_u_logic__0642_ ;
 wire e_u_logic__0643_ ;
 wire e_u_logic__0644_ ;
 wire e_u_logic__0645_ ;
 wire e_u_logic__0646_ ;
 wire e_u_logic__0647_ ;
 wire e_u_logic__0648_ ;
 wire e_u_logic__0649_ ;
 wire e_u_logic__0650_ ;
 wire e_u_logic__0651_ ;
 wire e_u_logic__0652_ ;
 wire e_u_logic__0653_ ;
 wire e_u_logic__0654_ ;
 wire e_u_logic__0655_ ;
 wire e_u_logic__0656_ ;
 wire e_u_logic__0657_ ;
 wire e_u_logic__0658_ ;
 wire e_u_logic__0659_ ;
 wire e_u_logic__0660_ ;
 wire e_u_logic__0661_ ;
 wire e_u_logic__0662_ ;
 wire e_u_logic__0663_ ;
 wire e_u_logic__0664_ ;
 wire e_u_logic__0665_ ;
 wire e_u_logic__0666_ ;
 wire e_u_logic__0667_ ;
 wire e_u_logic__0668_ ;
 wire e_u_logic__0669_ ;
 wire e_u_logic__0670_ ;
 wire e_u_logic__0671_ ;
 wire e_u_logic__0672_ ;
 wire e_u_logic__0673_ ;
 wire e_u_logic__0674_ ;
 wire e_u_logic__0675_ ;
 wire e_u_logic__0676_ ;
 wire e_u_logic__0677_ ;
 wire e_u_logic__0678_ ;
 wire e_u_logic__0679_ ;
 wire e_u_logic__0680_ ;
 wire e_u_logic__0681_ ;
 wire e_u_logic__0682_ ;
 wire e_u_logic__0683_ ;
 wire e_u_logic__0684_ ;
 wire e_u_logic__0685_ ;
 wire e_u_logic__0686_ ;
 wire e_u_logic__0687_ ;
 wire e_u_logic__0688_ ;
 wire e_u_logic__0689_ ;
 wire e_u_logic__0690_ ;
 wire e_u_logic__0691_ ;
 wire e_u_logic__0692_ ;
 wire e_u_logic__0693_ ;
 wire e_u_logic__0694_ ;
 wire e_u_logic__0695_ ;
 wire e_u_logic__0696_ ;
 wire e_u_logic__0697_ ;
 wire e_u_logic__0698_ ;
 wire e_u_logic__0699_ ;
 wire e_u_logic__0700_ ;
 wire e_u_logic__0701_ ;
 wire e_u_logic__0702_ ;
 wire e_u_logic__0703_ ;
 wire e_u_logic__0704_ ;
 wire e_u_logic__0705_ ;
 wire e_u_logic__0706_ ;
 wire e_u_logic__0707_ ;
 wire e_u_logic__0708_ ;
 wire e_u_logic__0709_ ;
 wire e_u_logic__0710_ ;
 wire e_u_logic__0711_ ;
 wire e_u_logic__0712_ ;
 wire e_u_logic__0713_ ;
 wire e_u_logic__0714_ ;
 wire e_u_logic__0715_ ;
 wire e_u_logic__0716_ ;
 wire e_u_logic__0717_ ;
 wire e_u_logic__0718_ ;
 wire e_u_logic__0719_ ;
 wire e_u_logic__0720_ ;
 wire e_u_logic__0721_ ;
 wire e_u_logic__0722_ ;
 wire e_u_logic__0723_ ;
 wire e_u_logic__0724_ ;
 wire e_u_logic__0725_ ;
 wire e_u_logic__0726_ ;
 wire e_u_logic__0727_ ;
 wire e_u_logic__0728_ ;
 wire e_u_logic__0729_ ;
 wire e_u_logic__0730_ ;
 wire e_u_logic__0731_ ;
 wire e_u_logic__0732_ ;
 wire e_u_logic__0733_ ;
 wire e_u_logic__0734_ ;
 wire e_u_logic__0735_ ;
 wire e_u_logic__0736_ ;
 wire e_u_logic__0737_ ;
 wire e_u_logic__0738_ ;
 wire e_u_logic__0739_ ;
 wire e_u_logic__0740_ ;
 wire e_u_logic__0741_ ;
 wire e_u_logic__0742_ ;
 wire e_u_logic__0743_ ;
 wire e_u_logic__0744_ ;
 wire e_u_logic__0745_ ;
 wire e_u_logic__0746_ ;
 wire e_u_logic__0747_ ;
 wire e_u_logic__0748_ ;
 wire e_u_logic__0749_ ;
 wire e_u_logic__0750_ ;
 wire e_u_logic__0751_ ;
 wire e_u_logic__0752_ ;
 wire e_u_logic__0753_ ;
 wire e_u_logic__0754_ ;
 wire e_u_logic__0755_ ;
 wire e_u_logic__0756_ ;
 wire e_u_logic__0757_ ;
 wire e_u_logic__0758_ ;
 wire e_u_logic__0759_ ;
 wire e_u_logic__0760_ ;
 wire e_u_logic__0761_ ;
 wire e_u_logic__0762_ ;
 wire e_u_logic__0763_ ;
 wire e_u_logic__0764_ ;
 wire e_u_logic__0765_ ;
 wire e_u_logic__0766_ ;
 wire e_u_logic__0767_ ;
 wire e_u_logic__0768_ ;
 wire e_u_logic__0769_ ;
 wire e_u_logic__0770_ ;
 wire e_u_logic__0771_ ;
 wire e_u_logic__0772_ ;
 wire e_u_logic__0773_ ;
 wire e_u_logic__0774_ ;
 wire e_u_logic__0775_ ;
 wire e_u_logic__0776_ ;
 wire e_u_logic__0777_ ;
 wire e_u_logic__0778_ ;
 wire e_u_logic__0779_ ;
 wire e_u_logic__0780_ ;
 wire e_u_logic__0781_ ;
 wire e_u_logic__0782_ ;
 wire e_u_logic__0783_ ;
 wire e_u_logic__0784_ ;
 wire e_u_logic__0785_ ;
 wire e_u_logic__0786_ ;
 wire e_u_logic__0787_ ;
 wire e_u_logic__0788_ ;
 wire e_u_logic__0789_ ;
 wire e_u_logic__0790_ ;
 wire e_u_logic__0791_ ;
 wire e_u_logic__0792_ ;
 wire e_u_logic__0793_ ;
 wire e_u_logic__0794_ ;
 wire e_u_logic__0795_ ;
 wire e_u_logic__0796_ ;
 wire e_u_logic__0797_ ;
 wire e_u_logic__0798_ ;
 wire e_u_logic_addr_6_ ;
 wire e_u_logic_addr_5_ ;
 wire e_u_logic_addr_4_ ;
 wire e_u_logic_addr_3_ ;
 wire e_u_logic_addr_2_ ;
 wire e_u_logic_addr_1_ ;
 wire e_u_logic_addr_0_ ;
 wire e_u_logic_bad ;
 wire e_u_logic_cb_a_1_ ;
 wire e_u_logic_cb_a_0_ ;
 wire e_u_logic_cb_s_1_ ;
 wire e_u_logic_cb_s_0_ ;
 wire e_u_logic_cbusy ;
 wire e_u_logic_cdone ;
 wire e_u_logic_ch_a_3_ ;
 wire e_u_logic_ch_a_2_ ;
 wire e_u_logic_ch_a_1_ ;
 wire e_u_logic_ch_a_0_ ;
 wire e_u_logic_chain_src_1_ ;
 wire e_u_logic_chain_src_0_ ;
 wire e_u_logic_count_15_ ;
 wire e_u_logic_count_14_ ;
 wire e_u_logic_count_13_ ;
 wire e_u_logic_count_12_ ;
 wire e_u_logic_count_11_ ;
 wire e_u_logic_count_10_ ;
 wire e_u_logic_count_9_ ;
 wire e_u_logic_count_8_ ;
 wire e_u_logic_count_7_ ;
 wire e_u_logic_count_6_ ;
 wire e_u_logic_count_5_ ;
 wire e_u_logic_count_4_ ;
 wire e_u_logic_count_3_ ;
 wire e_u_logic_count_2_ ;
 wire e_u_logic_count_1_ ;
 wire e_u_logic_count_0_ ;
 wire e_u_logic_covf ;
 wire e_u_logic_csn ;
 wire e_u_logic_csn_d ;
 wire e_u_logic_gate_15_ ;
 wire e_u_logic_gate_14_ ;
 wire e_u_logic_gate_13_ ;
 wire e_u_logic_gate_12_ ;
 wire e_u_logic_gate_11_ ;
 wire e_u_logic_gate_10_ ;
 wire e_u_logic_gate_9_ ;
 wire e_u_logic_gate_8_ ;
 wire e_u_logic_gate_7_ ;
 wire e_u_logic_gate_6_ ;
 wire e_u_logic_gate_5_ ;
 wire e_u_logic_gate_4_ ;
 wire e_u_logic_gate_3_ ;
 wire e_u_logic_gate_2_ ;
 wire e_u_logic_gate_1_ ;
 wire e_u_logic_gate_0_ ;
 wire e_u_logic_isl_ck ;
 wire e_u_logic_isl_dr ;
 wire e_u_logic_isl_pin ;
 wire e_u_logic_island_en ;
 wire e_u_logic_ld ;
 wire e_u_logic_lfsr_15_ ;
 wire e_u_logic_lfsr_14_ ;
 wire e_u_logic_lfsr_13_ ;
 wire e_u_logic_lfsr_12_ ;
 wire e_u_logic_lfsr_11_ ;
 wire e_u_logic_lfsr_10_ ;
 wire e_u_logic_lfsr_9_ ;
 wire e_u_logic_lfsr_8_ ;
 wire e_u_logic_lfsr_7_ ;
 wire e_u_logic_lfsr_6_ ;
 wire e_u_logic_lfsr_5_ ;
 wire e_u_logic_lfsr_4_ ;
 wire e_u_logic_lfsr_3_ ;
 wire e_u_logic_lfsr_2_ ;
 wire e_u_logic_lfsr_1_ ;
 wire e_u_logic_lfsr_0_ ;
 wire e_u_logic_load_r_3_ ;
 wire e_u_logic_load_r_2_ ;
 wire e_u_logic_load_r_1_ ;
 wire e_u_logic_load_r_0_ ;
 wire e_u_logic_mbusy ;
 wire e_u_logic_misr_15_ ;
 wire e_u_logic_misr_14_ ;
 wire e_u_logic_misr_13_ ;
 wire e_u_logic_misr_12_ ;
 wire e_u_logic_misr_11_ ;
 wire e_u_logic_misr_10_ ;
 wire e_u_logic_misr_9_ ;
 wire e_u_logic_misr_8_ ;
 wire e_u_logic_misr_7_ ;
 wire e_u_logic_misr_6_ ;
 wire e_u_logic_misr_5_ ;
 wire e_u_logic_misr_4_ ;
 wire e_u_logic_misr_3_ ;
 wire e_u_logic_misr_2_ ;
 wire e_u_logic_misr_1_ ;
 wire e_u_logic_misr_0_ ;
 wire e_u_logic_misr_src ;
 wire e_u_logic_mlen_15_ ;
 wire e_u_logic_mlen_14_ ;
 wire e_u_logic_mlen_13_ ;
 wire e_u_logic_mlen_12_ ;
 wire e_u_logic_mlen_11_ ;
 wire e_u_logic_mlen_10_ ;
 wire e_u_logic_mlen_9_ ;
 wire e_u_logic_mlen_8_ ;
 wire e_u_logic_mlen_7_ ;
 wire e_u_logic_mlen_6_ ;
 wire e_u_logic_mlen_5_ ;
 wire e_u_logic_mlen_4_ ;
 wire e_u_logic_mlen_3_ ;
 wire e_u_logic_mlen_2_ ;
 wire e_u_logic_mlen_1_ ;
 wire e_u_logic_mlen_0_ ;
 wire e_u_logic_mode_r_6_ ;
 wire e_u_logic_mode_r_5_ ;
 wire e_u_logic_mode_r_4_ ;
 wire e_u_logic_mode_r_3_ ;
 wire e_u_logic_mode_r_2_ ;
 wire e_u_logic_mode_r_1_ ;
 wire e_u_logic_mode_r_0_ ;
 wire e_u_logic_nbit_4_ ;
 wire e_u_logic_nbit_3_ ;
 wire e_u_logic_nbit_2_ ;
 wire e_u_logic_nbit_1_ ;
 wire e_u_logic_nbit_0_ ;
 wire e_u_logic_pdiv_3_ ;
 wire e_u_logic_pdiv_2_ ;
 wire e_u_logic_pdiv_1_ ;
 wire e_u_logic_pdiv_0_ ;
 wire e_u_logic_probe_r_3_ ;
 wire e_u_logic_probe_r_2_ ;
 wire e_u_logic_probe_r_1_ ;
 wire e_u_logic_probe_r_0_ ;
 wire e_u_logic_ro_sel_4_ ;
 wire e_u_logic_ro_sel_3_ ;
 wire e_u_logic_ro_sel_2_ ;
 wire e_u_logic_ro_sel_1_ ;
 wire e_u_logic_ro_sel_0_ ;
 wire e_u_logic_rst_q_1_ ;
 wire e_u_logic_rst_q_0_ ;
 wire e_u_logic_sck_d ;
 wire e_u_logic_scratch_7_ ;
 wire e_u_logic_scratch_6_ ;
 wire e_u_logic_scratch_5_ ;
 wire e_u_logic_scratch_4_ ;
 wire e_u_logic_scratch_3_ ;
 wire e_u_logic_scratch_2_ ;
 wire e_u_logic_scratch_1_ ;
 wire e_u_logic_scratch_0_ ;
 wire e_u_logic_sdi ;
 wire e_u_logic_sr_23_ ;
 wire e_u_logic_sr_15_ ;
 wire e_u_logic_sr_14_ ;
 wire e_u_logic_sr_13_ ;
 wire e_u_logic_sr_12_ ;
 wire e_u_logic_sr_11_ ;
 wire e_u_logic_sr_10_ ;
 wire e_u_logic_sr_9_ ;
 wire e_u_logic_sr_8_ ;
 wire e_u_logic_sr_7_ ;
 wire e_u_logic_sr_6_ ;
 wire e_u_logic_sr_5_ ;
 wire e_u_logic_sr_4_ ;
 wire e_u_logic_sr_3_ ;
 wire e_u_logic_sr_2_ ;
 wire e_u_logic_sr_1_ ;
 wire e_u_logic_sr_0_ ;
 wire e_u_logic_stress_r ;
 wire e_u_logic_tap_q_2_ ;
 wire e_u_logic_tap_q_1_ ;
 wire e_u_logic_tap_q_0_ ;
 wire e_u_logic_ui_a_3_ ;
 wire e_u_logic_ui_a_2_ ;
 wire e_u_logic_ui_a_1_ ;
 wire e_u_logic_ui_a_0_ ;
 wire e_u_logic_ui_s_0_ ;
 wire e_u_ro_a_3_ ;
 wire e_u_ro_a_2_ ;
 wire e_u_ro_a_1_ ;
 wire e_u_ro_a_0_ ;
 wire e_u_ro_d_11_ ;
 wire e_u_ro_d_10_ ;
 wire e_u_ro_d_9_ ;
 wire e_u_ro_d_8_ ;
 wire e_u_ro_d_7_ ;
 wire e_u_ro_d_6_ ;
 wire e_u_ro_d_5_ ;
 wire e_u_ro_d_4_ ;
 wire e_u_ro_d_3_ ;
 wire e_u_ro_d_2_ ;
 wire e_u_ro_d_1_ ;
 wire e_u_ro_d_0_ ;
 wire e_u_ro_fast ;
 wire e_u_ro_fro_fill_en ;
 wire e_u_ro_fro_fill_n_14_ ;
 wire e_u_ro_fro_fill_n_13_ ;
 wire e_u_ro_fro_fill_n_12_ ;
 wire e_u_ro_fro_fill_n_11_ ;
 wire e_u_ro_fro_fill_n_10_ ;
 wire e_u_ro_fro_fill_n_9_ ;
 wire e_u_ro_fro_fill_n_8_ ;
 wire e_u_ro_fro_fill_n_7_ ;
 wire e_u_ro_fro_fill_n_6_ ;
 wire e_u_ro_fro_fill_n_5_ ;
 wire e_u_ro_fro_fill_n_4_ ;
 wire e_u_ro_fro_fill_n_3_ ;
 wire e_u_ro_fro_fill_n_2_ ;
 wire e_u_ro_fro_fill_n_1_ ;
 wire e_u_ro_fro_fill_n_0_ ;
 wire e_u_ro_fro_fill_tap ;
 wire e_u_ro_fro_none_en ;
 wire e_u_ro_fro_none_n_14_ ;
 wire e_u_ro_fro_none_n_13_ ;
 wire e_u_ro_fro_none_n_12_ ;
 wire e_u_ro_fro_none_n_11_ ;
 wire e_u_ro_fro_none_n_10_ ;
 wire e_u_ro_fro_none_n_9_ ;
 wire e_u_ro_fro_none_n_8_ ;
 wire e_u_ro_fro_none_n_7_ ;
 wire e_u_ro_fro_none_n_6_ ;
 wire e_u_ro_fro_none_n_5_ ;
 wire e_u_ro_fro_none_n_4_ ;
 wire e_u_ro_fro_none_n_3_ ;
 wire e_u_ro_fro_none_n_2_ ;
 wire e_u_ro_fro_none_n_1_ ;
 wire e_u_ro_fro_none_n_0_ ;
 wire e_u_ro_fro_none_tap ;
 wire e_u_ro_hi ;
 wire e_u_ro_lo ;
 wire e_u_ro_p_3_ ;
 wire e_u_ro_p_2_ ;
 wire e_u_ro_p_1_ ;
 wire e_u_ro_p_0_ ;
 wire e_u_ro_pres ;
 wire e_u_ro_pro_1_en ;
 wire e_u_ro_pro_1_hi ;
 wire e_u_ro_pro_1_lo ;
 wire e_u_ro_pro_1_n_15_ ;
 wire e_u_ro_pro_1_n_14_ ;
 wire e_u_ro_pro_1_n_13_ ;
 wire e_u_ro_pro_1_n_12_ ;
 wire e_u_ro_pro_1_n_11_ ;
 wire e_u_ro_pro_1_n_10_ ;
 wire e_u_ro_pro_1_n_9_ ;
 wire e_u_ro_pro_1_n_8_ ;
 wire e_u_ro_pro_1_n_7_ ;
 wire e_u_ro_pro_1_n_6_ ;
 wire e_u_ro_pro_1_n_5_ ;
 wire e_u_ro_pro_1_n_4_ ;
 wire e_u_ro_pro_1_n_3_ ;
 wire e_u_ro_pro_1_n_2_ ;
 wire e_u_ro_pro_1_n_1_ ;
 wire e_u_ro_pro_1_n_0_ ;
 wire e_u_ro_pro_1_tap ;
 wire e_u_ro_pro_2_en ;
 wire e_u_ro_pro_2_hi ;
 wire e_u_ro_pro_2_lo ;
 wire e_u_ro_pro_2_n_14_ ;
 wire e_u_ro_pro_2_n_13_ ;
 wire e_u_ro_pro_2_n_12_ ;
 wire e_u_ro_pro_2_n_11_ ;
 wire e_u_ro_pro_2_n_10_ ;
 wire e_u_ro_pro_2_n_9_ ;
 wire e_u_ro_pro_2_n_8_ ;
 wire e_u_ro_pro_2_n_7_ ;
 wire e_u_ro_pro_2_n_6_ ;
 wire e_u_ro_pro_2_n_5_ ;
 wire e_u_ro_pro_2_n_4_ ;
 wire e_u_ro_pro_2_n_3_ ;
 wire e_u_ro_pro_2_n_2_ ;
 wire e_u_ro_pro_2_n_1_ ;
 wire e_u_ro_pro_2_n_0_ ;
 wire e_u_ro_pro_2_tap ;
 wire e_u_ro_ro_clkinv4_en ;
 wire e_u_ro_ro_clkinv4_n_30_ ;
 wire e_u_ro_ro_clkinv4_n_29_ ;
 wire e_u_ro_ro_clkinv4_n_28_ ;
 wire e_u_ro_ro_clkinv4_n_27_ ;
 wire e_u_ro_ro_clkinv4_n_26_ ;
 wire e_u_ro_ro_clkinv4_n_25_ ;
 wire e_u_ro_ro_clkinv4_n_24_ ;
 wire e_u_ro_ro_clkinv4_n_23_ ;
 wire e_u_ro_ro_clkinv4_n_22_ ;
 wire e_u_ro_ro_clkinv4_n_21_ ;
 wire e_u_ro_ro_clkinv4_n_20_ ;
 wire e_u_ro_ro_clkinv4_n_19_ ;
 wire e_u_ro_ro_clkinv4_n_18_ ;
 wire e_u_ro_ro_clkinv4_n_17_ ;
 wire e_u_ro_ro_clkinv4_n_16_ ;
 wire e_u_ro_ro_clkinv4_n_15_ ;
 wire e_u_ro_ro_clkinv4_n_14_ ;
 wire e_u_ro_ro_clkinv4_n_13_ ;
 wire e_u_ro_ro_clkinv4_n_12_ ;
 wire e_u_ro_ro_clkinv4_n_11_ ;
 wire e_u_ro_ro_clkinv4_n_10_ ;
 wire e_u_ro_ro_clkinv4_n_9_ ;
 wire e_u_ro_ro_clkinv4_n_8_ ;
 wire e_u_ro_ro_clkinv4_n_7_ ;
 wire e_u_ro_ro_clkinv4_n_6_ ;
 wire e_u_ro_ro_clkinv4_n_5_ ;
 wire e_u_ro_ro_clkinv4_n_4_ ;
 wire e_u_ro_ro_clkinv4_n_3_ ;
 wire e_u_ro_ro_clkinv4_n_2_ ;
 wire e_u_ro_ro_clkinv4_n_1_ ;
 wire e_u_ro_ro_clkinv4_n_0_ ;
 wire e_u_ro_ro_clkinv4_tap ;
 wire e_u_ro_ro_inv1_en ;
 wire e_u_ro_ro_inv1_n_30_ ;
 wire e_u_ro_ro_inv1_n_29_ ;
 wire e_u_ro_ro_inv1_n_28_ ;
 wire e_u_ro_ro_inv1_n_27_ ;
 wire e_u_ro_ro_inv1_n_26_ ;
 wire e_u_ro_ro_inv1_n_25_ ;
 wire e_u_ro_ro_inv1_n_24_ ;
 wire e_u_ro_ro_inv1_n_23_ ;
 wire e_u_ro_ro_inv1_n_22_ ;
 wire e_u_ro_ro_inv1_n_21_ ;
 wire e_u_ro_ro_inv1_n_20_ ;
 wire e_u_ro_ro_inv1_n_19_ ;
 wire e_u_ro_ro_inv1_n_18_ ;
 wire e_u_ro_ro_inv1_n_17_ ;
 wire e_u_ro_ro_inv1_n_16_ ;
 wire e_u_ro_ro_inv1_n_15_ ;
 wire e_u_ro_ro_inv1_n_14_ ;
 wire e_u_ro_ro_inv1_n_13_ ;
 wire e_u_ro_ro_inv1_n_12_ ;
 wire e_u_ro_ro_inv1_n_11_ ;
 wire e_u_ro_ro_inv1_n_10_ ;
 wire e_u_ro_ro_inv1_n_9_ ;
 wire e_u_ro_ro_inv1_n_8_ ;
 wire e_u_ro_ro_inv1_n_7_ ;
 wire e_u_ro_ro_inv1_n_6_ ;
 wire e_u_ro_ro_inv1_n_5_ ;
 wire e_u_ro_ro_inv1_n_4_ ;
 wire e_u_ro_ro_inv1_n_3_ ;
 wire e_u_ro_ro_inv1_n_2_ ;
 wire e_u_ro_ro_inv1_n_1_ ;
 wire e_u_ro_ro_inv1_n_0_ ;
 wire e_u_ro_ro_inv1_tap ;
 wire e_u_ro_ro_inv4_en ;
 wire e_u_ro_ro_inv4_n_30_ ;
 wire e_u_ro_ro_inv4_n_29_ ;
 wire e_u_ro_ro_inv4_n_28_ ;
 wire e_u_ro_ro_inv4_n_27_ ;
 wire e_u_ro_ro_inv4_n_26_ ;
 wire e_u_ro_ro_inv4_n_25_ ;
 wire e_u_ro_ro_inv4_n_24_ ;
 wire e_u_ro_ro_inv4_n_23_ ;
 wire e_u_ro_ro_inv4_n_22_ ;
 wire e_u_ro_ro_inv4_n_21_ ;
 wire e_u_ro_ro_inv4_n_20_ ;
 wire e_u_ro_ro_inv4_n_19_ ;
 wire e_u_ro_ro_inv4_n_18_ ;
 wire e_u_ro_ro_inv4_n_17_ ;
 wire e_u_ro_ro_inv4_n_16_ ;
 wire e_u_ro_ro_inv4_n_15_ ;
 wire e_u_ro_ro_inv4_n_14_ ;
 wire e_u_ro_ro_inv4_n_13_ ;
 wire e_u_ro_ro_inv4_n_12_ ;
 wire e_u_ro_ro_inv4_n_11_ ;
 wire e_u_ro_ro_inv4_n_10_ ;
 wire e_u_ro_ro_inv4_n_9_ ;
 wire e_u_ro_ro_inv4_n_8_ ;
 wire e_u_ro_ro_inv4_n_7_ ;
 wire e_u_ro_ro_inv4_n_6_ ;
 wire e_u_ro_ro_inv4_n_5_ ;
 wire e_u_ro_ro_inv4_n_4_ ;
 wire e_u_ro_ro_inv4_n_3_ ;
 wire e_u_ro_ro_inv4_n_2_ ;
 wire e_u_ro_ro_inv4_n_1_ ;
 wire e_u_ro_ro_inv4_n_0_ ;
 wire e_u_ro_ro_inv4_tap ;
 wire e_u_ro_ro_nand2_1_en ;
 wire e_u_ro_ro_nand2_1_hi ;
 wire e_u_ro_ro_nand2_1_lo ;
 wire e_u_ro_ro_nand2_1_n_30_ ;
 wire e_u_ro_ro_nand2_1_n_29_ ;
 wire e_u_ro_ro_nand2_1_n_28_ ;
 wire e_u_ro_ro_nand2_1_n_27_ ;
 wire e_u_ro_ro_nand2_1_n_26_ ;
 wire e_u_ro_ro_nand2_1_n_25_ ;
 wire e_u_ro_ro_nand2_1_n_24_ ;
 wire e_u_ro_ro_nand2_1_n_23_ ;
 wire e_u_ro_ro_nand2_1_n_22_ ;
 wire e_u_ro_ro_nand2_1_n_21_ ;
 wire e_u_ro_ro_nand2_1_n_20_ ;
 wire e_u_ro_ro_nand2_1_n_19_ ;
 wire e_u_ro_ro_nand2_1_n_18_ ;
 wire e_u_ro_ro_nand2_1_n_17_ ;
 wire e_u_ro_ro_nand2_1_n_16_ ;
 wire e_u_ro_ro_nand2_1_n_15_ ;
 wire e_u_ro_ro_nand2_1_n_14_ ;
 wire e_u_ro_ro_nand2_1_n_13_ ;
 wire e_u_ro_ro_nand2_1_n_12_ ;
 wire e_u_ro_ro_nand2_1_n_11_ ;
 wire e_u_ro_ro_nand2_1_n_10_ ;
 wire e_u_ro_ro_nand2_1_n_9_ ;
 wire e_u_ro_ro_nand2_1_n_8_ ;
 wire e_u_ro_ro_nand2_1_n_7_ ;
 wire e_u_ro_ro_nand2_1_n_6_ ;
 wire e_u_ro_ro_nand2_1_n_5_ ;
 wire e_u_ro_ro_nand2_1_n_4_ ;
 wire e_u_ro_ro_nand2_1_n_3_ ;
 wire e_u_ro_ro_nand2_1_n_2_ ;
 wire e_u_ro_ro_nand2_1_n_1_ ;
 wire e_u_ro_ro_nand2_1_n_0_ ;
 wire e_u_ro_ro_nand2_1_tap ;
 wire e_u_ro_ro_nor2_1_en ;
 wire e_u_ro_ro_nor2_1_hi ;
 wire e_u_ro_ro_nor2_1_lo ;
 wire e_u_ro_ro_nor2_1_n_30_ ;
 wire e_u_ro_ro_nor2_1_n_29_ ;
 wire e_u_ro_ro_nor2_1_n_28_ ;
 wire e_u_ro_ro_nor2_1_n_27_ ;
 wire e_u_ro_ro_nor2_1_n_26_ ;
 wire e_u_ro_ro_nor2_1_n_25_ ;
 wire e_u_ro_ro_nor2_1_n_24_ ;
 wire e_u_ro_ro_nor2_1_n_23_ ;
 wire e_u_ro_ro_nor2_1_n_22_ ;
 wire e_u_ro_ro_nor2_1_n_21_ ;
 wire e_u_ro_ro_nor2_1_n_20_ ;
 wire e_u_ro_ro_nor2_1_n_19_ ;
 wire e_u_ro_ro_nor2_1_n_18_ ;
 wire e_u_ro_ro_nor2_1_n_17_ ;
 wire e_u_ro_ro_nor2_1_n_16_ ;
 wire e_u_ro_ro_nor2_1_n_15_ ;
 wire e_u_ro_ro_nor2_1_n_14_ ;
 wire e_u_ro_ro_nor2_1_n_13_ ;
 wire e_u_ro_ro_nor2_1_n_12_ ;
 wire e_u_ro_ro_nor2_1_n_11_ ;
 wire e_u_ro_ro_nor2_1_n_10_ ;
 wire e_u_ro_ro_nor2_1_n_9_ ;
 wire e_u_ro_ro_nor2_1_n_8_ ;
 wire e_u_ro_ro_nor2_1_n_7_ ;
 wire e_u_ro_ro_nor2_1_n_6_ ;
 wire e_u_ro_ro_nor2_1_n_5_ ;
 wire e_u_ro_ro_nor2_1_n_4_ ;
 wire e_u_ro_ro_nor2_1_n_3_ ;
 wire e_u_ro_ro_nor2_1_n_2_ ;
 wire e_u_ro_ro_nor2_1_n_1_ ;
 wire e_u_ro_ro_nor2_1_n_0_ ;
 wire e_u_ro_ro_nor2_1_tap ;
 wire e_u_ro_sd_11_ ;
 wire e_u_ro_sd_10_ ;
 wire e_u_ro_sd_9_ ;
 wire e_u_ro_sd_8_ ;
 wire e_u_ro_sd_7_ ;
 wire e_u_ro_sd_6_ ;
 wire e_u_ro_sd_5_ ;
 wire e_u_ro_sd_4_ ;
 wire e_u_ro_sd_3_ ;
 wire e_u_ro_sd_2_ ;
 wire e_u_ro_sd_1_ ;
 wire e_u_ro_sd_0_ ;
 wire e_u_ro_sro_en ;
 wire e_u_ro_sro_n_14_ ;
 wire e_u_ro_sro_n_13_ ;
 wire e_u_ro_sro_n_12_ ;
 wire e_u_ro_sro_n_11_ ;
 wire e_u_ro_sro_n_10_ ;
 wire e_u_ro_sro_n_9_ ;
 wire e_u_ro_sro_n_8_ ;
 wire e_u_ro_sro_n_7_ ;
 wire e_u_ro_sro_n_6_ ;
 wire e_u_ro_sro_n_5_ ;
 wire e_u_ro_sro_n_4_ ;
 wire e_u_ro_sro_n_3_ ;
 wire e_u_ro_sro_n_2_ ;
 wire e_u_ro_sro_n_1_ ;
 wire e_u_ro_sro_n_0_ ;
 wire e_u_ro_sro_tap ;
 wire e_u_ro_u_div_f_10__c ;
 wire e_u_ro_u_div_f_11__c ;
 wire e_u_ro_u_div_f_1__c ;
 wire e_u_ro_u_div_f_2__c ;
 wire e_u_ro_u_div_f_3__c ;
 wire e_u_ro_u_div_f_4__c ;
 wire e_u_ro_u_div_f_5__c ;
 wire e_u_ro_u_div_f_6__c ;
 wire e_u_ro_u_div_f_7__c ;
 wire e_u_ro_u_div_f_8__c ;
 wire e_u_ro_u_div_f_9__c ;
 wire e_u_ro_u_div_qb_11_ ;
 wire e_u_ro_u_div_qb_10_ ;
 wire e_u_ro_u_div_qb_9_ ;
 wire e_u_ro_u_div_qb_8_ ;
 wire e_u_ro_u_div_qb_7_ ;
 wire e_u_ro_u_div_qb_6_ ;
 wire e_u_ro_u_div_qb_5_ ;
 wire e_u_ro_u_div_qb_4_ ;
 wire e_u_ro_u_div_qb_3_ ;
 wire e_u_ro_u_div_qb_2_ ;
 wire e_u_ro_u_div_qb_1_ ;
 wire e_u_ro_u_div_qb_0_ ;
 wire e_u_ro_u_pre_f_1__c ;
 wire e_u_ro_u_pre_f_2__c ;
 wire e_u_ro_u_pre_f_3__c ;
 wire e_u_ro_u_pre_qb_3_ ;
 wire e_u_ro_u_pre_qb_2_ ;
 wire e_u_ro_u_pre_qb_1_ ;
 wire e_u_ro_u_pre_qb_0_ ;
 wire e_u_ro_u_sdiv_f_10__c ;
 wire e_u_ro_u_sdiv_f_11__c ;
 wire e_u_ro_u_sdiv_f_1__c ;
 wire e_u_ro_u_sdiv_f_2__c ;
 wire e_u_ro_u_sdiv_f_3__c ;
 wire e_u_ro_u_sdiv_f_4__c ;
 wire e_u_ro_u_sdiv_f_5__c ;
 wire e_u_ro_u_sdiv_f_6__c ;
 wire e_u_ro_u_sdiv_f_7__c ;
 wire e_u_ro_u_sdiv_f_8__c ;
 wire e_u_ro_u_sdiv_f_9__c ;
 wire e_u_ro_u_sdiv_qb_11_ ;
 wire e_u_ro_u_sdiv_qb_10_ ;
 wire e_u_ro_u_sdiv_qb_9_ ;
 wire e_u_ro_u_sdiv_qb_8_ ;
 wire e_u_ro_u_sdiv_qb_7_ ;
 wire e_u_ro_u_sdiv_qb_6_ ;
 wire e_u_ro_u_sdiv_qb_5_ ;
 wire e_u_ro_u_sdiv_qb_4_ ;
 wire e_u_ro_u_sdiv_qb_3_ ;
 wire e_u_ro_u_sdiv_qb_2_ ;
 wire e_u_ro_u_sdiv_qb_1_ ;
 wire e_u_ro_u_sdiv_qb_0_ ;
 wire e_u_ro_wro_m1g_en ;
 wire e_u_ro_wro_m1g_n_14_ ;
 wire e_u_ro_wro_m1g_n_13_ ;
 wire e_u_ro_wro_m1g_n_12_ ;
 wire e_u_ro_wro_m1g_n_11_ ;
 wire e_u_ro_wro_m1g_n_10_ ;
 wire e_u_ro_wro_m1g_n_9_ ;
 wire e_u_ro_wro_m1g_n_8_ ;
 wire e_u_ro_wro_m1g_n_7_ ;
 wire e_u_ro_wro_m1g_n_6_ ;
 wire e_u_ro_wro_m1g_n_5_ ;
 wire e_u_ro_wro_m1g_n_4_ ;
 wire e_u_ro_wro_m1g_n_3_ ;
 wire e_u_ro_wro_m1g_n_2_ ;
 wire e_u_ro_wro_m1g_n_1_ ;
 wire e_u_ro_wro_m1g_n_0_ ;
 wire e_u_ro_wro_m1g_tap ;
 wire e_u_ro_wro_m2g_en ;
 wire e_u_ro_wro_m2g_n_14_ ;
 wire e_u_ro_wro_m2g_n_13_ ;
 wire e_u_ro_wro_m2g_n_12_ ;
 wire e_u_ro_wro_m2g_n_11_ ;
 wire e_u_ro_wro_m2g_n_10_ ;
 wire e_u_ro_wro_m2g_n_9_ ;
 wire e_u_ro_wro_m2g_n_8_ ;
 wire e_u_ro_wro_m2g_n_7_ ;
 wire e_u_ro_wro_m2g_n_6_ ;
 wire e_u_ro_wro_m2g_n_5_ ;
 wire e_u_ro_wro_m2g_n_4_ ;
 wire e_u_ro_wro_m2g_n_3_ ;
 wire e_u_ro_wro_m2g_n_2_ ;
 wire e_u_ro_wro_m2g_n_1_ ;
 wire e_u_ro_wro_m2g_n_0_ ;
 wire e_u_ro_wro_m2g_tap ;
 wire e_u_ro_wro_m3g_en ;
 wire e_u_ro_wro_m3g_n_14_ ;
 wire e_u_ro_wro_m3g_n_13_ ;
 wire e_u_ro_wro_m3g_n_12_ ;
 wire e_u_ro_wro_m3g_n_11_ ;
 wire e_u_ro_wro_m3g_n_10_ ;
 wire e_u_ro_wro_m3g_n_9_ ;
 wire e_u_ro_wro_m3g_n_8_ ;
 wire e_u_ro_wro_m3g_n_7_ ;
 wire e_u_ro_wro_m3g_n_6_ ;
 wire e_u_ro_wro_m3g_n_5_ ;
 wire e_u_ro_wro_m3g_n_4_ ;
 wire e_u_ro_wro_m3g_n_3_ ;
 wire e_u_ro_wro_m3g_n_2_ ;
 wire e_u_ro_wro_m3g_n_1_ ;
 wire e_u_ro_wro_m3g_n_0_ ;
 wire e_u_ro_wro_m3g_tap ;
 wire e_u_ro_wro_m4g_en ;
 wire e_u_ro_wro_m4g_n_14_ ;
 wire e_u_ro_wro_m4g_n_13_ ;
 wire e_u_ro_wro_m4g_n_12_ ;
 wire e_u_ro_wro_m4g_n_11_ ;
 wire e_u_ro_wro_m4g_n_10_ ;
 wire e_u_ro_wro_m4g_n_9_ ;
 wire e_u_ro_wro_m4g_n_8_ ;
 wire e_u_ro_wro_m4g_n_7_ ;
 wire e_u_ro_wro_m4g_n_6_ ;
 wire e_u_ro_wro_m4g_n_5_ ;
 wire e_u_ro_wro_m4g_n_4_ ;
 wire e_u_ro_wro_m4g_n_3_ ;
 wire e_u_ro_wro_m4g_n_2_ ;
 wire e_u_ro_wro_m4g_n_1_ ;
 wire e_u_ro_wro_m4g_n_0_ ;
 wire e_u_ro_wro_m4g_tap ;
 wire e_u_ro_wro_ref_en ;
 wire e_u_ro_wro_ref_n_14_ ;
 wire e_u_ro_wro_ref_n_13_ ;
 wire e_u_ro_wro_ref_n_12_ ;
 wire e_u_ro_wro_ref_n_11_ ;
 wire e_u_ro_wro_ref_n_10_ ;
 wire e_u_ro_wro_ref_n_9_ ;
 wire e_u_ro_wro_ref_n_8_ ;
 wire e_u_ro_wro_ref_n_7_ ;
 wire e_u_ro_wro_ref_n_6_ ;
 wire e_u_ro_wro_ref_n_5_ ;
 wire e_u_ro_wro_ref_n_4_ ;
 wire e_u_ro_wro_ref_n_3_ ;
 wire e_u_ro_wro_ref_n_2_ ;
 wire e_u_ro_wro_ref_n_1_ ;
 wire e_u_ro_wro_ref_n_0_ ;
 wire e_u_ro_wro_ref_tap ;
 wire opt_net_0_0;
 wire opt_net_0_1;
 wire opt_net_0_2;
 wire opt_net_0_3;
 wire opt_net_0_4;
 wire opt_net_0_5;
 wire opt_net_0_6;
 wire opt_net_0_7;
 wire opt_net_0_8;
 wire opt_net_0_9;
 wire opt_net_0_10;
 wire opt_net_0_11;
 wire opt_net_0_12;
 wire opt_net_0_13;
 wire opt_net_0_14;
 wire opt_net_0_15;
 wire opt_net_0_16;
 wire opt_net_0_17;
 wire opt_net_0_18;
 wire opt_net_0_19;
 wire opt_net_0_20;
 wire opt_net_0_21;
 wire opt_net_0_22;
 wire opt_net_0_23;
 wire opt_net_0_24;
 wire opt_net_0_25;
 wire opt_net_0_26;
 wire opt_net_0_27;
 wire opt_net_0_28;
 wire opt_net_0_29;
 wire opt_net_0_30;
 wire opt_net_0_31;
 wire cts_clk_net_0;
 wire cts_clk_net_1;
 wire cts_clk_net_2;
 wire cts_clk_net_3;
 wire cts_clk_net_4;
 wire cts_clk_net_5;
 wire cts_clk_net_6;
 wire cts_clk_net_7;
 wire cts_clk_net_8;
 wire cts_clk_net_9;
 wire cts_clk_net_10;
 wire cts_clk_net_11;
 wire cts_clk_net_12;
 wire cts_clk_net_13;
 wire cts_clk_net_14;
 wire cts_clk_net_15;
 wire cts_clk_net_16;
 wire opt_rhold_0_hb_0__u_D_net_0;
 wire opt_rhold_0_hb_0__u_D_net_1;
 wire opt_rhold_0_u_logic__1651__D_net_0;
 wire opt_rhold_0_u_logic__1651__SCD_net_0;
 wire opt_rhold_0_u_logic__1652__D_net_0;
 wire opt_rhold_0_u_logic__1652__SCD_net_0;
 wire opt_rhold_0_u_logic__1653__D_net_0;
 wire opt_rhold_0_u_logic__1653__SCD_net_0;
 wire opt_rhold_0_u_logic__1654__D_net_0;
 wire opt_rhold_0_u_logic__1654__SCD_net_0;
 wire opt_rhold_0_u_logic__1654__SCD_net_1;
 wire opt_rhold_0_u_logic__1655__SCD_net_0;
 wire opt_rhold_0_u_logic__1660__SCD_net_0;
 wire opt_rhold_0_u_logic__1661__SCD_net_0;
 wire opt_rhold_0_u_logic__1665__SCD_net_0;
 wire opt_rhold_0_u_logic__1669__SCD_net_0;
 wire opt_rhold_0_u_logic__1670__SCD_net_0;
 wire opt_rhold_0_u_logic__1672__SCD_net_0;
 wire opt_rhold_0_u_logic__1691__SCD_net_0;
 wire opt_rhold_0_u_logic__1692__SCD_net_0;
 wire opt_rhold_0_u_logic__1697__SCD_net_0;
 wire opt_rhold_0_u_logic__1699__SCD_net_0;
 wire opt_rhold_0_u_logic__1703__SCD_net_0;
 wire opt_rhold_0_u_logic__1705__SCD_net_0;
 wire opt_rhold_0_u_logic__1707__SCD_net_0;
 wire opt_rhold_0_u_logic__1708__SCD_net_0;
 wire opt_rhold_0_u_logic__1710__SCD_net_0;
 wire opt_rhold_0_u_logic__1711__SCD_net_0;
 wire opt_rhold_0_u_logic__1712__SCD_net_0;
 wire opt_rhold_0_u_logic__1713__SCD_net_0;
 wire opt_rhold_0_u_logic__1714__SCD_net_0;
 wire opt_rhold_0_u_logic__1715__SCD_net_0;
 wire opt_rhold_0_u_logic__1716__SCD_net_0;
 wire opt_rhold_0_u_logic__1717__SCD_net_0;
 wire opt_rhold_0_u_logic__1722__SCD_net_0;
 wire opt_rhold_0_u_logic__1723__SCD_net_0;
 wire opt_rhold_0_u_logic__1724__SCD_net_0;
 wire opt_rhold_0_u_logic__1725__SCD_net_0;
 wire opt_rhold_0_u_logic__1730__SCD_net_0;
 wire opt_rhold_0_u_logic__1731__SCD_net_0;
 wire opt_rhold_0_u_logic__1732__SCD_net_0;
 wire opt_rhold_0_u_logic__1735__SCD_net_0;
 wire opt_rhold_0_u_logic__1738__SCD_net_0;
 wire opt_rhold_0_u_logic__1739__SCD_net_0;
 wire opt_rhold_0_u_logic__1740__SCD_net_0;
 wire opt_rhold_0_u_logic__1751__SCD_net_0;
 wire opt_rhold_0_u_logic__1751__SCD_net_1;
 wire opt_rhold_0_u_logic__1753__SCD_net_0;
 wire opt_rhold_0_u_logic__1754__SCD_net_0;
 wire opt_rhold_0_u_logic__1755__SCD_net_0;
 wire opt_rhold_0_u_logic__1756__SCD_net_0;
 wire opt_rhold_0_u_logic__1757__SCD_net_0;
 wire opt_rhold_0_u_logic__1758__SCD_net_0;
 wire opt_rhold_0_u_logic__1761__SCD_net_0;
 wire opt_rhold_0_u_logic__1763__SCD_net_0;
 wire opt_rhold_0_u_logic__1764__SCD_net_0;
 wire opt_rhold_0_u_logic__1765__SCD_net_0;
 wire opt_rhold_0_u_logic__1766__SCD_net_0;
 wire opt_rhold_0_u_logic__1790__SCD_net_0;
 wire opt_rhold_0_u_logic__1792__SCD_net_0;
 wire opt_rhold_0_u_logic__1793__SCD_net_0;
 wire opt_rhold_0_u_logic__1794__SCD_net_0;
 wire opt_rhold_0_u_logic__1795__SCD_net_0;
 wire opt_rhold_0_u_logic__1796__SCD_net_0;
 wire opt_rhold_0_u_logic__1797__SCD_net_0;
 wire opt_rhold_0_u_logic__1799__D_net_0;
 wire opt_rhold_0_u_logic__1799__SCD_net_0;
 wire opt_rhold_0_u_logic__1799__SCD_net_1;
 wire opt_rhold_0_u_logic__1801__SCD_net_0;
 wire opt_rhold_0_u_logic__1801__SCD_net_1;
 wire opt_rhold_0_u_logic__1802__SCD_net_0;
 wire opt_rhold_0_u_logic__1803__SCD_net_0;
 wire opt_rhold_0_u_logic__1803__SCD_net_1;
 wire opt_rhold_0_u_logic__1804__D_net_0;
 wire opt_rhold_0_u_logic__1804__SCD_net_0;
 wire opt_rhold_0_u_logic__1804__SCD_net_1;
 wire opt_rhold_0_u_logic__1805__D_net_0;
 wire opt_rhold_0_u_logic__1805__D_net_1;
 wire opt_rhold_0_u_logic__1805__SCD_net_0;
 wire opt_rhold_0_u_logic__1806__D_net_0;
 wire opt_rhold_0_u_logic__1806__D_net_1;
 wire opt_rhold_0_u_logic__1806__SCD_net_0;
 wire opt_rhold_0_u_logic__1807__D_net_0;
 wire opt_rhold_0_u_logic__1809__SCD_net_0;
 wire opt_rhold_0_u_logic__1809__SCD_net_1;
 wire opt_rhold_0_u_logic__1810__SCD_net_0;
 wire opt_rhold_0_u_logic__1810__SCD_net_1;
 wire opt_rhold_0_u_logic__1811__SCD_net_0;
 wire opt_rhold_0_u_logic__1811__SCD_net_1;
 wire opt_rhold_0_u_logic__1812__D_net_0;
 wire opt_rhold_0_u_logic__1812__SCD_net_0;
 wire opt_rhold_0_u_logic__1812__SCD_net_1;
 wire opt_rhold_0_u_logic__1813__D_net_0;
 wire opt_rhold_0_u_logic__1814__D_net_0;
 wire opt_rhold_0_u_logic__1815__D_net_0;
 wire opt_rhold_0_u_logic__1817__SCD_net_0;
 wire opt_rhold_0_u_logic__1817__SCD_net_1;
 wire opt_rhold_0_u_logic__1818__D_net_0;
 wire opt_rhold_0_u_logic__1818__SCD_net_0;
 wire opt_rhold_0_u_logic__1818__SCD_net_1;
 wire opt_rhold_0_u_logic__1819__D_net_0;
 wire opt_rhold_0_u_logic__1819__SCD_net_0;
 wire opt_rhold_0_u_logic__1820__D_net_0;
 wire opt_rhold_0_u_logic__1820__SCD_net_0;
 wire opt_rhold_0_u_logic__1821__D_net_0;
 wire opt_rhold_0_u_logic__1821__SCD_net_0;
 wire opt_rhold_0_u_logic__1822__SCD_net_0;
 wire opt_rhold_0_u_logic__1823__D_net_0;
 wire opt_rhold_0_u_logic__1823__D_net_1;
 wire opt_rhold_0_u_logic__1823__SCD_net_0;
 wire opt_rhold_0_u_logic__1824__D_net_0;
 wire opt_rhold_0_u_logic__1824__D_net_1;
 wire opt_rhold_0_u_logic__1824__SCD_net_0;
 wire opt_rhold_0_u_logic__1825__SCD_net_0;
 wire opt_rhold_0_u_logic__1825__SCD_net_1;
 wire opt_rhold_0_u_logic__1833__SCD_net_0;
 wire opt_rhold_0_u_logic__1834__SCD_net_0;
 wire opt_rhold_0_u_logic__1836__SCD_net_0;
 wire opt_rhold_0_u_logic__1837__SCD_net_0;
 wire opt_rhold_0_u_logic__1838__SCD_net_0;
 sky130_fd_sc_hd__inv_1 _020_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(_000_),
    .A(e_div_k_3_ ));
 sky130_fd_sc_hd__a21boi_0 _021_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(_001_),
    .A2(e_div_k_3_ ),
    .A1(e_div_k_2_ ),
    .B1_N(e_div_k_0_ ));
 sky130_fd_sc_hd__a21bo_1 _022_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(_002_),
    .A2(e_div_k_3_ ),
    .A1(e_div_k_2_ ),
    .B1_N(e_div_k_0_ ));
 sky130_fd_sc_hd__nand2_1 _023_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_002_),
    .Y(_003_),
    .A(e_u_ro_d_7_ ));
 sky130_fd_sc_hd__a21oi_1 _024_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(_001_),
    .Y(_004_),
    .B1(e_div_k_1_ ),
    .A1(e_u_ro_d_8_ ));
 sky130_fd_sc_hd__nor2b_1 _025_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(_005_),
    .A(e_div_k_0_ ),
    .B_N(e_u_ro_d_9_ ));
 sky130_fd_sc_hd__a21oi_1 _026_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(_001_),
    .B1(_005_),
    .Y(_006_),
    .A1(e_u_ro_d_10_ ));
 sky130_fd_sc_hd__nand2_1 _027_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_002_),
    .Y(_007_),
    .A(e_u_ro_pres ));
 sky130_fd_sc_hd__a21oi_1 _028_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(_001_),
    .Y(_008_),
    .B1(e_div_k_1_ ),
    .A1(e_u_ro_d_0_ ));
 sky130_fd_sc_hd__nand2_1 _029_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_001_),
    .Y(_009_),
    .A(e_u_ro_d_2_ ));
 sky130_fd_sc_hd__nand2_1 _030_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_002_),
    .Y(_010_),
    .A(e_u_ro_d_1_ ));
 sky130_fd_sc_hd__a32oi_1 _031_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(_007_),
    .B2(_008_),
    .A2(_009_),
    .A3(_010_),
    .Y(_011_),
    .A1(e_div_k_1_ ));
 sky130_fd_sc_hd__a221oi_1 _032_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(_000_),
    .A1(_003_),
    .A2(_004_),
    .B1(_006_),
    .Y(_012_),
    .B2(e_div_k_1_ ));
 sky130_fd_sc_hd__a211oi_1 _033_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(_000_),
    .A2(_011_),
    .B1(_012_),
    .Y(_013_),
    .C1(e_div_k_2_ ));
 sky130_fd_sc_hd__nor2_1 _034_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_001_),
    .Y(_014_),
    .A(e_u_ro_d_5_ ));
 sky130_fd_sc_hd__nor2_1 _035_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(_001_),
    .Y(_015_),
    .A(e_u_ro_d_3_ ));
 sky130_fd_sc_hd__o21bai_1 _036_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(_002_),
    .Y(_016_),
    .B1_N(e_div_k_1_ ),
    .A1(e_u_ro_d_4_ ));
 sky130_fd_sc_hd__o21ai_0 _037_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(_002_),
    .Y(_017_),
    .B1(e_div_k_1_ ),
    .A1(e_u_ro_d_6_ ));
 sky130_fd_sc_hd__o221ai_1 _038_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(_000_),
    .B2(_014_),
    .A1(_015_),
    .A2(_016_),
    .B1(_017_),
    .Y(_018_));
 sky130_fd_sc_hd__o21ai_0 _039_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(_000_),
    .B1(_018_),
    .Y(_019_),
    .A2(e_u_ro_d_11_ ));
 sky130_fd_sc_hd__a21oi_1 _040_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(uo_ro),
    .B1(_013_),
    .A2(_019_),
    .A1(e_div_k_2_ ));
 sky130_fd_sc_hd__buf_1 _041_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_wro_m2g_n_0_ ),
    .A(e_u_ro_wro_m2g_tap ));
 sky130_fd_sc_hd__buf_1 _042_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_ro_inv1_n_0_ ),
    .A(e_u_ro_ro_inv1_tap ));
 sky130_fd_sc_hd__buf_1 _043_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_wro_m3g_n_0_ ),
    .A(e_u_ro_wro_m3g_tap ));
 sky130_fd_sc_hd__buf_1 _044_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_ro_inv4_n_0_ ),
    .A(e_u_ro_ro_inv4_tap ));
 sky130_fd_sc_hd__buf_1 _045_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_wro_m4g_n_0_ ),
    .A(e_u_ro_wro_m4g_tap ));
 sky130_fd_sc_hd__buf_1 _046_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_1_n_0_ ),
    .A(e_u_ro_pro_1_tap ));
 sky130_fd_sc_hd__buf_1 _047_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_2_n_0_ ),
    .A(e_u_ro_pro_2_tap ));
 sky130_fd_sc_hd__buf_1 _048_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_sro_n_0_ ),
    .A(e_u_ro_sro_tap ));
 sky130_fd_sc_hd__buf_1 _049_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_fro_fill_n_0_ ),
    .A(e_u_ro_fro_fill_tap ));
 sky130_fd_sc_hd__buf_1 _050_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_ro_nand2_1_n_0_ ),
    .A(e_u_ro_ro_nand2_1_tap ));
 sky130_fd_sc_hd__buf_1 _051_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_fro_none_n_0_ ),
    .A(e_u_ro_fro_none_tap ));
 sky130_fd_sc_hd__buf_1 _052_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_pre_f_1__c ),
    .X(e_u_ro_u_pre_qb_0_ ));
 sky130_fd_sc_hd__buf_1 _053_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_pre_f_2__c ),
    .X(e_u_ro_u_pre_qb_1_ ));
 sky130_fd_sc_hd__buf_1 _054_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_pre_f_3__c ),
    .X(e_u_ro_u_pre_qb_2_ ));
 sky130_fd_sc_hd__buf_1 _055_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_ro_nor2_1_n_0_ ),
    .A(e_u_ro_ro_nor2_1_tap ));
 sky130_fd_sc_hd__buf_1 _056_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_1__c ),
    .X(e_u_ro_u_div_qb_0_ ));
 sky130_fd_sc_hd__buf_1 _057_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_2__c ),
    .X(e_u_ro_u_div_qb_1_ ));
 sky130_fd_sc_hd__buf_1 _058_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_3__c ),
    .X(e_u_ro_u_div_qb_2_ ));
 sky130_fd_sc_hd__buf_1 _059_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_4__c ),
    .X(e_u_ro_u_div_qb_3_ ));
 sky130_fd_sc_hd__buf_1 _060_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_5__c ),
    .X(e_u_ro_u_div_qb_4_ ));
 sky130_fd_sc_hd__buf_1 _061_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_6__c ),
    .X(e_u_ro_u_div_qb_5_ ));
 sky130_fd_sc_hd__buf_1 _062_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_7__c ),
    .X(e_u_ro_u_div_qb_6_ ));
 sky130_fd_sc_hd__buf_1 _063_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_8__c ),
    .X(e_u_ro_u_div_qb_7_ ));
 sky130_fd_sc_hd__buf_1 _064_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_9__c ),
    .X(e_u_ro_u_div_qb_8_ ));
 sky130_fd_sc_hd__buf_1 _065_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_10__c ),
    .X(e_u_ro_u_div_qb_9_ ));
 sky130_fd_sc_hd__buf_1 _066_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_div_f_11__c ),
    .X(e_u_ro_u_div_qb_10_ ));
 sky130_fd_sc_hd__buf_1 _067_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_1__c ),
    .X(e_u_ro_u_sdiv_qb_0_ ));
 sky130_fd_sc_hd__buf_1 _068_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_2__c ),
    .X(e_u_ro_u_sdiv_qb_1_ ));
 sky130_fd_sc_hd__buf_1 _069_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_3__c ),
    .X(e_u_ro_u_sdiv_qb_2_ ));
 sky130_fd_sc_hd__buf_1 _070_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_4__c ),
    .X(e_u_ro_u_sdiv_qb_3_ ));
 sky130_fd_sc_hd__buf_1 _071_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_5__c ),
    .X(e_u_ro_u_sdiv_qb_4_ ));
 sky130_fd_sc_hd__buf_1 _072_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_6__c ),
    .X(e_u_ro_u_sdiv_qb_5_ ));
 sky130_fd_sc_hd__buf_1 _073_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_7__c ),
    .X(e_u_ro_u_sdiv_qb_6_ ));
 sky130_fd_sc_hd__buf_1 _074_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_8__c ),
    .X(e_u_ro_u_sdiv_qb_7_ ));
 sky130_fd_sc_hd__buf_1 _075_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_9__c ),
    .X(e_u_ro_u_sdiv_qb_8_ ));
 sky130_fd_sc_hd__buf_1 _076_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_10__c ),
    .X(e_u_ro_u_sdiv_qb_9_ ));
 sky130_fd_sc_hd__buf_1 _077_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_u_sdiv_f_11__c ),
    .X(e_u_ro_u_sdiv_qb_10_ ));
 sky130_fd_sc_hd__buf_1 _078_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(stress_div),
    .X(e_u_ro_sd_11_ ));
 sky130_fd_sc_hd__buf_1 _079_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_ro_clkinv4_n_0_ ),
    .A(e_u_ro_ro_clkinv4_tap ));
 sky130_fd_sc_hd__buf_1 _080_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_wro_ref_n_0_ ),
    .A(e_u_ro_wro_ref_tap ));
 sky130_fd_sc_hd__buf_1 _081_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_wro_m1g_n_0_ ),
    .A(e_u_ro_wro_m1g_tap ));
 sky130_fd_sc_hd__buf_1 _082_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_1__c ),
    .X(e_hqb_0_ ));
 sky130_fd_sc_hd__buf_1 _083_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_2__c ),
    .X(e_hqb_1_ ));
 sky130_fd_sc_hd__buf_1 _084_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_3__c ),
    .X(e_hqb_2_ ));
 sky130_fd_sc_hd__buf_1 _085_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_4__c ),
    .X(e_hqb_3_ ));
 sky130_fd_sc_hd__buf_1 _086_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_5__c ),
    .X(e_hqb_4_ ));
 sky130_fd_sc_hd__buf_1 _087_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_6__c ),
    .X(e_hqb_5_ ));
 sky130_fd_sc_hd__buf_1 _088_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_7__c ),
    .X(e_hqb_6_ ));
 sky130_fd_sc_hd__buf_1 _089_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(uo_hb),
    .X(e_hq_7_ ));
 sky130_fd_sc_hd__buf_1 _090_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_1_ ),
    .A(e_u_ro_ro_inv1_en ));
 sky130_fd_sc_hd__buf_1 _091_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_2_ ),
    .A(e_u_ro_ro_inv4_en ));
 sky130_fd_sc_hd__buf_1 _092_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_3_ ),
    .A(e_u_ro_ro_nand2_1_en ));
 sky130_fd_sc_hd__buf_1 _093_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_4_ ),
    .A(e_u_ro_ro_nor2_1_en ));
 sky130_fd_sc_hd__buf_1 _094_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_5_ ),
    .A(e_u_ro_ro_clkinv4_en ));
 sky130_fd_sc_hd__buf_1 _095_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_6_ ),
    .A(e_u_ro_wro_ref_en ));
 sky130_fd_sc_hd__buf_1 _096_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_7_ ),
    .A(e_u_ro_wro_m1g_en ));
 sky130_fd_sc_hd__buf_1 _097_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_8_ ),
    .A(e_u_ro_wro_m2g_en ));
 sky130_fd_sc_hd__buf_1 _098_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_9_ ),
    .A(e_u_ro_wro_m3g_en ));
 sky130_fd_sc_hd__buf_1 _099_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_10_ ),
    .A(e_u_ro_wro_m4g_en ));
 sky130_fd_sc_hd__buf_1 _100_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_11_ ),
    .A(e_u_ro_pro_1_en ));
 sky130_fd_sc_hd__buf_1 _101_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_12_ ),
    .A(e_u_ro_pro_2_en ));
 sky130_fd_sc_hd__buf_1 _102_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_14_ ),
    .A(e_u_ro_fro_fill_en ));
 sky130_fd_sc_hd__buf_1 _103_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_ro_en_15_ ),
    .A(e_u_ro_fro_none_en ));
 sky130_fd_sc_hd__buf_1 _104_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(uio_out[7]),
    .A(stress_div));
 sky130_fd_sc_hd__buf_2 e_ft_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_uo[0]),
    .X(uo_rep[0]));
 sky130_fd_sc_hd__buf_2 e_ft_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_uo[1]),
    .X(uo_rep[1]));
 sky130_fd_sc_hd__buf_2 e_ft_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_uo[2]),
    .X(uo_rep[2]));
 sky130_fd_sc_hd__dfxtp_1 e_hb_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_hq_0_ ),
    .CLK(cts_clk_net_9),
    .D(opt_rhold_0_hb_0__u_D_net_1));
 sky130_fd_sc_hd__inv_1 e_hb_0__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_1__c ),
    .A(e_hq_0_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_1__c ),
    .D(e_hb_2__c ),
    .Q(e_hq_1_ ));
 sky130_fd_sc_hd__inv_1 e_hb_1__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_2__c ),
    .A(e_hq_1_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_2__c ),
    .D(e_hb_3__c ),
    .Q(e_hq_2_ ));
 sky130_fd_sc_hd__inv_1 e_hb_2__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_3__c ),
    .A(e_hq_2_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_3__c ),
    .D(e_hb_4__c ),
    .Q(e_hq_3_ ));
 sky130_fd_sc_hd__inv_1 e_hb_3__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_4__c ),
    .A(e_hq_3_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_4__c ),
    .D(e_hb_5__c ),
    .Q(e_hq_4_ ));
 sky130_fd_sc_hd__inv_1 e_hb_4__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_5__c ),
    .A(e_hq_4_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_5__c ),
    .D(e_hb_6__c ),
    .Q(e_hq_5_ ));
 sky130_fd_sc_hd__inv_1 e_hb_5__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_6__c ),
    .A(e_hq_5_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .CLK(e_hb_6__c ),
    .D(e_hb_7__c ),
    .Q(e_hq_6_ ));
 sky130_fd_sc_hd__inv_1 e_hb_6__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_hb_7__c ),
    .A(e_hq_6_ ));
 sky130_fd_sc_hd__dfxtp_1 e_hb_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uo_hb),
    .CLK(e_hb_7__c ),
    .D(e_hqb_7_ ));
 sky130_fd_sc_hd__inv_1 e_hb_7__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(uo_hb),
    .Y(e_hqb_7_ ));
 sky130_fd_sc_hd__conb_1 e_oe_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[0]),
    .LO(e_oe_0__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[1]),
    .LO(e_oe_1__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[2]),
    .LO(e_oe_2__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[3]),
    .LO(e_oe_3__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[4]),
    .LO(e_oe_4__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[5]),
    .LO(e_oe_5__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[6]),
    .LO(e_oe_6__lo ));
 sky130_fd_sc_hd__conb_1 e_oe_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(uio_oe[7]),
    .LO(e_oe_7__lo ));
 sky130_fd_sc_hd__buf_2 u_echo (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[7]),
    .X(uo_echo));
 sky130_fd_sc_hd__and2_2 u_ft_clk (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(rep_clk),
    .B(ft_hi),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__buf_2 u_ft_ena (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(rep_ena),
    .A(ena));
 sky130_fd_sc_hd__buf_2 u_ft_rst (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rst_n),
    .X(rep_rst_n));
 sky130_fd_sc_hd__conb_1 u_ft_tie (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(ft_hi),
    .LO(ft_lo));
 sky130_fd_sc_hd__inv_1 e_u_logic__0799_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0339_ ),
    .A(e_u_logic_lfsr_13_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0800_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0340_ ),
    .A(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0801_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0341_ ),
    .A(e_u_logic_count_7_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0802_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(uo_sdo),
    .Y(e_u_logic__0342_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0803_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0343_ ),
    .A(e_u_logic_bad ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0804_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0344_ ),
    .A(e_u_logic_isl_ck ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0805_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0345_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0806_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0346_ ),
    .A(e_u_logic_sr_13_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0807_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0347_ ),
    .A(e_u_logic_mlen_0_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0808_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0348_ ),
    .A(e_u_logic_mlen_14_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0809_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0349_ ),
    .A(opt_net_0_26));
 sky130_fd_sc_hd__inv_1 e_u_logic__0810_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0350_ ),
    .A(e_u_logic_ld ));
 sky130_fd_sc_hd__inv_1 e_u_logic__0811_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0351_ ),
    .A(e_u_logic_ui_s_0_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0812_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(load_en[2]),
    .B_N(e_u_logic_load_r_2_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0813_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(load_en[1]),
    .B_N(e_u_logic_load_r_1_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0814_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(load_en[0]),
    .B_N(e_u_logic_load_r_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0815_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0352_ ),
    .A(e_u_logic_nbit_4_ ),
    .B(e_u_logic_nbit_3_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__0816_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0353_ ),
    .C(e_u_logic_nbit_2_ ),
    .B(e_u_logic_nbit_1_ ),
    .A(e_u_logic_nbit_0_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0817_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0354_ ),
    .B_N(e_u_logic_csn ),
    .A(e_u_logic_csn_d ));
 sky130_fd_sc_hd__nand3b_1 e_u_logic__0818_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0355_ ),
    .B(e_u_logic_csn ),
    .A_N(e_u_logic_csn_d ),
    .C(e_u_logic_sr_23_ ));
 sky130_fd_sc_hd__nor3_4 e_u_logic__0819_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0352_ ),
    .B(e_u_logic__0353_ ),
    .C(e_u_logic__0355_ ),
    .Y(e_u_logic__0356_ ));
 sky130_fd_sc_hd__or4_1 e_u_logic__0820_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0357_ ),
    .D(e_u_logic_addr_6_ ),
    .C(e_u_logic_addr_5_ ),
    .B(e_u_logic_addr_4_ ),
    .A(e_u_logic_addr_2_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0821_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0358_ ),
    .B(e_u_logic_addr_1_ ),
    .A_N(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0822_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0358_ ),
    .Y(e_u_logic__0359_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0823_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0360_ ),
    .A1(opt_net_0_8),
    .A2(opt_net_0_9),
    .B1(opt_net_0_26));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0824_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0361_ ),
    .A_N(e_u_logic_addr_1_ ),
    .B(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__nor3_4 e_u_logic__0825_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0361_ ),
    .Y(e_u_logic__0362_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__0826_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0363_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_10));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0827_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0364_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_10));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0828_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0365_ ),
    .A(e_u_logic_sr_12_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0829_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0366_ ),
    .A(e_u_logic_sr_13_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0830_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0365_ ),
    .B(e_u_logic__0366_ ),
    .Y(e_u_logic__0367_ ));
 sky130_fd_sc_hd__o21ai_4 e_u_logic__0831_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0001_ ),
    .A1(e_u_logic__0360_ ),
    .A2(e_u_logic__0367_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0832_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .B_N(uo_ro),
    .Y(e_u_logic__0000__0_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0833_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(stress_en),
    .B_N(e_u_logic_stress_r ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0834_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(keeper_en),
    .B_N(e_u_logic_mode_r_5_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0835_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(chain_drv_en),
    .B_N(e_u_logic_mode_r_6_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0836_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(ant_gate_en),
    .B_N(e_u_logic_mode_r_4_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0837_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[5]),
    .Y(load_en[3]),
    .B_N(e_u_logic_load_r_3_ ));
 sky130_fd_sc_hd__nor3b_1 e_u_logic__0838_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C_N(ui_in[6]),
    .B(ui_in[5]),
    .Y(isl_clk),
    .A(e_u_logic__0344_ ));
 sky130_fd_sc_hd__and3b_1 e_u_logic__0839_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[6]),
    .A_N(ui_in[5]),
    .X(isl_d),
    .C(e_u_logic_isl_dr ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0840_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0368_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A(e_u_logic_ro_sel_2_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__0841_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0368_ ),
    .Y(e_u_logic__0369_ ),
    .C(e_u_logic_isl_pin ),
    .B(e_u_logic_island_en ),
    .A(e_u_logic_ro_sel_4_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__0842_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(ui_in[5]),
    .Y(e_ro_en_16_ ),
    .D(e_u_logic__0369_ ),
    .B(e_u_logic_ro_sel_1_ ),
    .A(e_u_logic_ro_sel_0_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__0843_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(ui_in[6]),
    .X(isl_ro_en),
    .B(e_ro_en_16_ ));
 sky130_fd_sc_hd__or2_0 e_u_logic__0844_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(uio_out[4]),
    .A(e_u_logic_cb_s_1_ ),
    .B(e_u_logic_cb_s_0_ ));
 sky130_fd_sc_hd__or4b_1 e_u_logic__0845_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(ui_in[5]),
    .X(e_u_logic__0370_ ),
    .A(e_u_logic_ro_sel_4_ ),
    .B(e_u_logic_ro_sel_1_ ),
    .D_N(e_u_logic_ro_sel_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0846_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0370_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A(e_u_logic_ro_sel_2_ ),
    .Y(e_u_ro_ro_inv1_en ));
 sky130_fd_sc_hd__or4b_1 e_u_logic__0847_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(ui_in[5]),
    .X(e_u_logic__0371_ ),
    .A(e_u_logic_ro_sel_4_ ),
    .D_N(e_u_logic_ro_sel_1_ ),
    .B(e_u_logic_ro_sel_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0848_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0371_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A(e_u_logic_ro_sel_2_ ),
    .Y(e_u_ro_ro_inv4_en ));
 sky130_fd_sc_hd__nand4bb_1 e_u_logic__0849_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B_N(ui_in[5]),
    .Y(e_u_logic__0372_ ),
    .A_N(e_u_logic_ro_sel_4_ ),
    .C(e_u_logic_ro_sel_1_ ),
    .D(e_u_logic_ro_sel_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0850_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0372_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A(e_u_logic_ro_sel_2_ ),
    .Y(e_u_ro_ro_nand2_1_en ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0851_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0373_ ),
    .A_N(e_u_logic_ro_sel_3_ ),
    .B(e_u_logic_ro_sel_2_ ));
 sky130_fd_sc_hd__or4_1 e_u_logic__0852_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(ui_in[5]),
    .X(e_u_logic__0374_ ),
    .A(e_u_logic_ro_sel_4_ ),
    .C(e_u_logic_ro_sel_1_ ),
    .B(e_u_logic_ro_sel_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0853_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0373_ ),
    .B(e_u_logic__0374_ ),
    .Y(e_u_ro_ro_nor2_1_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0854_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0370_ ),
    .B(e_u_logic__0373_ ),
    .Y(e_u_ro_ro_clkinv4_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0855_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0371_ ),
    .B(e_u_logic__0373_ ),
    .Y(e_u_ro_wro_ref_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0856_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0372_ ),
    .B(e_u_logic__0373_ ),
    .Y(e_u_ro_wro_m1g_en ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0857_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0375_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A_N(e_u_logic_ro_sel_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0858_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0374_ ),
    .B(e_u_logic__0375_ ),
    .Y(e_u_ro_wro_m2g_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0859_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0370_ ),
    .B(e_u_logic__0375_ ),
    .Y(e_u_ro_wro_m3g_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0860_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0371_ ),
    .B(e_u_logic__0375_ ),
    .Y(e_u_ro_wro_m4g_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0861_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0372_ ),
    .B(e_u_logic__0375_ ),
    .Y(e_u_ro_pro_1_en ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0862_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0376_ ),
    .B(e_u_logic_ro_sel_3_ ),
    .A(e_u_logic_ro_sel_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0863_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0374_ ),
    .B(e_u_logic__0376_ ),
    .Y(e_u_ro_pro_2_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0864_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_ro_en_13_ ),
    .A(e_u_logic__0370_ ),
    .B(e_u_logic__0376_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0865_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0371_ ),
    .B(e_u_logic__0376_ ),
    .Y(e_u_ro_fro_fill_en ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0866_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0372_ ),
    .B(e_u_logic__0376_ ),
    .Y(e_u_ro_fro_none_en ));
 sky130_fd_sc_hd__or3b_1 e_u_logic__0867_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[5]),
    .X(e_u_logic__0377_ ),
    .A(e_u_logic_probe_r_1_ ),
    .C_N(e_u_logic_probe_r_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0868_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[0]),
    .C(e_u_logic__0377_ ),
    .B(e_u_logic_probe_r_3_ ),
    .A(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0869_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[5]),
    .Y(e_u_logic__0378_ ),
    .A(e_u_logic_probe_r_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0870_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0378_ ),
    .Y(e_u_logic__0379_ ),
    .A(e_u_logic_probe_r_1_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0871_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[1]),
    .C(e_u_logic__0379_ ),
    .B(e_u_logic_probe_r_3_ ),
    .A(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__nand3b_1 e_u_logic__0872_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A_N(ui_in[5]),
    .Y(e_u_logic__0380_ ),
    .B(e_u_logic_probe_r_1_ ),
    .C(e_u_logic_probe_r_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0873_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[2]),
    .C(e_u_logic__0380_ ),
    .B(e_u_logic_probe_r_3_ ),
    .A(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0874_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0381_ ),
    .A_N(e_u_logic_probe_r_3_ ),
    .B(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__0875_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(ui_in[5]),
    .X(e_u_logic__0382_ ),
    .B(e_u_logic_probe_r_1_ ),
    .A(e_u_logic_probe_r_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0876_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[3]),
    .A(e_u_logic__0381_ ),
    .B(e_u_logic__0382_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0877_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[4]),
    .A(e_u_logic__0377_ ),
    .B(e_u_logic__0381_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0878_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[5]),
    .A(e_u_logic__0379_ ),
    .B(e_u_logic__0381_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0879_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[6]),
    .A(e_u_logic__0380_ ),
    .B(e_u_logic__0381_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0880_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0383_ ),
    .B(e_u_logic_probe_r_3_ ),
    .A_N(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0881_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[7]),
    .A(e_u_logic__0382_ ),
    .B(e_u_logic__0383_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0882_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[8]),
    .A(e_u_logic__0377_ ),
    .B(e_u_logic__0383_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0883_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[9]),
    .A(e_u_logic__0379_ ),
    .B(e_u_logic__0383_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0884_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[10]),
    .A(e_u_logic__0380_ ),
    .B(e_u_logic__0383_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0885_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0384_ ),
    .B(e_u_logic_probe_r_3_ ),
    .A(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0886_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[11]),
    .A(e_u_logic__0382_ ),
    .B(e_u_logic__0384_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0887_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[12]),
    .A(e_u_logic__0377_ ),
    .B(e_u_logic__0384_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0888_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[13]),
    .A(e_u_logic__0379_ ),
    .B(e_u_logic__0384_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0889_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(probe_en[14]),
    .A(e_u_logic__0380_ ),
    .B(e_u_logic__0384_ ));
 sky130_fd_sc_hd__or3b_1 e_u_logic__0890_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[5]),
    .X(e_u_logic__0385_ ),
    .A(e_u_logic_mode_r_1_ ),
    .C_N(e_u_logic_mode_r_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0891_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[0]),
    .C(e_u_logic__0385_ ),
    .B(e_u_logic_mode_r_3_ ),
    .A(e_u_logic_mode_r_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0892_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[5]),
    .Y(e_u_logic__0386_ ),
    .A(e_u_logic_mode_r_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0893_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0386_ ),
    .Y(e_u_logic__0387_ ),
    .A(e_u_logic_mode_r_1_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0894_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[1]),
    .C(e_u_logic__0387_ ),
    .B(e_u_logic_mode_r_3_ ),
    .A(e_u_logic_mode_r_2_ ));
 sky130_fd_sc_hd__nand3b_1 e_u_logic__0895_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A_N(ui_in[5]),
    .Y(e_u_logic__0388_ ),
    .B(e_u_logic_mode_r_1_ ),
    .C(e_u_logic_mode_r_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__0896_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[2]),
    .C(e_u_logic__0388_ ),
    .B(e_u_logic_mode_r_3_ ),
    .A(e_u_logic_mode_r_2_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__0897_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0389_ ),
    .A_N(e_u_logic_mode_r_3_ ),
    .B(e_u_logic_mode_r_2_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__0898_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(ui_in[5]),
    .Y(dut_en[3]),
    .D(e_u_logic__0389_ ),
    .B(e_u_logic_mode_r_1_ ),
    .A(e_u_logic_mode_r_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0899_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[4]),
    .A(e_u_logic__0385_ ),
    .B(e_u_logic__0389_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0900_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[5]),
    .A(e_u_logic__0387_ ),
    .B(e_u_logic__0389_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0901_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[6]),
    .A(e_u_logic__0388_ ),
    .B(e_u_logic__0389_ ));
 sky130_fd_sc_hd__nor4bb_1 e_u_logic__0902_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(dut_en[7]),
    .D_N(e_u_logic__0386_ ),
    .C_N(e_u_logic_mode_r_3_ ),
    .B(e_u_logic_mode_r_2_ ),
    .A(e_u_logic_mode_r_1_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0903_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0390_ ),
    .A(e_u_logic_sr_15_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__inv_1 e_u_logic__0904_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0390_ ),
    .Y(e_u_logic__0391_ ));
 sky130_fd_sc_hd__or4b_1 e_u_logic__0905_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0392_ ),
    .C(e_u_logic_addr_6_ ),
    .B(e_u_logic_addr_5_ ),
    .A(e_u_logic_addr_4_ ),
    .D_N(e_u_logic_addr_2_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__0906_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0392_ ),
    .Y(e_u_logic__0393_ ),
    .C(e_u_logic_addr_3_ ),
    .B(e_u_logic_addr_1_ ),
    .A(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0907_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0394_ ),
    .A1(opt_net_0_8),
    .A2(opt_net_0_12),
    .B1(opt_net_0_27));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0908_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0394_ ),
    .Y(e_u_logic__0395_ ),
    .A1(e_u_logic_sr_15_ ),
    .A2(opt_net_0_11));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0909_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0396_ ),
    .B_N(e_u_logic_sr_0_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0910_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0397_ ),
    .B(e_u_logic_lfsr_15_ ),
    .A(e_u_logic_lfsr_13_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0911_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0398_ ),
    .B(e_u_logic_lfsr_12_ ),
    .A(e_u_logic_lfsr_10_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0912_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0397_ ),
    .B(e_u_logic__0398_ ),
    .Y(e_u_logic__0399_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0913_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0396_ ),
    .A2(e_u_logic__0399_ ),
    .Y(e_u_logic__0400_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__0914_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0401_ ),
    .A1(e_u_logic_lfsr_0_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0915_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0002_ ),
    .A2(e_u_logic__0400_ ),
    .B1(e_u_logic__0401_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_4 e_u_logic__0916_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0390_ ),
    .Y(e_u_logic__0402_ ),
    .A(opt_net_0_29));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0917_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0403_ ),
    .B_N(e_u_logic_misr_14_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0918_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0404_ ),
    .B(e_u_logic_lfsr_13_ ),
    .A(e_u_logic_lfsr_6_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0919_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0404_ ),
    .X(e_u_logic__0405_ ),
    .A(e_u_logic_misr_13_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0920_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0406_ ),
    .B(e_u_logic_lfsr_14_ ),
    .A(e_u_logic_lfsr_12_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0921_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0405_ ),
    .B(e_u_logic__0406_ ),
    .Y(e_u_logic__0407_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0922_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0403_ ),
    .A2(e_u_logic__0407_ ),
    .Y(e_u_logic__0408_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0923_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0003_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0408_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0924_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0409_ ),
    .B_N(e_u_logic_misr_13_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0925_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0410_ ),
    .B(e_u_logic_lfsr_12_ ),
    .A(e_u_logic_lfsr_5_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0926_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0410_ ),
    .X(e_u_logic__0411_ ),
    .A(e_u_logic_misr_12_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0927_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0412_ ),
    .B(e_u_logic_lfsr_13_ ),
    .A(e_u_logic_lfsr_11_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0928_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0411_ ),
    .B(e_u_logic__0412_ ),
    .Y(e_u_logic__0413_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0929_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0409_ ),
    .A2(e_u_logic__0413_ ),
    .Y(e_u_logic__0414_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0930_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0004_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0414_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0931_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0415_ ),
    .B_N(e_u_logic_misr_12_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0932_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0416_ ),
    .B(e_u_logic_lfsr_11_ ),
    .A(e_u_logic_lfsr_4_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0933_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0416_ ),
    .Y(e_u_logic__0417_ ),
    .A(e_u_logic_misr_11_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0934_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0398_ ),
    .B(e_u_logic__0417_ ),
    .Y(e_u_logic__0418_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0935_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0415_ ),
    .A2(e_u_logic__0418_ ),
    .Y(e_u_logic__0419_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0936_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0005_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0419_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0937_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0420_ ),
    .B_N(e_u_logic_misr_11_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0938_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0421_ ),
    .B(e_u_logic_lfsr_10_ ),
    .A(e_u_logic_lfsr_3_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0939_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0421_ ),
    .X(e_u_logic__0422_ ),
    .A(e_u_logic_misr_10_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0940_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0423_ ),
    .B(e_u_logic_lfsr_11_ ),
    .A(e_u_logic_lfsr_9_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0941_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0422_ ),
    .B(e_u_logic__0423_ ),
    .Y(e_u_logic__0424_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0942_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0420_ ),
    .A2(e_u_logic__0424_ ),
    .Y(e_u_logic__0425_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0943_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0006_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0425_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0944_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0426_ ),
    .B_N(e_u_logic_misr_10_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0945_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0427_ ),
    .B(e_u_logic_lfsr_9_ ),
    .A(e_u_logic_lfsr_2_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0946_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0427_ ),
    .X(e_u_logic__0428_ ),
    .A(e_u_logic_misr_9_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0947_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0429_ ),
    .B(e_u_logic_lfsr_10_ ),
    .A(e_u_logic_lfsr_8_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0948_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0428_ ),
    .B(e_u_logic__0429_ ),
    .Y(e_u_logic__0430_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0949_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0426_ ),
    .A2(e_u_logic__0430_ ),
    .Y(e_u_logic__0431_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0950_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0007_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0431_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0951_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0432_ ),
    .B_N(e_u_logic_misr_9_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0952_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0433_ ),
    .B(e_u_logic_lfsr_8_ ),
    .A(e_u_logic_lfsr_1_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0953_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0433_ ),
    .X(e_u_logic__0434_ ),
    .A(e_u_logic_misr_8_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0954_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0435_ ),
    .B(e_u_logic_lfsr_9_ ),
    .A(e_u_logic_lfsr_7_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0955_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0434_ ),
    .B(e_u_logic__0435_ ),
    .Y(e_u_logic__0436_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0956_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0432_ ),
    .A2(e_u_logic__0436_ ),
    .Y(e_u_logic__0437_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0957_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0008_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0437_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0958_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0438_ ),
    .B_N(e_u_logic_misr_8_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0959_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0439_ ),
    .A(e_u_logic_lfsr_7_ ),
    .B(e_u_logic_lfsr_0_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0960_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0439_ ),
    .X(e_u_logic__0440_ ),
    .A(e_u_logic_misr_7_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0961_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0441_ ),
    .B(e_u_logic_lfsr_8_ ),
    .A(e_u_logic_lfsr_6_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0962_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0440_ ),
    .B(e_u_logic__0441_ ),
    .Y(e_u_logic__0442_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0963_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0438_ ),
    .A2(e_u_logic__0442_ ),
    .Y(e_u_logic__0443_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0964_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0009_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0443_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0965_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0444_ ),
    .B_N(e_u_logic_misr_7_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0966_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0445_ ),
    .B(e_u_logic_lfsr_15_ ),
    .A(e_u_logic_lfsr_6_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0967_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0445_ ),
    .X(e_u_logic__0446_ ),
    .A(e_u_logic_misr_6_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0968_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0447_ ),
    .B(e_u_logic_lfsr_7_ ),
    .A(e_u_logic_lfsr_5_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0969_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0446_ ),
    .B(e_u_logic__0447_ ),
    .Y(e_u_logic__0448_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0970_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0444_ ),
    .A2(e_u_logic__0448_ ),
    .Y(e_u_logic__0449_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0971_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0010_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0449_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0972_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0450_ ),
    .B_N(e_u_logic_misr_6_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0973_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0451_ ),
    .B(e_u_logic_lfsr_14_ ),
    .A(e_u_logic_lfsr_5_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0974_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0451_ ),
    .X(e_u_logic__0452_ ),
    .A(e_u_logic_lfsr_6_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0975_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0453_ ),
    .A(e_u_logic_lfsr_4_ ),
    .B(e_u_logic_misr_5_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0976_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0452_ ),
    .B(e_u_logic__0453_ ),
    .Y(e_u_logic__0454_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0977_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0450_ ),
    .A2(e_u_logic__0454_ ),
    .Y(e_u_logic__0455_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0978_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0011_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0455_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0979_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0456_ ),
    .B_N(e_u_logic_misr_5_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0980_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0457_ ),
    .B(e_u_logic_lfsr_13_ ),
    .A(e_u_logic_lfsr_4_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0981_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0457_ ),
    .X(e_u_logic__0458_ ),
    .A(e_u_logic_misr_4_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0982_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0459_ ),
    .B(e_u_logic_lfsr_5_ ),
    .A(e_u_logic_lfsr_3_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0983_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0458_ ),
    .B(e_u_logic__0459_ ),
    .Y(e_u_logic__0460_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0984_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0456_ ),
    .A2(e_u_logic__0460_ ),
    .Y(e_u_logic__0461_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0985_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0012_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0461_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0986_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0462_ ),
    .B_N(e_u_logic_misr_4_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0987_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0463_ ),
    .B(e_u_logic_lfsr_12_ ),
    .A(e_u_logic_lfsr_3_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0988_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0463_ ),
    .X(e_u_logic__0464_ ),
    .A(e_u_logic_misr_3_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0989_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0465_ ),
    .B(e_u_logic_lfsr_4_ ),
    .A(e_u_logic_lfsr_2_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0990_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0464_ ),
    .B(e_u_logic__0465_ ),
    .Y(e_u_logic__0466_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0991_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0462_ ),
    .A2(e_u_logic__0466_ ),
    .Y(e_u_logic__0467_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0992_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0013_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0467_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__0993_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0468_ ),
    .B_N(e_u_logic_misr_3_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__0994_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0469_ ),
    .B(e_u_logic_lfsr_11_ ),
    .A(e_u_logic_lfsr_2_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0995_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0469_ ),
    .X(e_u_logic__0470_ ),
    .A(e_u_logic_lfsr_1_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__0996_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0471_ ),
    .A(e_u_logic_lfsr_3_ ),
    .B(e_u_logic_misr_2_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__0997_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0470_ ),
    .B(e_u_logic__0471_ ),
    .Y(e_u_logic__0472_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__0998_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0468_ ),
    .A2(e_u_logic__0472_ ),
    .Y(e_u_logic__0473_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__0999_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0014_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0473_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1000_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0474_ ),
    .B_N(e_u_logic_misr_2_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1001_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0475_ ),
    .B(e_u_logic_lfsr_10_ ),
    .A(e_u_logic_lfsr_1_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1002_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0475_ ),
    .X(e_u_logic__0476_ ),
    .A(e_u_logic_lfsr_0_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1003_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0477_ ),
    .A(e_u_logic_lfsr_2_ ),
    .B(e_u_logic_misr_1_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1004_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0476_ ),
    .B(e_u_logic__0477_ ),
    .Y(e_u_logic__0478_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1005_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0474_ ),
    .A2(e_u_logic__0478_ ),
    .Y(e_u_logic__0479_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1006_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0015_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0479_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1007_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0480_ ),
    .B_N(e_u_logic_misr_1_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1008_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0481_ ),
    .A(e_u_logic_lfsr_9_ ),
    .B(e_u_logic_lfsr_0_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1009_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0481_ ),
    .X(e_u_logic__0482_ ),
    .A(e_u_logic_misr_0_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1010_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0483_ ),
    .B(e_u_logic_lfsr_15_ ),
    .A(e_u_logic_lfsr_1_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1011_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0482_ ),
    .B(e_u_logic__0483_ ),
    .Y(e_u_logic__0484_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1012_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0480_ ),
    .A2(e_u_logic__0484_ ),
    .Y(e_u_logic__0485_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1013_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0016_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0485_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1014_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(uio_out[6]),
    .Y(e_u_logic__0486_ ),
    .A(e_u_logic_misr_src ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1015_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0487_ ),
    .B(e_u_logic_lfsr_15_ ),
    .A(e_u_logic_lfsr_8_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1016_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0486_ ),
    .B(e_u_logic__0487_ ),
    .X(e_u_logic__0488_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1017_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0489_ ),
    .A(e_u_logic_misr_15_ ),
    .B(e_u_logic_misr_3_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1018_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0488_ ),
    .B(e_u_logic__0489_ ),
    .Y(e_u_logic__0490_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1019_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0491_ ),
    .B(e_u_logic_lfsr_0_ ),
    .A(e_u_logic_misr_14_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1020_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0492_ ),
    .A(e_u_logic_lfsr_14_ ),
    .B(e_u_logic_misr_12_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1021_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0491_ ),
    .B(e_u_logic__0492_ ),
    .Y(e_u_logic__0493_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1022_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0490_ ),
    .A2(e_u_logic__0493_ ),
    .Y(e_u_logic__0494_ ),
    .B1(opt_net_0_27));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1023_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0490_ ),
    .A2(e_u_logic__0493_ ),
    .B1(e_u_logic__0494_ ),
    .Y(e_u_logic__0495_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1024_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0496_ ),
    .B(e_u_logic_misr_0_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1025_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0017_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0495_ ),
    .C(e_u_logic__0496_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1026_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0497_ ),
    .B(e_u_logic_pdiv_1_ ),
    .A(e_u_logic_pdiv_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1027_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0497_ ),
    .Y(e_u_logic__0498_ ),
    .A(e_u_logic_pdiv_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1028_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0497_ ),
    .Y(e_u_logic__0499_ ),
    .A1(e_u_logic_pdiv_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1029_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0018_ ),
    .A2(e_u_logic__0497_ ),
    .B1(e_u_logic__0499_ ),
    .A1(e_u_logic_pdiv_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1030_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0500_ ),
    .A2(e_u_logic_pdiv_1_ ),
    .A1(e_u_logic_pdiv_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1031_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0019_ ),
    .A(e_u_logic__0497_ ),
    .B(e_u_logic__0500_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1032_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0020_ ),
    .A(e_u_logic_pdiv_0_ ),
    .B_N(opt_net_0_30));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1033_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0361_ ),
    .C(e_u_logic__0392_ ),
    .Y(e_u_logic__0501_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1034_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0502_ ),
    .A1(opt_net_0_8),
    .A2(opt_net_0_14),
    .B1(opt_net_0_27));
 sky130_fd_sc_hd__a21oi_4 e_u_logic__1035_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0502_ ),
    .Y(e_u_logic__0503_ ),
    .A1(e_u_logic_sr_15_ ),
    .A2(opt_net_0_11));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1036_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0504_ ),
    .B(e_u_logic_mlen_1_ ),
    .A(e_u_logic_mlen_0_ ));
 sky130_fd_sc_hd__nor4_2 e_u_logic__1037_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0505_ ),
    .D(e_u_logic_mlen_3_ ),
    .C(e_u_logic_mlen_2_ ),
    .B(e_u_logic_mlen_1_ ),
    .A(e_u_logic_mlen_0_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1038_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0506_ ),
    .D(e_u_logic_mlen_7_ ),
    .C(e_u_logic_mlen_6_ ),
    .B(e_u_logic_mlen_5_ ),
    .A(e_u_logic_mlen_4_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1039_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0507_ ),
    .A_N(e_u_logic_mlen_4_ ),
    .B(opt_net_0_16));
 sky130_fd_sc_hd__or2_0 e_u_logic__1040_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0507_ ),
    .X(e_u_logic__0508_ ),
    .A(e_u_logic_mlen_5_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1041_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0506_ ),
    .Y(e_u_logic__0509_ ),
    .A(opt_net_0_16));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1042_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0510_ ),
    .B(e_u_logic_mlen_9_ ),
    .A(e_u_logic_mlen_8_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1043_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0509_ ),
    .Y(e_u_logic__0511_ ),
    .A(e_u_logic_mlen_8_ ));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1044_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0506_ ),
    .C(e_u_logic__0510_ ),
    .Y(e_u_logic__0512_ ),
    .A(opt_net_0_16));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1045_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0513_ ),
    .D(e_u_logic_mlen_13_ ),
    .C(e_u_logic_mlen_12_ ),
    .B(e_u_logic_mlen_11_ ),
    .A(e_u_logic_mlen_10_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1046_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A_N(e_u_logic__0512_ ),
    .B(e_u_logic__0513_ ),
    .Y(e_u_logic__0514_ ));
 sky130_fd_sc_hd__a221oi_1 e_u_logic__1047_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0502_ ),
    .B1(e_u_logic__0514_ ),
    .Y(e_u_logic__0515_ ),
    .A1(e_u_logic_sr_15_ ),
    .A2(opt_net_0_11),
    .B2(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1048_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0516_ ),
    .B(e_u_logic_mlen_14_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1049_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0515_ ),
    .B(e_u_logic__0516_ ),
    .Y(e_u_logic__0517_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1050_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0518_ ),
    .A(e_u_logic_sr_14_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o22ai_1 e_u_logic__1051_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0348_ ),
    .A2(e_u_logic__0515_ ),
    .B1(e_u_logic__0517_ ),
    .B2(e_u_logic__0518_ ),
    .Y(e_u_logic__0519_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1052_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0021_ ),
    .B(e_u_logic__0519_ ),
    .A(opt_net_0_29));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1053_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0515_ ),
    .Y(e_u_logic__0520_ ),
    .A2(e_u_logic_sr_13_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1054_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0512_ ),
    .Y(e_u_logic__0521_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1055_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0521_ ),
    .Y(e_u_logic__0522_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1056_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0523_ ),
    .A2(e_u_logic_mlen_11_ ),
    .A1(e_u_logic_mlen_10_ ),
    .B1(opt_net_0_27));
 sky130_fd_sc_hd__and3_1 e_u_logic__1057_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0521_ ),
    .C(e_u_logic__0523_ ),
    .X(e_u_logic__0524_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1058_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0525_ ),
    .B(e_u_logic_mlen_12_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__a21bo_1 e_u_logic__1059_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0524_ ),
    .A2(e_u_logic__0525_ ),
    .X(e_u_logic__0526_ ),
    .B1_N(e_u_logic_mlen_13_ ));
 sky130_fd_sc_hd__a21boi_0 e_u_logic__1060_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0022_ ),
    .A1(e_u_logic__0520_ ),
    .A2(e_u_logic__0526_ ),
    .B1_N(opt_net_0_29));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1061_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0524_ ),
    .C1(e_u_logic__0525_ ),
    .Y(e_u_logic__0527_ ),
    .A2(e_u_logic_sr_12_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1062_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A_N(e_u_logic__0524_ ),
    .Y(e_u_logic__0528_ ),
    .B(e_u_logic_mlen_12_ ));
 sky130_fd_sc_hd__a21boi_0 e_u_logic__1063_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0023_ ),
    .A1(e_u_logic__0527_ ),
    .A2(e_u_logic__0528_ ),
    .B1_N(opt_net_0_29));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1064_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0524_ ),
    .Y(e_u_logic__0529_ ),
    .A1(e_u_logic_sr_11_ ),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1065_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0512_ ),
    .Y(e_u_logic__0530_ ),
    .A1(e_u_logic_mlen_10_ ),
    .B1(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1066_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0530_ ),
    .Y(e_u_logic__0531_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1067_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0531_ ),
    .Y(e_u_logic__0532_ ),
    .A(e_u_logic_mlen_11_ ));
 sky130_fd_sc_hd__a21boi_0 e_u_logic__1068_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0024_ ),
    .A1(e_u_logic__0529_ ),
    .A2(e_u_logic__0532_ ),
    .B1_N(opt_net_0_29));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1069_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0530_ ),
    .Y(e_u_logic__0533_ ),
    .A1(e_u_logic_sr_10_ ),
    .B1(opt_net_0_15),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1070_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0522_ ),
    .Y(e_u_logic__0534_ ),
    .A(e_u_logic_mlen_10_ ));
 sky130_fd_sc_hd__a21boi_0 e_u_logic__1071_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0025_ ),
    .A1(e_u_logic__0533_ ),
    .A2(e_u_logic__0534_ ),
    .B1_N(opt_net_0_29));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1072_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0511_ ),
    .X(e_u_logic__0535_ ),
    .A(e_u_logic_mlen_9_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1073_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0535_ ),
    .Y(e_u_logic__0536_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1074_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0537_ ),
    .B(e_u_logic_sr_9_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1075_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0538_ ),
    .A1(e_u_logic_mlen_9_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1076_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0026_ ),
    .A2(e_u_logic__0536_ ),
    .A3(e_u_logic__0537_ ),
    .B1(e_u_logic__0538_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1077_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0539_ ),
    .B(e_u_logic_sr_8_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1078_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0509_ ),
    .Y(e_u_logic__0540_ ),
    .A(e_u_logic_mlen_8_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1079_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0540_ ),
    .Y(e_u_logic__0541_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1080_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0542_ ),
    .A1(e_u_logic_mlen_8_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1081_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0027_ ),
    .A2(e_u_logic__0539_ ),
    .A3(e_u_logic__0541_ ),
    .B1(e_u_logic__0542_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1082_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0543_ ),
    .B(e_u_logic_sr_7_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1083_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0508_ ),
    .Y(e_u_logic__0544_ ),
    .B1(e_u_logic_mlen_7_ ),
    .A1(e_u_logic_mlen_6_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1084_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0509_ ),
    .B(e_u_logic__0544_ ),
    .Y(e_u_logic__0545_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1085_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0545_ ),
    .Y(e_u_logic__0546_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1086_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0547_ ),
    .A1(e_u_logic_mlen_7_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1087_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0028_ ),
    .A2(e_u_logic__0543_ ),
    .A3(e_u_logic__0546_ ),
    .B1(e_u_logic__0547_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1088_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0548_ ),
    .B(e_u_logic_sr_6_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1089_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0508_ ),
    .Y(e_u_logic__0549_ ),
    .A(e_u_logic_mlen_6_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1090_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0549_ ),
    .Y(e_u_logic__0550_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1091_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0551_ ),
    .A1(e_u_logic_mlen_6_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1092_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0029_ ),
    .A2(e_u_logic__0548_ ),
    .A3(e_u_logic__0550_ ),
    .B1(e_u_logic__0551_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1093_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0552_ ),
    .B(e_u_logic_sr_5_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1094_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0507_ ),
    .Y(e_u_logic__0553_ ),
    .A(e_u_logic_mlen_5_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1095_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0508_ ),
    .B(e_u_logic__0553_ ),
    .Y(e_u_logic__0554_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1096_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0554_ ),
    .Y(e_u_logic__0555_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1097_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0552_ ),
    .C(e_u_logic__0555_ ),
    .Y(e_u_logic__0556_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__o211a_1 e_u_logic__1098_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0030_ ),
    .B1(e_u_logic__0556_ ),
    .A1(e_u_logic_mlen_5_ ),
    .A2(opt_net_0_15),
    .C1(opt_net_0_31));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1099_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0557_ ),
    .B(e_u_logic_sr_4_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1100_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0558_ ),
    .A(e_u_logic_mlen_4_ ),
    .B(opt_net_0_16));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1101_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0558_ ),
    .Y(e_u_logic__0559_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1102_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0557_ ),
    .C(e_u_logic__0559_ ),
    .Y(e_u_logic__0560_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__o211a_1 e_u_logic__1103_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0031_ ),
    .B1(e_u_logic__0560_ ),
    .A1(e_u_logic_mlen_4_ ),
    .A2(opt_net_0_15),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1104_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0561_ ),
    .B(e_u_logic_sr_3_ ),
    .A_N(opt_net_0_28));
 sky130_fd_sc_hd__o31a_1 e_u_logic__1105_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0562_ ),
    .B1(e_u_logic_mlen_3_ ),
    .A3(e_u_logic_mlen_2_ ),
    .A2(e_u_logic_mlen_1_ ),
    .A1(e_u_logic_mlen_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1106_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0562_ ),
    .Y(e_u_logic__0563_ ),
    .A1(opt_net_0_16),
    .B1(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1107_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0564_ ),
    .A1(e_u_logic_mlen_3_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1108_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0032_ ),
    .A2(e_u_logic__0561_ ),
    .A3(e_u_logic__0563_ ),
    .B1(e_u_logic__0564_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1109_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0504_ ),
    .X(e_u_logic__0565_ ),
    .A(e_u_logic_mlen_2_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1110_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0566_ ),
    .B_N(e_u_logic_sr_2_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1111_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0565_ ),
    .B1(e_u_logic__0566_ ),
    .Y(e_u_logic__0567_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1112_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0567_ ),
    .Y(e_u_logic__0568_ ),
    .A(opt_net_0_15));
 sky130_fd_sc_hd__o211a_1 e_u_logic__1113_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0033_ ),
    .B1(e_u_logic__0568_ ),
    .A1(e_u_logic_mlen_2_ ),
    .A2(opt_net_0_15),
    .C1(opt_net_0_31));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1114_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0569_ ),
    .B_N(e_u_logic_sr_1_ ),
    .A(opt_net_0_28));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1115_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0570_ ),
    .B(e_u_logic_mlen_1_ ),
    .A(e_u_logic_mlen_0_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1116_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0569_ ),
    .A2(e_u_logic__0570_ ),
    .Y(e_u_logic__0571_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1117_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0572_ ),
    .A1(e_u_logic_mlen_1_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1118_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0034_ ),
    .A2(e_u_logic__0571_ ),
    .B1(e_u_logic__0572_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1119_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0347_ ),
    .B1(e_u_logic__0396_ ),
    .Y(e_u_logic__0573_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1120_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0574_ ),
    .A1(e_u_logic_mlen_0_ ),
    .A2(opt_net_0_15),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1121_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0035_ ),
    .A2(e_u_logic__0573_ ),
    .B1(e_u_logic__0574_ ),
    .A1(opt_net_0_15));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1122_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0351_ ),
    .Y(e_u_logic__0575_ ),
    .A(e_u_logic_csn ),
    .B(e_u_logic_sck_d ));
 sky130_fd_sc_hd__or3_1 e_u_logic__1123_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0351_ ),
    .X(e_u_logic__0576_ ),
    .A(e_u_logic_csn ),
    .B(e_u_logic_sck_d ));
 sky130_fd_sc_hd__nor2_2 e_u_logic__1124_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0575_ ),
    .Y(e_u_logic__0577_ ),
    .A(e_u_logic_ld ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1125_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0350_ ),
    .B(e_u_logic__0576_ ),
    .Y(e_u_logic__0578_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1126_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0343_ ),
    .Y(e_u_logic__0579_ ),
    .B(e_u_logic_ld ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1127_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0358_ ),
    .C(e_u_logic__0392_ ),
    .Y(e_u_logic__0580_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__nor4_4 e_u_logic__1128_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0357_ ),
    .Y(e_u_logic__0581_ ),
    .C(e_u_logic_addr_3_ ),
    .B(e_u_logic_addr_1_ ),
    .A(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1129_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0582_ ),
    .A1(e_u_logic_lfsr_14_ ),
    .B2(e_u_logic_misr_14_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1130_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0583_ ),
    .A1(e_u_logic_mlen_14_ ),
    .A2(opt_net_0_14),
    .B1(opt_net_0_19));
 sky130_fd_sc_hd__nor3_4 e_u_logic__1131_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0345_ ),
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0361_ ),
    .Y(e_u_logic__0584_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1132_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0585_ ),
    .B(e_u_logic_addr_1_ ),
    .A(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1133_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0585_ ),
    .Y(e_u_logic__0586_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1134_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0587_ ),
    .A1(e_u_logic_gate_14_ ),
    .C2(e_u_logic_island_en ),
    .A2(opt_net_0_9),
    .C1(opt_net_0_10),
    .B1(opt_net_0_20),
    .B2(opt_net_0_26));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1135_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0582_ ),
    .B(e_u_logic__0583_ ),
    .C(e_u_logic__0587_ ),
    .Y(e_u_logic__0588_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1136_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0588_ ),
    .Y(e_u_logic__0589_ ),
    .A1(e_u_logic_count_14_ ),
    .A2(opt_net_0_21));
 sky130_fd_sc_hd__o22a_1 e_u_logic__1137_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0346_ ),
    .B1(e_u_logic__0579_ ),
    .B2(e_u_logic__0589_ ),
    .X(e_u_logic__0590_ ),
    .A2(e_u_logic_ld ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1138_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0591_ ),
    .A(e_u_logic_sr_14_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1139_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0036_ ),
    .A2(e_u_logic__0590_ ),
    .B1(e_u_logic__0591_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1140_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0592_ ),
    .A1(e_u_logic_lfsr_13_ ),
    .C2(e_u_logic_misr_13_ ),
    .B2(e_u_logic_mlen_13_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14),
    .C1(opt_net_0_18));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1141_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(uio_out[5]),
    .Y(e_u_logic__0593_ ),
    .C1(e_u_logic_count_13_ ),
    .A1(e_u_logic_gate_13_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C2(opt_net_0_21));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1142_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0592_ ),
    .A2(e_u_logic__0593_ ),
    .Y(e_u_logic__0594_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1143_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0594_ ),
    .Y(e_u_logic__0595_ ),
    .A1(e_u_logic_sr_12_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1144_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0596_ ),
    .A1(e_u_logic_sr_13_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1145_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0037_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0595_ ),
    .B1(e_u_logic__0596_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1146_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0597_ ),
    .A1(e_u_logic_mlen_12_ ),
    .A2(opt_net_0_14),
    .B1(opt_net_0_19));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1147_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0598_ ),
    .A1(e_u_logic_lfsr_12_ ),
    .B2(e_u_logic_misr_12_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1148_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0599_ ),
    .C1(e_u_logic_count_12_ ),
    .A1(e_u_logic_gate_12_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C2(opt_net_0_21),
    .B2(opt_net_0_27));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1149_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0597_ ),
    .A2(e_u_logic__0598_ ),
    .A3(e_u_logic__0599_ ),
    .Y(e_u_logic__0600_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1150_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0600_ ),
    .Y(e_u_logic__0601_ ),
    .A1(e_u_logic_sr_11_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1151_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0602_ ),
    .A(e_u_logic_sr_12_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1152_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0038_ ),
    .A2(e_u_logic__0601_ ),
    .B1(e_u_logic__0602_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__a22o_1 e_u_logic__1153_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0603_ ),
    .B2(e_u_logic_misr_11_ ),
    .A1(e_u_logic_mlen_11_ ),
    .A2(opt_net_0_14),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a211oi_1 e_u_logic__1154_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0603_ ),
    .Y(e_u_logic__0604_ ),
    .A1(e_u_logic_lfsr_11_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_19));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1155_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_div_k_3_ ),
    .Y(e_u_logic__0605_ ),
    .B(opt_net_0_10));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1156_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0606_ ),
    .C1(e_u_logic_count_11_ ),
    .B2(e_u_logic_covf ),
    .A1(e_u_logic_gate_11_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C2(opt_net_0_21));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1157_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0604_ ),
    .A2(e_u_logic__0605_ ),
    .A3(e_u_logic__0606_ ),
    .Y(e_u_logic__0607_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1158_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0607_ ),
    .Y(e_u_logic__0608_ ),
    .A1(e_u_logic_sr_10_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1159_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0609_ ),
    .A(e_u_logic_sr_11_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1160_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0039_ ),
    .A2(e_u_logic__0608_ ),
    .B1(e_u_logic__0609_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__nor3_4 e_u_logic__1161_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0345_ ),
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0585_ ),
    .Y(e_u_logic__0610_ ));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1162_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0611_ ),
    .A1(e_u_logic_lfsr_10_ ),
    .B2(e_u_logic_misr_10_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1163_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C2(ui_in[5]),
    .A1(e_div_k_2_ ),
    .Y(e_u_logic__0612_ ),
    .B2(e_u_logic_mlen_10_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_14),
    .C1(opt_net_0_20));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1164_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0613_ ),
    .A1(e_u_logic_count_10_ ),
    .C1(e_u_logic_gate_10_ ),
    .B2(e_u_logic_misr_src ),
    .C2(opt_net_0_9),
    .A2(opt_net_0_21),
    .B1(opt_net_0_22));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1165_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0611_ ),
    .A2(e_u_logic__0612_ ),
    .A3(e_u_logic__0613_ ),
    .Y(e_u_logic__0614_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1166_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0614_ ),
    .Y(e_u_logic__0615_ ),
    .A1(e_u_logic_sr_9_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1167_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0616_ ),
    .A1(e_u_logic_sr_10_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1168_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0040_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0615_ ),
    .B1(e_u_logic__0616_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1169_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0617_ ),
    .A1(e_u_logic_isl_pin ),
    .B1(opt_net_0_19),
    .A2(opt_net_0_20));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1170_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0618_ ),
    .C1(e_u_logic_gate_9_ ),
    .B2(e_u_logic_misr_9_ ),
    .A1(e_u_logic_mlen_9_ ),
    .C2(opt_net_0_9),
    .A2(opt_net_0_14),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a22o_1 e_u_logic__1171_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_div_k_1_ ),
    .X(e_u_logic__0619_ ),
    .B2(e_u_logic_count_9_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_21));
 sky130_fd_sc_hd__a221oi_1 e_u_logic__1172_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0619_ ),
    .Y(e_u_logic__0620_ ),
    .B2(e_u_logic_chain_src_1_ ),
    .A1(e_u_logic_lfsr_9_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_22));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1173_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0617_ ),
    .A2(e_u_logic__0618_ ),
    .A3(e_u_logic__0620_ ),
    .Y(e_u_logic__0621_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1174_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0621_ ),
    .Y(e_u_logic__0622_ ),
    .A1(e_u_logic_sr_8_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1175_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0623_ ),
    .A(e_u_logic_sr_9_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1176_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0041_ ),
    .A2(e_u_logic__0622_ ),
    .B1(e_u_logic__0623_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1177_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_div_k_0_ ),
    .Y(e_u_logic__0624_ ),
    .B2(e_u_logic_chain_src_0_ ),
    .A1(e_u_logic_count_8_ ),
    .C2(opt_net_0_10),
    .A2(opt_net_0_21),
    .B1(opt_net_0_22));
 sky130_fd_sc_hd__a32oi_1 e_u_logic__1178_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0625_ ),
    .B2(e_u_logic_gate_8_ ),
    .A2(e_u_logic_isl_pin ),
    .A1(e_u_logic_island_en ),
    .B1(opt_net_0_9),
    .A3(opt_net_0_20));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1179_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0626_ ),
    .A1(e_u_logic_misr_8_ ),
    .A2(opt_net_0_18),
    .B1(opt_net_0_19));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1180_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0627_ ),
    .A1(e_u_logic_lfsr_8_ ),
    .B2(e_u_logic_mlen_8_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__a41oi_1 e_u_logic__1181_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0624_ ),
    .A2(e_u_logic__0625_ ),
    .A3(e_u_logic__0626_ ),
    .A4(e_u_logic__0627_ ),
    .Y(e_u_logic__0628_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1182_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0628_ ),
    .Y(e_u_logic__0629_ ),
    .A1(e_u_logic_sr_7_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1183_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0630_ ),
    .A(e_u_logic_sr_8_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1184_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0042_ ),
    .A2(e_u_logic__0629_ ),
    .B1(e_u_logic__0630_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__nor4_4 e_u_logic__1185_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0345_ ),
    .D(e_u_logic__0357_ ),
    .Y(e_u_logic__0631_ ),
    .B(e_u_logic_addr_1_ ),
    .A(e_u_logic_addr_0_ ));
 sky130_fd_sc_hd__nor3_2 e_u_logic__1186_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0345_ ),
    .B(e_u_logic__0357_ ),
    .C(e_u_logic__0358_ ),
    .Y(e_u_logic__0632_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1187_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(uio_out[6]),
    .Y(e_u_logic__0633_ ),
    .A1(e_u_logic_gate_7_ ),
    .C1(e_u_logic_scratch_7_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C2(opt_net_0_24));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1188_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(chain_d),
    .Y(e_u_logic__0634_ ),
    .C1(e_u_logic_misr_7_ ),
    .A1(e_u_logic_stress_r ),
    .C2(opt_net_0_18),
    .A2(opt_net_0_22),
    .B1(opt_net_0_23));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1189_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0635_ ),
    .C2(e_u_logic_count_7_ ),
    .A1(e_u_logic_lfsr_7_ ),
    .B2(e_u_logic_mlen_7_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14),
    .C1(opt_net_0_21));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1190_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0633_ ),
    .A2(e_u_logic__0634_ ),
    .A3(e_u_logic__0635_ ),
    .Y(e_u_logic__0636_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1191_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0636_ ),
    .Y(e_u_logic__0637_ ),
    .A1(e_u_logic_sr_6_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1192_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0638_ ),
    .A1(e_u_logic_sr_7_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1193_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0043_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0637_ ),
    .B1(e_u_logic__0638_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1194_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0639_ ),
    .A1(e_u_logic_gate_6_ ),
    .B2(e_u_logic_mlen_6_ ),
    .C1(e_u_logic_mode_r_6_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_14),
    .C2(opt_net_0_23));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1195_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(rep_ui[2]),
    .Y(e_u_logic__0640_ ),
    .A1(e_u_logic_count_6_ ),
    .C2(e_u_logic_scratch_6_ ),
    .A2(opt_net_0_21),
    .B1(opt_net_0_22),
    .C1(opt_net_0_24));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1196_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0641_ ),
    .A1(e_u_logic_lfsr_6_ ),
    .B2(e_u_logic_misr_6_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1197_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0639_ ),
    .A2(e_u_logic__0640_ ),
    .A3(e_u_logic__0641_ ),
    .Y(e_u_logic__0642_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1198_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0642_ ),
    .Y(e_u_logic__0643_ ),
    .A1(e_u_logic_sr_5_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1199_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0644_ ),
    .A1(e_u_logic_sr_6_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1200_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0044_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0643_ ),
    .B1(e_u_logic__0644_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1201_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0645_ ),
    .A1(e_u_logic_cb_s_1_ ),
    .B2(e_u_logic_mode_r_5_ ),
    .C1(e_u_logic_scratch_5_ ),
    .A2(opt_net_0_20),
    .B1(opt_net_0_23),
    .C2(opt_net_0_24));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1202_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(rep_ui[1]),
    .Y(e_u_logic__0646_ ),
    .A1(e_u_logic_gate_5_ ),
    .B2(e_u_logic_mlen_5_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_14),
    .C2(opt_net_0_22));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1203_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0647_ ),
    .C2(e_u_logic_count_5_ ),
    .A1(e_u_logic_lfsr_5_ ),
    .B2(e_u_logic_misr_5_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18),
    .C1(opt_net_0_21));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1204_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0645_ ),
    .A2(e_u_logic__0646_ ),
    .A3(e_u_logic__0647_ ),
    .Y(e_u_logic__0648_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1205_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0648_ ),
    .Y(e_u_logic__0649_ ),
    .A1(e_u_logic_sr_4_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1206_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0650_ ),
    .A1(e_u_logic_sr_5_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1207_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0045_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0649_ ),
    .B1(e_u_logic__0650_ ));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1208_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0651_ ),
    .B2(e_u_logic_count_4_ ),
    .A1(e_u_logic_gate_4_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_21));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1209_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0652_ ),
    .B2(e_u_logic_mode_r_4_ ),
    .A1(e_u_logic_ro_sel_4_ ),
    .C1(e_u_logic_scratch_4_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_23),
    .C2(opt_net_0_24));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1210_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C2(rep_ui[0]),
    .Y(e_u_logic__0653_ ),
    .B2(e_u_logic_cb_s_0_ ),
    .A1(e_u_logic_misr_4_ ),
    .A2(opt_net_0_18),
    .B1(opt_net_0_20),
    .C1(opt_net_0_22));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1211_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0651_ ),
    .B(e_u_logic__0652_ ),
    .C(e_u_logic__0653_ ),
    .Y(e_u_logic__0654_ ));
 sky130_fd_sc_hd__a221o_1 e_u_logic__1212_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0654_ ),
    .X(e_u_logic__0655_ ),
    .A1(e_u_logic_lfsr_4_ ),
    .B2(e_u_logic_mlen_4_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1213_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0343_ ),
    .C(e_u_logic__0655_ ),
    .Y(e_u_logic__0656_ ),
    .B(e_u_logic_ld ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1214_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0350_ ),
    .A2(e_u_logic__0576_ ),
    .Y(e_u_logic__0657_ ),
    .A1(e_u_logic_sr_3_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1215_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0658_ ),
    .A1(e_u_logic_sr_4_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1216_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0046_ ),
    .A1(e_u_logic__0656_ ),
    .A2(e_u_logic__0657_ ),
    .B1(e_u_logic__0658_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1217_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0392_ ),
    .C(e_u_logic__0585_ ),
    .Y(e_u_logic__0659_ ),
    .A(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1218_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0659_ ),
    .Y(e_u_logic__0660_ ),
    .B2(e_u_logic_count_3_ ),
    .A1(e_u_logic_lfsr_3_ ),
    .C2(e_u_logic_probe_r_3_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_21));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1219_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0661_ ),
    .B2(e_u_logic_load_r_3_ ),
    .A1(e_u_logic_ro_sel_3_ ),
    .C1(e_u_logic_scratch_3_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_22),
    .C2(opt_net_0_24));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1220_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C2(uio_out[3]),
    .Y(e_u_logic__0662_ ),
    .B2(e_u_logic_misr_3_ ),
    .A1(e_u_logic_mlen_3_ ),
    .A2(opt_net_0_14),
    .B1(opt_net_0_18),
    .C1(opt_net_0_20));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1221_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0663_ ),
    .A1(e_u_logic_gate_3_ ),
    .B2(e_u_logic_mode_r_3_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_23));
 sky130_fd_sc_hd__and3_1 e_u_logic__1222_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0661_ ),
    .B(e_u_logic__0662_ ),
    .C(e_u_logic__0663_ ),
    .X(e_u_logic__0664_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1223_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0660_ ),
    .A2(e_u_logic__0664_ ),
    .Y(e_u_logic__0665_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1224_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0665_ ),
    .Y(e_u_logic__0666_ ),
    .A1(e_u_logic_sr_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1225_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0667_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1226_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0047_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0666_ ),
    .B1(e_u_logic__0667_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1227_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0668_ ),
    .A1(e_u_logic_count_2_ ),
    .B2(e_u_logic_load_r_2_ ),
    .C2(e_u_logic_mode_r_2_ ),
    .A2(opt_net_0_21),
    .B1(opt_net_0_22),
    .C1(opt_net_0_23));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1228_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0659_ ),
    .Y(e_u_logic__0669_ ),
    .A1(e_u_logic_lfsr_2_ ),
    .B2(e_u_logic_misr_2_ ),
    .C2(e_u_logic_probe_r_2_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_18));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1229_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(uio_out[2]),
    .Y(e_u_logic__0670_ ),
    .A1(e_u_logic_ro_sel_2_ ),
    .C2(e_u_logic_scratch_2_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_20),
    .C1(opt_net_0_24));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1230_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0671_ ),
    .A1(e_u_logic_gate_2_ ),
    .B2(e_u_logic_mlen_2_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__and3_1 e_u_logic__1231_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0669_ ),
    .B(e_u_logic__0670_ ),
    .C(e_u_logic__0671_ ),
    .X(e_u_logic__0672_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1232_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0668_ ),
    .A2(e_u_logic__0672_ ),
    .Y(e_u_logic__0673_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1233_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0673_ ),
    .Y(e_u_logic__0674_ ),
    .A1(e_u_logic_sr_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1234_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0675_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1235_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0048_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0674_ ),
    .B1(e_u_logic__0675_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1236_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(uio_out[1]),
    .Y(e_u_logic__0676_ ),
    .C2(e_u_logic_mode_r_1_ ),
    .A1(e_u_logic_ro_sel_1_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_20),
    .C1(opt_net_0_23));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1237_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C1(e_u_logic__0659_ ),
    .Y(e_u_logic__0677_ ),
    .A1(e_u_logic_lfsr_1_ ),
    .B2(e_u_logic_mlen_1_ ),
    .C2(e_u_logic_probe_r_1_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1238_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0678_ ),
    .A1(e_u_logic_gate_1_ ),
    .B2(e_u_logic_load_r_1_ ),
    .C1(e_u_logic_scratch_1_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_22),
    .C2(opt_net_0_24));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1239_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0679_ ),
    .B2(e_u_logic_count_1_ ),
    .A1(e_u_logic_misr_1_ ),
    .A2(opt_net_0_18),
    .B1(opt_net_0_21));
 sky130_fd_sc_hd__and3_1 e_u_logic__1240_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0677_ ),
    .B(e_u_logic__0678_ ),
    .C(e_u_logic__0679_ ),
    .X(e_u_logic__0680_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1241_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0676_ ),
    .A2(e_u_logic__0680_ ),
    .Y(e_u_logic__0681_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1242_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0350_ ),
    .B1(e_u_logic__0681_ ),
    .Y(e_u_logic__0682_ ),
    .A1(e_u_logic_sr_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1243_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0578_ ),
    .Y(e_u_logic__0683_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1244_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0049_ ),
    .A1(e_u_logic__0578_ ),
    .A2(e_u_logic__0682_ ),
    .B1(e_u_logic__0683_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1245_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C2(e_u_logic__0659_ ),
    .Y(e_u_logic__0684_ ),
    .A1(e_u_logic_lfsr_0_ ),
    .B2(e_u_logic_mlen_0_ ),
    .C1(e_u_logic_probe_r_0_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__a221oi_1 e_u_logic__1246_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0685_ ),
    .A1(e_u_logic_count_0_ ),
    .B2(e_u_logic_mode_r_0_ ),
    .C1(opt_net_0_19),
    .A2(opt_net_0_21),
    .B1(opt_net_0_23));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1247_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B2(uio_out[0]),
    .Y(e_u_logic__0686_ ),
    .A1(e_u_logic_gate_0_ ),
    .C2(e_u_logic_load_r_0_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C1(opt_net_0_22));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1248_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0687_ ),
    .B2(e_u_logic_misr_0_ ),
    .A1(e_u_logic_ro_sel_0_ ),
    .C2(e_u_logic_scratch_0_ ),
    .A2(opt_net_0_10),
    .B1(opt_net_0_18),
    .C1(opt_net_0_24));
 sky130_fd_sc_hd__and3_1 e_u_logic__1249_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0684_ ),
    .B(e_u_logic__0686_ ),
    .C(e_u_logic__0687_ ),
    .X(e_u_logic__0688_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1250_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0579_ ),
    .A1(e_u_logic__0685_ ),
    .A2(e_u_logic__0688_ ),
    .Y(e_u_logic__0689_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1251_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0350_ ),
    .B1(e_u_logic__0689_ ),
    .Y(e_u_logic__0690_ ),
    .A2(e_u_logic_sdi ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1252_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0691_ ),
    .A(e_u_logic_sr_0_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1253_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0050_ ),
    .A2(e_u_logic__0690_ ),
    .B1(e_u_logic__0691_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1254_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0343_ ),
    .Y(e_u_logic__0692_ ),
    .A2(e_u_logic_ld ),
    .B1(opt_net_0_17));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1255_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0578_ ),
    .B(e_u_logic__0579_ ),
    .Y(e_u_logic__0693_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1256_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0576_ ),
    .Y(e_u_logic__0694_ ),
    .A(e_u_logic_ld ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1257_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0350_ ),
    .B(e_u_logic__0575_ ),
    .Y(e_u_logic__0695_ ));
 sky130_fd_sc_hd__o221a_1 e_u_logic__1258_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0051_ ),
    .A2(e_u_logic__0692_ ),
    .B1(e_u_logic__0695_ ),
    .A1(e_u_logic_addr_6_ ),
    .B2(e_u_logic_addr_5_ ),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__o221a_1 e_u_logic__1259_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0052_ ),
    .A2(e_u_logic__0692_ ),
    .B1(e_u_logic__0695_ ),
    .A1(e_u_logic_addr_5_ ),
    .B2(e_u_logic_addr_4_ ),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1260_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0693_ ),
    .B1(e_u_logic__0694_ ),
    .Y(e_u_logic__0696_ ),
    .A1(e_u_logic_addr_4_ ),
    .B2(e_u_logic_addr_3_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1261_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0053_ ),
    .A(e_u_logic__0696_ ),
    .B_N(opt_net_0_30));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1262_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0695_ ),
    .Y(e_u_logic__0697_ ),
    .A1(e_u_logic_addr_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1263_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0054_ ),
    .A1(e_u_logic__0345_ ),
    .A2(e_u_logic__0693_ ),
    .B1(e_u_logic__0697_ ));
 sky130_fd_sc_hd__o221a_1 e_u_logic__1264_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0055_ ),
    .A2(e_u_logic__0692_ ),
    .B1(e_u_logic__0695_ ),
    .A1(e_u_logic_addr_2_ ),
    .B2(e_u_logic_addr_1_ ),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__o221a_1 e_u_logic__1265_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0056_ ),
    .A2(e_u_logic__0692_ ),
    .B1(e_u_logic__0695_ ),
    .A1(e_u_logic_addr_1_ ),
    .B2(e_u_logic_addr_0_ ),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1266_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0693_ ),
    .B1(e_u_logic__0694_ ),
    .Y(e_u_logic__0698_ ),
    .A1(e_u_logic_addr_0_ ),
    .B2(e_u_logic_sr_15_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1267_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0057_ ),
    .A(e_u_logic__0698_ ),
    .B_N(opt_net_0_30));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1268_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0699_ ),
    .C(e_u_logic_nbit_2_ ),
    .B(e_u_logic_nbit_1_ ),
    .A(e_u_logic_nbit_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1269_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0576_ ),
    .B(e_u_logic__0699_ ),
    .Y(e_u_logic__0700_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1270_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0700_ ),
    .Y(e_u_logic__0701_ ),
    .A(e_u_logic_nbit_3_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1271_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0701_ ),
    .Y(e_u_logic__0702_ ),
    .A(e_u_logic_nbit_4_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1272_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0700_ ),
    .Y(e_u_logic__0703_ ),
    .A(e_u_logic_nbit_3_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1273_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A_N(e_u_logic__0354_ ),
    .Y(e_u_logic__0704_ ),
    .B(opt_net_0_30));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1274_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0058_ ),
    .A(e_u_logic__0702_ ),
    .B(e_u_logic__0703_ ),
    .C(e_u_logic__0704_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1275_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A3(e_u_logic__0575_ ),
    .Y(e_u_logic__0705_ ),
    .B1(e_u_logic_nbit_2_ ),
    .A2(e_u_logic_nbit_1_ ),
    .A1(e_u_logic_nbit_0_ ));
 sky130_fd_sc_hd__a211oi_1 e_u_logic__1276_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0059_ ),
    .A1(e_u_logic__0352_ ),
    .A2(e_u_logic__0700_ ),
    .B1(e_u_logic__0704_ ),
    .C1(e_u_logic__0705_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1277_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(uio_out[6]),
    .Y(e_u_logic__0706_ ),
    .A(e_u_logic_isl_ck ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1278_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(isl_q),
    .A1(e_u_logic__0344_ ),
    .Y(e_u_logic__0707_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1279_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0060_ ),
    .A(e_u_logic__0706_ ),
    .B(e_u_logic__0707_ ));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1280_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0708_ ),
    .B(e_u_logic_isl_pin ),
    .A(e_u_logic_island_en ),
    .C(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1281_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0063_ ),
    .B(e_u_logic__0708_ ),
    .A(e_u_logic_isl_ck ));
 sky130_fd_sc_hd__a21o_1 e_u_logic__1282_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0709_ ),
    .A1(e_u_logic_chain_src_1_ ),
    .B1(e_u_logic_chain_src_0_ ),
    .A2(e_u_logic_pdiv_3_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1283_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0710_ ),
    .B(e_u_logic_chain_src_1_ ),
    .A(e_u_logic_chain_src_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1284_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0709_ ),
    .A2(e_u_logic__0710_ ),
    .Y(e_u_logic__0711_ ),
    .A1(e_u_logic_lfsr_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1285_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0712_ ),
    .B(e_u_logic_isl_ck ),
    .A(e_u_logic_isl_dr ));
 sky130_fd_sc_hd__a211oi_1 e_u_logic__1286_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0061_ ),
    .C1(e_u_logic__0708_ ),
    .A2(e_u_logic__0711_ ),
    .B1(e_u_logic__0712_ ),
    .A1(e_u_logic_isl_ck ));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1287_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0352_ ),
    .B1(e_u_logic__0575_ ),
    .A2(e_u_logic__0699_ ),
    .Y(e_u_logic__0713_ ),
    .C1(e_u_logic_nbit_0_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1288_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0713_ ),
    .X(e_u_logic__0714_ ),
    .A(e_u_logic_nbit_1_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1289_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0062_ ),
    .A(e_u_logic__0704_ ),
    .B(e_u_logic__0714_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1290_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0498_ ),
    .Y(e_u_logic__0715_ ),
    .A(e_u_logic_pdiv_3_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1291_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0064_ ),
    .B(e_u_logic__0715_ ),
    .A(opt_net_0_30));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1292_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0575_ ),
    .B1(e_u_logic__0713_ ),
    .Y(e_u_logic__0716_ ),
    .A1(e_u_logic_nbit_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1293_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0065_ ),
    .A(e_u_logic__0704_ ),
    .B(e_u_logic__0716_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1294_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0717_ ),
    .A(e_u_logic_mlen_15_ ),
    .B(e_u_logic_mlen_14_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1295_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0514_ ),
    .Y(e_u_logic__0718_ ),
    .A(e_u_logic_mlen_15_ ),
    .B(e_u_logic_mlen_14_ ));
 sky130_fd_sc_hd__or2_0 e_u_logic__1296_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0390_ ),
    .B(e_u_logic__0718_ ),
    .X(e_u_logic__0719_ ));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1297_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(uio_out[5]),
    .C(e_u_logic__0719_ ),
    .Y(e_u_logic__0720_ ),
    .B(opt_net_0_29));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1298_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0391_ ),
    .Y(e_u_logic__0721_ ),
    .A1(opt_net_0_27),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1299_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0506_ ),
    .B(e_u_logic__0513_ ),
    .Y(e_u_logic__0722_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1300_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0510_ ),
    .B(e_u_logic__0717_ ),
    .Y(e_u_logic__0723_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__1301_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0347_ ),
    .X(e_u_logic__0724_ ),
    .C(e_u_logic_mlen_3_ ),
    .B(e_u_logic_mlen_2_ ));
 sky130_fd_sc_hd__o41ai_1 e_u_logic__1302_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0390_ ),
    .A2(e_u_logic__0722_ ),
    .A3(e_u_logic__0723_ ),
    .A4(e_u_logic__0724_ ),
    .Y(e_u_logic__0725_ ),
    .A1(e_u_logic_mlen_1_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1303_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0719_ ),
    .B(e_u_logic__0725_ ),
    .Y(e_u_logic__0726_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1304_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0066_ ),
    .B1(e_u_logic__0720_ ),
    .A1(e_u_logic__0721_ ),
    .A2(e_u_logic__0726_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1305_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0067_ ),
    .A1(e_u_logic__0719_ ),
    .B1(e_u_logic__0721_ ),
    .A2(e_u_logic__0725_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1306_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0727_ ),
    .A(e_u_logic_ro_sel_3_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1307_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0728_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1308_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0068_ ),
    .A(e_u_logic__0727_ ),
    .B(e_u_logic__0728_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1309_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0729_ ),
    .A(e_u_logic_ro_sel_2_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1310_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0730_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1311_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0069_ ),
    .A(e_u_logic__0729_ ),
    .B(e_u_logic__0730_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1312_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0731_ ),
    .A(e_u_logic_ro_sel_1_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1313_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0732_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1314_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0070_ ),
    .A(e_u_logic__0731_ ),
    .B(e_u_logic__0732_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1315_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0733_ ),
    .A(e_u_logic_ro_sel_0_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1316_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0734_ ),
    .A1(e_u_logic_sr_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1317_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0071_ ),
    .A(e_u_logic__0733_ ),
    .B(e_u_logic__0734_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1318_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_div_k_2_ ),
    .Y(e_u_logic__0735_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1319_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0736_ ),
    .A1(e_u_logic_sr_10_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1320_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0072_ ),
    .A(e_u_logic__0735_ ),
    .B(e_u_logic__0736_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1321_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_div_k_1_ ),
    .Y(e_u_logic__0737_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1322_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0738_ ),
    .A1(e_u_logic_sr_9_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1323_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0073_ ),
    .A(e_u_logic__0737_ ),
    .B(e_u_logic__0738_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1324_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0739_ ),
    .B_N(e_u_logic_misr_15_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1325_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0740_ ),
    .B(e_u_logic_lfsr_14_ ),
    .A(e_u_logic_lfsr_7_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1326_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0740_ ),
    .X(e_u_logic__0741_ ),
    .A(e_u_logic_misr_14_ ));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1327_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0397_ ),
    .B(e_u_logic__0741_ ),
    .Y(e_u_logic__0742_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1328_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0739_ ),
    .A2(e_u_logic__0742_ ),
    .Y(e_u_logic__0743_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1329_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0074_ ),
    .A(e_u_logic__0402_ ),
    .B(e_u_logic__0743_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1330_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0744_ ),
    .B_N(e_u_logic_sr_15_ ),
    .A(opt_net_0_27));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1331_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0744_ ),
    .Y(e_u_logic__0745_ ),
    .A1(e_u_logic_lfsr_14_ ),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1332_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0746_ ),
    .A1(e_u_logic_lfsr_15_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1333_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0075_ ),
    .A2(e_u_logic__0745_ ),
    .B1(e_u_logic__0746_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1334_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0747_ ),
    .B(e_u_logic_gate_1_ ),
    .A(e_u_logic_gate_0_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1335_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0748_ ),
    .A(e_u_logic_gate_3_ ),
    .B(e_u_logic_gate_2_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1336_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0749_ ),
    .C(e_u_logic_gate_3_ ),
    .D(e_u_logic_gate_2_ ),
    .B(e_u_logic_gate_1_ ),
    .A(e_u_logic_gate_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1337_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0747_ ),
    .B(e_u_logic__0748_ ),
    .Y(e_u_logic__0750_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__1338_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0750_ ),
    .X(e_u_logic__0751_ ),
    .B(e_u_logic_gate_5_ ),
    .A(e_u_logic_gate_4_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1339_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0752_ ),
    .D(e_u_logic_gate_7_ ),
    .C(e_u_logic_gate_6_ ),
    .B(e_u_logic_gate_5_ ),
    .A(e_u_logic_gate_4_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1340_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0749_ ),
    .B(e_u_logic__0752_ ),
    .Y(e_u_logic__0753_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1341_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0754_ ),
    .D(e_u_logic_gate_11_ ),
    .C(e_u_logic_gate_10_ ),
    .B(e_u_logic_gate_9_ ),
    .A(e_u_logic_gate_8_ ));
 sky130_fd_sc_hd__or2_0 e_u_logic__1342_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0753_ ),
    .X(e_u_logic__0755_ ),
    .A(e_u_logic_gate_8_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__1343_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0755_ ),
    .X(e_u_logic__0756_ ),
    .B(e_u_logic_gate_10_ ),
    .A(e_u_logic_gate_9_ ));
 sky130_fd_sc_hd__nand3_1 e_u_logic__1344_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0749_ ),
    .B(e_u_logic__0752_ ),
    .C(e_u_logic__0754_ ),
    .Y(e_u_logic__0757_ ));
 sky130_fd_sc_hd__nand4b_1 e_u_logic__1345_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0749_ ),
    .C(e_u_logic__0752_ ),
    .D(e_u_logic__0754_ ),
    .Y(e_u_logic__0758_ ),
    .A_N(e_u_logic_gate_12_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1346_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0758_ ),
    .Y(e_u_logic__0759_ ),
    .B1(e_u_logic_gate_14_ ),
    .A1(e_u_logic_gate_13_ ));
 sky130_fd_sc_hd__or3_1 e_u_logic__1347_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0758_ ),
    .X(e_u_logic__0760_ ),
    .B(e_u_logic_gate_14_ ),
    .A(e_u_logic_gate_13_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1348_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0366_ ),
    .X(e_u_logic__0761_ ),
    .A(opt_net_0_29));
 sky130_fd_sc_hd__o21ai_2 e_u_logic__1349_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0346_ ),
    .A2(e_u_logic__0364_ ),
    .Y(e_u_logic__0762_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1350_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0761_ ),
    .Y(e_u_logic__0763_ ),
    .A1(e_u_logic_sr_14_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1351_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0076_ ),
    .A2(e_u_logic__0759_ ),
    .A3(e_u_logic__0760_ ),
    .B1(e_u_logic__0763_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1352_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0758_ ),
    .Y(e_u_logic__0764_ ),
    .A1(e_u_logic_gate_13_ ),
    .B1(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1353_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0758_ ),
    .B1(e_u_logic__0764_ ),
    .Y(e_u_logic__0765_ ),
    .A1(e_u_logic_gate_13_ ));
 sky130_fd_sc_hd__a211oi_1 e_u_logic__1354_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0077_ ),
    .A1(e_u_logic__0346_ ),
    .A2(e_u_logic__0349_ ),
    .C1(e_u_logic__0765_ ),
    .B1(opt_net_0_25));
 sky130_fd_sc_hd__nand3b_1 e_u_logic__1355_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0766_ ),
    .A_N(e_u_logic_tap_q_2_ ),
    .B(e_u_logic_tap_q_1_ ),
    .C(opt_net_0_26));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1356_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0767_ ),
    .B(e_u_logic_count_15_ ),
    .A(e_u_logic_count_14_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__1357_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0768_ ),
    .D(e_u_logic_count_3_ ),
    .C(e_u_logic_count_2_ ),
    .B(e_u_logic_count_1_ ),
    .A(e_u_logic_count_0_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1358_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0769_ ),
    .B(e_u_logic_count_5_ ),
    .A(e_u_logic_count_4_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__1359_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0770_ ),
    .D(e_u_logic_count_9_ ),
    .C(e_u_logic_count_8_ ),
    .B(e_u_logic_count_7_ ),
    .A(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__1360_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0771_ ),
    .D(e_u_logic_count_13_ ),
    .C(e_u_logic_count_12_ ),
    .B(e_u_logic_count_11_ ),
    .A(e_u_logic_count_10_ ));
 sky130_fd_sc_hd__or4_1 e_u_logic__1361_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0768_ ),
    .B(e_u_logic__0769_ ),
    .C(e_u_logic__0770_ ),
    .D(e_u_logic__0771_ ),
    .X(e_u_logic__0772_ ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1362_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0340_ ),
    .B(e_u_logic__0341_ ),
    .C(e_u_logic__0768_ ),
    .D(e_u_logic__0769_ ),
    .Y(e_u_logic__0773_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1363_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0773_ ),
    .X(e_u_logic__0774_ ),
    .A(e_u_logic_count_8_ ));
 sky130_fd_sc_hd__and4_1 e_u_logic__1364_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0773_ ),
    .X(e_u_logic__0775_ ),
    .C(e_u_logic_count_10_ ),
    .B(e_u_logic_count_9_ ),
    .A(e_u_logic_count_8_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__1365_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0775_ ),
    .Y(e_u_logic__0776_ ),
    .C(e_u_logic_count_13_ ),
    .B(e_u_logic_count_12_ ),
    .A(e_u_logic_count_11_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1366_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0766_ ),
    .B(e_u_logic__0767_ ),
    .C(e_u_logic__0776_ ),
    .Y(e_u_logic__0777_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1367_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0778_ ),
    .A1(e_u_logic_sr_12_ ),
    .A2(opt_net_0_11),
    .B1(opt_net_0_25));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1368_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0365_ ),
    .B(e_u_logic__0761_ ),
    .Y(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21a_1 e_u_logic__1369_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0078_ ),
    .A2(e_u_logic__0777_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_covf ));
 sky130_fd_sc_hd__nor4_1 e_u_logic__1370_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0780_ ),
    .D(e_u_logic_gate_15_ ),
    .C(e_u_logic_gate_14_ ),
    .B(e_u_logic_gate_13_ ),
    .A(e_u_logic_gate_12_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1371_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0760_ ),
    .Y(e_u_logic__0781_ ),
    .A(e_u_logic_gate_15_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1372_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0365_ ),
    .B(e_u_logic__0781_ ),
    .Y(e_u_logic__0782_ ));
 sky130_fd_sc_hd__nor4b_1 e_u_logic__1373_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0783_ ),
    .B(e_u_logic_gate_3_ ),
    .C(e_u_logic_gate_2_ ),
    .A(e_u_logic_gate_1_ ),
    .D_N(e_u_logic_gate_0_ ));
 sky130_fd_sc_hd__nand4_1 e_u_logic__1374_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0752_ ),
    .B(e_u_logic__0754_ ),
    .C(e_u_logic__0780_ ),
    .D(e_u_logic__0783_ ),
    .Y(e_u_logic__0784_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1375_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0349_ ),
    .B(e_u_logic__0784_ ),
    .Y(e_u_logic__0785_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1376_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0785_ ),
    .Y(e_u_logic__0786_ ),
    .A(e_u_logic_cdone ));
 sky130_fd_sc_hd__a211oi_1 e_u_logic__1377_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0079_ ),
    .A1(e_u_logic__0365_ ),
    .B1(e_u_logic__0782_ ),
    .A2(e_u_logic__0786_ ),
    .C1(opt_net_0_25));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1378_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0757_ ),
    .Y(e_u_logic__0787_ ),
    .A(e_u_logic_gate_12_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1379_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0761_ ),
    .Y(e_u_logic__0788_ ),
    .A1(e_u_logic_sr_12_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1380_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0080_ ),
    .A2(e_u_logic__0758_ ),
    .A3(e_u_logic__0787_ ),
    .B1(e_u_logic__0788_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1381_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0756_ ),
    .Y(e_u_logic__0789_ ),
    .A(e_u_logic_gate_11_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1382_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0761_ ),
    .Y(e_u_logic__0790_ ),
    .A1(e_u_logic_sr_11_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1383_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0081_ ),
    .A2(e_u_logic__0757_ ),
    .A3(e_u_logic__0789_ ),
    .B1(e_u_logic__0790_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1384_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0365_ ),
    .B1(e_u_logic__0782_ ),
    .A3(e_u_logic__0784_ ),
    .Y(e_u_logic__0791_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1385_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0082_ ),
    .B(e_u_logic__0791_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1386_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0766_ ),
    .B(e_u_logic__0776_ ),
    .Y(e_u_logic__0792_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1387_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0792_ ),
    .Y(e_u_logic__0793_ ),
    .B1(e_u_logic_count_15_ ),
    .A1(e_u_logic_count_14_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1388_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0083_ ),
    .A(e_u_logic__0779_ ),
    .B(e_u_logic__0793_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1389_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0755_ ),
    .Y(e_u_logic__0794_ ),
    .B1(e_u_logic_gate_10_ ),
    .A1(e_u_logic_gate_9_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1390_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0761_ ),
    .Y(e_u_logic__0795_ ),
    .A1(e_u_logic_sr_10_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1391_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0084_ ),
    .A2(e_u_logic__0756_ ),
    .A3(e_u_logic__0794_ ),
    .B1(e_u_logic__0795_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1392_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0755_ ),
    .Y(e_u_logic__0796_ ),
    .A1(e_u_logic_gate_9_ ),
    .B1(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1393_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0755_ ),
    .B1(e_u_logic__0796_ ),
    .Y(e_u_logic__0797_ ),
    .A1(e_u_logic_gate_9_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1394_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0798_ ),
    .A(e_u_logic_sr_9_ ),
    .B(opt_net_0_26));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1395_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0085_ ),
    .B(e_u_logic__0797_ ),
    .C(e_u_logic__0798_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1396_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0167_ ),
    .A2(e_u_logic__0760_ ),
    .A1(e_u_logic_gate_15_ ),
    .B1(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1397_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0167_ ),
    .Y(e_u_logic__0168_ ),
    .A2(e_u_logic__0760_ ),
    .A1(e_u_logic_gate_15_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1398_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0169_ ),
    .A(e_u_logic_sr_15_ ),
    .B(opt_net_0_26));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1399_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0086_ ),
    .B(e_u_logic__0168_ ),
    .C(e_u_logic__0169_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1400_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0170_ ),
    .B(e_u_logic__0753_ ),
    .A(e_u_logic_gate_8_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1401_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0171_ ),
    .B1(e_u_logic__0761_ ),
    .A1(e_u_logic_sr_8_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1402_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0087_ ),
    .A3(e_u_logic__0170_ ),
    .B1(e_u_logic__0171_ ),
    .A2(e_u_logic__0755_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1403_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0172_ ),
    .A2(e_u_logic__0751_ ),
    .B1(e_u_logic_gate_7_ ),
    .A1(e_u_logic_gate_6_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1404_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0173_ ),
    .B1(e_u_logic__0761_ ),
    .A1(e_u_logic_sr_7_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1405_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0088_ ),
    .A3(e_u_logic__0172_ ),
    .B1(e_u_logic__0173_ ),
    .A2(e_u_logic__0753_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__and2_0 e_u_logic__1406_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0174_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_24));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1407_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0175_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_24));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1408_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0176_ ),
    .A(e_u_logic_scratch_7_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1409_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0177_ ),
    .A1(e_u_logic_sr_7_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1410_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0089_ ),
    .A(e_u_logic__0176_ ),
    .B(e_u_logic__0177_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1411_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0178_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_23));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1412_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0179_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_23));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1413_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(chain_d),
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0180_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1414_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0181_ ),
    .A1(e_u_logic_sr_7_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1415_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0090_ ),
    .A(e_u_logic__0180_ ),
    .B(e_u_logic__0181_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1416_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0182_ ),
    .A2(e_u_logic__0751_ ),
    .A1(e_u_logic_gate_6_ ),
    .B1(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1417_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0182_ ),
    .Y(e_u_logic__0183_ ),
    .A2(e_u_logic__0751_ ),
    .A1(e_u_logic_gate_6_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1418_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0184_ ),
    .A(e_u_logic_sr_6_ ),
    .B(opt_net_0_26));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1419_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0091_ ),
    .B(e_u_logic__0183_ ),
    .C(e_u_logic__0184_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1420_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0185_ ),
    .A(e_u_logic_sr_5_ ),
    .B(opt_net_0_26));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1421_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0186_ ),
    .A2(e_u_logic__0750_ ),
    .B1(e_u_logic_gate_5_ ),
    .A1(e_u_logic_gate_4_ ));
 sky130_fd_sc_hd__a311oi_1 e_u_logic__1422_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0092_ ),
    .B1(e_u_logic__0185_ ),
    .A3(e_u_logic__0186_ ),
    .A2(e_u_logic__0751_ ),
    .C1(opt_net_0_25),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__and2_0 e_u_logic__1423_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0187_ ),
    .B(e_u_logic__0659_ ),
    .A(opt_net_0_8));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1424_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0188_ ),
    .B(e_u_logic__0659_ ),
    .A(opt_net_0_8));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1425_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0187_ ),
    .Y(e_u_logic__0189_ ),
    .A(e_u_logic_probe_r_3_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1426_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0188_ ),
    .Y(e_u_logic__0190_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1427_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0093_ ),
    .A(e_u_logic__0189_ ),
    .B(e_u_logic__0190_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1428_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0191_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_22));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1429_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0192_ ),
    .A(opt_net_0_8),
    .B(opt_net_0_22));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1430_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0193_ ),
    .A(e_u_logic_misr_src ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1431_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0194_ ),
    .A1(e_u_logic_sr_10_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1432_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0094_ ),
    .A(e_u_logic__0193_ ),
    .B(e_u_logic__0194_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1433_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0195_ ),
    .B(e_u_logic__0749_ ),
    .A(e_u_logic_gate_4_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1434_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0196_ ),
    .B_N(e_u_logic_sr_4_ ),
    .A(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1435_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0195_ ),
    .B1(e_u_logic__0196_ ),
    .Y(e_u_logic__0197_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1436_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0095_ ),
    .B(e_u_logic__0197_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__o31ai_1 e_u_logic__1437_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0198_ ),
    .B1(e_u_logic_gate_3_ ),
    .A3(e_u_logic_gate_2_ ),
    .A2(e_u_logic_gate_1_ ),
    .A1(e_u_logic_gate_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1438_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0199_ ),
    .B1(e_u_logic__0761_ ),
    .A1(e_u_logic_sr_3_ ),
    .A2(opt_net_0_26));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1439_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0096_ ),
    .A3(e_u_logic__0198_ ),
    .B1(e_u_logic__0199_ ),
    .A2(e_u_logic__0750_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1440_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0200_ ),
    .A(e_u_logic_chain_src_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1441_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0201_ ),
    .A1(e_u_logic_sr_9_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1442_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0097_ ),
    .A(e_u_logic__0200_ ),
    .B(e_u_logic__0201_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1443_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0202_ ),
    .A(e_u_logic_stress_r ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1444_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0203_ ),
    .A1(e_u_logic_sr_7_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1445_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0098_ ),
    .A(e_u_logic__0202_ ),
    .B(e_u_logic__0203_ ));
 sky130_fd_sc_hd__xor2_1 e_u_logic__1446_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0204_ ),
    .B(e_u_logic__0747_ ),
    .A(e_u_logic_gate_2_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1447_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0205_ ),
    .B_N(e_u_logic_sr_2_ ),
    .A(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1448_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0204_ ),
    .B1(e_u_logic__0205_ ),
    .Y(e_u_logic__0206_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1449_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0099_ ),
    .B(e_u_logic__0206_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__xnor2_1 e_u_logic__1450_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0207_ ),
    .B(e_u_logic_gate_1_ ),
    .A(e_u_logic_gate_0_ ));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1451_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0208_ ),
    .B_N(e_u_logic_sr_1_ ),
    .A(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1452_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0207_ ),
    .B1(e_u_logic__0208_ ),
    .Y(e_u_logic__0209_ ),
    .A1(opt_net_0_26));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1453_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0100_ ),
    .B(e_u_logic__0209_ ),
    .A(opt_net_0_25));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1454_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_ui[2]),
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0210_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1455_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0211_ ),
    .A1(e_u_logic_sr_6_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1456_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0101_ ),
    .A(e_u_logic__0210_ ),
    .B(e_u_logic__0211_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1457_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0212_ ),
    .A(e_u_logic_load_r_3_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1458_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0213_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1459_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0102_ ),
    .A(e_u_logic__0212_ ),
    .B(e_u_logic__0213_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1460_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0214_ ),
    .B(e_u_logic__0349_ ),
    .A(e_u_logic_sr_0_ ));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1461_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0215_ ),
    .A_N(e_u_logic_gate_0_ ),
    .B(opt_net_0_26));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1462_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0103_ ),
    .A1(e_u_logic__0214_ ),
    .A2(e_u_logic__0215_ ),
    .B1(opt_net_0_25));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1463_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_div_k_0_ ),
    .Y(e_u_logic__0216_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1464_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0217_ ),
    .A2(e_u_logic__0364_ ),
    .A1(e_u_logic_sr_8_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1465_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0104_ ),
    .A(e_u_logic__0216_ ),
    .B(e_u_logic__0217_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1466_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0218_ ),
    .A(e_u_logic_island_en ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1467_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0219_ ),
    .A2(e_u_logic__0364_ ),
    .A1(e_u_logic_sr_14_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1468_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0105_ ),
    .A(e_u_logic__0218_ ),
    .B(e_u_logic__0219_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1469_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_div_k_3_ ),
    .Y(e_u_logic__0220_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1470_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0221_ ),
    .A2(e_u_logic__0364_ ),
    .A1(e_u_logic_sr_11_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1471_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0106_ ),
    .A(e_u_logic__0220_ ),
    .B(e_u_logic__0221_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1472_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0222_ ),
    .A(e_u_logic_load_r_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1473_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0223_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1474_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0107_ ),
    .A(e_u_logic__0222_ ),
    .B(e_u_logic__0223_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1475_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0224_ ),
    .A(e_u_logic_load_r_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1476_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0225_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1477_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0108_ ),
    .A(e_u_logic__0224_ ),
    .B(e_u_logic__0225_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1478_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0226_ ),
    .A(e_u_logic_ro_sel_4_ ),
    .B(opt_net_0_11));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1479_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0227_ ),
    .A2(e_u_logic__0364_ ),
    .A1(e_u_logic_sr_4_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1480_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0109_ ),
    .A(e_u_logic__0226_ ),
    .B(e_u_logic__0227_ ));
 sky130_fd_sc_hd__and2_0 e_u_logic__1481_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0113_ ),
    .B(e_u_logic__0354_ ),
    .A(opt_net_0_30));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1482_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0113_ ),
    .Y(e_u_logic__0228_ ),
    .A1(e_u_logic__0352_ ),
    .A2(e_u_logic__0353_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1483_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0110_ ),
    .B1(e_u_logic__0228_ ),
    .A1(e_u_logic__0343_ ),
    .A2(e_u_logic__0704_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1484_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0229_ ),
    .A(e_u_logic_load_r_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1485_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0230_ ),
    .A1(e_u_logic_sr_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1486_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0111_ ),
    .A(e_u_logic__0229_ ),
    .B(e_u_logic__0230_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1487_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_ui[1]),
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0231_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1488_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0232_ ),
    .A1(e_u_logic_sr_5_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1489_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0112_ ),
    .A(e_u_logic__0231_ ),
    .B(e_u_logic__0232_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1490_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0233_ ),
    .A2(e_u_logic__0351_ ),
    .B1(e_u_logic_csn ),
    .A1(e_u_logic_sck_d ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1491_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0233_ ),
    .Y(e_u_logic__0234_ ),
    .A1(e_u_logic_sr_23_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1492_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0114_ ),
    .A2(e_u_logic__0233_ ),
    .B1(e_u_logic__0234_ ),
    .A1(e_u_logic__0342_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1493_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_ui[0]),
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0235_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1494_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0236_ ),
    .A1(e_u_logic_sr_4_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1495_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0115_ ),
    .A(e_u_logic__0235_ ),
    .B(e_u_logic__0236_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1496_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0191_ ),
    .Y(e_u_logic__0237_ ),
    .A(e_u_logic_chain_src_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1497_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0192_ ),
    .Y(e_u_logic__0238_ ),
    .A1(e_u_logic_sr_8_ ),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1498_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0116_ ),
    .A(e_u_logic__0237_ ),
    .B(e_u_logic__0238_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1499_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0239_ ),
    .A2(e_u_logic__0700_ ),
    .B1(e_u_logic_nbit_4_ ),
    .A1(e_u_logic_nbit_3_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1500_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0117_ ),
    .B(e_u_logic__0239_ ),
    .A(e_u_logic__0704_ ));
 sky130_fd_sc_hd__o221a_1 e_u_logic__1501_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0118_ ),
    .A2(e_u_logic__0692_ ),
    .B1(e_u_logic__0695_ ),
    .B2(e_u_logic_addr_6_ ),
    .A1(e_u_logic_sr_23_ ),
    .C1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1502_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0187_ ),
    .Y(e_u_logic__0240_ ),
    .A(e_u_logic_probe_r_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1503_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0188_ ),
    .Y(e_u_logic__0241_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1504_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0119_ ),
    .A(e_u_logic__0240_ ),
    .B(e_u_logic__0241_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1505_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0187_ ),
    .Y(e_u_logic__0242_ ),
    .A(e_u_logic_probe_r_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1506_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0188_ ),
    .Y(e_u_logic__0243_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1507_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0120_ ),
    .A(e_u_logic__0242_ ),
    .B(e_u_logic__0243_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1508_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0187_ ),
    .Y(e_u_logic__0244_ ),
    .A(e_u_logic_probe_r_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1509_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0188_ ),
    .Y(e_u_logic__0245_ ),
    .A1(e_u_logic_sr_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1510_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0121_ ),
    .A(e_u_logic__0244_ ),
    .B(e_u_logic__0245_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1511_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0246_ ),
    .A(e_u_logic_mode_r_6_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1512_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0247_ ),
    .A1(e_u_logic_sr_6_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1513_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0122_ ),
    .A(e_u_logic__0246_ ),
    .B(e_u_logic__0247_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1514_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0248_ ),
    .A(e_u_logic_mode_r_5_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1515_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0249_ ),
    .A1(e_u_logic_sr_5_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1516_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0123_ ),
    .A(e_u_logic__0248_ ),
    .B(e_u_logic__0249_ ));
 sky130_fd_sc_hd__a222oi_1 e_u_logic__1517_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0250_ ),
    .B2(e_u_logic_cdone ),
    .C1(e_u_logic_count_15_ ),
    .A1(e_u_logic_gate_15_ ),
    .A2(opt_net_0_9),
    .B1(opt_net_0_20),
    .C2(opt_net_0_21));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1518_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0251_ ),
    .A1(e_u_logic_lfsr_15_ ),
    .B2(e_u_logic_mlen_15_ ),
    .A2(opt_net_0_12),
    .B1(opt_net_0_14));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1519_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0252_ ),
    .A1(e_u_logic_misr_15_ ),
    .A2(opt_net_0_18),
    .B1(opt_net_0_19));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1520_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_logic__0250_ ),
    .A2(e_u_logic__0251_ ),
    .A3(e_u_logic__0252_ ),
    .Y(e_u_logic__0253_ ),
    .B1(e_u_logic__0579_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1521_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0253_ ),
    .Y(e_u_logic__0254_ ),
    .A2(e_u_logic__0350_ ),
    .A1(e_u_logic_sr_14_ ));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1522_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0255_ ),
    .A(e_u_logic_sr_15_ ),
    .B(opt_net_0_17));
 sky130_fd_sc_hd__o211ai_1 e_u_logic__1523_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0124_ ),
    .A2(e_u_logic__0254_ ),
    .B1(e_u_logic__0255_ ),
    .A1(opt_net_0_17),
    .C1(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1524_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0256_ ),
    .A(e_u_logic_mode_r_4_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1525_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0257_ ),
    .A1(e_u_logic_sr_4_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1526_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0125_ ),
    .A(e_u_logic__0256_ ),
    .B(e_u_logic__0257_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1527_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0258_ ),
    .A(e_u_logic_mode_r_3_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1528_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0259_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1529_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0126_ ),
    .A(e_u_logic__0258_ ),
    .B(e_u_logic__0259_ ));
 sky130_fd_sc_hd__a21o_1 e_u_logic__1530_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0260_ ),
    .A2(e_u_logic__0718_ ),
    .B1(e_u_logic__0744_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__a22oi_1 e_u_logic__1531_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0260_ ),
    .Y(e_u_logic__0261_ ),
    .A2(e_u_logic__0517_ ),
    .A1(e_u_logic_mlen_15_ ),
    .B2(opt_net_0_15));
 sky130_fd_sc_hd__nor2b_1 e_u_logic__1532_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0127_ ),
    .A(e_u_logic__0261_ ),
    .B_N(opt_net_0_29));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1533_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0262_ ),
    .A(e_u_logic_mode_r_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1534_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0263_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1535_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0128_ ),
    .A(e_u_logic__0262_ ),
    .B(e_u_logic__0263_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1536_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0264_ ),
    .A(e_u_logic_mode_r_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1537_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0265_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1538_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0129_ ),
    .A(e_u_logic__0264_ ),
    .B(e_u_logic__0265_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1539_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0178_ ),
    .Y(e_u_logic__0266_ ),
    .A(e_u_logic_mode_r_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1540_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0179_ ),
    .Y(e_u_logic__0267_ ),
    .A1(e_u_logic_sr_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1541_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0130_ ),
    .A(e_u_logic__0266_ ),
    .B(e_u_logic__0267_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1542_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0268_ ),
    .A(e_u_logic_scratch_6_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1543_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0269_ ),
    .A1(e_u_logic_sr_6_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1544_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0131_ ),
    .A(e_u_logic__0268_ ),
    .B(e_u_logic__0269_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1545_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0270_ ),
    .A(e_u_logic_scratch_5_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1546_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0271_ ),
    .A1(e_u_logic_sr_5_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1547_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0132_ ),
    .A(e_u_logic__0270_ ),
    .B(e_u_logic__0271_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1548_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0272_ ),
    .A(e_u_logic_scratch_4_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1549_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0273_ ),
    .A1(e_u_logic_sr_4_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1550_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0133_ ),
    .A(e_u_logic__0272_ ),
    .B(e_u_logic__0273_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1551_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0274_ ),
    .A(e_u_logic_scratch_3_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1552_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0275_ ),
    .A1(e_u_logic_sr_3_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1553_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0134_ ),
    .A(e_u_logic__0274_ ),
    .B(e_u_logic__0275_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1554_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0276_ ),
    .A(e_u_logic_scratch_2_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1555_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0277_ ),
    .A1(e_u_logic_sr_2_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1556_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0135_ ),
    .A(e_u_logic__0276_ ),
    .B(e_u_logic__0277_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1557_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0278_ ),
    .A(e_u_logic_scratch_1_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1558_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0279_ ),
    .A1(e_u_logic_sr_1_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1559_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0136_ ),
    .A(e_u_logic__0278_ ),
    .B(e_u_logic__0279_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1560_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0174_ ),
    .Y(e_u_logic__0280_ ),
    .A(e_u_logic_scratch_0_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1561_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0175_ ),
    .Y(e_u_logic__0281_ ),
    .A1(e_u_logic_sr_0_ ),
    .B1(opt_net_0_30));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1562_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0137_ ),
    .A(e_u_logic__0280_ ),
    .B(e_u_logic__0281_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1563_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0282_ ),
    .B(e_u_logic__0792_ ),
    .A(e_u_logic_count_14_ ));
 sky130_fd_sc_hd__nor4b_1 e_u_logic__1564_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0283_ ),
    .B(e_u_logic__0766_ ),
    .C(e_u_logic__0776_ ),
    .A(e_u_logic_count_15_ ),
    .D_N(e_u_logic_count_14_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1565_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0138_ ),
    .B(e_u_logic__0282_ ),
    .C(e_u_logic__0283_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21bai_1 e_u_logic__1566_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0284_ ),
    .B1_N(e_u_logic__0766_ ),
    .A1(e_u_logic__0767_ ),
    .A2(e_u_logic__0772_ ));
 sky130_fd_sc_hd__inv_1 e_u_logic__1567_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0284_ ),
    .Y(e_u_logic__0285_ ));
 sky130_fd_sc_hd__and3_1 e_u_logic__1568_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0285_ ),
    .X(e_u_logic__0286_ ),
    .B(e_u_logic__0775_ ),
    .A(e_u_logic_count_11_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1569_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0286_ ),
    .Y(e_u_logic__0287_ ),
    .B1(e_u_logic_count_13_ ),
    .A1(e_u_logic_count_12_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1570_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0284_ ),
    .Y(e_u_logic__0288_ ),
    .A1(e_u_logic__0776_ ),
    .B1(e_u_logic__0778_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1571_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0139_ ),
    .A(e_u_logic__0287_ ),
    .B(e_u_logic__0288_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1572_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0286_ ),
    .Y(e_u_logic__0289_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_12_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1573_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0140_ ),
    .A2(e_u_logic__0286_ ),
    .B1(e_u_logic__0289_ ),
    .A1(e_u_logic_count_12_ ));
 sky130_fd_sc_hd__and3_1 e_u_logic__1574_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0285_ ),
    .X(e_u_logic__0290_ ),
    .B(e_u_logic__0774_ ),
    .A(e_u_logic_count_9_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1575_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0285_ ),
    .Y(e_u_logic__0291_ ),
    .A1(e_u_logic__0775_ ),
    .B1(e_u_logic_count_11_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1576_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0141_ ),
    .B(e_u_logic__0286_ ),
    .C(e_u_logic__0291_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1577_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0290_ ),
    .Y(e_u_logic__0292_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_10_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1578_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0142_ ),
    .A2(e_u_logic__0290_ ),
    .B1(e_u_logic__0292_ ),
    .A1(e_u_logic_count_10_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1579_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0284_ ),
    .Y(e_u_logic__0293_ ),
    .A(e_u_logic__0768_ ),
    .B(e_u_logic__0769_ ));
 sky130_fd_sc_hd__and3_1 e_u_logic__1580_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0293_ ),
    .X(e_u_logic__0294_ ),
    .B(e_u_logic_count_7_ ),
    .A(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1581_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0285_ ),
    .Y(e_u_logic__0295_ ),
    .A1(e_u_logic__0774_ ),
    .B1(e_u_logic_count_9_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1582_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0143_ ),
    .B(e_u_logic__0290_ ),
    .C(e_u_logic__0295_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1583_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0294_ ),
    .Y(e_u_logic__0296_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_8_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1584_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0144_ ),
    .A2(e_u_logic__0285_ ),
    .B1(e_u_logic__0296_ ),
    .A1(e_u_logic__0774_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1585_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0293_ ),
    .Y(e_u_logic__0297_ ),
    .B1(e_u_logic_count_7_ ),
    .A1(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1586_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0145_ ),
    .B(e_u_logic__0294_ ),
    .C(e_u_logic__0297_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1587_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0293_ ),
    .Y(e_u_logic__0298_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1588_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0146_ ),
    .A2(e_u_logic__0293_ ),
    .B1(e_u_logic__0298_ ),
    .A1(e_u_logic_count_6_ ));
 sky130_fd_sc_hd__nor2_1 e_u_logic__1589_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_logic__0284_ ),
    .Y(e_u_logic__0299_ ),
    .A(e_u_logic__0768_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1590_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0299_ ),
    .Y(e_u_logic__0300_ ),
    .B1(e_u_logic_count_5_ ),
    .A1(e_u_logic_count_4_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1591_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0147_ ),
    .B(e_u_logic__0293_ ),
    .C(e_u_logic__0300_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1592_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0299_ ),
    .Y(e_u_logic__0301_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_4_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1593_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0148_ ),
    .A2(e_u_logic__0299_ ),
    .B1(e_u_logic__0301_ ),
    .A1(e_u_logic_count_4_ ));
 sky130_fd_sc_hd__and3_1 e_u_logic__1594_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .C(e_u_logic__0285_ ),
    .X(e_u_logic__0302_ ),
    .B(e_u_logic_count_1_ ),
    .A(e_u_logic_count_0_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1595_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0302_ ),
    .Y(e_u_logic__0303_ ),
    .B1(e_u_logic_count_3_ ),
    .A1(e_u_logic_count_2_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1596_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0149_ ),
    .B(e_u_logic__0299_ ),
    .C(e_u_logic__0303_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1597_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0302_ ),
    .Y(e_u_logic__0304_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_2_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1598_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0150_ ),
    .A2(e_u_logic__0302_ ),
    .B1(e_u_logic__0304_ ),
    .A1(e_u_logic_count_2_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1599_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0285_ ),
    .Y(e_u_logic__0305_ ),
    .B1(e_u_logic_count_1_ ),
    .A1(e_u_logic_count_0_ ));
 sky130_fd_sc_hd__nor3_1 e_u_logic__1600_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0151_ ),
    .B(e_u_logic__0302_ ),
    .C(e_u_logic__0305_ ),
    .A(e_u_logic__0779_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1601_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_logic__0285_ ),
    .Y(e_u_logic__0306_ ),
    .B1(e_u_logic__0778_ ),
    .A1(e_u_logic_count_0_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1602_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0152_ ),
    .A2(e_u_logic__0285_ ),
    .B1(e_u_logic__0306_ ),
    .A1(e_u_logic_count_0_ ));
 sky130_fd_sc_hd__a21o_1 e_u_logic__1603_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_logic__0307_ ),
    .A1(e_u_logic__0339_ ),
    .B1(e_u_logic__0518_ ),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1604_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0308_ ),
    .A1(e_u_logic_lfsr_14_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1605_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0153_ ),
    .A2(e_u_logic__0307_ ),
    .B1(e_u_logic__0308_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1606_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0309_ ),
    .A_N(e_u_logic_lfsr_12_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1607_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0309_ ),
    .Y(e_u_logic__0310_ ),
    .A2(e_u_logic_sr_13_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1608_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0311_ ),
    .A1(e_u_logic_lfsr_13_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1609_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0154_ ),
    .A2(e_u_logic__0310_ ),
    .B1(e_u_logic__0311_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1610_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0312_ ),
    .A_N(e_u_logic_lfsr_11_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1611_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0312_ ),
    .Y(e_u_logic__0313_ ),
    .A2(e_u_logic_sr_12_ ),
    .A1(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1612_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0314_ ),
    .A1(e_u_logic_lfsr_12_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1613_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0155_ ),
    .A2(e_u_logic__0313_ ),
    .B1(e_u_logic__0314_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1614_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0315_ ),
    .A_N(e_u_logic_lfsr_10_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1615_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0315_ ),
    .Y(e_u_logic__0316_ ),
    .A1(e_u_logic_sr_11_ ),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1616_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0317_ ),
    .A1(e_u_logic_lfsr_11_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1617_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0156_ ),
    .A2(e_u_logic__0316_ ),
    .B1(e_u_logic__0317_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2b_1 e_u_logic__1618_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0318_ ),
    .A_N(e_u_logic_lfsr_9_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1619_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_logic__0318_ ),
    .Y(e_u_logic__0319_ ),
    .A1(e_u_logic_sr_10_ ),
    .A2(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1620_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0320_ ),
    .A1(e_u_logic_lfsr_10_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1621_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0157_ ),
    .A2(e_u_logic__0319_ ),
    .B1(e_u_logic__0320_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1622_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0321_ ),
    .A(e_u_logic_lfsr_8_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1623_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0322_ ),
    .A1(e_u_logic_lfsr_9_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1624_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0158_ ),
    .A3(e_u_logic__0321_ ),
    .B1(e_u_logic__0322_ ),
    .A2(e_u_logic__0537_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1625_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0323_ ),
    .A(e_u_logic_lfsr_7_ ),
    .B(opt_net_0_27));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1626_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0324_ ),
    .A1(e_u_logic_lfsr_8_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1627_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0159_ ),
    .A3(e_u_logic__0323_ ),
    .B1(e_u_logic__0324_ ),
    .A2(e_u_logic__0539_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1628_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0325_ ),
    .A(e_u_logic_lfsr_6_ ),
    .B(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1629_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0326_ ),
    .A1(e_u_logic_lfsr_7_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_29));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1630_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0160_ ),
    .A3(e_u_logic__0325_ ),
    .B1(e_u_logic__0326_ ),
    .A2(e_u_logic__0543_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1631_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0327_ ),
    .A(e_u_logic_lfsr_5_ ),
    .B(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1632_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0328_ ),
    .A1(e_u_logic_lfsr_6_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1633_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0161_ ),
    .A3(e_u_logic__0327_ ),
    .B1(e_u_logic__0328_ ),
    .A2(e_u_logic__0548_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1634_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0329_ ),
    .A(e_u_logic_lfsr_4_ ),
    .B(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1635_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0330_ ),
    .A1(e_u_logic_lfsr_5_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1636_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0162_ ),
    .A3(e_u_logic__0329_ ),
    .B1(e_u_logic__0330_ ),
    .A2(e_u_logic__0552_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1637_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0331_ ),
    .A(e_u_logic_lfsr_3_ ),
    .B(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1638_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0332_ ),
    .A1(e_u_logic_lfsr_4_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1639_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0163_ ),
    .A3(e_u_logic__0331_ ),
    .B1(e_u_logic__0332_ ),
    .A2(e_u_logic__0557_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__nand2_1 e_u_logic__1640_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0333_ ),
    .A(e_u_logic_lfsr_2_ ),
    .B(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1641_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0334_ ),
    .A1(e_u_logic_lfsr_3_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a31oi_1 e_u_logic__1642_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0164_ ),
    .A3(e_u_logic__0333_ ),
    .B1(e_u_logic__0334_ ),
    .A2(e_u_logic__0561_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1643_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0335_ ),
    .B1(e_u_logic__0566_ ),
    .A1(e_u_logic_lfsr_1_ ),
    .A2(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1644_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0336_ ),
    .A1(e_u_logic_lfsr_2_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1645_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0165_ ),
    .A2(e_u_logic__0335_ ),
    .B1(e_u_logic__0336_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1646_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0337_ ),
    .B1(e_u_logic__0569_ ),
    .A2(e_u_logic_lfsr_0_ ),
    .A1(opt_net_0_28));
 sky130_fd_sc_hd__o21ai_0 e_u_logic__1647_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0338_ ),
    .A1(e_u_logic_lfsr_1_ ),
    .A2(opt_net_0_13),
    .B1(opt_net_0_31));
 sky130_fd_sc_hd__a21oi_1 e_u_logic__1648_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_logic__0166_ ),
    .A2(e_u_logic__0337_ ),
    .B1(e_u_logic__0338_ ),
    .A1(opt_net_0_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1649_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(ui_in[4]),
    .Q(uio_out[6]),
    .D(e_u_logic__0060_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1650_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(uio_out[6]),
    .D(e_u_logic__0061_ ),
    .Q(e_u_logic_isl_dr ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_14));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1651_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_isl_ck ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1651__D_net_0),
    .SCD(opt_rhold_0_u_logic__1651__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1652_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_pdiv_0_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1652__D_net_0),
    .SCD(opt_rhold_0_u_logic__1652__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1653_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_pdiv_1_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .D(opt_rhold_0_u_logic__1653__D_net_0),
    .SCD(opt_rhold_0_u_logic__1653__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1654_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_pdiv_2_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .D(opt_rhold_0_u_logic__1654__D_net_0),
    .SCD(opt_rhold_0_u_logic__1654__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1655_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0064_ ),
    .Q(e_u_logic_pdiv_3_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1655__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1656_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uio_out[5]),
    .D(e_u_logic__0066_ ),
    .SCD(e_u_logic_pdiv_3_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1657_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(uio_out[5]),
    .D(e_u_logic__0067_ ),
    .Q(e_u_logic_mbusy ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1658_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0017_ ),
    .Q(e_u_logic_misr_0_ ),
    .SCE(opt_net_0_0),
    .SCD(opt_net_0_27),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1659_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0016_ ),
    .Q(e_u_logic_misr_1_ ),
    .SCD(e_u_logic_misr_0_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1660_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0015_ ),
    .Q(e_u_logic_misr_2_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_4),
    .SCD(opt_rhold_0_u_logic__1660__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1661_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0014_ ),
    .Q(e_u_logic_misr_3_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5),
    .SCD(opt_rhold_0_u_logic__1661__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1662_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0013_ ),
    .Q(e_u_logic_misr_4_ ),
    .SCD(e_u_logic_misr_3_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1663_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0012_ ),
    .Q(e_u_logic_misr_5_ ),
    .SCD(e_u_logic_misr_4_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1664_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0011_ ),
    .Q(e_u_logic_misr_6_ ),
    .SCD(e_u_logic_misr_5_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1665_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0010_ ),
    .Q(e_u_logic_misr_7_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_4),
    .SCD(opt_rhold_0_u_logic__1665__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1666_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0009_ ),
    .Q(e_u_logic_misr_8_ ),
    .SCD(e_u_logic_misr_7_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1667_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0008_ ),
    .Q(e_u_logic_misr_9_ ),
    .SCD(e_u_logic_misr_8_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1668_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0007_ ),
    .Q(e_u_logic_misr_10_ ),
    .SCD(e_u_logic_misr_9_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1669_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0006_ ),
    .Q(e_u_logic_misr_11_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4),
    .SCD(opt_rhold_0_u_logic__1669__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1670_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0005_ ),
    .Q(e_u_logic_misr_12_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1670__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1671_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0004_ ),
    .Q(e_u_logic_misr_13_ ),
    .SCD(e_u_logic_misr_12_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1672_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0003_ ),
    .Q(e_u_logic_misr_14_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1672__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1673_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0074_ ),
    .Q(e_u_logic_misr_15_ ),
    .SCD(e_u_logic_misr_14_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1674_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0002_ ),
    .Q(e_u_logic_lfsr_0_ ),
    .SCD(e_u_logic_misr_15_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1675_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0166_ ),
    .Q(e_u_logic_lfsr_1_ ),
    .SCD(e_u_logic_lfsr_0_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1676_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0165_ ),
    .Q(e_u_logic_lfsr_2_ ),
    .SCD(e_u_logic_lfsr_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1677_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0164_ ),
    .Q(e_u_logic_lfsr_3_ ),
    .SCD(e_u_logic_lfsr_2_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1678_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0163_ ),
    .Q(e_u_logic_lfsr_4_ ),
    .SCD(e_u_logic_lfsr_3_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1679_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0162_ ),
    .Q(e_u_logic_lfsr_5_ ),
    .SCD(e_u_logic_lfsr_4_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1680_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0161_ ),
    .Q(e_u_logic_lfsr_6_ ),
    .SCD(e_u_logic_lfsr_5_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1681_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0160_ ),
    .Q(e_u_logic_lfsr_7_ ),
    .SCD(e_u_logic_lfsr_6_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1682_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0159_ ),
    .Q(e_u_logic_lfsr_8_ ),
    .SCD(e_u_logic_lfsr_7_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1683_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0158_ ),
    .Q(e_u_logic_lfsr_9_ ),
    .SCD(e_u_logic_lfsr_8_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1684_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0157_ ),
    .Q(e_u_logic_lfsr_10_ ),
    .SCD(e_u_logic_lfsr_9_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1685_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0156_ ),
    .Q(e_u_logic_lfsr_11_ ),
    .SCD(e_u_logic_lfsr_10_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1686_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0155_ ),
    .Q(e_u_logic_lfsr_12_ ),
    .SCD(e_u_logic_lfsr_11_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1687_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0154_ ),
    .Q(e_u_logic_lfsr_13_ ),
    .SCD(e_u_logic_lfsr_12_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1688_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0153_ ),
    .Q(e_u_logic_lfsr_14_ ),
    .SCD(e_u_logic_lfsr_13_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1689_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0075_ ),
    .Q(e_u_logic_lfsr_15_ ),
    .SCD(e_u_logic_lfsr_14_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1690_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0078_ ),
    .Q(e_u_logic_covf ),
    .SCD(e_u_logic_lfsr_15_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1691_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0079_ ),
    .Q(e_u_logic_cdone ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_2),
    .SCD(opt_rhold_0_u_logic__1691__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1692_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0082_ ),
    .Q(e_u_logic_cbusy ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8),
    .SCD(opt_rhold_0_u_logic__1692__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1693_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0152_ ),
    .Q(e_u_logic_count_0_ ),
    .SCE(opt_net_0_2),
    .SCD(opt_net_0_26),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1694_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0151_ ),
    .Q(e_u_logic_count_1_ ),
    .SCD(e_u_logic_count_0_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1695_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0150_ ),
    .Q(e_u_logic_count_2_ ),
    .SCD(e_u_logic_count_1_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1696_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0149_ ),
    .Q(e_u_logic_count_3_ ),
    .SCD(e_u_logic_count_2_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1697_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0148_ ),
    .Q(e_u_logic_count_4_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_2),
    .SCD(opt_rhold_0_u_logic__1697__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1698_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0147_ ),
    .Q(e_u_logic_count_5_ ),
    .SCD(e_u_logic_count_4_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1699_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0146_ ),
    .Q(e_u_logic_count_6_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0),
    .SCD(opt_rhold_0_u_logic__1699__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1700_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0145_ ),
    .Q(e_u_logic_count_7_ ),
    .SCD(e_u_logic_count_6_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1701_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0144_ ),
    .Q(e_u_logic_count_8_ ),
    .SCD(e_u_logic_count_7_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1702_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0143_ ),
    .Q(e_u_logic_count_9_ ),
    .SCD(e_u_logic_count_8_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1703_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0142_ ),
    .Q(e_u_logic_count_10_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2),
    .SCD(opt_rhold_0_u_logic__1703__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1704_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0141_ ),
    .Q(e_u_logic_count_11_ ),
    .SCD(e_u_logic_count_10_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1705_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0140_ ),
    .Q(e_u_logic_count_12_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2),
    .SCD(opt_rhold_0_u_logic__1705__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1706_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0139_ ),
    .Q(e_u_logic_count_13_ ),
    .SCD(e_u_logic_count_12_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1707_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0138_ ),
    .Q(e_u_logic_count_14_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2),
    .SCD(opt_rhold_0_u_logic__1707__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1708_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0083_ ),
    .Q(e_u_logic_count_15_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_3),
    .SCD(opt_rhold_0_u_logic__1708__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1709_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0137_ ),
    .SCD(e_u_logic_count_15_ ),
    .Q(e_u_logic_scratch_0_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1710_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0136_ ),
    .Q(e_u_logic_scratch_1_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10),
    .SCD(opt_rhold_0_u_logic__1710__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1711_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0135_ ),
    .Q(e_u_logic_scratch_2_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10),
    .SCD(opt_rhold_0_u_logic__1711__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1712_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0134_ ),
    .Q(e_u_logic_scratch_3_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1712__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1713_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0133_ ),
    .Q(e_u_logic_scratch_4_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1713__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1714_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0132_ ),
    .Q(e_u_logic_scratch_5_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1714__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1715_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0131_ ),
    .Q(e_u_logic_scratch_6_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1715__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1716_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0089_ ),
    .Q(e_u_logic_scratch_7_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1716__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1717_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0130_ ),
    .Q(e_u_logic_mode_r_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1717__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1718_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0129_ ),
    .Q(e_u_logic_mode_r_1_ ),
    .SCD(e_u_logic_mode_r_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1719_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0128_ ),
    .Q(e_u_logic_mode_r_2_ ),
    .SCD(e_u_logic_mode_r_1_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1720_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0126_ ),
    .Q(e_u_logic_mode_r_3_ ),
    .SCD(e_u_logic_mode_r_2_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1721_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0125_ ),
    .Q(e_u_logic_mode_r_4_ ),
    .SCD(e_u_logic_mode_r_3_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1722_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0123_ ),
    .Q(e_u_logic_mode_r_5_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1722__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1723_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0122_ ),
    .Q(e_u_logic_mode_r_6_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1723__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1724_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(chain_d),
    .D(e_u_logic__0090_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12),
    .SCD(opt_rhold_0_u_logic__1724__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1725_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0121_ ),
    .Q(e_u_logic_probe_r_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_7),
    .SCD(opt_rhold_0_u_logic__1725__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1726_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0120_ ),
    .Q(e_u_logic_probe_r_1_ ),
    .SCD(e_u_logic_probe_r_0_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1727_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0119_ ),
    .Q(e_u_logic_probe_r_2_ ),
    .SCD(e_u_logic_probe_r_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1728_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0093_ ),
    .Q(e_u_logic_probe_r_3_ ),
    .SCD(e_u_logic_probe_r_2_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1729_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0094_ ),
    .Q(e_u_logic_misr_src ),
    .SCD(e_u_logic_probe_r_3_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1730_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0116_ ),
    .Q(e_u_logic_chain_src_0_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_6),
    .SCD(opt_rhold_0_u_logic__1730__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1731_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0097_ ),
    .Q(e_u_logic_chain_src_1_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_6),
    .SCD(opt_rhold_0_u_logic__1731__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1732_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0098_ ),
    .Q(e_u_logic_stress_r ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_6),
    .SCD(opt_rhold_0_u_logic__1732__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1733_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(rep_ui[0]),
    .D(e_u_logic__0115_ ),
    .SCD(e_u_logic_stress_r ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1734_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(rep_ui[1]),
    .SCD(rep_ui[0]),
    .D(e_u_logic__0112_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1735_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(rep_ui[2]),
    .D(e_u_logic__0101_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7),
    .SCD(opt_rhold_0_u_logic__1735__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1736_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(rep_ui[2]),
    .D(e_u_logic__0111_ ),
    .Q(e_u_logic_load_r_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1737_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0108_ ),
    .Q(e_u_logic_load_r_1_ ),
    .SCD(e_u_logic_load_r_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1738_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0107_ ),
    .Q(e_u_logic_load_r_2_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1738__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1739_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0102_ ),
    .Q(e_u_logic_load_r_3_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1739__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1740_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0105_ ),
    .Q(e_u_logic_island_en ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10),
    .SCD(opt_rhold_0_u_logic__1740__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1741_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_div_k_0_ ),
    .D(e_u_logic__0104_ ),
    .SCD(e_u_logic_island_en ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1742_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_div_k_1_ ),
    .SCD(e_div_k_0_ ),
    .D(e_u_logic__0073_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1743_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_div_k_2_ ),
    .SCD(e_div_k_1_ ),
    .D(e_u_logic__0072_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1744_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_div_k_3_ ),
    .SCD(e_div_k_2_ ),
    .D(e_u_logic__0106_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_2));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1745_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(e_div_k_3_ ),
    .D(e_u_logic__0071_ ),
    .Q(e_u_logic_ro_sel_0_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1746_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0070_ ),
    .Q(e_u_logic_ro_sel_1_ ),
    .SCD(e_u_logic_ro_sel_0_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1747_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0069_ ),
    .Q(e_u_logic_ro_sel_2_ ),
    .SCD(e_u_logic_ro_sel_1_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1748_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0068_ ),
    .Q(e_u_logic_ro_sel_3_ ),
    .SCD(e_u_logic_ro_sel_2_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1749_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0109_ ),
    .Q(e_u_logic_ro_sel_4_ ),
    .SCD(e_u_logic_ro_sel_3_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1750_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0110_ ),
    .Q(e_u_logic_bad ),
    .SCD(e_u_logic_ro_sel_4_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1751_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0113_ ),
    .Q(e_u_logic_ld ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1751__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1752_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uo_sdo),
    .D(e_u_logic__0114_ ),
    .SCD(e_u_logic_ld ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1753_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0065_ ),
    .Q(e_u_logic_nbit_0_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1753__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1754_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0062_ ),
    .Q(e_u_logic_nbit_1_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9),
    .SCD(opt_rhold_0_u_logic__1754__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1755_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0059_ ),
    .Q(e_u_logic_nbit_2_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1755__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1756_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0058_ ),
    .Q(e_u_logic_nbit_3_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9),
    .SCD(opt_rhold_0_u_logic__1756__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1757_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0117_ ),
    .Q(e_u_logic_nbit_4_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9),
    .SCD(opt_rhold_0_u_logic__1757__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1758_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0057_ ),
    .Q(e_u_logic_addr_0_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9),
    .SCD(opt_rhold_0_u_logic__1758__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1759_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0056_ ),
    .Q(e_u_logic_addr_1_ ),
    .SCD(e_u_logic_addr_0_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_11));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1760_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0055_ ),
    .Q(e_u_logic_addr_2_ ),
    .SCD(e_u_logic_addr_1_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1761_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0054_ ),
    .Q(e_u_logic_addr_3_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_10),
    .SCD(opt_rhold_0_u_logic__1761__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1762_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0053_ ),
    .Q(e_u_logic_addr_4_ ),
    .SCD(e_u_logic_addr_3_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_11));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1763_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0052_ ),
    .Q(e_u_logic_addr_5_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1763__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1764_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0051_ ),
    .Q(e_u_logic_addr_6_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_14),
    .SCD(opt_rhold_0_u_logic__1764__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1765_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0118_ ),
    .Q(e_u_logic_sr_23_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .SCD(opt_rhold_0_u_logic__1765__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1766_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0050_ ),
    .Q(e_u_logic_sr_0_ ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_13),
    .SCD(opt_rhold_0_u_logic__1766__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1767_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0049_ ),
    .Q(e_u_logic_sr_1_ ),
    .SCD(e_u_logic_sr_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1768_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0048_ ),
    .Q(e_u_logic_sr_2_ ),
    .SCD(e_u_logic_sr_1_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1769_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0047_ ),
    .Q(e_u_logic_sr_3_ ),
    .SCD(e_u_logic_sr_2_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1770_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0046_ ),
    .Q(e_u_logic_sr_4_ ),
    .SCD(e_u_logic_sr_3_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1771_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0045_ ),
    .Q(e_u_logic_sr_5_ ),
    .SCD(e_u_logic_sr_4_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1772_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0044_ ),
    .Q(e_u_logic_sr_6_ ),
    .SCD(e_u_logic_sr_5_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1773_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0043_ ),
    .Q(e_u_logic_sr_7_ ),
    .SCD(e_u_logic_sr_6_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_12));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1774_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0042_ ),
    .Q(e_u_logic_sr_8_ ),
    .SCD(e_u_logic_sr_7_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1775_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0041_ ),
    .Q(e_u_logic_sr_9_ ),
    .SCD(e_u_logic_sr_8_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1776_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0040_ ),
    .Q(e_u_logic_sr_10_ ),
    .SCD(e_u_logic_sr_9_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1777_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0039_ ),
    .Q(e_u_logic_sr_11_ ),
    .SCD(e_u_logic_sr_10_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1778_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0038_ ),
    .Q(e_u_logic_sr_12_ ),
    .SCD(e_u_logic_sr_11_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1779_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0037_ ),
    .Q(e_u_logic_sr_13_ ),
    .SCD(e_u_logic_sr_12_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1780_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0036_ ),
    .Q(e_u_logic_sr_14_ ),
    .SCD(e_u_logic_sr_13_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1781_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0124_ ),
    .Q(e_u_logic_sr_15_ ),
    .SCD(e_u_logic_sr_14_ ),
    .SCE(opt_net_0_1),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1782_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0035_ ),
    .Q(e_u_logic_mlen_0_ ),
    .SCD(e_u_logic_sr_15_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1783_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0034_ ),
    .Q(e_u_logic_mlen_1_ ),
    .SCD(e_u_logic_mlen_0_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1784_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0033_ ),
    .Q(e_u_logic_mlen_2_ ),
    .SCD(e_u_logic_mlen_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1785_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0032_ ),
    .Q(e_u_logic_mlen_3_ ),
    .SCD(e_u_logic_mlen_2_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1786_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0031_ ),
    .Q(e_u_logic_mlen_4_ ),
    .SCD(e_u_logic_mlen_3_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1787_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0030_ ),
    .Q(e_u_logic_mlen_5_ ),
    .SCD(e_u_logic_mlen_4_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1788_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0029_ ),
    .Q(e_u_logic_mlen_6_ ),
    .SCD(e_u_logic_mlen_5_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_7));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1789_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0028_ ),
    .Q(e_u_logic_mlen_7_ ),
    .SCD(e_u_logic_mlen_6_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_5));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1790_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0027_ ),
    .Q(e_u_logic_mlen_8_ ),
    .SCE(opt_net_0_6),
    .CLK(cts_clk_net_6),
    .SCD(opt_rhold_0_u_logic__1790__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1791_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0026_ ),
    .Q(e_u_logic_mlen_9_ ),
    .SCD(e_u_logic_mlen_8_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1792_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0025_ ),
    .Q(e_u_logic_mlen_10_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_4),
    .SCD(opt_rhold_0_u_logic__1792__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1793_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0024_ ),
    .Q(e_u_logic_mlen_11_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1793__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1794_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0023_ ),
    .Q(e_u_logic_mlen_12_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1794__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1795_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0022_ ),
    .Q(e_u_logic_mlen_13_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1795__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1796_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0021_ ),
    .Q(e_u_logic_mlen_14_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1796__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1797_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0127_ ),
    .Q(e_u_logic_mlen_15_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_1),
    .SCD(opt_rhold_0_u_logic__1797__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1798_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(rst_n),
    .SCD(e_u_logic_mlen_15_ ),
    .Q(e_u_logic_rst_q_0_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1799_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_rst_q_1_ ),
    .SCE(opt_net_0_0),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_u_logic__1799__D_net_0),
    .SCD(opt_rhold_0_u_logic__1799__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1800_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(ui_in[0]),
    .Q(e_u_logic_ui_a_0_ ),
    .SCE(opt_net_0_5),
    .SCD(opt_net_0_31),
    .CLK(cts_clk_net_15));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1801_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(ui_in[1]),
    .Q(e_u_logic_ui_a_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .SCD(opt_rhold_0_u_logic__1801__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1802_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(ui_in[2]),
    .Q(e_u_logic_ui_a_2_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .SCD(opt_rhold_0_u_logic__1802__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1803_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(ui_in[6]),
    .Q(e_u_logic_ui_a_3_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_14),
    .SCD(opt_rhold_0_u_logic__1803__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1804_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_ui_s_0_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .D(opt_rhold_0_u_logic__1804__D_net_0),
    .SCD(opt_rhold_0_u_logic__1804__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1805_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_sdi ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1805__D_net_1),
    .SCD(opt_rhold_0_u_logic__1805__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1806_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_csn ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1806__D_net_1),
    .SCD(opt_rhold_0_u_logic__1806__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1807_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(e_u_logic_csn ),
    .Q(e_u_logic_isl_pin ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1807__D_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1808_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(chain_sense[0]),
    .Q(e_u_logic_ch_a_0_ ),
    .SCD(e_u_logic_isl_pin ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_13));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1809_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(chain_sense[1]),
    .Q(e_u_logic_ch_a_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .SCD(opt_rhold_0_u_logic__1809__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1810_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(chain_sense[2]),
    .Q(e_u_logic_ch_a_2_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .SCD(opt_rhold_0_u_logic__1810__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1811_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(chain_sense[3]),
    .Q(e_u_logic_ch_a_3_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .SCD(opt_rhold_0_u_logic__1811__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1812_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uio_out[0]),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .D(opt_rhold_0_u_logic__1812__D_net_0),
    .SCD(opt_rhold_0_u_logic__1812__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1813_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uio_out[1]),
    .SCD(uio_out[0]),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .D(opt_rhold_0_u_logic__1813__D_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1814_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uio_out[2]),
    .SCD(uio_out[1]),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .D(opt_rhold_0_u_logic__1814__D_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1815_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(uio_out[3]),
    .SCD(uio_out[2]),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15),
    .D(opt_rhold_0_u_logic__1815__D_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1816_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .SCD(uio_out[3]),
    .D(comb_sense[0]),
    .Q(e_u_logic_cb_a_0_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_15));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1817_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(comb_sense[1]),
    .Q(e_u_logic_cb_a_1_ ),
    .SCE(opt_net_0_5),
    .CLK(cts_clk_net_14),
    .SCD(opt_rhold_0_u_logic__1817__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1818_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_cb_s_0_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1818__D_net_0),
    .SCD(opt_rhold_0_u_logic__1818__SCD_net_1));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1819_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_cb_s_1_ ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1819__D_net_0),
    .SCD(opt_rhold_0_u_logic__1819__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1820_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_sck_d ),
    .SCE(opt_net_0_4),
    .CLK(cts_clk_net_14),
    .D(opt_rhold_0_u_logic__1820__D_net_0),
    .SCD(opt_rhold_0_u_logic__1820__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1821_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_csn_d ),
    .SCE(opt_net_0_3),
    .CLK(cts_clk_net_11),
    .D(opt_rhold_0_u_logic__1821__D_net_0),
    .SCD(opt_rhold_0_u_logic__1821__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1822_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0000__0_ ),
    .Q(e_u_logic_tap_q_0_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_9),
    .SCD(opt_rhold_0_u_logic__1822__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1823_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_tap_q_1_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8),
    .D(opt_rhold_0_u_logic__1823__D_net_1),
    .SCD(opt_rhold_0_u_logic__1823__SCD_net_0));
 sky130_fd_sc_hd__sdfxtp_1 e_u_logic__1824_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_u_logic_tap_q_2_ ),
    .SCE(opt_net_0_2),
    .CLK(cts_clk_net_8),
    .D(opt_rhold_0_u_logic__1824__D_net_1),
    .SCD(opt_rhold_0_u_logic__1824__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1825_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0103_ ),
    .Q(e_u_logic_gate_0_ ),
    .SCE(opt_net_0_2),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_8),
    .SCD(opt_rhold_0_u_logic__1825__SCD_net_1));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1826_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0100_ ),
    .Q(e_u_logic_gate_1_ ),
    .SCD(e_u_logic_gate_0_ ),
    .SCE(opt_net_0_2),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1827_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0099_ ),
    .Q(e_u_logic_gate_2_ ),
    .SCD(e_u_logic_gate_1_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1828_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0096_ ),
    .Q(e_u_logic_gate_3_ ),
    .SCD(e_u_logic_gate_2_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1829_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0095_ ),
    .Q(e_u_logic_gate_4_ ),
    .SCD(e_u_logic_gate_3_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1830_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0092_ ),
    .Q(e_u_logic_gate_5_ ),
    .SCD(e_u_logic_gate_4_ ),
    .SCE(opt_net_0_4),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1831_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0091_ ),
    .Q(e_u_logic_gate_6_ ),
    .SCD(e_u_logic_gate_5_ ),
    .SCE(opt_net_0_4),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1832_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0088_ ),
    .Q(e_u_logic_gate_7_ ),
    .SCD(e_u_logic_gate_6_ ),
    .SCE(opt_net_0_4),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_6));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1833_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0087_ ),
    .Q(e_u_logic_gate_8_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_3),
    .SCD(opt_rhold_0_u_logic__1833__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1834_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0085_ ),
    .Q(e_u_logic_gate_9_ ),
    .SCE(opt_net_0_1),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_3),
    .SCD(opt_rhold_0_u_logic__1834__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1835_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0084_ ),
    .Q(e_u_logic_gate_10_ ),
    .SCD(e_u_logic_gate_9_ ),
    .SCE(opt_net_0_1),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_3));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1836_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0081_ ),
    .Q(e_u_logic_gate_11_ ),
    .SCE(opt_net_0_1),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_3),
    .SCD(opt_rhold_0_u_logic__1836__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1837_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0080_ ),
    .Q(e_u_logic_gate_12_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_3),
    .SCD(opt_rhold_0_u_logic__1837__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1838_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0077_ ),
    .Q(e_u_logic_gate_13_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_8),
    .SCD(opt_rhold_0_u_logic__1838__SCD_net_0));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1839_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0076_ ),
    .Q(e_u_logic_gate_14_ ),
    .SCD(e_u_logic_gate_13_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_8));
 sky130_fd_sc_hd__sedfxtp_1 e_u_logic__1840_  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_logic__0086_ ),
    .Q(e_u_logic_gate_15_ ),
    .SCD(e_u_logic_gate_14_ ),
    .SCE(opt_net_0_3),
    .DE(opt_net_0_7),
    .CLK(cts_clk_net_10));
 sky130_fd_sc_hd__buf_2 e_u_logic_scan_out_buf_0  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(uo_so),
    .A(e_u_logic_gate_15_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_10_ ),
    .A(e_u_ro_fro_fill_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_11_ ),
    .A(e_u_ro_fro_fill_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_12_ ),
    .A(e_u_ro_fro_fill_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_13_ ),
    .A(e_u_ro_fro_fill_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_14_ ),
    .A(e_u_ro_fro_fill_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_1_ ),
    .A(e_u_ro_fro_fill_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_2_ ),
    .A(e_u_ro_fro_fill_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_3_ ),
    .A(e_u_ro_fro_fill_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_4_ ),
    .A(e_u_ro_fro_fill_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_5_ ),
    .A(e_u_ro_fro_fill_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_6_ ),
    .A(e_u_ro_fro_fill_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_7_ ),
    .A(e_u_ro_fro_fill_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_8_ ),
    .A(e_u_ro_fro_fill_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_fill_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_fill_n_9_ ),
    .A(e_u_ro_fro_fill_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_fro_fill_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_fro_fill_en ),
    .B(e_u_ro_fro_fill_n_14_ ),
    .Y(e_u_ro_fro_fill_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_10_ ),
    .A(e_u_ro_fro_none_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_11_ ),
    .A(e_u_ro_fro_none_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_12_ ),
    .A(e_u_ro_fro_none_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_13_ ),
    .A(e_u_ro_fro_none_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_14_ ),
    .A(e_u_ro_fro_none_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_1_ ),
    .A(e_u_ro_fro_none_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_2_ ),
    .A(e_u_ro_fro_none_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_3_ ),
    .A(e_u_ro_fro_none_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_4_ ),
    .A(e_u_ro_fro_none_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_5_ ),
    .A(e_u_ro_fro_none_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_6_ ),
    .A(e_u_ro_fro_none_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_7_ ),
    .A(e_u_ro_fro_none_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_8_ ),
    .A(e_u_ro_fro_none_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_fro_none_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_fro_none_n_9_ ),
    .A(e_u_ro_fro_none_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_fro_none_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_fro_none_en ),
    .B(e_u_ro_fro_none_n_14_ ),
    .Y(e_u_ro_fro_none_tap ));
 sky130_fd_sc_hd__and2_0 e_u_ro_pro_1_u1  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_pro_1_hi ),
    .X(e_u_ro_pro_1_n_1_ ),
    .A(e_u_ro_pro_1_tap ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_pro_1_u10  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_1_hi ),
    .Y(e_u_ro_pro_1_n_10_ ),
    .B(e_u_ro_pro_1_n_9_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_ro_pro_1_u11  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_ro_pro_1_hi ),
    .A3(e_u_ro_pro_1_hi ),
    .A1(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_11_ ),
    .B1(e_u_ro_pro_1_n_10_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_ro_pro_1_u12  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_ro_pro_1_hi ),
    .A2(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_12_ ),
    .A1(e_u_ro_pro_1_n_11_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_ro_pro_1_u13  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_1_hi ),
    .A3(e_u_ro_pro_1_hi ),
    .B1(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_13_ ),
    .A2(e_u_ro_pro_1_n_12_ ));
 sky130_fd_sc_hd__dlygate4sd1_1 e_u_ro_pro_1_u14  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_1_n_14_ ),
    .A(e_u_ro_pro_1_n_13_ ));
 sky130_fd_sc_hd__dlygate4sd3_1 e_u_ro_pro_1_u15  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_1_n_15_ ),
    .A(e_u_ro_pro_1_n_14_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_ro_pro_1_u2  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_1_hi ),
    .A3(e_u_ro_pro_1_hi ),
    .B1(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_2_ ),
    .A2(e_u_ro_pro_1_n_1_ ));
 sky130_fd_sc_hd__and2_0 e_u_ro_pro_1_u3  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_pro_1_hi ),
    .X(e_u_ro_pro_1_n_3_ ),
    .A(e_u_ro_pro_1_n_2_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_pro_1_u4  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_1_hi ),
    .Y(e_u_ro_pro_1_n_4_ ),
    .B(e_u_ro_pro_1_n_3_ ));
 sky130_fd_sc_hd__a41oi_1 e_u_ro_pro_1_u5  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_1_hi ),
    .A3(e_u_ro_pro_1_hi ),
    .A4(e_u_ro_pro_1_hi ),
    .B1(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_5_ ),
    .A2(e_u_ro_pro_1_n_4_ ));
 sky130_fd_sc_hd__buf_2 e_u_ro_pro_1_u6  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_1_n_6_ ),
    .A(e_u_ro_pro_1_n_5_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_ro_pro_1_u7  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_ro_pro_1_hi ),
    .A1(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_7_ ),
    .B1(e_u_ro_pro_1_n_6_ ));
 sky130_fd_sc_hd__o21ai_0 e_u_ro_pro_1_u8  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_1_hi ),
    .A2(e_u_ro_pro_1_lo ),
    .Y(e_u_ro_pro_1_n_8_ ),
    .B1(e_u_ro_pro_1_n_7_ ));
 sky130_fd_sc_hd__nand3_1 e_u_ro_pro_1_u9  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_1_hi ),
    .B(e_u_ro_pro_1_hi ),
    .Y(e_u_ro_pro_1_n_9_ ),
    .C(e_u_ro_pro_1_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_pro_1_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_1_en ),
    .B(e_u_ro_pro_1_n_15_ ),
    .Y(e_u_ro_pro_1_tap ));
 sky130_fd_sc_hd__conb_1 e_u_ro_pro_1_u_tie  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(e_u_ro_pro_1_hi ),
    .LO(e_u_ro_pro_1_lo ));
 sky130_fd_sc_hd__and2_0 e_u_ro_pro_2_u1  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_pro_2_hi ),
    .X(e_u_ro_pro_2_n_1_ ),
    .A(e_u_ro_pro_2_tap ));
 sky130_fd_sc_hd__o21ai_0 e_u_ro_pro_2_u10  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B1(e_u_ro_pro_2_hi ),
    .A1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_10_ ),
    .A2(e_u_ro_pro_2_n_9_ ));
 sky130_fd_sc_hd__o32ai_1 e_u_ro_pro_2_u11  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_2_hi ),
    .A2(e_u_ro_pro_2_lo ),
    .A3(e_u_ro_pro_2_lo ),
    .B1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_11_ ),
    .B2(e_u_ro_pro_2_n_10_ ));
 sky130_fd_sc_hd__a22oi_1 e_u_ro_pro_2_u12  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_ro_pro_2_hi ),
    .B2(e_u_ro_pro_2_hi ),
    .A1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_12_ ),
    .B1(e_u_ro_pro_2_n_11_ ));
 sky130_fd_sc_hd__dlygate4sd1_1 e_u_ro_pro_2_u13  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_2_n_13_ ),
    .A(e_u_ro_pro_2_n_12_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_ro_pro_2_u2  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_2_hi ),
    .A3(e_u_ro_pro_2_hi ),
    .B1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_2_ ),
    .A2(e_u_ro_pro_2_n_1_ ));
 sky130_fd_sc_hd__and2_0 e_u_ro_pro_2_u3  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_pro_2_hi ),
    .X(e_u_ro_pro_2_n_3_ ),
    .A(e_u_ro_pro_2_n_2_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_pro_2_u4  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_2_hi ),
    .Y(e_u_ro_pro_2_n_4_ ),
    .B(e_u_ro_pro_2_n_3_ ));
 sky130_fd_sc_hd__a41oi_1 e_u_ro_pro_2_u5  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_2_hi ),
    .A3(e_u_ro_pro_2_hi ),
    .A4(e_u_ro_pro_2_hi ),
    .B1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_5_ ),
    .A2(e_u_ro_pro_2_n_4_ ));
 sky130_fd_sc_hd__buf_2 e_u_ro_pro_2_u6  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_pro_2_n_6_ ),
    .A(e_u_ro_pro_2_n_5_ ));
 sky130_fd_sc_hd__nor3_1 e_u_ro_pro_2_u7  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_pro_2_lo ),
    .C(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_7_ ),
    .A(e_u_ro_pro_2_n_6_ ));
 sky130_fd_sc_hd__a31oi_1 e_u_ro_pro_2_u8  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A2(e_u_ro_pro_2_hi ),
    .A3(e_u_ro_pro_2_hi ),
    .A1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_8_ ),
    .B1(e_u_ro_pro_2_n_7_ ));
 sky130_fd_sc_hd__a21oi_1 e_u_ro_pro_2_u9  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(e_u_ro_pro_2_hi ),
    .B1(e_u_ro_pro_2_lo ),
    .Y(e_u_ro_pro_2_n_9_ ),
    .A2(e_u_ro_pro_2_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_pro_2_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_pro_2_en ),
    .B(e_u_ro_pro_2_n_14_ ),
    .Y(e_u_ro_pro_2_tap ));
 sky130_fd_sc_hd__inv_1 e_u_ro_pro_2_u_par  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_pro_2_n_14_ ),
    .A(e_u_ro_pro_2_n_13_ ));
 sky130_fd_sc_hd__conb_1 e_u_ro_pro_2_u_tie  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(e_u_ro_pro_2_hi ),
    .LO(e_u_ro_pro_2_lo ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_10__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_10_ ),
    .A(e_u_ro_ro_clkinv4_n_9_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_11__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_11_ ),
    .A(e_u_ro_ro_clkinv4_n_10_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_12__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_12_ ),
    .A(e_u_ro_ro_clkinv4_n_11_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_13__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_13_ ),
    .A(e_u_ro_ro_clkinv4_n_12_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_14__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_14_ ),
    .A(e_u_ro_ro_clkinv4_n_13_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_15__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_15_ ),
    .A(e_u_ro_ro_clkinv4_n_14_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_16__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_16_ ),
    .A(e_u_ro_ro_clkinv4_n_15_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_17__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_17_ ),
    .A(e_u_ro_ro_clkinv4_n_16_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_18__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_18_ ),
    .A(e_u_ro_ro_clkinv4_n_17_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_19__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_19_ ),
    .A(e_u_ro_ro_clkinv4_n_18_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_1__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_1_ ),
    .A(e_u_ro_ro_clkinv4_tap ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_20__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_20_ ),
    .A(e_u_ro_ro_clkinv4_n_19_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_21__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_21_ ),
    .A(e_u_ro_ro_clkinv4_n_20_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_22__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_22_ ),
    .A(e_u_ro_ro_clkinv4_n_21_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_23__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_23_ ),
    .A(e_u_ro_ro_clkinv4_n_22_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_24__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_24_ ),
    .A(e_u_ro_ro_clkinv4_n_23_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_25__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_25_ ),
    .A(e_u_ro_ro_clkinv4_n_24_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_26__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_26_ ),
    .A(e_u_ro_ro_clkinv4_n_25_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_27__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_27_ ),
    .A(e_u_ro_ro_clkinv4_n_26_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_28__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_28_ ),
    .A(e_u_ro_ro_clkinv4_n_27_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_29__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_29_ ),
    .A(e_u_ro_ro_clkinv4_n_28_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_2__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_2_ ),
    .A(e_u_ro_ro_clkinv4_n_1_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_30__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_30_ ),
    .A(e_u_ro_ro_clkinv4_n_29_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_3__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_3_ ),
    .A(e_u_ro_ro_clkinv4_n_2_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_4__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_4_ ),
    .A(e_u_ro_ro_clkinv4_n_3_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_5__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_5_ ),
    .A(e_u_ro_ro_clkinv4_n_4_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_6__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_6_ ),
    .A(e_u_ro_ro_clkinv4_n_5_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_7__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_7_ ),
    .A(e_u_ro_ro_clkinv4_n_6_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_8__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_8_ ),
    .A(e_u_ro_ro_clkinv4_n_7_ ));
 sky130_fd_sc_hd__clkinv_4 e_u_ro_ro_clkinv4_s_9__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_clkinv4_n_9_ ),
    .A(e_u_ro_ro_clkinv4_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_ro_clkinv4_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_ro_clkinv4_en ),
    .B(e_u_ro_ro_clkinv4_n_30_ ),
    .Y(e_u_ro_ro_clkinv4_tap ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_10__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_10_ ),
    .A(e_u_ro_ro_inv1_n_9_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_11__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_11_ ),
    .A(e_u_ro_ro_inv1_n_10_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_12__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_12_ ),
    .A(e_u_ro_ro_inv1_n_11_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_13__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_13_ ),
    .A(e_u_ro_ro_inv1_n_12_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_14__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_14_ ),
    .A(e_u_ro_ro_inv1_n_13_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_15__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_15_ ),
    .A(e_u_ro_ro_inv1_n_14_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_16__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_16_ ),
    .A(e_u_ro_ro_inv1_n_15_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_17__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_17_ ),
    .A(e_u_ro_ro_inv1_n_16_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_18__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_18_ ),
    .A(e_u_ro_ro_inv1_n_17_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_19__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_19_ ),
    .A(e_u_ro_ro_inv1_n_18_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_1__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_1_ ),
    .A(e_u_ro_ro_inv1_tap ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_20__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_20_ ),
    .A(e_u_ro_ro_inv1_n_19_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_21__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_21_ ),
    .A(e_u_ro_ro_inv1_n_20_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_22__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_22_ ),
    .A(e_u_ro_ro_inv1_n_21_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_23__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_23_ ),
    .A(e_u_ro_ro_inv1_n_22_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_24__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_24_ ),
    .A(e_u_ro_ro_inv1_n_23_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_25__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_25_ ),
    .A(e_u_ro_ro_inv1_n_24_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_26__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_26_ ),
    .A(e_u_ro_ro_inv1_n_25_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_27__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_27_ ),
    .A(e_u_ro_ro_inv1_n_26_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_28__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_28_ ),
    .A(e_u_ro_ro_inv1_n_27_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_29__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_29_ ),
    .A(e_u_ro_ro_inv1_n_28_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_2__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_2_ ),
    .A(e_u_ro_ro_inv1_n_1_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_30__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_30_ ),
    .A(e_u_ro_ro_inv1_n_29_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_3__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_3_ ),
    .A(e_u_ro_ro_inv1_n_2_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_4__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_4_ ),
    .A(e_u_ro_ro_inv1_n_3_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_5__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_5_ ),
    .A(e_u_ro_ro_inv1_n_4_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_6__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_6_ ),
    .A(e_u_ro_ro_inv1_n_5_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_7__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_7_ ),
    .A(e_u_ro_ro_inv1_n_6_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_8__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_8_ ),
    .A(e_u_ro_ro_inv1_n_7_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_ro_inv1_s_9__c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv1_n_9_ ),
    .A(e_u_ro_ro_inv1_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_ro_inv1_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_ro_inv1_en ),
    .B(e_u_ro_ro_inv1_n_30_ ),
    .Y(e_u_ro_ro_inv1_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_10_ ),
    .A(e_u_ro_ro_inv4_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_11_ ),
    .A(e_u_ro_ro_inv4_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_12_ ),
    .A(e_u_ro_ro_inv4_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_13_ ),
    .A(e_u_ro_ro_inv4_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_14_ ),
    .A(e_u_ro_ro_inv4_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_15__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_15_ ),
    .A(e_u_ro_ro_inv4_n_14_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_16__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_16_ ),
    .A(e_u_ro_ro_inv4_n_15_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_17__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_17_ ),
    .A(e_u_ro_ro_inv4_n_16_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_18__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_18_ ),
    .A(e_u_ro_ro_inv4_n_17_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_19__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_19_ ),
    .A(e_u_ro_ro_inv4_n_18_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_1_ ),
    .A(e_u_ro_ro_inv4_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_20__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_20_ ),
    .A(e_u_ro_ro_inv4_n_19_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_21__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_21_ ),
    .A(e_u_ro_ro_inv4_n_20_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_22__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_22_ ),
    .A(e_u_ro_ro_inv4_n_21_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_23__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_23_ ),
    .A(e_u_ro_ro_inv4_n_22_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_24__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_24_ ),
    .A(e_u_ro_ro_inv4_n_23_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_25__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_25_ ),
    .A(e_u_ro_ro_inv4_n_24_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_26__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_26_ ),
    .A(e_u_ro_ro_inv4_n_25_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_27__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_27_ ),
    .A(e_u_ro_ro_inv4_n_26_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_28__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_28_ ),
    .A(e_u_ro_ro_inv4_n_27_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_29__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_29_ ),
    .A(e_u_ro_ro_inv4_n_28_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_2_ ),
    .A(e_u_ro_ro_inv4_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_30__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_30_ ),
    .A(e_u_ro_ro_inv4_n_29_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_3_ ),
    .A(e_u_ro_ro_inv4_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_4_ ),
    .A(e_u_ro_ro_inv4_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_5_ ),
    .A(e_u_ro_ro_inv4_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_6_ ),
    .A(e_u_ro_ro_inv4_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_7_ ),
    .A(e_u_ro_ro_inv4_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_8_ ),
    .A(e_u_ro_ro_inv4_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_ro_inv4_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_ro_inv4_n_9_ ),
    .A(e_u_ro_ro_inv4_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_ro_inv4_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_ro_inv4_en ),
    .B(e_u_ro_ro_inv4_n_30_ ),
    .Y(e_u_ro_ro_inv4_tap ));
 sky130_fd_sc_hd__conb_1 e_u_ro_ro_nand2_1_g_tie_u_tie  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(e_u_ro_ro_nand2_1_hi ),
    .LO(e_u_ro_ro_nand2_1_lo ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_10__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_10_ ),
    .A(e_u_ro_ro_nand2_1_n_9_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_11__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_11_ ),
    .A(e_u_ro_ro_nand2_1_n_10_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_12__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_12_ ),
    .A(e_u_ro_ro_nand2_1_n_11_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_13__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_13_ ),
    .A(e_u_ro_ro_nand2_1_n_12_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_14__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_14_ ),
    .A(e_u_ro_ro_nand2_1_n_13_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_15__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_15_ ),
    .A(e_u_ro_ro_nand2_1_n_14_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_16__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_16_ ),
    .A(e_u_ro_ro_nand2_1_n_15_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_17__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_17_ ),
    .A(e_u_ro_ro_nand2_1_n_16_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_18__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_18_ ),
    .A(e_u_ro_ro_nand2_1_n_17_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_19__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_19_ ),
    .A(e_u_ro_ro_nand2_1_n_18_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_1__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_1_ ),
    .A(e_u_ro_ro_nand2_1_tap ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_20__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_20_ ),
    .A(e_u_ro_ro_nand2_1_n_19_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_21__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_21_ ),
    .A(e_u_ro_ro_nand2_1_n_20_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_22__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_22_ ),
    .A(e_u_ro_ro_nand2_1_n_21_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_23__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_23_ ),
    .A(e_u_ro_ro_nand2_1_n_22_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_24__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_24_ ),
    .A(e_u_ro_ro_nand2_1_n_23_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_25__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_25_ ),
    .A(e_u_ro_ro_nand2_1_n_24_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_26__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_26_ ),
    .A(e_u_ro_ro_nand2_1_n_25_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_27__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_27_ ),
    .A(e_u_ro_ro_nand2_1_n_26_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_28__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_28_ ),
    .A(e_u_ro_ro_nand2_1_n_27_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_29__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_29_ ),
    .A(e_u_ro_ro_nand2_1_n_28_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_2__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_2_ ),
    .A(e_u_ro_ro_nand2_1_n_1_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_30__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_30_ ),
    .A(e_u_ro_ro_nand2_1_n_29_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_3__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_3_ ),
    .A(e_u_ro_ro_nand2_1_n_2_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_4__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_4_ ),
    .A(e_u_ro_ro_nand2_1_n_3_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_5__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_5_ ),
    .A(e_u_ro_ro_nand2_1_n_4_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_6__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_6_ ),
    .A(e_u_ro_ro_nand2_1_n_5_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_7__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_7_ ),
    .A(e_u_ro_ro_nand2_1_n_6_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_8__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_8_ ),
    .A(e_u_ro_ro_nand2_1_n_7_ ));
 sky130_fd_sc_hd__nand2_1 e_u_ro_ro_nand2_1_s_9__genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nand2_1_hi ),
    .Y(e_u_ro_ro_nand2_1_n_9_ ),
    .A(e_u_ro_ro_nand2_1_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_ro_nand2_1_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_ro_nand2_1_en ),
    .B(e_u_ro_ro_nand2_1_n_30_ ),
    .Y(e_u_ro_ro_nand2_1_tap ));
 sky130_fd_sc_hd__conb_1 e_u_ro_ro_nor2_1_g_tie_u_tie  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(e_u_ro_ro_nor2_1_hi ),
    .LO(e_u_ro_ro_nor2_1_lo ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_10__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_10_ ),
    .A(e_u_ro_ro_nor2_1_n_9_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_11__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_11_ ),
    .A(e_u_ro_ro_nor2_1_n_10_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_12__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_12_ ),
    .A(e_u_ro_ro_nor2_1_n_11_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_13__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_13_ ),
    .A(e_u_ro_ro_nor2_1_n_12_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_14__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_14_ ),
    .A(e_u_ro_ro_nor2_1_n_13_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_15__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_15_ ),
    .A(e_u_ro_ro_nor2_1_n_14_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_16__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_16_ ),
    .A(e_u_ro_ro_nor2_1_n_15_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_17__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_17_ ),
    .A(e_u_ro_ro_nor2_1_n_16_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_18__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_18_ ),
    .A(e_u_ro_ro_nor2_1_n_17_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_19__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_19_ ),
    .A(e_u_ro_ro_nor2_1_n_18_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_1__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_1_ ),
    .A(e_u_ro_ro_nor2_1_tap ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_20__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_20_ ),
    .A(e_u_ro_ro_nor2_1_n_19_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_21__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_21_ ),
    .A(e_u_ro_ro_nor2_1_n_20_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_22__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_22_ ),
    .A(e_u_ro_ro_nor2_1_n_21_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_23__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_23_ ),
    .A(e_u_ro_ro_nor2_1_n_22_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_24__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_24_ ),
    .A(e_u_ro_ro_nor2_1_n_23_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_25__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_25_ ),
    .A(e_u_ro_ro_nor2_1_n_24_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_26__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_26_ ),
    .A(e_u_ro_ro_nor2_1_n_25_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_27__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_27_ ),
    .A(e_u_ro_ro_nor2_1_n_26_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_28__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_28_ ),
    .A(e_u_ro_ro_nor2_1_n_27_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_29__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_29_ ),
    .A(e_u_ro_ro_nor2_1_n_28_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_2__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_2_ ),
    .A(e_u_ro_ro_nor2_1_n_1_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_30__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_30_ ),
    .A(e_u_ro_ro_nor2_1_n_29_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_3__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_3_ ),
    .A(e_u_ro_ro_nor2_1_n_2_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_4__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_4_ ),
    .A(e_u_ro_ro_nor2_1_n_3_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_5__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_5_ ),
    .A(e_u_ro_ro_nor2_1_n_4_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_6__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_6_ ),
    .A(e_u_ro_ro_nor2_1_n_5_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_7__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_7_ ),
    .A(e_u_ro_ro_nor2_1_n_6_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_8__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_8_ ),
    .A(e_u_ro_ro_nor2_1_n_7_ ));
 sky130_fd_sc_hd__nor2_1 e_u_ro_ro_nor2_1_s_9__genblk1_genblk1_genblk1_genblk1_genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(e_u_ro_ro_nor2_1_lo ),
    .Y(e_u_ro_ro_nor2_1_n_9_ ),
    .A(e_u_ro_ro_nor2_1_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_ro_nor2_1_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_ro_nor2_1_en ),
    .B(e_u_ro_ro_nor2_1_n_30_ ),
    .Y(e_u_ro_ro_nor2_1_tap ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_10__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_10_ ),
    .A(e_u_ro_sro_n_9_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_11__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_11_ ),
    .A(e_u_ro_sro_n_10_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_12__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_12_ ),
    .A(e_u_ro_sro_n_11_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_13__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_13_ ),
    .A(e_u_ro_sro_n_12_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_14__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_14_ ),
    .A(e_u_ro_sro_n_13_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_1__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_1_ ),
    .A(e_u_ro_sro_tap ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_2__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_2_ ),
    .A(e_u_ro_sro_n_1_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_3__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_3_ ),
    .A(e_u_ro_sro_n_2_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_4__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_4_ ),
    .A(e_u_ro_sro_n_3_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_5__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_5_ ),
    .A(e_u_ro_sro_n_4_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_6__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_6_ ),
    .A(e_u_ro_sro_n_5_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_7__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_7_ ),
    .A(e_u_ro_sro_n_6_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_8__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_8_ ),
    .A(e_u_ro_sro_n_7_ ));
 sky130_fd_sc_hd__inv_2 e_u_ro_sro_s_9__genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_sro_n_9_ ),
    .A(e_u_ro_sro_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_sro_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sro_en ),
    .B(e_u_ro_sro_n_14_ ),
    .Y(e_u_ro_sro_tap ));
 sky130_fd_sc_hd__and4_1 e_u_ro_u_a0  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_a_0_ ),
    .A(e_u_ro_ro_inv1_tap ),
    .B(e_u_ro_ro_inv4_tap ),
    .C(e_u_ro_ro_nand2_1_tap ),
    .D(e_u_ro_ro_nor2_1_tap ));
 sky130_fd_sc_hd__and4_1 e_u_ro_u_a1  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_a_1_ ),
    .A(e_u_ro_ro_clkinv4_tap ),
    .C(e_u_ro_wro_m1g_tap ),
    .D(e_u_ro_wro_m2g_tap ),
    .B(e_u_ro_wro_ref_tap ));
 sky130_fd_sc_hd__and4_1 e_u_ro_u_a2  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_a_2_ ),
    .C(e_u_ro_pro_1_tap ),
    .D(e_u_ro_pro_2_tap ),
    .A(e_u_ro_wro_m3g_tap ),
    .B(e_u_ro_wro_m4g_tap ));
 sky130_fd_sc_hd__and4_1 e_u_ro_u_a3  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_u_ro_a_3_ ),
    .B(e_u_ro_fro_fill_tap ),
    .C(e_u_ro_fro_none_tap ),
    .D(e_u_ro_hi ),
    .A(e_u_ro_sro_tap ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_0_ ),
    .CLK(e_u_ro_pres ),
    .D(e_u_ro_u_div_f_1__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_0__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_0_ ),
    .Y(e_u_ro_u_div_f_1__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_10__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_10_ ),
    .CLK(e_u_ro_u_div_f_10__c ),
    .D(e_u_ro_u_div_f_11__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_10__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_10_ ),
    .Y(e_u_ro_u_div_f_11__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_11__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_11_ ),
    .CLK(e_u_ro_u_div_f_11__c ),
    .D(e_u_ro_u_div_qb_11_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_11__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_11_ ),
    .Y(e_u_ro_u_div_qb_11_ ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_1_ ),
    .CLK(e_u_ro_u_div_f_1__c ),
    .D(e_u_ro_u_div_f_2__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_1__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_1_ ),
    .Y(e_u_ro_u_div_f_2__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_2_ ),
    .CLK(e_u_ro_u_div_f_2__c ),
    .D(e_u_ro_u_div_f_3__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_2__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_2_ ),
    .Y(e_u_ro_u_div_f_3__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_3_ ),
    .CLK(e_u_ro_u_div_f_3__c ),
    .D(e_u_ro_u_div_f_4__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_3__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_3_ ),
    .Y(e_u_ro_u_div_f_4__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_4_ ),
    .CLK(e_u_ro_u_div_f_4__c ),
    .D(e_u_ro_u_div_f_5__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_4__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_4_ ),
    .Y(e_u_ro_u_div_f_5__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_5_ ),
    .CLK(e_u_ro_u_div_f_5__c ),
    .D(e_u_ro_u_div_f_6__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_5__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_5_ ),
    .Y(e_u_ro_u_div_f_6__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_6_ ),
    .CLK(e_u_ro_u_div_f_6__c ),
    .D(e_u_ro_u_div_f_7__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_6__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_6_ ),
    .Y(e_u_ro_u_div_f_7__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_7_ ),
    .CLK(e_u_ro_u_div_f_7__c ),
    .D(e_u_ro_u_div_f_8__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_7__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_7_ ),
    .Y(e_u_ro_u_div_f_8__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_8__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_8_ ),
    .CLK(e_u_ro_u_div_f_8__c ),
    .D(e_u_ro_u_div_f_9__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_8__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_8_ ),
    .Y(e_u_ro_u_div_f_9__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_div_f_9__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_d_9_ ),
    .D(e_u_ro_u_div_f_10__c ),
    .CLK(e_u_ro_u_div_f_9__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_div_f_9__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_d_9_ ),
    .Y(e_u_ro_u_div_f_10__c ));
 sky130_fd_sc_hd__and4_1 e_u_ro_u_f  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(e_u_ro_a_3_ ),
    .C(e_u_ro_a_2_ ),
    .B(e_u_ro_a_1_ ),
    .A(e_u_ro_a_0_ ),
    .X(e_u_ro_fast ));
 sky130_fd_sc_hd__mux2_1 e_u_ro_u_isl  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A1(isl_ro16),
    .S(e_ro_en_16_ ),
    .A0(e_u_ro_p_3_ ),
    .X(e_u_ro_pres ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_pre_f_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .CLK(e_u_ro_fast ),
    .Q(e_u_ro_p_0_ ),
    .D(e_u_ro_u_pre_f_1__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_pre_f_0__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_p_0_ ),
    .Y(e_u_ro_u_pre_f_1__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_pre_f_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_p_1_ ),
    .CLK(e_u_ro_u_pre_f_1__c ),
    .D(e_u_ro_u_pre_f_2__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_pre_f_1__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_p_1_ ),
    .Y(e_u_ro_u_pre_f_2__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_pre_f_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_p_2_ ),
    .CLK(e_u_ro_u_pre_f_2__c ),
    .D(e_u_ro_u_pre_f_3__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_pre_f_2__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_p_2_ ),
    .Y(e_u_ro_u_pre_f_3__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_pre_f_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_p_3_ ),
    .CLK(e_u_ro_u_pre_f_3__c ),
    .D(e_u_ro_u_pre_qb_3_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_pre_f_3__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_p_3_ ),
    .Y(e_u_ro_u_pre_qb_3_ ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_0_ ),
    .CLK(e_u_ro_sro_tap ),
    .D(e_u_ro_u_sdiv_f_1__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_0__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_0_ ),
    .Y(e_u_ro_u_sdiv_f_1__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_10__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_10_ ),
    .CLK(e_u_ro_u_sdiv_f_10__c ),
    .D(e_u_ro_u_sdiv_f_11__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_10__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_10_ ),
    .Y(e_u_ro_u_sdiv_f_11__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_11__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(stress_div),
    .CLK(e_u_ro_u_sdiv_f_11__c ),
    .D(e_u_ro_u_sdiv_qb_11_ ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_11__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(stress_div),
    .Y(e_u_ro_u_sdiv_qb_11_ ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_1_ ),
    .CLK(e_u_ro_u_sdiv_f_1__c ),
    .D(e_u_ro_u_sdiv_f_2__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_1__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_1_ ),
    .Y(e_u_ro_u_sdiv_f_2__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_2_ ),
    .CLK(e_u_ro_u_sdiv_f_2__c ),
    .D(e_u_ro_u_sdiv_f_3__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_2__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_2_ ),
    .Y(e_u_ro_u_sdiv_f_3__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_3_ ),
    .CLK(e_u_ro_u_sdiv_f_3__c ),
    .D(e_u_ro_u_sdiv_f_4__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_3__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_3_ ),
    .Y(e_u_ro_u_sdiv_f_4__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_4_ ),
    .CLK(e_u_ro_u_sdiv_f_4__c ),
    .D(e_u_ro_u_sdiv_f_5__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_4__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_4_ ),
    .Y(e_u_ro_u_sdiv_f_5__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_5_ ),
    .CLK(e_u_ro_u_sdiv_f_5__c ),
    .D(e_u_ro_u_sdiv_f_6__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_5__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_5_ ),
    .Y(e_u_ro_u_sdiv_f_6__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_6_ ),
    .CLK(e_u_ro_u_sdiv_f_6__c ),
    .D(e_u_ro_u_sdiv_f_7__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_6__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_6_ ),
    .Y(e_u_ro_u_sdiv_f_7__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_7_ ),
    .CLK(e_u_ro_u_sdiv_f_7__c ),
    .D(e_u_ro_u_sdiv_f_8__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_7__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_7_ ),
    .Y(e_u_ro_u_sdiv_f_8__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_8__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_8_ ),
    .CLK(e_u_ro_u_sdiv_f_8__c ),
    .D(e_u_ro_u_sdiv_f_9__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_8__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_8_ ),
    .Y(e_u_ro_u_sdiv_f_9__c ));
 sky130_fd_sc_hd__dfrtp_1 e_u_ro_u_sdiv_f_9__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .RESET_B(rst_n),
    .Q(e_u_ro_sd_9_ ),
    .D(e_u_ro_u_sdiv_f_10__c ),
    .CLK(e_u_ro_u_sdiv_f_9__c ));
 sky130_fd_sc_hd__inv_1 e_u_ro_u_sdiv_f_9__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_sd_9_ ),
    .Y(e_u_ro_u_sdiv_f_10__c ));
 sky130_fd_sc_hd__or2_1 e_u_ro_u_sro_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_ro_en_13_ ),
    .B(stress_en),
    .X(e_u_ro_sro_en ));
 sky130_fd_sc_hd__conb_1 e_u_ro_u_tie  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .HI(e_u_ro_hi ),
    .LO(e_u_ro_lo ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_10_ ),
    .A(e_u_ro_wro_m1g_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_11_ ),
    .A(e_u_ro_wro_m1g_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_12_ ),
    .A(e_u_ro_wro_m1g_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_13_ ),
    .A(e_u_ro_wro_m1g_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_14_ ),
    .A(e_u_ro_wro_m1g_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_1_ ),
    .A(e_u_ro_wro_m1g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_2_ ),
    .A(e_u_ro_wro_m1g_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_3_ ),
    .A(e_u_ro_wro_m1g_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_4_ ),
    .A(e_u_ro_wro_m1g_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_5_ ),
    .A(e_u_ro_wro_m1g_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_6_ ),
    .A(e_u_ro_wro_m1g_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_7_ ),
    .A(e_u_ro_wro_m1g_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_8_ ),
    .A(e_u_ro_wro_m1g_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m1g_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m1g_n_9_ ),
    .A(e_u_ro_wro_m1g_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_wro_m1g_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_wro_m1g_en ),
    .B(e_u_ro_wro_m1g_n_14_ ),
    .Y(e_u_ro_wro_m1g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_10_ ),
    .A(e_u_ro_wro_m2g_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_11_ ),
    .A(e_u_ro_wro_m2g_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_12_ ),
    .A(e_u_ro_wro_m2g_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_13_ ),
    .A(e_u_ro_wro_m2g_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_14_ ),
    .A(e_u_ro_wro_m2g_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_1_ ),
    .A(e_u_ro_wro_m2g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_2_ ),
    .A(e_u_ro_wro_m2g_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_3_ ),
    .A(e_u_ro_wro_m2g_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_4_ ),
    .A(e_u_ro_wro_m2g_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_5_ ),
    .A(e_u_ro_wro_m2g_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_6_ ),
    .A(e_u_ro_wro_m2g_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_7_ ),
    .A(e_u_ro_wro_m2g_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_8_ ),
    .A(e_u_ro_wro_m2g_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m2g_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m2g_n_9_ ),
    .A(e_u_ro_wro_m2g_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_wro_m2g_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_wro_m2g_en ),
    .B(e_u_ro_wro_m2g_n_14_ ),
    .Y(e_u_ro_wro_m2g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_10_ ),
    .A(e_u_ro_wro_m3g_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_11_ ),
    .A(e_u_ro_wro_m3g_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_12_ ),
    .A(e_u_ro_wro_m3g_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_13_ ),
    .A(e_u_ro_wro_m3g_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_14_ ),
    .A(e_u_ro_wro_m3g_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_1_ ),
    .A(e_u_ro_wro_m3g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_2_ ),
    .A(e_u_ro_wro_m3g_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_3_ ),
    .A(e_u_ro_wro_m3g_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_4_ ),
    .A(e_u_ro_wro_m3g_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_5_ ),
    .A(e_u_ro_wro_m3g_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_6_ ),
    .A(e_u_ro_wro_m3g_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_7_ ),
    .A(e_u_ro_wro_m3g_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_8_ ),
    .A(e_u_ro_wro_m3g_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m3g_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m3g_n_9_ ),
    .A(e_u_ro_wro_m3g_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_wro_m3g_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_wro_m3g_en ),
    .B(e_u_ro_wro_m3g_n_14_ ),
    .Y(e_u_ro_wro_m3g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_10_ ),
    .A(e_u_ro_wro_m4g_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_11_ ),
    .A(e_u_ro_wro_m4g_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_12_ ),
    .A(e_u_ro_wro_m4g_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_13_ ),
    .A(e_u_ro_wro_m4g_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_14_ ),
    .A(e_u_ro_wro_m4g_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_1_ ),
    .A(e_u_ro_wro_m4g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_2_ ),
    .A(e_u_ro_wro_m4g_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_3_ ),
    .A(e_u_ro_wro_m4g_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_4_ ),
    .A(e_u_ro_wro_m4g_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_5_ ),
    .A(e_u_ro_wro_m4g_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_6_ ),
    .A(e_u_ro_wro_m4g_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_7_ ),
    .A(e_u_ro_wro_m4g_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_8_ ),
    .A(e_u_ro_wro_m4g_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_m4g_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_m4g_n_9_ ),
    .A(e_u_ro_wro_m4g_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_wro_m4g_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_wro_m4g_en ),
    .B(e_u_ro_wro_m4g_n_14_ ),
    .Y(e_u_ro_wro_m4g_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_10__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_10_ ),
    .A(e_u_ro_wro_ref_n_9_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_11__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_11_ ),
    .A(e_u_ro_wro_ref_n_10_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_12__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_12_ ),
    .A(e_u_ro_wro_ref_n_11_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_13__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_13_ ),
    .A(e_u_ro_wro_ref_n_12_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_14__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_14_ ),
    .A(e_u_ro_wro_ref_n_13_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_1__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_1_ ),
    .A(e_u_ro_wro_ref_tap ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_2__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_2_ ),
    .A(e_u_ro_wro_ref_n_1_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_3__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_3_ ),
    .A(e_u_ro_wro_ref_n_2_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_4__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_4_ ),
    .A(e_u_ro_wro_ref_n_3_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_5__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_5_ ),
    .A(e_u_ro_wro_ref_n_4_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_6__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_6_ ),
    .A(e_u_ro_wro_ref_n_5_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_7__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_7_ ),
    .A(e_u_ro_wro_ref_n_6_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_8__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_8_ ),
    .A(e_u_ro_wro_ref_n_7_ ));
 sky130_fd_sc_hd__inv_4 e_u_ro_wro_ref_s_9__genblk1_genblk1_c_u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_u_ro_wro_ref_n_9_ ),
    .A(e_u_ro_wro_ref_n_8_ ));
 sky130_fd_sc_hd__nand2_2 e_u_ro_wro_ref_u_en  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_ro_wro_ref_en ),
    .B(e_u_ro_wro_ref_n_14_ ),
    .Y(e_u_ro_wro_ref_tap ));
 sky130_fd_sc_hd__and2_1 u_se (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .B(ui_in[5]),
    .A(ui_in[3]),
    .X(se));
 sky130_fd_sc_hd__diode_2 tt_ant_clk (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(cts_clk_net_9));
 sky130_fd_sc_hd__diode_2 tt_ant_rst_n (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(rst_n));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_0_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[0]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_1_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[1]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_2_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[2]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_3_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[3]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_4_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[4]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_5_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[5]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_6_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[6]));
 sky130_fd_sc_hd__diode_2 tt_ant_ui_in_7_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ui_in[7]));
 sky130_fd_sc_hd__diode_2 tt_ant_chain_sense_0_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(chain_sense[0]));
 sky130_fd_sc_hd__diode_2 tt_ant_chain_sense_1_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(chain_sense[1]));
 sky130_fd_sc_hd__diode_2 tt_ant_chain_sense_2_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(chain_sense[2]));
 sky130_fd_sc_hd__diode_2 tt_ant_chain_sense_3_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(chain_sense[3]));
 sky130_fd_sc_hd__diode_2 tt_ant_comb_sense_0_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(comb_sense[0]));
 sky130_fd_sc_hd__diode_2 tt_ant_comb_sense_1_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(comb_sense[1]));
 sky130_fd_sc_hd__diode_2 tt_ant_isl_q (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(isl_q));
 sky130_fd_sc_hd__diode_2 tt_ant_isl_ro16 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(isl_ro16));
 sky130_fd_sc_hd__diode_2 tt_ant_ena (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(ena));
 sky130_fd_sc_hd__diode_2 tt_ant_rep_uo_0_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(rep_uo[0]));
 sky130_fd_sc_hd__diode_2 tt_ant_rep_uo_1_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(rep_uo[1]));
 sky130_fd_sc_hd__diode_2 tt_ant_rep_uo_2_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(rep_uo[2]));
 sky130_fd_sc_hd__buf_2 opt_buf_0_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_0));
 sky130_fd_sc_hd__buf_2 opt_buf_0_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_1));
 sky130_fd_sc_hd__buf_2 opt_buf_0_2 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_2));
 sky130_fd_sc_hd__buf_2 opt_buf_0_3 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_3));
 sky130_fd_sc_hd__buf_2 opt_buf_0_4 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_4));
 sky130_fd_sc_hd__buf_2 opt_buf_0_5 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_5));
 sky130_fd_sc_hd__buf_2 opt_buf_0_6 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(se),
    .X(opt_net_0_6));
 sky130_fd_sc_hd__buf_2 opt_buf_0_7 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0001_ ),
    .X(opt_net_0_7));
 sky130_fd_sc_hd__buf_2 opt_buf_0_8 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0356_ ),
    .X(opt_net_0_8));
 sky130_fd_sc_hd__buf_2 opt_buf_0_9 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0359_ ),
    .X(opt_net_0_9));
 sky130_fd_sc_hd__buf_2 opt_buf_0_10 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0362_ ),
    .X(opt_net_0_10));
 sky130_fd_sc_hd__buf_2 opt_buf_0_11 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0363_ ),
    .X(opt_net_0_11));
 sky130_fd_sc_hd__buf_2 opt_buf_0_12 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0393_ ),
    .X(opt_net_0_12));
 sky130_fd_sc_hd__buf_2 opt_buf_0_13 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0395_ ),
    .X(opt_net_0_13));
 sky130_fd_sc_hd__buf_2 opt_buf_0_14 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0501_ ),
    .X(opt_net_0_14));
 sky130_fd_sc_hd__buf_2 opt_buf_0_15 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0503_ ),
    .X(opt_net_0_15));
 sky130_fd_sc_hd__buf_2 opt_buf_0_16 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0505_ ),
    .X(opt_net_0_16));
 sky130_fd_sc_hd__buf_2 opt_buf_0_17 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0577_ ),
    .X(opt_net_0_17));
 sky130_fd_sc_hd__buf_2 opt_buf_0_18 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0580_ ),
    .X(opt_net_0_18));
 sky130_fd_sc_hd__buf_2 opt_buf_0_19 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0581_ ),
    .X(opt_net_0_19));
 sky130_fd_sc_hd__buf_2 opt_buf_0_20 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0584_ ),
    .X(opt_net_0_20));
 sky130_fd_sc_hd__buf_2 opt_buf_0_21 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0586_ ),
    .X(opt_net_0_21));
 sky130_fd_sc_hd__buf_2 opt_buf_0_22 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0610_ ),
    .X(opt_net_0_22));
 sky130_fd_sc_hd__buf_2 opt_buf_0_23 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0631_ ),
    .X(opt_net_0_23));
 sky130_fd_sc_hd__buf_2 opt_buf_0_24 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0632_ ),
    .X(opt_net_0_24));
 sky130_fd_sc_hd__buf_2 opt_buf_0_25 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0762_ ),
    .X(opt_net_0_25));
 sky130_fd_sc_hd__buf_2 opt_buf_0_26 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cbusy ),
    .X(opt_net_0_26));
 sky130_fd_sc_hd__buf_2 opt_buf_0_27 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mbusy ),
    .X(opt_net_0_27));
 sky130_fd_sc_hd__buf_2 opt_buf_0_28 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mbusy ),
    .X(opt_net_0_28));
 sky130_fd_sc_hd__buf_2 opt_buf_0_29 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_rst_q_1_ ),
    .X(opt_net_0_29));
 sky130_fd_sc_hd__buf_2 opt_buf_0_30 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_rst_q_1_ ),
    .X(opt_net_0_30));
 sky130_fd_sc_hd__buf_2 opt_buf_0_31 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_rst_q_1_ ),
    .X(opt_net_0_31));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_0),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_1),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_2 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_2),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_3 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_3),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_4 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_4),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_5 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_5),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_6 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_6),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_7 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_7),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_8 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_8),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_9 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_9),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_10 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_10),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_11 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_11),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_12 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_12),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_13 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_13),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_14 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_14),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_15 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_15),
    .A(cts_clk_net_16));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_1_16 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(clk),
    .X(cts_clk_net_16));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_hb_0__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_hb_1__c ),
    .X(opt_rhold_0_hb_0__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_hb_0__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_hb_0__u_D_net_0),
    .X(opt_rhold_0_hb_0__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1651__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0063_ ),
    .X(opt_rhold_0_u_logic__1651__D_net_0));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1651__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_isl_dr ),
    .X(opt_rhold_0_u_logic__1651__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1652__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0020_ ),
    .X(opt_rhold_0_u_logic__1652__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1652__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_isl_ck ),
    .X(opt_rhold_0_u_logic__1652__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1653__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0019_ ),
    .X(opt_rhold_0_u_logic__1653__D_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1653__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_pdiv_0_ ),
    .X(opt_rhold_0_u_logic__1653__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1654__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic__0018_ ),
    .X(opt_rhold_0_u_logic__1654__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1654__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_pdiv_1_ ),
    .X(opt_rhold_0_u_logic__1654__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1654__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1654__SCD_net_0),
    .X(opt_rhold_0_u_logic__1654__SCD_net_1));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1655__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_pdiv_2_ ),
    .X(opt_rhold_0_u_logic__1655__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1660__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_1_ ),
    .X(opt_rhold_0_u_logic__1660__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1661__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_2_ ),
    .X(opt_rhold_0_u_logic__1661__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1665__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_6_ ),
    .X(opt_rhold_0_u_logic__1665__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1669__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_10_ ),
    .X(opt_rhold_0_u_logic__1669__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1670__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_11_ ),
    .X(opt_rhold_0_u_logic__1670__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1672__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_13_ ),
    .X(opt_rhold_0_u_logic__1672__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1691__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_covf ),
    .X(opt_rhold_0_u_logic__1691__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1692__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cdone ),
    .X(opt_rhold_0_u_logic__1692__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1697__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_3_ ),
    .X(opt_rhold_0_u_logic__1697__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1699__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_5_ ),
    .X(opt_rhold_0_u_logic__1699__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1703__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_9_ ),
    .X(opt_rhold_0_u_logic__1703__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1705__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_11_ ),
    .X(opt_rhold_0_u_logic__1705__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1707__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_13_ ),
    .X(opt_rhold_0_u_logic__1707__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1708__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_count_14_ ),
    .X(opt_rhold_0_u_logic__1708__SCD_net_0));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1710__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_0_ ),
    .X(opt_rhold_0_u_logic__1710__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1711__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_1_ ),
    .X(opt_rhold_0_u_logic__1711__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1712__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_2_ ),
    .X(opt_rhold_0_u_logic__1712__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1713__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_3_ ),
    .X(opt_rhold_0_u_logic__1713__SCD_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1714__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_4_ ),
    .X(opt_rhold_0_u_logic__1714__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1715__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_5_ ),
    .X(opt_rhold_0_u_logic__1715__SCD_net_0));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1716__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_6_ ),
    .X(opt_rhold_0_u_logic__1716__SCD_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1717__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_scratch_7_ ),
    .X(opt_rhold_0_u_logic__1717__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1722__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mode_r_4_ ),
    .X(opt_rhold_0_u_logic__1722__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1723__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mode_r_5_ ),
    .X(opt_rhold_0_u_logic__1723__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1724__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mode_r_6_ ),
    .X(opt_rhold_0_u_logic__1724__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1725__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(chain_d),
    .X(opt_rhold_0_u_logic__1725__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1730__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_misr_src ),
    .X(opt_rhold_0_u_logic__1730__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1731__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_chain_src_0_ ),
    .X(opt_rhold_0_u_logic__1731__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1732__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_chain_src_1_ ),
    .X(opt_rhold_0_u_logic__1732__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1735__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(rep_ui[1]),
    .X(opt_rhold_0_u_logic__1735__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1738__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_load_r_1_ ),
    .X(opt_rhold_0_u_logic__1738__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1739__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_load_r_2_ ),
    .X(opt_rhold_0_u_logic__1739__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1740__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_load_r_3_ ),
    .X(opt_rhold_0_u_logic__1740__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1751__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_bad ),
    .X(opt_rhold_0_u_logic__1751__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1751__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1751__SCD_net_0),
    .X(opt_rhold_0_u_logic__1751__SCD_net_1));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1753__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(uo_sdo),
    .X(opt_rhold_0_u_logic__1753__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1754__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_nbit_0_ ),
    .X(opt_rhold_0_u_logic__1754__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1755__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_nbit_1_ ),
    .X(opt_rhold_0_u_logic__1755__SCD_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1756__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_nbit_2_ ),
    .X(opt_rhold_0_u_logic__1756__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1757__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_nbit_3_ ),
    .X(opt_rhold_0_u_logic__1757__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1758__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_nbit_4_ ),
    .X(opt_rhold_0_u_logic__1758__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1761__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_addr_2_ ),
    .X(opt_rhold_0_u_logic__1761__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1763__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_addr_4_ ),
    .X(opt_rhold_0_u_logic__1763__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1764__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_addr_5_ ),
    .X(opt_rhold_0_u_logic__1764__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1765__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_addr_6_ ),
    .X(opt_rhold_0_u_logic__1765__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1766__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_sr_23_ ),
    .X(opt_rhold_0_u_logic__1766__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1790__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_7_ ),
    .X(opt_rhold_0_u_logic__1790__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1792__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_9_ ),
    .X(opt_rhold_0_u_logic__1792__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1793__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_10_ ),
    .X(opt_rhold_0_u_logic__1793__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1794__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_11_ ),
    .X(opt_rhold_0_u_logic__1794__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1795__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_12_ ),
    .X(opt_rhold_0_u_logic__1795__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1796__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_13_ ),
    .X(opt_rhold_0_u_logic__1796__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1797__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_mlen_14_ ),
    .X(opt_rhold_0_u_logic__1797__SCD_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1799__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_rst_q_0_ ),
    .X(opt_rhold_0_u_logic__1799__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1799__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_rst_q_0_ ),
    .X(opt_rhold_0_u_logic__1799__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1799__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1799__SCD_net_0),
    .X(opt_rhold_0_u_logic__1799__SCD_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1801__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_0_ ),
    .X(opt_rhold_0_u_logic__1801__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1801__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1801__SCD_net_0),
    .X(opt_rhold_0_u_logic__1801__SCD_net_1));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1802__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_1_ ),
    .X(opt_rhold_0_u_logic__1802__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1803__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_2_ ),
    .X(opt_rhold_0_u_logic__1803__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1803__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1803__SCD_net_0),
    .X(opt_rhold_0_u_logic__1803__SCD_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1804__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_0_ ),
    .X(opt_rhold_0_u_logic__1804__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1804__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_3_ ),
    .X(opt_rhold_0_u_logic__1804__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1804__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1804__SCD_net_0),
    .X(opt_rhold_0_u_logic__1804__SCD_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1805__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_1_ ),
    .X(opt_rhold_0_u_logic__1805__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1805__D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1805__D_net_0),
    .X(opt_rhold_0_u_logic__1805__D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1805__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_s_0_ ),
    .X(opt_rhold_0_u_logic__1805__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1806__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_2_ ),
    .X(opt_rhold_0_u_logic__1806__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1806__D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1806__D_net_0),
    .X(opt_rhold_0_u_logic__1806__D_net_1));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1806__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_sdi ),
    .X(opt_rhold_0_u_logic__1806__SCD_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1807__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_a_3_ ),
    .X(opt_rhold_0_u_logic__1807__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1809__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_0_ ),
    .X(opt_rhold_0_u_logic__1809__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1809__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1809__SCD_net_0),
    .X(opt_rhold_0_u_logic__1809__SCD_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1810__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_1_ ),
    .X(opt_rhold_0_u_logic__1810__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1810__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1810__SCD_net_0),
    .X(opt_rhold_0_u_logic__1810__SCD_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1811__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_2_ ),
    .X(opt_rhold_0_u_logic__1811__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1811__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1811__SCD_net_0),
    .X(opt_rhold_0_u_logic__1811__SCD_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1812__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_0_ ),
    .X(opt_rhold_0_u_logic__1812__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1812__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_3_ ),
    .X(opt_rhold_0_u_logic__1812__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1812__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1812__SCD_net_0),
    .X(opt_rhold_0_u_logic__1812__SCD_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1813__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_1_ ),
    .X(opt_rhold_0_u_logic__1813__D_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1814__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_2_ ),
    .X(opt_rhold_0_u_logic__1814__D_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1815__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ch_a_3_ ),
    .X(opt_rhold_0_u_logic__1815__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1817__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_a_0_ ),
    .X(opt_rhold_0_u_logic__1817__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1817__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1817__SCD_net_0),
    .X(opt_rhold_0_u_logic__1817__SCD_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1818__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_a_0_ ),
    .X(opt_rhold_0_u_logic__1818__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1818__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_a_1_ ),
    .X(opt_rhold_0_u_logic__1818__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1818__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1818__SCD_net_0),
    .X(opt_rhold_0_u_logic__1818__SCD_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_u_logic__1819__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_a_1_ ),
    .X(opt_rhold_0_u_logic__1819__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1819__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_s_0_ ),
    .X(opt_rhold_0_u_logic__1819__SCD_net_0));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1820__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_ui_s_0_ ),
    .X(opt_rhold_0_u_logic__1820__D_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1820__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_cb_s_1_ ),
    .X(opt_rhold_0_u_logic__1820__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1821__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_csn ),
    .X(opt_rhold_0_u_logic__1821__D_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1821__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_sck_d ),
    .X(opt_rhold_0_u_logic__1821__SCD_net_0));
 sky130_fd_sc_hd__buf_2 opt_rhold_0_u_logic__1822__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_csn_d ),
    .X(opt_rhold_0_u_logic__1822__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1823__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_tap_q_0_ ),
    .X(opt_rhold_0_u_logic__1823__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1823__D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1823__D_net_0),
    .X(opt_rhold_0_u_logic__1823__D_net_1));
 sky130_fd_sc_hd__buf_4 opt_rhold_0_u_logic__1823__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_tap_q_0_ ),
    .X(opt_rhold_0_u_logic__1823__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1824__D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_tap_q_1_ ),
    .X(opt_rhold_0_u_logic__1824__D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1824__D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1824__D_net_0),
    .X(opt_rhold_0_u_logic__1824__D_net_1));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_u_logic__1824__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_tap_q_1_ ),
    .X(opt_rhold_0_u_logic__1824__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1825__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_tap_q_2_ ),
    .X(opt_rhold_0_u_logic__1825__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1825__SCD_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_u_logic__1825__SCD_net_0),
    .X(opt_rhold_0_u_logic__1825__SCD_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1833__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_gate_7_ ),
    .X(opt_rhold_0_u_logic__1833__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1834__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_gate_8_ ),
    .X(opt_rhold_0_u_logic__1834__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1836__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_gate_10_ ),
    .X(opt_rhold_0_u_logic__1836__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1837__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_gate_11_ ),
    .X(opt_rhold_0_u_logic__1837__SCD_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_u_logic__1838__SCD_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_u_logic_gate_12_ ),
    .X(opt_rhold_0_u_logic__1838__SCD_net_0));
endmodule
